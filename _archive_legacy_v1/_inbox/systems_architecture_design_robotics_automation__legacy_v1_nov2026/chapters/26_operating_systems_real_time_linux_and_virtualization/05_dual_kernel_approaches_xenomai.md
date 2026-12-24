## Dual Kernel Approaches: Xenomai


### Overview

A **dual kernel** (co-kernel) approach delivers real-time behavior by running a small, dedicated real-time core next to the general-purpose Linux kernel. The real-time core receives hardware interrupts first and schedules real-time threads on its own, so Linux is never on the critical path. **Xenomai** is the best-known open-source dual kernel framework for Linux. Its real-time core is called **Cobalt** in Xenomai 3 and **EVL** in Xenomai 4. Both rely on an interrupt pipeline layer (**I-pipe** in older kernels, **Dovetail** in newer ones).

PREEMPT_RT is the single-kernel alternative. It makes the whole Linux kernel fully preemptible through sleeping spinlocks, threaded IRQs, and priority-inheriting locks. A dual kernel instead isolates real-time work from Linux's behavior, including its non-preemptible sections and its driver quality.

The Xenomai project was launched in August 2001 and merged with RTAI in 2003 to form RTAI/fusion, which later became Xenomai. Xenomai 4 couples a high-priority software core to the main kernel through the Dovetail interface, with the EVL core delivering the real-time services. [denx](https://www.denx.de/project/xenomai/)[xenomai](https://v4.xenomai.org/core/index.html)

**Key Points**

- Real-time threads run in an **out-of-band** (primary) domain that Linux cannot delay, except through hardware-level interrupt masking.
- Linux itself runs as the lowest-priority "idle" task of the real-time core, in the **in-band** (secondary) domain.
- Latency is bounded mainly by hardware, firmware, and the longest *hardware* interrupt-disabled region in the in-band kernel, not by Linux's preemption model.
- Real-time applications must use the real-time core's services (RTDM drivers, Cobalt or EVL synchronization objects). Calling ordinary Linux services can drop the thread out of real-time execution.
- The cost is out-of-tree maintenance, tight kernel-version coupling, and a separate driver model.
- Latency figures in this document are illustrative and hardware, load, and version dependent [Unverified as universal numbers].

### Real-Time Fundamentals

**Refresher**

| Term | Meaning |
| --- | --- |
| Latency | Delay between an event (timer expiry, interrupt) and the start of the responding thread |
| Jitter | Variation of latency or period across iterations of a periodic task |
| Hard real-time | A missed deadline is a system failure |
| Priority inversion | A high-priority task is blocked by a lower-priority task holding a resource |
| WCET $C$ | Worst-case execution time of one job |
| Period $T$ / Deadline $D$ | Release interval and required completion time of a periodic job |

**Latency Model for a Dual Kernel**

$$L_{oob} = L_{hw} + L_{pipe} + L_{sched} + L_{sw}$$

- $L_{hw}$: hardware and firmware delay (SMI, C-state exit, bus contention).
- $L_{pipe}$: time the interrupt stays pending because in-band code has hardware interrupts masked. This is bounded by the longest hard-IRQ-off section in the in-band kernel and drivers.
- $L_{sched}$: out-of-band scheduler decision time.
- $L_{sw}$: context switch plus cache and TLB refill.

In-band spinlocks, preemption-disabled regions, and virtual interrupt masking do **not** contribute to $L_{pipe}$, because they are virtualized. This is the structural advantage of the dual kernel design.

For a periodic loop, the design constraint is:

$$L_{max} + C_{eff} \le D$$

where, with $n_{sw}$ unintended mode switches per cycle, the effective execution time is:

$$C_{eff} = C + n_{sw}\left(\delta_{relax} + \delta_{harden}\right)$$

Here $\delta_{relax}$ and $\delta_{harden}$ are the costs of leaving and re-entering the real-time domain. Unintended mode switches enter the budget as latency, so the goal is $n_{sw}=0$.

### Dual Kernel Concept

```mermaid
flowchart TB
    HW["Hardware: timers, devices, interrupt controller"] --> PIPE["Interrupt pipeline (I-pipe or Dovetail)"]
    PIPE -->|"1. delivered first"| OOB["Out-of-band stage: real-time core (Cobalt or EVL) + RT threads"]
    OOB -->|"2. forwarded when RT work is idle"| INB["In-band stage: Linux kernel + normal processes"]
    INB -.->|"hard IRQ masking only (rare, short)"| PIPE
    OOB -->|"RT threads relax on Linux syscall"| INB
    INB -->|"thread hardens on RT syscall"| OOB
```

**Principle**

1. All hardware interrupts enter the **interrupt pipeline** first.
2. The pipeline offers each interrupt to the **out-of-band** stage. If the real-time core handles it (a timer tick or an RTDM device interrupt), Linux never sees it.
3. Interrupts the real-time core does not claim are logged and replayed to the in-band stage (Linux) once the real-time core has nothing runnable.
4. Linux's `local_irq_disable()` becomes a **virtual** mask (a per-CPU stall bit). Only the pipeline touches the real hardware mask.

**Partitioned Dual Kernel Architecture**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img">
<title>Dual Kernel Architecture with Interrupt Pipeline (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Dual Kernel Architecture with Interrupt Pipeline (svg_diagram)</text>
<rect x="20" y="45" width="350" height="250" rx="10" fill="#fdecea" stroke="#c53030" stroke-width="2" />
<text x="195" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Out-of-band stage (real-time domain)</text>
<rect x="40" y="82" width="310" height="38" rx="6" fill="#fff" stroke="#c53030" />
<text x="195" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">RT applications (libcobalt / Alchemy / libevl)</text>
<rect x="40" y="130" width="310" height="38" rx="6" fill="#fff" stroke="#c53030" />
<text x="195" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Cobalt or EVL core: scheduler, timers, IPC, sync</text>
<rect x="40" y="178" width="310" height="38" rx="6" fill="#fff" stroke="#c53030" />
<text x="195" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">RTDM drivers (CAN, serial, RTnet, custom IRQ)</text>
<text x="195" y="245" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Receives interrupts first, never blocked by Linux</text>
<text x="195" y="265" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Priority-based scheduling, priority inheritance</text>
<rect x="410" y="45" width="350" height="250" rx="10" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="2" />
<text x="585" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">In-band stage (Linux domain)</text>
<rect x="430" y="82" width="310" height="38" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="585" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Non-RT apps: ROS 2, GUI, logging, SSH</text>
<rect x="430" y="130" width="310" height="38" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="585" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Linux kernel: CFS/EEVDF, VFS, TCP/IP, USB</text>
<rect x="430" y="178" width="310" height="38" rx="6" fill="#fff" stroke="#2b6cb0" />
<text x="585" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Standard Linux drivers (virtual IRQ masking)</text>
<text x="585" y="245" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Runs as the lowest-priority task of the RT core</text>
<text x="585" y="265" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Receives replayed interrupts when RT is idle</text>
<line x1="370" y1="120" x2="410" y2="120" stroke="#333" stroke-width="2" marker-end="url(#ar)" />
<line x1="410" y1="190" x2="370" y2="190" stroke="#333" stroke-width="2" marker-end="url(#ar)" />
<text x="390" y="112" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333">relax</text>
<text x="390" y="206" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#333">harden</text>
<rect x="20" y="315" width="740" height="50" rx="8" fill="#f0fff4" stroke="#2f855a" stroke-width="2" />
<text x="390" y="337" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Interrupt pipeline (I-pipe / Dovetail)</text>
<text x="390" y="355" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Owns the real hardware interrupt mask; orders delivery: out-of-band first, then in-band</text>
<rect x="20" y="385" width="740" height="50" rx="8" fill="#fffaf0" stroke="#b7791f" stroke-width="2" />
<text x="390" y="407" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Hardware</text>
<text x="390" y="425" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">CPU timers, interrupt controller, NIC / fieldbus, firmware (SMI, C-states) as latency floor</text>
<line x1="390" y1="385" x2="390" y2="365" stroke="#333" stroke-width="2" marker-end="url(#ar)" />
<line x1="195" y1="315" x2="195" y2="295" stroke="#333" stroke-width="2" marker-end="url(#ar)" />
<line x1="585" y1="315" x2="585" y2="295" stroke="#333" stroke-width="2" marker-end="url(#ar)" />
</svg>

### Project Landscape and History

- **RTLinux and RTAI** were early co-kernel systems built on a minimal real-time executive beneath Linux.
- **Adeos** generalized the idea into a multi-domain interrupt pipeline that lets several "domains" share a CPU in priority order.
- **Xenomai 2** introduced the "skin" concept (multiple RTOS API emulators on a common abstract core) and the primary/secondary mode model.
- **Xenomai 3** reorganized the userland around POSIX and Alchemy, and added the **Mercury** core for single-kernel (PREEMPT_RT) targets.
- The transition from I-pipe to the Dovetail interrupt pipeline was undertaken to support kernel 5.10 and beyond, and a Common Xenomai Platform specification was started to preserve user investment across Xenomai 3 and Xenomai 4. [denx](https://www.denx.de/project/xenomai/)
- **Xenomai 4** pairs Dovetail with the **EVL core**, a redesigned and smaller real-time core. The EVL core is roughly 20 KLOC, less than half the size of the Xenomai 3 Cobalt core. [xenomai](https://v4.xenomai.org/core/index.html)

| Generation | Interrupt layer | Real-time core | Userland API | Notes |
| --- | --- | --- | --- | --- |
| Xenomai 2 | Adeos / I-pipe | Nucleus + skins | Native, POSIX, others | Legacy; end of support |
| Xenomai 3.0–3.1 | I-pipe | Cobalt (or Mercury) | libcobalt (POSIX), Alchemy, RTDM | Kernel versions tied to I-pipe patches |
| Xenomai 3.2+ | Dovetail (and I-pipe for older kernels) | Cobalt | Same as above | Newer kernels via Dovetail [Unverified: confirm the supported kernel list of the current stable tag] |
| Xenomai 4 | Dovetail | EVL | libevl | Explicit API (no glibc symbol wrapping); smaller core |

### Interrupt Pipeline Mechanics

**Pipeline Stages (Dovetail)**

| Concept | Meaning |
| --- | --- |
| In-band stage | Regular Linux execution context, with virtualized interrupt masking |
| Out-of-band (oob) stage | Higher-priority stage where the real-time core and its threads run |
| Stall bit | Per-stage, per-CPU flag. When set on the in-band stage, interrupts are *logged* rather than delivered |
| `local_irq_disable()` | Sets the in-band stall bit (virtual). Does not mask the hardware |
| `hard_local_irq_disable()` | Masks the real CPU interrupt line. The only source of pipeline-induced latency |
| Alternate scheduling | Lets the real-time core schedule a Linux `task_struct` out-of-band while keeping it a Linux thread |
| Stage migration | A thread moves between oob and in-band execution (the mechanism behind "mode switching") |

**Interrupt Delivery Sequence**

```mermaid
sequenceDiagram
    participant HW as Hardware IRQ
    participant PL as Interrupt pipeline
    participant OB as Out-of-band stage
    participant IB as In-band stage (Linux)
    HW->>PL: interrupt raised
    PL->>OB: deliver (always first)
    alt handled by RT core (timer tick, RTDM device)
        OB->>OB: run handler, wake RT thread
        OB->>OB: schedule highest-priority RT thread
    else not claimed by RT core
        OB-->>PL: pass down
        PL->>IB: log interrupt
        Note over IB: Replayed when in-band stall bit clears<br/>and no RT thread is runnable
        IB->>IB: normal Linux handler
    end
```

**Properties**

- The oob handler runs even if Linux has "disabled interrupts" (virtually), which removes in-band critical sections from the latency path.
- Real-time handlers must not call Linux services that assume in-band context (for example `kmalloc(GFP_KERNEL)` or standard `mutex_lock()`). They use RTDM services or core primitives.
- Latency is dominated by the hardware floor plus the longest `hard_local_irq_disable()` region, which is why hardware choice and driver auditing matter even on a dual kernel.

### Xenomai 3 Architecture

**Cobalt and Mercury Cores**

| Core | Architecture | Requires kernel patch | Typical use |
| --- | --- | --- | --- |
| **Cobalt** | Dual kernel: real-time core embedded in the kernel, sits on the interrupt pipeline | Yes (I-pipe or Dovetail + Cobalt) | Sub-tens-of-µs worst-case latency targets |
| **Mercury** | Userland libraries on top of a stock or PREEMPT_RT kernel, using NPTL and native Linux services | No | Single-kernel deployments that reuse the same APIs and sources |

Mercury lets one application source tree target both a dual kernel (Cobalt) and a single kernel (Mercury). This eases migration, but Mercury inherits the latency characteristics of the underlying kernel.

**Layered Software Stack**

```mermaid
flowchart TB
    APP["Application"] --> ALCH["Alchemy API (rt_task_*, rt_mutex_*)"]
    APP --> POSIX["POSIX API via libcobalt (pthread_*, clock_nanosleep)"]
    APP --> LEG["Legacy skins (VxWorks, pSOS, uITRON): deprecated"]
    ALCH --> COPPER["Copperplate (shared services for skins)"]
    LEG --> COPPER
    COPPER --> LIBC["libcobalt: syscall wrapping and fast paths"]
    POSIX --> LIBC
    LIBC --> CORE["Cobalt core (kernel): scheduler, timers, sync, IPC, RTDM"]
    CORE --> DRV["RTDM drivers: rtcan, rtserial, rtnet, custom"]
    CORE --> PIPE["I-pipe / Dovetail"]
```

**API Skins**

| API | Header / Library | Typical use |
| --- | --- | --- |
| POSIX (libcobalt) | Standard `pthread.h`, `time.h` via link-time symbol wrapping | Porting existing POSIX threaded code. Recommended default |
| Alchemy | `alchemy/*.h` | Native Xenomai API (tasks, mutexes, queues, events, heaps, alarms) |
| RTDM user API | `rtdm/*.h`, device nodes `/dev/rtdm/...` | Talking to real-time drivers |
| Analogy | `rtdm/analogy.h` | Data acquisition framework (ADC/DAC/DIO) |
| Legacy skins | VxWorks, pSOS, VRTX, uITRON | Migrating legacy code. Deprecated in favor of POSIX and Alchemy [Unverified for the current release] |

**Symbol Wrapping:** libcobalt is linked with the linker's `--wrap` mechanism so that calls such as `pthread_create()`, `pthread_mutex_lock()`, and `clock_nanosleep()` resolve to Cobalt implementations. Only code linked with the flags from `xeno-config --posix --ldflags` gets this behavior. Third-party shared libraries linked without it call the glibc versions instead.

### Execution Modes: Primary and Secondary

**Definitions**

| Mode | Domain | Scheduler | Guarantees |
| --- | --- | --- | --- |
| **Primary** (out-of-band) | Real-time core | Cobalt priority scheduler | Real-time latency bounds apply |
| **Secondary** (in-band) | Linux | Linux scheduler | No real-time guarantee. The thread behaves as a Linux task |

A Cobalt thread is a regular Linux thread that the real-time core can schedule in either domain. It **starts in primary mode** when it is created through the Cobalt API.

**Transitions**

- **Relax** (primary → secondary): the thread invokes a Linux syscall the real-time core does not provide (for example `write()` to a regular file, `printf`, `malloc` that needs `brk` or `mmap`), takes a page fault, or receives a Linux signal. The thread migrates to Linux scheduling.
- **Harden** (secondary → primary): the thread invokes a Cobalt (real-time) syscall. The core migrates it back to the primary domain.

```mermaid
sequenceDiagram
    participant T as Cobalt thread
    participant C as Cobalt scheduler (primary)
    participant L as Linux scheduler (secondary)
    T->>C: pthread_create, starts in primary mode
    T->>C: clock_nanosleep (RT syscall, stays primary)
    T->>T: control loop, bounded latency
    T->>L: write() to file (Linux syscall)
    Note over T,L: RELAX: migrates to secondary<br/>latency no longer bounded
    L->>T: syscall completes
    T->>C: pthread_mutex_lock (RT syscall)
    Note over T,C: HARDEN: migrates back to primary
```

**Detecting Unwanted Switches**

Enable the `PTHREAD_WARNSW` mode bit on a thread. When the thread leaves primary mode involuntarily, the kernel sends `SIGDEBUG` with a reason code.

```c
#include <execinfo.h>
#include <pthread.h>
#include <signal.h>
#include <stdio.h>
#include <unistd.h>

static void sigdebug_handler(int sig, siginfo_t *si, void *ctx)
{
    void *bt[32];
    int n = backtrace(bt, 32);
    /* Async-signal-unsafe in general; acceptable for debug builds only */
    dprintf(2, "SIGDEBUG reason=%d\n", si->si_value.sival_int);
    backtrace_symbols_fd(bt, n, 2);
}

void enable_switch_warnings(void)
{
    struct sigaction sa = { .sa_sigaction = sigdebug_handler, .sa_flags = SA_SIGINFO };
    sigemptyset(&sa.sa_mask);
    sigaction(SIGDEBUG, &sa, NULL);
    pthread_setmode_np(0, PTHREAD_WARNSW, NULL);   /* per-thread, call from the RT thread */
}
```

Common reason codes (names as defined in the Cobalt headers) include `SIGDEBUG_MIGRATE_SYSCALL` (non-RT syscall), `SIGDEBUG_MIGRATE_SIGNAL` (signal delivery), `SIGDEBUG_MIGRATE_PRIOINV` (priority inversion on a lock), `SIGDEBUG_NOMLOCK` (memory not locked), and `SIGDEBUG_WATCHDOG` (RT thread monopolized the CPU).

**Per-thread statistics:** `/proc/xenomai/sched/stat` reports context switches (CSW), mode switches (MSW), Xenomai syscalls (XSC), and page faults (PF) per thread. A steadily increasing MSW or PF counter on a control thread indicates a design error.

### Cobalt Scheduling

**Scheduling Classes**

| Policy | Description |
| --- | --- |
| `SCHED_FIFO` | Fixed priority (1–99), run-to-completion within priority |
| `SCHED_RR` | Fixed priority with round-robin time slice among equals |
| `SCHED_SPORADIC` | Budget-limited execution with replenishment, for bounded interference |
| `SCHED_TP` | **Temporal partitioning**: time windows assigned to partitions in a repeating major frame |
| `SCHED_QUOTA` | Caps CPU share of a group of threads per period |
| `SCHED_WEAK` | Non-real-time thread that can still use real-time services, scheduled in the Linux class |

[Unverified: the exact set and numbering of policies is version dependent.]

**Temporal Partitioning**

With major frame $T_{major}$ and partition windows $W_k$:

$$\sum_{k} W_k \le T_{major}$$

Threads in a partition run only inside their window, giving time-isolated components, a concept borrowed from avionics (ARINC 653 style).

**Quota Scheduling**

For a quota group with budget $q$ per period $p$, the maximum CPU share is $q/p$. This prevents a runaway group from starving other real-time threads.

**Priority Inheritance and Ceiling:** Cobalt mutexes support `PTHREAD_PRIO_INHERIT` and `PTHREAD_PRIO_PROTECT`. A Cobalt mutex used in a way that causes priority inversion with a non-real-time owner can trigger a `SIGDEBUG_MIGRATE_PRIOINV` warning.

### Synchronization, Timers, and Memory

| Facility | Cobalt / POSIX | Alchemy |
| --- | --- | --- |
| Mutex | `pthread_mutex_*` with PI or PP | `rt_mutex_*` |
| Semaphore | `sem_*` | `rt_sem_*` |
| Condition variable | `pthread_cond_*` | `rt_cond_*` |
| Event flags | n/a (POSIX) | `rt_event_*` |
| Message queue | `mq_*` | `rt_queue_*` |
| Fixed-size buffers | n/a | `rt_buffer_*`, `rt_heap_*` |
| Periodic timing | `clock_nanosleep` with `TIMER_ABSTIME`, `timer_create` | `rt_task_set_periodic`, `rt_task_wait_period`, `rt_alarm_*` |

**Notes**

- Mutex fast paths run entirely in user space when uncontended and only enter the kernel on contention.
- Timers are programmed directly through the real-time core, with nanosecond API resolution.
- Real-time memory: call `mlockall(MCL_CURRENT | MCL_FUTURE)`, pre-fault the stack, and pre-allocate. Cobalt provides shared real-time heaps for sharing memory between RT processes.
- Cobalt clocks include `CLOCK_MONOTONIC`, `CLOCK_REALTIME`, and a host-realtime variant. Prefer `CLOCK_MONOTONIC` with absolute times for control loops.

### RTDM: Real-Time Driver Model

**Purpose:** RTDM is the framework for writing drivers that run in the out-of-band domain and can be used from primary mode without leaving it. It abstracts the core API (tasks, locks, events, IRQs, user-space copy) and exposes device nodes under `/dev/rtdm/`.

**Why Standard Drivers Are a Problem:** A stock Linux driver (Ethernet, USB, SPI, GPU) runs in-band. Using it from a primary-mode thread forces a **relax**, and the operation then has no latency bound. Real-time I/O therefore needs an RTDM driver, a user-space driver using real-time-safe memory-mapped I/O, or a separate hardware path.

**Available Device Profiles** (varies by version and configuration)

| Profile | Purpose |
| --- | --- |
| `rtcan` | Real-time CAN bus controllers |
| `rtserial` | Real-time 16550-style UARTs |
| RTnet | Real-time UDP/IP stack for Ethernet (a separate project, with RTDM-based drivers) |
| `rtipc` | Cross-domain IPC sockets (XDDP, IDDP, BUFP) |
| `gpio`, `gpiopwm`, `spi` | Real-time GPIO and SPI access |
| `udd` | User-space driver support (interrupt forwarding to user space) |
| Analogy | Data acquisition cards |
| `autotune` | Timer calibration |

**Example: Minimal RTDM Driver Skeleton (illustrative)**

```c
#include <linux/module.h>
#include <rtdm/driver.h>

struct mydev_ctx {
    rtdm_irq_t   irq_handle;
    rtdm_event_t event;
    u32          last_value;
};

static int mydev_irq(rtdm_irq_t *handle)
{
    struct mydev_ctx *ctx = rtdm_irq_get_arg(handle, struct mydev_ctx);
    ctx->last_value = /* read device register */ 0;
    rtdm_event_signal(&ctx->event);          /* wake the RT reader */
    return RTDM_IRQ_HANDLED;
}

static int mydev_open(struct rtdm_fd *fd, int oflags)
{
    struct mydev_ctx *ctx = rtdm_fd_to_private(fd);
    rtdm_event_init(&ctx->event, 0);
    return rtdm_irq_request(&ctx->irq_handle, /* irq number */ 42,
                            mydev_irq, 0, "mydev", ctx);
}

static void mydev_close(struct rtdm_fd *fd)
{
    struct mydev_ctx *ctx = rtdm_fd_to_private(fd);
    rtdm_irq_free(&ctx->irq_handle);
    rtdm_event_destroy(&ctx->event);
}

static ssize_t mydev_read_rt(struct rtdm_fd *fd, void __user *buf, size_t size)
{
    struct mydev_ctx *ctx = rtdm_fd_to_private(fd);
    int ret = rtdm_event_wait(&ctx->event);   /* blocks in primary mode */
    if (ret)
        return ret;
    if (size < sizeof(ctx->last_value))
        return -EINVAL;
    ret = rtdm_safe_copy_to_user(fd, buf, &ctx->last_value, sizeof(ctx->last_value));
    return ret ? ret : sizeof(ctx->last_value);
}

static struct rtdm_driver mydrv = {
    .profile_info  = RTDM_PROFILE_INFO(mydev, RTDM_CLASS_EXPERIMENTAL, 0, 1),
    .device_flags  = RTDM_NAMED_DEVICE,
    .device_count  = 1,
    .context_size  = sizeof(struct mydev_ctx),
    .ops = { .open = mydev_open, .close = mydev_close, .read_rt = mydev_read_rt },
};

static struct rtdm_device mydev = { .driver = &mydrv, .label = "mydev%d" };

static int __init mydev_init(void) { return rtdm_dev_register(&mydev); }
static void __exit mydev_exit(void) { rtdm_dev_unregister(&mydev); }
module_init(mydev_init);
module_exit(mydev_exit);
MODULE_LICENSE("GPL");
```

Function signatures and structure fields change between Xenomai versions [Unverified for your target]. Consult the RTDM headers and the in-tree drivers of the exact release.

### Cross-Domain Communication

Real-time and non-real-time processes need to exchange data without forcing the RT side to block on Linux. Options:

| Mechanism | Description | RT-safe |
| --- | --- | --- |
| XDDP sockets | Datagram channel between an RT socket and a Linux device node `/dev/rtp<N>` | Yes (RT side) |
| IDDP sockets | Datagram IPC between two RT endpoints | Yes |
| BUFP sockets | Stream-style buffer IPC between RT endpoints | Yes |
| Shared memory + lock-free SPSC ring | Mapped memory with atomic indices | Yes (if the RT side never blocks or allocates) |
| Cobalt message queues / semaphores | Synchronization primitives | Yes |

**Example: XDDP Real-Time Side Sending to a Linux Reader**

```c
#include <rtdm/ipc.h>
#include <sys/socket.h>
#include <string.h>

int open_xddp(int port)
{
    int s = socket(AF_RTIPC, SOCK_DGRAM, IPCPROTO_XDDP);
    if (s < 0) return -1;

    size_t poolsz = 16384;                       /* kernel-side pool for this channel */
    setsockopt(s, SOL_XDDP, XDDP_POOLSZ, &poolsz, sizeof poolsz);

    struct sockaddr_ipc addr;
    memset(&addr, 0, sizeof addr);
    addr.sipc_family = AF_RTIPC;
    addr.sipc_port   = port;                     /* appears as /dev/rtp<port> */
    if (bind(s, (struct sockaddr *)&addr, sizeof addr) < 0) return -1;
    return s;
}

/* In the RT loop: sendto(s, &sample, sizeof sample, 0, NULL, 0);
   Linux side (any language): open("/dev/rtp7", O_RDONLY) then read(). */
```

### Xenomai 4: Dovetail and the EVL Core

**Design Goals**

- A smaller, simpler real-time core (EVL) with a tractable code footprint.
- Cleaner integration with the kernel through Dovetail, so that the core stays closer to mainline Linux.
- An **explicit API** (libevl) in place of glibc symbol wrapping. Applications call EVL services directly.
- Real-time elements implemented as ordinary kernel devices.

Dovetail inserts a high-priority execution stage into the main kernel, where a functionally independent software core runs, and the project documentation covers both Dovetail and EVL so that engineers can build a custom core on Dovetail. [xenomai](https://v4.xenomai.org/core/index.html)

**EVL Core Element Classes (main ones)** [Unverified: exact element list is version dependent]

| Element | Purpose |
| --- | --- |
| Thread | A regular Linux thread attached to the core, able to run out-of-band |
| Monitor-based objects | Mutexes, semaphores, event flags, built on a common monitor mechanism |
| Clock / timer | Time sources and timers, readable and programmable from out-of-band |
| Cross-buffer (xbuf) | Data channel between in-band and out-of-band threads |
| Proxy | Forwards out-of-band writes to an in-band file descriptor or output (for example logging to stdout) without relaxing |
| Observable | Publish/subscribe notification between threads |
| Memory heap | Shared real-time-safe memory allocation |
| Poll | Multiplexed waiting on EVL elements |

**Cobalt vs EVL**

| Aspect | Cobalt (Xenomai 3) | EVL (Xenomai 4) |
| --- | --- | --- |
| Interrupt layer | I-pipe, then Dovetail | Dovetail |
| API style | POSIX symbol wrapping, plus Alchemy | Explicit `evl_*` functions in libevl |
| Core size | Larger | Smaller (about 20 KLOC per the project) |
| Driver model | RTDM | Regular kernel devices with out-of-band operations |
| Legacy skins | Available (deprecated) | Not provided |
| Maturity / ecosystem | Long production history | Newer, smaller ecosystem [Inference] |

**Example: EVL Periodic Thread (illustrative)**

```c
#include <evl/evl.h>
#include <evl/thread.h>
#include <evl/clock.h>
#include <evl/mutex.h>
#include <sched.h>
#include <stdio.h>
#include <time.h>
#include <unistd.h>

#define NS_PER_SEC 1000000000L
#define PERIOD_NS  1000000L   /* 1 kHz */

static void control_step(void) { /* read inputs, compute, write outputs */ }

int main(void)
{
    struct evl_mutex lock;
    struct evl_sched_attrs attrs = { .sched_policy = SCHED_FIFO, .sched_priority = 80 };
    struct timespec next;

    /* Attach the calling Linux thread to the EVL core */
    int efd = evl_attach_self("rt-ctl:%d", getpid());
    if (efd < 0) { fprintf(stderr, "attach failed: %d\n", efd); return 1; }

    evl_set_schedattr(efd, &attrs);                       /* real-time priority */
    evl_create_mutex(&lock, EVL_CLOCK_MONOTONIC, 0, EVL_MUTEX_NORMAL, "ctl-lock");

    evl_read_clock(EVL_CLOCK_MONOTONIC, &next);
    for (;;) {
        next.tv_nsec += PERIOD_NS;
        if (next.tv_nsec >= NS_PER_SEC) { next.tv_nsec -= NS_PER_SEC; next.tv_sec++; }
        evl_sleep_until(EVL_CLOCK_MONOTONIC, &next);      /* out-of-band sleep */
        evl_lock_mutex(&lock);
        control_step();
        evl_unlock_mutex(&lock);
    }
}
```

Compile and link against libevl (for example `gcc -O2 rt_evl.c -o rt_evl -levl -lpthread`, with include and library paths from the libevl install). Function names and signatures are version dependent [Unverified]. Check the libevl headers of the release in use.

**EVL Tooling:** the `evl` command (for example `evl check` to verify kernel configuration, `evl ps` and `evl top` to inspect threads, `evl test` to run the test suite) and the `latmus` latency measurement tool [Unverified exact options per version].

### Building and Installing Xenomai 3

**Steps**

1. Choose a Linux kernel version supported by the Xenomai release and by the interrupt pipeline tree (I-pipe patch or Dovetail tree) for your architecture.
2. Obtain the kernel source with the pipeline layer, either a Dovetail-enabled kernel tree or a stock kernel plus the I-pipe patch.
3. Integrate the Cobalt core into the kernel source with `prepare-kernel.sh`.
4. Configure and build the kernel, then install it.
5. Build and install the Xenomai userland.
6. Set boot parameters and group access, reboot, and validate.

```bash
# 1. Sources (branch and tag names change with releases; adapt)
git clone https://source.denx.de/Xenomai/xenomai.git
git clone <dovetail-enabled-kernel-repo> linux-dovetail      # or kernel.org + I-pipe patch
cd linux-dovetail && git checkout <supported-branch>

# 2. Add the Cobalt core to the kernel tree
../xenomai/scripts/prepare-kernel.sh --arch=x86_64 --linux=. --verbose
# (for I-pipe kernels also pass --ipipe=<patch file>)

# 3. Configure
cp /boot/config-"$(uname -r)" .config
make olddefconfig
scripts/config --enable DOVETAIL --enable XENOMAI           # names may vary by version
scripts/config --disable CPU_FREQ --disable CPU_IDLE        # limit power-management jitter
scripts/config --disable DEBUG_INFO_BTF
scripts/config --enable  XENO_OPT_WATCHDOG
scripts/config --disable XENO_OPT_DEBUG                     # no debug options in production
make olddefconfig
make -j"$(nproc)" bindeb-pkg   # or: make -j$(nproc) && sudo make modules_install install

# 4. Userland
cd ../xenomai
./scripts/bootstrap
./configure --with-core=cobalt --enable-smp --enable-pshared \
            --prefix=/usr/xenomai
make -j"$(nproc)" && sudo make install
```

**Boot Parameters**



```
GRUB_CMDLINE_LINUX="isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3 irqaffinity=0,1 \
xenomai.allowed_group=<gid> xenomai.supported_cpus=0xC \
processor.max_cstate=1 intel_idle.max_cstate=0 nmi_watchdog=0"
```

| Parameter | Effect |
| --- | --- |
| `isolcpus`, `nohz_full`, `rcu_nocbs`, `irqaffinity` | Reserve cores for real-time work and move Linux housekeeping elsewhere |
| `xenomai.allowed_group=<gid>` | Group whose members may use Xenomai services without root |
| `xenomai.supported_cpus=<mask>` | Restricts the real-time core to a CPU mask |
| C-state limits | Remove wake-up latency from deep idle states (costs power) |

**Verification**

```bash
dmesg | grep -i -E 'xenomai|dovetail|i-pipe'     # core registration messages
cat /proc/xenomai/version
/usr/xenomai/bin/xeno-config --info
ls /dev/rtdm /dev/rtp* 2>/dev/null
```

### Writing Applications

**Rules for the Real-Time Path**

| Rule | Reason |
| --- | --- |
| `mlockall(MCL_CURRENT | MCL_FUTURE)` at startup | Avoids page-fault-induced mode switches |
| Pre-fault stacks, pre-allocate heap | `malloc` can enter the kernel (`brk`, `mmap`) and relax |
| No `printf`, file I/O, `fork`, or Linux-only syscalls in the loop | Each forces a relax and unbounded latency |
| Use Cobalt synchronization objects only | Linux futex-based primitives live in the in-band domain |
| Link every RT module with `xeno-config` flags | Required for symbol wrapping |
| Exchange data via XDDP or lock-free rings | RT side never blocks on non-RT code |
| Pin RT threads to isolated CPUs | Avoids interference and migration |
| Watch `SIGDEBUG` and `/proc/xenomai/sched/stat` during development | Finds accidental mode switches |

**Example: POSIX Periodic Thread (Cobalt)**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000L
#define PERIOD_NS    1000000L        /* 1 kHz */
#define RT_PRIO      80
#define RT_CPU       3
#define STACK_BYTES  (256 * 1024)

static void control_step(void) { /* read inputs, compute, write outputs */ }

static void prefault_stack(void)
{
    volatile unsigned char buf[STACK_BYTES];
    memset((void *)buf, 0, sizeof buf);
}

static void *rt_thread(void *arg)
{
    struct timespec next, now;
    (void)arg;

    pthread_setmode_np(0, PTHREAD_WARNSW, NULL);   /* SIGDEBUG on involuntary relax */
    prefault_stack();

    clock_gettime(CLOCK_MONOTONIC, &next);
    for (;;) {
        next.tv_nsec += PERIOD_NS;
        while (next.tv_nsec >= NSEC_PER_SEC) { next.tv_nsec -= NSEC_PER_SEC; next.tv_sec++; }

        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        clock_gettime(CLOCK_MONOTONIC, &now);
        /* record (now - next) in a pre-allocated buffer; do not print here */
        control_step();
    }
    return NULL;
}

int main(void)
{
    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIO };
    cpu_set_t cpus;
    pthread_t th;

    if (mlockall(MCL_CURRENT | MCL_FUTURE)) { perror("mlockall"); return 1; }

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    CPU_ZERO(&cpus); CPU_SET(RT_CPU, &cpus);
    pthread_attr_setaffinity_np(&attr, sizeof cpus, &cpus);

    int rc = pthread_create(&th, &attr, rt_thread, NULL);   /* Cobalt thread, primary mode */
    if (rc) { fprintf(stderr, "pthread_create: %s\n", strerror(rc)); return 1; }
    pthread_join(th, NULL);
    return 0;
}
```

```bash
XENO=/usr/xenomai/bin/xeno-config
gcc -O2 $($XENO --posix --cflags) rt_posix.c -o rt_posix $($XENO --posix --ldflags)
```

**Example: Alchemy Periodic Task**

```c
#include <alchemy/task.h>
#include <alchemy/timer.h>
#include <errno.h>
#include <sys/mman.h>
#include <stdio.h>

#define PERIOD_NS 1000000ULL

static RT_TASK ctl_task;

static void control_step(void) { /* real-time work */ }

static void ctl_entry(void *arg)
{
    unsigned long overruns;
    (void)arg;
    rt_task_set_periodic(NULL, TM_NOW, PERIOD_NS);
    for (;;) {
        int err = rt_task_wait_period(&overruns);
        if (err == -ETIMEDOUT) { /* count overruns in a pre-allocated variable */ }
        else if (err) break;
        control_step();
    }
}

int main(void)
{
    mlockall(MCL_CURRENT | MCL_FUTURE);
    rt_task_create(&ctl_task, "ctl", 0, 80, T_JOINABLE);   /* stack 0 = default, prio 80 */
    rt_task_start(&ctl_task, ctl_entry, NULL);
    rt_task_join(&ctl_task);
    return 0;
}
```

```bash
gcc -O2 $($XENO --alchemy --cflags) rt_alchemy.c -o rt_alchemy $($XENO --alchemy --ldflags)
```

### System Tuning

| Area | Action | Rationale |
| --- | --- | --- |
| Firmware | Disable deep C-states, SMT where feasible, turbo and frequency scaling, vendor "power saving" features | Removes hardware-level jitter |
| SMIs | Measure with the latency tools. Choose boards whose firmware does not steal CPU time | The pipeline cannot hide System Management Interrupts |
| Kernel config | Disable CPU frequency scaling and CPU idle drivers, and debug options (lockdep, KASAN) | They can inject long hard-IRQ-off regions |
| CPU isolation | `isolcpus`, `nohz_full`, `rcu_nocbs`, IRQ affinity to housekeeping cores | Keeps Linux noise off RT cores |
| Memory | `mlockall`, no swap, disable THP compaction stalls (`transparent_hugepage=never`) | Prevents page-fault latency |
| Drivers | Audit in-band drivers for long `hard_local_irq_disable()` sections (GPU, Wi-Fi, USB, proprietary modules) | They set $L_{pipe}$ |
| Timer calibration | Run the `autotune` calibration where applicable | Compensates timer programming overhead |
| Cache and bandwidth | Cache partitioning (for example Intel RDT/CAT) where available | Limits cross-core interference |

### Measurement and Debugging

**Tools**

| Tool | Purpose |
| --- | --- |
| `latency` | Xenomai's timer latency test (user task, kernel task, or timer IRQ handler modes) |
| `dohell` | Load generator script for stress while measuring latency |
| `xeno-test` | Wrapper that runs load plus latency measurement |
| `switchtest`, `smokey` | Context-switch stress and functional test suite |
| `clocktest` | Clock consistency and drift test |
| `/proc/xenomai/*` | Runtime state: threads, scheduling statistics, IRQs, timers, version |
| ftrace / LTTng (with pipeline-aware tracing where available) | Locating latency sources [Unverified: tracing support varies by version] |

**Example: Latency Test Under Load**

```bash
# Terminal 1: generate load (CPU, I/O, network, memory)
sudo /usr/xenomai/bin/dohell -m /tmp 3600 &

# Terminal 2: measure user-space task latency, 100 us sampling period
sudo /usr/xenomai/bin/latency -t 0 -p 100 -T 3600 -h -s
```

**Output** (illustrative format; values are not a benchmark)



```
== Sampling period: 100 us
== Test mode: periodic user-mode task
== All results in microseconds
warming up...
RTT|  00:00:01  (periodic user-mode task, 100 us period, priority 99)
RTH|----lat min|----lat avg|----lat max|-overrun|---msw|---lat best|--lat worst
RTD|      1.100|      2.400|     11.800|       0|     0|      1.100|     11.800
```

Check that `overrun` and `msw` (mode switches) stay at 0. The **maximum** latency is the number that matters for sizing, not the average.

**Inspecting Threads**

```bash
cat /proc/xenomai/sched/stat      # CSW / MSW / XSC / PF counters per thread
cat /proc/xenomai/sched/threads   # scheduling state and priorities
cat /proc/xenomai/irq             # IRQ counts handled by the core
```

**Debugging Workflow**

1. Run `latency` under load to establish a worst-case baseline on the target hardware.
2. If the maximum is high with no mode switches, suspect hardware or firmware (SMI, C-states, thermal), then audit in-band drivers for long hard-IRQ-off regions.
3. If `MSW` or `PF` counters grow on an RT thread, find the offending call with `SIGDEBUG` backtraces.
4. Re-test after every change in kernel, firmware, drivers, or workload, and run long enough to capture rare events (hours to days is common practice).

**Example: Machine-Readable Acceptance Criteria**

```json
{
  "kernel": "dual-kernel (Cobalt/Dovetail)",
  "test": "latency -t 0 -p 100 -T 86400",
  "load": ["dohell 86400", "network and storage stress"],
  "pass": { "max_latency_us": 50, "overruns": 0, "mode_switches": 0 },
  "notes": "Thresholds are project-specific design choices, not Xenomai guarantees"
}
```

### Integration in Robotics and Automation

**Architecture Pattern**

- **Out-of-band domain:** servo loop, fieldbus cycle, safety-relevant timing, and state estimation, written against libcobalt, Alchemy, or libevl, on isolated cores.
- **In-band domain:** perception, planning, ROS 2, UI, logging, and networking on housekeeping cores.
- **Boundary:** XDDP or EVL cross-buffers, or lock-free shared-memory rings. The RT side never blocks on the non-RT side.

| Area | Notes |
| --- | --- |
| Fieldbus: EtherCAT | Masters such as IgH EtherCAT Master (RTDM interface option) or SOEM (raw sockets) are used with RT-capable Ethernet drivers [Unverified: build options and driver support vary by version] |
| Real-time Ethernet | RTnet provides a real-time UDP/IP stack with RTDM NIC drivers, avoiding the in-band network stack |
| CAN | `rtcan` RTDM driver for bounded-latency CAN I/O |
| Motion / CNC | Several open-source control frameworks historically supported Xenomai targets [Unverified for current releases] |
| ROS 2 | Large ROS 2 and DDS binaries rarely link cleanly with symbol wrapping. The usual pattern is a small Cobalt (or EVL) control process bridged to ROS 2 nodes over XDDP or shared memory [Inference] |
| Containers | Real-time core device nodes (for example `/dev/rtdm`, `/dev/rtp*`, shared heap devices; `/dev/evl/*` for EVL) must be exposed to the container, and the userland must match the host core version [Unverified exact device list per version] |
| Virtualization | A guest running a dual kernel sees latencies bounded below by the host's latency plus virtualization overhead. Static-partitioning hypervisors or a dedicated MCU are alternatives for stricter isolation |

### Dual Kernel vs PREEMPT_RT

PREEMPT_RT is the single-kernel approach: the Linux kernel itself is made almost entirely preemptible through sleeping spinlocks, threaded interrupt handlers, and priority-inheriting locks, and it has been part of mainline Linux since 6.12.

| Aspect | Dual kernel (Xenomai Cobalt/EVL) | PREEMPT_RT |
| --- | --- | --- |
| Real-time guarantee source | Separate core, isolated from Linux code paths | Latency of the whole Linux kernel |
| Typical worst-case latency (tuned) | Often lowest and tightest [Unverified; hardware dependent] | Slightly higher, depends on driver quality |
| Mainline status | Out-of-tree (Dovetail + core patches) | Mainline since 6.12 |
| Kernel version flexibility | Tied to supported pipeline branches | Follows mainline and distributions |
| Driver model | RTDM / EVL out-of-band drivers needed for RT I/O | Standard Linux drivers usable, subject to audit |
| API | POSIX wrappers, Alchemy, or `evl_*` | Standard POSIX and Linux APIs |
| Tooling and ecosystem | Dedicated tools, smaller community | Standard Linux tooling and containers |
| Failure mode | Accidental relax silently loses RT guarantees | Long non-preemptible driver sections raise latency |
| Maintenance burden | Higher (patch sets, ports, RTDM drivers) | Lower |

**Guidance** [Inference]

- Prefer **PREEMPT_RT** when control periods are around 250 µs or longer, mainline kernels and distribution support matter, and drivers are mainstream.
- Consider a **dual kernel** when latency and jitter budgets are in the tens of µs, when in-band driver behavior cannot be fully trusted, or when time isolation between real-time and general-purpose workloads is a hard requirement.
- For sub-10 µs jitter or safety-certified functions, a microcontroller, FPGA, or certified RTOS is the usual complement.

### Pitfalls and Design Rules

- **Silent loss of real-time:** a single Linux syscall in the loop relaxes the thread. Detect with `SIGDEBUG` and `/proc/xenomai/sched/stat` during development.
- **Symbol-wrapping gaps:** libraries linked without the Xenomai flags call glibc functions that bypass Cobalt. Audit shared libraries on the RT path.
- **Non-RTDM drivers:** using standard drivers for real-time I/O forces in-band execution. Use RTDM drivers or EVL out-of-band-capable drivers.
- **Hard-IRQ-off regions:** proprietary or poorly written in-band drivers (GPU, Wi-Fi, USB) can still raise $L_{pipe}$. Test with the target hardware attached and busy.
- **Starvation:** a real-time thread that never blocks can starve Linux, causing watchdog events and, in the worst case, an unresponsive system. Keep the Xenomai watchdog enabled and pin runaway-prone work to isolated cores.
- **Priority layout:** avoid assigning application threads the maximum priority if core-internal threads need to preempt them [Inference]. Keep a documented priority map.
- **Debug options:** the Xenomai debug options and kernel debug features (lockdep, KASAN, tracing) add large latency. Use them for development and disable them for latency qualification.
- **Version coupling:** kernel upgrades require a matching pipeline branch and core release. Plan for this in the maintenance schedule.
- **Safety certification:** neither Xenomai nor PREEMPT_RT is safety-certified by itself. Safety arguments require system-level analysis and, typically, a certified partition or separate safety controller.
- **Behavior varies:** results depend on kernel and Xenomai version, CPU, firmware, drivers, and load. Treat any published latency as a hypothesis to validate on your own hardware.

**Conclusion**

Xenomai implements the dual kernel approach by placing a small real-time core on a high-priority interrupt pipeline stage, with Linux running as the lowest-priority domain. Cobalt (Xenomai 3) offers POSIX and Alchemy APIs with symbol wrapping, and EVL (Xenomai 4) offers an explicit, smaller core on Dovetail. The design isolates real-time threads from Linux's non-preemptible regions, so worst-case latency is set mainly by hardware, firmware, and hard-IRQ-off sections in in-band code. The trade-offs are out-of-tree maintenance, kernel version coupling, and the discipline of staying in primary mode with RTDM or EVL-capable drivers. A production deployment combines the dual kernel with CPU isolation, firmware tuning, RT-safe application design, mode-switch monitoring, and long-duration latency validation under realistic load.

**Related Topics**

- Dovetail internals: IRQ pipeline, stall bits, alternate scheduling, and out-of-band stage design
- EVL core deep dive: element classes, libevl API, out-of-band networking, and tracing
- RTDM driver development: IRQ handling, `udd` user-space drivers, and DMA in real-time context
- RTnet and real-time Ethernet: TSN, PTP, and hardware timestamping
- EtherCAT master architectures with Xenomai and distributed clocks
- Common Xenomai Platform (CXP) and migration paths between Xenomai 3 and Xenomai 4
- Mixed-criticality designs: Xenomai vs static partitioning hypervisors (Jailhouse, ACRN) and heterogeneous AMP with remoteproc/RPMsg
- ROS 2 and `ros2_control` bridging patterns to a dual kernel control process
- Cache partitioning and memory-bandwidth isolation (Intel RDT/CAT, Arm MPAM)
- Functional safety considerations for Linux-based real-time systems (IEC 61508, ISO 13849)