## Threads, Processes, and Shared Memory


Threads and processes are the two units of concurrent execution that operating systems schedule. Shared memory is the fastest way for them to exchange data, and also the most dangerous. In robotics and automation, these choices decide whether a 1 kHz servo loop stays deterministic, whether a crashed perception driver can take down the safety monitor, and whether a camera frame moves between nodes in microseconds or milliseconds. This reference covers the execution and memory models, POSIX/Linux mechanisms, synchronization, real-time hardening, inter-process shared memory, ROS 2 mapping, and diagnostics.

### Fundamentals

#### Units of Execution

| Unit | Scheduled by | Address space | Typical robotics use | Main hazard |
| --- | --- | --- | --- | --- |
| Process | OS kernel | Private (virtual memory) | Driver, planner, perception, supervisor | IPC cost and complexity |
| Thread (kernel/native) | OS kernel | Shared with siblings in the process | Control loop, fieldbus cycle, executor workers | Data races, lock contention |
| Coroutine / async task | Runtime or event loop, cooperatively | Shared | I/O-bound tasks (network, logging, UI) | One blocking call stalls every task on that thread |
| RTOS task | RTOS kernel | Usually one flat space; optional MPU regions | Microcontroller control loops | No isolation unless the MPU is configured |
| Interrupt handler | Hardware | Kernel or system context | Encoder capture, DMA completion | Must be short and non-blocking |

**Key Points**

- A *process* is a container for resources: a virtual address space, open file descriptors, credentials, and one or more threads. A *thread* is a schedulable flow of control with its own stack, register set, and thread-local storage (TLS).
- Isolation is the defining difference. A wild pointer in a thread can corrupt every other thread in the same process, while a wild pointer in a process normally ends only that process (the MMU raises a fault, and the kernel delivers `SIGSEGV`).
- Communication cost runs the other way. Threads share memory implicitly, and processes must share it explicitly or exchange messages.

#### Address Spaces and What Is Shared

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>Process and Thread Memory Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Process and Thread Memory Layout (svg_diagram)</text>
<text x="210" y="50" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Processes with POSIX shared memory</text>
<text x="590" y="50" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Threads in one process</text>
<rect x="20" y="64" width="160" height="230" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="100" y="82" text-anchor="middle" font-weight="bold" fill="#111111">Process A</text>
<text x="100" y="97" text-anchor="middle" fill="#111111">private address space</text>
<rect x="30" y="110" width="140" height="30" rx="3" fill="#ffffff" stroke="#1f5fa8" />
<text x="100" y="129" text-anchor="middle" fill="#111111">Code (text)</text>
<rect x="30" y="148" width="140" height="30" rx="3" fill="#ffffff" stroke="#1f5fa8" />
<text x="100" y="167" text-anchor="middle" fill="#111111">Heap, globals</text>
<rect x="30" y="186" width="140" height="30" rx="3" fill="#ffffff" stroke="#1f5fa8" />
<text x="100" y="205" text-anchor="middle" fill="#111111">Thread stack</text>
<rect x="30" y="230" width="140" height="30" rx="3" fill="#fff3cd" stroke="#a67c00" stroke-width="1.5" />
<text x="100" y="249" text-anchor="middle" fill="#111111">mmap(MAP_SHARED)</text>
<rect x="240" y="64" width="160" height="230" rx="6" fill="#e3f0ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="320" y="82" text-anchor="middle" font-weight="bold" fill="#111111">Process B</text>
<text x="320" y="97" text-anchor="middle" fill="#111111">private address space</text>
<rect x="250" y="110" width="140" height="30" rx="3" fill="#ffffff" stroke="#1f5fa8" />
<text x="320" y="129" text-anchor="middle" fill="#111111">Code (text)</text>
<rect x="250" y="148" width="140" height="30" rx="3" fill="#ffffff" stroke="#1f5fa8" />
<text x="320" y="167" text-anchor="middle" fill="#111111">Heap, globals</text>
<rect x="250" y="186" width="140" height="30" rx="3" fill="#ffffff" stroke="#1f5fa8" />
<text x="320" y="205" text-anchor="middle" fill="#111111">Thread stack</text>
<rect x="250" y="230" width="140" height="30" rx="3" fill="#fff3cd" stroke="#a67c00" stroke-width="1.5" />
<text x="320" y="249" text-anchor="middle" fill="#111111">mmap(MAP_SHARED)</text>
<line x1="100" y1="260" x2="100" y2="320" stroke="#a67c00" stroke-width="1.5" stroke-dasharray="5,3" />
<line x1="320" y1="260" x2="320" y2="320" stroke="#a67c00" stroke-width="1.5" stroke-dasharray="5,3" />
<rect x="20" y="320" width="380" height="40" rx="5" fill="#fff3cd" stroke="#a67c00" stroke-width="1.5" />
<text x="210" y="338" text-anchor="middle" font-weight="bold" fill="#111111">Same physical pages</text>
<text x="210" y="352" text-anchor="middle" fill="#111111">shm object (for example /dev/shm/joint_state)</text>
<rect x="440" y="64" width="300" height="230" rx="6" fill="#e6f4ea" stroke="#1e7d34" stroke-width="1.5" />
<text x="590" y="82" text-anchor="middle" font-weight="bold" fill="#111111">Process C</text>
<text x="590" y="97" text-anchor="middle" fill="#111111">one address space, several threads</text>
<rect x="456" y="110" width="268" height="50" rx="3" fill="#ffffff" stroke="#1e7d34" />
<text x="590" y="130" text-anchor="middle" fill="#111111">Code, heap, globals, file descriptors</text>
<text x="590" y="147" text-anchor="middle" fill="#111111">shared by every thread</text>
<rect x="456" y="176" width="84" height="100" rx="3" fill="#fde2e2" stroke="#b00020" />
<text x="498" y="200" text-anchor="middle" fill="#111111">Thread 1</text>
<text x="498" y="222" text-anchor="middle" fill="#111111">own stack</text>
<text x="498" y="240" text-anchor="middle" fill="#111111">regs + TLS</text>
<rect x="548" y="176" width="84" height="100" rx="3" fill="#fde2e2" stroke="#b00020" />
<text x="590" y="200" text-anchor="middle" fill="#111111">Thread 2</text>
<text x="590" y="222" text-anchor="middle" fill="#111111">own stack</text>
<text x="590" y="240" text-anchor="middle" fill="#111111">regs + TLS</text>
<rect x="640" y="176" width="84" height="100" rx="3" fill="#fde2e2" stroke="#b00020" />
<text x="682" y="200" text-anchor="middle" fill="#111111">Thread 3</text>
<text x="682" y="222" text-anchor="middle" fill="#111111">own stack</text>
<text x="682" y="240" text-anchor="middle" fill="#111111">regs + TLS</text>
<text x="590" y="322" text-anchor="middle" fill="#111111">All threads see the same globals and heap.</text>
<text x="590" y="340" text-anchor="middle" fill="#111111">Each has a private stack, registers, and TLS.</text>
<rect x="20" y="384" width="720" height="36" rx="5" fill="#eef3ff" stroke="#3355aa" stroke-width="1.3" />
<text x="380" y="407" text-anchor="middle" fill="#111111">Processes isolate faults by default. Threads share everything by default. Both rely on cache-coherent physical memory.</text>
</svg>

What each unit owns:

| Resource | Process | Thread |
| --- | --- | --- |
| Virtual address space, page tables | Own | Shared with siblings |
| Heap, global and static data | Own | Shared |
| Code segment and shared libraries | Own mapping (physical pages shared via page cache) | Shared |
| Open file descriptors, sockets | Own table | Shared |
| Stack | Main thread's stack | Own stack per thread |
| CPU registers, program counter | Saved per thread | Own |
| TLS (`thread_local`, `errno`) | n/a | Own |
| Signal handlers | Own table | Shared (signal mask is per thread) |
| Credentials, capabilities, resource limits | Own | Shared in practice |
| Scheduling policy, priority, CPU affinity | Inherited default | Per thread on Linux |

#### Linux Implementation Notes

- Linux implements POSIX threads (NPTL) in a 1:1 model: each thread is a kernel *task* created with `clone()` and flags that share the address space, file table, and signal handlers (`CLONE_VM | CLONE_FILES | CLONE_SIGHAND | CLONE_THREAD` and related flags). Processes are tasks created without sharing those resources.
- `getpid()` returns the thread-group ID shared by all threads, while `gettid()` returns the per-thread ID that tools like `ps -L`, `chrt`, and `taskset` use.
- `fork()` duplicates the address space with copy-on-write (COW). Pages are copied lazily on first write, so the first write after `fork` triggers a page fault. `exec*()` replaces the image. `posix_spawn()` combines both and avoids many `fork` hazards.
- Scheduling attributes (policy, priority, affinity) are set per thread, which lets one process contain a `SCHED_FIFO` control thread and a normal-priority logging thread.
- Kernel threads, softirqs, and (under PREEMPT_RT) threaded interrupt handlers are also schedulable entities that compete with application threads.

#### Thread Life Cycle

```mermaid
stateDiagram-v2
    [*] --> Ready: pthread_create
    Ready --> Running: scheduled on a CPU
    Running --> Ready: preempted or time slice ends
    Running --> Blocked: lock, sleep, I/O, futex wait
    Blocked --> Ready: event, unlock, timer expiry
    Running --> Terminated: return or pthread_exit
    Terminated --> [*]: joined or detached
```

The delay between a thread becoming Ready and actually Running is its *wake-up (scheduling) latency*, and is what real-time tuning tries to bound.

#### Context Switch Cost Model

A switch between threads of one process saves and restores registers and selects the next task. A switch between processes also changes the address space, which can require TLB maintenance (mitigated by address-space tags such as x86 PCID and Arm ASIDs) and usually leads to more cache misses afterwards. The direct cost is small compared with the indirect cost of a cold cache, and both depend on the platform [Unverified for any specific SoC].

For a periodic task with period $T$ that is switched in and out once per period with per-switch cost $t_{cs}$, the fraction of CPU spent switching is:

$$U_{cs} = \frac{2\,t_{cs}}{T}$$

**Example**

With an illustrative $t_{cs} = 5\,\mu s$ and $T = 1\,ms$: $U_{cs} = 10\,\mu s / 1000\,\mu s = 1\%$. Dozens of 1 kHz tasks sharing one core would spend a noticeable share of the core switching, which is one reason to pin periodic work to dedicated cores.

### Processes in Practice

#### Spawning and Supervising Child Processes

A robot runtime usually has a supervisor that starts drivers, monitors them, and restarts them. Prefer `posix_spawn` over `fork` in programs that already have threads.

**Example**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <signal.h>
#include <spawn.h>
#include <stdio.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>

extern char **environ;

static pid_t start_child(char *const argv[])
{
    pid_t pid;
    int rc = posix_spawnp(&pid, argv[0], NULL, NULL, argv, environ);
    if (rc != 0) {
        fprintf(stderr, "spawn %s: %s\n", argv[0], strerror(rc));
        return -1;
    }
    return pid;
}

int main(void)
{
    char *const driver[] = { "camera_driver", "--device", "/dev/video0", NULL };
    const int max_restarts = 5;
    int restarts = 0;

    pid_t pid = start_child(driver);
    while (pid > 0) {
        int status;
        pid_t w = waitpid(pid, &status, 0);          /* also reaps: avoids zombies */
        if (w < 0) {
            if (errno == EINTR) continue;
            perror("waitpid");
            return 1;
        }

        if (WIFEXITED(status) && WEXITSTATUS(status) == 0)
            break;                                   /* clean, intentional exit */

        if (WIFSIGNALED(status))
            fprintf(stderr, "driver killed by signal %d%s\n", WTERMSIG(status),
                    WCOREDUMP(status) ? " (core dumped)" : "");
        else
            fprintf(stderr, "driver exited with status %d\n", WEXITSTATUS(status));

        if (++restarts > max_restarts) {
            fprintf(stderr, "restart limit reached: entering degraded mode\n");
            return 2;                                /* escalate to a higher-level safety reaction */
        }
        sleep(restarts);                             /* linear back-off avoids a tight crash loop */
        pid = start_child(driver);
    }
    return 0;
}
```

**Key Points**

- A child that exits but is not `wait`ed for becomes a *zombie* (it holds a process-table slot). A child whose parent exits is re-parented to `init`/systemd (an *orphan*).
- The restart policy belongs in the highest-integrity component available (a supervisor process, systemd, or a hardware watchdog path), never in the component being supervised.
- In production, systemd (`Restart=on-failure`, `WatchdogSec=`) or the ROS 2 launch `respawn` option provides the same behavior, with logging and rate limiting.

#### fork() in a Multi-Threaded Program

After `fork()` in a multi-threaded process, the child contains only the calling thread. Mutexes held by other threads at that moment stay locked forever in the child. POSIX therefore allows only async-signal-safe functions between `fork` and `exec` in that situation (no `malloc`, no `printf`, no C++ iostreams). Use `posix_spawn`, or `fork` only before any threads exist.

#### Process-Level Resource Control

| Mechanism | Purpose | Example |
| --- | --- | --- |
| `RLIMIT_RTPRIO` | Max real-time priority an unprivileged process may request | `ulimit -r 99` |
| `RLIMIT_MEMLOCK` | Max locked (`mlock`) memory | `ulimit -l unlimited` |
| `CAP_SYS_NICE`, `CAP_IPC_LOCK` | Capabilities for RT scheduling and memory locking | `setcap cap_sys_nice,cap_ipc_lock+ep ./rt_controller` |
| `oom_score_adj` | Bias the out-of-memory killer (-1000 disables killing) | `echo -900 > /proc/PID/oom_score_adj` |
| cgroups v2 | CPU, memory, and I/O limits per group; `cpuset` pinning | systemd `MemoryMax=`, `AllowedCPUs=` |
| Namespaces | Isolate PID, mount, network, IPC views (containers) | Docker/Podman `--ipc`, `--pid` flags |

```ini
# /etc/security/limits.d/99-realtime.conf
@realtime  -  rtprio   99
@realtime  -  memlock  unlimited
```

```ini
# /etc/systemd/system/rt-controller.service
[Unit]
Description=Real-time motion controller

[Service]
Type=notify
ExecStart=/opt/robot/bin/rt_controller
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
LimitRTPRIO=99
LimitMEMLOCK=infinity
OOMScoreAdjust=-900
Restart=on-failure
RestartSec=1
WatchdogSec=1s

[Install]
WantedBy=multi-user.target
```

With `Type=notify` and `WatchdogSec=`, the service must call `sd_notify("WATCHDOG=1")` periodically, and only after the control loop has really progressed. Directive availability and cgroup/CPU-controller interaction with real-time tasks vary by systemd version and cgroup configuration, so verify on the target.

Containers (namespaces plus cgroups) share the host kernel. They provide resource separation and packaging, but not the fault isolation of a hypervisor. A kernel bug or a runaway real-time thread affects every container on the host.

### Threads in Practice

#### Creating Real-Time Threads

`std::thread` has no portable way to set priority or affinity. Use the POSIX API, either directly or through `native_handle()`.

**Example**

```cpp
#include <pthread.h>
#include <sched.h>
#include <cstddef>
#include <cstdio>
#include <cstring>

struct RtConfig {
    int         priority;      // 1..99 for SCHED_FIFO
    int         cpu;           // dedicated core
    std::size_t stack_bytes;   // explicit, bounded stack
};

int spawn_rt_thread(pthread_t* t, const RtConfig& cfg, void* (*fn)(void*), void* arg)
{
    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setstacksize(&attr, cfg.stack_bytes);

    // Without EXPLICIT_SCHED the new thread inherits the creator's policy and
    // silently ignores the policy/priority set below.
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    sched_param sp{};
    sp.sched_priority = cfg.priority;
    pthread_attr_setschedparam(&attr, &sp);

    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cfg.cpu, &set);
    pthread_attr_setaffinity_np(&attr, sizeof(set), &set);

    int rc = pthread_create(t, &attr, fn, arg);
    pthread_attr_destroy(&attr);
    if (rc != 0)
        std::fprintf(stderr, "pthread_create: %s (EPERM means no RT privilege)\n", std::strerror(rc));
    return rc;
}
```

**Key Points**

- Rate-monotonic assignment (shorter period gets higher priority) is the standard default for periodic threads. Priorities for interrupt threads, fieldbus cycles, and watchdog tasks need explicit design.
- `SCHED_FIFO` threads run until they block or are preempted by a higher priority. A real-time thread that spins forever can starve the system. Linux's real-time throttling (`/proc/sys/kernel/sched_rt_runtime_us`, default 950000 out of a 1000000 µs period) limits this, and disabling it (`-1`) removes that protection.
- `SCHED_DEADLINE` (runtime/deadline/period reservations, configured with `sched_setattr`) is available for EDF-style scheduling, with admission control enforced by the kernel.
- Thread affinity keeps a thread's cache warm and, together with `isolcpus`, `nohz_full`, and IRQ affinity, keeps other activity off the core.

#### Memory Behavior of Real-Time Threads

Page faults and heap allocation are the most common hidden sources of latency.

```cpp
#include <malloc.h>
#include <sys/mman.h>
#include <cstdio>
#include <cstdlib>

constexpr std::size_t kStackPrefault = 256 * 1024;

static void prefault_stack()
{
    volatile unsigned char buf[kStackPrefault];
    for (std::size_t i = 0; i < kStackPrefault; i += 4096) buf[i] = 0;  // touch every page
}

void configure_process_memory()
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {   // lock everything, now and in the future
        std::perror("mlockall");
        std::exit(EXIT_FAILURE);
    }
    mallopt(M_MMAP_MAX, 0);          // glibc: serve allocations from the heap, not from mmap
    mallopt(M_TRIM_THRESHOLD, -1);   // glibc: never return heap memory to the OS
    // Optionally pre-allocate and touch the working set here, before the real-time loop starts.
}

void* rt_thread_main(void*)
{
    prefault_stack();                // call at the start of every real-time thread
    // ... periodic loop: no malloc/free, no blocking I/O, no unbounded loops ...
    return nullptr;
}
```

Allocator tuning options and their effect depend on the C library (the calls above are glibc-specific). The robust approach is to allocate everything during initialization (pools, pre-sized containers, `reserve()`) and to use a real-time-safe allocator such as TLSF if dynamic allocation is unavoidable.

#### Clean Shutdown and Signals

Signals are delivered to an arbitrary thread that has them unblocked. Block them in all threads and handle them in one dedicated thread.

```cpp
#include <atomic>
#include <csignal>
#include <pthread.h>
#include <thread>

std::atomic<bool> g_shutdown{false};

void install_signal_thread()
{
    sigset_t set;
    sigemptyset(&set);
    sigaddset(&set, SIGINT);
    sigaddset(&set, SIGTERM);
    pthread_sigmask(SIG_BLOCK, &set, nullptr);   // call before creating other threads: they inherit the mask

    std::thread([set] {
        int sig = 0;
        sigwait(&set, &sig);                     // synchronous wait: no async-signal-safety restrictions
        g_shutdown.store(true, std::memory_order_release);
    }).detach();
}
```

Real-time loops poll `g_shutdown` once per cycle, then command a safe state (brake, disable drive) before exiting.

#### Scaling with Threads

Amdahl's law bounds the speedup of a workload with parallel fraction $p$ on $n$ cores:

$$S(n) = \frac{1}{(1-p) + \frac{p}{n}}$$

**Example**

For $p = 0.8$ and $n = 4$: $S = 1/(0.2 + 0.2) = 2.5$. The limit as $n \to \infty$ is $1/(1-p) = 5$. A point-cloud pipeline that is 80% parallelizable never exceeds 5x, however many cores it gets. Synchronization overhead and shared-cache/memory contention reduce real speedup further.

**Key Points**

- Hard real-time control loops are typically one thread per periodic activity on a dedicated core, not a parallel algorithm. Parallelism is applied to throughput-oriented work (perception, mapping, planning) in non-critical threads.
- Oversubscription (more runnable threads than cores) increases scheduling latency and cache thrash. Size thread pools to cores, and leave housekeeping cores for the OS.
- Memory-safe languages change the failure mode. In Rust, safe code cannot contain data races (the `Send` and `Sync` traits enforce it at compile time), but deadlocks, priority inversion, and timing problems remain.
- In Python (CPython), the global interpreter lock (GIL) serializes bytecode execution in standard builds, so CPU-bound threads do not scale. Free-threaded builds exist as an option in recent versions, but their maturity and library support vary. Use processes, native extensions, or `multiprocessing.shared_memory` for CPU-bound work.

### Shared Memory Between Threads

#### Data Races and the Memory Model

A *data race* occurs when two threads access the same memory location concurrently, at least one access is a write, and there is no synchronization ordering them. In C and C++ a data race is undefined behavior, not just "a stale value". The compiler and CPU are free to reorder, cache in registers, or split accesses.

**Example**: a torn read

```cpp
struct Pose { double x, y, yaw; };   // 24 bytes: no single instruction reads or writes it atomically
Pose g_pose;                          // BUG: odometry thread writes, control thread reads

// odometry thread
g_pose = {1.0, 2.0, 0.5};

// control thread: may observe x from the new sample and yaw from the old one
Pose p = g_pose;
```

A mixed pose like this can feed a controller an impossible state for one cycle, with no crash and no log entry.

Fix options:

| Approach | Reader/writer blocking | Real-time suitability | Notes |
| --- | --- | --- | --- |
| Mutex (priority-inheriting) | May block | Acceptable when critical sections are tiny and bounded | Simple, needs priority inheritance |
| `std::atomic<Pose>` | Library-dependent | Poor for large types | For a 24-byte type the implementation typically uses an internal lock (check `is_lock_free()`) |
| Seqlock | Writer never blocked, reader retries | Good for single writer | Strictly race-free in C++ only if the payload is accessed via atomics |
| Triple buffer | Wait-free both sides | Excellent for "latest value" | Single producer, single consumer |
| Message queue (SPSC ring) | Non-blocking with drop policy | Excellent for commands/events | Bounded, choose overflow policy |

#### C++ Memory Orders

| `memory_order` | Guarantee | Typical use |
| --- | --- | --- |
| `relaxed` | Atomicity only, no ordering with other accesses | Counters, statistics, flags that publish nothing |
| `acquire` (load) | Later reads/writes cannot move before it; sees everything before the matching release | Consumer side of a hand-off |
| `release` (store) | Earlier reads/writes cannot move after it | Producer side of a hand-off |
| `acq_rel` (read-modify-write) | Both | Ownership exchange (for example `exchange`) |
| `seq_cst` | One global order of all seq_cst operations | Default, simplest to reason about |

The *happens-before* relation is what makes data visible: if a release-store is read by an acquire-load, everything the producer wrote before the store is visible to the consumer after the load.

```cpp
struct Msg { double x, y, z; };
Msg msg;                               // plain data, written once per hand-off
std::atomic<bool> ready{false};

// producer
msg = {1.0, 2.0, 3.0};
ready.store(true, std::memory_order_release);

// consumer
if (ready.load(std::memory_order_acquire)) {
    use(msg);                          // sees {1.0, 2.0, 3.0}
}
```

`volatile` does not provide atomicity or ordering in C and C++ (it is for memory-mapped hardware registers). Use `std::atomic`, C11 `_Atomic`, or mutexes.

#### Synchronization Primitives

| Primitive | Behavior | Real-time notes |
| --- | --- | --- |
| Mutex (`pthread_mutex_t`, `std::mutex`) | Mutual exclusion, sleeps when contended | Default mutexes have no priority inheritance. Configure it explicitly. |
| Condition variable | Wait for a predicate, releases the mutex while waiting | Always re-check the predicate (spurious wake-ups). Priority-inheritance behavior of the internal lock is implementation-dependent [Unverified across glibc versions]. |
| Semaphore (`sem_t`) | Counting, `sem_post` is async-signal-safe | Good for signaling a worker from another thread or process |
| Read-write lock | Many readers or one writer | Writer starvation and reader priority semantics vary. Rarely ideal for real-time. |
| Spinlock | Busy-waits | Only for very short sections on dedicated cores, and never when the lock holder can be preempted by a waiting thread on the same core |
| Barrier | All threads rendezvous | Useful in parallel algorithms, not in periodic loops |
| Atomics | Lock-free operations | Foundation of wait-free queues and flags |
| Futex | Kernel wait/wake primitive on a user-space word | Underlies mutexes, condvars, and semaphores. Avoid direct use unless building a primitive. |

A priority-inheriting mutex that works with `std::lock_guard`:

```cpp
#include <pthread.h>

class PiMutex {
public:
    PiMutex() {
        pthread_mutexattr_t a;
        pthread_mutexattr_init(&a);
        pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
        pthread_mutex_init(&m_, &a);
        pthread_mutexattr_destroy(&a);
    }
    ~PiMutex() { pthread_mutex_destroy(&m_); }
    PiMutex(const PiMutex&) = delete;
    PiMutex& operator=(const PiMutex&) = delete;

    void lock()     { pthread_mutex_lock(&m_); }
    bool try_lock() { return pthread_mutex_trylock(&m_) == 0; }
    void unlock()   { pthread_mutex_unlock(&m_); }

private:
    pthread_mutex_t m_;
};

// usage: std::lock_guard<PiMutex> g(state_mutex);
```

#### Priority Inversion

*Priority inversion* happens when a high-priority thread waits for a lock held by a low-priority thread that is itself preempted by a medium-priority thread, so the high-priority thread is delayed by work that should not matter to it. The 1997 Mars Pathfinder resets were a well-known case, resolved by enabling priority inheritance on the offending mutex.

| Time | Event (no protocol) | Event (priority inheritance) |
| --- | --- | --- |
| $t_0$ | L (low) locks mutex $M$ | L locks $M$ |
| $t_1$ | H (high) becomes ready, preempts L, tries to lock $M$, blocks | H blocks on $M$, L inherits H's priority |
| $t_2$ | Medium thread M1 becomes ready and preempts L | M1 cannot preempt L (L now runs at H's priority) |
| $t_3$ | M1 runs as long as it likes, and H waits | L finishes its critical section, unlocks $M$, returns to its own priority |
| $t_4$ | H finally runs after L resumes and unlocks | H acquires $M$ and runs |

Protocols:

- **Priority inheritance** (`PTHREAD_PRIO_INHERIT`): the owner temporarily runs at the highest priority of its waiters.
- **Priority ceiling** (`PTHREAD_PRIO_PROTECT`): the owner runs at the mutex's configured ceiling priority while holding it, which also prevents deadlock among ceiling-protected mutexes (with correct ceilings).

With a ceiling protocol, a job can be blocked by at most one critical section of a lower-priority task. The response-time bound for a fixed-priority periodic task $i$ with computation time $C_i$, blocking term $B_i$, and higher-priority set $hp(i)$ is:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $B_i$ is the longest relevant lower-priority critical section, and $R_i$ is solved by fixed-point iteration. Priority inheritance gives a bounded but potentially larger blocking term when locks are nested or chained.

#### Deadlock

Deadlock needs four conditions (Coffman): mutual exclusion, hold-and-wait, no preemption, and circular wait. Break any one:

- Impose a global lock order (for example by lock address or level number) and always acquire in that order.
- Acquire multiple locks atomically with `std::scoped_lock` (C++17), which uses a deadlock-avoidance algorithm.
- Use `try_lock`/timed lock in non-critical paths, and react to failure instead of waiting forever.
- Never call unknown code (callbacks, virtual functions, logging) while holding a lock.
- Prefer designs where real-time threads never take locks that non-real-time threads can hold for long.

#### Lock-Free "Latest Value" Hand-Off: Triple Buffer

A triple buffer lets one producer (for example a sensor or perception thread) publish the newest sample and one consumer (for example a control loop) read the newest sample, with neither ever blocking or waiting for the other.

```cpp
#include <atomic>
#include <cstdint>
#include <type_traits>

template <typename T>
class TripleBuffer {
    static_assert(std::is_trivially_copyable_v<T>, "payload must be trivially copyable");
    static constexpr std::uint8_t kDirty   = 0x4;   // "middle slot holds unread data"
    static constexpr std::uint8_t kIdxMask = 0x3;

public:
    // Producer thread only. Wait-free.
    void publish(const T& v)
    {
        buf_[write_idx_] = v;                                   // private slot: no race
        // Hand our slot to the middle position, take the old middle slot as the new private slot.
        write_idx_ = mid_.exchange(write_idx_ | kDirty, std::memory_order_acq_rel) & kIdxMask;
    }

    // Consumer thread only. Wait-free. Returns true if a new sample was obtained.
    bool poll(T& out)
    {
        if (!(mid_.load(std::memory_order_relaxed) & kDirty))
            return false;                                       // nothing new since the last poll
        read_idx_ = mid_.exchange(read_idx_, std::memory_order_acq_rel) & kIdxMask;
        out = buf_[read_idx_];                                  // private slot: no race
        return true;
    }

private:
    alignas(64) T buf_[3]{};
    alignas(64) std::uint8_t write_idx_{0};                     // producer-private
    alignas(64) std::uint8_t read_idx_{2};                      // consumer-private
    alignas(64) std::atomic<std::uint8_t> mid_{1};              // shared: slot index plus dirty bit
};

// usage
struct Pose { double x, y, yaw; };
TripleBuffer<Pose> pose_buf;
// odometry thread:  pose_buf.publish(Pose{...});
// control thread:   Pose p; if (pose_buf.poll(p)) { /* fresh pose */ } /* else reuse previous p */
```

Each slot is owned by exactly one role at a time (producer, consumer, or the middle hand-off), and the `acq_rel` exchanges transfer ownership with the required happens-before edges. The payload is never accessed concurrently. The design assumes exactly one producer thread and one consumer thread at any time (they may change over time only if the hand-over itself is synchronized).

#### False Sharing and Cache Coherence

Cores keep data in private caches and exchange it in fixed-size cache lines (commonly 64 bytes on x86 and many Arm cores, though some designs use 128 bytes). *False sharing* happens when two threads write different variables that sit in the same line, forcing the line to bounce between cores even though no data is logically shared.

```cpp
// BAD: both counters usually share one cache line
struct Counters { std::atomic<uint64_t> a; std::atomic<uint64_t> b; };

// GOOD: each counter owns its line (use the platform's line size; 64 is typical)
struct alignas(64) PaddedCounter { std::atomic<uint64_t> v{0}; };
PaddedCounter a, b;
```

Detect it with `perf c2c` (reports contended cache lines) and by comparing cycles per operation with threads pinned to different cores. C++17's `std::hardware_destructive_interference_size` provides a portable constant, though some compilers warn about its ABI stability in headers.

### Shared Memory Between Processes

#### IPC Mechanism Comparison

| Mechanism | Data movement | Relative latency (platform dependent) | Best for |
| --- | --- | --- | --- |
| Shared memory (`shm_open` + `mmap`) | None after setup (zero-copy) | Lowest | Large or high-rate data, latest-value state |
| POSIX message queue | Copy into/out of kernel | Low | Small commands with priorities |
| Pipe / FIFO | Copy, byte stream | Low to moderate | Simple producer-consumer streams |
| UNIX domain socket | Copy, supports fd passing | Moderate | Control channels, passing shared-memory file descriptors |
| Loopback UDP/TCP, DDS over network stack | Copy, protocol stack | Higher | Location-transparent messaging |
| Signals | No payload (real-time signals carry a small value) | Low | Shutdown, notifications |
| `eventfd`, semaphores | Counter only | Low | Wake-ups paired with shared memory |

Shared memory avoids copies, but it provides no built-in notification, framing, or safety. You supply synchronization, layout rules, and lifecycle management.

#### POSIX Shared Memory API

| Call | Purpose |
| --- | --- |
| `shm_open(name, flags, mode)` | Create/open a named memory object (normally backed by tmpfs at `/dev/shm`) |
| `ftruncate(fd, size)` | Set the object size (new pages read as zero) |
| `mmap(NULL, size, prot, MAP_SHARED, fd, 0)` | Map it into the address space |
| `mlock` / `MAP_POPULATE` | Keep pages resident and pre-fault them |
| `munmap`, `close` | Unmap and release the descriptor (the mapping survives `close`) |
| `shm_unlink(name)` | Remove the name. Memory is freed after the last unmap. |

`memfd_create` provides an anonymous alternative without a global name. Pass the file descriptor to a peer with `SCM_RIGHTS` over a UNIX socket, and optionally *seal* the object:

```c
#define _GNU_SOURCE
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>

int fd = memfd_create("pose_buf", MFD_CLOEXEC | MFD_ALLOW_SEALING);
ftruncate(fd, SIZE);
fcntl(fd, F_ADD_SEALS, F_SEAL_SHRINK | F_SEAL_GROW);   /* peers can no longer truncate the object */
/* send fd to the other process with sendmsg() and SCM_RIGHTS */
```

Without sealing, a peer that truncates the object can cause the other process to receive `SIGBUS` when it touches a page beyond the new end.

#### Worked Example: Joint State Shared Between a Driver and a Controller

A driver process publishes joint state at 1 kHz, and a controller process reads the latest state. The region holds a process-shared, robust, priority-inheriting mutex.

`shared.h`

```c
#ifndef SHARED_H
#define SHARED_H

#include <errno.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdint.h>

#define SHM_NAME  "/arm_joint_state"
#define SHM_MAGIC 0x4A4F494Eu          /* "JOIN" */
#define N_JOINTS  6

typedef struct {
    uint64_t seq;                      /* sample counter */
    uint64_t stamp_ns;                 /* CLOCK_MONOTONIC at sampling time */
    double   q[N_JOINTS];              /* positions [rad] */
    double   dq[N_JOINTS];             /* velocities [rad/s] */
} joint_state_t;

typedef struct {
    _Atomic uint32_t magic;            /* written last by the creator: readiness flag */
    uint32_t         version;
    pthread_mutex_t  lock;             /* process-shared, robust, priority-inheriting */
    joint_state_t    state;
} joint_state_shm_t;

/* Returns 0 (clean), EOWNERDEAD (lock held, previous owner died inside the
 * critical section, so validate data), or another errno value (lock NOT held). */
static inline int shm_lock(pthread_mutex_t *m)
{
    int rc = pthread_mutex_lock(m);
    if (rc == EOWNERDEAD) {
        pthread_mutex_consistent(m);   /* mark usable again; caller re-validates the data */
        return EOWNERDEAD;
    }
    return rc;
}

#endif
```

`producer.c`

```c
#define _GNU_SOURCE
#include "shared.h"
#include <fcntl.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

static void die(const char *what) { perror(what); exit(EXIT_FAILURE); }

static void add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

int main(void)
{
    shm_unlink(SHM_NAME);                                   /* discard a stale object from a crashed run */
    int fd = shm_open(SHM_NAME, O_CREAT | O_EXCL | O_RDWR, 0600);
    if (fd < 0) die("shm_open");
    if (ftruncate(fd, sizeof(joint_state_shm_t)) < 0) die("ftruncate");

    joint_state_shm_t *s = mmap(NULL, sizeof *s, PROT_READ | PROT_WRITE,
                                MAP_SHARED | MAP_POPULATE, fd, 0);
    if (s == MAP_FAILED) die("mmap");
    close(fd);
    if (mlock(s, sizeof *s) < 0) perror("mlock (continuing)");

    pthread_mutexattr_t a;
    pthread_mutexattr_init(&a);
    pthread_mutexattr_setpshared(&a, PTHREAD_PROCESS_SHARED);
    pthread_mutexattr_setrobust(&a, PTHREAD_MUTEX_ROBUST);
    pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
    pthread_mutex_init(&s->lock, &a);
    pthread_mutexattr_destroy(&a);

    s->version = 1;
    atomic_store_explicit(&s->magic, SHM_MAGIC, memory_order_release);   /* publish readiness last */

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (uint64_t k = 1;; k++) {
        add_ns(&next, 1000000L);                                          /* 1 kHz */
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        double t = (double)k * 1e-3;

        int rc = shm_lock(&s->lock);
        if (rc != 0 && rc != EOWNERDEAD) { fprintf(stderr, "lock: %d\n", rc); break; }
        s->state.seq      = k;
        s->state.stamp_ns = (uint64_t)now.tv_sec * 1000000000ull + (uint64_t)now.tv_nsec;
        for (int j = 0; j < N_JOINTS; j++) {
            s->state.q[j]  = 0.5 * sin(t + j);
            s->state.dq[j] = 0.5 * cos(t + j);
        }
        pthread_mutex_unlock(&s->lock);
    }
    return 0;
}
```

`consumer.c`

```c
#define _GNU_SOURCE
#include "shared.h"
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

int main(void)
{
    int fd;
    struct stat st;
    /* Startup only: wait until the object exists and has been sized (avoids SIGBUS on access). */
    for (;;) {
        fd = shm_open(SHM_NAME, O_RDWR, 0);     /* RDWR is required: locking a mutex writes to it */
        if (fd >= 0 && fstat(fd, &st) == 0 && (size_t)st.st_size >= sizeof(joint_state_shm_t)) break;
        if (fd >= 0) close(fd);
        usleep(100000);
    }

    joint_state_shm_t *s = mmap(NULL, sizeof *s, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (s == MAP_FAILED) { perror("mmap"); return 1; }
    close(fd);

    while (atomic_load_explicit(&s->magic, memory_order_acquire) != SHM_MAGIC)
        usleep(1000);
    if (s->version != 1) { fprintf(stderr, "layout version mismatch\n"); return 1; }

    for (int i = 0; i < 5; i++) {
        usleep(100000);

        joint_state_t snap;                      /* private copy: hold the lock only for the copy */
        int rc = shm_lock(&s->lock);
        if (rc != 0 && rc != EOWNERDEAD) { fprintf(stderr, "lock: %s\n", strerror(rc)); break; }
        snap = s->state;
        pthread_mutex_unlock(&s->lock);

        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        uint64_t now_ns = (uint64_t)now.tv_sec * 1000000000ull + (uint64_t)now.tv_nsec;
        printf("seq=%5llu age_us=%4llu q0=%7.4f%s\n",
               (unsigned long long)snap.seq,
               (unsigned long long)((now_ns - snap.stamp_ns) / 1000),
               snap.q[0], rc == EOWNERDEAD ? "  (recovered after owner death)" : "");
    }
    return 0;
}
```

```bash
gcc -O2 -Wall -o producer producer.c -pthread -lrt -lm
gcc -O2 -Wall -o consumer consumer.c -pthread -lrt
./producer &
./consumer
kill %1 && rm -f /dev/shm/arm_joint_state
```

**Output**

The values are illustrative and differ between runs.

```text
seq=  101 age_us= 380 q0= 0.0500
seq=  202 age_us= 412 q0= 0.1003
seq=  303 age_us= 365 q0= 0.1492
seq=  404 age_us= 398 q0= 0.1967
seq=  505 age_us= 371 q0= 0.2419
```

The `age_us` field is the data age, which is the quantity a controller should check against a freshness limit before acting on the sample.

**Key Points**

- A mutex in shared memory requires a *writable* mapping in every process that locks it. A read-only consumer cannot use it, and a buggy or compromised consumer can corrupt the region. For strict one-way channels, prefer lock-free structures (such as the triple buffer or an SPSC ring) and map the consumer side read-only where possible.
- `PTHREAD_MUTEX_ROBUST` lets the next locker learn (`EOWNERDEAD`) that the owner died while holding the lock, instead of blocking forever. The recovery code must treat the protected data as possibly half-written.
- Holding a cross-process lock while doing anything slow (logging, allocation, I/O) couples the timing of both processes. Copy out under the lock and work on the private copy.

#### Designing Data Layouts for Shared Memory

Two processes may map the same pages at different virtual addresses, and they may even be built separately.

- **No raw pointers** across processes. Store offsets relative to the region base, or indexes into fixed arrays.
- **No heap-owning or polymorphic C++ types** (`std::string`, `std::vector`, `std::function`, classes with virtual functions) in shared memory, because they hold pointers into one process's heap or code (vtables). Use fixed-size arrays and plain structs, or containers with relocatable allocators.
- Use fixed-width integer types and explicit alignment, add `static_assert(sizeof(T) == N)` checks, and keep the structure *standard-layout*. Include a magic number and a layout version that readers validate.
- Put independent hot fields on separate cache lines to avoid false sharing between the writing and reading processes.
- Treat all data read from a less trusted process as untrusted: validate ranges, lengths, and indexes, read each shared value once into a local copy, then validate and use the copy (this avoids time-of-check/time-of-use races).
- Keep the layout version and timestamp semantics part of the interface contract, so that a component upgraded independently is rejected cleanly instead of misreading data.

#### Lifecycle, Staleness, and Failure Handling

| Situation | Consequence | Mitigation |
| --- | --- | --- |
| Creator crashes | The named object persists in `/dev/shm`, possibly with stale data and a mutex left locked | Sequence/timestamp freshness checks, heartbeat, robust mutexes, supervisor cleanup at startup |
| Creator restarts and calls `shm_unlink` + `shm_open` | Old consumers still map the *old* object and never see new data | Reopen on staleness or restart signal, or reuse the object and re-initialize in place under a protocol |
| Object truncated while mapped | `SIGBUS` on access | Seal with `memfd_create` + `F_SEAL_SHRINK`, or restrict write permissions |
| Reader misses updates | Uses outdated state | Include `seq` and `stamp_ns`, define maximum age, and trigger a defined degradation on timeout |
| Leaked segments | Memory consumed in tmpfs until reboot | Named-object registry, cleanup in the supervisor, `ls -l /dev/shm` in health checks |
| Partial initialization visible | Reader uses garbage | Publish a readiness flag (magic) with release semantics after initialization |

#### Permissions and Security

- Create objects with restrictive modes (`0600` or group-restricted `0660`) and control the process `umask`. Use a dedicated user or group per trust domain.
- Shared memory bypasses the message-layer validation of DDS, sockets, and similar mechanisms, so validate contents at the boundary.
- Mandatory access control (SELinux, AppArmor) and container IPC namespaces (`--ipc=host` versus private) determine whether two processes can see the same object.
- Debuggers and profilers that can attach to a process can read its mappings, so restrict `ptrace` (for example via Yama `ptrace_scope`) on production systems.

#### Shared Memory in Python

```python
from multiprocessing import shared_memory
import numpy as np

# producer
shm = shared_memory.SharedMemory(create=True, size=8 * 6, name="joint_q")
q = np.ndarray((6,), dtype=np.float64, buffer=shm.buf)
q[:] = 0.0

# consumer (separate process)
shm2 = shared_memory.SharedMemory(name="joint_q")
q2 = np.ndarray((6,), dtype=np.float64, buffer=shm2.buf)

# cleanup: every process calls close(); exactly one process calls unlink()
shm2.close()
shm.close()
shm.unlink()
```

The module provides no synchronization, so combine it with a lock or a sequence/flag protocol. In older Python versions, the resource tracker can unlink a segment when an attaching process exits. Python 3.13 added a `track` parameter to control that. Check the documentation for the interpreter in use.

### Application in ROS 2

In ROS 2, a *node* is a logical unit, and a *process* is a deployment decision. The same node code can run in its own process or be loaded as a *component* into a shared container process.

| Deployment | Communication path | Isolation | Latency | Typical choice |
| --- | --- | --- | --- | --- |
| One node per process | Middleware (DDS) over shared memory or network | Fault isolation per node | Higher | Drivers, safety-relevant or untrusted components |
| Composed nodes in one process (component container) | Intra-process communication (pointer hand-off, no serialization) | Shared fate | Lowest | Tightly coupled pipelines (for example camera to rectification to detector) |
| Separate processes with middleware shared memory | Zero-copy via loaned messages or data-sharing features | Per-process | Low | Large messages between isolated processes |

**Executors, callback groups, and threads**

An *executor* is the ROS 2 object that runs callbacks (timers, subscriptions, services) on one or more threads.

| Element | Behavior |
| --- | --- |
| `SingleThreadedExecutor` | One thread runs callbacks one at a time. Simple, no data races between callbacks. |
| `MultiThreadedExecutor` | A pool of threads runs callbacks, constrained by callback groups. |
| Mutually exclusive callback group | Callbacks of the group never run concurrently. |
| Reentrant callback group | Callbacks of the group (even the same one) may run concurrently, so shared state needs protection. |
| Static/events-based executors | Variants that reduce per-cycle overhead. Availability and maturity depend on the ROS 2 distribution. |

**Example**

```cpp
#include <chrono>
#include <geometry_msgs/msg/pose_stamped.hpp>
#include <rclcpp/rclcpp.hpp>
// TripleBuffer<T> as defined in the previous section of this reference

using namespace std::chrono_literals;

struct Target { double x, y, z; };

class Controller : public rclcpp::Node {
public:
    Controller() : Node("controller")
    {
        cg_ctrl_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
        cg_perc_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);

        rclcpp::SubscriptionOptions opts;
        opts.callback_group = cg_perc_;
        sub_ = create_subscription<geometry_msgs::msg::PoseStamped>(
            "target_pose", rclcpp::SensorDataQoS(),
            [this](geometry_msgs::msg::PoseStamped::ConstSharedPtr m) {
                target_.publish(Target{m->pose.position.x, m->pose.position.y, m->pose.position.z});
            },
            opts);

        timer_ = create_wall_timer(1ms, [this] {
            Target t;
            if (target_.poll(t)) last_ = t;      // wait-free read of the newest target
            control_step(last_);                 // never blocked by the perception callback
        }, cg_ctrl_);
    }

private:
    void control_step(const Target&) { /* compute and send commands */ }

    rclcpp::CallbackGroup::SharedPtr cg_ctrl_, cg_perc_;
    rclcpp::Subscription<geometry_msgs::msg::PoseStamped>::SharedPtr sub_;
    rclcpp::TimerBase::SharedPtr timer_;
    TripleBuffer<Target> target_;                // one producer callback group, one consumer callback group
    Target last_{};
};

int main(int argc, char** argv)
{
    rclcpp::init(argc, argv);
    auto node = std::make_shared<Controller>();
    rclcpp::executors::MultiThreadedExecutor exec(rclcpp::ExecutorOptions(), 2);
    exec.add_node(node);
    exec.spin();
    rclcpp::shutdown();
}
```

Each callback group is mutually exclusive, so each side of the triple buffer is accessed by one callback at a time. The executor may run successive callbacks of a group on different threads, which is fine as long as those callbacks never overlap.

**Key Points**

- A 1 kHz timer callback on a general-purpose executor inherits the executor's jitter (callback queuing, other callbacks, middleware threads). Hard real-time control is usually placed in a dedicated thread or process with its own scheduling, and ROS 2 is used for the non-critical interfaces.
- Intra-process communication (`NodeOptions().use_intra_process_comms(true)`) avoids serialization when publisher and subscriber live in the same process and messages are published as `std::unique_ptr`. Behavior with different QoS settings and middleware options varies by distribution.
- *Loaned messages* allow a publisher to write directly into middleware-owned (potentially shared) memory for fixed-size message types:

```cpp
auto pub = node->create_publisher<MyFixedSizeMsg>("cmd", rclcpp::QoS(1));
if (pub->can_loan_messages()) {
    auto loaned = pub->borrow_loaned_message();
    loaned.get().value = 42.0;
    pub->publish(std::move(loaned));
} else {
    MyFixedSizeMsg msg;
    msg.value = 42.0;
    pub->publish(msg);
}
```

Zero-copy depends on the RMW implementation and its configuration (for example Eclipse iceoryx-based shared-memory transports or vendor data-sharing features), and on message types without dynamically sized fields. Verify support in the distribution and middleware in use.

- Real-time nodes should avoid `RCLCPP_INFO` and dynamic allocation in the control path, and should use pre-allocated messages.

### Beyond Linux: RTOS and Heterogeneous Shared Memory

| Platform | Execution units | Shared memory model | Isolation mechanism |
| --- | --- | --- | --- |
| Microcontroller RTOS (FreeRTOS, Zephyr) | Tasks/threads in one flat address space | All tasks see all RAM by default | Optional MPU: FreeRTOS-MPU restricted tasks, Zephyr user-mode threads with memory domains |
| Cortex-A + Cortex-M/R heterogeneous SoC (asymmetric multiprocessing, AMP) | Linux plus an RTOS on another core | Reserved RAM region shared by both, plus mailboxes/hardware semaphores | Memory attributes and firmware configuration, OpenAMP/RPMsg message protocol over virtio rings |
| Hypervisor-partitioned SoC | Guest operating systems | Explicitly mapped shared regions | Stage-2 MMU and IOMMU |
| PLC runtime (IEC 61131-3) | Cyclic tasks with fixed cycle times | Process image and global variables | Vendor runtime, task priorities, separate safety runtime |

Rules for AMP shared memory:

- Two cores may not be cache-coherent with each other. Map the shared region as non-cacheable (or device/normal non-cached memory), or perform explicit cache clean and invalidate operations plus memory barriers around each hand-off.
- Atomic read-modify-write instructions may not work across masters with different interconnect paths, so use the SoC's hardware semaphore or mailbox unit for mutual exclusion and signaling [Unverified, depends on the SoC reference manual].
- Endianness, struct padding, and alignment differ between toolchains for different cores, so define the shared layout with fixed-width types and explicit padding, and generate it from one header compiled by both sides.
- Use one-directional ring buffers with a single writer per index, and keep the higher-criticality side from ever waiting on the lower-criticality side.

### Architecture Patterns

```mermaid
flowchart LR
    subgraph RTP["RT process: SCHED_FIFO on isolated cores"]
        T1["Control thread, 1 kHz"]
        T2["Fieldbus cyclic thread"]
    end
    subgraph NRT["Non-RT process: ROS 2 perception and planning"]
        E1["Executor thread A"]
        E2["Executor thread B"]
    end
    subgraph SUP["Supervisor: systemd or launch"]
        S1["Health monitoring and restart"]
    end
    SHM[("Shared memory: lock-free channels")]
    NRT -->|"setpoints via triple buffer"| SHM
    SHM -->|"latest setpoint"| RTP
    RTP -->|"state and heartbeat"| SHM
    SHM -->|"state for planning"| NRT
    SUP -.->|"watch heartbeat, restart on failure"| NRT
    SUP -.->|"watch heartbeat, safe state on failure"| RTP
```

```mermaid
flowchart TD
    A[New software component] --> B{Must a crash in it be contained?}
    B -- Yes --> C[Separate process]
    B -- No --> D{Tight latency coupling with another component?}
    D -- Yes --> E[Same process, separate threads]
    D -- No --> F[Prefer a separate process for fault isolation]
    C --> G{Large data or high rate?}
    G -- Yes --> H[Shared memory with zero-copy channel]
    G -- No --> I[Sockets or DDS message passing]
    E --> J[Share state through lock-free structures or PI mutexes]
```

| Pattern | Strengths | Weaknesses |
| --- | --- | --- |
| Monolithic multi-threaded process | Lowest latency, simple data sharing | One fault kills everything, large validation scope |
| Process per component with message passing | Fault containment, language freedom, independent updates | Copy and serialization cost, more moving parts |
| Process per component with shared memory | Near-zero copy, fault containment | Layout coupling, cleanup and staleness handling, weaker isolation of the shared region itself |
| Real-time process plus non-real-time processes | Clean timing domain, simple priority story | Requires a disciplined one-way interface |
| Separate hardware or partitions for safety functions | Strongest independence | Cost, integration effort |

### Diagnostics and Tooling

| Question | Tool or command |
| --- | --- |
| Which threads exist, with policy, priority, and core? | `ps -eLo pid,tid,cls,rtprio,psr,comm`, `top -H` |
| Set or check scheduling and affinity | `chrt -p PID`, `chrt -f 80 cmd`, `taskset -cp PID` |
| Is memory locked, and how much? | `grep -E 'VmLck |
| What is mapped, and what is shared? | `pmap -x PID`, `/proc/PID/maps`, `/proc/PID/smaps_rollup` (compare Rss and Pss) |
| Which shared-memory objects exist? | `ls -l /dev/shm`, `lsof /dev/shm/*` |
| System V segments and semaphores | `ipcs -m -s` |
| Are there page faults in the real-time path? | `getrusage(RUSAGE_THREAD)`, `ps -o maj_flt,min_flt`, `perf stat -e page-faults` |
| What are all threads doing now? | `gdb -p PID`, then `thread apply all bt` |
| Which syscalls block? | `strace -f -tt -T -p PID` (intrusive) |
| Data races | ThreadSanitizer (`-fsanitize=thread`), Valgrind Helgrind, Clang `-Wthread-safety` annotations |
| Scheduling and lock-wait latency | ftrace/`trace-cmd`, `perf sched`, LTTng, `ros2_tracing` |
| Cache-line contention | `perf c2c` |

ThreadSanitizer analyzes one process. It cannot observe accesses made by another process to shared memory, so cross-process protocols need explicit testing (fault injection, stress tests, and model checking of the protocol).

Detecting unexpected page faults inside a real-time section during testing:

```c
#define _GNU_SOURCE
#include <sys/resource.h>

struct rusage r0, r1;
getrusage(RUSAGE_THREAD, &r0);
/* ... execute one control cycle ... */
getrusage(RUSAGE_THREAD, &r1);
if (r1.ru_minflt != r0.ru_minflt || r1.ru_majflt != r0.ru_majflt) {
    /* a page fault occurred inside the real-time section: record it through a non-blocking path */
}
```

Because `getrusage` is a system call, use it in test builds or sampled checks rather than on every cycle of a fast loop.

### Common Pitfalls

- Reading or writing a multi-word struct shared between threads without synchronization, and getting torn data that is correct "most of the time".
- Creating a thread with `SCHED_FIFO` attributes but forgetting `PTHREAD_EXPLICIT_SCHED`, so the policy is silently inherited instead.
- Using default mutexes (no priority inheritance) between real-time and non-real-time threads.
- Calling `malloc`, `new`, `printf`, or logging libraries from a real-time thread, or taking a lock a non-real-time thread can hold for a long time.
- Skipping `mlockall` and stack/heap pre-faulting, so first-touch page faults appear as rare latency spikes.
- Assuming `std::atomic<LargeStruct>` is lock-free.
- Using `volatile` as a synchronization mechanism.
- Busy-waiting (spinning) on a flag in a real-time thread without a bounded loop, starving other threads on the same core.
- Calling `fork()` in a multi-threaded process and then running non-async-signal-safe code in the child.
- Storing pointers, `std::string`, `std::vector`, or vtable-bearing objects in shared memory.
- Letting a consumer map a shared region read-write when a read-only mapping and lock-free protocol would do.
- Forgetting that a process-shared mutex in a region that one process can corrupt becomes a shared failure point.
- Ignoring creator restarts, stale data, leaked `/dev/shm` objects, and `SIGBUS` from truncated mappings.
- Skipping layout versioning, so an independently updated component misreads the region.
- Putting false-shared counters or flags in the same cache line as hot data.
- Using more runnable threads than cores on the real-time cores, or leaving IRQs and housekeeping on them.
- Testing only on an idle system and with a single thread or process instance.
- Letting a supervisor be part of the component it supervises.

### Design Checklist

1. Decide process boundaries from fault-containment and trust requirements first, then optimize latency within those boundaries.
2. Give each periodic real-time activity a dedicated thread with explicit scheduling policy, priority, affinity, and stack size, created with explicit scheduling attributes.
3. Lock memory (`mlockall`), pre-fault stacks, pre-allocate heap and buffers, and keep the real-time path free of allocation, blocking I/O, and unbounded loops.
4. Choose data hand-off structures deliberately: lock-free latest-value (triple buffer or seqlock), bounded SPSC queues for events, and priority-inheriting mutexes only for short, bounded critical sections.
5. Define lock ordering, forbid callbacks and I/O under locks, and document which thread owns each piece of mutable state.
6. For inter-process shared memory, define a versioned, pointer-free, standard-layout structure with a readiness flag, sequence number, and timestamp.
7. Specify freshness limits and the degradation behavior for stale or missing data, with the reaction owned by a higher-integrity component.
8. Handle creator restart, peer death (robust mutexes or lock-free protocols), object cleanup, and truncation protection (sealing, permissions).
9. Restrict permissions, validate all data from less trusted processes, and run components with least privilege (capabilities instead of root).
10. Isolate cores (`isolcpus`, IRQ affinity), set real-time limits (`rtprio`, `memlock`), and configure a supervisor and watchdog with a defined safe state.
11. Verify with ThreadSanitizer for in-process races, stress and fault-injection tests for cross-process protocols, latency tracing under worst-case load, and page-fault checks in the real-time loop.
12. Keep the tested configuration (kernel, scheduler settings, layout version) identical to the deployed one, and re-run timing tests after any change.

**Conclusion**

Threads give cheap, implicit sharing and demand discipline, while processes give fault containment and demand explicit communication. Shared memory connects the two worlds at the lowest latency, but it moves responsibility for synchronization, layout compatibility, staleness, and failure recovery into your design. A sound robotics architecture usually keeps hard real-time activities in dedicated, tuned threads (priority-inheriting or lock-free hand-offs, locked and pre-faulted memory, isolated cores), separates untrusted or complex components into their own processes, connects them through bounded one-way channels with freshness checks, and places a supervisor in the highest-integrity position to detect failure and drive the system to a safe state.

**Related Topics**

- Real-time scheduling policies: `SCHED_FIFO`, `SCHED_RR`, `SCHED_DEADLINE`
- Lock-free and wait-free data structures (SPSC/MPMC queues, seqlocks, RCU)
- C++ memory model and atomics in depth
- Linux virtual memory: page faults, copy-on-write, huge pages, NUMA
- PREEMPT_RT, CPU isolation, and IRQ affinity
- Real-time ROS 2: executors, callback groups, and zero-copy transports
- Eclipse iceoryx and middleware shared-memory transports
- Message-passing concurrency and actor models
- Inter-processor communication with OpenAMP and RPMsg
- Mixed-criticality systems and hypervisor partitioning
- Watchdogs, health monitoring, and supervision trees
- Concurrency testing: ThreadSanitizer, model checking, and fault injection