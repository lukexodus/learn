## Real Time Linux (PREEMPT_RT, Xenomai)


Real-time Linux is a family of techniques for making the Linux kernel meet bounded-latency timing requirements. The two dominant approaches are **PREEMPT_RT**, which makes the mainline kernel almost fully preemptible, and **Xenomai**, a **dual-kernel** framework that runs a separate real-time core beside Linux. In robotics and automation, both are used to run servo loops, fieldbus masters (EtherCAT, CAN), motion planners, and safety-relevant supervision on application-class processors while keeping Linux's drivers, networking, and tooling.

> Version-dependent statements (kernel release numbers, Kconfig symbols, command-line options, API signatures, project release status) reflect the state of the projects at the time of writing (September 2026). Behavior may vary by kernel version, hardware, firmware, and configuration. Verify against the documentation for the release you deploy.

---

### 1. Fundamentals

#### 1.1 Why Stock Linux Is Not Deterministic by Default

A general-purpose kernel is tuned for throughput and fairness. Several mechanisms produce unbounded or long latency tails:

- **Non-preemptible kernel sections** (spinlock-protected regions, interrupt-disabled regions).
- **Hard-IRQ and softirq processing** that runs ahead of any user thread, whatever its priority.
- **Page faults and memory reclaim** (demand paging, compaction, swapping).
- **Priority inversion** through kernel and user-space locks.
- **Hardware and firmware effects** that no OS can prevent: System Management Interrupts (SMIs), CPU power-state transitions, cache and TLB misses, shared memory-bus contention, thermal throttling.

**Real-time does not mean fast.** It means the worst-case response is bounded and known. A loop that responds in 30 µs on average but occasionally takes 4 ms is not real-time for a 1 ms deadline.

#### 1.2 Timing Metrics

| Metric | Definition |
| --- | --- |
| Interrupt latency | Time from the hardware interrupt request to the first instruction of its handler |
| Scheduling (wake-up) latency | Time from an event making a task runnable to that task executing |
| Timer latency | Difference between a timer's programmed expiry and the moment the waiting thread resumes |
| Jitter | Variation of a repeating event's period or latency |
| WCET | Worst-Case Execution Time of a code path |
| Deadline miss | A job completing after its deadline |

Event-to-task latency decomposes as:

$$L_{total} = L_{irq} + L_{isr} + L_{sched} + L_{ctx}$$

where $L_{irq}$ is interrupt latency, $L_{isr}$ is handler execution time, $L_{sched}$ is the delay before the scheduler selects the woken task, and $L_{ctx}$ is context-switch time. Cache and TLB misses inflate every term.

Periodic jitter for measured periods $t_k$ against a nominal period $T$ is commonly reported as:

$$J = \max_k |t_k - T|$$

The relative jitter budget is $J/T$. A 1 kHz loop ($T = 1$ ms) that tolerates 100 µs of jitter has a 10% budget.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 300" width="920" height="300" role="img" aria-label="Event-to-task latency timeline (svg_diagram)">
<title>Event-to-Task Latency Timeline (svg_diagram)</title>
<rect x="0" y="0" width="920" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="460" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Event-to-Task Latency Timeline (svg_diagram)</text>
<rect x="20" y="70" width="130" height="80" fill="#e5e7eb" stroke="#374151" />
<text x="85" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IRQ line</text>
<text x="85" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">asserted</text>
<rect x="166" y="70" width="130" height="80" fill="#fecaca" stroke="#991b1b" />
<text x="231" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Firmware, bus,</text>
<text x="231" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SMI, C-state exit</text>
<text x="231" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(hardware delay)</text>
<rect x="312" y="70" width="130" height="80" fill="#fed7aa" stroke="#9a3412" />
<text x="377" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IRQ-off or</text>
<text x="377" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">preempt-off</text>
<text x="377" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">window</text>
<rect x="458" y="70" width="130" height="80" fill="#fef9c3" stroke="#854d0e" />
<text x="523" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Handler runs</text>
<text x="523" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(hard IRQ or</text>
<text x="523" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IRQ thread)</text>
<rect x="604" y="70" width="130" height="80" fill="#dcfce7" stroke="#166534" />
<text x="669" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scheduler</text>
<text x="669" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">selects RT task</text>
<rect x="750" y="70" width="130" height="80" fill="#dbeafe" stroke="#1e3a8a" />
<text x="815" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Context switch,</text>
<text x="815" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RT task resumes</text>
<text x="815" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(control step)</text>
<line x1="150" y1="110" x2="164" y2="110" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="296" y1="110" x2="310" y2="110" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="442" y1="110" x2="456" y2="110" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="588" y1="110" x2="602" y2="110" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="734" y1="110" x2="748" y2="110" stroke="#111111" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="166" y1="170" x2="442" y2="170" stroke="#111111" stroke-width="1.5" />
<line x1="166" y1="164" x2="166" y2="176" stroke="#111111" stroke-width="1.5" />
<line x1="442" y1="164" x2="442" y2="176" stroke="#111111" stroke-width="1.5" />
<text x="304" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">L_irq (interrupt latency)</text>
<line x1="458" y1="170" x2="588" y2="170" stroke="#111111" stroke-width="1.5" />
<line x1="458" y1="164" x2="458" y2="176" stroke="#111111" stroke-width="1.5" />
<line x1="588" y1="164" x2="588" y2="176" stroke="#111111" stroke-width="1.5" />
<text x="523" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">L_isr</text>
<line x1="604" y1="170" x2="880" y2="170" stroke="#111111" stroke-width="1.5" />
<line x1="604" y1="164" x2="604" y2="176" stroke="#111111" stroke-width="1.5" />
<line x1="880" y1="164" x2="880" y2="176" stroke="#111111" stroke-width="1.5" />
<text x="742" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">L_sched + L_ctx</text>
<text x="460" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">L_total = L_irq + L_isr + L_sched + L_ctx</text>
<text x="460" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Cache and TLB misses add delay to every stage</text>
</svg>

#### 1.3 Approaches to Real-Time on Linux

| Approach | Idea | Examples |
| --- | --- | --- |
| Fully preemptible single kernel | Make nearly all kernel code preemptible and schedule interrupt handlers as threads | PREEMPT_RT |
| Dual-kernel (co-kernel) | Run a small real-time core at higher priority than Linux, sharing the CPU via an interrupt pipeline | Xenomai 3 Cobalt, Xenomai 4 EVL, RTAI (legacy) |
| Asymmetric multiprocessing (AMP) | Dedicate cores or a separate MCU to an RTOS, and exchange messages with Linux | Linux + FreeRTOS/Zephyr via RPMsg/OpenAMP, remoteproc |
| Static partitioning hypervisor | Split cores, memory, and devices into isolated cells | Jailhouse, Bao |
| Isolated cores with polling threads | Dedicate CPUs to busy-polling user-space threads that avoid the kernel | Isolated cores with user-space drivers or AF_XDP |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 440" width="920" height="440" role="img" aria-label="Real-time Linux architectures (svg_diagram)">
<title>Real-Time Linux Architectures (svg_diagram)</title>
<rect x="0" y="0" width="920" height="440" fill="#ffffff" stroke="#cccccc" />
<text x="460" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Real-Time Linux Architectures (svg_diagram)</text>
<text x="160" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Mainline (non-RT) Kernel</text>
<text x="160" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Preempt-none, voluntary, or basic preempt</text>
<rect x="20" y="95" width="280" height="52" fill="#dbeafe" stroke="#1e3a8a" />
<text x="160" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Application threads</text>
<text x="160" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(all scheduling classes)</text>
<rect x="20" y="155" width="280" height="52" fill="#fecaca" stroke="#991b1b" />
<text x="160" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Kernel code with long</text>
<text x="160" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">non-preemptible regions</text>
<rect x="20" y="215" width="280" height="52" fill="#fef9c3" stroke="#854d0e" />
<text x="160" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hard-IRQ handlers</text>
<text x="160" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">run to completion</text>
<rect x="20" y="275" width="280" height="48" fill="#e5e7eb" stroke="#374151" />
<text x="160" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hardware</text>
<text x="160" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Latency tail is set by the longest</text>
<text x="160" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">non-preemptible path</text>
<text x="460" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">PREEMPT_RT</text>
<text x="460" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Single kernel, fully preemptible</text>
<rect x="320" y="95" width="280" height="52" fill="#dbeafe" stroke="#1e3a8a" />
<text x="460" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RT user threads</text>
<text x="460" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SCHED_FIFO / RR / DEADLINE</text>
<rect x="320" y="155" width="280" height="52" fill="#dcfce7" stroke="#166534" />
<text x="460" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Threaded IRQ handlers and</text>
<text x="460" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">softirq work (schedulable)</text>
<rect x="320" y="215" width="280" height="52" fill="#fed7aa" stroke="#9a3412" />
<text x="460" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Preemptible kernel: sleeping</text>
<text x="460" y="253" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">spinlocks with priority inheritance</text>
<rect x="320" y="275" width="280" height="48" fill="#e5e7eb" stroke="#374151" />
<text x="460" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hardware</text>
<text x="460" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">One kernel and one driver model;</text>
<text x="460" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">almost all code yields to higher priority</text>
<text x="760" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Dual-Kernel</text>
<text x="760" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Xenomai Cobalt (I-pipe/Dovetail), Xenomai 4 EVL</text>
<rect x="620" y="95" width="134" height="100" fill="#dbeafe" stroke="#1e3a8a" />
<text x="687" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Linux (in-band)</text>
<text x="687" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">regular apps</text>
<text x="687" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">and kernel</text>
<rect x="766" y="95" width="134" height="100" fill="#dcfce7" stroke="#166534" />
<text x="833" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RT core (out-of-band)</text>
<text x="833" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RT threads and</text>
<text x="833" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RT drivers</text>
<rect x="620" y="205" width="280" height="62" fill="#fef9c3" stroke="#854d0e" />
<text x="760" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interrupt pipeline</text>
<text x="760" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(Dovetail, formerly I-pipe)</text>
<rect x="620" y="275" width="280" height="48" fill="#e5e7eb" stroke="#374151" />
<text x="760" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hardware</text>
<text x="760" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Two schedulers; the out-of-band stage</text>
<text x="760" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">preempts all Linux activity</text>
</svg>

---

### 2. Preemption Models in the Mainline Kernel

| Model | Kconfig symbol | Behavior | Typical use |
| --- | --- | --- | --- |
| No Forced Preemption | `PREEMPT_NONE` | Kernel code is preempted only at explicit yield points | Throughput servers |
| Voluntary Kernel Preemption | `PREEMPT_VOLUNTARY` | Adds more explicit preemption points | Legacy desktop |
| Preemptible Kernel | `PREEMPT` | Kernel is preemptible except inside spinlock, IRQ-off, and similar critical sections | Desktop, soft real-time |
| Lazy preemption | `PREEMPT_LAZY` | Preempts non-RT tasks lazily to cut overhead. Real-time tasks still preempt immediately. Available in recent kernels | Throughput-oriented preemption |
| Fully Preemptible Kernel | `PREEMPT_RT` | Converts most locks to preemptible, priority-inheriting locks and threads interrupt handlers | Real-time workloads |

`PREEMPT_DYNAMIC` lets some of these models be selected at boot with the `preempt=` parameter. `PREEMPT_RT` is a build-time choice.

---

### 3. PREEMPT_RT

#### 3.1 Background and Status

PREEMPT_RT (historically the "RT-Preempt" or `-rt` patch set) was developed out of tree for about two decades. It was merged into mainline Linux in **version 6.12** (late 2024). The mainline build enables it through the `PREEMPT_RT` Kconfig option on architectures that declare support (`ARCH_SUPPORTS_RT`, including x86-64, arm64, and RISC-V). Older long-term kernels (for example 5.15, 6.1, 6.6) obtain RT support through out-of-tree patch sets. [Version-dependent: check their maintenance status.] The Linux Foundation's Real-Time Linux project coordinates the work.

The design goal is **bounded scheduling latency for the highest-priority runnable task**. That is achieved by shrinking every non-preemptible region to a small, bounded size. It is not achieved by raw speed.

#### 3.2 Core Mechanisms

| Mechanism | Standard kernel | With `PREEMPT_RT` |
| --- | --- | --- |
| `spinlock_t` | Busy-waiting lock, disables preemption | Sleeping lock built on `rt_mutex` with priority inheritance. Holders are preemptible. |
| `raw_spinlock_t` | Busy-waiting lock | Unchanged. True spinning lock for the scheduler and low-level interrupt code. Kept very short. |
| Interrupt handlers | Run in hard-IRQ context ahead of all threads | Threaded: run as kernel threads `irq/<n>-<name>` at `SCHED_FIFO` priority 50 by default. Exceptions include timers and IPIs (`IRQF_NO_THREAD`). |
| Softirqs and tasklets | Run after hard IRQs in interrupt context | Run in the context of the raising thread or `ksoftirqd`, so they are preemptible and schedulable. |
| Timers | Timer wheel and hrtimers expire in softirq or hard IRQ | High-resolution timers expire in threaded softirq context unless marked hard (`HRTIMER_MODE_*_HARD`) |
| RCU | Preemptible RCU optional | Preemptible RCU with optional priority boosting (`RCU_BOOST`) |
| Per-CPU data protection | `preempt_disable()` and `local_irq_disable()` | `local_lock`: on RT a per-CPU sleeping lock |
| CPU migration | `preempt_disable()` pins task | `migrate_disable()` pins the task to a CPU while still allowing preemption |
| Kernel logging | Console output may run in atomic context | Threaded and atomic-console (`nbcon`) printing for supported consoles [version-dependent] |

**Priority inheritance for kernel locks** is the central feature. When a high-priority thread blocks on a lock held by a lower-priority thread, the holder temporarily runs at the waiter's priority. That bounds the inversion the waiter suffers.

```mermaid
sequenceDiagram
    participant DEV as Device
    participant CPU as CPU and IRQ controller
    participant HI as Hard-IRQ stub
    participant IT as IRQ thread SCHED_FIFO
    participant SCH as Scheduler
    participant APP as RT application thread
    DEV->>CPU: assert interrupt
    CPU->>HI: enter primary handler
    HI->>HI: mask source and wake IRQ thread
    HI->>SCH: request reschedule
    SCH->>IT: run if it has the highest priority
    IT->>IT: run device handler - preemptible
    IT->>APP: wake application via futex, semaphore, or queue
    SCH->>APP: preempt any lower-priority work
    APP->>APP: control step
```

#### 3.3 What PREEMPT_RT Does Not Guarantee

- It does not remove hardware and firmware latency (SMIs, power-state exits, bus contention).
- It does not make **user-space** code real-time. Applications must avoid blocking system calls, page faults, and unbounded allocation on their real-time paths.
- Worst-case latency depends on **every** kernel path the system exercises. A poorly written driver holding a `raw_spinlock_t` or disabling interrupts for a long time degrades the whole system.
- It is not by itself a certified hard-real-time platform.

#### 3.4 Obtaining a PREEMPT_RT Kernel

| Source | Notes |
| --- | --- |
| Mainline 6.12 or later | Enable `PREEMPT_RT` in kernel configuration |
| Ubuntu Pro real-time kernel | `sudo pro attach <token>` then `sudo pro enable realtime-kernel` (subscription-based) |
| Debian | Package `linux-image-rt-amd64` (and arch-specific equivalents) |
| RHEL / SUSE | Vendor real-time kernel variants (`kernel-rt`, SUSE Linux Enterprise Real Time) |
| Yocto Project | `linux-yocto-rt` kernel recipe (`PREFERRED_PROVIDER_virtual/kernel = "linux-yocto-rt"`) |
| Older LTS kernels | Apply the matching out-of-tree `patches-x.y-rtN` set to the same-numbered kernel |

**Configuring a mainline kernel:**

```bash
# Start from a working config for your hardware, then adjust:
make olddefconfig
scripts/config --enable  EXPERT            # may be needed to expose PREEMPT_RT [version-dependent]
scripts/config --enable  PREEMPT_RT
scripts/config --enable  HIGH_RES_TIMERS
scripts/config --enable  NO_HZ_FULL         # for isolated-core deployments
scripts/config --enable  RCU_NOCB_CPU
scripts/config --enable  RCU_BOOST          # priority boosting for preempted RCU readers
scripts/config --disable RT_GROUP_SCHED     # avoid RT group bandwidth surprises
scripts/config --enable  CPU_FREQ_GOV_PERFORMANCE
# Latency-debug tracers (safe to leave on in test builds; measure overhead before production):
scripts/config --enable  FTRACE
scripts/config --enable  HWLAT_TRACER
scripts/config --enable  OSNOISE_TRACER
scripts/config --enable  TIMERLAT_TRACER
scripts/config --enable  IRQSOFF_TRACER
scripts/config --enable  SCHED_TRACER
# Heavy debug options distort timing; disable for production measurement:
scripts/config --disable DEBUG_LOCKDEP
scripts/config --disable KASAN
make -j"$(nproc)"
```

Symbol names and dependencies change between releases. Confirm them with `make menuconfig` for your kernel version.

**Verify the running kernel:**

```bash
uname -v                       # contains "PREEMPT_RT" on an RT kernel
cat /sys/kernel/realtime       # prints 1 on an RT kernel
ps -eLo pid,cls,rtprio,psr,comm | grep -E 'irq/|ksoftirqd|rcu'
```

---

### 4. System Tuning for Determinism

Kernel preemption is necessary but not sufficient. Firmware, CPU topology, memory, and device configuration all matter.

```mermaid
flowchart TD
    A["Baseline: measure latency under representative load"] --> B["Firmware: disable SMIs, deep C-states, turbo, SMT as appropriate"]
    B --> C["Kernel build: PREEMPT_RT, no heavy debug options"]
    C --> D["Boot parameters: isolate cores, offload RCU callbacks, stop the tick"]
    D --> E["IRQ and thread placement: pin IRQs, set RT priorities"]
    E --> F["Application design: mlockall, prefault, bounded waits, no allocation in loop"]
    F --> G["Long-duration load test with tracing"]
    G --> H{"Latency within budget?"}
    H -- "No" --> I["Trace the worst case with rtla or ftrace and fix the source"]
    I --> B
    H -- "Yes" --> J["Freeze configuration and add continuous monitoring"]
```

#### 4.1 Firmware and Hardware

| Item | Recommendation | Reason |
| --- | --- | --- |
| SMIs and vendor management features | Disable where the platform allows | SMIs run in firmware and stall all cores for tens to hundreds of µs or more |
| Deep C-states and package idle | Limit or disable | Exiting a deep sleep state adds wake-up delay |
| Frequency scaling (P-states) | Fixed frequency or `performance` governor | Avoids frequency-transition delay and variable execution time |
| Turbo and thermal throttling | Consider disabling turbo. Ensure cooling. | Reduces execution-time variance and thermal excursions |
| SMT (Hyper-Threading) | Consider disabling on RT cores | Sibling threads share execution units and caches |
| PCIe ASPM and USB power management | Disable for RT-relevant devices | Link power-state transitions add latency |
| Devices sharing a bus with RT DMA | Minimize | Bus contention can delay memory accesses |

The hardware latency detector (see the measurement section) is the tool to find SMI-class problems.

#### 4.2 Kernel Boot Parameters

```text
isolcpus=domain,managed_irq,2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1
nosoftlockup nmi_watchdog=0 tsc=reliable
processor.max_cstate=1 intel_idle.max_cstate=0
```

| Parameter | Effect |
| --- | --- |
| `isolcpus=domain,managed_irq,<list>` | Removes CPUs from general scheduler load balancing and steers managed IRQs away from them |
| `nohz_full=<list>` | Stops the periodic tick on those CPUs when only one task runs (requires `NO_HZ_FULL`) |
| `rcu_nocbs=<list>` | Offloads RCU callback processing from those CPUs |
| `irqaffinity=<list>` | Default CPU set for IRQ handling (the housekeeping CPUs) |
| `nosoftlockup`, `nmi_watchdog=0` | Removes watchdog interference on RT CPUs. Balance against fault detection needs. |
| `processor.max_cstate`, `intel_idle.max_cstate` | Limits CPU idle depth (Intel platforms) |
| `idle=poll` | Keeps idle CPUs spinning. It has the lowest wake latency and the highest power and heat cost. |
| `mitigations=off` | Removes speculative-execution mitigation overhead. It is a security trade-off and only suitable for trusted, isolated systems. |

The **housekeeping CPUs** (here 0 and 1) run interrupts, kernel threads, logging, networking, and non-real-time processes. The **isolated CPUs** (2 and 3) run only real-time threads.

#### 4.3 Runtime Configuration

```bash
# Fixed frequency
echo performance | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

# Stop automatic IRQ balancing and pin a NIC IRQ to a housekeeping CPU
systemctl stop irqbalance
echo 0-1 > /proc/irq/<irq_number>/smp_affinity_list

# Inspect and set the priority of an IRQ thread (example name)
chrt -p "$(pgrep -f 'irq/[0-9]+-eth0' | head -n1)"
chrt -f -p 85 "$(pgrep -f 'irq/[0-9]+-eth0' | head -n1)"

# Disable transparent huge pages (avoids compaction stalls)
echo never > /sys/kernel/mm/transparent_hugepage/enabled

# RT throttling: reserves runtime for non-RT tasks (default 950000 of 1000000 µs)
cat /proc/sys/kernel/sched_rt_runtime_us
```

The RT throttling ratio is:

$$U_{rt,max} = \frac{\texttt{sched\_rt\_runtime\_us}}{\texttt{sched\_rt\_period\_us}}$$

With the defaults this is $0.95$. Writing `-1` disables throttling. That means a runaway `SCHED_FIFO` thread can starve the rest of the system, including the shell needed to stop it. Keep throttling enabled in development and disable it only with an independent watchdog.

**Cache and memory bandwidth partitioning.** On CPUs that support it (for example Intel RDT), the `resctrl` filesystem can reserve last-level-cache ways and memory bandwidth for real-time cores, reducing interference from noisy neighbors.

**PM QoS latency request.** A process can prevent deep CPU idle states for as long as it holds `/dev/cpu_dma_latency` open with a value of 0:

```c
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <unistd.h>

int request_zero_dma_latency(void)
{
    int fd = open("/dev/cpu_dma_latency", O_WRONLY);
    if (fd < 0) { perror("open cpu_dma_latency"); return -1; }
    int32_t target_us = 0;
    if (write(fd, &target_us, sizeof(target_us)) != (ssize_t)sizeof(target_us)) {
        perror("write cpu_dma_latency");
        close(fd);
        return -1;
    }
    return fd;   /* keep the descriptor open for the lifetime of the process */
}
```

#### 4.4 Priority Assignment Guidance

Priorities on Linux run from 1 (lowest real-time) to 99 (highest) for `SCHED_FIFO` and `SCHED_RR`. Some kernel threads (such as per-CPU `migration/N`) run at 99, so applications normally stay below that.

| Range | Suggested use (design guidance, not a rule) |
| --- | --- |
| 90 to 98 | Independent safety watchdog or supervisor thread |
| 70 to 89 | Critical control loops and the IRQ threads they depend on |
| 50 (default IRQ thread priority) | Baseline for threaded IRQs. Raise or lower per device. |
| 10 to 49 | Non-critical real-time work (loggers with bounded latency, telemetry) |
| Below `SCHED_FIFO` (`SCHED_OTHER`) | Everything else |

Rank by dependency chain. If a control loop consumes data delivered by a NIC's IRQ thread, that IRQ thread must be able to run when the loop needs the data. A control thread above its own data source's IRQ thread can starve it.

---

### 5. Programming for PREEMPT_RT

#### 5.1 Rules for Real-Time Threads

1. **Lock memory:** `mlockall(MCL_CURRENT | MCL_FUTURE)` at startup so pages are not swapped or demand-faulted.
2. **Prefault stacks and heaps:** touch every page a real-time thread will use before entering its loop.
3. **Allocate before the loop:** no `malloc`, `new`, container growth, or `std::string` construction on the real-time path.
4. **Use absolute-time sleeps:** `clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, ...)` avoids cumulative drift.
5. **Use priority-inheriting mutexes:** `PTHREAD_PRIO_INHERIT`. Plain `std::mutex` does not request inheritance.
6. **Avoid blocking system calls** (file I/O, `printf`, DNS, `fork`) in the loop. Hand data to a lower-priority thread through a lock-free queue or a ring buffer.
7. **Set scheduling policy and affinity explicitly** and use `PTHREAD_EXPLICIT_SCHED` so new threads do not inherit surprises.
8. **Bind late-resolved symbols:** run with `LD_BIND_NOW=1` or link with `-Wl,-z,now` so lazy symbol resolution cannot cause a first-call page fault.
9. **Bound every wait** with a timeout and define the safe-state action when it expires.
10. **Disable C++ features with unbounded cost** in the loop (exceptions thrown, RTTI-heavy paths, unbounded container operations).

#### 5.2 Example: 1 kHz Periodic Thread with Latency Statistics

**Example**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC  1000000000LL
#define PERIOD_NS     1000000LL        /* 1 kHz control period */
#define RT_PRIORITY   80
#define RT_CPU        2                /* an isolated core in this example */
#define STACK_BYTES   (512 * 1024)
#define N_SAMPLES     60000            /* 60 s at 1 kHz */

static int64_t latency_ns[N_SAMPLES];  /* preallocated: no allocation in the loop */

static inline int64_t ts_to_ns(const struct timespec *t)
{
    return (int64_t)t->tv_sec * NSEC_PER_SEC + t->tv_nsec;
}

static inline void ns_to_ts(int64_t ns, struct timespec *t)
{
    t->tv_sec  = (time_t)(ns / NSEC_PER_SEC);
    t->tv_nsec = (long)(ns % NSEC_PER_SEC);
}

/* Touch stack pages so they are resident before the loop starts */
static void prefault_stack(void)
{
    unsigned char buf[STACK_BYTES / 2];
    memset(buf, 0, sizeof(buf));
    __asm__ volatile("" : : "r"(buf) : "memory");  /* keep the compiler from removing memset */
}

static void control_step(void)
{
    /* placeholder for the control law: bounded, allocation-free work only */
    static volatile double x = 0.0;
    x = x * 0.999 + 0.001;
}

static void *rt_thread(void *arg)
{
    (void)arg;
    struct timespec next_ts, now_ts;

    prefault_stack();

    clock_gettime(CLOCK_MONOTONIC, &now_ts);
    int64_t next_ns = ts_to_ns(&now_ts) + PERIOD_NS;

    for (int i = 0; i < N_SAMPLES; i++) {
        ns_to_ts(next_ns, &next_ts);

        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next_ts, NULL);
        } while (rc == EINTR);

        clock_gettime(CLOCK_MONOTONIC, &now_ts);
        latency_ns[i] = ts_to_ns(&now_ts) - next_ns;   /* wake-up latency */

        control_step();

        next_ns += PERIOD_NS;   /* absolute schedule: no cumulative drift */
    }
    return NULL;
}

static int cmp_i64(const void *a, const void *b)
{
    int64_t x = *(const int64_t *)a, y = *(const int64_t *)b;
    return (x > y) - (x < y);
}

int main(void)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return EXIT_FAILURE;
    }

    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIORITY };
    cpu_set_t cpus;
    pthread_t tid;

    pthread_attr_init(&attr);
    pthread_attr_setstacksize(&attr, STACK_BYTES);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    CPU_ZERO(&cpus);
    CPU_SET(RT_CPU, &cpus);
    pthread_attr_setaffinity_np(&attr, sizeof(cpus), &cpus);

    int rc = pthread_create(&tid, &attr, rt_thread, NULL);
    if (rc != 0) {
        /* EPERM: missing CAP_SYS_NICE or RLIMIT_RTPRIO too low */
        fprintf(stderr, "pthread_create: %s\n", strerror(rc));
        return EXIT_FAILURE;
    }
    pthread_join(tid, NULL);

    qsort(latency_ns, N_SAMPLES, sizeof(latency_ns[0]), cmp_i64);
    double sum = 0.0;
    for (int i = 0; i < N_SAMPLES; i++) sum += (double)latency_ns[i];

    printf("samples=%d min=%.1f us avg=%.1f us p99=%.1f us p99.99=%.1f us max=%.1f us\n",
           N_SAMPLES,
           latency_ns[0] / 1e3,
           (sum / N_SAMPLES) / 1e3,
           latency_ns[(size_t)(0.99   * N_SAMPLES)] / 1e3,
           latency_ns[(size_t)(0.9999 * N_SAMPLES)] / 1e3,
           latency_ns[N_SAMPLES - 1] / 1e3);
    return EXIT_SUCCESS;
}
```

**Build and run**

```bash
gcc -O2 -Wall -Wl,-z,now -o rt_loop rt_loop.c -lpthread
sudo ./rt_loop           # or grant CAP_SYS_NICE and memlock limits (see the deployment section)
```

**Output**

Illustrative only. Real values depend on hardware, tuning, and load.

```text
samples=60000 min=3.1 us avg=5.4 us p99=9.8 us p99.99=17.6 us max=21.3 us
```

**Key Points**

- The wake-up latency is measured against the *scheduled* absolute time, so it captures timer, interrupt, and scheduling delay together.
- The pthread mutex protocol for shared data is set with `pthread_mutexattr_setprotocol(&ma, PTHREAD_PRIO_INHERIT)` before `pthread_mutex_init`.
- Reporting the maximum matters more than the average. A control loop fails on its worst iteration.

#### 5.3 Deadline Scheduling: `SCHED_DEADLINE`

`SCHED_DEADLINE` implements Earliest Deadline First (EDF, which always runs the job with the nearest absolute deadline) combined with a Constant Bandwidth Server (CBS, which enforces per-task time budgets). Each task declares `runtime` (budget), `deadline`, and `period`. The kernel performs **admission control**: it refuses a new deadline task if the total bandwidth would exceed capacity. On a single CPU the condition is:

$$\sum_{i} \frac{runtime_i}{period_i} \le \frac{\texttt{sched\_rt\_runtime\_us}}{\texttt{sched\_rt\_period\_us}}$$

For multiple CPUs, the bound scales with the number of CPUs in the scheduling domain. Details depend on cpuset and root-domain configuration.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/syscall.h>
#include <unistd.h>

#ifndef SCHED_DEADLINE
#define SCHED_DEADLINE 6
#endif

struct sched_attr_local {
    uint32_t size;
    uint32_t sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime;    /* ns */
    uint64_t sched_deadline;   /* ns */
    uint64_t sched_period;     /* ns */
};

int make_deadline_task(uint64_t runtime_ns, uint64_t deadline_ns, uint64_t period_ns)
{
    struct sched_attr_local a;
    memset(&a, 0, sizeof(a));
    a.size           = sizeof(a);
    a.sched_policy   = SCHED_DEADLINE;
    a.sched_runtime  = runtime_ns;     /* e.g. 200 us of CPU per period */
    a.sched_deadline = deadline_ns;    /* e.g. 800 us after release */
    a.sched_period   = period_ns;      /* e.g. 1 ms */
    if (syscall(SYS_sched_setattr, 0, &a, 0) != 0) {
        fprintf(stderr, "sched_setattr: %s\n", strerror(errno));  /* EBUSY: admission control */
        return -1;
    }
    return 0;
}

/* Per-instance loop: do the work, then call sched_yield() to sleep until the next period */
```

**Key Points**

- Requires the constraint $runtime \le deadline \le period$.
- A task exceeding its `runtime` is throttled until the next period, which contains overruns.
- Restricting the CPU affinity of a deadline task can fail unless cpusets partition the scheduling domain. See the kernel `sched-deadline` documentation.
- Interaction between `SCHED_DEADLINE` and lock-based sharing is subtle. Prefer wait-free or lock-free handoff between deadline tasks and other tasks.

---

### 6. Measuring Real-Time Behavior

#### 6.1 Toolbox

| Tool | Measures | Notes |
| --- | --- | --- |
| `cyclictest` (rt-tests) | Timer wake-up latency per CPU | The standard benchmark. Run it under load. |
| `rtla timerlat` | Timer latency split into IRQ and thread phases, with auto-trace | Points to the source of a latency spike |
| `rtla osnoise` | Interference ("noise") experienced by a busy-loop on a CPU | Finds IRQs, NMIs, softirqs, and threads stealing time |
| `hwlat` tracer | Hardware/firmware-induced stalls (SMIs) | `echo hwlat > /sys/kernel/tracing/current_tracer` |
| ftrace `irqsoff`, `preemptoff`, `wakeup_rt` | Longest IRQ-off, preempt-off, and RT wake-up paths | Need `tracefs` mounted |
| `trace-cmd`, KernelShark | Scheduler and interrupt timeline capture and visualization | Adds overhead. Verify it does not mask the issue. |
| `stress-ng`, `hackbench` | Synthetic load | Combine CPU, memory, I/O, and network load |
| GPIO toggle plus oscilloscope | End-to-end latency including hardware | Independent time reference |

#### 6.2 Example Commands

```bash
# 1. Install tools (Debian/Ubuntu example)
sudo apt install rt-tests stress-ng rtla trace-cmd

# 2. Generate load on housekeeping and RT cores
stress-ng --cpu 0 --vm 2 --vm-bytes 256M --io 2 --timeout 3600s &

# 3. Timer latency on isolated cores 2 and 3 for one hour
#    -m mlockall  -S one thread per CPU with affinity  -p99 priority  -i200 200 us interval
#    -h400 histogram up to 400 us  -D duration  -q quiet
sudo cyclictest -m -S -p99 -i200 -h400 -D1h -q > cyclictest_hist.txt

# 4. Auto-analysis: stop and dump a trace if total latency exceeds 60 us
sudo rtla timerlat top -a 60 -c 2-3

# 5. OS noise on isolated CPUs
sudo rtla osnoise top -c 2-3 -d 10m

# 6. Firmware-induced stalls
sudo sh -c 'echo hwlat > /sys/kernel/tracing/current_tracer; echo 1 > /sys/kernel/tracing/tracing_on'
sleep 300
cat /sys/kernel/tracing/tracing_max_latency
```

**Output**

Illustrative `cyclictest` summary lines (values are not measurements):

```text
T: 0 ( 2210) P:99 I:200 C:18000000 Min:      2 Act:    4 Avg:    4 Max:      27
T: 1 ( 2211) P:99 I:200 C:18000000 Min:      2 Act:    3 Avg:    4 Max:      24
```

Values are in microseconds. Read the histogram tail, not only the average.

#### 6.3 Statistical Caution

Measured maxima are evidence, not proof of a bound. The observed maximum is a lower bound on the true worst case. If no deadline miss occurs in $N$ independent samples, an approximate 95% upper confidence bound on the miss probability $p$ is the "rule of three":

$$p_{95\%} \approx \frac{3}{N}$$

For a 1 kHz loop running for 24 hours, $N = 86{,}400{,}000$, so $p_{95\%} \approx 3.5 \times 10^{-8}$ per cycle. This assumes independent samples. Real latency spikes are often correlated with rare events (a specific driver path, a periodic firmware task), so test for long durations with realistic, adversarial load, and use trace analysis to explain the tail.

---

### 7. Xenomai

#### 7.1 Overview and Project Status

Xenomai is a real-time framework that cooperates with the Linux kernel to give user-space applications hard real-time services with POSIX-style and RTOS-emulation APIs. The project started in August 2001, and its RTAI/fusion lineage became an independent project in 2005. [Wikipedia](https://en.wikipedia.org/wiki/Xenomai)

There are two generations:

| Generation | Core | Kernel interface | API surface |
| --- | --- | --- | --- |
| **Xenomai 3** | **Cobalt** (dual-kernel) or **Mercury** (userland-only, runs on a PREEMPT_RT or stock Linux kernel) | I-pipe in older releases, Dovetail from the 3.2 series | POSIX (libcobalt), Alchemy, VxWorks emulation, pSOS emulation, RTDM, Analogy |
| **Xenomai 4** | **EVL** core (dual-kernel) | Dovetail | **libevl** (C) and **revl** (Rust) |

The Xenomai 3.2 series moved from the I-pipe to the Dovetail interrupt pipeline in order to support kernels 5.10 and later. At the time of writing, the Xenomai 3 (Cobalt) long-term branch is `stable/v3.3.x` with 3.3.3 listed as its latest release, and Dovetail and EVL trees are published for the 6.12 CIP, 6.18 LTS, and 7.2 kernel lines. The Dovetail and EVL trees for kernel 7.2 added RISC-V support and require libevl r61 to build applications. [Version-dependent: confirm current branches and release tags on the project site.] [Xenomai +2](https://www.denx.de/project/xenomai/)

#### 7.2 Dual-Kernel Architecture

Dovetail adds a high-priority execution stage to the Linux kernel on which a functionally independent companion core can receive interrupts and run threads, and the EVL core serves as the reference companion core built on it. [xenomai](https://v4.xenomai.org/devprocess/index.html)

The essential ideas:

- **Two stages.** The **in-band** stage is regular Linux. The **out-of-band** stage is the real-time core. Interrupts reach the out-of-band stage first through the interrupt pipeline, and are delivered to Linux only when the real-time core has nothing to run.
- **Real-time threads are Linux threads with an additional identity.** They are scheduled by the real-time core while executing real-time services (out-of-band), and by Linux when they call regular Linux services (in-band).
- **Isolation from Linux latency sources.** Linux's non-preemptible sections, interrupt-disabled windows, and lock contention cannot delay the out-of-band stage, because it runs ahead of them. The cost is that real-time work must use core-provided services and drivers.

```mermaid
stateDiagram-v2
    [*] --> Secondary: thread starts as a regular Linux thread
    Secondary --> Primary: harden - first real-time service call
    Primary --> Secondary: relax - Linux syscall, page fault, or signal
    Primary --> Primary: real-time core serves calls with bounded latency
    Secondary --> Secondary: Linux scheduling and system calls
    Primary --> [*]: thread exit
```

In Xenomai 3 Cobalt these two states are called **primary mode** (scheduled by Cobalt) and **secondary mode** (scheduled by Linux). Moving to secondary is called *relaxing*. Moving back is called *hardening*. A **mode switch** in the real-time loop is a latency bug, because in secondary mode the thread is again subject to Linux latency. Cobalt can deliver a `SIGDEBUG` signal to the offending thread when this happens, and reports counts in `/proc/xenomai/sched/stat`.

EVL does not introduce a separate driver model: its core is built from device drivers implementing each class of element, and it can extend existing socket protocol families with out-of-band I/O through the PF_OOB family. [xenomai](https://v4.xenomai.org/core/index.html)

#### 7.3 Xenomai 3 Interfaces ("Skins")

| Interface | Header / entry | Purpose |
| --- | --- | --- |
| POSIX (libcobalt) | Standard `pthread_*`, `clock_nanosleep`, `sem_*`, `mq_*` calls, wrapped at link time | Port POSIX real-time code with minimal change |
| Alchemy | `<alchemy/task.h>`, `<alchemy/sem.h>`, `<alchemy/queue.h>`, ... | Native Xenomai RTOS-style API (`rt_task_*`, `rt_sem_*`, `rt_queue_*`) |
| VxWorks emulation | `<vxworks/...>` | Ease migration from VxWorks applications |
| pSOS emulation | `<psos/...>` | Legacy migration |
| RTDM | Kernel-side `<rtdm/driver.h>` | Real-Time Driver Model for writing real-time device drivers |
| Analogy | Library and kernel framework | Data acquisition (DAQ) drivers |
| RTnet, RTCAN, and others | Kernel drivers | Real-time networking and CAN [driver support is hardware-specific] |

Scheduling classes in Cobalt include FIFO and round-robin (`SCHED_COBALT`), plus sporadic-server, time-partitioning (`SCHED_TP`), and quota-based policies. Priority range for real-time threads is 1 to 99.

**Mercury vs Cobalt.** With `--with-core=mercury`, the same skins compile against a normal Linux kernel (typically PREEMPT_RT). That makes it possible to develop with one API and choose the real-time core at deployment.

#### 7.4 Setting Up Xenomai 3 (Cobalt) on a Dovetail Kernel

Steps are summarized. Exact repository URLs, branch names, script options, and Kconfig symbols vary by release, so use the project's installation guide for your version.

```bash
# 1. Obtain a Dovetail-enabled kernel that matches the Xenomai 3.x release
#    (use the pre-patched linux-dovetail branch listed for your Xenomai version)
git clone <linux-dovetail repository> linux-dovetail
cd linux-dovetail && git checkout <branch matching your Xenomai release>

# 2. Add the Cobalt core to the kernel tree, from a Xenomai 3 source tree
cd ~/xenomai-3.x
scripts/prepare-kernel.sh --linux=$HOME/linux-dovetail --arch=x86_64

# 3. Configure the kernel
cd $HOME/linux-dovetail
make menuconfig
#    - Enable "Xenomai" real-time core options (CONFIG_XENOMAI)
#    - Disable CPU frequency scaling and deep CPU idle states, or configure them conservatively
#    - Disable heavy debug options that add latency

make -j"$(nproc)" && sudo make modules_install install

# 4. Boot with, for example (optional parameters vary by version):
#    xenomai.allowed_group=<gid>   isolcpus=2-3  xenomai.supported_cpus=0xc

# 5. Build the Xenomai user-space libraries
cd ~/xenomai-3.x
./configure --with-core=cobalt --enable-smp
make -j"$(nproc)" && sudo make install      # default prefix /usr/xenomai
export PATH=/usr/xenomai/bin:$PATH

# 6. Verify
cat /proc/xenomai/version
sudo xeno-test                              # or: sudo latency -p 100 -T 600
```

The Dovetail-based Cobalt kernel is normally configured as a preemptible (not `PREEMPT_RT`) kernel, because the real-time core provides the real-time guarantees. [Inference: check the current Dovetail documentation before combining it with `PREEMPT_RT`.]

**Cobalt safeguards:** a **watchdog** in the core can detect a real-time thread that monopolizes a CPU and terminate it, so a runaway loop does not freeze Linux permanently. [Version-dependent: default timeout and configuration symbol.]

#### 7.5 Example: POSIX Skin Periodic Thread with Mode-Switch Detection

**Example**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

#ifndef SIGDEBUG
#define SIGDEBUG SIGXCPU     /* Cobalt reports unwanted mode switches with this signal */
#endif

#define NSEC_PER_SEC 1000000000LL
#define PERIOD_NS    1000000LL     /* 1 kHz */
#define RT_PRIORITY  80
#define N_CYCLES     10000

static void sigdebug_handler(int sig, siginfo_t *si, void *ctx)
{
    (void)sig; (void)si; (void)ctx;
    static const char msg[] = "unexpected mode switch to secondary mode\n";
    (void)write(STDERR_FILENO, msg, sizeof(msg) - 1);   /* async-signal-safe */
}

static void *rt_thread(void *arg)
{
    (void)arg;
    struct timespec next;
#ifdef PTHREAD_WARNSW
    pthread_setmode_np(0, PTHREAD_WARNSW, NULL);   /* request SIGDEBUG on mode switch */
#endif
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (int i = 0; i < N_CYCLES; i++) {
        next.tv_nsec += PERIOD_NS;
        while (next.tv_nsec >= NSEC_PER_SEC) {
            next.tv_nsec -= NSEC_PER_SEC;
            next.tv_sec++;
        }
        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        } while (rc == EINTR);

        /* control step: no Linux syscalls, no printf, no malloc */
    }
    return NULL;
}

int main(void)
{
    struct sigaction sa;
    memset(&sa, 0, sizeof(sa));
    sa.sa_sigaction = sigdebug_handler;
    sa.sa_flags = SA_SIGINFO;
    sigemptyset(&sa.sa_mask);
    sigaction(SIGDEBUG, &sa, NULL);

    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIORITY };
    pthread_t tid;

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);

    int rc = pthread_create(&tid, &attr, rt_thread, NULL);
    if (rc != 0) { fprintf(stderr, "pthread_create: %s\n", strerror(rc)); return EXIT_FAILURE; }
    pthread_join(tid, NULL);
    return EXIT_SUCCESS;
}
```

**Build and run**

```bash
gcc -O2 -Wall $(/usr/xenomai/bin/xeno-config --posix --cflags) \
    -o cobalt_loop cobalt_loop.c \
    $(/usr/xenomai/bin/xeno-config --posix --ldflags)

sudo ./cobalt_loop &
cat /proc/xenomai/sched/stat     # columns include MSW (mode switches), CSW, XSC, PF (page faults)
cat /proc/xenomai/sched/threads
```

**Key Points**

- The `--posix` flags make the standard POSIX calls resolve to their Cobalt real-time implementations at link time.
- A non-zero `MSW` or `PF` count on the real-time thread indicates it left primary mode or took page faults. Investigate every one.
- The Cobalt libraries lock process memory at initialization [version-dependent], but an explicit `mlockall` is harmless and documents intent.
- Do not call `printf` in the loop. Use a deferred logging path (Cobalt also provides `rt_printf`-style helpers [version-dependent]) or hand data to a non-real-time thread.

#### 7.6 Example: Alchemy Skin Periodic Task

```c
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <alchemy/task.h>
#include <alchemy/timer.h>

#define PERIOD_NS 1000000ULL      /* 1 ms; Alchemy's default time unit is nanoseconds */

static RT_TASK ctrl_task;
static volatile sig_atomic_t stop_flag;

static void on_sigint(int s) { (void)s; stop_flag = 1; }

static void control_step(void) { /* bounded, allocation-free work */ }

static void ctrl_body(void *arg)
{
    (void)arg;
    unsigned long overruns = 0, total_overruns = 0;

    int ret = rt_task_set_periodic(NULL, TM_NOW, PERIOD_NS);
    if (ret) { fprintf(stderr, "set_periodic: %s\n", strerror(-ret)); return; }
    rt_task_set_mode(0, T_WARNSW, NULL);      /* deliver SIGDEBUG on unwanted mode switch */

    while (!stop_flag) {
        ret = rt_task_wait_period(&overruns);
        if (ret == -ETIMEDOUT) {
            total_overruns += overruns;       /* missed release points */
        } else if (ret) {
            break;
        }
        control_step();
    }
    fprintf(stderr, "total overruns: %lu\n", total_overruns);
}

int main(void)
{
    signal(SIGINT, on_sigint);
    int ret = rt_task_create(&ctrl_task, "ctrl", 0, 80, T_JOINABLE);   /* stack 0 = default, prio 80 */
    if (ret) { fprintf(stderr, "create: %s\n", strerror(-ret)); return EXIT_FAILURE; }
    ret = rt_task_start(&ctrl_task, ctrl_body, NULL);
    if (ret) { fprintf(stderr, "start: %s\n", strerror(-ret)); return EXIT_FAILURE; }
    rt_task_join(&ctrl_task);
    return EXIT_SUCCESS;
}
```

```bash
gcc -O2 -Wall $(/usr/xenomai/bin/xeno-config --alchemy --cflags) \
    -o alchemy_loop alchemy_loop.c \
    $(/usr/xenomai/bin/xeno-config --alchemy --ldflags)
```

Alchemy calls return a negative `errno` value on failure. Check every return value.

#### 7.7 Real-Time Driver Model (RTDM)

A device driver whose functions must run in the real-time domain is written against RTDM inside the kernel. It registers a device with real-time read, write, and ioctl handlers, and handles interrupts through RTDM's IRQ services, so its handlers execute in the out-of-band context.

```c
/* Skeleton only: API names and fields vary between Xenomai versions. */
#include <linux/module.h>
#include <rtdm/driver.h>

struct my_context { int state; };

static int my_open(struct rtdm_fd *fd, int oflags) { return 0; }
static void my_close(struct rtdm_fd *fd) { }
static int my_ioctl_rt(struct rtdm_fd *fd, unsigned int request, void __user *arg)
{
    return 0;   /* real-time ioctl path: no Linux services allowed here */
}

static struct rtdm_driver my_driver = {
    .profile_info = RTDM_PROFILE_INFO(my_driver, RTDM_CLASS_EXPERIMENTAL, 1, 1),
    .device_flags = RTDM_NAMED_DEVICE,
    .device_count = 1,
    .context_size = sizeof(struct my_context),
    .ops = {
        .open      = my_open,
        .close     = my_close,
        .ioctl_rt  = my_ioctl_rt,
    },
};

static struct rtdm_device my_device = {
    .driver = &my_driver,
    .label  = "mydev%d",
};

static int __init my_init(void)  { return rtdm_dev_register(&my_device); }
static void __exit my_exit(void) { rtdm_dev_unregister(&my_device); }
module_init(my_init);
module_exit(my_exit);
MODULE_LICENSE("GPL");
```

Ordinary Linux drivers cannot be used directly from the real-time domain. Real-time I/O over Ethernet, CAN, or SPI therefore needs an RTDM driver (for example RTnet or RTCAN) or a user-space approach that keeps the fast path out of the kernel.

#### 7.8 Xenomai 4: Dovetail and EVL

Xenomai 4 is a redesign: a smaller, SMP-scalable real-time core (EVL) built on Dovetail, with a new user library. The project's components are the Dovetail interface, the EVL core as the reference companion core, and the corresponding library. [xenomai](https://v4.xenomai.org/devprocess/index.html)

| EVL element | Description |
| --- | --- |
| Threads | Regular Linux threads attached to the core with `evl_attach_self()`. They switch between in-band and out-of-band execution. |
| Mutexes | Support priority inheritance and priority protection (ceiling) |
| Semaphores, events, flags | Synchronization objects usable out-of-band |
| Clocks and timers | Monotonic and realtime clock objects, timers with out-of-band expiry |
| Proxies | Let out-of-band threads write to ordinary file descriptors (such as stdout) without leaving the out-of-band stage |
| Cross-buffers (xbuf) | Communication channel between in-band and out-of-band threads |
| Poll | Multiplexing over EVL objects |
| Out-of-band networking | Socket protocol extensions through the `PF_OOB` family |
| Scheduling policies | FIFO, quota, time partitioning, and weak classes |
| Tools | `evl` command (checks such as `evl check`, tests, thread listing), `latmus` latency measurement |

**Example: periodic EVL thread**

```c
#define _GNU_SOURCE
#include <error.h>
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <evl/evl.h>
#include <evl/thread.h>
#include <evl/clock.h>

#define NSEC_PER_SEC 1000000000L
#define PERIOD_NS    1000000L      /* 1 kHz */
#define RT_PRIORITY  80
#define N_CYCLES     10000

static void *ctrl_thread(void *arg)
{
    (void)arg;
    struct timespec next;

    /* Attach the calling thread to the EVL core (returns a descriptor, or -errno) */
    int tfd = evl_attach_self("ctrl-loop:%d", getpid());
    if (tfd < 0)
        error(1, -tfd, "evl_attach_self");

    evl_read_clock(EVL_CLOCK_MONOTONIC, &next);

    for (int i = 0; i < N_CYCLES; i++) {
        next.tv_nsec += PERIOD_NS;
        while (next.tv_nsec >= NSEC_PER_SEC) {
            next.tv_nsec -= NSEC_PER_SEC;
            next.tv_sec++;
        }
        int ret = evl_sleep_until(EVL_CLOCK_MONOTONIC, &next);
        if (ret)
            error(1, -ret, "evl_sleep_until");

        /* control step: out-of-band, so avoid in-band syscalls */
    }
    return NULL;
}

int main(void)
{
    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIORITY };
    pthread_t tid;

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);

    int rc = pthread_create(&tid, &attr, ctrl_thread, NULL);
    if (rc)
        error(1, rc, "pthread_create");
    pthread_join(tid, NULL);
    return 0;
}
```

```bash
# Build against an installed libevl (paths and library initialization details vary by release)
gcc -O2 -Wall -o evl_loop evl_loop.c -I$LIBEVL_PREFIX/include -L$LIBEVL_PREFIX/lib -levl -lpthread
sudo ./evl_loop
```

All libevl calls return a negative `errno` code on failure. Recent libevl releases initialize the library automatically. If your release requires explicit initialization, follow its documentation.

---

### 8. PREEMPT_RT vs Xenomai

| Attribute | PREEMPT_RT | Xenomai 3 Cobalt | Xenomai 4 EVL |
| --- | --- | --- | --- |
| Kernel model | Single mainline kernel | Dual-kernel, Cobalt core on I-pipe or Dovetail | Dual-kernel, EVL core on Dovetail |
| Kernel source | Mainline (from 6.12) or RT patch set | Patched or pre-patched kernel | Patched or pre-patched kernel |
| Application API | Standard POSIX and Linux APIs | POSIX (libcobalt), Alchemy, VxWorks/pSOS emulation | libevl, revl |
| Drivers | All standard Linux drivers (with RT-quality caveats) | RTDM drivers for real-time I/O | EVL-aware drivers, out-of-band sockets |
| Ecosystem fit | Containers, ROS 2, standard tooling work directly | Requires porting to real-time interfaces | Requires porting to libevl |
| Isolation from Linux latency | Partial: depends on quality of all kernel paths | Strong: Linux cannot delay the RT domain | Strong |
| Typical latency tails | Tens of µs on tuned modern hardware | Generally tighter on the same hardware | Generally tight [Inference] |
| Maintenance burden | Low: stays with mainline | Higher: patch and kernel-version coupling | Higher: follows Dovetail branches |
| Failure mode | A single slow driver path can raise latency for everything | Mode switch or Linux-side dependency in the RT loop | Same class of issue |

[Inference: latency figures are hardware-, firmware-, and load-dependent. Dual-kernel systems are commonly reported to have tighter tails than PREEMPT_RT on the same hardware, but always measure on your own platform under your worst-case load.]

**Other approaches for comparison**

| Approach | When it fits |
| --- | --- |
| AMP (Linux plus MCU or RTOS core) | Very tight loops (for example current control at tens of kHz), safety functions needing independence, or certification separation |
| Jailhouse or Bao partitioning | Mixed-criticality consolidation needing hardware-enforced isolation |
| RTAI | Legacy systems already built on it. Not typically chosen for new projects. |

```mermaid
flowchart TD
    A["Define worst-case latency budget, loop rate, safety class, and ecosystem needs"] --> B{"Budget looser than about 50 to 100 microseconds and Linux ecosystem breadth is important?"}
    B -- "Yes" --> D["PREEMPT_RT with tuning and validation"]
    B -- "No" --> E{"Can the timing-critical part move off Linux cores?"}
    E -- "Yes" --> F["AMP: Linux plus MCU or RTOS core"]
    E -- "No" --> G{"Accept a patched kernel and RT-specific drivers?"}
    G -- "Yes" --> H["Dual-kernel: Xenomai Cobalt or EVL"]
    G -- "No" --> I["PREEMPT_RT with isolated cores, vetted drivers, and extended validation"]
```

---

### 9. Robotics and Automation Integration

#### 9.1 Where Real-Time Linux Fits

| Loop or task | Typical rate | Placement guidance (design guidance) |
| --- | --- | --- |
| Motor current control, FOC | 10 to 50 kHz | MCU, FPGA, or drive electronics |
| Joint position and velocity control | 1 to 4 kHz | Real-time Linux (tuned) or MCU |
| Cartesian control, impedance control | 0.5 to 1 kHz | Real-time Linux |
| EtherCAT or other fieldbus master cycle | 0.25 to 4 kHz | Real-time Linux with real-time NIC handling, or a dedicated master |
| Trajectory planning, perception, SLAM | Best effort, 10 to 100 Hz | Non-real-time processes on housekeeping cores |

[Inference: the rates at which Linux can be tuned to meet a given jitter budget depend on hardware and workload. Validate on target.]

**Hybrid architecture:** perception and planning run as ordinary processes on housekeeping cores, publishing setpoints through lock-free channels to an isolated-core real-time control process, which talks to actuators via EtherCAT, CAN FD, or an MCU bridge.

#### 9.2 ROS 2 and Real-Time Linux

ROS 2 nodes are not real-time by default. Practical pattern:

- Run the **real-time control loop** (for example the `ros2_control` controller manager) in a thread with `SCHED_FIFO`. `ros2_control`'s controller manager exposes an `update_rate` and a real-time thread priority parameter [verify parameter names for your distribution].
- Keep the **update path allocation-free** and use real-time-safe primitives such as `realtime_tools::RealtimeBuffer` and `RealtimePublisher`.
- Keep DDS communication threads, logging, and parameter services **outside** the real-time thread. Communicate through lock-free or wait-free handoff.

```cpp
// Pattern: non-real-time callback writes, real-time update reads.
// Header path and API details vary between realtime_tools releases.
#include <realtime_tools/realtime_buffer.h>

struct Command { double q_des; double qd_des; };

class JointController {
public:
    // Called from the ROS 2 executor thread (non-real-time)
    void on_command(double q, double qd) {
        cmd_buffer_.writeFromNonRT(Command{q, qd});
    }

    // Called from the real-time control thread every cycle
    void update() {
        const Command cmd = *cmd_buffer_.readFromRT();   // no blocking, no allocation
        // ... compute torque from cmd, publish through a real-time-safe path ...
    }

private:
    realtime_tools::RealtimeBuffer<Command> cmd_buffer_;
};
```

Other integration notes:

- Some robot vendors require a PREEMPT_RT kernel on the control workstation (for example Franka Emika's control interface, which runs at 1 kHz). [Verify against the current vendor documentation.]
- EtherCAT masters (open-source IgH EtherLab master, SOEM) need careful NIC driver choice and IRQ placement. Native or specialized drivers usually give lower jitter than the generic driver path.
- **Time synchronization** across devices uses PTP (`linuxptp`: `ptp4l`, `phc2sys`). Time-Sensitive Networking features (`taprio`, `etf` qdiscs, `SO_TXTIME`) can shape traffic for deterministic cycles when the NIC supports them.

#### 9.3 Deployment: Permissions, systemd, Containers

**Permissions and limits** (`/etc/security/limits.d/99-realtime.conf`):

```text
@realtime  -  rtprio   95
@realtime  -  memlock  unlimited
@realtime  -  nice     -20
```

**systemd service for a control process:**

```ini
[Unit]
Description=Real-time robot controller
After=network-online.target

[Service]
ExecStart=/opt/robot/bin/controller
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
AllowedCPUs=2-3
LimitRTPRIO=95
LimitMEMLOCK=infinity
LimitNICE=-20
Restart=on-failure
WatchdogSec=2
# Application must call sd_notify("WATCHDOG=1") periodically

[Install]
WantedBy=multi-user.target
```

**Containers.** A container shares the host kernel, so a PREEMPT_RT host kernel gives RT capability to containers:

```bash
docker run --rm -it \
  --cap-add=SYS_NICE \
  --ulimit rtprio=95 --ulimit memlock=-1 \
  --cpuset-cpus=2-3 \
  my-controller-image
```

The container's real-time capability depends on host cgroup configuration. With cgroup v2, real-time group scheduling constraints and controller settings can restrict `SCHED_FIFO` use in non-root cgroups. [Version-dependent: test priority assignment and measured latency inside the container.]

**Security note.** Real-time priorities can lock up a system. Grant `rtprio` and `CAP_SYS_NICE` only to the processes that need them, and keep an independent hardware or supervisor watchdog.

---

### 10. Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Rare multi-hundred-µs spikes on idle systems | SMIs or deep C-state exit | Run the `hwlat` tracer, adjust firmware and idle settings |
| Latency fine at idle, poor under load | Shared cache or memory-bus contention, or noisy IRQs on RT cores | Isolate cores, pin IRQs, use cache partitioning, run `rtla osnoise` |
| First loop iterations slow | Page faults, lazy symbol binding | `mlockall`, prefault stacks, `-Wl,-z,now` |
| RT thread appears stuck, system slow | Busy-wait at high priority starving IRQ threads or kernel threads | Block or sleep each cycle. Keep RT throttling on during development. |
| Control thread delayed by its own data source | Application priority above the IRQ thread it depends on | Raise the IRQ thread above the consumer, or restructure |
| Priority inversion in user space | Plain mutex or semaphore protecting shared data | `PTHREAD_PRIO_INHERIT` mutexes, shorter critical sections, lock-free handoff |
| `pthread_create` fails with `EPERM` | Missing `CAP_SYS_NICE` or `RLIMIT_RTPRIO` too low | Set limits or capabilities |
| `mlockall` fails | `RLIMIT_MEMLOCK` too low | Raise `memlock` limit |
| `SCHED_DEADLINE` returns `EBUSY` | Admission control refused, or affinity conflicts with the scheduling domain | Reduce bandwidth, partition CPUs with cpusets |
| Xenomai `MSW` counter increasing | Linux syscall, page fault, or signal in the RT thread | Use `SIGDEBUG`, gdb, and `/proc/xenomai/sched/stat` to find and remove the call |
| Xenomai thread killed by watchdog | Real-time loop never blocks | Add proper sleep or wait each cycle |
| Latency worse after enabling a feature | Debug options (lockdep, KASAN), tracing overhead, or a poor driver | Re-measure with a production configuration. Bisect the change. |
| Results not reproducible | Test load unrepresentative or too short | Reproduce the full workload for hours, keep traces for outliers |

---

### 11. Safety and Certification Context

A general-purpose Linux kernel is a large code base without a formal proof of timing or a blanket functional-safety certification. Efforts exist to establish safety arguments for Linux in constrained contexts (for example the ELISA project and the SIL2LinuxMP work), and commercial vendors offer supported RT distributions. None of these turn an arbitrary Linux configuration into a certified system.

Practical implications:

- Keep **safety functions independent** of the Linux process: safe torque off, brake control, and emergency stop should reside in certified hardware or an MCU safety controller, with Linux acting as a supervised controller.
- Use an **independent watchdog** (external hardware or safety MCU) that is fed only when the control loop confirms healthy operation.
- Where a Linux-based function participates in a safety case (for example IEC 61508, ISO 13849, ISO 26262), rely on documented evidence for the specific kernel version, configuration, and hardware, and reduce the configuration to the minimum needed.
- Freedom from interference needs spatial isolation (MMU, cgroups, containers, or hypervisor partitioning), temporal isolation (isolated cores, `SCHED_DEADLINE` budgets, cache partitioning), and monitored communication.

---

### 12. Hands-On Exercises

1. **Baseline vs RT:** Run `cyclictest` for one hour under `stress-ng` load on a stock kernel and on a `PREEMPT_RT` kernel. Compare histograms and maxima.
2. **Tuning ladder:** Starting from an RT kernel, apply one change at a time (governor, C-state limits, `isolcpus`/`nohz_full`, IRQ pinning) and record the effect on the maximum and the 99.99th percentile.
3. **Find an SMI:** Use the `hwlat` tracer to detect firmware stalls. Change a BIOS setting and observe the effect.
4. **Priority inversion:** Build three threads (high, medium, low) sharing a resource. Use a plain mutex, observe the inversion in an ftrace capture, then switch to `PTHREAD_PRIO_INHERIT`.
5. **Page-fault hunt:** Remove `mlockall` and stack prefaulting from the periodic-thread example and use `perf` or `ftrace` to find the resulting latency spikes.
6. **`rtla` analysis:** Induce a latency spike (for example with a misbehaving driver or an IRQ-heavy load) and use `rtla timerlat top -a` to trace and attribute it.
7. **Xenomai mode switch:** In a Cobalt application, deliberately call `printf` or `open` in the real-time loop, capture the `SIGDEBUG` event, and confirm `MSW` increments in `/proc/xenomai/sched/stat`.
8. **Cross-platform port:** Build the same POSIX periodic thread against stock glibc on PREEMPT_RT and against libcobalt (`xeno-config --posix`), and compare the measured tails.
9. **Robot loop:** Implement a 1 kHz loop that reads a setpoint from a non-real-time thread through a lock-free buffer, with a supervisor thread that trips a safe-state action on a missed deadline.

---

**Conclusion**

Real-time Linux offers two mature routes to bounded latency. PREEMPT_RT, now in mainline, keeps a single kernel and a single driver ecosystem, and reduces latency by making nearly all kernel code preemptible and by scheduling interrupt handling as prioritized threads. Xenomai's dual-kernel designs (Cobalt in Xenomai 3, EVL in Xenomai 4) isolate the real-time domain from Linux behind an interrupt pipeline, which tightens latency tails at the cost of a patched kernel, dedicated real-time interfaces, and driver porting. In both cases, the kernel is only part of the answer. Firmware settings, CPU isolation, IRQ placement, memory locking, disciplined application design, and long-duration measurement under worst-case load determine whether a robot's control loop actually meets its deadlines. For safety-relevant functions, an independent hardware or MCU safety layer should remain the final authority.

**Related Topics**

- Worst-Case Execution Time (WCET) analysis and measurement-based timing
- Response-time analysis and schedulability tests for fixed-priority and EDF scheduling
- Real-time operating systems on microcontrollers (FreeRTOS, Zephyr) and AMP designs with RPMsg/OpenAMP
- EtherCAT master design and real-time NIC driver selection
- Time-Sensitive Networking (TSN) and PTP time synchronization
- ROS 2 real-time executors, `ros2_control`, and micro-ROS
- Mixed-criticality systems: Jailhouse, Bao, and hypervisor partitioning
- Cache and memory-bandwidth partitioning (Intel RDT, Arm MPAM)
- Lock-free data structures and wait-free communication between real-time and non-real-time threads
- Linux functional-safety initiatives (ELISA, SIL2LinuxMP) and safety-case construction
- Hardware-in-the-loop (HIL) testing and continuous latency regression testing