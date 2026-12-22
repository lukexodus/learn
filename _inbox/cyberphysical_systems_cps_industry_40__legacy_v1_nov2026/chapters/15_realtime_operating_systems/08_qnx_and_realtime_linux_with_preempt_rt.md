## QNX and Real-Time Linux with PREEMPT RT


QNX and Linux with the PREEMPT_RT patch set (now part of the mainline kernel) are the two main POSIX-style approaches to real-time computing on application-class processors. QNX is a commercial microkernel RTOS in which drivers, file systems, and network stacks run as protected user-space processes. PREEMPT_RT turns the Linux kernel into a fully preemptible, priority-aware kernel, so that real-time threads can share a machine with the rich Linux ecosystem. In Cyber-Physical Systems (CPS) and Industry 4.0, both appear in machine controllers, robot controllers, soft-PLC runtimes, industrial edge computers, and automotive or medical platforms where a POSIX environment and hard timing requirements must coexist.

**Key Points**

- Both offer POSIX threads, fixed-priority real-time scheduling (`SCHED_FIFO`, `SCHED_RR`), and mutexes with priority inheritance. Priority inheritance temporarily raises a lock holder's priority to that of the highest-priority task waiting for the lock, which bounds priority inversion.
- QNX gets determinism and fault isolation from its architecture (a small microkernel plus user-space services), and PREEMPT_RT gets it by making almost all kernel code preemptible.
- A PREEMPT_RT system's real-time quality depends heavily on hardware, drivers, kernel configuration, and system tuning, and no worst-case latency is formally guaranteed. QNX offers certified variants for safety-critical use.
- Linux brings a huge driver and software ecosystem under the GPL, whereas QNX is proprietary and commercially licensed and supported.
- Latency must always be measured on the target hardware under realistic load.

### Hard vs. Soft Real-Time, Latency, and Jitter

A **hard real-time** system must meet every deadline, since a miss is a failure (for example, a servo loop or safety interlock). A **soft real-time** system tolerates occasional misses with degraded quality (for example, video streaming). **Latency** is the delay between an event (a timer expiry or an interrupt) and the start of the code that handles it, and **jitter** is the variation of that delay.

A useful decomposition of wake-up latency for a periodic thread is:

$$L_{max} = L_{hw} + L_{irq} + L_{sched} + L_{cs}$$

where $L_{hw}$ is delay from hardware and firmware (for example, system management interrupts, bus contention), $L_{irq}$ is interrupt delivery and handling, $L_{sched}$ is the delay until the scheduler can switch (preemption-disabled sections, locks), and $L_{cs}$ is the context-switch cost. Jitter is $J = L_{max} - L_{min}$.

The measured worst-case wake-up latency feeds schedulability analysis as release jitter $J_i$. For fixed-priority tasks:

$$R_i = J_i + w_i, \qquad w_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{w_i + J_j}{T_j} \right\rceil C_j$$

where $C_i$ is the worst-case execution time, $T_j$ the period, $B_i$ the blocking time from lower-priority tasks, and $hp(i)$ the set of higher-priority tasks.

### Architectural Contrast

(svg_diagram) Microkernel vs. preemptible monolithic kernel:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="sans-serif" font-size="11">
<rect width="760" height="340" fill="#ffffff" />
<text x="380" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">QNX Microkernel vs. Linux PREEMPT_RT (svg_diagram)</text>
<text x="192" y="44" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">QNX OS (microkernel)</text>
<rect x="26" y="54" width="332" height="150" fill="#fcefd6" stroke="#f0ad4e" stroke-width="2" />
<text x="192" y="72" text-anchor="middle" fill="#8a6d3b">User space: memory-protected processes</text>
<rect x="34" y="82" width="150" height="38" fill="#ffffff" stroke="#f0ad4e" stroke-width="1.5" />
<text x="109" y="105" text-anchor="middle" fill="#222222">Control app</text>
<rect x="200" y="82" width="150" height="38" fill="#ffffff" stroke="#f0ad4e" stroke-width="1.5" />
<text x="275" y="105" text-anchor="middle" fill="#222222">Resource manager (fs)</text>
<rect x="34" y="134" width="150" height="38" fill="#ffffff" stroke="#f0ad4e" stroke-width="1.5" />
<text x="109" y="157" text-anchor="middle" fill="#222222">Network stack</text>
<rect x="200" y="134" width="150" height="38" fill="#ffffff" stroke="#f0ad4e" stroke-width="1.5" />
<text x="275" y="157" text-anchor="middle" fill="#222222">Device driver</text>
<text x="192" y="193" text-anchor="middle" fill="#8a6d3b">synchronous message passing (MsgSend / MsgReceive)</text>
<rect x="26" y="214" width="332" height="58" fill="#f0ad4e" stroke="#c98a2a" stroke-width="2" />
<text x="192" y="248" text-anchor="middle" fill="#222222">Microkernel: scheduling, IPC, interrupts, timers</text>
<rect x="26" y="284" width="332" height="30" fill="#dddddd" stroke="#999999" stroke-width="1.5" />
<text x="192" y="304" text-anchor="middle" fill="#222222">Hardware</text>
<text x="568" y="44" text-anchor="middle" font-size="12" font-weight="bold" fill="#222222">Linux PREEMPT_RT (preemptible monolithic)</text>
<rect x="402" y="54" width="332" height="70" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="568" y="70" text-anchor="middle" fill="#31559a">User space</text>
<rect x="410" y="78" width="150" height="38" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="485" y="101" text-anchor="middle" fill="#222222">RT control thread</text>
<rect x="572" y="78" width="150" height="38" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="647" y="101" text-anchor="middle" fill="#222222">Non-RT apps</text>
<rect x="402" y="134" width="332" height="138" fill="#dbe7fb" stroke="#5b8def" stroke-width="2" />
<text x="568" y="150" text-anchor="middle" fill="#31559a">Kernel space: preemptible, spinlocks become sleeping locks</text>
<rect x="410" y="160" width="96" height="34" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="458" y="181" text-anchor="middle" fill="#222222">Drivers</text>
<rect x="514" y="160" width="104" height="34" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="566" y="181" text-anchor="middle" fill="#222222">FS + network</text>
<rect x="626" y="160" width="100" height="34" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="676" y="181" text-anchor="middle" fill="#222222">IRQ threads</text>
<rect x="410" y="208" width="160" height="34" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="490" y="229" text-anchor="middle" fill="#222222">Scheduler (FIFO/RR/DL)</text>
<rect x="578" y="208" width="148" height="34" fill="#ffffff" stroke="#5b8def" stroke-width="1.5" />
<text x="652" y="229" text-anchor="middle" fill="#222222">rt_mutex + PI futex</text>
<rect x="402" y="284" width="332" height="30" fill="#dddddd" stroke="#999999" stroke-width="1.5" />
<text x="568" y="304" text-anchor="middle" fill="#222222">Hardware</text>
<text x="380" y="332" text-anchor="middle" fill="#a94442">A crashed QNX driver is a restartable process; a faulty Linux driver runs inside the kernel</text>
</svg>

### QNX

**Overview.** QNX is developed by BlackBerry's QNX business unit. The QNX Software Development Platform (SDP) 8.0 and its QNX OS 8.0 are the current generation, described as the fifth-generation architecture that keeps the POSIX API so that Linux developers are productive quickly. The SDP adds support for Visual Studio Code alongside the Eclipse-based Momentics IDE, includes over 200 Unix command-line utilities, offers cloud-enabled development, and is designed to support emerging CPU architectures such as RISC-V. The OS targets Armv8, Armv9, and x86-64 platforms and is delivered through the QNX Software Center. Release notes show QNX SDP 8.0 receiving product updates (8.0.1 to 8.0.3) as of January 2026, and QNX OS 8.0 images exist for Amazon Web Services and Microsoft Azure. The previous generation, SDP 7.1, remains in use in many products. Check the QNX documentation for the current release and support status. [BlackBerry’s QNX SDP 8.0 for automotive and IoT Systems +2](https://www.electronicspecifier.com/news/latest/blackberry-s-qnx-sdp-8-0-for-automotive-and-iot-systems/)

**Safety variants.** QNX has introduced QNX OS for Safety (QOS) 8.0, a safety-certified platform built on the SDP 8.0 microkernel, aimed at automotive, industrial automation, robotics, medical, and defense systems. The scope of any certification (standard, integrity level, version, hardware, configuration) is specific, so confirm it with the vendor for your exact product. [nasdaq](https://www.nasdaq.com/articles/blackberrys-qnx-launches-qos-80-boost-secure-system-development)

#### Microkernel Architecture

The QNX microkernel (running inside the `procnto` process together with the process manager) implements only a small set of services:

- Thread scheduling and synchronization (mutexes, condition variables, semaphores).
- Inter-process communication: synchronous message passing, pulses, and signals.
- Interrupt redirection to user-space handlers.
- Timers and clocks.
- The process and memory manager, with virtual memory and a pathname space.

Everything else runs in user space as ordinary, memory-protected processes: device drivers, file systems, the network stack, and graphics. A fault in a driver kills that process, and a supervisor (a "high-availability manager" pattern) can restart it, whereas a Linux driver fault can corrupt or crash the entire kernel.

**Resource managers** are user-space servers that register a name in the pathname space (for example `/dev/ser1`) and handle `open`, `read`, `write`, and `devctl` calls arriving as messages. Applications use plain POSIX calls and are unaware of whether the target is a driver, a file system, or an application service.

#### Message Passing and Priority Inheritance

QNX's native IPC is *synchronous message passing*. A client calls `MsgSend()`, which blocks until the server calls `MsgReply()`. A server thread blocks in `MsgReceive()` on a *channel* (`ChannelCreate`), and clients attach through *connections* (`ConnectAttach`, or `name_open` for named services).

```mermaid
sequenceDiagram
    participant C as Client (priority 60)
    participant K as Microkernel
    participant S as Server (priority 20)
    C->>K: MsgSend(coid, request, reply)
    Note over C: Blocked (SEND, then REPLY state)
    K->>S: MsgReceive returns rcvid and request
    Note over S: Serves the request at the client priority 60
    S->>K: MsgReply(rcvid, status, reply)
    K->>C: MsgSend returns with status
```

Key properties:

- **Priority inheritance through messages.** A server thread that receives a message runs at the priority of the sending thread (if higher than its own) while it processes the request, so a low-priority server cannot hold up a high-priority client behind medium-priority work. The behavior can be changed with channel flags such as a fixed server priority, so check the documentation of your release.
- **Pulses** are small, fixed-size, non-blocking messages used for event notification (for example, from timers or interrupt handlers) and carry a code and a value.
- **Thread states** such as `SEND`, `REPLY`, and `RECEIVE` blocked are visible with tools like `pidin`, which helps diagnose IPC-related stalls.

#### Scheduling, Interrupts, and Time

- **Scheduling policies:** `SCHED_FIFO`, `SCHED_RR`, `SCHED_SPORADIC` (budgeted execution for bounding high-priority CPU use), and `SCHED_OTHER`. Priorities run from 0 (idle) to 255, and *a larger number means a higher priority*. Unprivileged processes are typically limited to a lower maximum priority than privileged ones.
- **Multicore:** symmetric multiprocessing, with thread affinity (run masks) to pin threads to cores. Some QNX versions offer an Adaptive Partitioning Scheduler that guarantees CPU-time budgets to groups of threads, and its availability depends on the release [Unverified for 8.0], so check the documentation.
- **Interrupts:** a handler can be a short ISR (`InterruptAttach`) or, preferably, an interrupt service thread (`InterruptAttachEvent`), which delivers an event to a normal thread that runs at its own scheduling priority. This keeps interrupt-masked time minimal.
- **Timers:** POSIX timers (`timer_create`) with pulse, signal, or thread notification, and `ClockPeriod()` to tune the system clock resolution.
- **Mutexes:** POSIX mutexes with `PTHREAD_PRIO_INHERIT` or `PTHREAD_PRIO_PROTECT` (priority ceiling).

**Tooling.** The `qcc` compiler driver (cross-compiling per target variant), Momentics IDE or VS Code, the System Profiler with `tracelogger` for kernel-event tracing, `pidin` (process and thread listing), `hogs` (CPU consumers), `slog2info` (system logs), and `on` (run a program at a given priority or on a given node).

#### Example: 1 kHz Control Loop with Timer Pulses

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <sys/neutrino.h>
#include <sys/siginfo.h>

#define PULSE_CODE_TICK (_PULSE_CODE_MINAVAIL + 1)
#define CTRL_PRIO       50
#define PERIOD_NS       1000000L          /* 1 ms */

extern void control_step(void);

int main(void)
{
    /* Run this thread under fixed-priority FIFO scheduling. */
    struct sched_param sp = { .sched_priority = CTRL_PRIO };
    int rc = pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp);
    if (rc != EOK) {
        fprintf(stderr, "pthread_setschedparam: %s\n", strerror(rc));
        return EXIT_FAILURE;
    }

    /* A channel receives the timer pulses through a self-connection. */
    int chid = ChannelCreate(0);
    if (chid == -1) { perror("ChannelCreate"); return EXIT_FAILURE; }
    int coid = ConnectAttach(0, 0, chid, _NTO_SIDE_CHANNEL, 0);
    if (coid == -1) { perror("ConnectAttach"); return EXIT_FAILURE; }

    struct sigevent ev;
    SIGEV_PULSE_INIT(&ev, coid, SIGEV_PULSE_PRIO_INHERIT, PULSE_CODE_TICK, 0);

    timer_t timer;
    if (timer_create(CLOCK_MONOTONIC, &ev, &timer) == -1) {
        perror("timer_create");
        return EXIT_FAILURE;
    }
    struct itimerspec its = {
        .it_value    = { .tv_sec = 0, .tv_nsec = PERIOD_NS },
        .it_interval = { .tv_sec = 0, .tv_nsec = PERIOD_NS },
    };
    if (timer_settime(timer, 0, &its, NULL) == -1) {
        perror("timer_settime");
        return EXIT_FAILURE;
    }

    for (;;) {
        struct _pulse pulse;
        int rcvid = MsgReceive(chid, &pulse, sizeof(pulse), NULL);
        if (rcvid == 0 && pulse.code == PULSE_CODE_TICK) {
            control_step();               /* runs once per period */
        }
    }
}
```

Build for a 64-bit Arm target (use the target variant of your SDK, for example `gcc_ntox86_64` for x86-64):



```
qcc -Vgcc_ntoaarch64le -o ctrl ctrl.c
```

**Output** (expected behavior). `control_step()` runs once per millisecond. For sub-millisecond or tick-sensitive periods, tune the clock with `ClockPeriod()` and verify actual period and jitter with the System Profiler.

#### Example: Message-Passing Service with a Named Channel

```c
/* server.c */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <errno.h>
#include <sys/neutrino.h>
#include <sys/dispatch.h>

#define MSG_SET 1
#define MSG_GET 2

typedef struct { uint16_t type; int32_t value; } req_t;
typedef struct { int32_t value; } rep_t;

int main(void)
{
    static int32_t setpoint;

    name_attach_t *att = name_attach(NULL, "ctrl_svc", 0);   /* named channel */
    if (att == NULL) { perror("name_attach"); return EXIT_FAILURE; }

    for (;;) {
        req_t req;
        rep_t rep = { 0 };
        int rcvid = MsgReceive(att->chid, &req, sizeof(req), NULL);
        if (rcvid == -1) { perror("MsgReceive"); continue; }
        if (rcvid == 0)  { continue; }              /* pulse (e.g., client death) */

        switch (req.type) {
        case MSG_SET: setpoint = req.value;  rep.value = setpoint; break;
        case MSG_GET:                        rep.value = setpoint; break;
        default:      MsgError(rcvid, ENOSYS); continue;
        }
        MsgReply(rcvid, EOK, &rep, sizeof(rep));
    }
}
```

```c
/* client.c */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <sys/neutrino.h>
#include <sys/dispatch.h>

typedef struct { uint16_t type; int32_t value; } req_t;
typedef struct { int32_t value; } rep_t;

int main(void)
{
    int coid = name_open("ctrl_svc", 0);
    if (coid == -1) { perror("name_open"); return EXIT_FAILURE; }

    req_t req = { .type = 1 /* MSG_SET */, .value = 1200 };
    rep_t rep;
    if (MsgSend(coid, &req, sizeof(req), &rep, sizeof(rep)) == -1) {
        perror("MsgSend");
        return EXIT_FAILURE;
    }
    printf("setpoint is now %d\n", (int)rep.value);
    name_close(coid);
    return EXIT_SUCCESS;
}
```

**Output** (expected behavior): `setpoint is now 1200`. While the server handles the request, it runs at the client's priority if that is higher than the server's own.

**Common QNX pitfalls**

- Priorities in a large system are a shared resource, so plan a system-wide priority map for drivers, services, and applications.
- A server that never calls `MsgReply` leaves clients blocked forever, so use timeouts (`TimerTimeout`) for clients that must not hang.
- Running everything at very high priority starves system services such as drivers, which also run as threads.
- Message sizes and copy costs matter at high rates, so prefer shared memory for bulk data and messages for control.

### Real-Time Linux with PREEMPT_RT

**Overview and status.** PREEMPT_RT began as an out-of-tree patch set and was developed for roughly twenty years. Linus Torvalds merged the enablement in September 2024 (the tag is sched-rt-2024-09-17), allowing PREEMPT_RT to be selected on ARM64, RISC-V, and x86 (32-bit and 64-bit). The feature shipped with Linux 6.12. Support on other architectures depends on whether they set the `ARCH_SUPPORTS_RT` option in the kernel, so check your target's kernel source. Distributions also continue to ship dedicated real-time kernel packages, so you do not necessarily have to build your own. [arm](https://us-west-2b-production.gl-awslz.arm.com/linux-arm/linux-dm/-/commit/baeb9a7d8b60b021d907127509c44507539c15e5)[gamingonlinux](https://www.gamingonlinux.com/2024/11/linux-kernel-6-12-is-out-now-with-real-time-capabilities-more-gaming-handheld-support/page=1/)

#### What PREEMPT_RT Changes

| Mechanism | Standard Linux kernel | With PREEMPT_RT |
| --- | --- | --- |
| Kernel preemption | Many non-preemptible sections | Almost all kernel code is preemptible |
| `spinlock_t`, `rwlock_t` | Busy-waiting locks, preemption disabled | Sleeping locks built on `rt_mutex`, with priority inheritance |
| `raw_spinlock_t` | Busy-waiting | Still busy-waiting, used only for the lowest-level, very short critical sections (scheduler, interrupt controllers) |
| Hard interrupt handlers | Run in interrupt context | Most handlers are *threaded* (kernel threads named `irq/<n>-<name>`, default priority 50 under `SCHED_FIFO`), so they are schedulable and preemptible |
| Soft interrupts (softirqs) | Run on interrupt exit or in `ksoftirqd` | Run in the context of the thread that raised them (or in kernel threads), so they are preemptible |
| Timers | High-resolution timers available | Hrtimers expire in dedicated contexts, with timer wheel work moved to threads |
| `printk` / console | Can block with interrupts disabled | Non-blocking (atomic) console support, which was the final prerequisite for the mainline merge |
| User-space mutexes | `PTHREAD_PRIO_INHERIT` through PI futexes | Same, backed by kernel `rt_mutex` |

**Scheduler classes.**

- `SCHED_FIFO` and `SCHED_RR` use priorities 1 to 99, and *a larger number means a higher priority*.
- `SCHED_DEADLINE` implements Earliest Deadline First with a Constant Bandwidth Server. Each task declares *runtime*, *deadline*, and *period* through `sched_setattr()`, and the kernel performs admission control. It has priority over the FIFO and RR classes.
- **RT throttling:** by default, real-time threads may use at most 95% of CPU time per second (`/proc/sys/kernel/sched_rt_runtime_us` and `sched_rt_period_us`). It guards against a runaway real-time thread locking up the machine, and disabling it (`-1`) should be done deliberately and with a watchdog.

**Priority inheritance.** `rt_mutex` implements the Priority Inheritance Protocol in the kernel, including transitive chains and deadlock detection. User-space mutexes created with `PTHREAD_PRIO_INHERIT` use PI futexes. Mutexes without this attribute (the default) do *not* inherit priority, which is a classic source of priority inversion in Linux applications.

#### Obtaining a PREEMPT_RT Kernel

- **Distribution packages:** options include Debian's real-time kernel image (for example `linux-image-rt-amd64`), Ubuntu Pro's real-time kernel, Red Hat Enterprise Linux for Real Time (`kernel-rt`), and SUSE's real-time offering. Package names and availability vary by release.
- **Yocto / embedded Linux builds:** select a real-time kernel recipe (for example `linux-yocto-rt`), set via `PREFERRED_PROVIDER_virtual/kernel`.
- **Custom build:** use a mainline kernel from 6.12 onward (or an older release plus the matching RT patch set) and enable the preemption model:



```
# Kernel configuration fragment (names may vary slightly by version)
CONFIG_EXPERT=y                       # may be required to expose the option
CONFIG_PREEMPT_RT=y
CONFIG_HIGH_RES_TIMERS=y
CONFIG_NO_HZ_FULL=y
CONFIG_RCU_NOCB_CPU=y
CONFIG_CPU_FREQ_GOV_PERFORMANCE=y
# Avoid heavy debug options in production builds:
# CONFIG_DEBUG_PREEMPT is not set
# CONFIG_KASAN is not set
```

Verify at runtime:



```
uname -a                       # banner contains PREEMPT_RT
cat /sys/kernel/realtime       # prints 1 on a PREEMPT_RT kernel
```

#### System Tuning for Low Latency

A PREEMPT_RT kernel alone does not give low jitter. The platform must be tuned:

| Area | Typical measures |
| --- | --- |
| CPU isolation | Reserve cores for real-time work with kernel parameters such as `isolcpus`, `nohz_full`, `rcu_nocbs`, and `irqaffinity`, and pin threads with `taskset` or `pthread_setaffinity_np` |
| Interrupt placement | Steer device interrupts away from isolated cores via `/proc/irq/<n>/smp_affinity` |
| Power management | Limit deep C-states and frequency scaling (governor `performance`), since wake-up from deep sleep adds microseconds to milliseconds |
| Firmware | Disable or minimize System Management Interrupts (SMIs), and review BIOS options (hyper-threading, turbo, power capping) |
| Memory | Lock memory (`mlockall`), pre-fault stacks and heap, avoid page faults and dynamic allocation in the real-time path, and consider disabling transparent huge pages |
| Priorities | Choose real-time priorities relative to the IRQ threads that your thread depends on. A thread above an IRQ thread (priority above 50 by default) can starve the driver that feeds it |
| Shared resources | Cache, memory bandwidth, and PCIe contention from other cores affect latency, so partition or limit them where hardware allows |

Example kernel command-line options (verify syntax for your kernel version, and the core numbers are examples):



```
isolcpus=domain,managed_irq,2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1 processor.max_cstate=1
```

#### Example: Periodic Real-Time Thread with Latency Measurement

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

#define NSEC_PER_SEC   1000000000L
#define PERIOD_NS      1000000L           /* 1 ms period */
#define RT_PRIO        80
#define CPU_ID         2                  /* an isolated core */
#define N_SAMPLES      60000              /* about one minute */
#define STACK_PREFAULT (256 * 1024)

extern void control_step(void);

static int64_t lat_ns[N_SAMPLES];         /* static: keeps the stack small */

static inline void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static inline int64_t ts_diff_ns(const struct timespec *a, const struct timespec *b)
{
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

static void prefault_stack(void)
{
    volatile unsigned char buf[STACK_PREFAULT];
    for (size_t i = 0; i < sizeof buf; i += 4096)
        buf[i] = 0;                        /* touch each page now, not later */
}

static void *rt_thread(void *arg)
{
    struct timespec next, now;
    (void)arg;

    prefault_stack();
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (int i = 0; i < N_SAMPLES; i++) {
        int rc;
        ts_add_ns(&next, PERIOD_NS);
        do {                               /* absolute sleep: no cumulative drift */
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        } while (rc == EINTR);

        clock_gettime(CLOCK_MONOTONIC, &now);
        lat_ns[i] = ts_diff_ns(&now, &next);   /* wake-up latency of this cycle */
        control_step();
    }

    int64_t min = lat_ns[0], max = lat_ns[0], sum = 0;
    for (int i = 0; i < N_SAMPLES; i++) {
        if (lat_ns[i] < min) min = lat_ns[i];
        if (lat_ns[i] > max) max = lat_ns[i];
        sum += lat_ns[i];
    }
    printf("wake-up latency [us]: min=%.1f avg=%.1f max=%.1f\n",
           min / 1e3, (double)sum / N_SAMPLES / 1e3, max / 1e3);
    return NULL;
}

int main(void)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return EXIT_FAILURE;
    }

    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIO };
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(CPU_ID, &set);

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    pthread_attr_setaffinity_np(&attr, sizeof set, &set);

    pthread_t th;
    int rc = pthread_create(&th, &attr, rt_thread, NULL);
    if (rc != 0) {
        fprintf(stderr, "pthread_create: %s (need root or CAP_SYS_NICE)\n", strerror(rc));
        return EXIT_FAILURE;
    }
    pthread_join(th, NULL);
    return EXIT_SUCCESS;
}
```



```
gcc -O2 -pthread -o rt_loop rt_loop.c
sudo ./rt_loop
```

**Output** (format; the numbers depend entirely on hardware, kernel configuration, tuning, and load)



```
wake-up latency [us]: min=... avg=... max=...
```

The maximum, not the average, is what matters for a hard deadline. Run for hours under stress (CPU, memory, I/O, network load) before drawing conclusions.

#### Example: Priority-Inheritance Mutex and Real-Time Launch

```c
pthread_mutexattr_t ma;
pthread_mutex_t     lock;

pthread_mutexattr_init(&ma);
pthread_mutexattr_setprotocol(&ma, PTHREAD_PRIO_INHERIT);   /* PI futex in the kernel */
pthread_mutexattr_setrobust(&ma, PTHREAD_MUTEX_ROBUST);     /* owner death is reported (EOWNERDEAD) */
pthread_mutex_init(&lock, &ma);
pthread_mutexattr_destroy(&ma);
```

Launching without code changes:



```
sudo chrt -f 80 taskset -c 2 ./app          # SCHED_FIFO priority 80 on CPU 2
ps -eLo pid,tid,cls,rtprio,psr,comm | grep -E "irq/|app"   # inspect IRQ threads and RT threads
```

#### Measuring and Tracing

| Tool | Purpose |
| --- | --- |
| `cyclictest` (from rt-tests) | Measures timer wake-up latency under load, the standard benchmark |
| `hwlatdetect`, `rtla hwnoise` | Detects hardware and firmware-induced stalls (for example SMIs) |
| `rtla timerlat`, `rtla osnoise` | Attribute latency to IRQ, thread, and OS noise sources |
| `ftrace` / `trace-cmd` | Tracers such as `irqsoff`, `preemptoff`, `wakeup_rt`, and function-graph to find the code responsible for a spike |
| `perf sched`, `perf trace` | Scheduling and system-call analysis |
| `stress-ng` | Generates CPU, memory, and I/O load for tests |
| `pi_stress`, `ptsematest` (rt-tests) | Exercise priority inheritance and synchronization primitives |

A typical benchmark run:



```
sudo cyclictest --mlockall --smp --priority=80 --interval=1000 --duration=10m
```

Run it while `stress-ng` and your real workload are active, and look at the maximum latency per core.

#### Linux for Industrial Networking

- **Time synchronization:** `linuxptp` (`ptp4l`, `phc2sys`) for IEEE 1588 / 802.1AS clocks.
- **Time-Sensitive Networking (TSN):** traffic shaping and scheduled transmission through queueing disciplines such as `taprio` and `etf`, with NIC hardware support.
- **Industrial protocol stacks:** EtherCAT masters (open-source and commercial), Modbus, OPC UA, and soft-PLC runtimes are available on Linux, and several of the commercial ones also support QNX. Check each vendor's list of supported real-time kernels and versions.

**Common PREEMPT_RT pitfalls**

- Real-time threads that call non-real-time-safe code (dynamic allocation, logging to disk, DNS, `printf` to a slow console) can pick up unbounded delays.
- Out-of-tree or vendor drivers (GPU, Wi-Fi, some storage and network drivers) may disable interrupts or hold locks for long times, so test them on the RT kernel specifically.
- Running application threads above the priority of the IRQ threads they depend on causes starvation.
- Priority inversion persists with mutexes that lack `PTHREAD_PRIO_INHERIT`, with condition variables whose PI behavior depends on the C library version [Unverified], and with user-space spinlocks.
- Passing a lab test on a developer machine says little about the production hardware, since firmware (SMIs), cache, and memory contention differ.

### Side-by-Side Comparison

| Attribute | QNX OS | Linux with PREEMPT_RT |
| --- | --- | --- |
| Kernel architecture | Microkernel, services in user space | Monolithic kernel made fully preemptible |
| Licensing | Proprietary, commercial (check vendor terms for evaluation and non-commercial options) | GPLv2, open source |
| Fault isolation | Drivers, file systems, network are protected processes | Drivers run in kernel space |
| Native IPC | Synchronous message passing with priority inheritance | POSIX IPC, sockets, futexes, shared memory |
| Priority range | 0 to 255, higher is more urgent | 1 to 99 for FIFO and RR, higher is more urgent; `SCHED_DEADLINE` above them |
| Scheduling policies | FIFO, RR, sporadic, other (adaptive partitioning in some releases) | FIFO, RR, `SCHED_DEADLINE`, other |
| Priority inheritance | Mutexes and message passing | `rt_mutex` and PI futexes |
| POSIX | Strong POSIX API | Strong POSIX API (Linux ABI) |
| Hardware and drivers | Vendor-supported BSPs, narrower driver set | Very broad driver and board support |
| Software ecosystem | Smaller, curated, commercial | Very large (containers, ROS 2, databases, AI frameworks) |
| Safety certification | Certified variants for specific versions and configurations | Collaborative safety initiatives exist, but certification of a Linux system is a project-level effort [Unverified for any given product] |
| Latency determinism | Designed in, small kernel, bounded kernel work | Good on tuned hardware, depends on drivers and tuning, no formal proof of worst case |
| Support model | Vendor contract | Distribution vendors, community, system integrators |
| Typical use | Safety-critical, automotive, medical, deterministic controllers | Soft-PLC and motion runtimes, robotics (for example ROS 2), edge compute with real-time needs |

### Selection and Integration Patterns

```mermaid
flowchart TD
    A["Start: requirements"] --> B{"Safety certification of the OS required?"}
    B -- Yes --> C["QNX OS for Safety or another certified RTOS"]
    B -- No --> D{"Need isolation of drivers and services (fault containment)?"}
    D -- Yes --> E["QNX microkernel"]
    D -- No --> F{"Need the Linux ecosystem (drivers, containers, ROS 2, AI)?"}
    F -- Yes --> G{"Hard deadlines at microsecond scale?"}
    G -- "Tens of microseconds acceptable and tunable" --> H["Linux with PREEMPT_RT on isolated cores"]
    G -- "Stricter or certified" --> I["Hypervisor split: RTOS partition plus Linux guest, or MCU RTOS via OpenAMP"]
    F -- No --> J["Evaluate QNX, or a small RTOS for MCU-class hardware"]
```

**Hybrid architectures**

- **Hypervisor partitioning:** a hypervisor hosts a hard real-time guest (an RTOS) and a general-purpose Linux guest on the same SoC, so control and analytics are isolated from each other. QNX offers its own hypervisor for this.
- **Asymmetric multiprocessing:** Linux on application cores and an RTOS (for example Zephyr or FreeRTOS) on real-time cores or a companion microcontroller, linked with OpenAMP/RPMsg.
- **Dual-kernel co-kernels** (for example Xenomai) run a real-time core alongside Linux. Since PREEMPT_RT is in mainline, they are chosen less often now, but they remain relevant for specific latency targets.

**Practical decision criteria**

1. **Certification and liability:** if the OS itself must be certified, QNX safety variants or other certified RTOSes are the more direct path.
2. **Timing budget:** set a measurable latency budget and test candidate platforms against it with `cyclictest` or the QNX System Profiler under real load.
3. **Software stack:** consider which middleware, protocol stacks, and AI frameworks are needed and where they are supported.
4. **Long-term maintenance:** compare vendor support contracts, kernel LTS policies, and the effort of security patching for the product lifetime.
5. **Team skills:** Linux skills are widespread, and QNX adds a smaller but specialized talent pool.

### Best Practices

1. Define the real-time budget first, and measure worst-case latency on the final hardware, firmware, and workload.
2. Keep the real-time path small: no dynamic allocation, no blocking I/O, no unbounded loops, and pre-fault and lock memory.
3. Use priority-inheritance mutexes consistently (`PTHREAD_PRIO_INHERIT` on Linux and QNX).
4. Separate real-time and non-real-time work onto different cores, with interrupts steered accordingly.
5. Document a system-wide priority map covering interrupt threads, drivers, services, and application threads.
6. Add watchdogs and deadline-miss counters, and log timing statistics in production.
7. Re-run latency tests after every kernel, driver, firmware, or toolchain update.
8. On QNX, supervise and restart user-space services, and on Linux, treat every kernel module as part of the real-time path.

**Conclusion**

QNX and PREEMPT_RT solve the same problem from opposite ends. QNX builds determinism and fault containment into a microkernel architecture and offers certified variants, at the price of commercial licensing and a narrower ecosystem. PREEMPT_RT, now in the mainline kernel, gives Linux's vast ecosystem a real-time capability, at the price of careful system tuning and platform-specific validation. The decision should rest on measured latency, certification needs, ecosystem requirements, and lifecycle support, and hybrid architectures often combine both.

**Related Topics**

- POSIX real-time APIs: scheduling policies, timers, shared memory, and message queues
- `SCHED_DEADLINE`, EDF, and Constant Bandwidth Server scheduling
- Priority Inheritance and Priority Ceiling protocols in kernel mutex implementations
- Interrupt handling: threaded IRQs, interrupt service threads, and deferred work
- CPU isolation, cache partitioning, and memory-bandwidth control for real-time workloads
- Hypervisors and mixed-criticality systems (QNX Hypervisor, Xen, Jailhouse)
- OpenAMP and heterogeneous multicore (Linux plus MCU RTOS)
- Time-Sensitive Networking (TSN) and PTP on Linux and QNX
- Safety certification of Linux and RTOS platforms (ISO 26262, IEC 61508, ELISA)
- Real-time containers and orchestration at the industrial edge