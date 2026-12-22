## CPU Isolation, Affinity and Interrupt Steering


### Overview

**CPU isolation** reserves a subset of CPU cores for a latency-critical workload and keeps everything else off them. **Affinity** controls which CPUs a task, kernel thread, or interrupt may run on. **Interrupt steering** decides which CPU receives each hardware interrupt, and which CPU runs the resulting softirq or threaded handler. Together they remove "OS noise" (interference from interrupts, timers, kernel threads, and scheduler activity) from the cores that run real-time control loops.

These techniques are independent of the real-time kernel flavor. A fully preemptible kernel (PREEMPT_RT, which converts spinlocks to sleeping locks and threads interrupt handlers) and a dual-kernel system (a separate real-time core beside Linux) both gain from isolation, because the remaining jitter on a general-purpose kernel mostly comes from other work running on the same core.

**Key Points**

- Isolation is a *system* property. It requires boot parameters, runtime configuration of IRQs, kernel threads, and services, and application-level pinning.
- No single knob suffices. A core can be isolated from the scheduler yet still receive device interrupts, timer ticks, RCU callbacks, workqueue items, and IPIs.
- Per-CPU kernel threads and some interrupts (local timer, IPIs) cannot be moved. They are removed by configuration (tickless operation, RCU offloading) or minimized by avoiding the activity that causes them.
- Hardware and firmware interference (SMIs, C-states, shared caches, memory bandwidth) is outside the OS's control and must be handled separately.
- Every claim of isolation should be validated by measurement (`/proc/interrupts` deltas, `rtla osnoise`, `cyclictest`, tracing), not assumed from configuration.
- Behavior and parameter names vary with kernel version, architecture, and distribution. Verify against the documentation of the running kernel.

### Fundamentals

**Terms**

| Term | Meaning |
| --- | --- |
| OS noise | Time stolen from a running task by interrupts, kernel threads, timers, and other kernel activity |
| Housekeeping CPU | A CPU that runs general system work: ordinary tasks, device interrupts, kernel threads |
| Isolated CPU | A CPU kept free of general work, so that pinned real-time tasks run with minimal interference |
| Affinity mask | Bitmask of permitted CPUs. Bit $c$ is set if CPU $c$ is allowed |
| Scheduler domain | Group of CPUs among which the scheduler load-balances tasks |
| Managed IRQ | An interrupt whose affinity is controlled by the kernel (for example multi-queue NVMe and some NIC queues) and cannot be freely set from user space |
| Tickless (NO_HZ) | Mode in which the periodic scheduler tick is suppressed on idle CPUs (`nohz`) or on CPUs running a single task (`nohz_full`) |
| RCU callback offloading | Moving RCU callback execution from the CPU that queued it to kernel threads on other CPUs |
| IPI | Inter-processor interrupt: one CPU interrupting another (reschedule, TLB shootdown, function call) |

**Affinity Mask Arithmetic**

For a set of CPUs $S$:

$$M_S = \sum_{c \in S} 2^{c}$$

Housekeeping CPUs $\{0,1\}$ give $M = 2^0 + 2^1 = 3$ (`0x3`). Real-time CPUs $\{2,3\}$ give $M = 2^2 + 2^3 = 12$ (`0xC`). Masks wider than 32 bits are written as comma-separated 32-bit hex words, most significant word first. The `_list` variants of the kernel interfaces (for example `smp_affinity_list`) accept CPU lists like `2-3` and are less error-prone.

**Interference Model**

The response time of a real-time job on a CPU with noise sources:

$$R = C + I_{irq} + I_{softirq} + I_{tick} + I_{kthread} + I_{ipi} + I_{hw}$$

- $C$: the job's own worst-case execution time.
- $I_{irq}$, $I_{softirq}$: device interrupts and their bottom halves running on the same CPU.
- $I_{tick}$: periodic scheduler tick and timer processing.
- $I_{kthread}$: per-CPU kernel threads (workqueues, RCU, migration).
- $I_{ipi}$: IPIs, such as TLB shootdowns.
- $I_{hw}$: SMIs, C-state exit, thermal throttling.

Isolation aims to drive each term toward a small, measured bound. A simple effectiveness metric compares the noise event rate before and after isolation:

$$\eta = 1 - \frac{N_{after}}{N_{before}}$$

where $N$ is events per second on the isolated CPU, taken from `/proc/interrupts` and trace data.

### Sources of Interference on an Isolated Core

| Source | Typical symptom | Control mechanism |
| --- | --- | --- |
| Device hard IRQs | Entries for the CPU in `/proc/interrupts` | `smp_affinity`, `irqaffinity=`, `isolcpus=managed_irq`, irqbalance configuration |
| Threaded IRQ handlers (`irq/N-name` on PREEMPT_RT) | Runnable kernel threads on the CPU | IRQ affinity (the thread follows it) and thread priorities |
| Softirqs (NET_RX, TIMER, RCU, BLOCK, TASKLET) | Counts in `/proc/softirqs`, `ksoftirqd/N` activity | Steer the originating IRQ elsewhere, RPS/XPS masks |
| Scheduler tick | `LOC` (local timer) interrupt count increasing | `nohz_full=`, single runnable task per CPU |
| RCU callbacks | `rcuc/N`, `rcuop/N` threads, softirq RCU | `rcu_nocbs=`, `rcu_nocb_poll` |
| Workqueues | `kworker/N:M` per-CPU threads, unbound workers | Unbound workqueue cpumask, avoid triggering per-CPU work |
| Unbound kernel threads | `kswapd`, `khugepaged`, `kcompactd`, writeback | Pin to housekeeping CPUs |
| Scheduler load balancing | Tasks migrating onto the CPU | `isolcpus=domain`, cpuset isolated partitions, explicit affinity |
| IPIs | `CAL`, `RES`, `TLB` rows in `/proc/interrupts` | Avoid cross-CPU `mmap`/`mprotect`/`munmap` and thread teardown on RT cores |
| Page faults and reclaim | Spikes correlated with allocation | `mlockall`, pre-fault, no swap, THP off |
| Watchdogs and statistics | Periodic small spikes | `nmi_watchdog=0`, `nosoftlockup`, `vm.stat_interval`, watchdog cpumask |
| Cache and memory-bandwidth contention | Execution-time inflation under neighbor load | Cache and bandwidth partitioning, NUMA placement |
| SMT sibling activity | Throughput loss on the sibling thread | Disable SMT, or isolate both siblings of a core |
| SMIs and C-states | Spikes visible in `hwlat`, not in kernel traces | Firmware settings, `/dev/cpu_dma_latency`, `max_cstate` |

### Topology Discovery and Layout Planning

Plan the partition from the actual topology, not from CPU numbers alone.

```bash
lscpu -e=CPU,CORE,SOCKET,NODE,CACHE,ONLINE,MAXMHZ
lscpu | grep -E 'Thread|Core|Socket|NUMA'
cat /sys/devices/system/cpu/cpu2/topology/thread_siblings_list   # SMT siblings of CPU 2
cat /sys/devices/system/cpu/cpu2/cache/index3/shared_cpu_list    # CPUs sharing the L3
cat /sys/class/net/eth0/device/numa_node                         # NIC locality
numactl --hardware
```

**Planning Rules**

- Keep at least one housekeeping CPU. On many architectures the boot CPU (CPU 0) must remain a housekeeping CPU [version and architecture dependent].
- Either disable SMT or place **both** hyperthreads of a physical core in the same partition. Otherwise a noisy sibling shares execution units and L1/L2 caches with the real-time thread.
- Keep real-time CPUs on the same NUMA node as the devices and memory they use.
- Group real-time CPUs that share an L3 cache when tasks exchange data through shared memory.
- Size the isolated set by the number of RT threads plus any dedicated IRQ-thread cores. More isolation than needed wastes throughput [Inference].

**Reference Layout (8 CPUs, one socket, SMT off)**

| CPUs | Role | Contents |
| --- | --- | --- |
| 0–1 | Housekeeping | systemd, SSH, logging, default IRQs, kworkers, ksoftirqd, container runtime |
| 2–3 | Real-time | Control loop thread(s), fieldbus master thread, fieldbus NIC IRQ or IRQ thread |
| 4–7 | Compute (non-RT) | Perception, planning, ROS 2 executors, GPU feeders; scheduled by the normal scheduler |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" role="img">
<title>CPU Partitioning and Interrupt Steering Layout (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">CPU Partitioning and Interrupt Steering Layout (svg_diagram)</text>
<rect x="20" y="42" width="220" height="220" rx="10" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="130" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Housekeeping CPUs 0-1</text>
<rect x="40" y="76" width="85" height="26" rx="4" fill="#fff" stroke="#2b6cb0" />
<text x="82" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU0</text>
<rect x="135" y="76" width="85" height="26" rx="4" fill="#fff" stroke="#2b6cb0" />
<text x="177" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU1</text>
<text x="130" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">systemd, SSH, logging</text>
<text x="130" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">default IRQ affinity</text>
<text x="130" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">unbound kworkers, kswapd</text>
<text x="130" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">RCU callback threads</text>
<text x="130" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">timer and tick housekeeping</text>
<text x="130" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">irqaffinity=0-1, workqueue cpumask</text>
<rect x="260" y="42" width="220" height="220" rx="10" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="370" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Isolated RT CPUs 2-3</text>
<rect x="280" y="76" width="85" height="26" rx="4" fill="#fff" stroke="#c53030" />
<text x="322" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU2</text>
<rect x="375" y="76" width="85" height="26" rx="4" fill="#fff" stroke="#c53030" />
<text x="417" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU3</text>
<text x="370" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Control loop (SCHED_FIFO)</text>
<text x="370" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Fieldbus master thread</text>
<text x="370" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Fieldbus NIC IRQ / IRQ thread</text>
<text x="370" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">no tick, no RCU callbacks</text>
<text x="370" y="200" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">one runnable task per CPU</text>
<text x="370" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">isolcpus, nohz_full, rcu_nocbs</text>
<rect x="500" y="42" width="260" height="220" rx="10" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="630" y="64" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Compute CPUs 4-7 (non-RT)</text>
<rect x="515" y="76" width="50" height="26" rx="4" fill="#fff" stroke="#2f855a" />
<text x="540" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU4</text>
<rect x="573" y="76" width="50" height="26" rx="4" fill="#fff" stroke="#2f855a" />
<text x="598" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU5</text>
<rect x="631" y="76" width="50" height="26" rx="4" fill="#fff" stroke="#2f855a" />
<text x="656" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU6</text>
<rect x="689" y="76" width="50" height="26" rx="4" fill="#fff" stroke="#2f855a" />
<text x="714" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CPU7</text>
<text x="630" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Perception, planning, ROS 2 nodes</text>
<text x="630" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Camera and accelerator IRQs</text>
<text x="630" y="164" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Normal scheduler load balancing</text>
<text x="630" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Best-effort, may use cache partitions</text>
<text x="630" y="244" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">cpuset / systemd AllowedCPUs</text>
<rect x="30" y="290" width="200" height="40" rx="6" fill="#fffaf0" stroke="#b7791f" stroke-width="2" />
<text x="130" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Mgmt NIC, USB, storage IRQs</text>
<text x="130" y="322" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">(steered to CPUs 0-1)</text>
<rect x="270" y="290" width="200" height="40" rx="6" fill="#fffaf0" stroke="#b7791f" stroke-width="2" />
<text x="370" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Fieldbus NIC queue IRQ</text>
<text x="370" y="322" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">(steered to CPU 2)</text>
<rect x="520" y="290" width="220" height="40" rx="6" fill="#fffaf0" stroke="#b7791f" stroke-width="2" />
<text x="630" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Camera, GPU, accelerator IRQs</text>
<text x="630" y="322" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">(steered to CPUs 4-7)</text>
<line x1="130" y1="290" x2="130" y2="264" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<line x1="370" y1="290" x2="370" y2="264" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<line x1="630" y1="290" x2="630" y2="264" stroke="#333" stroke-width="2" marker-end="url(#ah)" />
<rect x="30" y="350" width="710" height="62" rx="8" fill="#f7fafc" stroke="#4a5568" stroke-width="2" />
<text x="385" y="372" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111">Hardware and firmware floor</text>
<text x="385" y="390" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">SMT off or siblings paired, C-states limited, fixed frequency, SMIs minimized, shared L3 and memory bandwidth</text>
<text x="385" y="404" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333">Not controllable by CPU affinity alone</text>
</svg>

### Boot-Time Isolation

Boot parameters establish isolation before user space starts, so they are the foundation of a robust configuration.

**Example Command Line (CPUs 0–1 housekeeping, 2–3 real-time)**



```
GRUB_CMDLINE_LINUX="isolcpus=managed_irq,domain,2-3 nohz_full=2-3 rcu_nocbs=2-3 \
irqaffinity=0-1 skew_tick=1 nosoftlockup nmi_watchdog=0 tsc=reliable \
processor.max_cstate=1 intel_idle.max_cstate=0 transparent_hugepage=never"
```

**Parameter Reference**

| Parameter | Effect | Notes |
| --- | --- | --- |
| `isolcpus=domain,<list>` | Removes CPUs from scheduler domains, so the scheduler does not load-balance tasks onto them | Tasks run there only if explicitly affined. Kernel documentation favors cpuset isolated partitions for runtime domain isolation [version dependent] |
| `isolcpus=managed_irq,<list>` | Avoids placing managed IRQ affinities on these CPUs, best effort | Applies to kernel-managed multi-queue interrupts. Does not move non-managed IRQs |
| `isolcpus=nohz,<list>` | Equivalent to `nohz_full` for these CPUs | Needs `CONFIG_NO_HZ_FULL` |
| `nohz_full=<list>` | Suppresses the periodic tick on a CPU while it runs exactly one task | Requires `CONFIG_NO_HZ_FULL`. At least one housekeeping CPU must remain. Older kernels keep a residual low-rate tick [Unverified per version] |
| `rcu_nocbs=<list>` | Offloads RCU callback processing to `rcuo*` kernel threads that can run elsewhere | Usually applied to the same set as `nohz_full`. Requires `CONFIG_RCU_NOCB_CPU` |
| `rcu_nocb_poll` | Offloaded callback threads poll rather than being woken by the isolated CPU | Reduces wake-up IPIs, at some housekeeping CPU cost |
| `irqaffinity=<list>` | Default affinity mask for IRQs, applied at boot | Does not apply to managed IRQs or IRQs with preset affinity |
| `skew_tick=1` | Staggers ticks across CPUs | Avoids simultaneous contention on shared locks |
| `nosoftlockup`, `nmi_watchdog=0` | Disables lockup-detector noise | Trades away lockup diagnostics |
| `tsc=reliable` (x86) | Marks the TSC clocksource as reliable and avoids clocksource watchdog activity | Use only on platforms with a verified invariant TSC |
| `processor.max_cstate`, `intel_idle.max_cstate` | Limits deep idle states | Platform specific, costs power |
| `transparent_hugepage=never` | Avoids THP compaction stalls | Alternatively set at runtime |
| `nosmt` | Disables SMT at boot | Alternative to pairing siblings |

**Required Kernel Configuration**



```
CONFIG_NO_HZ_FULL=y
CONFIG_RCU_NOCB_CPU=y
CONFIG_HIGH_RES_TIMERS=y
CONFIG_CPUSETS=y
CONFIG_CGROUPS=y
CONFIG_PREEMPT_RT=y        # optional, depends on the chosen real-time approach
# Disable debug options in latency-qualified builds: LOCKDEP, KASAN, DEBUG_PREEMPT
```

**Verification**

```bash
cat /proc/cmdline
cat /sys/devices/system/cpu/isolated      # expect: 2-3
cat /sys/devices/system/cpu/nohz_full     # expect: 2-3
cat /sys/devices/system/cpu/online
ps -eo pid,comm | grep -E 'rcuo|rcuog'    # RCU offload threads exist
```

### Runtime Isolation with cpusets, cgroups, and systemd

Runtime mechanisms complement boot parameters and are required when different workloads need different partitions without a reboot.

**cgroup v2 Isolated Partition**

```bash
cd /sys/fs/cgroup
echo "+cpuset" > cgroup.subtree_control
mkdir -p rt-iso
echo 2-3      > rt-iso/cpuset.cpus
echo isolated > rt-iso/cpuset.cpus.partition
cat rt-iso/cpuset.cpus.partition          # "isolated", or "isolated invalid (<reason>)"
echo $$ > rt-iso/cgroup.procs             # move the current shell into the partition
```

An `isolated` partition removes its CPUs from scheduler load balancing. Other cgroups must be restricted to the remaining CPUs, and CPUs cannot be shared between exclusive partitions. Validity rules and file names (for example `cpuset.cpus.exclusive`) vary across kernel versions [Unverified for your kernel].

**systemd Integration**

When systemd manages the cgroup tree, apply CPU restrictions through systemd rather than manipulating cgroups behind its back.

```bash
# Keep system and user services on housekeeping CPUs (cgroup v2, runtime)
systemctl set-property --runtime -- system.slice AllowedCPUs=0-1
systemctl set-property --runtime -- user.slice   AllowedCPUs=0-1
systemctl set-property --runtime -- init.scope   AllowedCPUs=0-1
```

```ini
# /etc/systemd/system.conf (persistent default for all services)
[Manager]
CPUAffinity=0-1
```

```ini
# /etc/systemd/system/rt-controller.service
[Service]
ExecStart=/opt/robot/bin/rt_controller
CPUAffinity=2 3
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
LimitRTPRIO=95
LimitMEMLOCK=infinity
AmbientCapabilities=CAP_SYS_NICE CAP_IPC_LOCK
Restart=on-failure
```

**Distribution Tooling:** the `tuned` `cpu-partitioning` profile (with `isolated_cores=2-3` in its variables file) automates `isolcpus`/`nohz_full`/IRQ and affinity configuration on RHEL-family systems. Other distributions may lack it.

**CPU Hotplug Offlining:** `echo 0 > /sys/devices/system/cpu/cpuN/online` removes a CPU from the system entirely. This is a blunt tool for experiments, not a substitute for isolation, because the CPU is then unusable.

### CPU Affinity for Tasks and Kernel Threads

**Interfaces**

| Interface | Scope |
| --- | --- |
| `taskset -c 2 cmd`, `taskset -pc 2 <pid>` | Process or thread affinity from the shell |
| `sched_setaffinity(2)`, `pthread_setaffinity_np(3)`, `pthread_attr_setaffinity_np(3)` | Programmatic affinity (process, thread, or at thread creation) |
| `cpuset` cgroups, `AllowedCPUs=`, `CPUAffinity=` | Group or service level |
| `numactl --cpunodebind --membind` | CPU and memory placement on NUMA systems |
| `chrt -f -p <prio> <pid>` | Real-time priority (separate from affinity) |
| `/sys/devices/virtual/workqueue/cpumask` | Cpumask for unbound workqueues |

**Which Kernel Threads Can Be Moved**

| Kernel thread | Bound to a CPU? | How to handle |
| --- | --- | --- |
| `kthreadd` (PID 2) children, unbound (`kswapd`, `khugepaged`, `kcompactd`, `kworker/u*`) | No | `taskset -pc 0-1 <pid>`. Setting `kthreadd`'s own affinity makes *newly* created kernel threads inherit it |
| `ksoftirqd/N`, `migration/N`, `cpuhp/N`, `watchdog/N` | Yes (per-CPU) | Cannot be moved. Minimize the activity that wakes them |
| `kworker/N:M` (per-CPU workqueues) | Yes | Avoid triggering per-CPU work on RT CPUs. Their existence is normal |
| `rcuc/N`, `rcuo*`, `rcub/*` | Depends | Offloaded `rcuo*` threads can be pinned to housekeeping CPUs. `rcu_nocbs` moves callback work off RT CPUs |
| `irq/N-name` (threaded IRQ handlers) | Follows IRQ affinity | Change the IRQ's `smp_affinity`, not the thread's. Set the thread's RT priority separately |
| Unbound workqueues | No | Restrict with the workqueue cpumask |

**Example: Pinning an RT Thread (C)**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>

/* Create a SCHED_FIFO thread pinned to a single CPU. Returns 0 on success. */
int spawn_rt_thread(pthread_t *th, void *(*fn)(void *), void *arg, int cpu, int prio)
{
    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = prio };
    cpu_set_t set;

    CPU_ZERO(&set);
    CPU_SET(cpu, &set);

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    pthread_attr_setaffinity_np(&attr, sizeof set, &set);   /* pinned at creation */

    int rc = pthread_create(th, &attr, fn, arg);
    pthread_attr_destroy(&attr);
    return rc;                                              /* errno-style code */
}

int main(void)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE)) { perror("mlockall"); return 1; }
    /* spawn_rt_thread(&control_thread, control_loop, NULL, 2, 80); ... */
    return 0;
}
```

Pinning at creation avoids a window in which the thread runs on a housekeeping CPU. The calling process needs `CAP_SYS_NICE` (or suitable `RLIMIT_RTPRIO`) for real-time policies and `CAP_IPC_LOCK` (or `RLIMIT_MEMLOCK`) for `mlockall`.

**Example: Python Helper for Orchestration Scripts**

```python
import os

def pin_current_process(cpus: set[int]) -> None:
    os.sched_setaffinity(0, cpus)          # 0 = calling process

def isolated_cpus() -> set[int]:
    txt = open("/sys/devices/system/cpu/isolated").read().strip()
    out: set[int] = set()
    for part in filter(None, txt.split(",")):
        lo, _, hi = part.partition("-")
        out.update(range(int(lo), int(hi or lo) + 1))
    return out
```

**Threads Created by Libraries:** thread pools, DDS middleware, logging libraries, and language runtimes create threads that inherit the creator's affinity. Set the affinity of the process *before* it starts those threads, or pin them explicitly. Otherwise helper threads can land on, or remain on, real-time CPUs.

### Interrupt Steering

**Where Interrupts Come From**

```mermaid
flowchart LR
    DEV["Device raises MSI-X vector"] --> APIC["Interrupt controller routes by IRQ affinity mask"]
    APIC -->|"mask allows CPU 0-1"| HK["Housekeeping CPU: hard IRQ handler"]
    APIC -->|"mask allows CPU 2"| RT["RT CPU: hard IRQ handler"]
    HK --> SIRQ1["Softirq or NAPI poll on CPU 0-1"]
    RT --> SIRQ2["Softirq or threaded handler on CPU 2"]
    SIRQ1 --> RPS["RPS/RFS may forward packets to another CPU"]
    RPS --> APP["Application thread on its affined CPU"]
    SIRQ2 --> APP
```

**Per-IRQ Affinity Interfaces**

| Path | Purpose |
| --- | --- |
| `/proc/interrupts` | Per-CPU interrupt counts, IRQ number, controller, name |
| `/proc/irq/<N>/smp_affinity`, `smp_affinity_list` | Requested affinity (hex mask or CPU list) |
| `/proc/irq/<N>/effective_affinity`, `effective_affinity_list` | CPUs where the interrupt can actually be delivered (architecture dependent availability) |
| `/proc/irq/default_smp_affinity` | Default mask for IRQs registered later (hex mask) |
| `/proc/irq/<N>/node`, `affinity_hint` | NUMA node and driver hint |
| `/proc/softirqs` | Per-CPU softirq counts by type |
| `/sys/class/net/<dev>/device/msi_irqs/` | List of MSI/MSI-X IRQ numbers for a PCI NIC |

```bash
# Inspect and steer
grep -E 'eth0|CPU' /proc/interrupts
cat /proc/irq/45/smp_affinity_list
echo 0-1 > /proc/irq/45/smp_affinity_list          # steer IRQ 45 to housekeeping CPUs
cat /proc/irq/45/effective_affinity_list           # confirm where it lands
printf '%x\n' $(( (1<<0) | (1<<1) ))               # mask for CPUs 0-1 -> 3
echo 3 > /proc/irq/default_smp_affinity            # default for future IRQs
```

**Limits of Steering**

| Case | Behavior |
| --- | --- |
| Managed IRQs (multi-queue NVMe, many NIC queues) | Writes to `smp_affinity` fail (commonly `EIO`). The kernel assigns affinity per queue, and `isolcpus=managed_irq` biases it away from isolated CPUs |
| Per-CPU interrupts (local timer `LOC`, `RES`, `CAL`, `TLB`, performance counters) | Cannot be redirected. Reduce them with tickless mode and by avoiding IPI-generating operations |
| IRQ with a single-target hardware limitation | `effective_affinity` may be narrower than requested |
| Affinity written but reset later | `irqbalance` or a management daemon is overriding it |
| Interrupt remapping / x2APIC modes | Delivery constraints are platform specific [Unverified per platform] |

**irqbalance**

`irqbalance` redistributes IRQs across CPUs and will undo manual steering. Either stop it, or restrict it.

```bash
systemctl disable --now irqbalance
# Alternatively keep it but exclude RT CPUs (variable names depend on the irqbalance version)
# /etc/sysconfig/irqbalance or /etc/default/irqbalance:
IRQBALANCE_BANNED_CPULIST=2-3
# older versions: IRQBALANCE_BANNED_CPUS=0000000c
```

**Choosing Where Each Interrupt Goes** [Inference]

| Interrupt source | Placement | Reasoning |
| --- | --- | --- |
| Management NIC, USB, storage, GPU, audio | Housekeeping CPUs | Not latency critical, and they generate bursts of work |
| Fieldbus NIC (EtherCAT, TSN) or CAN used by a control loop | Dedicated RT CPU, or the housekeeping CPU if the NIC is polled by the RT thread | Locality benefits cache and wake-up time. Isolation benefits predictability. Measure both |
| Camera and accelerator completion IRQs | Compute CPUs | Keeps perception pipeline wake-ups near its consumers |
| Timer (local APIC) | Per-CPU, cannot be steered | Handled by tickless configuration |

**Network-Specific Steering**

| Mechanism | Interface | Effect |
| --- | --- | --- |
| Queue count | `ethtool -L eth0 combined N` | Number of RX/TX queue pairs, each with its own IRQ |
| RSS indirection table | `ethtool -X eth0 equal N`, `ethtool -X eth0 weight ...`, `ethtool -x eth0` to show | Spreads flows across a chosen set of RX queues |
| Flow steering rules | `ethtool -N eth0 flow-type udp4 dst-port 319 action 2` (NIC support dependent) | Sends specific flows (for example PTP or fieldbus traffic) to a specific queue |
| RPS | `/sys/class/net/eth0/queues/rx-N/rps_cpus` | Software spreading of RX processing across CPUs. Set to housekeeping CPUs, or `0` to disable |
| RFS / aRFS | `/proc/sys/net/core/rps_sock_flow_entries`, `rps_flow_cnt` | Steers packets toward the CPU of the consuming application |
| XPS | `/sys/class/net/eth0/queues/tx-N/xps_cpus` | Maps CPUs to TX queues |
| Threaded NAPI | `/sys/class/net/eth0/threaded` (value 1) | Runs NAPI polling in kernel threads that can be pinned and prioritized (kernel 5.12 or later, driver dependent) |
| Interrupt coalescing | `ethtool -C eth0 rx-usecs N` | Trades latency for fewer interrupts. Latency-critical queues usually use minimal coalescing |

```bash
# Example: send only PTP event traffic to queue 2, keep other RX queues on housekeeping CPUs
ethtool -L eth0 combined 3
ethtool -X eth0 equal 2                                    # general traffic -> queues 0-1
ethtool -N eth0 flow-type udp4 dst-port 319 action 2       # PTP event messages -> queue 2
# Steer queue IRQs: queues 0-1 to CPUs 0-1, queue 2 to CPU 2
irqs=($(ls /sys/class/net/eth0/device/msi_irqs))
echo 0 > /proc/irq/${irqs[0]}/smp_affinity_list
echo 1 > /proc/irq/${irqs[1]}/smp_affinity_list
echo 2 > /proc/irq/${irqs[2]}/smp_affinity_list
```

Queue-to-IRQ ordering and the presence of extra vectors (link, mailbox) differ by driver. Confirm names in `/proc/interrupts` before applying such a script.

**Softirq Considerations:** softirqs normally run on the CPU that took the interrupt, right after the hard handler. If network interrupts are steered to housekeeping CPUs, NET_RX processing follows them. On a PREEMPT_RT kernel, softirq work runs in the context of the task that raised it, with `ksoftirqd/N` handling the remainder, so RT tasks that send or receive packets can still execute network softirq code on their own CPU. Design the RT path to use dedicated queues or kernel-bypass paths where that matters.

### Tick, RCU, Timer, and Housekeeping Noise

**Tickless Operation (`nohz_full`)**

- The tick stops on a `nohz_full` CPU only when exactly one task is runnable on it. A second runnable task (including a kernel thread) restarts the tick.
- Use the kernel's tick-related tracepoints to find out why a tick was not stopped (for example `echo 1 > /sys/kernel/tracing/events/timer/tick_stop/enable`, then read `trace`). Typical reasons are a second runnable task, POSIX CPU timers, perf events, or scheduler clock activity [Unverified per version].
- Timers armed by the RT task itself still fire on its CPU. Use absolute `clock_nanosleep` for periodic work.

**RCU Offloading:** with `rcu_nocbs`, the CPU that queues RCU callbacks hands them to `rcuo*` threads. Pin those threads to housekeeping CPUs (or let the kernel place them via the housekeeping mask) so callback execution cannot preempt RT work.

**Runtime Knobs**

```bash
sysctl -w vm.stat_interval=10            # fewer vmstat updates (less per-CPU work)
sysctl -w kernel.numa_balancing=0        # avoid NUMA balancing faults
sysctl -w vm.swappiness=0
sysctl -w kernel.nmi_watchdog=0
sysctl -w kernel.watchdog_cpumask=0-1    # restrict lockup watchdog to housekeeping CPUs (if supported)
echo 0 > /sys/kernel/mm/ksm/run          # no KSM scanning
echo never > /sys/kernel/mm/transparent_hugepage/enabled
echo performance | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
# Restrict unbound workqueues (kworker/u*) to housekeeping CPUs: mask for CPUs 0-1 is 3
echo 3 > /sys/devices/virtual/workqueue/cpumask
```

**Avoiding Self-Inflicted IPIs from RT Tasks**

| RT-path behavior | Consequence | Alternative |
| --- | --- | --- |
| `munmap`, `mprotect`, thread exit in a multi-threaded process that spans CPUs | TLB shootdown IPIs to every CPU that ran the address space | Allocate once, never unmap on the RT path |
| `mlockall` called after threads started | Page-table churn | Call at process start |
| Frequent cross-CPU wake-ups of RT threads | Reschedule IPIs | Use lock-free queues and polling on dedicated cores where justified |
| `perf` sampling, `ptrace`, `/proc` scraping that targets RT threads | Function-call IPIs | Collect from housekeeping CPUs and only when diagnosing |

### Memory, Cache, and Bandwidth Isolation

CPU masks do not isolate shared resources. Add the following where hardware supports it.

| Technique | Mechanism |
| --- | --- |
| NUMA placement | `numactl --cpunodebind=0 --membind=0`, and keep devices on the same node |
| Locked memory | `mlockall`, pre-faulted stacks, pre-allocated heaps, no swap |
| Huge pages | Reserve at boot, back RT buffers with them to reduce TLB misses |
| Cache partitioning (Intel RDT/CAT, Arm MPAM) | Resource control filesystem (`resctrl`) assigns L3 ways to groups of tasks |
| Memory-bandwidth allocation (Intel MBA) | `resctrl` schemata throttle bandwidth of noisy groups |
| SMT | Disable, or place both siblings in the same partition |
| Idle states | `/dev/cpu_dma_latency` (write `0`, keep the file descriptor open) limits C-state depth while the process lives |

```bash
# Intel RDT example (hardware dependent): give the RT group exclusive L3 ways
mount -t resctrl resctrl /sys/fs/resctrl 2>/dev/null || true
mkdir -p /sys/fs/resctrl/rt
echo "L3:0=0xf0" > /sys/fs/resctrl/rt/schemata      # L3 ways 4-7 on cache domain 0 (contiguous mask)
echo 2-3         > /sys/fs/resctrl/rt/cpus_list     # assign CPUs 2-3 to the group
cat /sys/fs/resctrl/info/L3/cbm_mask                # full mask and way count of this CPU
```

The fraction of L3 capacity assigned to a group is the number of set bits in its capacity bitmask divided by the number of ways. Masks must be contiguous, and exclusivity depends on how the remaining groups are configured.

### Isolation under PREEMPT_RT, Dual Kernel, Containers, and Virtualization

**PREEMPT_RT:** interrupt handlers run as kernel threads named `irq/<N>-<name>` that follow the IRQ's affinity. Pin the interrupt (not the thread) to the right CPU, then set the thread's `SCHED_FIFO` priority with `chrt -f -p`. Keep application priorities below the IRQ threads that the control loop depends on, and avoid priority 99 for applications.

| Component | Suggested SCHED_FIFO priority pattern [Inference] |
| --- | --- |
| Fieldbus NIC IRQ thread | 85–95 |
| Control loop thread | 70–85 |
| Lower-rate RT threads (estimators, planners) | 30–60 |
| Default IRQ threads | 50 |

**Dual Kernel (for example Xenomai Cobalt or EVL):** interrupts are delivered first to the real-time core, which handles its own devices ahead of Linux. Isolation still matters for two reasons: Linux's own hard-IRQ-off regions on a core delay real-time interrupt delivery, and real-time threads still compete with Linux activity for caches and execution resources. Restrict the real-time core to chosen CPUs where the framework supports it (for example the `xenomai.supported_cpus` boot parameter in Xenomai 3) and keep Linux housekeeping off those CPUs.

**Containers**

```bash
docker run --rm \
  --cap-add=SYS_NICE --cap-add=IPC_LOCK \
  --ulimit rtprio=95 --ulimit memlock=-1 \
  --cpuset-cpus=2,3 --cpuset-mems=0 \
  my-rt-image /opt/robot/bin/rt_controller
```

- `--cpuset-cpus` restricts where the container's processes run. It does **not** steer IRQs or stop other containers and the host from using those CPUs. Host-level isolation must still be configured.
- Kubernetes: use the `static` CPU Manager policy with Guaranteed-QoS pods requesting integer CPU counts, reserve housekeeping CPUs (`reservedSystemCPUs`), and enable the Topology Manager. IRQ steering and `isolcpus`/`nohz_full` remain node-level configuration.
- Cgroup v1 real-time group scheduling and cgroup v2 RT budgets are distribution and version dependent. Verify on the target platform.

**KVM/libvirt Guests**

```xml
<cputune>
  <vcpupin vcpu='0' cpuset='2'/>
  <vcpupin vcpu='1' cpuset='3'/>
  <emulatorpin cpuset='0-1'/>
  <iothreadpin iothread='1' cpuset='0-1'/>
  <vcpusched vcpus='0-1' scheduler='fifo' priority='1'/>
</cputune>
<memoryBacking><hugepages/><locked/></memoryBacking>
```

Pin vCPU threads to isolated host cores and keep emulator and I/O threads on housekeeping cores. Apply isolation inside the guest as well (its own `isolcpus`, `nohz_full`, IRQ steering). Device passthrough (PCI, SR-IOV) keeps interrupt handling off the hypervisor's software paths, with the guest receiving interrupts through the platform's interrupt-remapping and posted-interrupt features where available.

### Automation: Applying a Configuration

```bash
#!/usr/bin/env bash
# apply-rt-isolation.sh: run as root after boot (for example from a systemd oneshot unit)
set -euo pipefail

HK_LIST="0-1"; HK_MASK=3          # housekeeping CPUs
RT_CPU=2                          # dedicated RT CPU for the fieldbus NIC queue
NIC="eth0"

systemctl disable --now irqbalance 2>/dev/null || true

# 1. Default and existing IRQ affinities -> housekeeping (failures are expected for managed IRQs)
echo "$HK_MASK" > /proc/irq/default_smp_affinity
for d in /proc/irq/[0-9]*; do
  echo "$HK_LIST" > "$d/smp_affinity_list" 2>/dev/null || echo "skip irq ${d##*/}" >&2
done

# 2. Fieldbus NIC queue 0 IRQ -> RT CPU (verify queue-to-IRQ mapping for your driver)
first_irq="$(ls /sys/class/net/$NIC/device/msi_irqs | head -n1)"
echo "$RT_CPU" > "/proc/irq/$first_irq/smp_affinity_list"

# 3. Kernel threads: move unbound ones to housekeeping, and make future ones inherit it
taskset -pc "$HK_LIST" 2 >/dev/null                         # kthreadd
ps -o pid=,comm= --ppid 2 | awk '$2 !~ /^irq\// {print $1}' | while read -r pid; do
  taskset -pc "$HK_LIST" "$pid" >/dev/null 2>&1 || true     # per-CPU threads refuse; ignored
done

# 4. Workqueues, sysctls, governors
echo "$HK_MASK" > /sys/devices/virtual/workqueue/cpumask 2>/dev/null || true
sysctl -qw vm.stat_interval=10 kernel.numa_balancing=0 vm.swappiness=0 kernel.nmi_watchdog=0
echo never > /sys/kernel/mm/transparent_hugepage/enabled 2>/dev/null || true
for g in /sys/devices/system/cpu/cpu[0-9]*/cpufreq/scaling_governor; do
  [ -w "$g" ] && echo performance > "$g"
done

# 5. Report where IRQs actually landed
grep -H . /proc/irq/*/effective_affinity_list 2>/dev/null | head -n 50
```

Run the script after the NIC driver loads and after any service that re-binds IRQs. NIC IRQ numbers can change across boots, so derive them at runtime from `msi_irqs` or from names in `/proc/interrupts`, never hard-code them.

### Measurement and Validation

**Tools**

| Tool | Purpose |
| --- | --- |
| `/proc/interrupts`, `/proc/softirqs` (sampled twice, diffed) | Which interrupts and softirqs hit each CPU, and at what rate |
| `rtla osnoise top -c 2-3` | Measures noise stolen from a busy-loop task per CPU, broken down by source |
| `rtla timerlat top -a 60 -c 2-3` | Timer wake-up latency with automatic cause analysis when a threshold is exceeded |
| `cyclictest -m -Sp99 -i200 -a 2-3 -t 2` | Wake-up latency of RT threads on the isolated CPUs |
| `hwlat` tracer (ftrace) | Detects firmware/SMI stalls invisible to the kernel |
| ftrace events (`irq`, `irq_vectors`, `sched`, `timer:tick_stop`) | Identifies what ran on the isolated CPU and why |
| `bpftrace` | Ad-hoc counting of interrupt and scheduler events per CPU |
| `perf sched`, `perf stat` | Scheduler and event statistics |
| `turbostat` | CPU frequency, C-state residency, and SMI counts on x86 |

**Noise Measurement and Tracing**

```bash
# Count interrupt handlers on CPU 2 by name for 10 seconds
sudo bpftrace -e 'tracepoint:irq:irq_handler_entry /cpu == 2/ { @[str(args->name)] = count(); }
                  interval:s:10 { exit(); }'

# Trace everything that interrupts CPU 2 (cpumask 4 = CPU 2)
cd /sys/kernel/tracing
echo 4 > tracing_cpumask
echo 1 > events/irq/enable
echo 1 > events/irq_vectors/enable        # x86 IPIs and local timer vectors
echo 1 > events/sched/sched_switch/enable
cat trace_pipe | head -n 200

# Kernel-integrated noise analysis
sudo rtla osnoise top -c 2-3 -d 10m
```

**Example: Audit Script Producing JSON (Python)**

```python
#!/usr/bin/env python3
"""Audit CPU isolation. Prints one JSON document. Run as root for full coverage."""
import glob, json, os, re, time

def cpulist(txt):
    out = set()
    for part in filter(None, txt.strip().split(",")):
        lo, _, hi = part.partition("-")
        out.update(range(int(lo), int(hi or lo) + 1))
    return out

def read(p, default=""):
    try:
        return open(p).read().strip()
    except OSError:
        return default

iso = cpulist(read("/sys/devices/system/cpu/isolated"))
ncpu = os.cpu_count()

def irq_counts():
    counts = {}
    with open("/proc/interrupts") as f:
        f.readline()
        for line in f:
            p = line.split()
            if not p:
                continue
            vals = p[1:1 + ncpu]
            if len(vals) == ncpu and all(v.isdigit() for v in vals):
                counts[p[0].rstrip(":")] = [int(v) for v in vals]
    return counts

# 1. Interrupt rates on isolated CPUs over a 5 s window
a = irq_counts(); time.sleep(5); b = irq_counts()
rates = {}
for k in b:
    if k in a:
        r = sum((b[k][c] - a[k][c]) for c in iso) / 5.0
        if r > 0:
            rates[k] = round(r, 2)

# 2. IRQs whose effective affinity includes an isolated CPU
irq_viol = []
for d in glob.glob("/proc/irq/[0-9]*"):
    eff = cpulist(read(d + "/effective_affinity_list") or read(d + "/smp_affinity_list"))
    if eff & iso:
        irq_viol.append({"irq": int(os.path.basename(d)), "cpus": sorted(eff & iso)})

# 3. Tasks currently running on isolated CPUs
tasks = []
for d in glob.glob("/proc/[0-9]*"):
    try:
        raw = open(d + "/stat").read()
        comm = raw[raw.index("(") + 1: raw.rindex(")")]
        rest = raw[raw.rindex(")") + 2:].split()      # rest[0] is field 3 (state)
        flags, cpu = int(rest[6]), int(rest[36])      # fields 9 (flags) and 39 (processor)
        if cpu in iso:
            tasks.append({
                "pid": int(os.path.basename(d)), "comm": comm, "cpu": cpu,
                "kthread": bool(flags & 0x00200000),
                "rt_prio": int(rest[37]), "policy": int(rest[38]),
                "allowed": re.sub(r"\s+", "", read(d + "/status").split("Cpus_allowed_list:")[-1].split("\n")[0]),
            })
    except (OSError, ValueError, IndexError):
        continue

print(json.dumps({
    "cmdline": read("/proc/cmdline"),
    "isolated": sorted(iso),
    "nohz_full": sorted(cpulist(read("/sys/devices/system/cpu/nohz_full"))),
    "interrupt_rates_per_s_on_isolated": rates,
    "irq_affinity_violations": irq_viol,
    "tasks_on_isolated": tasks,
}, indent=2))
```

**Output** (illustrative format; values are not a benchmark)

```json
{
  "isolated": [2, 3],
  "nohz_full": [2, 3],
  "interrupt_rates_per_s_on_isolated": { "LOC": 0.4, "ETH0-TXRX-0": 1000.0 },
  "irq_affinity_violations": [ { "irq": 129, "cpus": [2] } ],
  "tasks_on_isolated": [
    { "pid": 4120, "comm": "rt_controller", "cpu": 2, "kthread": false, "rt_prio": 80, "policy": 1, "allowed": "2" },
    { "pid": 22, "comm": "migration/2", "cpu": 2, "kthread": true, "rt_prio": 99, "policy": 1, "allowed": "2" }
  ]
}
```

The `ETH0-TXRX-0` entry corresponds to the intentionally steered fieldbus queue, and `migration/2` is a per-CPU thread that is expected to exist but should stay idle. `LOC` near zero indicates the tick is suppressed.

**Validation Methodology**

- Measure under realistic load that includes the full software stack (network traffic, storage, perception, logging), not an idle system.
- Run long enough to capture rare events (hours to days is common practice), and record the maximum, the high percentiles, and the histogram tail rather than the average.
- Compare against a non-isolated baseline to demonstrate improvement ($\eta$).
- Re-validate after any change to kernel, firmware, drivers, NIC configuration, or workload.

**Example: Machine-Readable Acceptance Criteria**

```json
{
  "isolated_cpus": "2-3",
  "tests": [
    "cyclictest -m -Sp99 -i200 -a 2-3 -t 2 -D 24h",
    "rtla osnoise top -c 2-3 -d 1h"
  ],
  "load": ["stress-ng --cpu 4 --io 4 --vm 2", "network and perception pipeline at nominal rate"],
  "pass": {
    "max_latency_us": 100,
    "max_single_noise_us": 20,
    "irq_affinity_violations": 0,
    "unexpected_tasks_on_isolated": 0
  },
  "notes": "Thresholds are project-specific design choices"
}
```

### Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Isolated CPU still shows `LOC` interrupts at kHz rates | `nohz_full` not active, or a second runnable task shares the CPU | Check `/sys/devices/system/cpu/nohz_full`, run one task per CPU, inspect `tick_stop` trace events |
| Low-rate `LOC` or timer activity remains | Residual tick on older kernels, or POSIX CPU timers and perf events | Remove timers and profilers from RT CPUs. Check kernel version behavior |
| Writing `smp_affinity` returns an I/O error | Managed IRQ, or an IRQ that cannot be moved | Use `isolcpus=managed_irq`, change queue counts so fewer queues exist, or accept per-queue placement |
| IRQ affinities revert after a while | `irqbalance` or a tuning daemon running | Disable it or ban the RT CPUs |
| `kworker/N:M` activity on an isolated CPU | Work queued from that CPU to a per-CPU workqueue | Avoid the triggering operation on RT CPUs, such as file I/O or memory-management calls from RT threads |
| `rcuop`/`rcuog` threads active on RT CPUs | Offload threads placed on isolated CPUs | Pin them to housekeeping CPUs, check `rcu_nocbs` and the housekeeping mask |
| `TLB`/`CAL` IPIs seen on isolated CPUs | Other CPUs unmapping shared memory, or running cross-CPU function calls | Reduce `munmap`/`mprotect`, avoid thread churn in multi-threaded RT processes, check profilers |
| New helper threads appear on RT CPUs | Library threads inherited the RT process's affinity | Pin the process before creating threads, or set per-thread affinity explicitly |
| Large rare spikes not visible in traces | SMI, thermal throttling, or deep C-states | Use `hwlat`, firmware settings, `/dev/cpu_dma_latency`, fixed frequency |
| Execution time inflates only under neighbor load | Shared cache or memory bandwidth contention | Cache and bandwidth partitioning, NUMA placement, reduce neighbors |
| cpuset isolated partition shows invalid | Overlapping exclusive CPUs, parent not a partition root, or a systemd-managed conflict | Read `cpuset.cpus.partition` for the reason, restructure cgroups, use systemd `AllowedCPUs` |
| `nohz_full` or `isolcpus` rejected at boot | All CPUs listed, or the boot CPU included | Keep at least one housekeeping CPU, and CPU 0 where required |

### Pitfalls and Design Rules

- **Isolation is not exclusivity:** `isolcpus=domain` only keeps the scheduler from placing *unpinned* tasks there. Explicitly pinned tasks, kernel threads, and interrupts can still use the CPU.
- **Priority starvation:** an RT task that never blocks can starve kernel threads on its CPU (`rcuc`, `ksoftirqd`, `migration`, IRQ threads). Keep RT throttling (`kernel.sched_rt_runtime_us`) enabled unless the cores are isolated and a watchdog exists.
- **Moving too much:** over-isolating wastes throughput and can overload housekeeping CPUs, which then delay the interrupts and RCU work they now carry. Measure the housekeeping side too.
- **Hidden shared state:** cache, memory bandwidth, SMT siblings, and power management couple "isolated" CPUs to the rest of the system.
- **Per-boot variability:** IRQ numbers, queue mappings, and PIDs change across boots and driver reloads. Configuration scripts must discover them at runtime.
- **Security trade-offs:** disabling CPU vulnerability mitigations or SMT changes the platform's security posture. Make those decisions explicitly, not as a side effect of tuning guides.
- **Debug options:** lockdep, KASAN, and heavy tracing add latency. Qualify latency on a production configuration.
- **Documentation drift:** parameter semantics (`isolcpus` flags, cpuset partition rules, residual tick behavior) have changed across kernel releases. Treat published numbers and recipes as starting hypotheses [Unverified for your kernel].

**Conclusion**

Reliable real-time behavior on a general-purpose multicore system depends on removing everything that can run on the real-time cores besides the real-time threads themselves. The recipe has four parts: boot-time isolation (`isolcpus`, `nohz_full`, `rcu_nocbs`, `irqaffinity`), runtime partitioning (cpusets, systemd, workqueue masks, kernel-thread pinning), explicit interrupt steering (per-IRQ affinity, queue and RSS configuration, irqbalance control), and application discipline (pinning at thread creation, locked memory, no IPI-generating calls). Cache, bandwidth, SMT, and firmware interference require separate controls. The result is accepted only after long-duration measurement under realistic load shows the isolated CPUs are quiet.

**Related Topics**

- PREEMPT_RT internals: threaded IRQs, sleeping spinlocks, and priority inheritance
- Dual-kernel interrupt pipelines (Dovetail, I-pipe) and out-of-band interrupt delivery
- Linux scheduler domains, EEVDF/CFS load balancing, and `SCHED_DEADLINE` admission control
- cgroup v2 cpuset controller and systemd resource-control integration
- Intel RDT (CAT, MBA) and Arm MPAM resource partitioning via `resctrl`
- NIC architecture: RSS, flow steering, XDP/AF_XDP, DPDK-style polling, and TSN hardware offloads
- Interrupt controller architectures: APIC/x2APIC, GIC, MSI/MSI-X, interrupt remapping
- NUMA topology, memory placement, and huge-page management for deterministic latency
- Tracing for latency analysis: `rtla`, ftrace, `trace-cmd`, `bpftrace`, `perf`
- Isolation in Kubernetes: CPU Manager, Topology Manager, and node tuning for real-time workloads