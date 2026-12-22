## Containers and Real Time Implications


### Overview

A **container** is an ordinary Linux process, or group of processes, whose view of the system is restricted by kernel features. **Namespaces** limit what the process can see, **control groups (cgroups)** limit what it can consume, and **capabilities, seccomp filters, and Linux Security Modules (LSMs)** limit what it can do. A container does not boot its own kernel. All containers on a host share one kernel, so the host kernel's real-time behavior is the container's real-time behavior.

This is the central implication for robotics and automation. Containers add almost no CPU overhead, start in milliseconds, and package software reproducibly, but they provide no timing isolation by themselves. Timing guarantees come from the host: a real-time kernel configuration, dedicated cores, interrupt placement, memory locking, and explicit resource policy. Containers also change several default behaviors that affect determinism, such as CPU bandwidth throttling, the network path, the filesystem, and logging.

**Key Points**

- A container shares the host kernel, scheduler, interrupt handling, timers, and drivers. A real-time guarantee for a containerized task is only as strong as the host's real-time configuration.
- **PREEMPT_RT** is the Linux configuration that makes nearly all kernel code preemptible and runs most interrupt handlers as schedulable threads. It bounds scheduling latency. It has been mainline for several architectures since Linux 6.12, and older kernels need an out-of-tree patch set. Availability depends on kernel version and architecture.
- Real-time scheduling policies (`SCHED_FIFO`, `SCHED_RR`, `SCHED_DEADLINE`) work inside containers, but permission to use them depends on capabilities, resource limits, and cgroup configuration. Cgroup v1 and v2 behave differently here.
- The CPU bandwidth controller (`cpu.max`, Docker's `--cpus`) throttles ordinary (non-real-time) tasks in bursts. It is a frequent source of unexplained latency spikes for non-real-time threads in a control stack. Use dedicated cores (cpusets) rather than quotas for timing-sensitive work.
- Memory locking, page-fault avoidance, and swap control must be configured consistently across the application, the container runtime, and the memory cgroup.
- The default container network path (virtual Ethernet pairs, bridges, NAT, connection tracking) adds processing in the host kernel. Fieldbus and time-sensitive traffic typically uses host networking, a dedicated interface moved into the container's network namespace, or a passthrough device.
- Interrupt affinity, kernel boot parameters, and global scheduler sysctls are host-level controls. A well-contained container cannot and should not change them.
- Containers share a failure domain with the host kernel. They are not a substitute for hardware partitioning when certifiable isolation is required.
- Version-dependent behavior is flagged throughout. Verify options against the documentation for the specific kernel, container runtime, and orchestrator version.

### Container Fundamentals

#### Kernel Building Blocks

| Mechanism | What it does | Real-time relevance |
| --- | --- | --- |
| Mount namespace | Private filesystem view | Overlay filesystems and bind mounts influence I/O latency and what the RT task can open |
| PID namespace | Private process ID space; first process becomes PID 1 inside | PID 1 must reap children and handle signals |
| Network namespace | Private interfaces, routes, firewall rules, sockets | Determines the network path and which NIC the fieldbus stack can reach |
| IPC namespace | Private System V IPC and POSIX message queues | Shared-memory exchange between containers needs a shared IPC namespace or a shared mount |
| UTS namespace | Private hostname | None |
| User namespace | Maps container user IDs to host IDs | Affects permission checks, such as who may change scheduling policy or lock memory |
| Cgroup namespace | Private view of the cgroup tree | Hides host cgroup layout |
| Time namespace | Offsets for `CLOCK_MONOTONIC` and `CLOCK_BOOTTIME` | `CLOCK_REALTIME` is not namespaced, and the timers themselves remain host timers |
| Control groups (cgroups) | Hierarchical resource accounting and limits (CPU, memory, I/O, PIDs, devices) | Primary tool for CPU placement and memory limits |
| Capabilities | Splits root privilege into units such as `CAP_SYS_NICE` (scheduling), `CAP_IPC_LOCK` (memory locking), `CAP_NET_RAW` (raw sockets) | Grants exactly the privileges an RT task needs |
| Seccomp | Filters allowed system calls | A default profile can block calls such as `sched_setattr`. Check the runtime's profile |
| LSMs (AppArmor, SELinux) | Mandatory access control | Can deny access to devices or `/sys` and `/proc` entries an RT task needs |

#### Runtime Stack

A typical host stack is: a container engine or orchestrator (Docker Engine, Podman, Kubernetes) calls a high-level runtime (containerd or CRI-O), which calls a low-level OCI runtime (`runc` or `crun`) that creates the namespaces and cgroups and executes the process. After the container process starts, none of these layers remain on its execution path, so steady-state CPU performance matches a native process. The layers matter at start, stop, and during management operations.

#### Containers vs Virtual Machines vs Native Processes

A **hypervisor** is privileged software that uses hardware virtualization to run multiple guest operating systems, each with its own kernel, on one machine.

| Property | Native process | Container | Virtual machine |
| --- | --- | --- | --- |
| Kernel | Host | Host (shared) | Guest (own) |
| CPU overhead | None | Negligible | Low, plus VM exits and two-stage address translation |
| Scheduling | Host scheduler | Host scheduler | Host scheduler runs the vCPU, then the guest scheduler runs tasks |
| Fault containment | None | Weak: a kernel bug or kernel-level resource exhaustion affects everyone | Strong: a guest kernel crash does not take down the host |
| Startup | Milliseconds | Milliseconds to seconds | Seconds |
| Real-time tuning | Host kernel and application | Host kernel, application, and cgroup/runtime settings | Host, hypervisor, guest, and application |
| Packaging | OS packages | Image with userland dependencies | Full disk image |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" font-family="sans-serif" font-size="12">
<title>Containers on a Shared Real-Time Kernel (svg_diagram)</title>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Containers on a Shared Real-Time Kernel (svg_diagram)</text>
<rect x="30" y="52" width="220" height="84" fill="#fecaca" stroke="#374151" />
<text x="140" y="78" text-anchor="middle" font-weight="bold" fill="#111827">RT control container</text>
<text x="140" y="98" text-anchor="middle" font-size="11" fill="#111827">SCHED_FIFO, mlockall</text>
<text x="140" y="116" text-anchor="middle" font-size="11" fill="#111827">cpuset: cores 2-3</text>
<rect x="270" y="52" width="220" height="84" fill="#bbf7d0" stroke="#374151" />
<text x="380" y="78" text-anchor="middle" font-weight="bold" fill="#111827">Perception container</text>
<text x="380" y="98" text-anchor="middle" font-size="11" fill="#111827">SCHED_OTHER (fair class)</text>
<text x="380" y="116" text-anchor="middle" font-size="11" fill="#111827">cpuset: cores 0-1</text>
<rect x="510" y="52" width="220" height="84" fill="#e9d5ff" stroke="#374151" />
<text x="620" y="78" text-anchor="middle" font-weight="bold" fill="#111827">Telemetry container</text>
<text x="620" y="98" text-anchor="middle" font-size="11" fill="#111827">SCHED_OTHER, CPU quota</text>
<text x="620" y="116" text-anchor="middle" font-size="11" fill="#111827">cpuset: cores 0-1</text>
<rect x="30" y="150" width="700" height="54" fill="#fde68a" stroke="#374151" />
<text x="380" y="173" text-anchor="middle" font-weight="bold" fill="#111827">Isolation by kernel features: namespaces, cgroups, capabilities, seccomp, LSM</text>
<text x="380" y="192" text-anchor="middle" font-size="11" fill="#111827">No hardware boundary between containers</text>
<rect x="30" y="214" width="700" height="66" fill="#bfdbfe" stroke="#374151" />
<text x="380" y="240" text-anchor="middle" font-weight="bold" fill="#111827">One shared Linux kernel (PREEMPT_RT)</text>
<text x="380" y="260" text-anchor="middle" font-size="11" fill="#111827">scheduler, threaded IRQs, timers, netfilter, overlayfs, device drivers</text>
<rect x="30" y="296" width="160" height="56" fill="#f3f4f6" stroke="#374151" />
<text x="110" y="320" text-anchor="middle" fill="#111827">Core 0</text>
<text x="110" y="338" text-anchor="middle" font-size="11" fill="#111827">housekeeping, IRQs</text>
<rect x="210" y="296" width="160" height="56" fill="#f3f4f6" stroke="#374151" />
<text x="290" y="320" text-anchor="middle" fill="#111827">Core 1</text>
<text x="290" y="338" text-anchor="middle" font-size="11" fill="#111827">non-RT containers</text>
<rect x="390" y="296" width="160" height="56" fill="#fecaca" stroke="#374151" />
<text x="470" y="320" text-anchor="middle" fill="#111827">Core 2</text>
<text x="470" y="338" text-anchor="middle" font-size="11" fill="#111827">isolated, RT only</text>
<rect x="570" y="296" width="160" height="56" fill="#fecaca" stroke="#374151" />
<text x="650" y="320" text-anchor="middle" fill="#111827">Core 3</text>
<text x="650" y="338" text-anchor="middle" font-size="11" fill="#111827">isolated, RT only</text>
<rect x="30" y="366" width="700" height="36" fill="#ffffff" stroke="#374151" stroke-dasharray="5,4" />
<text x="380" y="389" text-anchor="middle" font-size="12" fill="#111827">Shared hardware: last-level cache, memory controller, interconnect, power management</text>
<text x="380" y="432" text-anchor="middle" font-size="11" fill="#374151">Conceptual layout; core numbering and counts are host-specific.</text>
</svg>

### Real-Time Linux Refresher

A **real-time system** is one in which correctness depends on meeting deadlines. A **hard** deadline miss is a failure, and a **soft** deadline miss degrades quality. The quantity that matters is the worst case, not the average.

The end-to-end latency of an event-driven control task can be decomposed as:

$$L_{e2e} = L_{irq} + L_{wake} + L_{exec} + L_{ipc} + L_{net}$$

where $L_{irq}$ is hardware interrupt delivery and handler entry, $L_{wake}$ is the delay between the interrupt or timer expiry and the task running, $L_{exec}$ is execution time, $L_{ipc}$ is inter-process communication delay, and $L_{net}$ is network transit and stack delay. Containers leave $L_{irq}$, $L_{wake}$, and $L_{exec}$ governed by the host kernel and hardware, and mainly change $L_{ipc}$ and $L_{net}$ and the policy that decides $L_{wake}$ (CPU placement, throttling, priorities).

#### Scheduling Classes

| Policy | Class | Behavior | Container notes |
| --- | --- | --- | --- |
| `SCHED_OTHER` (also `SCHED_BATCH`, `SCHED_IDLE`) | Fair class (CFS, replaced by EEVDF in Linux 6.6) | Proportional-share, no deadlines | Subject to cgroup `cpu.weight` and `cpu.max` |
| `SCHED_FIFO` | Real-time | Fixed priority, runs until it blocks or is preempted by a higher priority | Needs `CAP_SYS_NICE` or a nonzero `RLIMIT_RTPRIO` |
| `SCHED_RR` | Real-time | Like FIFO with time slices among equal priorities | Same permissions |
| `SCHED_DEADLINE` | Deadline (above all FIFO/RR) | Earliest Deadline First with a runtime/deadline/period reservation and admission control | Needs `CAP_SYS_NICE`. Admission control interacts with cpusets (see below) |

Real-time throttling is a safety valve: the kernel limits real-time tasks to `sched_rt_runtime_us` microseconds per `sched_rt_period_us` (defaults 950000 and 1000000), so the guaranteed fair-class share is the remainder. The maximum real-time utilization is therefore:

$$U_{rt,max} = \frac{\texttt{sched\_rt\_runtime\_us}}{\texttt{sched\_rt\_period\_us}}$$

A value of `-1` disables throttling. This improves determinism for well-behaved tasks, but a runaway real-time thread can then lock a core. These sysctls are global to the host and are not namespaced, so a container cannot set them. Recent kernels (roughly 6.12 onward) add a deadline-based server for fair-class tasks that changes how starvation is handled. [Unverified] Confirm the exact behavior for your kernel version.

### Implications at a Glance

| Area | Containerization effect | Typical mitigation |
| --- | --- | --- |
| CPU scheduling | Same scheduler as host. Cgroup quotas can throttle fair-class threads. RT group budgets (cgroup v1) can block RT policy | Dedicated cpusets, avoid CPU quotas on timing-sensitive containers, correct cgroup version handling |
| Permissions | RT policy and memory locking need capabilities or rlimits | Prefer rlimits for a priority cap, grant only the minimum capabilities |
| CPU placement | Cpuset limits CPUs, but load balancing and housekeeping noise remain | `isolcpus` or isolated cpuset partitions, per-thread affinity |
| Memory | Memory cgroup accounting, OOM kills, page faults, swap | `mlockall`, preallocation, hugepages, memory limit above locked size, no swap |
| Interrupts | Not controllable from inside a container | Host-level IRQ affinity and boot parameters |
| Timers and clocks | Shared host timers. Time namespace affects only offsets | Dedicated clock devices, PTP on host, `CLOCK_MONOTONIC` for periods |
| Network | Virtual Ethernet, bridge, NAT, conntrack add host-kernel work | Host network, NIC in container namespace, macvlan or ipvlan, SR-IOV |
| Storage | Overlay filesystem copy-up, page cache, writeback stalls | Volumes or tmpfs for runtime data, no disk I/O in the RT path |
| Logging | Container log driver can block writers | Non-blocking mode, no stdout writes in RT threads |
| IPC | IPC namespaces separate shared memory | Shared IPC namespace or shared tmpfs mount |
| Lifecycle | Start, stop, mount, and cgroup operations take kernel locks | Keep lifecycle changes out of critical windows. [Inference] impact is workload-dependent, so measure |
| Fault domain | Shared kernel | Safety logic outside the container, hardware safe-state path |

### CPU and Scheduling in Containers

#### Cpusets: Placement Without Throttling

The **cpuset** controller restricts which CPUs (and NUMA memory nodes) a cgroup's tasks may use. In Docker, `--cpuset-cpus=2,3` and `--cpuset-mems=0` set it. Unlike a quota, a cpuset never pauses a runnable thread. For real-time workloads, cpusets are the primary CPU control.

Two details matter:

- CPU numbers inside a container are host logical CPU numbers, and `sched_setaffinity` fails if a requested CPU is outside the container's cpuset. Applications should read the allowed set with `sched_getaffinity` and choose from it, rather than hard-coding CPU numbers.
- If the host uses `isolcpus=` (which removes CPUs from the scheduler's load-balancing domains), threads in a container whose cpuset covers several isolated CPUs are not migrated between them. Every thread stays where it was first placed unless the application pins each thread explicitly.

#### CPU Bandwidth Throttling

The CFS/EEVDF bandwidth controller limits a cgroup to quota $Q$ microseconds of CPU time per period $P$ (cgroup v2 `cpu.max`, Docker `--cpus=1.5` which sets $Q = 150000$ and $P = 100000$). When $n$ threads of the group run in parallel on $n$ CPUs, the quota is consumed $n$ times faster than wall time, and the group is throttled until the next period:

$$t_{run} = \frac{Q}{n}, \qquad t_{stall} = P - \frac{Q}{n}$$

**Example**

With `--cpus=1.5` ($Q = 150$ ms per $P = 100$ ms) and two busy threads on two CPUs, the group runs for 75 ms and is then paused for 25 ms in every 100 ms period, even though the host has idle CPUs. This produces periodic stalls that are invisible in average CPU utilization. Real-time (`SCHED_FIFO`/`SCHED_RR`/`SCHED_DEADLINE`) tasks are not governed by this quota, but the non-real-time threads of the same application (logging, diagnostics, communication helpers) are. Avoid quotas on any container that participates in a control loop, and use cpusets and cgroup `cpu.weight` instead.

#### Who May Use Real-Time Policies

For a process to use `SCHED_FIFO` or `SCHED_RR`, the kernel checks one of two conditions: the caller has `CAP_SYS_NICE`, or the caller's `RLIMIT_RTPRIO` is nonzero (the allowed ceiling is then that value). Docker drops `CAP_SYS_NICE` by default, and the default `rtprio` limit is normally 0, so an unmodified container cannot raise itself to a real-time policy.

| Approach | How | Trade-off |
| --- | --- | --- |
| Resource limit | `--ulimit rtprio=80` and run without `CAP_SYS_NICE` | Caps the maximum priority, so a bug cannot reach the top of the priority range. Works for a non-root user |
| Capability | `--cap-add=SYS_NICE` | No priority cap, and also allows changing scheduling and affinity of other processes the container owns. Non-root container users typically do not receive effective capabilities, so this usually implies running as root |

The rlimit approach follows least privilege. Priority design still matters (see below). Verify the behavior on your kernel and runtime, because user namespaces and runtime defaults can change the checks. Docker's default seccomp profile and other runtimes' profiles may also filter `sched_setattr` and related calls, so test with the exact runtime in use.

#### Cgroups and Real-Time Budgets

Cgroup v1 with `CONFIG_RT_GROUP_SCHED` enabled gives each cpu cgroup an explicit real-time budget (`cpu.rt_runtime_us` and `cpu.rt_period_us`). New cgroups typically start with a budget of zero, so a containerized `sched_setscheduler(SCHED_FIFO)` can fail with `EPERM` until a runtime is assigned. Docker exposes `--cpu-rt-runtime` and `--cpu-rt-period` for this, and the daemon must also be configured with a real-time runtime reservation. This path applies to cgroup v1 only.

On cgroup v2, real-time group scheduling is not supported in the same way. The kernel documentation states that the `cpu` controller can be enabled only when all real-time processes are in the root cgroup on kernels built with `CONFIG_RT_GROUP_SCHED`. Many distribution kernels disable `CONFIG_RT_GROUP_SCHED`, in which case real-time tasks can live in any cgroup and are bounded only by the global throttling limit. Behavior varies by distribution, kernel, and systemd/runtime version, so test your exact combination early.

#### SCHED_DEADLINE and Cpusets

`SCHED_DEADLINE` admission control computes total reserved bandwidth per scheduling root domain. If a deadline task is placed in a cpuset that does not match a root domain (for example, a subset of CPUs that still participate in a larger load-balanced domain), `sched_setattr` can fail with `EBUSY`. The usual solution is to make the CPUs an isolated partition: either boot with `isolcpus=` or create a cgroup v2 cpuset with `cpuset.cpus.partition` set to `isolated` (supported on newer kernels), so the CPUs form their own scheduling domain.

#### Priority Design

On a PREEMPT_RT kernel, hardware interrupt handlers run as kernel threads (`irq/<n>-<name>`) with real-time priorities (commonly 50 by default). An application thread at a higher priority than the interrupt thread it depends on, such as the NIC or CAN interrupt thread, can starve it and cause priority inversion with its own data source. Design a priority map across the host and all containers: interrupt threads for the control I/O above or at the level of the control thread that consumes them, the control loop above diagnostics and communication, and nothing in a container at the very top of the range. Use priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`) wherever a high-priority thread waits on a lock held by a lower-priority thread.

### Memory

Page faults, reclaim, and swap are the leading memory-related causes of latency spikes.

| Concern | Container-specific consideration | Mitigation |
| --- | --- | --- |
| Page faults in the RT path | Memory-mapped code and lazily allocated heap fault on first touch | `mlockall(MCL_CURRENT | MCL_FUTURE)`, pre-fault stack and heap, allocate all RT memory at startup |
| Memory locking permission | Requires `CAP_IPC_LOCK` or a sufficient `RLIMIT_MEMLOCK` | `--ulimit memlock=-1:-1` or an adequate fixed limit |
| Cgroup memory limit | Locked pages cannot be reclaimed, so exceeding `memory.max` with locked memory leads to the out-of-memory (OOM) killer | Set the limit comfortably above peak locked plus other usage |
| Swap | Swap-out of RT memory causes severe latency | Disable swap for the container (`--memory-swap` equal to `--memory`) and ideally on the host |
| NUMA | Memory placed on a remote node is slower | `--cpuset-mems` matching the cores |
| Huge pages | Reduce TLB misses and page-table walks | Preallocated hugepages through the hugetlb cgroup, with the application using them explicitly. Transparent hugepage compaction can add latency, so many RT deployments disable or restrict it. [Inference] measure on your workload |
| OOM policy | Host OOM killer may pick the control process | Lower `oom_score_adj` for the RT process, and size limits to prevent OOM events |
| Filesystem caches | Container image layers and logs consume page cache | Keep bulk I/O away from RT cores, and use tmpfs sized explicitly for runtime data |

Memory limits also apply to kernel memory used on behalf of the container, such as socket buffers and page tables. Size them with a margin.

### Interrupts, Timers, and Power Management

- **Interrupt affinity** is configured through `/proc/irq/<n>/smp_affinity` and boot parameters such as `irqaffinity=`. Container runtimes mount `/proc/irq` read-only by default, which is correct: IRQ placement is a host responsibility, set in boot configuration or a host service before containers start. Some interrupts are "managed" by the kernel and cannot be re-pinned from user space.
- **Timers** are host timers. A containerized `clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, ...)` loop experiences the same timer resolution and latency as a native process on the same core. Use absolute-time sleeps against `CLOCK_MONOTONIC` to avoid cumulative drift.
- **Clock synchronization** across machines (PTP with `linuxptp`) normally runs on the host, and the container reads the synchronized clock or a PTP hardware clock device passed in with `--device`. The time namespace does not virtualize `CLOCK_REALTIME`.
- **Power management** state such as deep CPU idle states and frequency scaling is a host-global setting. Real-time hosts typically fix the frequency governor and restrict deep idle states (for example through boot parameters, firmware settings, or the kernel's PM QoS interface `/dev/cpu_dma_latency`). Do this at host level, not in individual containers.
- **Tick suppression** (`nohz_full=`) and **RCU callback offload** (`rcu_nocbs=`) move periodic kernel work off the real-time cores. They are boot parameters and apply to the host regardless of containers.

### Networking and Fieldbus

The default container network path consists of a virtual Ethernet (veth) pair, a bridge on the host, and typically NAT with connection tracking in the netfilter framework. Each stage adds per-packet work and potential contention in the host kernel. Overlay networks (VXLAN or similar) add encapsulation.

| Option | Mechanism | Latency and jitter | Isolation | Typical use |
| --- | --- | --- | --- | --- |
| Default bridge | veth, bridge, NAT | Highest and most variable | Good | Non-RT services, telemetry |
| Host network (`--network=host`) | Container shares host network namespace | Native | None at network level | Simple RT deployments |
| macvlan / ipvlan | Container gets a sub-interface of a physical NIC | Low, avoids the bridge and NAT | Moderate | Containers needing their own L2/L3 identity |
| NIC moved into container namespace | `ip link set dev <if> netns <ns>` | Native on that NIC | Strong at network level | Dedicated fieldbus or Ethernet-based control NIC |
| SR-IOV virtual function | Hardware-partitioned NIC function assigned to the container | Near native | Strong | Several containers needing line-rate access |
| Kernel-bypass or XDP-based I/O | User-space packet processing | Lowest | Depends on design | Specialized high-rate loops |

Notes specific to industrial Ethernet and time-sensitive networking:

- Raw-socket user-space EtherCAT masters (for example SOEM-style) need `CAP_NET_RAW` and access to the NIC, so they run in a container with the NIC in its network namespace or with host networking. Kernel-module EtherCAT masters load into the host kernel, not into the container, so they are managed as host components.
- Queueing disciplines for time-aware traffic shaping and launch-time scheduling (`taprio`, `etf`) are configured per interface in the interface's network namespace and need `CAP_NET_ADMIN`. A cleaner design performs this configuration on the host before handing the interface over.
- CAN interfaces (SocketCAN) belong to a network namespace. Use host networking or move the interface into the container's namespace, then bring it up with the intended bitrate from a host service.
- Connection tracking, firewall rules, and reverse-path filtering evaluated in the host kernel affect every container sharing it. Keep firewall rule sets small on real-time hosts.

### Storage and Logging

- The container root filesystem is usually an **overlay filesystem**: read-only image layers plus a writable layer. A first write to a file from a lower layer triggers a copy-up, which blocks. Real-time paths should not perform filesystem writes at all. Pre-create files and use volumes or tmpfs for runtime state.
- A tmpfs mount (`--tmpfs /tmp:rw,size=16m`) keeps small runtime files in memory. Its pages count against the container's memory limit.
- Disk writeback by a logging or recording container can stall other processes through shared block-layer queues and journal commits. Place bulk recording on a different physical device if possible, and use the cgroup v2 I/O controller to weight or limit non-critical writers where the I/O scheduler supports it.
- Container engines capture standard output and standard error through a **log driver**. In the default blocking mode, a slow log driver can block the writer. Docker supports `--log-opt mode=non-blocking` with a bounded `max-buffer-size`, which drops messages instead of blocking. Real-time threads should never write to standard output. Use a lock-free ring buffer drained by a non-real-time thread on a housekeeping core.
- A read-only root filesystem (`--read-only`) removes a class of runtime surprises and is a good default for production control containers.

### Inter-Container Communication

| Mechanism | Container requirement | Notes |
| --- | --- | --- |
| POSIX shared memory (`/dev/shm`) | Shared IPC namespace (`--ipc=container:<name>`, `--ipc=host`) or a shared tmpfs volume | Lowest latency. Treat the peer as untrusted and validate every field. Never store pointers |
| Unix domain sockets | Shared bind-mounted directory | Kernel copy, simple, moderate latency |
| Loopback or host-network TCP/UDP | Same network namespace or routed | Higher latency and jitter from the network stack |
| DDS middleware with shared-memory transport | Shared IPC namespace or shared `/dev/shm`, matching user IDs | Typical for ROS 2. Configure the middleware's shared-memory transport explicitly, and verify permissions across containers |
| Message queues (POSIX) | Shared IPC namespace | Kernel-mediated, bounded sizes |
| Futex-based synchronization in shared memory | Same shared mapping | Process-shared priority-inheritance mutexes work when both processes map the same memory |

A common failure is that two containers appear to share memory but each sees a private `/dev/shm` because the IPC namespaces differ.

### Host Configuration

#### Kernel Boot Parameters



```
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0-1
```

The syntax and modifiers of `isolcpus=` (for example `domain`, `managed_irq`) vary by kernel version, so check the kernel's `kernel-parameters` documentation. Boot loader and firmware settings (disable deep C-states and unneeded power management, review SMT policy, fix frequency) complement the kernel parameters.

#### Isolated Cpuset Partition (cgroup v2)

```bash
# Enable the cpuset controller for children of the root cgroup
echo "+cpuset" > /sys/fs/cgroup/cgroup.subtree_control

mkdir /sys/fs/cgroup/rt
echo "2-3"      > /sys/fs/cgroup/rt/cpuset.cpus
echo "isolated" > /sys/fs/cgroup/rt/cpuset.cpus.partition

cat /sys/fs/cgroup/rt/cpuset.cpus.partition   # expect: isolated
cat /sys/fs/cgroup/rt/cpuset.cpus.effective   # expect: 2-3
```

An isolated partition removes its CPUs from the parent's scheduling domains without a reboot. The CPUs must not overlap with sibling cgroups. If systemd or the container engine manages the cgroup tree, manual edits can conflict with it, so confirm ownership and delegation rules for your setup before using this on a production host.

#### Host-Side Services Before Containers

Configure IRQ affinity, PM QoS, network queue disciplines, and PTP on the host before the control container starts, and order the container's service after them. A failure to start a prerequisite must keep the container from starting rather than letting it run unprepared.

### Building a Real-Time Containerized Application

#### Application Setup in C

The real-time thread should lock memory, choose its CPU from the allowed set, set its policy, pre-fault its stack, and then run a periodic loop against absolute time.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC  1000000000L
#define PERIOD_NS     1000000L          /* 1 ms control period */
#define STACK_PREFAULT (512 * 1024)

static void prefault_stack(void)
{
    volatile unsigned char buf[STACK_PREFAULT];
    memset((void *)buf, 0, sizeof buf);
}

/* Pick the last CPU in the container's allowed set, rather than a hard-coded number */
static int pick_cpu(void)
{
    cpu_set_t allowed;
    if (sched_getaffinity(0, sizeof allowed, &allowed) != 0) return -1;
    for (int c = CPU_SETSIZE - 1; c >= 0; --c)
        if (CPU_ISSET(c, &allowed)) return c;
    return -1;
}

static int rt_setup(int prio)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { perror("mlockall"); return -1; }

    int cpu = pick_cpu();
    if (cpu < 0) { fprintf(stderr, "no allowed CPU\n"); return -1; }
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    if (sched_setaffinity(0, sizeof set, &set) != 0) { perror("sched_setaffinity"); return -1; }

    struct sched_param sp = { .sched_priority = prio };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) { perror("sched_setscheduler"); return -1; }

    prefault_stack();
    return 0;
}

static inline void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

extern void control_step(void);   /* bounded, non-blocking, no allocation or I/O */

int main(void)
{
    if (rt_setup(80) != 0) return 1;

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    int64_t max_lat_ns = 0;

    for (long i = 0; i < 60000; ++i) {              /* about 60 s at 1 kHz */
        ts_add_ns(&next, PERIOD_NS);
        while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL) == EINTR) { }

        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t lat = (int64_t)(now.tv_sec - next.tv_sec) * NSEC_PER_SEC
                    + (now.tv_nsec - next.tv_nsec);
        if (lat > max_lat_ns) max_lat_ns = lat;

        control_step();
    }
    printf("max wake-up latency: %lld ns\n", (long long)max_lat_ns);
    return 0;
}
```

**Key Points**

- The `printf` runs after the real-time loop. Output inside the loop would add blocking and syscall time.
- `sched_setscheduler(0, ...)` applies to the calling thread on Linux. Each real-time thread needs its own setup, or `pthread_setschedparam` and `pthread_setaffinity_np` at creation.
- The loop computes latency as actual wake time minus intended wake time, which measures the scheduler and timer path rather than the control step's own duration.
- If `sched_setscheduler` returns `EPERM` in a container, check `RLIMIT_RTPRIO` or `CAP_SYS_NICE`, RT group budgets on cgroup v1, and the seccomp profile. If `mlockall` fails, check `RLIMIT_MEMLOCK` and `CAP_IPC_LOCK`.

#### Dockerfile

```dockerfile
FROM debian:bookworm-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends build-essential cmake \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY . .
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build -j

FROM debian:bookworm-slim
RUN useradd --system --uid 10001 robot
COPY --from=build /src/build/rt_controller /usr/local/bin/rt_controller
USER robot
ENTRYPOINT ["/usr/local/bin/rt_controller"]
```

Pin base images by digest in production, avoid loading shared libraries lazily in the real-time path (resolve symbols at start, for example with `LD_BIND_NOW=1`), and avoid dynamic memory allocation after initialization.

#### Running with Docker

```bash
docker run -d --name rt-controller \
  --init \
  --cpuset-cpus=2,3 --cpuset-mems=0 \
  --memory=512m --memory-swap=512m \
  --ulimit rtprio=80 \
  --ulimit memlock=-1:-1 \
  --cap-drop=ALL \
  --security-opt no-new-privileges \
  --read-only --tmpfs /tmp:rw,size=16m \
  --network=host \
  --log-opt mode=non-blocking --log-opt max-buffer-size=4m \
  --restart=on-failure:3 \
  --stop-timeout 5 \
  registry.example.com/robot/rt-controller:1.0.0
```

**Key Points**

- No `--cpus` or `--cpu-quota`. Placement comes from the cpuset only.
- Priority is capped by `rtprio=80`, and no capabilities remain. The process runs as a non-root user and obtains real-time scheduling through the rlimit.
- `--init` runs a minimal init as PID 1 that reaps zombie processes and forwards signals.
- `--network=host` fits a single-owner robot controller. For a dedicated fieldbus NIC, move that interface into a private network namespace instead and add `CAP_NET_RAW` only if raw sockets are needed (add it as an explicit capability, and run as root if the runtime does not grant effective capabilities to non-root users).
- On a cgroup v1 host with RT group scheduling, add `--cpu-rt-runtime` and `--cpu-rt-period`, and make sure the daemon is configured to reserve real-time runtime. These options are not available the same way on cgroup v2.
- The memory limit must exceed the locked footprint. If it does not, an OOM kill is likely.

#### Running Under systemd with Podman Quadlet

Podman can generate systemd services from `.container` files (Quadlet, available in Podman 4.4 and later). This gives ordered startup, restart policy, and integration with host supervision.

```ini
# /etc/containers/systemd/rt-controller.container
[Unit]
Description=Real-time controller container
After=network-online.target irq-affinity.service
Requires=irq-affinity.service

[Container]
Image=registry.example.com/robot/rt-controller:1.0.0
Network=host
ReadOnly=true
DropCapability=ALL
NoNewPrivileges=true
Tmpfs=/tmp:rw,size=16m
PodmanArgs=--init --cpuset-cpus=2,3 --memory=512m --memory-swap=512m --ulimit=rtprio=80 --ulimit=memlock=-1:-1

[Service]
Restart=on-failure
RestartSec=500ms
TimeoutStopSec=5

[Install]
WantedBy=multi-user.target
```

Key names and available options depend on the Podman version.

### Orchestration with Kubernetes

Kubernetes schedules pods onto nodes by resource requests, but it has no native concept of real-time deadlines. Running real-time pods requires preparing nodes and constraining placement.

| Concern | Mechanism | Notes |
| --- | --- | --- |
| Dedicated cores | Kubelet CPU Manager with the `static` policy | Applies to pods in the Guaranteed QoS class with integer CPU requests equal to limits. Exclusive CPUs are removed from the shared pool |
| CPU thread siblings | CPU Manager policy option `full-pcpus-only` | Prevents two pods from sharing sibling hardware threads |
| NUMA alignment | Topology Manager (for example `single-numa-node`) | Aligns CPUs and devices. Memory alignment needs the Memory Manager |
| Reserve housekeeping cores | `reservedSystemCPUs` | Keeps system daemons and kubelet off the real-time cores |
| Node selection | Node labels, taints, and tolerations | Keep real-time pods on prepared nodes and keep other pods off them |
| Real-time priority | Container process sets its own policy | The pod spec does not set `SCHED_FIFO` priority |
| Privileges | `securityContext.capabilities` | `CAP_SYS_NICE` and `CAP_IPC_LOCK` can be added. The pod spec cannot set `rtprio` or `memlock` rlimits |
| Rlimits | Runtime-level defaults | Some runtimes (for example CRI-O) can configure default ulimits for a node. [Unverified] Check your runtime and version |
| IRQ and C-state hints | Runtime annotations in specific distributions | Some runtimes honor annotations to disable load balancing or IRQ balancing for a pod. These are runtime- and distribution-specific |
| VM-isolated pods | `runtimeClassName` (for example Kata Containers) | Adds a guest kernel and hypervisor layer with its own latency considerations |

**Example**

```yaml
apiVersion: kubelet.config.k8s.io/v1beta1
kind: KubeletConfiguration
cpuManagerPolicy: static
cpuManagerPolicyOptions:
  full-pcpus-only: "true"
topologyManagerPolicy: single-numa-node
reservedSystemCPUs: "0,1"
```

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: rt-controller
spec:
  nodeSelector:
    robot.example.com/realtime: "true"
  tolerations:
    - key: robot.example.com/realtime
      operator: Exists
      effect: NoSchedule
  containers:
    - name: controller
      image: registry.example.com/robot/rt-controller:1.0.0
      resources:
        requests: { cpu: "2", memory: 512Mi }
        limits:   { cpu: "2", memory: 512Mi }
      securityContext:
        runAsUser: 0
        allowPrivilegeEscalation: false
        readOnlyRootFilesystem: true
        capabilities:
          drop: ["ALL"]
          add: ["SYS_NICE", "IPC_LOCK"]
```

The pod runs as root with only two capabilities, because added capabilities are not effective for non-root users in the usual runtime setup. This trades the rlimit-based priority cap for a capability grant, so enforce a priority policy in application code and review. Orchestrator-level real-time support is limited and version-dependent, so validate the full chain (kubelet, runtime, kernel) with latency measurements. Pod startup, image pulls, and rescheduling are non-deterministic, and a safety-relevant controller usually runs on a fixed node.

### Alternatives and Hybrids

| Approach | Description | Real-time considerations |
| --- | --- | --- |
| Native process under systemd | No container. Service unit sets scheduling, affinity, and limits | Most direct and least layered. Packaging and dependency isolation are weaker |
| System containers (LXC, systemd-nspawn, Incus) | Full userland with init inside a namespace | Same shared-kernel semantics as application containers |
| VM-isolated containers (Kata Containers, Firecracker-based runtimes) | Each pod runs in a lightweight virtual machine | Adds vCPU scheduling, virtio I/O, and a guest kernel. Deterministic behavior requires pinned vCPUs and a real-time guest kernel. [Inference] latency is higher than native and must be measured |
| User-space kernel sandboxes (for example gVisor) | System calls intercepted by a user-space kernel | Extra latency on every syscall. Unsuitable for hard real-time paths |
| Hypervisor partitioning (static partitions) | Separate OS instances on dedicated cores, with a hypervisor enforcing memory and device isolation | Stronger isolation and fault containment. Containers can then run inside a non-critical partition |
| Bare metal or RTOS on a separate core or microcontroller | Hard real-time tasks outside Linux | Best determinism, and Linux with containers handles higher-level functions |

### Measurement and Validation

Latency claims for a container configuration are valid only for measurements taken under realistic worst-case load on the real hardware.

#### Tools

| Tool | Purpose |
| --- | --- |
| `cyclictest` | Measures timer wake-up latency per CPU (part of `rt-tests`) |
| `hwlatdetect` | Detects hardware and firmware-induced latency (such as system management interrupts) |
| `rtla timerlat` / `rtla osnoise` | Kernel tracer front end that attributes latency to interrupt, thread, and noise sources |
| `ftrace` / `trace-cmd` | Trace scheduling events, such as `sched_switch` and wake-up tracing, to find the cause of a spike |
| `stress-ng` | Generates CPU, memory, I/O, and network load in other containers |
| `perf` | Counters and profiling for cache misses and cycles |
| GPIO toggle plus oscilloscope | End-to-end validation independent of software timestamps |

```bash
# Container with the same limits as the real workload; load is applied separately
docker run --rm --cpuset-cpus=2,3 --ulimit rtprio=95 --ulimit memlock=-1:-1 \
  rt-tests:latest \
  cyclictest --mlockall --smp --priority=95 --interval=200 --distance=0 --duration=30m

# On the host, in parallel, generate load on the non-RT cores
stress-ng --cpu 2 --vm 2 --vm-bytes 75% --taskset 0,1 --timeout 30m
```

**Output**

Illustrative `cyclictest` result line (invented for demonstration, not a measurement):



```
T: 0 ( 2210) P:95 I:200 C:9000000 Min:      3 Act:    6 Avg:    6 Max:      38
```

The maximum, in microseconds, is the value that matters for deadlines. Run long tests (hours), apply load in neighboring containers and on the host, and include container lifecycle operations (start, stop, image pull, log rotation) in the test plan. Compare four configurations with identical hardware and load to isolate the container effect: native process, container with host network, container with the intended network setup, and container with the other workloads running.

#### Interference Budget

Shared caches, memory controllers, and interconnects couple containers even when CPUs are dedicated. Define the slowdown factor $\sigma$ for a task as:

$$\sigma = \frac{C_{contended}}{C_{isolated}}$$

where $C_{isolated}$ is the worst-case execution time measured while other workloads are idle and $C_{contended}$ is the same measurement while other containers run memory-heavy loads. For a fixed-priority periodic task $i$ with blocking time $B_i$, the worst-case response time is the smallest solution of:

$$R_i = \sigma C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil \sigma C_j$$

where $hp(i)$ is the set of higher-priority tasks on the same core and $T_j$ is the period of task $j$. On a PREEMPT_RT kernel $B_i$ is dominated by bounded non-preemptible sections and priority-inheritance effects, and it must be measured, not assumed. Cache and memory-bandwidth partitioning through hardware features (Intel Resource Director Technology via the `resctrl` filesystem, Arm MPAM where implemented) can reduce $\sigma$. Some container runtimes can assign containers to those classes, but support depends on the runtime and version.

### Safety, Security, and Lifecycle

| Concern | Guidance |
| --- | --- |
| Shared failure domain | A kernel fault, a runaway kernel-level resource consumer, or a hardware fault affects every container. Safety functions need an independent mechanism, such as a hardware watchdog output or safe torque off, that does not depend on the container engine or the Linux kernel |
| Safe state on stop | A container stop sends `SIGTERM` and, after the timeout, `SIGKILL`. The control process must drive actuators to a defined safe state on `SIGTERM`, and the system must also fail safe on `SIGKILL` or loss of heartbeat. Keep `--stop-timeout` short and consistent with the machine's safe-stop time |
| Watchdogs | A hardware watchdog device normally has a single opener. Let the host supervisor (systemd) own it, and have the container send heartbeats to the host through a validated channel |
| Privilege | Avoid `--privileged`. Grant specific capabilities and devices, keep the root filesystem read-only, and enable `no-new-privileges`. A container that can change scheduling policy at will, or load kernel modules, can compromise the whole host |
| Device access | Pass individual device nodes (`--device`) with minimal permissions. Review each for DMA capability: a DMA-capable device without IOMMU enforcement can bypass memory isolation |
| Supply chain | Pin image digests, build reproducibly, sign images, generate a software bill of materials, and scan for known vulnerabilities, because a containerized control stack inherits its base image's dependencies |
| Updates | Prefer atomic, rollback-capable updates (for example A/B image or root filesystem updates) and avoid in-place package upgrades inside a running container |
| Side channels | Co-located containers share caches and may leak information through timing. Consider the threat model before co-hosting control software with untrusted workloads |
| Certification | A container runtime and a general-purpose Linux kernel are rarely accepted as the sole basis for high-integrity functional safety arguments. Confirm requirements with a safety assessor for the applicable standard |

### Architecture Patterns

```mermaid
flowchart TB
    subgraph HW["Hardware: SoC with dedicated safety output"]
        CORES["Cores 0-1: housekeeping"]
        RTC["Cores 2-3: isolated"]
        NIC["Fieldbus NIC and CAN"]
        WD["Hardware watchdog and safe torque off"]
    end
    subgraph HOST["Host: PREEMPT_RT Linux, systemd"]
        PREP["Boot params, IRQ affinity, PTP, qdisc setup"]
        SUP["Supervisor: health checks, watchdog petting"]
        ENG["Container engine (containerd or Podman)"]
    end
    subgraph RT["RT control container (cores 2-3, SCHED_FIFO, mlockall)"]
        CTRL["Motion control loop and fieldbus master"]
    end
    subgraph NONRT["Non-RT containers (cores 0-1, fair class)"]
        PERC["Perception and planning"]
        TEL["Telemetry and cloud link"]
    end
    HW --> HOST
    PREP --> ENG
    ENG --> RT
    ENG --> NONRT
    NIC -.->|"NIC in container namespace"| CTRL
    CTRL <-->|"shared-memory ring, validated messages"| PERC
    SUP -->|"heartbeat monitoring"| CTRL
    SUP --> WD
    CTRL -.->|"safe state on heartbeat loss"| WD
```

| Pattern | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Native RT, containerized rest | The control loop runs as a host service, and perception, planning, and cloud software run in containers | Shortest path for the critical loop, and containers give packaging benefits to the rest | Two deployment models to maintain |
| RT container on a prepared host | The control loop runs in a container with dedicated cores, rlimits, and host-configured IRQs | Uniform packaging and deployment across the stack | Depends on correct host tuning and permission setup |
| Containers inside a real-time VM or partition | The whole container host runs as a guest on a pinned-vCPU hypervisor, next to a separate safety partition | Stronger fault containment, and safety logic stays outside Linux | Added latency sources from virtualization |
| Orchestrated RT nodes | Kubernetes with CPU Manager and node taints, running RT pods on dedicated nodes | Fleet management and declarative deployment | Complexity, non-deterministic scheduling and startup, limited native RT support |
| Container for development, native for production | Containers for builds, simulation, and tests, with the production image built from the same sources | Reproducible toolchains and CI | Production behavior must still be verified on the target |

```mermaid
flowchart TD
    A{"Does a deadline miss cause physical harm, or is certified isolation required?"}
    A -- "Yes" --> B["Separate safety path: RTOS, bare metal, or certified partition, with Linux and containers for non-critical functions"]
    A -- "No" --> C{"Are cycle times tight enough that scheduler, network-stack, or lifecycle jitter matters?"}
    C -- "Yes, very tight" --> D["Native RT service on PREEMPT_RT host, containerize everything else"]
    C -- "Moderate" --> E{"Can the host dedicate and isolate cores, and set IRQs and rlimits?"}
    E -- "Yes" --> F["RT container with cpuset, rlimit priority cap, mlockall, and host or dedicated NIC"]
    E -- "No" --> G["Run the loop natively or revisit the hardware choice"]
    C -- "Relaxed (soft real time)" --> H["Standard containers with cpusets and no CPU quotas"]
```

The thresholds that separate "very tight", "moderate", and "relaxed" are platform-specific. [Inference] They should be set from measured worst-case latency on the target hardware and not from rules of thumb.

### Debugging Container Real-Time Problems

| Symptom | First checks |
| --- | --- |
| `sched_setscheduler` fails with `EPERM` | `RLIMIT_RTPRIO` and `CAP_SYS_NICE`, seccomp profile, RT group budget on cgroup v1, user namespace |
| `mlockall` fails or process is OOM-killed | `RLIMIT_MEMLOCK` and `CAP_IPC_LOCK`, `memory.max` below the locked footprint |
| Periodic stalls of regular period | CPU bandwidth throttling (`cpu.stat` fields `nr_throttled` and `throttled_usec`), timer-driven housekeeping |
| Latency spikes only with other containers busy | Cache and memory-bandwidth contention, shared interrupts, shared network or storage paths |
| Spikes at start, stop, or deployment | Lifecycle operations (mounts, cgroup changes, image extraction) on the host |
| Threads all stuck on one CPU | Isolated CPUs without per-thread affinity, so no load balancing |
| Wake-up latency higher than native | CPU frequency or deep idle states, interrupt placement, a competing higher-priority thread, SMT sibling activity |
| Network jitter | Bridge, NAT, and conntrack processing, shared NIC queues, firewall rules |
| No data across containers via shared memory | Different IPC namespaces or mounts, user ID and permission mismatch |

Collect kernel traces on the host. A container often lacks access to tracing facilities by design, and granting that access inside the container weakens its isolation.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using `--cpus` to "reserve" CPU for a controller | Periodic throttling of non-RT threads, unpredictable stalls | Use `--cpuset-cpus` and keep neighbors on other cores |
| Running the container as `--privileged` to get RT working | Large attack surface, shared failure domain widened | Grant minimum capabilities or rlimits |
| Assuming a container isolates timing | Noisy neighbors via shared kernel, cache, and memory | Partition cores, cache, and bandwidth, and measure under load |
| Hard-coding CPU numbers | Affinity errors when the cpuset differs | Read the allowed set at startup |
| Priority 99 for the application | Starves interrupt threads and kernel work | Define a host-wide priority map |
| Forgetting host-level tuning | Container settings cannot fix IRQ placement or power states | Configure the host first and verify with traces |
| Logging to standard output in RT threads | Blocking on the log driver | Ring buffer and non-blocking log mode |
| Writes to the overlay filesystem in the loop | Copy-up and writeback stalls | Pre-created files, tmpfs, volumes, and no I/O in the RT path |
| Memory limit equal to expected use | OOM kill because locked memory cannot be reclaimed | Add headroom and test at peak load |
| Default bridge network for fieldbus traffic | Added latency and jitter | Host network, dedicated NIC namespace, or SR-IOV |
| Assuming rlimits and RT behavior match across cgroup v1 and v2 | Works on one host and fails on another | Test on every supported kernel and runtime combination |
| Stopping the container as the only safe-stop mechanism | Unsafe state during crash or kill | Independent hardware safe-state path and heartbeat supervision |
| Unpinned images and unreviewed base updates | Behavior drift between deployments | Pin digests, test each image on target hardware |

**Conclusion**

Containers are a packaging and resource-control mechanism layered on a single shared Linux kernel, so they neither add nor remove the kernel's real-time capability. Deterministic behavior comes from the host: a PREEMPT_RT kernel, isolated cores, deliberate interrupt placement, fixed power and frequency policy, and a priority map that accounts for interrupt threads. Inside the container, the design choices that matter are using cpusets rather than CPU quotas, granting real-time scheduling through a capped rlimit or minimal capabilities, locking and pre-faulting memory with a limit that leaves headroom, taking the network and logging paths out of the critical loop, and exchanging data with other containers through validated shared memory. Containers do not provide hardware-level fault containment, so safety functions need an independent mechanism and a hypervisor or separate processor where certified isolation is required. The reliable method is to treat the container configuration as code, measure worst-case latency under realistic load on the target hardware, and repeat the measurement after every kernel, runtime, image, or configuration change.

**Related Topics**

- PREEMPT_RT tuning: threaded interrupts, priority inheritance, and latency tracing with `rtla` and `ftrace`
- cgroup v2 internals: cpuset partitions, `cpu.max`, memory protection, and I/O controllers
- Linux capabilities, seccomp profiles, and AppArmor or SELinux policy for device-owning containers
- Container networking for industrial Ethernet: macvlan, ipvlan, SR-IOV, TSN queue disciplines, and PTP
- ROS 2 deployment in containers: DDS shared-memory transports and `ros2_control` real-time threads
- Kubernetes CPU Manager, Topology Manager, Memory Manager, and real-time node preparation
- Kata Containers, Firecracker, and VM-isolated container runtimes for mixed-criticality workloads
- Hypervisor-based partitioning with containers inside a non-critical partition
- Cache and memory-bandwidth partitioning with Intel RDT, Arm MPAM, and `resctrl`
- Hardware watchdog and safe-state design for containerized controllers
- Image build pipelines: reproducible builds, SBOM generation, signing, and A/B update schemes
- Real-time benchmarking methodology: load generation, long-duration tests, and acceptance criteria