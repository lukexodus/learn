## Soft PLCs, Container PLCs, and Virtual PLCs


### Overview

A conventional **Programmable Logic Controller (PLC)** is a purpose-built device. A dedicated CPU, a real-time firmware, and a backplane of I/O modules are shipped and certified together. **Software-defined control** separates these parts. The control program and its runtime become software that can run on general-purpose or industrial computing hardware, while I/O is reached over a network (EtherCAT, PROFINET, EtherNet/IP, Modbus TCP, OPC UA) or through interface cards.

Three related ideas describe this separation. Vendors use the terms inconsistently, so the definitions below are working definitions for this reference.

| Term | Working definition | Typical packaging |
| --- | --- | --- |
| **Soft PLC** | An IEC 61131-3 (or IEC 61499) runtime installed as software on a PC-class host, scheduled by a real-time-capable OS | Native installation on an industrial PC, an edge box, or a "PC-based control" platform |
| **Container PLC** | A PLC runtime and its application packaged as an OCI container image and run by a container engine (Docker, Podman, containerd) on a Linux host | Container image, often deployed through an edge-management platform or an orchestrator |
| **Virtual PLC (vPLC)** | A PLC runtime executing inside a virtual machine, a hypervisor partition, or a managed virtualized pool, so one logical controller is decoupled from a particular physical machine | VM image on KVM, Xen, Hyper-V, VMware, or a partitioning hypervisor; vendor products may also use "virtual PLC" for managed container deployments |

All three execute the same cyclic scan model: read inputs, execute the program, write outputs, then run communications and housekeeping. What changes is the **determinism budget**, the **failure model**, the **isolation model**, and the **lifecycle model**.

**Key Points**

- Virtualization and containers add layers between the control logic and the hardware. Each layer can add latency and jitter, so determinism must be engineered and measured, not assumed.
- A container shares the host kernel. Its real-time behavior is largely the real-time behavior of the host kernel configuration.
- A soft PLC has no backplane, so I/O comes through a dedicated network or interface, and the loss of that path must be handled by fail-safe design.
- Safety functions are not moved into general-purpose containers or VMs. They stay in independent, certified safety systems.
- The main gains are hardware independence, faster deployment, consolidation, and DevOps-style lifecycle management. The main costs are tuning effort, a larger cybersecurity surface, and a larger blast radius when one host carries many controllers.

### Terminology

| Term | Meaning |
| --- | --- |
| **Scan cycle / task period ($T$)** | The period at which a PLC task executes; for example 1 ms, 10 ms, or 100 ms |
| **Jitter ($J$)** | The deviation of the actual task start time from its ideal periodic time |
| **WCET ($C_{wcet}$)** | Worst-case execution time of the control task |
| **Deadline miss (overrun)** | A task instance that does not complete before its deadline, normally the next period |
| **PREEMPT_RT** | A set of Linux kernel real-time features, merged into mainline Linux in recent releases [Unverified: availability depends on the kernel version in use] |
| **CPU isolation** | Reserving CPU cores for the control task so general system activity cannot run on them |
| **OCI** | Open Container Initiative, the specification family for container images and runtimes |
| **cgroup / namespace** | Linux kernel mechanisms for resource control and isolation, which containers use |
| **Hypervisor (Type 1 / Type 2)** | Software that runs virtual machines, on bare metal or on top of a host OS |
| **Partitioning hypervisor** | A hypervisor that statically assigns cores, memory, and devices to partitions to limit interference (for example Jailhouse or ACRN) |
| **SR-IOV / VFIO passthrough** | Mechanisms that give a VM or container direct access to a NIC (or a virtual function of it), bypassing the software switch |
| **TSN** | Time-Sensitive Networking, IEEE 802.1 standards for deterministic Ethernet |
| **PTP (IEEE 1588)** | Precision Time Protocol, used for sub-microsecond to microsecond clock synchronization |
| **Fail-safe output state** | The value an output takes when control is lost; enforced by the I/O device, not by the failed controller |
| **Retentive data** | Variables whose values survive a restart, held in persistent storage |
| **Software-defined automation** | A lifecycle model in which control software is deployed, versioned, and updated independently of hardware |

### Architecture Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 360" width="860" height="360" font-family="sans-serif" font-size="13">
<title>Soft PLC, Container PLC, and Virtual PLC Software Stacks (svg_diagram)</title>
<rect x="0" y="0" width="860" height="360" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Soft PLC, Container PLC, and Virtual PLC Software Stacks (svg_diagram)</text>

<text x="150" y="50" text-anchor="middle" font-weight="bold" fill="`#111111`">Soft PLC (native)</text>

<text x="430" y="50" text-anchor="middle" font-weight="bold" fill="`#111111`">Container PLC</text>

<text x="710" y="50" text-anchor="middle" font-weight="bold" fill="`#111111`">Virtual PLC (VM)</text>

<rect x="20" y="110" width="260" height="40" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="150" y="135" text-anchor="middle" fill="#111111">PLC application</text>
<rect x="20" y="156" width="260" height="40" rx="6" fill="#e6fcf5" stroke="#0b7285" stroke-width="2" />
<text x="150" y="181" text-anchor="middle" fill="#111111">PLC runtime</text>
<rect x="20" y="202" width="260" height="40" rx="6" fill="#fff4e6" stroke="#d9480f" stroke-width="2" />
<text x="150" y="227" text-anchor="middle" fill="#111111">RT-capable host OS</text>
<rect x="20" y="248" width="260" height="40" rx="6" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<text x="150" y="273" text-anchor="middle" fill="#111111">Hardware (CPU, I/O NICs)</text>
<rect x="300" y="64" width="260" height="40" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="430" y="89" text-anchor="middle" fill="#111111">PLC application</text>
<rect x="300" y="110" width="260" height="40" rx="6" fill="#e6fcf5" stroke="#0b7285" stroke-width="2" />
<text x="430" y="135" text-anchor="middle" fill="#111111">PLC runtime (in container)</text>
<rect x="300" y="156" width="260" height="40" rx="6" fill="#f3f0ff" stroke="#6741d9" stroke-width="2" />
<text x="430" y="181" text-anchor="middle" fill="#111111">Container engine (cgroups, namespaces)</text>
<rect x="300" y="202" width="260" height="40" rx="6" fill="#fff4e6" stroke="#d9480f" stroke-width="2" />
<text x="430" y="227" text-anchor="middle" fill="#111111">RT-capable host Linux kernel</text>
<rect x="300" y="248" width="260" height="40" rx="6" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<text x="430" y="273" text-anchor="middle" fill="#111111">Hardware (CPU, I/O NICs)</text>
<rect x="580" y="64" width="260" height="40" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="710" y="89" text-anchor="middle" fill="#111111">PLC application</text>
<rect x="580" y="110" width="260" height="40" rx="6" fill="#e6fcf5" stroke="#0b7285" stroke-width="2" />
<text x="710" y="135" text-anchor="middle" fill="#111111">PLC runtime</text>
<rect x="580" y="156" width="260" height="40" rx="6" fill="#fff4e6" stroke="#d9480f" stroke-width="2" />
<text x="710" y="181" text-anchor="middle" fill="#111111">Guest OS (RT-capable)</text>
<rect x="580" y="202" width="260" height="40" rx="6" fill="#f3f0ff" stroke="#6741d9" stroke-width="2" />
<text x="710" y="227" text-anchor="middle" fill="#111111">Hypervisor (KVM, Xen, partitioning)</text>
<rect x="580" y="248" width="260" height="40" rx="6" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<text x="710" y="273" text-anchor="middle" fill="#111111">Hardware (CPU, I/O NICs)</text>

<text x="150" y="318" text-anchor="middle" font-size="12" fill="`#111111`">Isolation: process level</text>

<text x="430" y="318" text-anchor="middle" font-size="12" fill="`#111111`">Isolation: namespaces, shared kernel</text>

<text x="710" y="318" text-anchor="middle" font-size="12" fill="`#111111`">Isolation: separate guest kernel</text>

<text x="430" y="342" text-anchor="middle" font-size="12" fill="`#111111`">More layers add flexibility, and more places for jitter to originate</text>

</svg>

| Dimension | Hardware PLC | Soft PLC (native) | Container PLC | VM-based virtual PLC |
| --- | --- | --- | --- | --- |
| Determinism | Designed in; vendor-characterized | Good with a tuned RT OS | Equal to the host kernel configuration, minus any container networking overhead | Depends on hypervisor and device assignment; partitioning hypervisors are strongest |
| Isolation between controllers | Physical | Process level only | Namespace and cgroup isolation, shared kernel | Separate guest kernels |
| Hardware independence | Low | Medium (needs compatible OS and NICs) | High across Linux hosts | High, including live migration in some platforms [Inference: migration is usually unsuitable for hard real-time control] |
| Deployment speed | Slow (physical) | Moderate | Fast, image-based | Moderate to fast |
| Resource overhead | Fixed hardware | Low | Low | Higher (guest OS per instance) |
| Rollback | Re-download program | Reinstall or restore | Re-deploy previous image tag | Restore snapshot or image |
| Attack surface | Small, closed firmware | General-purpose OS | General-purpose OS plus container tooling | General-purpose OS plus hypervisor |
| Typical cycle times | Microseconds to milliseconds | Hundreds of microseconds and up | Often 1 ms and up when tuned [Inference] | Often 1 ms and up when tuned [Inference] |
| Certified safety functions | Available as safety variants | Not as general-purpose runtime | Not appropriate | Not appropriate unless a vendor explicitly certifies the configuration |

### Why Move Control to Software

| Driver | Explanation |
| --- | --- |
| **Consolidation** | Several controllers can share one host, which reduces hardware count and cabinet space |
| **Hardware lifecycle decoupling** | Replace a failed or obsolete host without rewriting the control program |
| **Faster iteration** | Image-based deployment, versioning, and rollback resemble modern software delivery |
| **Co-location of workloads** | Control, vision, analytics, and robotics middleware can share an edge node while remaining logically separated |
| **Better testing** | The same runtime image can run in a simulator, a CI pipeline, and the plant, which supports repeatable regression testing |
| **Scalability** | A new line can instantiate a tested controller image rather than commissioning a new device |
| **Central management** | Fleet inventory, update orchestration, and configuration drift detection |

**When not to use them:** safety functions, very fast motion loops without verified jitter margins, installations with no skilled team for OS-level tuning and patching, and sites that cannot accept a general-purpose OS in the control path.

### Deployment Topologies

```mermaid
flowchart TD
    subgraph EDGE["Edge host (RT-tuned Linux)"]
        direction TB
        C1["Container: PLC instance A"]
        C2["Container: PLC instance B"]
        C3["Container: ROS 2 / vision (non-RT cores)"]
        MGR["Agent: orchestration, logging, update"]
    end
    NICA["Dedicated NIC: fieldbus network"]
    NICB["Management NIC: IT / OT network"]
    IOA["Remote I/O (EtherCAT / PROFINET)"]
    DRV["Drives and robot controllers"]
    SCADA["SCADA / HMI / historian"]
    SAFE["Independent safety PLC and safety I/O"]
    C1 --> NICA
    C2 --> NICA
    NICA --> IOA
    NICA --> DRV
    MGR --> NICB
    C1 --> NICB
    NICB --> SCADA
    SAFE -.->|"hard-wired or safe fieldbus"| DRV
    SAFE -.-> IOA
```

Common topology patterns:

| Pattern | Description | Typical concern |
| --- | --- | --- |
| **One host, one controller** | A soft PLC replaces a hardware PLC 1:1 | Simplest. Tuning is local |
| **One host, many controllers** | Several PLC containers or VMs share a host | Shared-fate failure; resource interference |
| **Active/standby pair** | Two hosts, the standby takes over on failure | State replication and failover time |
| **Edge cluster** | Several nodes under an orchestrator | Scheduling latency, network determinism |
| **Hybrid** | Hardware PLCs for fast or safety-related tasks; soft PLCs for coordination and supervisory tasks | Interface definition between the two |

### Real-Time Foundations

#### Timing Budget

Define the actual start-time jitter of instance $i$ of a task with period $T$ and first release at $t_0$:

$$J_i = t_{start,i} - (t_0 + iT)$$

The task meets its deadline $D \le T$ if the total response time stays within it:

$$R_{worst} = J_{max} + C_{wcet} + T_{io} \le D$$

where $C_{wcet}$ is worst-case execution time and $T_{io}$ is the I/O exchange time. For $T = 1\ \text{ms}$, $C_{wcet} = 350\ \mu\text{s}$, $J_{max} = 120\ \mu\text{s}$, and $T_{io} = 200\ \mu\text{s}$:

$$R_{worst} = 120 + 350 + 200 = 670\ \mu\text{s}, \qquad \text{margin} = 1000 - 670 = 330\ \mu\text{s}\ (33\%)$$

Two cautions apply. First, $J_{max}$ must come from long, loaded measurements, because the largest jitter is often a rare event (a firmware interrupt, a cache or memory-contention burst, or a page fault). Second, a measured maximum is evidence, not proof, of the true worst case [Inference].

#### Sources of Jitter and Mitigations

| Source | Effect | Typical mitigation |
| --- | --- | --- |
| Non-real-time scheduling | Task delayed by other processes | `SCHED_FIFO` or `SCHED_DEADLINE` with PREEMPT_RT kernel |
| Shared CPU cores | Cache and scheduling interference | Core isolation and CPU affinity |
| Interrupts on control cores | Preemption by device interrupts | IRQ affinity to housekeeping cores |
| Timer tick | Periodic kernel work on control cores | Tickless operation on isolated cores (`nohz_full`) |
| RCU callbacks | Kernel housekeeping on control cores | `rcu_nocbs` on isolated cores |
| Page faults and swapping | Unbounded delays | `mlockall`, pre-faulted memory, no swap |
| Dynamic memory allocation in the cycle | Allocator latency | Pre-allocate; avoid allocation in the scan |
| CPU power states and frequency scaling | Wake-up latency, speed changes | Limit C-states, fixed performance governor |
| System Management Interrupts (firmware) | Invisible stalls | Select hardware with minimal SMI use; measure |
| Shared caches, memory bandwidth, SMT siblings | Interference from noisy neighbors | Disable SMT on control cores or reserve sibling pairs; cache partitioning where available |
| Virtual networking (bridges, NAT, overlay) | Added and variable latency | Dedicated NIC, macvlan, SR-IOV, or host networking for fieldbus traffic |
| Hypervisor scheduling | Vcpu descheduling | Pinned vcpus, dedicated cores, partitioning hypervisor |
| Logging and disk I/O in the control path | Blocking calls | Asynchronous logging on non-RT cores |

Illustrative host configuration for a four-core machine, reserving cores 2 and 3 for control. Parameter names and valid syntax vary by kernel version, so verify against the documentation of the installed kernel.

```text
# Kernel command line (illustrative)
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0,1 processor.max_cstate=1 intel_idle.max_cstate=0

# Runtime settings (illustrative)
# Performance governor on all cores; swap disabled; PTP and NTP daemons on housekeeping cores only
```

#### Measuring Jitter

The standard approach is to run a periodic loop with an **absolute** timer (`TIMER_ABSTIME`), so that wake-up error does not accumulate, and to record the difference between the intended and actual wake time.

```c
/* jitter.c : periodic wake-up latency probe.  Build: gcc -O2 -o jitter jitter.c */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <sched.h>
#include <sys/mman.h>

static inline int64_t to_ns(const struct timespec *t) {
    return (int64_t)t->tv_sec * 1000000000LL + t->tv_nsec;
}
static inline void add_ns(struct timespec *t, int64_t ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

int main(int argc, char **argv) {
    const int64_t period_ns = 1000000;                 /* 1 ms task period */
    const long n = (argc > 1) ? atol(argv[1]) : 60000; /* 60 s at 1 ms */

    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp))
        perror("sched_setscheduler (continuing without RT priority)");
    if (mlockall(MCL_CURRENT | MCL_FUTURE))
        perror("mlockall");

    int64_t *lat = malloc((size_t)n * sizeof *lat);
    if (!lat) return 1;
    memset(lat, 0, (size_t)n * sizeof *lat);           /* pre-fault the buffer before timing starts */

    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (long i = 0; i < n; i++) {
        add_ns(&next, period_ns);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        clock_gettime(CLOCK_MONOTONIC, &now);
        lat[i] = to_ns(&now) - to_ns(&next);           /* wake-up lateness in ns */
    }
    for (long i = 0; i < n; i++) printf("%lld\n", (long long)lat[i]);
    free(lat);
    return 0;
}
```

```python
# jitter_stats.py : summarize wake-up latencies (ns), one value per line on stdin
import sys

values = sorted(int(line) for line in sys.stdin if line.strip())
n = len(values)

def pct(p: float) -> int:
    return values[min(n - 1, int(p / 100.0 * n))]

budget_us = 150.0   # example allowance for J_max in the timing budget
over = sum(1 for v in values if v / 1000.0 > budget_us)

print(f"samples      : {n}")
print(f"mean         : {sum(values) / n / 1000.0:8.1f} us")
print(f"p50 / p99    : {pct(50) / 1000.0:8.1f} / {pct(99) / 1000.0:8.1f} us")
print(f"p99.9        : {pct(99.9) / 1000.0:8.1f} us")
print(f"max          : {values[-1] / 1000.0:8.1f} us")
print(f"> {budget_us:.0f} us budget: {over} samples")
```

Usage: `./jitter 3600000 | python3 jitter_stats.py` for a one-hour run at 1 ms.

**Output** (illustrative values, not measurements from any particular system)

```text
Untuned general-purpose host under load:
  p50 / p99 :    62.0 /  410.0 us      max : 3800.0 us      > 150 us budget: 5120 samples

Tuned host (RT kernel, isolated cores, locked memory) under the same load:
  p50 / p99 :     9.0 /   22.0 us      max :   71.0 us      > 150 us budget: 0 samples
```

For production validation, the Linux `cyclictest` tool from the rt-tests suite is the common reference. A typical invocation is shown below (options may differ between versions). Run it under a **realistic load** (control tasks, networking, logging, and stress workloads) for many hours, and run it **inside the actual container or VM**, not only on the host.

```text
cyclictest --mlockall --priority=95 --affinity=2 --threads=1 --interval=1000 \
           --duration=24h --histogram=400 --histfile=hist.txt
```

### Container PLCs

#### What a Container Provides and What It Does Not

A container is a regular Linux process (or process group) with restricted views of the system (namespaces) and restricted resource use (cgroups). It is **not** a separate kernel.

| Property | Implication for control |
| --- | --- |
| Shares the host kernel | Real-time behavior, drivers, and scheduling are those of the host. A non-RT host gives a non-RT container |
| Starts in seconds | Fast restart is convenient, but also dangerous if a restart re-energizes outputs unexpectedly |
| Image is immutable and versioned | Strong basis for reproducibility, rollback, and audit |
| Resource limits via cgroups | Useful for isolating CPU and memory, but not a guarantee of zero interference (shared caches and memory bandwidth remain shared) |
| Network modes (bridge, host, macvlan, etc.) | Bridge and NAT add latency and variability; fieldbus traffic needs a direct path |
| Kernel modules cannot be loaded from within a normal container | Kernel-space fieldbus masters live on the host; user-space masters or raw-socket stacks are easier to containerize [Inference] |
| Container escape is a real risk class | Privileged containers weaken isolation. Grant only the capabilities required |

#### Container Requirements for Real-Time Control

| Need | Typical container setting (Docker/Compose-style names; verify per engine and version) |
| --- | --- |
| Real-time scheduling | `cap_add: SYS_NICE`, `ulimits: rtprio`. On older cgroup v1 hosts, RT bandwidth control (`--cpu-rt-runtime`) may also be required [Unverified: RT scheduling behavior under cgroup v2 depends on kernel configuration] |
| Locked memory | `cap_add: IPC_LOCK`, `ulimits: memlock: -1` |
| Exclusive CPUs | `cpuset` (`--cpuset-cpus`), aligned with host `isolcpus` |
| Raw Ethernet access for a fieldbus stack | `cap_add: NET_RAW`, and a NIC or macvlan interface exposed to the container |
| Persistent retentive data | A dedicated volume on durable storage |
| No swap | `memswap_limit` equal to `mem_limit` |
| Minimal privileges | `cap_drop: ALL`, then add only what is needed; read-only root filesystem |
| Defined shutdown | A short stop grace period; the runtime handles `SIGTERM` by entering a safe stop |

#### Example Image and Compose File

The image below uses a placeholder vendor runtime package. The package name, paths, and command-line options are illustrative and must be replaced with those of the actual runtime.

```dockerfile
# Dockerfile (illustrative)
FROM debian:12-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Vendor runtime installed from a supplied package (placeholder name and version)
COPY vendor/plc-runtime_1.4.2_amd64.deb /tmp/plc-runtime.deb
RUN dpkg -i /tmp/plc-runtime.deb && rm /tmp/plc-runtime.deb

# Compiled application from the engineering tool or CI pipeline
COPY build/line1.app /opt/plc/app/line1.app

LABEL org.opencontainers.image.title="plc-line1" \
      org.opencontainers.image.version="1.4.2"

ENTRYPOINT ["/opt/plc/bin/plc-runtime", "--app", "/opt/plc/app/line1.app", \
            "--retain-dir", "/var/lib/plc/retain"]
```

```yaml
# docker-compose.yml (illustrative)
services:
  plc-line1:
    image: registry.example.local/plc/line1:1.4.2     # pin by tag; prefer an immutable digest
    cpuset: "2,3"                                     # cores isolated on the host
    mem_limit: 1g
    memswap_limit: 1g                                 # no swap
    cap_drop: [ALL]
    cap_add: [SYS_NICE, IPC_LOCK, NET_RAW]            # RT priority, locked memory, raw fieldbus frames
    ulimits:
      rtprio: 95
      memlock: { soft: -1, hard: -1 }
    read_only: true
    tmpfs: [/tmp]
    volumes:
      - plc_retain:/var/lib/plc/retain                # retentive variables on durable storage
    networks: [fieldbus]
    stop_grace_period: 5s
    restart: "no"                                     # restarts are a supervised, deliberate action
networks:
  fieldbus:
    driver: macvlan
    driver_opts: { parent: eth1 }                     # dedicated NIC for I/O traffic
volumes:
  plc_retain: {}
```

Notes on this configuration:

- The container runs as root **inside** the container, but with every capability dropped except the three needed. Running as a non-root user requires file or ambient capabilities for the runtime binary, and file capabilities do not take effect under `no-new-privileges`, so the two measures must be chosen together with care.
- `restart: "no"` is a deliberate design choice. An automatic restart after a crash may resume a process with machines in an unknown state. Whether to restart automatically is a safety and process decision.
- A macvlan network gives the container its own MAC address on the physical NIC and avoids the software bridge, but a host cannot normally talk to its own macvlan children without extra configuration, and switch and fieldbus behavior with multiple MAC addresses should be validated.

#### Orchestration

Orchestrators such as Kubernetes (or lightweight distributions at the edge) automate placement, restart, and updates. For control workloads, several features are relevant.

```yaml
# Pod fragment (illustrative)
apiVersion: v1
kind: Pod
metadata:
  name: plc-line1
  annotations:
    k8s.v1.cni.cncf.io/networks: fieldbus-macvlan   # secondary network via a multi-network CNI
spec:
  priorityClassName: plc-critical
  restartPolicy: Never                              # restart is a supervised decision
  terminationGracePeriodSeconds: 5
  nodeSelector:
    automation/rt-capable: "true"
  containers:
    - name: runtime
      image: registry.example.local/plc/line1:1.4.2
      resources:
        requests: { cpu: "2", memory: 1Gi }         # equal requests and limits with integer CPUs:
        limits:   { cpu: "2", memory: 1Gi }         # Guaranteed QoS, eligible for exclusive CPUs
      securityContext:
        readOnlyRootFilesystem: true
        capabilities:
          drop: [ALL]
          add: [SYS_NICE, IPC_LOCK, NET_RAW]
```

| Feature | Role |
| --- | --- |
| Static CPU manager policy | Gives Guaranteed-QoS pods exclusive CPUs (a kubelet setting) |
| Topology manager | Aligns CPUs, memory, and devices to the same NUMA node |
| Multi-network CNI | Attaches a dedicated fieldbus interface in addition to the pod network |
| Node labels, taints, and affinity | Keep control workloads on RT-tuned nodes and away from noisy neighbors |
| Anti-affinity | Keeps redundant instances on different hosts |
| Priority classes | Prevent preemption of control pods by lower-priority workloads |

Orchestration timing matters. Detecting a failed node and rescheduling a pod elsewhere typically takes seconds to tens of seconds [Inference: depends on configuration], which is far too slow to act as the **only** failover mechanism for a fast process. In practice, a running pod continues to execute if the control plane becomes unreachable, but this behavior should be confirmed for the specific distribution. Fast failover for control is normally implemented in the PLC runtime layer (primary and standby with state synchronization), and the orchestrator handles slower recovery and re-provisioning.

### Virtual PLCs

A virtual PLC runs the control runtime inside a virtual machine. Compared with containers, a VM brings a separate guest kernel, stronger isolation, and the ability to run a different OS per workload, at the price of more overhead and more scheduling layers.

| Technique | Purpose |
| --- | --- |
| **vCPU pinning** | Bind each virtual CPU to a dedicated physical core |
| **Dedicated cores and memory (huge pages)** | Reduce interference and translation overhead |
| **PCI passthrough (VFIO)** | Give the guest direct control of a NIC for fieldbus traffic |
| **SR-IOV virtual functions** | Share one physical NIC among several guests with hardware-level separation |
| **Paravirtual NICs (virtio) with tuning** | Acceptable for supervisory or slower control traffic; adds variability for fast cycles |
| **Partitioning hypervisors (static partitioning)** | Hard assignment of cores, memory, and devices to partitions, minimizing interference |
| **Time synchronization** | Host disciplines the clock through PTP; guests use a paravirtual clock source, or have a PTP-capable passthrough NIC |
| **Snapshots and templates** | Fast cloning of validated controller VMs; snapshot restore must respect retentive data |
| **Live migration** | Movement of a running VM between hosts; the pause involved is normally unacceptable for hard real-time control [Inference] |

A frequent mixed design places a **real-time partition** (the PLC runtime) and a **general-purpose partition** (HMI, analytics, container workloads) on one multicore platform, with an explicit communication channel between them.

### I/O Connectivity

A soft PLC has no proprietary backplane. All I/O arrives through a network or an interface, so the I/O path is part of the control design.

| I/O option | Notes |
| --- | --- |
| **EtherCAT** | A user-space or kernel-space master with a dedicated NIC; cycle times from a few hundred microseconds upward, depending on slave count and master implementation [Inference] |
| **PROFINET IO controller** | Runtime-provided stack; real-time classes need NIC and stack support |
| **EtherNet/IP scanner** | Cyclic implicit messaging to adapters |
| **Modbus TCP / OPC UA client** | Simple and flexible; not suited to hard-deterministic loops without testing |
| **Remote I/O with fieldbus couplers** | The most common approach for soft PLCs |
| **Local I/O cards (PCIe)** | Lowest latency, but ties the control to specific hardware |
| **TSN-enabled Ethernet** | Scheduled traffic and time synchronization for deterministic exchange [Unverified: ecosystem support is still maturing and differs by vendor] |

Design rules:

- Use a **dedicated NIC and network segment** for cyclic I/O traffic. Do not share it with IT traffic, update downloads, or remote access.
- Keep I/O traffic **out of software bridges and overlay networks** in the real-time path.
- Check how the I/O device behaves when the controller stops talking. Configure **device-side watchdogs** and **fail-safe output values**, because a crashed container cannot de-energize its own outputs.
- Verify the I/O update model (synchronous or asynchronous with the task) when computing $T_{io}$.

### Time Synchronization

- The **host** runs the clock discipline (for example a PTP daemon and a clock-synchronization tool), and containers inherit the host clock. A container does not run its own independent system clock.
- For VMs, the guest must receive a stable clock source (a paravirtual clock disciplined by the host, or PTP through a passthrough or SR-IOV NIC).
- Ensure that **time steps** (sudden clock jumps, for example from an NTP correction) are not applied to the system clock the PLC uses for its cyclic timing. Use the monotonic clock for timing and the wall clock only for timestamps.
- Tag events with a **source timestamp** and a time-quality flag when they go to a SCADA or historian.

### Consolidation and Sizing

When several PLC instances share a host, treat each as a periodic real-time task with execution time $C_i$ and period $T_i$. The CPU utilization on a core is

$$U = \sum_{i} \frac{C_i}{T_i}$$

For a **single core** with fixed-priority rate-monotonic scheduling, a classical sufficient (not necessary) schedulability test for $n$ independent periodic tasks is

$$U \le n\left(2^{1/n} - 1\right)$$

which tends to about 0.693 for large $n$. For earliest-deadline-first scheduling, $U \le 1$ is sufficient under the standard assumptions. These tests ignore cache effects, interrupts, blocking, and virtualization overhead, so real designs keep generous headroom [Inference: many teams target well under 50 to 70% on shared cores].

**Example.** Six PLC instances each have $C_i = 2\ \text{ms}$ and $T_i = 10\ \text{ms}$, so each uses $U_i = 0.2$. Together,

$$U = 6 \times 0.2 = 1.2 > 1$$

so they cannot share a single core at all. Placed on **dedicated cores** (one instance per core), each core runs at $U = 0.2$, leaving ample margin for jitter. The cost is six cores. Placed in groups of three on two cores, each core runs at $U = 0.6$, which may be acceptable if measurements confirm acceptable jitter.

**Blast radius.** When $N$ controllers share one host with availability $A_h$, a host failure removes all $N$ simultaneously. Even with perfect runtimes, every instance's availability is bounded by $A_h$, and failures are perfectly correlated. Consolidation reduces hardware and increases the consequence of a single fault, so the grouping of controllers onto hosts is a risk decision (for example, never place both a primary and its standby on the same host, and avoid combining unrelated critical lines).

### High Availability

A common approach is a **primary/standby** pair running the same application on two hosts, with the primary replicating its state to the standby every cycle or at defined checkpoints.

```mermaid
sequenceDiagram
    participant P as Primary host
    participant S as Standby host
    participant IO as Remote I/O (device watchdog)
    loop every cycle
        P->>IO: outputs, inputs exchanged
        P->>S: state checkpoint and heartbeat
    end
    Note over P: Primary fails
    S->>S: heartbeat missed k times, failure declared
    S->>S: validate state is recent and consistent, promote to primary
    S->>IO: take over cyclic I/O exchange
    Note over IO: Outputs hold last value or fall to fail-safe<br/>if takeover exceeds the device watchdog time
```

The failover time is

$$T_{failover} = T_{detect} + T_{decide} + T_{takeover} + T_{resync}, \qquad T_{detect} = k \cdot T_{hb}$$

where $k$ is the number of missed heartbeats tolerated and $T_{hb}$ is the heartbeat period. The design requirement is

$$T_{failover} < T_{wd,io} \quad \text{and} \quad T_{failover} < T_{process}$$

where $T_{wd,io}$ is the I/O device watchdog time and $T_{process}$ is the time the physical process tolerates uncontrolled outputs.

**Example.** With $k = 3$ and $T_{hb} = 50\ \text{ms}$, $T_{detect} = 150\ \text{ms}$. With $T_{decide} = 10\ \text{ms}$, $T_{takeover} = 40\ \text{ms}$, and $T_{resync} = 100\ \text{ms}$:

$$T_{failover} = 150 + 10 + 40 + 100 = 300\ \text{ms}$$

This fits a 500 ms I/O watchdog with a 200 ms margin. It would **not** fit a 200 ms watchdog.

For two hosts with independent failures and perfect failover, the upper bound on availability is

$$A_{sys} = 1 - (1 - A_h)^2$$

With $A_h = 0.999$, $A_{sys} = 0.999999$. Real figures are lower because of common-cause failures (shared power, shared network, shared software defect, a bad update pushed to both), undetected standby faults, and imperfect failover.

Design considerations:

- **Split-brain prevention:** two controllers must never both drive the same outputs. Use a redundant heartbeat path, a quorum or arbitration mechanism, and I/O devices that accept only one controller at a time.
- **State synchronization:** decide which data is replicated (process variables, internal states, timers, retentive data), and verify that the standby's state is recent before promotion.
- **Bumpless transfer:** outputs should not jump on switchover. This depends on state replication quality.
- **Test failover routinely.** A standby that silently failed provides no protection.
- **Update strategy:** update the standby first, switch over, then update the former primary. Avoid updating both at once.

### Runtime Lifecycle and Startup Behavior

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Initializing : start command
    Initializing --> WaitingForIO : application loaded, retentive data restored
    WaitingForIO --> Running : I/O connected, startup checks passed, outputs permitted
    WaitingForIO --> Faulted : I/O not reachable within timeout
    Running --> Faulted : watchdog, overrun, or runtime error
    Running --> Stopped : controlled stop
    Faulted --> Stopped : acknowledged and cleared
    Running --> Standby : demoted by redundancy logic
    Standby --> Running : promoted by redundancy logic
```

Rules worth designing in explicitly:

- **Outputs are disabled until the controller has established I/O and is deliberately released.** Container start must not equal "outputs live".
- **Retentive data** is restored from persistent storage with integrity checks (checksum or version tag). Writes should be atomic (write to a temporary file, flush to disk, then rename) so that a power loss mid-write does not corrupt it.
- **Cold, warm, and hot start** behavior must be defined and tested, as with hardware PLCs.
- **Watchdogs at several layers:** the runtime watchdog (task overrun detection), a host hardware watchdog (the machine resets if the OS hangs), and the I/O device watchdog (outputs go to a safe state if the controller falls silent).
- **Shutdown handling:** `SIGTERM` or an equivalent stop request leads to a defined safe stop, within the container stop grace period.

### Lifecycle and DevOps for Control Software

```mermaid
flowchart LR
    A["Engineering change committed"] --> B["Static analysis and unit tests"]
    B --> C["Build runtime + application into image"]
    C --> D["Closed-loop test against plant simulation"]
    D --> E["Scan for vulnerabilities, generate SBOM, sign image"]
    E --> F["Publish to internal registry"]
    F --> G["Deploy to test line or twin"]
    G --> H{"Approved for production?"}
    H -- Yes --> I["Deploy to standby, switch over, update former primary"]
    H -- No --> J["Roll back or fix"]
```

| Practice | Rationale |
| --- | --- |
| Version the **runtime and application together** in one image | The tested artifact is the deployed artifact |
| Pin versions by **digest** | Tags can move; digests are immutable |
| Keep the application source in version control, using text-based exports where the tool allows | Meaningful diffs and reviews |
| Run **closed-loop simulation tests** in CI against a plant model | Same image in test and plant (see virtual commissioning practice) |
| Generate a **software bill of materials (SBOM)** and sign images | Supply-chain traceability and integrity |
| Maintain an **air-gapped or controlled registry** inside the plant network | Avoid pulling unreviewed images at runtime |
| Plan **rollback** as a first-class operation | Previous image kept ready; retentive data compatibility checked |
| Separate **configuration** (IP addresses, parameters) from the image | The same image runs on many lines |
| Use **change windows and approvals** | Production changes follow management-of-change rules |
| Record what ran when | Auditing and incident analysis |

Online change (modifying a running program) is a runtime feature that differs by vendor and is a separate topic. With containers, the more common pattern is a controlled restart or a switchover to an updated instance.

### Security

Moving control onto general-purpose operating systems enlarges the attack surface. The relevant frameworks are **IEC 62443** (system and component security, including secure development lifecycle requirements) and sector guidance.

| Control | Practice |
| --- | --- |
| Host hardening | Minimal OS, only needed services, mandatory access control, audit logging, secure boot where available |
| Minimal images | Small base image, only required packages, no shell or package manager in production if feasible |
| Least privilege | Drop all capabilities and add only what is required; avoid `privileged` containers; read-only root filesystem |
| Image provenance | Signed images, SBOM, vulnerability scanning, controlled registry |
| Network segmentation | Separate fieldbus, control, supervisory, and management networks; allow only necessary flows through firewalls |
| Access control | Individual accounts, role-based access, multi-factor authentication for engineering and remote access |
| Secrets management | No credentials baked into images; use a secrets mechanism |
| Protocol security | Enable OPC UA signing and encryption with managed certificates; protect legacy protocols with network design |
| Patch management | Risk-based and tested; kernel and runtime updates are validated for timing impact, because a patch can change real-time behavior |
| Monitoring | Log, alert, and (where appropriate) passively monitor industrial network traffic |
| Backup and recovery | Image registry backup, configuration backup, retentive data backup, restore drills |
| Remote access governance | Time-limited, recorded, approved |

A container is not a security boundary equivalent to a VM, because a kernel vulnerability reachable from inside a container can compromise the host and every other container on it. Where controllers of different trust or criticality must share hardware, VM or partitioning-hypervisor separation provides stronger isolation [Inference].

### Safety Boundaries

- Safety functions (emergency stop, safe torque off, safety-rated speed or position monitoring, light curtains, interlocks protecting people) are implemented in **independent, certified safety systems** designed and validated under standards such as IEC 61508, IEC 61511, ISO 13849-1, IEC 62061, and ISO 10218.
- A general-purpose Linux host, a container engine, and a standard soft PLC runtime are not, by themselves, certified for safety functions. Some vendors offer certified safety runtimes or certified configurations [Unverified: availability and certification scope differ by vendor and product, so confirm against the certificate and safety manual].
- **Hazard protection must not depend on** the container host, orchestrator, network, or time synchronization being healthy.
- Document the interface between the standard control and the safety system, including which signals the standard controller may read but not influence.

### Robotics and Automation Context

Robot cells and machine lines increasingly consolidate PLC logic, motion control, vision, and robotics middleware on edge hardware.

| Workload | Placement guidance |
| --- | --- |
| PLC cell sequencing and handshakes | Real-time partition or isolated cores; dedicated fieldbus NIC |
| Servo and motion control loops | Tightest timing; may remain on hardware or a specifically validated soft-motion runtime. Verify jitter against the drive cycle time |
| Robot controller | Usually the vendor's own controller; the PLC exchanges handshake signals with it |
| ROS 2 nodes (planning, perception) | Non-real-time cores, in their own containers. Use appropriate executors and QoS; do not let them share isolated control cores |
| Vision and AI inference | Non-RT cores or accelerators, with resource limits to prevent starving the control tasks |
| OPC UA server and bridge | A separate container that exposes controller data to ROS 2, SCADA, or MES, without sitting in the control path |
| Logging and telemetry | Non-RT cores; asynchronous |

Rules for mixed-criticality hosts:

- Keep **fast interlocks** (permits, home position, zone access) inside the cell controller. Do not route them through best-effort middleware.
- Assign **explicit CPU sets** to each criticality level and verify that the non-real-time workloads cannot affect control jitter under peak load (for example, a vision pipeline running at full speed).
- Treat the host as a **shared-fate** domain, as discussed in the consolidation section.
- Document **degraded modes**. If the vision container crashes, the cell must reach a defined hold or safe state, without the PLC container depending on it.

### Representative Product Landscape

Product names, capabilities, certification scope, and licensing change frequently. The list below is an orientation, and each entry should be verified against current vendor documentation.

| Offering (examples) | Form | Comment |
| --- | --- | --- |
| CODESYS Control runtimes (Windows, Linux, container-capable variants, Raspberry Pi and industrial PC targets) | Soft PLC, container [Unverified: container support differs by variant and version] | Used under many third-party brands |
| Beckhoff TwinCAT 3 (PC-based control), including runtimes for Linux/BSD-style platforms | Soft PLC | PC hardware is the control platform; virtualization support depends on version [Unverified] |
| Siemens software controllers and virtualized controller offerings for S7-1500 class systems, plus edge platform | Soft and virtual PLC | Product names and virtualization options evolve [Unverified] |
| Rockwell Automation software and virtualized controller options | Soft and emulated controllers | Distinguish emulation for testing from runtime for production [Unverified] |
| Schneider Electric EcoStruxure Automation Expert (IEC 61499-based) | Software-defined, distributed | Event-driven function blocks [Unverified: current product scope] |
| Bosch Rexroth ctrlX CORE and related Linux-based control platforms | App-based Linux controller | Application packaging model [Unverified] |
| Phoenix Contact PLCnext Technology | Linux-based controller | Mixed-language runtime [Unverified] |
| OpenPLC | Open-source soft PLC | Convenient for teaching and test environments; not a certified production runtime |
| Open Process Automation Forum (O-PAS) architecture | Standards-based, interoperable, software-defined process control | Aimed at vendor-neutral distributed control nodes [Unverified: standard version and adoption status] |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming a container is automatically real-time | Jitter far above the budget | Tune the host (RT kernel, isolation), then measure inside the container under load |
| Measuring jitter on an idle system | Optimistic results | Test under realistic and stress load for long periods |
| Putting fieldbus traffic through a bridge or overlay network | Variable latency, lost cycles | Dedicated NIC, macvlan, SR-IOV, or passthrough |
| Auto-restart of a crashed PLC container | Machine restarts into an unknown state | Supervised restart, outputs disabled until released, fail-safe I/O |
| Relying on the controller to set outputs safe after it crashes | Outputs stay in the last state | Device-side watchdogs and fail-safe values |
| Many controllers on one host without fault-containment analysis | One failure stops many lines | Distribute controllers by criticality and keep redundant pairs on separate hosts |
| Orchestrator rescheduling as the only failover mechanism | Failover far slower than the process allows | Runtime-level primary/standby with state sync |
| Non-RT workloads on control cores | Interference and overruns | Strict CPU sets, IRQ affinity, resource limits |
| Privileged containers for convenience | Weak isolation | Minimal capabilities, specific device access |
| Clock steps from time synchronization | Timers jump, events misordered | Monotonic clock for timing; controlled time discipline |
| Updating kernel or runtime without re-measuring jitter | Silent loss of margin | Regression-test timing after every platform change |
| Corrupted retentive data after power loss | Wrong state at restart | Atomic writes, integrity checks, tested recovery |
| Treating a soft PLC as safety-rated | Hazard protection without certification | Independent certified safety system |
| Unpinned image tags | Different code than tested | Pin by digest, sign and verify |
| Disk or logging I/O in the control path | Blocking calls | Asynchronous logging on non-RT cores |
| Time-sensitive loops migrated 1:1 from a hardware PLC | Task timing no longer matches | Re-derive the timing budget and verify on the target |

### Adoption Checklist

- The control tasks and their periods, deadlines, and $C_{wcet}$ are documented, and a timing budget with margin exists.
- The host OS is configured for real-time operation (RT kernel, isolated cores, IRQ affinity, no swap, fixed frequency, limited sleep states), and the configuration is version-controlled.
- Jitter is measured inside the final container or VM, under realistic and stress load, over a long duration, and rerun after every platform change.
- Fieldbus traffic uses a dedicated NIC and path outside software bridges and overlays.
- I/O devices have watchdogs and fail-safe output values configured and tested.
- Startup behavior (cold, warm, hot), retentive data handling, and output release are designed and tested.
- Restart policy is a deliberate, documented decision.
- Redundancy, if used, has a computed failover time shorter than the I/O watchdog and the process tolerance, and failover is tested.
- Controller-to-host grouping has been assessed for shared-fate impact.
- Safety functions remain in independent, certified safety systems.
- Containers and VMs run with least privilege; images are minimal, signed, scanned, and pinned by digest.
- Networks are segmented, remote access is controlled, and certificates and secrets are managed.
- Time synchronization is defined and uses a monotonic clock for control timing.
- CI builds, tests (including closed-loop simulation), and signs the same artifact that is deployed.
- Rollback, backup, and restore procedures are written and rehearsed.
- Mixed-criticality workloads on one host are isolated by CPU, memory, and network, and verified under peak load.

**Conclusion**

Soft PLCs, container PLCs, and virtual PLCs move the control runtime from dedicated hardware to software that can be deployed, versioned, replicated, and consolidated like other software. A soft PLC is the base idea, a container PLC adds image-based packaging on a shared Linux kernel, and a virtual PLC adds a virtualization boundary with a separate guest kernel. The engineering work shifts to the platform: a tuned real-time host, a deterministic I/O path, defined startup and failure behavior, measured jitter, tested redundancy, a hardened and well-managed software supply chain, and a clear boundary with independent safety systems. When these are treated as design requirements and verified by measurement, software-defined control can deliver the flexibility and lifecycle benefits without sacrificing the determinism and safety that industrial processes depend on.

**Related Topics**

- Linux PREEMPT_RT tuning, CPU isolation, and latency analysis with cyclictest
- EtherCAT, PROFINET, and EtherNet/IP master and scanner implementations in user space
- Time-Sensitive Networking (IEEE 802.1) and PTP clock distribution
- IEC 61499 event-driven function blocks and distributed deployment
- Partitioning hypervisors and mixed-criticality system design
- Kubernetes for the industrial edge: CPU manager, topology manager, and multi-network CNI
- Active/standby redundancy design and state synchronization algorithms
- Supply chain security for control software: SBOM, image signing, and provenance
- IEC 62443 secure development lifecycle and component security requirements
- Virtual commissioning and digital twins with containerized runtimes
- Soft motion control and servo loop timing on general-purpose hardware
- ROS 2 and PLC integration on shared edge hosts
- Open Process Automation (O-PAS) and vendor-neutral control architectures
- Functional safety and the limits of virtualization for safety functions