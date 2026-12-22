## Linux with PREEMPT RT


### Overview

**PREEMPT_RT** is the real-time configuration of the Linux kernel. It converts Linux from a kernel that is preemptible only at selected points into one that is almost entirely preemptible. In-kernel locks, interrupt handlers, and bottom halves are changed so that the highest-priority runnable task gets the CPU within a bounded, small latency. The work was started around 2004–2005 by Ingo Molnar and Thomas Gleixner. It was developed out-of-tree as the "RT patch set" for about two decades and merged into mainline Linux in **6.12** (released November 2024). Architecture support at the merge covered x86-64, arm64, and riscv; other architectures vary by version.

**Key Points**

- Real-time means *bounded and predictable* response time, not high throughput or low average latency.
- PREEMPT_RT is a **soft-to-firm real-time** solution with empirically validated, probabilistic worst-case latency. It is not a formally verified hard real-time guarantee.
- It keeps the full Linux ecosystem (drivers, networking, filesystems, containers, ROS 2) while allowing control loops at 1 kHz to 10 kHz on tuned hardware.
- Real-time behavior depends on the whole system: kernel configuration, firmware (SMI, C-states), driver quality, CPU isolation, and application design.
- Typical worst-case wake-up latencies are tens of µs on tuned x86 and roughly 50–200 µs on embedded ARM. These are hardware, load, and version dependent [Unverified as universal figures].

### Real-Time Fundamentals

**Definitions (refresher)**

| Term | Meaning |
| --- | --- |
| Latency | Delay between an event (timer expiry, interrupt) and the start of the responding task's execution |
| Jitter | Variation of latency (or period) between iterations of a periodic task |
| Deadline $D$ | Time by which a job must finish after release |
| Period $T$ | Interval between releases of a periodic task |
| WCET $C$ | Worst-case execution time of one job |
| Hard RT | A missed deadline is a system failure |
| Firm RT | A late result is useless but not catastrophic |
| Soft RT | A late result is degraded but still of some value |
| Priority inversion | A high-priority task is blocked by a lower-priority one holding a resource |

**Schedulability Analysis**

Rate-monotonic scheduling (fixed priorities, shorter period means higher priority) is guaranteed schedulable for $n$ independent periodic tasks if:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

The bound tends to $\ln 2 \approx 0.693$ as $n \to \infty$. Earliest Deadline First (EDF) is schedulable on one CPU when $U \le 1$. Exact fixed-priority response-time analysis iterates:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

Here $hp(i)$ is the set of higher-priority tasks and $B_i$ is the blocking time. With priority inheritance, $B_i$ is bounded by the longest critical section of lower-priority tasks sharing a lock with $i$.

**Latency Budget**

$$L_{wake} = L_{hw} + L_{irq} + L_{sched} + L_{ctx}$$

- $L_{hw}$: hardware and firmware delays (SMI, C-state exit, bus contention).
- $L_{irq}$: time to run the hard-IRQ top half and wake the thread.
- $L_{sched}$: time until the scheduler selects the task (preemption-disabled regions).
- $L_{ctx}$: context switch plus cache and TLB refill.

For a periodic control loop the design constraint is $L_{max} + C_{wcet} \le D$. A 1 kHz loop ($T = D = 1\,\text{ms}$) with $L_{max} = 50\,\mu s$ and $C_{wcet} = 300\,\mu s$ leaves a margin of $650\,\mu s$.

### Kernel Preemption Models

Linux exposes several preemption models through Kconfig (the "Preemption Model" menu).

| Model | Kconfig | Behavior | Typical use |
| --- | --- | --- | --- |
| No Forced Preemption | `CONFIG_PREEMPT_NONE` | Kernel code runs until it blocks or returns to user space | Throughput servers |
| Voluntary | `CONFIG_PREEMPT_VOLUNTARY` | Adds explicit preemption points at `might_sleep()` | Desktops (legacy default) |
| Preemptible Kernel | `CONFIG_PREEMPT` | Kernel preemptible except in spinlock, IRQ-off, and similar sections | Low-latency desktop, audio |
| Lazy Preemption | `CONFIG_PREEMPT_LAZY` | Added in 6.13 (version dependent); defers preemption of non-RT tasks to reduce overhead while RT-class tasks preempt immediately | General-purpose with better throughput |
| Fully Preemptible (Real-Time) | `CONFIG_PREEMPT_RT` | Sleeping spinlocks, threaded IRQs, priority inheritance everywhere | Robotics, industrial control, telecom |
| Dynamic | `CONFIG_PREEMPT_DYNAMIC` | Chooses model at boot via `preempt=none|voluntary|full|lazy` | Distro kernels (RT is a *build-time* choice, not selectable at boot) |

### How PREEMPT_RT Works

**Mechanisms**

| Mechanism | Stock Linux | PREEMPT_RT |
| --- | --- | --- |
| `spinlock_t` | Spins with preemption disabled | Becomes an `rt_mutex`-based sleeping lock (preemptible, priority-inheriting) |
| `raw_spinlock_t` | Spins, preemption disabled | Unchanged. Used only for very short, truly atomic sections (scheduler, timers, IRQ chip code) |
| `rwlock_t`, `mutex`, `rw_semaphore` | Standard | Backed by `rt_mutex` with priority inheritance |
| Hard IRQ handlers | Run in IRQ context | Forced into kernel threads `irq/<N>-<name>` unless flagged `IRQF_NO_THREAD` |
| Softirqs / BH | Run on IRQ exit or `ksoftirqd` | Run in the context of the raising task, serialized by per-CPU local locks; `ksoftirqd` handles hard-IRQ-raised work |
| `local_irq_disable()` for per-CPU data | Masks interrupts | Replaced by `local_lock_t` plus `migrate_disable()` for per-CPU protection |
| Timers | `timer_list` on the tick softirq | `hrtimer`s with explicit hard (`HRTIMER_MODE_*_HARD`) or soft expiry |
| RCU | Preemptible RCU optional | Preemptible RCU with optional priority boosting (`CONFIG_RCU_BOOST`) |
| `printk` | Synchronous console writes | Non-blocking console (`nbcon`) infrastructure, completed for the 6.12 merge |

**Priority Inheritance**

An `rt_mutex` temporarily boosts the owner to the priority of the highest-priority waiter. This prevents unbounded priority inversion, where a medium-priority task starves a low-priority lock owner while a high-priority task waits.

```mermaid
sequenceDiagram
    participant L as Low priority task
    participant M as Medium priority task
    participant H as High priority task
    participant R as rt_mutex
    L->>R: lock (acquired)
    H->>R: lock (blocks)
    R-->>L: boost L to H priority
    Note over L,M: M cannot preempt boosted L
    L->>R: unlock
    R-->>H: ownership handed to H
    H->>H: runs critical section
```

**Interrupt Threading Path**

Hard-IRQ handlers shrink to a minimal acknowledge-and-wake step. The real work runs in a schedulable thread whose priority can be tuned.

```mermaid
flowchart LR
    EV["External event e.g. sensor IRQ"] --> HW["Hardware latency: SMI, C-state exit, bus"]
    HW --> HI["Hard IRQ handler (short, returns IRQ_WAKE_THREAD)"]
    HI --> WK["Wake irq/N-name kernel thread"]
    WK --> SC["Scheduler selects highest priority runnable task"]
    SC --> IT["IRQ thread runs driver handler"]
    IT --> AP["RT application thread wakes (SCHED_FIFO or SCHED_DEADLINE)"]
    AP --> OUT["Control computation and actuator write"]
```

**Scheduling Classes**

| Class | Policy | Notes |
| --- | --- | --- |
| Deadline | `SCHED_DEADLINE` | EDF plus Constant Bandwidth Server. Parameters are runtime, deadline, and period in ns, with admission control. Highest priority class. |
| Real-time | `SCHED_FIFO` | Fixed priority 1–99, runs until it blocks or is preempted by a higher priority |
| Real-time | `SCHED_RR` | Like FIFO, with a time slice among equal priorities |
| Fair | `SCHED_OTHER` (CFS/EEVDF), `SCHED_BATCH`, `SCHED_IDLE` | Non-RT work |

**RT throttling (safety net):** `/proc/sys/kernel/sched_rt_runtime_us` (default 950000) and `/proc/sys/kernel/sched_rt_period_us` (default 1000000) limit RT tasks to 95% of each period so a runaway RT loop cannot lock the machine. Setting the runtime to `-1` disables this protection. Do so only on isolated cores with a watchdog.

### Obtaining and Building the Kernel

**Option A: Mainline 6.12 or Newer**

```bash
# Fetch source (replace with the desired >= 6.12 release)
wget https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-<X.Y.Z>.tar.xz
tar xf linux-<X.Y.Z>.tar.xz && cd linux-<X.Y.Z>

# Start from the running config, then enable RT
cp /boot/config-"$(uname -r)" .config
scripts/config --enable EXPERT
scripts/config --disable PREEMPT_VOLUNTARY --disable PREEMPT_NONE
scripts/config --enable PREEMPT_RT
scripts/config --enable HIGH_RES_TIMERS --enable NO_HZ_FULL
scripts/config --enable RCU_NOCB_CPU --enable RCU_BOOST
scripts/config --enable CPU_FREQ_GOV_PERFORMANCE
scripts/config --disable DEBUG_PREEMPT --disable LOCKDEP --disable PROVE_LOCKING \
               --disable DEBUG_ATOMIC_SLEEP --disable KASAN --disable DEBUG_INFO_BTF
scripts/config --enable FUNCTION_TRACER --enable HWLAT_TRACER \
               --enable OSNOISE_TRACER --enable TIMERLAT_TRACER
make olddefconfig
make -j"$(nproc)" bindeb-pkg     # or: make -j$(nproc) && sudo make modules_install install
```

`PREEMPT_RT` is gated by `ARCH_SUPPORTS_RT` and, at the time of the merge, `EXPERT`; Kconfig dependencies may differ between releases. Confirm in `make menuconfig` under *General setup → Preemption Model → Fully Preemptible Kernel (Real-Time)*.

**Option B: RT Patch Set for Older Kernels**

```bash
# Patch must match the kernel version exactly; available for selected LTS series
wget https://cdn.kernel.org/pub/linux/kernel/projects/rt/<X.Y>/patch-<X.Y.Z>-rt<N>.patch.xz
xzcat patch-<X.Y.Z>-rt<N>.patch.xz | patch -p1
```

**Option C: Distribution Packages**

| Platform | Mechanism (availability varies by release) |
| --- | --- |
| Ubuntu | `sudo pro attach <token> && sudo pro enable realtime-kernel` |
| Debian | `apt install linux-image-rt-amd64` (or `-arm64`) |
| RHEL / derivatives | `kernel-rt` from the RHEL for Real Time repository |
| Yocto | `linux-yocto-rt` / `linux-yocto` with the `preempt-rt` feature, or `meta-realtime` layers |
| Raspberry Pi | Build a kernel with `PREEMPT_RT` enabled (not the default image) |

**Verification**

```bash
uname -a                       # contains "PREEMPT_RT"
cat /sys/kernel/realtime       # prints 1 on an RT kernel
zcat /proc/config.gz | grep -E 'PREEMPT_RT|NO_HZ_FULL|HIGH_RES_TIMERS'
ps -eo pid,cls,rtprio,comm | grep irq/   # IRQ threads exist
```

### System Tuning

**Boot Parameters (illustrative for a 4-CPU system: CPUs 0–1 housekeeping, 2–3 real-time)**



```
GRUB_CMDLINE_LINUX="isolcpus=managed_irq,domain,2-3 nohz_full=2-3 rcu_nocbs=2-3 \
irqaffinity=0-1 skew_tick=1 nosoftlockup nmi_watchdog=0 tsc=reliable \
processor.max_cstate=1 intel_idle.max_cstate=0 transparent_hugepage=never"
```

| Parameter | Effect |
| --- | --- |
| `isolcpus=...,domain,N-M` | Removes CPUs from the scheduler's general load balancing; `managed_irq` keeps managed device IRQs off them |
| `nohz_full=N-M` | Suppresses the periodic tick on those CPUs when a single task is running |
| `rcu_nocbs=N-M` | Offloads RCU callback processing to other CPUs |
| `irqaffinity=0-1` | Default IRQ affinity mask (housekeeping CPUs) |
| `skew_tick=1` | Staggers ticks across CPUs to avoid lock contention |
| `processor.max_cstate`, `intel_idle.max_cstate` | Limits deep C-states whose exit latency causes jitter (platform specific; costs power) |
| `nosoftlockup`, `nmi_watchdog=0` | Removes watchdog noise on RT CPUs |
| `transparent_hugepage=never` | Avoids THP compaction stalls |

**Firmware and Hardware**

- Disable deep C-states, package C-states, and SMT (hyper-threading) where feasible. Fix CPU frequency (disable turbo and P-state scaling for deterministic timing).
- Minimize System Management Interrupts (SMIs). Measure them with the `hwlat` tracer, because firmware can steal tens to hundreds of µs invisibly to the OS.
- Avoid platforms with unvalidated thermal throttling and power-management firmware.

**Runtime Tuning Script (automation-friendly)**

```bash
#!/usr/bin/env bash
set -euo pipefail
HK_MASK_HEX=3          # CPUs 0-1
HK_LIST="0-1"

systemctl disable --now irqbalance 2>/dev/null || true

# Performance governor on all CPUs
for g in /sys/devices/system/cpu/cpu[0-9]*/cpufreq/scaling_governor; do
  [ -w "$g" ] && echo performance > "$g"
done

# Pin movable IRQs to housekeeping CPUs
for f in /proc/irq/[0-9]*/smp_affinity_list; do
  echo "$HK_LIST" > "$f" 2>/dev/null || true
done

# Unbound workqueues to housekeeping CPUs
echo "$HK_MASK_HEX" > /sys/devices/virtual/workqueue/cpumask 2>/dev/null || true

# VM and kernel knobs
sysctl -w vm.swappiness=0 kernel.numa_balancing=0 vm.stat_interval=10 >/dev/null
echo 0 > /sys/kernel/mm/ksm/run 2>/dev/null || true

# Threaded NAPI for a NIC (kernel 5.12+, driver dependent)
echo 1 > /sys/class/net/eth0/threaded 2>/dev/null || true
```

**Priority Layout Guidance**

| Component | Suggested SCHED_FIFO priority |
| --- | --- |
| Kernel `migration/N`, watchdog threads | 99 (do not outrank) |
| Time-critical IRQ threads (NIC, fieldbus) | 85–95 (set with `chrt -f -p`) |
| Control loop (highest-rate RT thread) | 70–85 |
| Lower-rate RT threads (planners, state estimators) | 30–60 |
| Default IRQ threads | 50 |

Avoid priority 99 for applications, since it can starve migration and watchdog threads. This layout is a design pattern [Inference], not a kernel mandate. Validate it against your measurements.

```bash
ps -eLo pid,tid,class,rtprio,psr,comm | grep -E ' (FF|RR) '   # list RT threads
chrt -f -p 90 "$(pgrep -f 'irq/.*-eth0')"                     # raise a NIC IRQ thread
```

**Partitioned Architecture**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Partitioned Real-Time Architecture (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Partitioned Real-Time Architecture (svg_diagram)</text>
<rect x="20" y="45" width="330" height="250" rx="10" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="185" y="70" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Housekeeping CPUs 0-1 (non-RT domain)</text>
<rect x="40" y="90" width="290" height="40" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="185" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">ROS 2 perception / navigation (SCHED_OTHER)</text>
<rect x="40" y="145" width="290" height="40" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="185" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Logging, SSH, systemd, containers</text>
<rect x="40" y="200" width="290" height="40" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="185" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Default IRQ affinity, kworkers, ksoftirqd</text>
<text x="185" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">irqaffinity=0-1, unbound workqueues</text>
<rect x="410" y="45" width="330" height="250" rx="10" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="575" y="70" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Isolated CPUs 2-3 (RT domain)</text>
<rect x="430" y="90" width="290" height="40" rx="6" fill="#ffffff" stroke="#c53030" />
<text x="575" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">1 kHz control loop (SCHED_FIFO 80, mlockall)</text>
<rect x="430" y="145" width="290" height="40" rx="6" fill="#ffffff" stroke="#c53030" />
<text x="575" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Fieldbus / NIC IRQ thread (SCHED_FIFO 90)</text>
<rect x="430" y="200" width="290" height="40" rx="6" fill="#ffffff" stroke="#c53030" />
<text x="575" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">nohz_full, rcu_nocbs, no unrelated tasks</text>
<text x="575" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">isolcpus=managed_irq,domain,2-3</text>
<line x1="350" y1="120" x2="410" y2="120" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="410" y1="150" x2="350" y2="150" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="105" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">lock-free</text>
<text x="380" y="190" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">SPSC ring</text>
<rect x="20" y="310" width="720" height="40" rx="8" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="380" y="335" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">PREEMPT_RT kernel: rt_mutex priority inheritance, threaded IRQs, hrtimers</text>
<rect x="20" y="360" width="720" height="40" rx="8" fill="#fffaf0" stroke="#b7791f" stroke-width="2" />
<text x="380" y="385" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Hardware: NIC with PTP/TSN, fieldbus, BIOS with C-states off and SMIs minimized</text>
</svg>

### Writing Real-Time Applications

**Rules for the Time-Critical Path**

| Rule | Reason |
| --- | --- |
| Call `mlockall(MCL_CURRENT | MCL_FUTURE)` at startup | Prevents page-fault and swap latency |
| Pre-fault the stack and pre-allocate heap before the loop | Page faults and `malloc` can block or take locks |
| No dynamic allocation, `printf`, file I/O, or `fork` inside the loop | Unbounded or blocking operations |
| Use `clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, ...)` | Absolute timing avoids cumulative drift |
| Use `PTHREAD_PRIO_INHERIT` mutexes | Bounds priority inversion |
| Exchange data with non-RT code through lock-free SPSC buffers | Avoids blocking the RT thread |
| Pin RT threads to isolated CPUs | Avoids migration and interference |
| Open `/dev/cpu_dma_latency`, write `0`, keep the fd open | PM QoS request that prevents deep C-states while the process lives |

**Example: Periodic SCHED_FIFO Loop (C)**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <malloc.h>
#include <pthread.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define NSEC_PER_SEC 1000000000L
#define PERIOD_NS    1000000L           /* 1 kHz */
#define RT_PRIO      80
#define RT_CPU       3
#define STACK_BYTES  (512 * 1024)

static inline void ts_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}
static inline int64_t ts_diff_ns(const struct timespec *a, const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}
static void prefault_stack(void) {
    volatile unsigned char buf[STACK_BYTES];
    memset((void *)buf, 0, sizeof buf);
}
static int hold_cpu_dma_latency(void) {
    int32_t zero = 0;
    int fd = open("/dev/cpu_dma_latency", O_WRONLY);
    if (fd < 0) return -1;
    if (write(fd, &zero, sizeof zero) != sizeof zero) { close(fd); return -1; }
    return fd;                           /* keep open for process lifetime */
}
static void control_step(void) { /* read inputs, compute, write outputs */ }

static void *rt_thread(void *arg) {
    (void)arg;
    struct timespec next, now;
    int64_t lat, max_lat = 0;

    prefault_stack();
    clock_gettime(CLOCK_MONOTONIC, &next);
    ts_add_ns(&next, PERIOD_NS);

    for (;;) {
        int rc;
        while ((rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL)) == EINTR) {}
        clock_gettime(CLOCK_MONOTONIC, &now);
        lat = ts_diff_ns(&now, &next);   /* wake-up latency of this cycle */
        if (lat > max_lat) max_lat = lat; /* export via shared memory, not printf */
        control_step();
        ts_add_ns(&next, PERIOD_NS);
    }
    return NULL;
}

int main(void) {
    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIO };
    cpu_set_t cpus;
    pthread_t th;

    mallopt(M_TRIM_THRESHOLD, -1);       /* never return heap to the OS */
    mallopt(M_MMAP_MAX, 0);              /* no mmap-based allocations */
    if (mlockall(MCL_CURRENT | MCL_FUTURE)) { perror("mlockall"); return 1; }
    if (hold_cpu_dma_latency() < 0) perror("cpu_dma_latency (continuing)");

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    CPU_ZERO(&cpus); CPU_SET(RT_CPU, &cpus);
    pthread_attr_setaffinity_np(&attr, sizeof cpus, &cpus);

    int rc = pthread_create(&th, &attr, rt_thread, NULL);
    if (rc) { fprintf(stderr, "pthread_create: %s\n", strerror(rc)); return 1; }
    pthread_join(th, NULL);
    return 0;
}
```

```bash
gcc -O2 -pthread rt_loop.c -o rt_loop
sudo setcap cap_sys_nice,cap_ipc_lock+ep ./rt_loop    # or use limits.conf / systemd limits
```

**Priority-Inheriting Mutex**

```c
pthread_mutexattr_t ma;
pthread_mutex_t m;
pthread_mutexattr_init(&ma);
pthread_mutexattr_setprotocol(&ma, PTHREAD_PRIO_INHERIT);
pthread_mutex_init(&m, &ma);
```

Condition variable priority-inheritance behavior in glibc has historically been limited and is version dependent [Unverified for your glibc]. Prefer designs that avoid condvars on the RT path, such as semaphores or lock-free queues, and verify with `pi_stress`.

**Example: SCHED_DEADLINE**

```c
#include <linux/sched.h>
#include <sys/syscall.h>
#include <stdint.h>
#include <unistd.h>

struct sched_attr {
    uint32_t size, sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime, sched_deadline, sched_period;
};

int set_deadline(uint64_t runtime_ns, uint64_t deadline_ns, uint64_t period_ns) {
    struct sched_attr a = {
        .size = sizeof a, .sched_policy = SCHED_DEADLINE,
        .sched_runtime = runtime_ns, .sched_deadline = deadline_ns, .sched_period = period_ns,
    };
    return syscall(SYS_sched_setattr, 0, &a, 0);   /* glibc has no wrapper */
}
/* e.g. set_deadline(300000, 800000, 1000000): 300 us budget every 1 ms, due within 800 us */
```

The kernel performs admission control and rejects task sets that exceed schedulable bandwidth. `SCHED_DEADLINE` tasks outrank all `SCHED_FIFO` tasks.

**Example: systemd Service for an RT Process**

```ini
[Unit]
Description=Real-time robot controller

[Service]
ExecStart=/opt/robot/bin/rt_controller
CPUAffinity=2 3
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
LimitRTPRIO=95
LimitMEMLOCK=infinity
AmbientCapabilities=CAP_SYS_NICE CAP_IPC_LOCK
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

### Measurement and Validation

**Tools**

| Tool | Purpose |
| --- | --- |
| `cyclictest` (rt-tests) | Measures timer wake-up latency per CPU |
| `hackbench`, `stress-ng` | Generate scheduler, memory, I/O, and CPU load |
| `pi_stress`, `ptsematest`, `svsematest`, `signaltest`, `cyclicdeadline` (rt-tests) | Validate priority inheritance, IPC latency, signals, and deadline scheduling |
| `rtla timerlat`, `rtla osnoise` | Kernel-integrated analysis separating IRQ latency, thread latency, and OS noise |
| ftrace (`irqsoff`, `preemptoff`, `preemptirqsoff`, `wakeup_rt`, `hwlat`, `osnoise`, `timerlat`) | Identifies the code path causing a latency spike |
| `trace-cmd`, `kernelshark`, `perf sched` | Trace capture, visualization, and scheduler analysis |
| `rteval` | Combines load generation and cyclictest for RT evaluation |

**Example: Latency Test Under Load**

```bash
# Terminal 1: load on all CPUs (including isolated ones, to test isolation)
stress-ng --cpu "$(nproc)" --io 4 --vm 2 --vm-bytes 256M --timeout 24h &
hackbench -s 512 -l 100000 -g 20 &

# Terminal 2: measure on the isolated CPUs
sudo cyclictest -m -Sp99 -i200 -h400 -a 2-3 -t 2 -D 24h -q
```

| Flag | Meaning |
| --- | --- |
| `-m` | `mlockall` |
| `-S` | One thread per CPU, with consistent options |
| `-p99` | `SCHED_FIFO` priority 99 |
| `-i200` | 200 µs interval |
| `-h400` | Histogram up to 400 µs |
| `-a`, `-t` | CPU affinity list, number of threads |
| `-D` | Duration |

**Output** (illustrative format; values are not a benchmark)



```
# /dev/cpu_dma_latency set to 0us
T: 0 ( 9101) P:99 I:200 C:432000000 Min:      2 Act:    4 Avg:    4 Max:      21
T: 1 ( 9102) P:99 I:200 C:431999000 Min:      2 Act:    3 Avg:    4 Max:      27
```

Min, Act, Avg, and Max are in µs. **The maximum is the figure that matters** for real-time sizing. The average is largely irrelevant.

**Kernel-Integrated Analysis**

```bash
sudo rtla timerlat top -a 60 -c 2-3 -d 10m   # auto-analysis, stops when latency > 60 us
sudo rtla osnoise top -c 2-3 -d 10m          # quantifies noise stolen from a busy-loop task
```

**Tracing a Latency Spike with ftrace**

```bash
cd /sys/kernel/tracing                       # or /sys/kernel/debug/tracing
echo 0 > tracing_max_latency
echo wakeup_rt > current_tracer
echo 1 > tracing_on
# ... run the workload ...
cat tracing_max_latency                      # worst wake-up latency in us
cat trace                                    # call path responsible

echo hwlat > current_tracer                  # detects firmware/SMI stalls
```

**Validation Methodology**

- Test with realistic load that includes the full application stack (network, GPU, storage, containers), not an idle system.
- Run long enough to capture rare events. Hours to days is common practice, and a short run does not establish a worst case.
- Re-test after any change in kernel version, firmware, drivers, BIOS settings, or workload.
- Record the maximum, the 99.999th percentile, and the histogram tail rather than only the average.

**Example: Machine-Readable Acceptance Criteria**

```json
{
  "kernel": "PREEMPT_RT",
  "test": "cyclictest -m -Sp99 -i200 -a 2-3 -t 2 -D 24h",
  "load": ["stress-ng --cpu 4 --io 4 --vm 2", "hackbench -l 100000"],
  "pass": { "max_latency_us": 100, "deadline_misses": 0 },
  "notes": "Thresholds are project-specific design choices"
}
```

### Latency Sources and Debugging

| Source | Symptom | Mitigation |
| --- | --- | --- |
| SMI / firmware | Spikes visible in `hwlat`, not in kernel traces | BIOS settings, vendor firmware updates, different board |
| Deep C-states | Wake-up latency in tens to hundreds of µs | `max_cstate`, `/dev/cpu_dma_latency` |
| CPU frequency scaling | Variable execution time | `performance` governor, fixed frequency |
| Page faults and swap | Large outliers in the application loop | `mlockall`, pre-fault, no swap |
| Cache and memory-bandwidth contention | Execution-time inflation under load | CPU isolation, cache partitioning (e.g., Intel RDT/CAT) where available |
| Shared IRQs on RT cores | Jitter correlated with I/O | IRQ affinity, `isolcpus=managed_irq` |
| Long `raw_spinlock_t` or IRQ-off sections in drivers | `irqsoff` tracer shows long regions | Fix or replace the driver; report upstream |
| Timer tick and RCU callbacks | Periodic small spikes | `nohz_full`, `rcu_nocbs`, `skew_tick` |
| Workqueues and kthreads on RT cores | Unexpected runnable kernel threads | Affinity masks, `isolcpus` |
| Thermal throttling | Slow drift of execution time | Cooling, power limits, monitoring |
| Priority inversion in user space | Rare large spikes | PI mutexes, reduce shared locks |
| GPU, USB, and out-of-tree drivers | Spikes on activity | Test on RT, restrict to housekeeping CPUs, prefer mainline drivers |

**Debugging Workflow**

1. Reproduce with `cyclictest` or `rtla timerlat` under the target load.
2. Run `hwlat` to rule out firmware stalls.
3. Capture a trace on the offending CPU with `wakeup_rt` or `rtla timerlat -a`.
4. Identify the culprit (driver, IRQ, kthread, lock) in the call path.
5. Apply the mitigation (affinity, priority, configuration, patch) and repeat.

### Kernel and Driver Perspective

**Locking Primer for RT**

| Primitive | RT behavior | Use when |
| --- | --- | --- |
| `raw_spinlock_t` | Real spinlock, preemption and IRQs disabled | Very short critical sections that must be atomic (scheduler, IRQ controller, timers) |
| `spinlock_t` | Sleeping lock with priority inheritance | Default for driver data; code must tolerate being preempted |
| `local_lock_t` | Per-CPU protection; on RT a per-CPU sleeping lock plus `migrate_disable()` | Replaces `local_irq_disable()` for per-CPU data |
| `mutex`, `rwsem` | `rt_mutex`-based | Sleepable contexts |

Consequences for driver authors: code holding a `spinlock_t` may now be preempted or sleep, so it must not be called from true hard-IRQ or `raw_spinlock_t` context. A `BUG: sleeping function called from invalid context` message on an RT kernel typically indicates this error. `CONFIG_PROVE_RAW_LOCK_NESTING` helps detect invalid nesting at development time. See the kernel documentation `Documentation/locking/locktypes.rst`.

**Example: Threaded IRQ Handler**

```c
static irqreturn_t mydev_hardirq(int irq, void *dev_id)
{
    struct mydev *d = dev_id;
    if (!mydev_irq_pending(d))
        return IRQ_NONE;
    mydev_mask_irq(d);               /* minimal work: acknowledge and mask */
    return IRQ_WAKE_THREAD;
}

static irqreturn_t mydev_thread(int irq, void *dev_id)
{
    struct mydev *d = dev_id;
    spin_lock(&d->lock);             /* spinlock_t: preemptible on PREEMPT_RT */
    mydev_process_events(d);
    spin_unlock(&d->lock);
    mydev_unmask_irq(d);
    return IRQ_HANDLED;
}

ret = request_threaded_irq(irq, mydev_hardirq, mydev_thread,
                           IRQF_ONESHOT, "mydev", d);
```

### Integration in Robotics and Automation

**Control Architecture Pattern**

- **RT domain:** deterministic loop (motion control, fieldbus cycle, state estimation) on isolated cores with pre-allocated memory.
- **Non-RT domain:** perception, planning, UI, logging, cloud connectivity on housekeeping cores.
- **Boundary:** lock-free SPSC queues or shared memory with sequence counters. The RT side never blocks on the non-RT side.

**Common Stack Components**

| Area | Notes |
| --- | --- |
| ROS 2 | The `ros2_control` controller manager runs a periodic update loop whose thread priority is configurable (e.g., the `thread_priority` parameter, version dependent); `realtime_tools` provides `RealtimeBuffer` and real-time-safe publishers. Keep DDS and message allocation out of the control path. |
| EtherCAT | IgH EtherMaster (kernel module) or SOEM (user space over raw sockets); cycle times of 1 ms down to 250 µs are common on tuned systems |
| TSN / PTP | `linuxptp` (`ptp4l`, `phc2sys`), `tc` qdiscs `taprio` and `etf`, and `SO_TXTIME` for time-triggered transmission; NIC hardware timestamping required |
| CAN | SocketCAN with RT-priority IRQ threads and application threads |
| CNC / PLC | LinuxCNC supports PREEMPT_RT; CODESYS Control for Linux and similar soft-PLC runtimes also run on RT kernels |
| Safety | PREEMPT_RT is not safety-certified by itself; the ELISA and SIL2LinuxMP initiatives explore Linux in safety-related systems [Unverified status; check current outputs] |

### Containers and Virtualization

**Containers**

Containers share the host kernel, so an RT kernel benefits containerized workloads directly, but the container runtime must be allowed to grant RT scheduling and locked memory.

```bash
docker run --rm \
  --cap-add=SYS_NICE --cap-add=IPC_LOCK \
  --ulimit rtprio=95 --ulimit memlock=-1 \
  --cpuset-cpus=2,3 --cpuset-mems=0 \
  my-rt-image /opt/robot/bin/rt_controller
```

- `CONFIG_RT_GROUP_SCHED` and per-cgroup RT budgets (`cpu.rt_runtime_us`) are cgroup v1 oriented. Many distributions disable them, and cgroup v2 handling differs by version. Verify on your platform.
- Kubernetes: use the `static` CPU Manager policy with Guaranteed-QoS pods requesting integer CPUs, plus Topology Manager and `isolcpus`/`nohz_full` on the node. Node-level tuning still decides the result.

**KVM/Libvirt Guests**

Run an RT kernel in both host and guest for RT guest workloads. Pin vCPUs to isolated host cores, give vCPU threads an RT policy, lock and back memory with huge pages, and keep emulator threads on housekeeping CPUs.

```xml
<cputune>
  <vcpupin vcpu='0' cpuset='2'/>
  <vcpupin vcpu='1' cpuset='3'/>
  <emulatorpin cpuset='0-1'/>
  <vcpusched vcpus='0-1' scheduler='fifo' priority='1'/>
</cputune>
<memoryBacking>
  <hugepages/>
  <locked/>
</memoryBacking>
```

Guest latency is bounded below by host latency plus virtualization overhead (VM exits, interrupt injection). Device passthrough (PCI, SR-IOV) reduces virtual I/O jitter. Static partitioning hypervisors (e.g., Jailhouse, ACRN, Xen-based systems) isolate RT and general-purpose partitions with stronger guarantees than a general-purpose hypervisor [version and platform dependent].

### PREEMPT_RT vs Alternative Approaches

| Approach | Architecture | Strengths | Limitations |
| --- | --- | --- | --- |
| PREEMPT_RT | Single Linux kernel, fully preemptible | Mainline, full driver and tool ecosystem, standard APIs (POSIX) | Not formally hard-RT; latency depends on drivers and hardware |
| Xenomai 3 (Cobalt) / EVL | Dual-kernel: co-kernel handles RT, Linux runs as lowest-priority task | Very low, tightly bounded latencies | Separate RT API and drivers, out-of-tree maintenance |
| RTAI | Dual-kernel (Adeos) | Low latency for specific platforms | Limited platform and version support |
| MCU + Linux (e.g., Cortex-M/R via remoteproc/RPMsg, micro-ROS) | Hard-RT work on a separate core or chip | Strong isolation, deterministic | Two toolchains, inter-processor communication design |
| RTOS (Zephyr, FreeRTOS, QNX, VxWorks, PikeOS) | Purpose-built real-time OS | Certification paths (some), small footprint | Smaller ecosystems, porting cost |

PREEMPT_RT is commonly the default choice for servo loops of roughly 250 µs to several ms on application-class processors. For sub-10 µs jitter requirements or safety-certified hard real-time functions, an MCU, FPGA, or certified RTOS is the usual complement [Inference].

### Pitfalls and Design Rules

- **Priority starvation:** an RT task that never blocks can starve kernel threads (IRQ threads, RCU, migration). Keep application priorities below critical kernel threads, and keep RT throttling enabled unless the cores are isolated and a watchdog is in place.
- **Unvalidated drivers:** proprietary and out-of-tree drivers (GPU, Wi-Fi, some NIC and USB drivers) may add long non-preemptible sections or fail to build on RT. Test every driver on the target kernel [Unverified per device].
- **Throughput trade-off:** RT trades some average throughput for bounded latency. The overhead is workload dependent and should be measured.
- **Hidden blocking calls:** `printf`, `std::cout`, logging libraries, `malloc`, and DNS or file operations on the RT path can block unpredictably.
- **Debug kernels:** lockdep, KASAN, and similar options add large latency. Use them for development, not for latency qualification.
- **Mixed priorities and shared locks:** every lock shared across priority levels must use priority inheritance (`PTHREAD_PRIO_INHERIT`).
- **Behavior varies:** results depend on kernel version, CPU, firmware, and load. Treat any published latency figure as a starting hypothesis, not a guarantee.

**Conclusion**

PREEMPT_RT, now part of mainline Linux, makes the kernel preemptible nearly everywhere through sleeping spinlocks, priority-inheriting mutexes, threaded interrupts, and high-resolution timers. A production-quality real-time system combines the RT kernel with CPU isolation, firmware tuning, RT-safe application design, and long-duration latency validation under realistic load.

**Related Topics**

- Linux scheduler internals (EEVDF/CFS, `SCHED_DEADLINE` CBS) and cgroup CPU controllers
- Xenomai 3 / EVL dual-kernel architecture and Dovetail
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS) and PTP on Linux
- EtherCAT master architectures and distributed clocks
- `ros2_control` real-time loop design and real-time-safe DDS configuration
- Cache partitioning (Intel RDT/CAT, Arm MPAM) and memory-bandwidth isolation
- Static partitioning hypervisors (Jailhouse, ACRN, Xen) and mixed-criticality systems
- Functional safety for Linux (ELISA, IEC 61508 / ISO 13849 considerations)
- eBPF and tracing for latency analysis (`bpftrace`, `perf`, `trace-cmd`)
- RTOS comparison (Zephyr, FreeRTOS, QNX) and heterogeneous AMP designs with remoteproc/RPMsg