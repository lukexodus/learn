## Real Time Constraints in Containers


### Overview

A **real-time system** is one whose correctness depends on the time at which a result is produced, not only on its value. A **deadline** is the latest instant by which a task must complete. A **container** is an ordinary Linux process tree isolated by kernel **namespaces** (restricted visibility) and limited by **control groups (cgroups)** (restricted resources). It shares the host kernel. Because a container is just processes under the host scheduler, **a container adds little CPU overhead but inherits every real-time property, and every real-time deficiency, of the host kernel**.

Real-time behavior in a container therefore depends on layers that must all cooperate:

| Layer | Real-time responsibility | Failure effect |
| --- | --- | --- |
| Hardware and firmware | Predictable interrupts, no long SMIs (System Management Interrupts), stable clocks, controlled power states | Unexplained latency spikes outside software control |
| Host kernel | Preemptible kernel (PREEMPT_RT), scheduler policy support, interrupt threading, timer behavior | Unbounded kernel latency |
| Host configuration | CPU isolation, IRQ affinity, frequency and idle-state control, memory locking policy | Interference from housekeeping and other workloads |
| Container engine and cgroups | Permit real-time scheduling classes, bandwidth limits, CPU pinning | Scheduler calls rejected, throttling, migration |
| Container image and application | Correct scheduling calls, locked and pre-faulted memory, no blocking in the critical path | Page faults, allocation stalls, priority inversion |
| Middleware | Real-time-safe transports and executors | Jitter introduced above the OS |

**Hard real-time** means a missed deadline is a failure with severe consequences (a servo loop, a safety function). **Firm** and **soft** real-time tolerate occasional or graceful misses (video pipelines, perception, UI). Containers can host **soft and many firm real-time** workloads when the host is tuned. For **hard real-time** and **safety functions**, treat containers as an unproven dependency unless the whole stack has been validated for that purpose, and keep safety-critical functions independent of the container stack.

The central quantity is **latency**, the delay between an event and the response, and especially its **worst case**, not its average:

$$L_{response} = L_{hw} + L_{irq} + L_{sched} + L_{app}$$

where $L_{hw}$ is hardware and firmware delay, $L_{irq}$ is interrupt handling delay, $L_{sched}$ is the time until the scheduler runs the task, and $L_{app}$ is application processing time. A deadline $D$ is met when the worst observed or bounded $L_{response}$ satisfies:

$$L_{response}^{worst} \le D$$

**Jitter** is the variation of a periodic task's actual activation time from its ideal time. For period $T$ and measured wake-up times $t_k$:

$$J_k = t_k - (t_0 + kT)$$

Averages hide the tail. Real-time engineering uses maxima and high percentiles (99.9%, 99.99%, observed maximum) over long runs under load.

### Why Containers Do Not Change the Real-Time Picture

| Misconception | Reality |
| --- | --- |
| "Containers are virtualized, so they add scheduling overhead" | CPU-bound code runs natively on the host CPU. There is no hypervisor or guest scheduler |
| "A container has its own scheduler" | It uses the host kernel's scheduler. Real-time classes, priorities, and affinity are host-global |
| "Container isolation gives timing isolation" | Namespaces isolate visibility, not time. Isolation of CPU time requires cgroup configuration and CPU partitioning |
| "A real-time kernel inside the image makes it real-time" | A container has no kernel of its own. Only the **host** kernel matters |
| "Network and storage are the same as bare metal" | Bridges, NAT, overlay filesystems, and logging drivers add paths and jitter (see Networking and Storage sections) |
| "Resource limits guarantee timing" | cgroup limits cap consumption. They can also introduce throttling that causes missed deadlines |

Two timing-relevant facts follow:

1. **Priorities are global.** A SCHED_FIFO priority-50 thread in one container preempts a priority-40 thread in another, and preempts any non-real-time process anywhere on that CPU. A misbehaving real-time container can starve the host, including `sshd`, watchdogs, and other containers.
2. **Isolation must be constructed**, using dedicated CPU cores, interrupt steering, and memory policy configured on the host.

### Linux Real-Time Fundamentals

#### Scheduling Policies

| Policy | Class | Behavior | Typical use |
| --- | --- | --- | --- |
| `SCHED_OTHER` (normal) | Fair | Completely Fair Scheduler (CFS) or EEVDF in recent kernels, nice values | General processes |
| `SCHED_BATCH` / `SCHED_IDLE` | Fair | Throughput-oriented / lowest priority | Background work |
| `SCHED_FIFO` | Real-time | Fixed priority 1 to 99, runs until it blocks, yields, or is preempted by higher priority | Control loops, drivers |
| `SCHED_RR` | Real-time | Like FIFO with time slices among equal priority | Equal-priority real-time peers |
| `SCHED_DEADLINE` | Deadline | Earliest Deadline First with runtime, deadline, and period parameters and admission control | Periodic tasks with known budgets |

A **SCHED_FIFO** task at higher priority than every other runnable task on its CPU runs indefinitely if it never blocks. A tight loop at real-time priority can lock up a CPU, and without real-time throttling or isolation, the whole machine.

**SCHED_DEADLINE** tasks declare `(runtime, deadline, period)` with $runtime \le deadline \le period$. The kernel performs **admission control** so total utilization is feasible. For $n$ tasks on one CPU, the necessary utilization condition is:

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

where $C_i$ is the runtime budget and $T_i$ the period. The kernel's global-EDF admission test on multiple CPUs is more conservative and depends on configuration, and its interaction with cgroups has restrictions (see the cgroup section).

**Example** (inspect and set policies)

```bash
chrt -m                                    # list priority ranges per policy
chrt -f -p 50 $$                           # set current shell to SCHED_FIFO priority 50 (needs privilege)
chrt -p $$                                 # show policy and priority
ps -eLo pid,tid,cls,rtprio,pri,psr,comm | awk '$3=="FF" || $3=="RR"'
```

**Output** (illustrative)



```
SCHED_OTHER min/max priority    : 0/0
SCHED_FIFO min/max priority     : 1/99
SCHED_RR min/max priority       : 1/99
SCHED_DEADLINE min/max priority : 0/0
```

#### Preemption Models and PREEMPT_RT

Standard Linux kernels offer several preemption models. They determine how long a high-priority task may wait while the kernel executes non-preemptible code.

| Model | Config | Worst-case latency character |
| --- | --- | --- |
| No forced preemption (server) | `PREEMPT_NONE` | Highest throughput, longest latencies |
| Voluntary preemption (desktop) | `PREEMPT_VOLUNTARY` | Preemption at explicit points |
| Low-latency (preemptible kernel) | `PREEMPT` | Kernel code preemptible except in critical sections |
| Full real-time | `PREEMPT_RT` | Interrupt handlers threaded, spinlocks become sleeping locks (rt_mutex with priority inheritance), most kernel code preemptible |

`PREEMPT_RT` was merged into the mainline kernel in version 6.12 as a configurable option, and distributions offer real-time kernels (for example Ubuntu Pro real-time kernel, Debian `linux-image-rt`, RHEL for Real Time, SUSE Linux Enterprise Real Time, and board-vendor kernels). Availability, patch level, and driver compatibility vary by distribution, kernel version, and hardware platform. Not every out-of-tree driver (including some GPU and vendor drivers) is compatible with every `PREEMPT_RT` kernel, so verify support for your hardware stack.

```bash
uname -v                       # contains "PREEMPT_RT" on an RT kernel
cat /sys/kernel/realtime       # prints 1 on a PREEMPT_RT kernel
zcat /proc/config.gz | grep -E 'CONFIG_PREEMPT(_RT|_DYNAMIC)?='
```

On a PREEMPT_RT kernel, interrupt handlers run as kernel threads (`irq/NN-name`) with SCHED_FIFO priorities, so their ordering relative to your application threads can be tuned with `chrt`.

```mermaid
flowchart TB
    subgraph HW["Hardware"]
        EV["External event (timer, sensor, fieldbus)"]
        SMI["SMI / firmware interrupts (uncontrollable by OS)"]
    end
    subgraph K["Host kernel (PREEMPT_RT)"]
        IRQ["Threaded IRQ handler (irq/NN-eth0)"]
        SCH["Scheduler (SCHED_FIFO / SCHED_DEADLINE)"]
        CG["cgroup constraints (cpuset, cpu, memory)"]
    end
    subgraph C["Container (just processes)"]
        RT["Real-time thread (pinned, mlockall, pre-faulted)"]
        NRT["Non-real-time threads (logging, UI)"]
    end
    EV --> IRQ
    SMI -.->|"adds latency"| SCH
    IRQ --> SCH
    CG --> SCH
    SCH --> RT
    SCH --> NRT
    RT --> OUT["Actuator / bus write before deadline"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img" aria-labelledby="rt-title">
<title id="rt-title">Latency Budget Stack for a Containerized Control Loop (svg_diagram)</title>
<rect x="8" y="8" width="844" height="384" rx="10" fill="#f8f9fb" stroke="#444" stroke-width="1.5" />
<text x="430" y="32" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Latency Budget Stack for a Containerized Control Loop (svg_diagram)</text>
<rect x="40" y="55" width="520" height="44" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="300" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Application work: algorithm, serialization, allocation (bounded by design)</text>
<rect x="40" y="105" width="520" height="44" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="300" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Container and cgroup effects: throttling, CPU migration, page faults</text>
<rect x="40" y="155" width="520" height="44" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="300" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Scheduler wake-up latency (isolated core, SCHED_FIFO)</text>
<rect x="40" y="205" width="520" height="44" rx="5" fill="#fef9c3" stroke="#854d0e" />
<text x="300" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Kernel preemption and interrupt handling (PREEMPT_RT)</text>
<rect x="40" y="255" width="520" height="44" rx="5" fill="#fee2e2" stroke="#991b1b" />
<text x="300" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Hardware: SMIs, power states, cache and bus contention</text>
<rect x="600" y="55" width="220" height="244" rx="6" fill="#fff7ed" stroke="#9a3412" />
<text x="710" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Deadline D</text>
<text x="710" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Sum of worst cases of</text>
<text x="710" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">all layers must stay</text>
<text x="710" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">below the deadline</text>
<text x="710" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">A container only affects</text>
<text x="710" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">the top two layers directly;</text>
<text x="710" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">the lower layers belong to</text>
<text x="710" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">the host and hardware</text>
<rect x="40" y="315" width="780" height="60" rx="6" fill="#ecfeff" stroke="#155e75" />
<text x="430" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Validate end to end: measure worst-case latency on the target, under load, for long durations</text>
<text x="430" y="360" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Averages and short tests do not demonstrate real-time behavior</text>
</svg>

### Sources of Latency and Jitter

| Source | Mechanism | Mitigation |
| --- | --- | --- |
| **Scheduler interference** | Other tasks run on the same CPU | Dedicate cores (`isolcpus`, cpusets), pin threads |
| **Interrupts** | Device IRQs preempt the running task | Steer IRQs away (`/proc/irq/*/smp_affinity`), threaded IRQs with tuned priorities |
| **SMIs** | Firmware takes control of the CPU, invisible to the OS | Choose platforms with minimal SMI use, disable firmware features that trigger them, measure with `hwlat` |
| **CPU frequency scaling** | Frequency transitions and low-frequency operation stretch execution time | Performance governor, fixed frequency |
| **C-states (idle states)** | Waking from deep idle takes microseconds to milliseconds | Limit idle depth (`cpu_dma_latency`, `intel_idle.max_cstate`, `processor.max_cstate`, `idle=poll` at an energy cost) |
| **Page faults** | First touch or reclaimed pages block in the kernel | `mlockall`, pre-fault memory, disable swap |
| **Memory allocation** | `malloc` may take locks or call into the kernel | Pre-allocate, use real-time allocators or pools |
| **Cache and memory-bandwidth contention** | Noisy neighbors evict cache lines and saturate memory buses | Cache partitioning (Intel RDT/CAT, Arm MPAM where available), core and NUMA placement |
| **NUMA effects** | Remote memory access latency | Bind CPU and memory to the same node |
| **Priority inversion** | Low-priority holder blocks a high-priority waiter | Priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`) |
| **Timer tick** | Periodic tick interrupts the running task | `nohz_full` on isolated cores |
| **RCU callbacks and kernel threads** | Housekeeping work lands on isolated cores | `rcu_nocbs`, `kthread_cpus`, `irqaffinity` |
| **Logging and I/O** | Blocking writes in the critical path | Asynchronous logging, ring buffers, memory-backed logs |
| **cgroup throttling** | CPU quota exhausted, tasks stopped until next period | Remove CFS quota for RT workloads, use cpusets instead |
| **Network path** | Bridge, NAT, conntrack, user-space proxies | Host networking, dedicated NICs, TSN (see Networking) |
| **Container start and image pull** | Heavy I/O and CPU during container lifecycle events | Schedule outside the control window, preload images |

### Container Mechanisms That Affect Real-Time Behavior

#### Capabilities and Scheduling Permissions

By default, containers cannot set real-time scheduling policies. The relevant controls are:

| Control | Role |
| --- | --- |
| `CAP_SYS_NICE` | Allows setting real-time policies, raising priorities, and setting CPU affinity for other processes |
| `RLIMIT_RTPRIO` | Maximum real-time priority an unprivileged process may set |
| `RLIMIT_MEMLOCK` | Maximum locked memory for `mlock` and `mlockall` (unprivileged) |
| `CAP_IPC_LOCK` | Bypasses the memlock limit |
| `RLIMIT_NICE` | Lowest nice value an unprivileged process may set |
| `CAP_SYS_RAWIO` / `CAP_SYS_ADMIN` | Broader powers often requested by examples but rarely required, avoid |

**Example** (grant only what is needed)

```bash
docker run -d --name controller \
  --init \
  --cap-add SYS_NICE \
  --ulimit rtprio=95 \
  --ulimit memlock=-1:-1 \
  --cpuset-cpus 2,3 \
  --cpuset-mems 0 \
  --memory 1g --memory-swap 1g \
  --cap-drop ALL --cap-add SYS_NICE --cap-add IPC_LOCK \
  --security-opt no-new-privileges:true \
  ghcr.io/example/controller:1.0.0
```

Notes on this command:

- `--ulimit memlock=-1:-1` removes the lock limit (unlimited). Pair it with a memory limit, because a locked-memory process cannot be reclaimed.
- Setting `--memory-swap` equal to `--memory` disables swap for the container (the combined limit leaves no swap allowance). Host swap policy also matters.
- `--cap-drop ALL` followed by explicit `--cap-add` keeps the set minimal. The earlier standalone `--cap-add SYS_NICE` is redundant once re-added, and is shown only to illustrate that capability flags are cumulative and order-insensitive.
- Daemon-level default ulimits can be set in `daemon.json` (`default-ulimits`), but per-container values are preferable for auditability.

A **rootless** engine cannot raise a user's real-time limits beyond what the host grants that user (through `/etc/security/limits.d/` or `systemd` unit settings), so rootless real-time containers need host-side configuration, and some setups cannot support them. Test on the target.



```
# /etc/security/limits.d/99-rt.conf (host)
@realtime  -  rtprio   95
@realtime  -  memlock  unlimited
@realtime  -  nice     -20
```

#### The cgroup `cpu` Controller and Real-Time Tasks

The `cpu` controller limits CPU time for fair-class tasks through **bandwidth control**:

| cgroup v2 file | Meaning |
| --- | --- |
| `cpu.max` | `quota period` in microseconds, for example `50000 100000` means 0.5 CPU, `max 100000` means no limit |
| `cpu.weight` | Relative share (1 to 10000, default 100) under contention |
| `cpu.uclamp.min` / `cpu.uclamp.max` | Utilization clamping hints for the scheduler and frequency governor |

**CFS bandwidth throttling** (`--cpus`, `--cpu-quota`) stops all tasks in a cgroup once their quota is used in a period, and resumes at the next period boundary. For a control task that needs to run every millisecond, a 100 ms period with a 50 ms quota can stop it for up to tens of milliseconds, producing large jitter even when the machine is idle:

$$T_{stall}^{max} \le P - Q$$

where $P$ is the bandwidth period and $Q$ the quota used before throttling starts. Do not apply `--cpus` or `--cpu-quota` to latency-critical containers. Use **cpuset pinning** to reserve cores instead, and let the real-time scheduling class govern ordering.

Real-time class tasks are accounted differently by cgroup version:

| cgroup version | Real-time group scheduling |
| --- | --- |
| v1 | `cpu.rt_runtime_us` and `cpu.rt_period_us` allocate real-time runtime to a cgroup. A cgroup with zero `rt_runtime_us` cannot run real-time tasks when `CONFIG_RT_GROUP_SCHED` is enabled, which is the cause of the classic Docker failure `cannot set real-time scheduling` |
| v2 | Mainline kernels historically have no real-time group scheduling in the `cpu` controller. When `CONFIG_RT_GROUP_SCHED` is enabled, the cgroup v2 `cpu` controller cannot be enabled for processes with real-time policies in some kernel versions, so distributions generally disable `CONFIG_RT_GROUP_SCHED` for compatibility |

Behavior here differs across kernel versions and distribution configurations, so check `zgrep RT_GROUP_SCHED /proc/config.gz` and test setting a policy from inside the container.

**Global real-time throttling** is a separate safety valve:

```bash
cat /proc/sys/kernel/sched_rt_period_us    # default 1000000
cat /proc/sys/kernel/sched_rt_runtime_us   # default 950000 (95%); -1 disables throttling
```

By default, real-time tasks as a group may consume at most 95% of each second per CPU, which prevents a runaway real-time loop from fully locking a system. Setting `-1` removes that protection, so do so only with isolation and a hardware watchdog. On `PREEMPT_RT` kernels, some distributions change the default.

**`SCHED_DEADLINE` and cgroups:** deadline tasks are subject to admission control against the root domain, and cpusets with different scheduling domains complicate this. A deadline task generally cannot be admitted into a cpuset that carves out a partial root domain unless bandwidth accounting permits it. Behavior depends on kernel version, so test admission and migration in the exact configuration you deploy.

#### CPU Pinning, cpusets, and Isolation

A **cpuset** restricts which CPUs and memory nodes a cgroup's tasks may use.

| Technique | Scope | Notes |
| --- | --- | --- |
| `--cpuset-cpus 2,3` / `cpuset.cpus` | Container tasks only run on these CPUs | Does not stop other host tasks from also using them |
| `isolcpus=` (kernel parameter) | Removes CPUs from the general scheduler domains | Tasks run there only if explicitly pinned; deprecated in favor of cpuset partitions for dynamic use, but still widely used for static setups |
| `nohz_full=` | Disables the periodic tick on listed CPUs when one task runs | Requires `rcu_nocbs=` on the same CPUs |
| `rcu_nocbs=` | Offloads RCU callback processing | Pair with `nohz_full` |
| `irqaffinity=` | Default IRQ CPU mask | Keep device IRQs off isolated cores |
| `cpuset.cpus.partition` (cgroup v2) | Creates an isolated or root partition at run time | Allows dynamic isolation without reboot (`isolated` partition type) |
| systemd `AllowedCPUs=` and slice settings | Keep system services on housekeeping cores | Complements isolation |

A typical split on an 8-core robot computer is cores 0 and 1 for housekeeping (OS services, logging, container engine, non-real-time containers) and cores 2 to 7 for real-time workloads and dedicated IRQs.

**Example** (host kernel command line, GRUB)



```
GRUB_CMDLINE_LINUX="isolcpus=managed_irq,domain,2-7 nohz_full=2-7 rcu_nocbs=2-7 irqaffinity=0-1 \
  rcu_nocb_poll nosoftlockup tsc=reliable processor.max_cstate=1 intel_idle.max_cstate=0 \
  intel_pstate=disable skew_tick=1"
```

[Unverified] Parameter spelling, support, and interaction (for example `isolcpus` flags such as `managed_irq`, `intel_pstate=disable`, and `skew_tick`) vary by kernel version, CPU vendor, and platform. Validate each option against the kernel documentation (`Documentation/admin-guide/kernel-parameters.txt`) for the exact kernel, and measure whether it improves latency on your hardware. Some options increase power consumption or reduce throughput.

**Example** (dynamic isolation with a cgroup v2 partition)

```bash
sudo mkdir /sys/fs/cgroup/rt
echo "+cpuset" | sudo tee /sys/fs/cgroup/cgroup.subtree_control
echo "2-7" | sudo tee /sys/fs/cgroup/rt/cpuset.cpus
echo "0"   | sudo tee /sys/fs/cgroup/rt/cpuset.mems
echo "isolated" | sudo tee /sys/fs/cgroup/rt/cpuset.cpus.partition
cat /sys/fs/cgroup/rt/cpuset.cpus.partition     # should report "isolated"; "isolated invalid" indicates a conflict
```

The container engine can place containers in a parent cgroup with `--cgroup-parent` (Docker) or `cgroup-parent` options in Podman and Compose so they inherit the partition. Verify that the engine and its cgroup driver (systemd or cgroupfs) honor the parent.

**Example** (verify placement from the host)

```bash
PID=$(docker inspect -f '{{.State.Pid}}' controller)
taskset -cp "$PID"                  # CPU affinity mask
grep Cpus_allowed_list /proc/$PID/status
ps -L -o tid,cls,rtprio,psr,comm -p "$PID"
```

#### Pinning Threads Inside the Container

Affinity set by the container restricts the allowed CPU set, and the application should then pin its own threads to specific CPUs within it:

```c
// rt_loop.c - periodic SCHED_FIFO task, pinned, memory locked and pre-faulted
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define PERIOD_NS 1000000L          // 1 ms control period
#define STACK_PREFAULT (512 * 1024) // pre-fault stack pages

static void prefault_stack(void) {
    volatile unsigned char buf[STACK_PREFAULT];
    memset((void *)buf, 0, sizeof(buf));
}

static void timespec_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

int main(void) {
    // 1. Lock current and future memory so pages are never swapped or demand-faulted
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        fprintf(stderr, "mlockall: %s (check memlock ulimit / CAP_IPC_LOCK)\n", strerror(errno));
        return 1;
    }
    prefault_stack();

    // 2. Pin to one CPU of the cpuset
    cpu_set_t set; CPU_ZERO(&set); CPU_SET(3, &set);
    if (sched_setaffinity(0, sizeof(set), &set) != 0) { perror("sched_setaffinity"); return 1; }

    // 3. Switch to SCHED_FIFO
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) {
        fprintf(stderr, "sched_setscheduler: %s (check CAP_SYS_NICE / rtprio ulimit / cgroup RT runtime)\n",
                strerror(errno));
        return 1;
    }

    // 4. Periodic loop on an absolute monotonic clock (no drift accumulation)
    struct timespec next; clock_gettime(CLOCK_MONOTONIC, &next);
    long max_late_ns = 0;
    for (long k = 0; k < 600000; k++) {          // 10 minutes at 1 kHz
        timespec_add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        struct timespec now; clock_gettime(CLOCK_MONOTONIC, &now);
        long late = (now.tv_sec - next.tv_sec) * 1000000000L + (now.tv_nsec - next.tv_nsec);
        if (late > max_late_ns) max_late_ns = late;

        // control work goes here: bounded, no allocation, no blocking I/O, no logging
    }
    printf("max wake-up lateness: %ld us\n", max_late_ns / 1000);
    return 0;
}
```

```bash
gcc -O2 -pthread -o rt_loop rt_loop.c
```

Design rules reflected in the code:

- `TIMER_ABSTIME` with an advancing absolute deadline prevents cumulative drift, unlike a relative `sleep`.
- `CLOCK_MONOTONIC` is immune to wall-clock adjustments (NTP steps).
- Memory is locked and the stack pre-faulted **before** entering the real-time phase.
- The loop body is bounded and contains no allocation, no blocking system calls, and no logging.

### Memory and Storage Considerations

| Topic | Real-time guidance |
| --- | --- |
| **Page faults** | Lock memory (`mlockall`), pre-fault the heap and stacks, avoid `mmap` of files in the critical path |
| **Swap** | Disable swap on real-time hosts or set `vm.swappiness=0` and container swap equal to memory |
| **Transparent Huge Pages** | Compaction and khugepaged can stall allocation; consider `transparent_hugepage=never`, or use explicit huge pages (`hugetlbfs`) for large locked buffers |
| **Memory cgroup limits** | Hitting `memory.max` triggers reclaim and possibly the OOM killer. Size limits with headroom and set `memory.high` carefully, since reclaim stalls inflict latency |
| **`/dev/shm` size** | The default is 64 MB in Docker, so large shared buffers need `--shm-size` |
| **Overlay filesystem** | Copy-on-write on first write adds latency, so keep real-time data paths off the overlay: write to volumes, `tmpfs`, or preallocated files |
| **Logging drivers** | The default `json-file` driver writes synchronously from the engine side. Avoid high-rate stdout in the critical path, rotate logs, and consider asynchronous or ring-buffer logging |
| **Storage I/O** | Disk flushes (`fsync`) can block for long periods, so decouple persistence from control with queues |
| **NUMA** | Use `--cpuset-mems` with CPUs on the same node |
| **Cache partitioning** | Where supported (Intel RDT via `resctrl`), allocate dedicated cache ways to the real-time workload |

```bash
# Example: disable swap and THP on the host for a real-time robot
sudo swapoff -a
echo never | sudo tee /sys/kernel/mm/transparent_hugepage/enabled
sudo sysctl vm.swappiness=0
```

Intel RDT and Arm MPAM exist on specific CPU families only. Check `/sys/fs/resctrl` and hardware documentation before relying on them.

### Interrupts and Device Access

Device interrupts are a major jitter source. On a `PREEMPT_RT` kernel, each IRQ has a handler thread whose priority can be inspected and adjusted.

```bash
cat /proc/interrupts                         # per-CPU interrupt counts
ps -eo pid,cls,rtprio,comm | grep 'irq/'     # threaded IRQ handlers and their priorities
echo 3 | sudo tee /proc/irq/45/smp_affinity  # hex CPU mask: 0x3 = CPUs 0 and 1
sudo systemctl disable --now irqbalance      # or exclude isolated cores with IRQBALANCE_BANNED_CPULIST
```

| Practice | Reason |
| --- | --- |
| Steer NIC, storage, and USB IRQs to housekeeping cores | Prevent interrupt storms on isolated cores |
| Dedicate the IRQ of a time-critical device (fieldbus NIC) to a specific core with the consuming thread | Predictable wake-up path |
| Set IRQ thread priority below the control thread when the control thread must not be preempted, or above it when the device event drives the loop | Defines ordering. Choose and document deliberately |
| Avoid USB for hard timing paths | Host-controller scheduling adds jitter, and a shared hub or controller can couple devices |

Containers only see the devices passed to them (`--device`), and the IRQ configuration is a **host** property. A container cannot meaningfully fix interrupt placement unless it is granted broad privileges (which weakens isolation), so manage IRQ affinity from the host through systemd units, boot-time scripts, or a node-level agent.

### Timers, Clocks, and Time Synchronization

| Topic | Guidance |
| --- | --- |
| **Clock source** | `CLOCK_MONOTONIC` for intervals, `CLOCK_REALTIME` for wall time, `CLOCK_TAI` for synchronized distributed timestamps. Containers share the host clock |
| **Time namespace** | The `time` namespace offsets `CLOCK_MONOTONIC` and `CLOCK_BOOTTIME` only. It does not change `CLOCK_REALTIME` and is not meant for real-time use |
| **Setting the clock** | Requires `CAP_SYS_TIME`. Avoid granting it, and discipline the clock on the host |
| **NTP, chrony** | Synchronize on the **host**, not inside every container, to avoid conflicting adjustments |
| **PTP (IEEE 1588)** | Run `linuxptp` (`ptp4l`, `phc2sys`) on the host with a hardware-timestamping NIC. Containers consume the disciplined system clock, or access the PHC (`/dev/ptpN`) through `--device` when needed |
| **Timer resolution** | High-resolution timers are standard on modern kernels (`CONFIG_HIGH_RES_TIMERS`). Verify with `cat /proc/timer_list` or `clock_getres` |
| **TSC reliability** | Stable invariant TSC supports low-overhead timestamps. Check `dmesg` for clock source switches |
| **Virtualized hosts** | If the "host" is itself a VM (cloud instance, hypervisor guest), the hypervisor adds scheduling uncertainty that a guest kernel cannot remove |

```bash
chronyc tracking                                 # host clock offset and frequency error
sudo phc2sys -s /dev/ptp0 -c CLOCK_REALTIME -O 0 -m   # sync system clock from PHC (host)
```

### Networking and Real-Time Traffic

Container networking adds hops that can cost determinism. Approximate path latency is:

$$L_{net} = L_{nic} + L_{stack} + \sum_{h=1}^{H}\left(L_{veth,h} + L_{bridge,h} + L_{nat,h}\right)$$

| Option | Real-time suitability | Notes |
| --- | --- | --- |
| `--network host` | Best among container modes | Removes veth, bridge, and NAT. Gives up isolation |
| Dedicated NIC moved into the container namespace (`ip link set eth1 netns PID`) | Strong, with isolation | Interface stays under host kernel and IRQ control. Suits EtherCAT masters and fieldbus |
| `macvlan` / `ipvlan` | Moderate to good | Avoids bridge and NAT, still shares the physical NIC with the host |
| Default bridge with NAT | Poor for hard timing | Conntrack, NAT, and possible user-space proxy add latency and jitter |
| Overlay networks | Not suitable | Encapsulation overhead and extra copies |
| Rootless user-space networking (`pasta`, `slirp4netns`) | Not suitable | User-space packet processing |

| Technique | Purpose |
| --- | --- |
| **Kernel-bypass or polling stacks** (AF_XDP, DPDK) | Lower latency in specialized setups, complex and rarely needed |
| **Busy polling** (`SO_BUSY_POLL`, `net.core.busy_poll`) | Reduces wake-up latency at CPU cost |
| **Socket priority and `SO_TXTIME`** | Time-based transmission with the `etf` qdisc |
| **Time-Sensitive Networking (TSN)** | Deterministic Ethernet with `taprio`, `etf`, `cbs` qdiscs and hardware offload on supporting NICs |
| **Disable power-saving features** | Interrupt coalescing, EEE, and adaptive moderation change latency (`ethtool -C`, `ethtool --set-eee`) |
| **VLAN priority (PCP) and DSCP** | Mark control traffic for switch queuing |
| **Dedicated NIC for control traffic** | Separates IT and control paths |

```bash
# Reduce NIC interrupt coalescing (host, driver-dependent)
sudo ethtool -C eth1 rx-usecs 0 tx-usecs 0
# Pin the NIC's IRQs to a housekeeping core (replace IRQ numbers from /proc/interrupts)
echo 1 | sudo tee /proc/irq/58/smp_affinity
```

For ROS 2 and DDS, discovery and transport choices are separate real-time concerns (UDP multicast behavior, shared-memory transports, QoS settings). Shared-memory transports between co-located containers need a shared IPC namespace (`--ipc host` or `--ipc container:NAME`) and compatible user IDs.

### Middleware and Application Design

Operating system tuning only helps if the application respects real-time rules.

| Practice | Rationale |
| --- | --- |
| Separate real-time and non-real-time threads | Keep logging, UI, and diagnostics off the control path |
| No dynamic allocation in the critical path | `malloc` and `new` can block or fault. Use pools, `std::pmr`, or preallocated buffers |
| No blocking system calls | Avoid file I/O, `fsync`, unbounded socket calls, and `printf` |
| Priority-inheritance mutexes | `pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT)` prevents unbounded priority inversion |
| Lock-free or wait-free queues between RT and non-RT threads | Avoid contention on shared locks |
| Avoid exceptions, RTTI, and dynamic linking surprises in hot paths | Lazy symbol binding can fault on first call. Use `LD_BIND_NOW=1` |
| Pre-fault and warm up before enabling the control loop | First-use costs happen before deadlines matter |
| Use `clock_nanosleep` with absolute times | No drift |
| Bound all loops and input sizes | Needed for worst-case reasoning |
| Garbage-collected runtimes need care | JVM, Go, and Python runtimes have pauses. Use them outside the control loop or with real-time variants |
| Watchdog and deadline-miss handling | Detect overruns and degrade safely (hold position, stop, signal a supervisor) |

**ROS 2** specific points:

- Use a **real-time-safe executor** configuration, pre-allocated messages, and memory-allocation-aware client library patterns. The ROS 2 real-time working group guidance describes avoiding allocation after initialization.
- Set thread priorities and CPU affinity explicitly for executor threads and the DDS middleware threads. Many DDS implementations expose configuration for transport thread priority and affinity.
- Prefer intra-process communication for tightly coupled nodes in the same process, avoiding serialization.
- Use `ros2_control` controller managers with a real-time loop on a `PREEMPT_RT` host for hardware interfaces. The controller manager sets real-time priority and affinity through configuration parameters, so the container must permit these scheduling calls.
- Keep GPU inference and perception off the critical control path or isolate them on separate cores.

```bash
export LD_BIND_NOW=1       # resolve dynamic symbols at load time, not on first call
```

### Dockerfile and Compose Configuration

**Example** (image for a real-time controller)

```dockerfile
# syntax=docker/dockerfile:1
FROM ros:humble-ros-core AS runtime
ARG ROS_DISTRO=humble
ENV ROS_DISTRO=${ROS_DISTRO} \
    LD_BIND_NOW=1

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
        ros-${ROS_DISTRO}-ros2-control \
        ros-${ROS_DISTRO}-ros2-controllers \
        rt-tests \
        tini \
 && rm -rf /var/lib/apt/lists/*

COPY --chown=1000:1000 install/ /ws/install/
COPY --chmod=0755 docker/entrypoint.sh /entrypoint.sh
RUN useradd --create-home --uid 1000 robot
USER 1000:1000
ENTRYPOINT ["/usr/bin/tini", "--", "/entrypoint.sh"]
CMD ["ros2", "launch", "robot_control", "control.launch.py"]
```

Real-time scheduling permissions come from the **run configuration** (capabilities and ulimits), not from the image. A non-root user with `--ulimit rtprio` and `memlock` set can switch to SCHED_FIFO and lock memory without full root.

**Example** (Compose)

```yaml
services:
  controller:
    image: ghcr.io/example/controller:1.0.0
    init: true
    user: "1000:1000"
    network_mode: host
    ipc: host
    cpuset: "2,3"
    mem_limit: 2g
    memswap_limit: 2g
    cap_drop: [ALL]
    cap_add: [SYS_NICE, IPC_LOCK]
    security_opt:
      - no-new-privileges:true
    ulimits:
      rtprio: 95
      memlock:
        soft: -1
        hard: -1
    read_only: true
    tmpfs:
      - /tmp
    devices:
      - /dev/robot/can0:/dev/can0
    restart: unless-stopped
    # Intentionally no cpus/cpu_quota: CFS bandwidth throttling harms real-time tasks
```

For Kubernetes, the **Guaranteed QoS class** with integer CPU requests equal to limits and the **static CPU manager policy** gives exclusive cores. Real-time scheduling still needs `SYS_NICE` and ulimits (through a runtime configuration or a security context), and pod-level `rtprio` ulimits are not set through the Pod API on all runtimes, so check runtime support.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: controller
spec:
  hostNetwork: true
  containers:
    - name: controller
      image: ghcr.io/example/controller:1.0.0
      resources:
        requests: { cpu: "2", memory: 2Gi }
        limits:   { cpu: "2", memory: 2Gi }   # Guaranteed QoS, integer CPUs
      securityContext:
        runAsNonRoot: true
        allowPrivilegeEscalation: false
        capabilities:
          drop: ["ALL"]
          add: ["SYS_NICE", "IPC_LOCK"]
```

Kubelet settings (`cpuManagerPolicy: static`, `topologyManagerPolicy: single-numa-node`, `reservedSystemCPUs`) live on the node and control exclusive CPU allocation. Exclusive CPUs from the CPU manager are removed from other containers' shared pool, but they are not removed from kernel threads or IRQs unless the node is configured accordingly (for example with `isolcpus`, `irqaffinity`, and a performance profile). Telco and edge distributions offer **performance profile** tooling (the OpenShift Node Tuning Operator and the Cluster Node Tuning Operator, or `tuned` profiles such as `realtime-virtual-host`) that bundle these host settings, and availability depends on the platform.

### Host Configuration Checklist (Real-Time Robot Computer)

| Area | Setting |
| --- | --- |
| Kernel | `PREEMPT_RT` kernel matching hardware drivers |
| Boot parameters | `isolcpus`, `nohz_full`, `rcu_nocbs`, `irqaffinity`, idle-state limits (validate each option for your kernel) |
| CPU frequency | Performance governor or fixed frequency (`cpupower frequency-set -g performance`) |
| Idle states | Limited C-states, or a `/dev/cpu_dma_latency` holder set to 0 |
| BIOS/UEFI | Disable unneeded power management (deep C-states, package C-states), hyper-threading policy decided deliberately, disable SMI-generating features (legacy USB emulation, some thermal and health monitoring), use performance power profile |
| Memory | Swap off, THP off or controlled, huge pages for large buffers |
| IRQs | `irqbalance` disabled or constrained, NIC and storage IRQs on housekeeping cores |
| Services | Minimal background services, `systemd` slice for system tasks pinned to housekeeping cores |
| Container engine | cgroup v2 with cpuset partitions, explicit `--cpuset-cpus`, no CFS quota on RT containers |
| Time | `chrony` or `linuxptp` on the host |
| Watchdog | Hardware watchdog enabled and fed by a supervisor |
| Storage | Separate device or bounded I/O for logging and recording |
| Security | Capabilities limited to `SYS_NICE` and `IPC_LOCK`, AppArmor or SELinux policy updated if scheduling calls are denied |

```bash
# Quick host sanity checks
uname -v | grep -o PREEMPT_RT
cat /sys/devices/system/cpu/cpu2/cpufreq/scaling_governor
cat /sys/devices/system/cpu/isolated
cat /sys/devices/system/cpu/nohz_full
cat /proc/cmdline
```

### Measuring and Validating Real-Time Performance

Real-time claims require **measurement under worst-case load**, repeated across long durations.

| Tool | Purpose |
| --- | --- |
| **`cyclictest`** (rt-tests) | Measures timer wake-up latency, the standard OS-level benchmark |
| **`hwlatdetect` / `hwlat` tracer** | Detects latency from hardware or firmware (SMIs) by spinning with interrupts disabled |
| **`rtla` (Real-Time Linux Analysis)** | Tools such as `rtla timerlat` and `rtla osnoise` that attribute latency to IRQ, thread, or noise sources |
| **`osnoise` tracer** | Measures OS noise seen by a busy-loop on a CPU |
| **`ftrace` / `trace-cmd` / `perf sched`** | Trace scheduler events, find the cause of a spike |
| **`stress-ng`** | Generate CPU, memory, I/O, and cache load during tests |
| **`schedtool`, `chrt`, `taskset`, `ps -L`** | Inspect scheduling policy, priority, affinity |
| **`/proc/<pid>/sched`, `schedstat`** | Per-task scheduling statistics |
| **`ethtool -S`, `tc -s`, `ptp4l` logs** | Network and time-sync health |
| **Application-level histograms** | Deadline-miss counters, loop duration, end-to-end latency (record the maximum and percentiles) |

**Example** (cyclictest inside a container, compared against the host)

```bash
# On the host, as a baseline, on isolated CPUs 2-3
sudo cyclictest -m -S -p 95 -i 200 -h 400 -D 1h -a 2-3 -t 2 -q --histfile=host.hist

# In a container, same parameters, under load from a second container
docker run --rm --name stress --cpuset-cpus 0-1 \
  ghcr.io/example/stress-ng:1.0.0 stress-ng --cpu 2 --vm 2 --vm-bytes 512M --io 2 -t 1h &

docker run --rm --cap-add SYS_NICE --ulimit rtprio=99 --ulimit memlock=-1:-1 \
  --cpuset-cpus 2,3 --network host \
  ghcr.io/example/rt-tests:1.0.0 \
  cyclictest -m -S -p 95 -i 200 -h 400 -D 1h -a 2-3 -t 2 -q
```

Option summary: `-m` locks memory, `-S` uses one thread per available CPU in the affinity mask, `-p 95` sets priority, `-i 200` sets a 200 µs interval, `-h 400` produces a histogram up to 400 µs, `-D` sets duration, `-a` sets affinity, `-q` is quiet.

**Output** (illustrative format only; values depend entirely on hardware, kernel, and tuning)



```
T: 0 ( 4321) P:95 I:200 C:18000000 Min:      2 Act:    4 Avg:    4 Max:      28
T: 1 ( 4322) P:95 I:200 C:18000000 Min:      2 Act:    3 Avg:    4 Max:      31
```

The meaningful number is **Max** over a long run under load. A comparison of the host run and the container run, both on the same isolated cores and under the same load, indicates whether the container configuration added latency. A one-hour run is a minimum for a smoke test. Qualification for production often uses many hours or days, because rare events (SMIs, thermal events, housekeeping bursts) appear only over long durations.

**Example** (attribute latency with `rtla`)

```bash
sudo rtla timerlat top -a 100 -c 2-3 -d 30m     # stop and print a trace if latency exceeds 100 us
sudo rtla osnoise top -c 2-3 -d 30m             # measure what interrupts a busy-loop
```

`rtla` options and availability depend on the kernel and `rtla` package version.

**Statistical considerations:**

| Concern | Guidance |
| --- | --- |
| **Sample length** | Rare worst cases need long runs. The observed maximum is a lower bound on the true worst case, not a guarantee |
| **Load realism** | Test with the real workload plus synthetic stress on every shared resource (CPU, cache, memory bandwidth, I/O, network, GPU) |
| **State coverage** | Test during container start, stop, updates, log rotation, thermal limits, and low-battery or power-saving transitions |
| **Reproducibility** | Record kernel version, boot parameters, BIOS settings, microcode, container image digests, and the histogram files |
| **Pass criteria** | Define the deadline, acceptable miss rate (if any), and measurement confidence before testing |

[Inference] A latency measurement from a stress test supports confidence but is not a proof of an upper bound. Hard real-time certification relies on analysis (worst-case execution time, schedulability analysis) in addition to measurement, and on platform-qualification evidence required by the applicable safety standard.

### Schedulability Analysis Basics

For fixed-priority periodic tasks, the classic **Liu and Layland** bound for rate-monotonic scheduling on one CPU gives a sufficient (not necessary) utilization test:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

For $n = 3$ the bound is about 0.78, and it approaches $\ln 2 \approx 0.693$ as $n \to \infty$. Exact **response-time analysis** computes the worst-case response time $R_i$ of task $i$ iteratively:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $B_i$ is the maximum blocking time (for example from a lower-priority task holding a shared resource or from kernel non-preemptible sections), and $hp(i)$ is the set of higher-priority tasks. Task $i$ is schedulable if the iteration converges to $R_i \le D_i$.

Practical implications:

- $B_i$ includes **kernel and interrupt blocking**, which is why the kernel's worst-case latency (measured with `cyclictest` and `rtla` and bounded as far as the platform allows) must be added to the analysis.
- Interference from **IRQ threads** and other real-time tasks on the same core appears in the $hp(i)$ term.
- cgroup throttling is not part of the classical model, which is another reason to avoid it on real-time cores.
- Multi-core adds partitioned versus global scheduling decisions. Pinning tasks to cores (**partitioned scheduling**) is easier to analyze than global migration.

### Robotics-Specific Considerations

| Concern | Guidance |
| --- | --- |
| **Control loop tiers** | Separate tiers by timing need: hardware safety (microseconds, in hardware), servo loops (about 0.25 to 2 ms, on a PREEMPT_RT host or a microcontroller), motion planning (10 to 100 ms), perception (30 to 100 ms), UI and cloud (seconds). Only the top tiers usually belong in a containerized stack |
| **Microcontroller offload** | Put hard real-time loops on a microcontroller or real-time core (for example with `micro-ROS` or a vendor real-time co-processor), and let the container software act as a supervisor |
| **Safety functions** | Emergency stop and torque limiting must remain independent of the container, scheduler, and driver stack, implemented in certified hardware or safety controllers |
| **`ros2_control`** | The controller manager's update loop is real-time sensitive. Run it with `SCHED_FIFO`, pinned, with locked memory on a PREEMPT_RT host, and keep hardware-interface callbacks free of allocation and blocking |
| **EtherCAT and CAN** | EtherCAT masters need a tuned NIC path, and CAN uses SocketCAN network devices. Dedicate the interface to one container and tune IRQs and scheduling on the host |
| **GPU workloads** | GPU inference can have large latency variance (driver scheduling, time-slicing, memory pressure, thermal throttling). Keep it off the control path, use exclusive devices, and measure tail latency |
| **Sensor timestamps** | Prefer hardware timestamps (camera exposure, IMU data-ready, LiDAR PTP) over arrival time, which includes scheduling jitter |
| **Sensor fusion** | Use time-synchronization (PTP, hardware triggers) and interpolation rather than assuming low software jitter |
| **Update and restart events** | Container restarts, image pulls, and log rotation consume CPU and I/O. Schedule outside operation, and keep real-time containers on isolated cores unaffected by engine activity |
| **Mixed-criticality** | Real-time and best-effort containers on one host need strict core separation, cache and memory-bandwidth partitioning where available, and conservative resource limits. For high assurance, use a partitioning hypervisor or separate computers |
| **Thermal and power** | Throttling changes timing. Monitor temperatures and clocks, and design cooling for sustained load |
| **Virtualized deployments** | Cloud VMs and VM-based Kubernetes nodes add hypervisor jitter. Use bare metal or real-time-capable hypervisors for hard timing |
| **Jetson and embedded SoCs** | Vendor kernels may or may not offer PREEMPT_RT, and GPU or media drivers may constrain kernel choice. Confirm support and measure on the board |
| **Certification** | Standards such as IEC 61508, ISO 13849, and ISO 26262 place requirements on the platform, including freedom from interference between mixed-criticality software. A container alone is not accepted as a partitioning mechanism, so consult your safety assessor |

### Alternatives and Complements

| Approach | Strength | Trade-off |
| --- | --- | --- |
| **Containers on a PREEMPT_RT host with isolation** | Near-native latency, familiar packaging, soft and firm real-time | Isolation is by configuration, needs validation, weak against faulty or malicious code |
| **Bare-metal processes under systemd with RT tuning** | Fewest layers | No packaging or dependency isolation |
| **Real-time hypervisor or partitioning** (Jailhouse, Xen, ACRN, Bao, PikeOS, QNX hypervisor) | Strong spatial and temporal partitioning, mixed criticality | Complexity, vendor and licensing considerations |
| **Co-processor or MCU** (micro-ROS, EtherCAT slaves, safety PLC) | Deterministic hardware timing | Split development and communication design |
| **Dual-kernel co-kernel** (Xenomai) | Very low latency with a separate real-time core | Different API model, integration cost |
| **Real-time operating systems** (Zephyr, FreeRTOS, VxWorks, QNX, RTEMS) | Designed for determinism, certifiable options | Different ecosystem and tooling |
| **Lightweight VMs with dedicated cores** (Kata, Firecracker with pinned vCPUs) | Stronger isolation than containers | Hypervisor latency and added jitter, device passthrough complexity |
| **Kubernetes with performance-tuned nodes** | Fleet orchestration | More layers to validate, node tuning must be explicit |

### Security and Safety Considerations

| Risk | Detail | Mitigation |
| --- | --- | --- |
| **Real-time runaway** | A SCHED_FIFO loop that never blocks can starve the host and lock the machine | Keep default RT throttling or isolate RT work on dedicated cores, run a hardware watchdog, reserve housekeeping cores |
| **Priority conflicts across containers** | Priorities are global across the host | Define a host-wide priority map (documented bands per component) and enforce it in review |
| **`CAP_SYS_NICE` scope** | Allows changing scheduling of other processes in the PID namespace and setting affinity | Grant only to containers that need it, keep PID namespaces separate |
| **`mlockall` and unlimited memlock** | Locked memory cannot be reclaimed, risks OOM | Set memory limits with headroom, monitor RSS |
| **Overbroad privileges** | Examples often use `--privileged` for RT | Prefer `SYS_NICE`, `IPC_LOCK`, and ulimits only |
| **Host tuning drift** | Updates change kernel parameters or IRQ placement | Configuration management, boot-time self-tests, alerts on drift |
| **Noisy neighbors** | Non-real-time containers consume cache, memory bandwidth, or I/O | Core isolation, cgroup I/O limits, cache partitioning, separate devices |
| **Denial of service by container updates** | Pulls and builds on the robot disturb timing | Preload images, stage updates, apply maintenance windows |
| **Reduced isolation in tuned systems** | Host networking, `--ipc host`, and relaxed seccomp for performance expand the attack surface | Document the trade-off, harden other layers, limit to trusted images |
| **Safety function dependence** | Treating a container as a safety partition | Keep safety functions in independent certified hardware or partitions |

### Troubleshooting

| Symptom | Likely cause | Check or fix |
| --- | --- | --- |
| `sched_setscheduler: Operation not permitted` | Missing `CAP_SYS_NICE` or `rtprio` ulimit | `--cap-add SYS_NICE --ulimit rtprio=95` (or host limits for rootless) |
| `sched_setscheduler` fails with `EPERM` even with capability (cgroup v1) | Container cgroup has `cpu.rt_runtime_us` of 0 | Set `--cpu-rt-runtime` (Docker, cgroup v1 with RT_GROUP_SCHED) or use a kernel without RT group scheduling |
| `mlockall: Cannot allocate memory` | `RLIMIT_MEMLOCK` too low | `--ulimit memlock=-1:-1` (with a memory limit) or add `IPC_LOCK` |
| Periodic latency spikes at fixed intervals | cgroup CFS throttling (quota/period) | Remove `--cpus` and `--cpu-quota`, use cpusets, check `cpu.stat` for `nr_throttled` |
| Large rare spikes (hundreds of µs or more) | SMIs, deep C-states, thermal events | Run `hwlatdetect`, set BIOS options, limit C-states, check `dmesg` |
| Latency fine on host, worse in container | Wrong cpuset, shared core with other container, IRQ on RT core | Compare `cyclictest` on identical cores, check `taskset`, `/proc/interrupts` |
| Latency grows with load from other containers | Cache or memory-bandwidth contention, shared cores | Isolate cores and NUMA nodes, use cache partitioning where available |
| Spikes at container start or log rotation | Engine and storage activity on RT cores | Pin engine and system services to housekeeping cores, throttle I/O, move logs |
| Real-time thread stalls on first call to a function | Lazy symbol binding or first-touch page fault | `LD_BIND_NOW=1`, `mlockall`, warm-up |
| Whole system freezes under an RT loop | RT task starves housekeeping, throttling disabled | Re-enable `sched_rt_runtime_us`, isolate cores, add a watchdog |
| `cpuset.cpus.partition` shows `isolated invalid` | Conflicting CPUs or parent configuration | Check parent cpuset, remove overlap, verify the cgroup hierarchy |
| `SCHED_DEADLINE` task rejected | Admission control failure or cpuset domain issue | Reduce utilization, test in the final cgroup layout, check kernel version behavior |
| Jitter in DDS data despite RT setup | Network path (bridge, NAT), executor allocation, or discovery traffic | Use host networking or a dedicated NIC, review ROS 2 real-time guidance, fix QoS |
| CAN or EtherCAT cycle overruns | IRQ and softirq placement, shared NIC, driver | Dedicate NIC, pin IRQs, use a PREEMPT_RT kernel and a real-time capable driver |
| GPU stalls delay control | Driver scheduling or throttling in the same process or core | Separate processes and cores, reduce GPU contention, lower priority of inference threads |
| `docker update --cpuset-cpus` has no effect on pinned threads | Application set its own affinity afterward | Re-apply thread affinity in the application, restart the container |
| Clock jumps affect control timing | Using `CLOCK_REALTIME` for intervals | Use `CLOCK_MONOTONIC`, discipline the clock gradually with `chrony` slewing |
| Real-time performance regresses after host update | Kernel, microcode, or BIOS change | Re-run the qualification suite after every platform change |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Expecting a container to be real-time on a non-RT kernel | Unbounded latency under load | Use a PREEMPT_RT host, measure |
| Using `--cpus` for latency-critical containers | Throttling stalls | Use cpusets and RT scheduling classes |
| Relying on averages | Missed worst-case deadlines | Measure maxima and tail percentiles over long runs |
| Running with `--privileged` for convenience | Overexposed host | `SYS_NICE`, `IPC_LOCK`, ulimits only |
| Forgetting `mlockall` and pre-faulting | Page-fault stalls | Lock and pre-fault before the loop |
| Leaving `irqbalance` and default IRQ affinity | Interrupts land on RT cores | Steer IRQs explicitly |
| Ignoring BIOS and firmware | SMIs and power-state transitions | Tune and measure with `hwlat` |
| Sharing cores between RT and best-effort containers | Interference | Dedicated cores and NUMA nodes |
| Logging from the control loop | Blocking and jitter | Asynchronous logging with bounded queues |
| Testing on an idle machine | Optimistic results | Test under realistic and synthetic stress |
| Short test durations | Rare events missed | Long-duration soak tests |
| Choosing priorities ad hoc | Inversion and starvation | Documented host-wide priority bands, priority inheritance |
| Treating container isolation as temporal isolation | Interference between workloads | Isolate with CPU, cache, and memory partitioning |
| Using the container as a safety partition | Lack of freedom from interference | Independent safety hardware or certified partitioning |
| Not retesting after updates | Silent regressions | Automated latency regression tests in CI on target hardware |

### Verification Checklist

1. The host runs a kernel appropriate for the timing class (PREEMPT_RT for firm and hard-leaning workloads), and the exact kernel version and configuration are recorded.
2. Boot parameters, BIOS settings, CPU frequency policy, and idle-state policy are documented and applied through configuration management.
3. Real-time cores are isolated, IRQs are steered away from them, and housekeeping services are pinned to separate cores.
4. Real-time containers use cpusets, not CFS quotas, and `cpu.stat` shows no throttling.
5. Containers receive only `SYS_NICE`, `IPC_LOCK`, and required ulimits, not `--privileged`.
6. The application locks and pre-faults memory, uses absolute-time periodic scheduling on `CLOCK_MONOTONIC`, and keeps the critical path free of allocation, blocking I/O, and logging.
7. Priority-inheritance mutexes protect shared state, and priority bands are defined host-wide.
8. Swap is disabled or controlled, and memory limits leave headroom for locked memory.
9. Network path for time-critical traffic avoids bridge and NAT, and uses a dedicated or host NIC with tuned interrupts.
10. Time synchronization (chrony or PTP) runs on the host, and containers use `CLOCK_MONOTONIC` for intervals.
11. `cyclictest`, `rtla`, and `hwlatdetect` baselines on the host and in the container are recorded under load, with histograms and maximum latency stored as evidence.
12. A watchdog and deadline-miss handling put the system into a safe state on overrun.
13. Safety-critical functions are implemented independently of the container stack.
14. Latency regression tests run on target hardware after every kernel, microcode, BIOS, driver, engine, or image change.
15. Validation covers long durations, thermal limits, container lifecycle events, and fault conditions.

### Key Points

- A container has **no scheduler or kernel of its own**. It inherits the host's real-time capability, so the **host kernel, hardware, firmware, and configuration** determine timing behavior. A PREEMPT_RT host is the baseline for firm real-time workloads.
- **Priorities are global.** Real-time classes (`SCHED_FIFO`, `SCHED_RR`, `SCHED_DEADLINE`) in one container affect every other process on the CPU. A runaway real-time thread can starve the system, so keep RT throttling, isolation, and a hardware watchdog.
- **Isolation must be built**: dedicated cores (`isolcpus`, cpuset partitions, `nohz_full`, `rcu_nocbs`), IRQ steering, cache and NUMA placement, and separate housekeeping cores.
- Grant containers **only** `CAP_SYS_NICE`, `CAP_IPC_LOCK` (or memlock ulimits), and an `rtprio` ulimit. Avoid `--privileged`. Rootless engines depend on host-granted limits.
- **Do not use CFS bandwidth limits** (`--cpus`, `--cpu-quota`) on latency-critical containers, because throttling stalls tasks for up to $P - Q$ per period. Use cpusets.
- cgroup real-time group scheduling differs by version and kernel configuration, so test scheduling calls inside the container on the target.
- Application discipline matters as much as system tuning: `mlockall`, pre-faulting, no allocation or blocking in the loop, absolute-time periodic sleeps, priority-inheritance locks, and asynchronous logging.
- **Networking, storage, and logging paths** add jitter. Prefer host networking or a dedicated NIC for time-critical traffic, keep real-time data off the overlay filesystem, and synchronize clocks on the host.
- **Measure, do not assume.** Use `cyclictest`, `rtla`, `hwlatdetect`, and application histograms under realistic and stress load for long durations, and compare container against host. Maximum observed latency is evidence, not a proof of a bound.
- Hard real-time loops and **safety functions** belong on microcontrollers, safety controllers, or certified partitions, with containers acting as supervisors and non-critical software. A container is not a recognized freedom-from-interference mechanism.
- Parameters, defaults, and tool behavior vary by kernel, distribution, CPU, engine, and cgroup version, so verify against the documentation for the exact versions you deploy.

**Related Topics**

- PREEMPT_RT kernel configuration, build, and driver compatibility
- Linux scheduler internals: SCHED_FIFO, SCHED_DEADLINE, and EEVDF
- cgroup v2 cpuset partitions and CPU isolation techniques
- Interrupt handling, threaded IRQs, and IRQ affinity tuning
- `rtla`, ftrace, and tracing-based latency root-cause analysis
- Response-time analysis and schedulability theory for multi-core systems
- Real-time ROS 2: executors, memory allocation, and `ros2_control` tuning
- Time-Sensitive Networking (TSN) and deterministic Ethernet in containers
- PTP and hardware timestamping for distributed robotics
- Cache and memory-bandwidth partitioning (Intel RDT, Arm MPAM)
- Partitioning hypervisors and mixed-criticality architectures
- Safety standards and freedom-from-interference arguments for containerized software