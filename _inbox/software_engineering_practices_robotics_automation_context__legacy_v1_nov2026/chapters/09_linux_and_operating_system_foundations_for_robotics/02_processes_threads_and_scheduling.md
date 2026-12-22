## Processes, Threads, and Scheduling


A **process** is an instance of a running program with its own virtual address space, file descriptor table, and credentials. A **thread** is a schedulable unit of execution inside a process that shares the process's address space and resources with its sibling threads. The **scheduler** is the kernel component that decides which runnable thread gets a CPU core, for how long, and in what order. In robotics and automation software, these three concepts determine whether a control loop meets its deadline, whether a perception pipeline starves a motion controller of CPU time, and whether a fault in one component can corrupt another. Behavior described here targets the Linux kernel (mainly 5.x and 6.x series) on common architectures; details vary by kernel version, configuration, and hardware.

### 1. Processes

#### 1.1 What a Process Contains

| Component | Description |
| --- | --- |
| Virtual address space | Private mapping of code, data, heap, stack, memory-mapped files, and shared libraries |
| Process ID (PID) | Unique identifier within a PID namespace |
| Parent PID (PPID) | Identifier of the creating process |
| Credentials | Real, effective, and saved user and group IDs; supplementary groups; capabilities |
| File descriptor table | Open files, sockets, pipes, and device handles |
| Signal dispositions | Handlers, blocked signals, and pending signals |
| Working directory and root | Current directory and filesystem root (`chroot`, mount namespace) |
| Environment and arguments | `environ` and `argv` |
| Resource limits | Values from `setrlimit` (`ulimit`) |
| Scheduling attributes | Policy, priority, CPU affinity, cgroup membership |
| Namespaces and cgroups | Isolation and resource-control membership |

**Key Points**

- In the Linux kernel, both processes and threads are represented by a `task_struct`; the difference lies in which resources are shared (see section 2.2).
- Each process has a **thread group**; the PID visible to user space (`getpid()`) is the thread group ID (TGID), and each thread has its own kernel thread ID (TID, from `gettid()`).
- Memory is isolated between processes by the MMU, so a wild pointer in one process cannot directly corrupt another.

#### 1.2 Process Memory Layout (Typical x86-64 Linux)

```mermaid
flowchart TB
    A["High addresses: kernel space (not directly accessible)"]
    B["Stack (grows downward), one per thread"]
    C["Memory-mapped region: shared libraries, mmap files, thread stacks"]
    D["Heap (grows upward via brk / mmap)"]
    E["BSS: zero-initialized globals"]
    F["Data: initialized globals"]
    G["Text: executable code (read-only)"]
    A --> B --> C --> D --> E --> F --> G
```

```bash
cat /proc/self/maps | head -n 12      # mappings of the current process
pmap -x <pid> | tail -n 5              # summary of a process's memory
readelf -l /bin/ls | head -n 20        # program headers of an executable
```

Address space layout randomization (ASLR) shifts these regions on each run by default, so exact addresses vary.

#### 1.3 Process Lifecycle

```mermaid
stateDiagram-v2
    [*] --> New: fork / clone
    New --> Runnable: ready to run
    Runnable --> Running: scheduler dispatches
    Running --> Runnable: preempted or time slice ends
    Running --> Sleeping: waits for I/O, lock, timer
    Sleeping --> Runnable: event arrives
    Running --> Stopped: SIGSTOP / SIGTSTP
    Stopped --> Runnable: SIGCONT
    Running --> Zombie: exit
    Zombie --> [*]: parent calls wait
```

| State (`ps` STAT) | Meaning |
| --- | --- |
| `R` | Running or runnable (on a run queue) |
| `S` | Interruptible sleep (waiting for an event; can receive signals) |
| `D` | Uninterruptible sleep (usually waiting on I/O; ignores most signals) |
| `T` | Stopped by a job control signal or a tracer |
| `Z` | Zombie: exited, but the parent has not yet collected its exit status |
| `I` | Idle kernel thread |

Extra flags in `ps` output include `<` (high priority), `N` (low priority), `s` (session leader), `l` (multi-threaded), and `+` (foreground process group).

#### 1.4 Creating Processes: `fork`, `exec`, `wait`

`fork()` creates a child process that is a copy of the parent. Linux implements this efficiently with **copy-on-write** (COW): pages are shared read-only until either process writes to them. `exec()` replaces the current process image with a new program. `wait()` and `waitpid()` let the parent collect the child's exit status.

```c
#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
    pid_t pid = fork();
    if (pid < 0) {
        perror("fork");
        return EXIT_FAILURE;
    }
    if (pid == 0) {
        /* child */
        execlp("echo", "echo", "hello from child", (char *)NULL);
        perror("execlp");          /* reached only if exec fails */
        _exit(127);
    }
    /* parent */
    int status = 0;
    if (waitpid(pid, &status, 0) < 0) {
        perror("waitpid");
        return EXIT_FAILURE;
    }
    if (WIFEXITED(status)) {
        printf("child exited with %d\n", WEXITSTATUS(status));
    } else if (WIFSIGNALED(status)) {
        printf("child killed by signal %d\n", WTERMSIG(status));
    }
    return EXIT_SUCCESS;
}
```

**Output**

```text
hello from child
child exited with 0
```

**Key Points**

- If a parent does not `wait()`, the child remains a zombie. If the parent exits first, the child is re-parented to PID 1 (or a subreaper) which reaps it.
- Use `posix_spawn()` or `vfork()`-based helpers where `fork()` cost or multithreaded safety is a concern. After `fork()` in a multithreaded program, only async-signal-safe functions should be called in the child before `exec`.
- Set `FD_CLOEXEC` (or `O_CLOEXEC`) on descriptors that must not leak into child programs, for example a handle to a motor controller.

#### 1.5 Inspecting Processes

```bash
ps -eo pid,ppid,tid,stat,ni,pri,psr,pcpu,pmem,comm --sort=-pcpu | head
ps -eLf | head                          # one line per thread (LWP column)
pstree -p -a $$                         # process tree from the current shell
cat /proc/<pid>/status                  # state, threads, memory, context switches
cat /proc/<pid>/sched                   # scheduler statistics (needs CONFIG_SCHED_DEBUG)
ls -l /proc/<pid>/fd                    # open descriptors
cat /proc/<pid>/limits                  # resource limits
cat /proc/<pid>/cgroup                  # cgroup membership
```

In `/proc/<pid>/status`, `voluntary_ctxt_switches` counts times the task blocked, and `nonvoluntary_ctxt_switches` counts times it was preempted. A high nonvoluntary count on a control thread suggests CPU contention.

### 2. Threads

#### 2.1 Process vs. Thread

| Aspect | Process | Thread |
| --- | --- | --- |
| Address space | Private | Shared with the thread group |
| File descriptors | Private (copied on `fork`) | Shared |
| Stack | One per thread; the main thread has the initial stack | Private per thread |
| Registers and program counter | Private | Private |
| Creation cost | Higher | Lower |
| Communication | IPC (pipes, sockets, shared memory) | Direct memory access with synchronization |
| Fault isolation | Strong | Weak; a crash or memory corruption can take down the whole process |
| Scheduling | Each schedulable entity is a task | Each thread is scheduled independently by the kernel |

#### 2.2 Linux Implementation

Linux implements threads using the `clone()` system call with flags that control sharing. POSIX threads (`pthreads`, provided by glibc's NPTL) build on top of it. Threads are scheduled 1:1, meaning each user thread maps to one kernel task.

| `clone` flag | Effect when set |
| --- | --- |
| `CLONE_VM` | Share the address space |
| `CLONE_FILES` | Share the file descriptor table |
| `CLONE_FS` | Share the working directory and root |
| `CLONE_SIGHAND` | Share signal handlers |
| `CLONE_THREAD` | Place the task in the caller's thread group |
| `CLONE_NEWNS`, `CLONE_NEWPID`, `CLONE_NEWNET` and others | Create new namespaces (used by containers) |

#### 2.3 Creating Threads with POSIX Threads

```c
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {
    int id;
    long iterations;
} worker_arg_t;

static long counter = 0;
static pthread_mutex_t counter_lock = PTHREAD_MUTEX_INITIALIZER;

static void *worker(void *p) {
    worker_arg_t *arg = p;
    for (long i = 0; i < arg->iterations; i++) {
        pthread_mutex_lock(&counter_lock);
        counter++;
        pthread_mutex_unlock(&counter_lock);
    }
    return NULL;
}

int main(void) {
    enum { N = 4 };
    pthread_t threads[N];
    worker_arg_t args[N];

    for (int i = 0; i < N; i++) {
        args[i] = (worker_arg_t){ .id = i, .iterations = 100000 };
        int rc = pthread_create(&threads[i], NULL, worker, &args[i]);
        if (rc != 0) {
            fprintf(stderr, "pthread_create: %d\n", rc);
            return EXIT_FAILURE;
        }
    }
    for (int i = 0; i < N; i++) {
        pthread_join(threads[i], NULL);
    }
    printf("counter = %ld\n", counter);
    return EXIT_SUCCESS;
}
```

```bash
gcc -O2 -pthread -o counter counter.c && ./counter
```

**Output**

```text
counter = 400000
```

Removing the mutex would produce a data race with an undefined result; the value would typically fall below 400000 and vary between runs.

#### 2.4 Threads in Python and C++

```python
import threading
import time

def sample_sensor(name: str, period_s: float, stop: threading.Event) -> None:
    while not stop.is_set():
        # read sensor here
        time.sleep(period_s)

stop = threading.Event()
threads = [
    threading.Thread(target=sample_sensor, args=("imu", 0.005, stop), daemon=True),
    threading.Thread(target=sample_sensor, args=("lidar", 0.1, stop), daemon=True),
]
for t in threads:
    t.start()
time.sleep(1.0)
stop.set()
for t in threads:
    t.join()
```

**Note:** In CPython, the Global Interpreter Lock (GIL) allows only one thread to execute Python bytecode at a time in standard builds, so Python threads help with I/O-bound work but not CPU-bound work. Use `multiprocessing`, native extensions that release the GIL, or free-threaded builds where supported [Unverified: availability and maturity of free-threaded CPython builds depend on the interpreter version]. Python is generally unsuitable for hard real-time loops.

```cpp
#include <atomic>
#include <chrono>
#include <iostream>
#include <thread>

int main() {
    std::atomic<bool> running{true};
    std::atomic<long> ticks{0};

    std::thread t([&] {
        while (running.load(std::memory_order_relaxed)) {
            ticks.fetch_add(1, std::memory_order_relaxed);
            std::this_thread::sleep_for(std::chrono::milliseconds(1));
        }
    });

    std::this_thread::sleep_for(std::chrono::milliseconds(100));
    running = false;
    t.join();
    std::cout << "ticks ~ " << ticks.load() << "\n";
}
```

#### 2.5 Thread Safety and Synchronization

| Primitive | Purpose | Notes |
| --- | --- | --- |
| Mutex (`pthread_mutex_t`, `std::mutex`) | Mutual exclusion | Keep critical sections short |
| Condition variable | Wait for a predicate | Always re-check the predicate in a loop (spurious wakeups) |
| Semaphore | Counting resource or signaling | POSIX `sem_t` |
| Read-write lock | Many readers, one writer | Writer starvation possible depending on policy |
| Spinlock | Busy-wait lock | Only for very short sections on multicore; wasteful otherwise |
| Atomic operations | Lock-free updates | Memory ordering must be chosen correctly |
| Barrier | Rendezvous of N threads |  |
| Futex | Kernel primitive underlying most user-space locks | Used through library wrappers |

**Common hazards**

| Hazard | Description | Mitigation |
| --- | --- | --- |
| Data race | Unsynchronized access to shared data with at least one writer | Locks, atomics, immutable data, thread sanitizer |
| Deadlock | Threads wait on each other's locks forever | Consistent lock ordering, `try_lock` with timeouts, fewer locks |
| Livelock | Threads keep changing state without progress | Backoff strategies |
| Starvation | A thread never obtains a resource | Fair locks, priority design |
| **Priority inversion** | A high-priority thread waits for a lock held by a low-priority thread that a medium-priority thread preempts | Priority inheritance mutexes |
| Lost wakeup | Signal sent before the waiter waits | Use predicates with condition variables |

```bash
gcc -g -O1 -fsanitize=thread -pthread -o counter_tsan counter.c   # detect data races
valgrind --tool=helgrind ./counter                                # alternative race detector
```

Enable priority inheritance for mutexes shared between real-time and non-real-time threads:

```c
pthread_mutexattr_t attr;
pthread_mutexattr_init(&attr);
pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
pthread_mutex_t m;
pthread_mutex_init(&m, &attr);
```

### 3. Inter-Process Communication (IPC)

| Mechanism | Characteristics | Typical robotics use |
| --- | --- | --- |
| Pipes and FIFOs | Byte streams, kernel buffered | Shell pipelines, simple parent-child data |
| Unix domain sockets | Stream or datagram, credential passing, fd passing | Local services, daemons |
| TCP/UDP sockets | Network-transparent | Distributed nodes, telemetry |
| POSIX shared memory (`shm_open`, `mmap`) | Zero-copy, needs external synchronization | High-rate sensor buffers, images |
| POSIX message queues | Prioritized messages, bounded | Command dispatch |
| Signals | Asynchronous notifications | Shutdown, reload |
| `eventfd`, `timerfd`, `signalfd` | File-descriptor-based events | Event loops (`epoll`) |
| Middleware (ROS 2 / DDS, MQTT, gRPC) | Publish-subscribe or RPC layers | Component communication |

```bash
ls -l /dev/shm                 # POSIX shared memory objects
ipcs -a                        # System V IPC objects
ss -xlp                        # Unix domain sockets
```

Where deterministic latency matters, prefer preallocated shared memory or lock-free ring buffers over dynamically allocated messages, and avoid page faults and heap allocation in the time-critical path.

### 4. Linux Scheduling

#### 4.1 Scheduler Goals and Structure

The scheduler balances **throughput**, **fairness**, **latency**, and **energy use**. Each CPU core has its own run queue. Load balancing migrates tasks between cores. The kernel supports several **scheduling classes**, checked in strict priority order:

| Class (highest to lowest) | Policies | Purpose |
| --- | --- | --- |
| Stop | (internal) | CPU stop and migration work |
| Deadline | `SCHED_DEADLINE` | Tasks with explicit runtime, deadline, and period |
| Real-time | `SCHED_FIFO`, `SCHED_RR` | Fixed-priority real-time tasks |
| Fair | `SCHED_OTHER` (`SCHED_NORMAL`), `SCHED_BATCH`, `SCHED_IDLE` | General-purpose time-sharing |
| Idle | (internal) | Runs when nothing else is runnable |

```mermaid
flowchart TD
    A[CPU needs next task] --> B{Deadline task runnable?}
    B -- Yes --> C[Run SCHED_DEADLINE task: earliest deadline first]
    B -- No --> D{Real-time task runnable?}
    D -- Yes --> E[Run highest-priority SCHED_FIFO / SCHED_RR task]
    D -- No --> F{Fair task runnable?}
    F -- Yes --> G[Run task chosen by fair scheduler]
    F -- No --> H[Run idle task]
```

#### 4.2 The Fair Scheduler (`SCHED_OTHER`)

For normal tasks, Linux has used the **Completely Fair Scheduler (CFS)** since kernel 2.6.23. In newer kernels (6.6 onward) it has been replaced by **EEVDF** (Earliest Eligible Virtual Deadline First) for the fair class [Unverified: exact behavior and tunables depend on the kernel version in use; check the running kernel's documentation]. The shared conceptual model is proportional sharing by weight:

- Each task has a **weight** derived from its **nice** value.
- The scheduler tracks how much CPU time each task has received, scaled by weight (virtual runtime).
- Tasks that received less than their share are favored.

Nice values range from $-20$ (highest priority) to $+19$ (lowest). Each nice step changes weight by about 25 percent, so a task at nice $n$ has a weight approximately proportional to:

$$w(n) \approx \frac{1024}{1.25^{\,n}}$$

The approximate fraction of CPU time a task receives when competing on one core with other runnable fair tasks is:

$$\text{share}_i = \frac{w_i}{\sum_j w_j}$$

**Example:** two CPU-bound tasks at nice 0 and nice 5 share a core in the ratio $1024 : 1024/1.25^5 \approx 1024 : 335$, giving the nice-0 task about 75 percent.

```bash
nice -n 10 ./batch_analysis                # start with lower priority
renice -n 5 -p <pid>                       # change a running process (all threads of that PID entry)
renice -n 5 -u simulator                   # by user
ionice -c2 -n7 ./batch_analysis            # lower I/O priority (best-effort class, level 7)
```

Raising priority (negative nice) requires privileges (`CAP_SYS_NICE`) or a suitable `RLIMIT_NICE`.

#### 4.3 Real-Time Policies

| Policy | Behavior | Priority range |
| --- | --- | --- |
| `SCHED_FIFO` | Runs until it blocks, yields, or is preempted by a higher real-time priority; no time slice among equal priorities | 1 (lowest) to 99 (highest) |
| `SCHED_RR` | Like FIFO but tasks of equal priority rotate with a time slice | 1 to 99 |
| `SCHED_DEADLINE` | Constant-bandwidth server with EDF; declared runtime, deadline, period | Not priority based |

Real-time policy tasks always preempt all `SCHED_OTHER` tasks. A `SCHED_FIFO` task that never blocks can **monopolize a core** and, if it is not confined or throttled, make the system unresponsive.

Linux provides **real-time throttling** to protect against this:

```bash
cat /proc/sys/kernel/sched_rt_period_us     # default 1000000 (1 second)
cat /proc/sys/kernel/sched_rt_runtime_us    # default 950000; -1 disables throttling
```

With defaults, real-time tasks are limited to 95 percent of each period across the system. Disabling throttling (`-1`) removes that protection and should only be done on systems with careful design and an independent watchdog. Behavior with cgroups (`cpu.rt_runtime_us` under cgroup v1) differs from cgroup v2, where real-time group scheduling is limited [Unverified: depends on kernel configuration].

**Setting policies from the shell**

```bash
chrt -p <pid>                       # show current policy and priority
sudo chrt -f 80 ./control_loop      # start under SCHED_FIFO priority 80
sudo chrt -r 50 ./telemetry         # SCHED_RR priority 50
sudo chrt -f -p 70 <pid>            # change a running process
sudo chrt -d --sched-runtime 2000000 --sched-deadline 5000000 --sched-period 10000000 0 ./ctl
```

The last example uses `SCHED_DEADLINE` values in nanoseconds: runtime 2 ms, deadline 5 ms, period 10 ms. The kernel performs admission control and rejects sets that exceed schedulable capacity.

**Setting policies from C**

```c
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>

static int make_realtime(int priority, int cpu) {
    struct sched_param sp = { .sched_priority = priority };
    int rc = pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp);
    if (rc != 0) {
        fprintf(stderr, "setschedparam: %s\n", strerror(rc));
        return -1;
    }
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    rc = pthread_setaffinity_np(pthread_self(), sizeof(set), &set);
    if (rc != 0) {
        fprintf(stderr, "setaffinity: %s\n", strerror(rc));
        return -1;
    }
    /* Prevent page faults from paging memory out or lazily mapping it */
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return -1;
    }
    return 0;
}
```

**Permissions:** Non-root users need `CAP_SYS_NICE` or an `RLIMIT_RTPRIO` allowance, commonly granted through `/etc/security/limits.d/`:

```text
# /etc/security/limits.d/99-realtime.conf
@realtime   -   rtprio    95
@realtime   -   memlock   unlimited
@realtime   -   nice      -15
```

The user must belong to the group and start a new login session. Under `systemd` services, use `LimitRTPRIO=`, `LimitMEMLOCK=`, `CPUSchedulingPolicy=`, `CPUSchedulingPriority=`, and `CPUAffinity=`.

```ini
# /etc/systemd/system/control-loop.service (excerpt)
[Service]
ExecStart=/opt/robot/bin/control_loop
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
LimitRTPRIO=95
LimitMEMLOCK=infinity
Restart=on-failure
```

#### 4.4 Priority Number Conventions

Kernel internal priorities differ from the values shown by tools, which is a frequent source of confusion.

| Tool | Real-time priority display | Note |
| --- | --- | --- |
| `chrt`, `sched_setscheduler` | 1 to 99, higher is more important | User-space API |
| `ps -o rtprio` | 1 to 99 | Same scale |
| `ps -o pri` | Derived value; meaning differs between options | Read the manual for the exact formula |
| `top` PR column | `-` followed by number or `rt` for real-time | Format varies by version |
| Kernel internal (`prio`) | 0 to 99 real-time (inverted, lower is more important), 100 to 139 for normal tasks | Kernel-internal representation |

#### 4.5 CPU Affinity and Isolation

```bash
taskset -cp <pid>                   # show affinity of a process
taskset -c 2,3 ./planner            # start pinned to cores 2 and 3
taskset -cp 2 <tid>                 # pin a specific thread (use the TID)
lscpu -e                            # CPU topology (cores, sockets, NUMA nodes)
cat /sys/devices/system/cpu/isolated
```

| Technique | Purpose | Notes |
| --- | --- | --- |
| Affinity (`taskset`, `sched_setaffinity`) | Restrict where tasks may run | Improves cache locality and predictability |
| `isolcpus=` kernel parameter | Exclude cores from general scheduling | Deprecated in favor of cpusets and `cpuset` isolated partitions in some contexts; behavior varies by kernel version |
| `nohz_full=` | Reduce timer ticks on busy cores | Requires kernel support and careful setup |
| `rcu_nocbs=` | Offload RCU callbacks from selected cores | Reduces jitter |
| IRQ affinity (`/proc/irq/*/smp_affinity`) | Move interrupt handling away from real-time cores | Some IRQs cannot be moved |
| `irqbalance` | Automatic IRQ distribution | Often disabled or configured on real-time systems |
| cgroup cpusets | Runtime partitioning of cores | Preferred for dynamic setups |

```bash
# Example boot parameters for cores 2 and 3 (bootloader configuration)
# isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3

# Move an IRQ to core 0 (mask is a hexadecimal bitmap)
echo 1 | sudo tee /proc/irq/45/smp_affinity
```

#### 4.6 Control Groups (cgroups) for Resource Governance

cgroups limit and account for CPU, memory, I/O, and process counts. Modern distributions use **cgroup v2** (unified hierarchy) by default.

```bash
stat -fc %T /sys/fs/cgroup           # cgroup2fs indicates cgroup v2
systemd-cgls                          # tree of systemd-managed cgroups
systemd-cgtop                         # live per-cgroup resource usage
```

```bash
# Run a command with CPU and memory limits via systemd (transient scope)
systemd-run --scope -p CPUQuota=50% -p MemoryMax=512M ./batch_analysis
```

```ini
# Service-level limits
[Service]
CPUWeight=200
CPUQuota=150%
MemoryMax=1G
TasksMax=200
```

`CPUWeight` sets relative share under contention, `CPUQuota` sets a hard cap (100 percent equals one core), and `MemoryMax` triggers the out-of-memory killer within the group when exceeded. Containers use the same mechanisms via namespaces and cgroups.

### 5. Preemption Models, Latency, and Real-Time Linux

#### 5.1 Kernel Preemption Models

| Model | Description | Suits |
| --- | --- | --- |
| `PREEMPT_NONE` | Kernel code is not preempted except at explicit points | Servers focused on throughput |
| `PREEMPT_VOLUNTARY` | Additional preemption points in kernel code | Desktop defaults on some distributions |
| `PREEMPT` (low-latency desktop) | Preemptible kernel except in critical sections | Interactive systems |
| `PREEMPT_RT` | Nearly fully preemptible kernel; spinlocks become sleeping locks, threaded interrupt handlers, priority inheritance | Real-time control |
| `PREEMPT_DYNAMIC` | Choose among some models at boot | Distribution flexibility |

`PREEMPT_RT` has been merged into the mainline kernel (from 6.12 on supported architectures) [Unverified: architecture support and distribution packaging vary]; earlier kernels required an out-of-tree patch set, and some distributions ship a prebuilt RT kernel.

```bash
uname -a                              # look for PREEMPT_RT or PREEMPT in the version string
cat /sys/kernel/realtime              # prints 1 on a PREEMPT_RT kernel (file absent otherwise)
zcat /proc/config.gz | grep -E "CONFIG_PREEMPT"   # if config is exposed
```

#### 5.2 Sources of Latency

| Source | Effect | Mitigation |
| --- | --- | --- |
| Timer and scheduling latency | Delay between wake-up and running | RT kernel, isolated cores, high-resolution timers |
| Interrupts and softirqs | Preempt tasks and run in interrupt context | IRQ affinity, threaded IRQs (RT kernel) |
| Page faults | Memory access stalls on major or minor faults | `mlockall`, pre-fault stacks and heaps |
| Dynamic memory allocation | `malloc` may lock or call into the kernel | Preallocate; use memory pools |
| Lock contention | Blocking on shared locks | Priority inheritance, lock-free structures, shorter critical sections |
| CPU frequency scaling | Frequency changes alter execution time | `performance` governor on critical cores |
| Deep CPU idle states | Wake-up delay from C-states | Limit via `cpu_dma_latency` or kernel parameters |
| SMT and shared caches | Interference from sibling hyperthreads and neighbors | Disable SMT on critical cores or isolate sibling |
| System Management Interrupts | Firmware pauses the CPU invisibly | Choose hardware carefully; test with `hwlatdetect` |
| I/O and logging | Disk or network waits in the control path | Buffer and log from a lower-priority thread |
| Swap | Pages evicted to disk | Disable swap or lock memory |

```bash
# CPU governor and frequency
cpupower frequency-info
sudo cpupower frequency-set -g performance

# Restrict deep idle states while a process holds this file open
# (write a 32-bit latency value in microseconds; 0 requests minimal latency)
exec 3> /dev/cpu_dma_latency && echo -ne '\x00\x00\x00\x00' >&3
# keep descriptor 3 open for the duration; closing it restores default behavior
```

#### 5.3 Periodic Real-Time Loop Pattern

A robust periodic loop uses an **absolute** wake-up time on a monotonic clock, avoiding cumulative drift.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000L

static inline void timespec_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec += 1;
    }
}

static inline int64_t diff_ns(const struct timespec *a, const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

int main(void) {
    const long period_ns = 1000000;              /* 1 ms period = 1 kHz loop */
    struct timespec next, now;
    int64_t max_jitter = 0;

    /* make_realtime(80, 2) from the earlier example would be called here */

    clock_gettime(CLOCK_MONOTONIC, &next);
    for (int i = 0; i < 10000; i++) {
        timespec_add_ns(&next, period_ns);
        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        } while (rc == EINTR);

        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t lateness = diff_ns(&now, &next);  /* how late the wake-up was */
        if (lateness > max_jitter) max_jitter = lateness;

        /* read sensors, compute control, write actuators (bounded work) */
    }
    printf("max wake-up lateness: %lld ns\n", (long long)max_jitter);
    return 0;
}
```

**Output (illustrative; values depend heavily on hardware and configuration)**

```text
max wake-up lateness: 48211 ns
```

A stock kernel without tuning may show worst-case latencies of hundreds of microseconds or more, while a tuned `PREEMPT_RT` system on suitable hardware may reach tens of microseconds [Unverified: results vary by platform and workload; measure on the target system].

**Key Points**

- Use `CLOCK_MONOTONIC` with `TIMER_ABSTIME`, never `sleep()` or relative sleeps, for periodic loops.
- Detect and handle **deadline overruns** explicitly (for example, count misses and command a safe state after a threshold).
- Keep the loop body bounded: no unbounded loops, blocking I/O, dynamic allocation, or logging inside the time-critical section.

### 6. Measuring and Observing Scheduling Behavior

#### 6.1 Tools

| Tool | Purpose | Example |
| --- | --- | --- |
| `top` / `htop` | Per-process and per-thread CPU | `top -H -p <pid>` |
| `pidstat` | Per-task CPU, context switches, I/O | `pidstat -w -u -t 1` |
| `vmstat` | System-wide run queue, context switches | `vmstat 1` |
| `mpstat` | Per-core utilization | `mpstat -P ALL 1` |
| `perf sched` | Record and analyze scheduling events | `perf sched record`, `perf sched latency` |
| `perf stat` | Hardware counters | `perf stat -e context-switches,cpu-migrations ./app` |
| `cyclictest` | Measure wake-up latency (rt-tests package) | See below |
| `hwlatdetect` | Detect hardware and firmware latency | Part of rt-tests |
| `ftrace` / `trace-cmd` | Kernel function and event tracing | `trace-cmd record -e sched` |
| `bpftrace` / BCC | Dynamic tracing with eBPF | `runqlat`, `cpudist` |
| `strace` | System call tracing | `strace -f -tt -p <pid>` |
| `/proc/<pid>/sched` | Per-task scheduler statistics | Needs scheduler debug support |
| `/proc/pressure/cpu` | Pressure stall information (PSI) | Shows how much time tasks wait for CPU |

```bash
# Measure scheduling latency: 1 thread per core, SCHED_FIFO 80, 1 ms interval, 100k loops
sudo cyclictest --mlockall --smp --priority=80 --interval=1000 --loops=100000 --histogram=200 --quiet

# Simpler summary
sudo cyclictest -m -S -p80 -i1000 -l100000 -q
```

**Output (illustrative)**

```text
T: 0 ( 2841) P:80 I:1000 C: 100000 Min:      3 Act:    6 Avg:    5 Max:      41
T: 1 ( 2842) P:80 I:1000 C: 100000 Min:      3 Act:    5 Avg:    5 Max:      38
```

Values are in microseconds. Run `cyclictest` **under realistic load** (CPU stress, I/O, network) because idle results are misleadingly good.

```bash
# Generate load while measuring (stress-ng is a separate package)
stress-ng --cpu 4 --io 2 --vm 1 --vm-bytes 256M --timeout 300s &
sudo cyclictest -m -S -p80 -i1000 -D 5m -q
```

```bash
# Scheduler event latency analysis
sudo perf sched record -- sleep 10
sudo perf sched latency | head -n 20

# CPU pressure (PSI)
cat /proc/pressure/cpu
```

#### 6.2 Reading Context Switch Counts

```bash
pidstat -w -p <pid> 1 3
```

**Output (illustrative)**

```text
UID   PID   cswch/s  nvcswch/s  Command
1000  4123    950.00      12.00  control_loop
```

`cswch/s` counts voluntary switches (the task blocked, as expected for a periodic loop sleeping between cycles). A rise in `nvcswch/s` (involuntary) indicates the task is being preempted, which points toward priority, affinity, or interference problems.

### 7. Threads and Scheduling in Robotics Frameworks

#### 7.1 ROS 2 Executors and Callback Groups

ROS 2 nodes run callbacks through **executors**. The choice determines threading behavior.

| Executor | Behavior |
| --- | --- |
| `SingleThreadedExecutor` | Runs callbacks sequentially in one thread |
| `MultiThreadedExecutor` | Runs callbacks in a thread pool; concurrency controlled by callback groups |
| `StaticSingleThreadedExecutor` | Lower-overhead single-threaded variant (availability and name vary by distribution) |
| Events-based executor | Event-queue driven execution (availability varies by distribution) [Unverified: check the target distribution's documentation] |

| Callback group | Behavior |
| --- | --- |
| `MutuallyExclusive` | Callbacks in the group never run concurrently |
| `Reentrant` | Callbacks in the group may run concurrently, including multiple instances of the same callback |

```python
import rclpy
from rclpy.callback_groups import MutuallyExclusiveCallbackGroup, ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
from std_msgs.msg import Float32


class Controller(Node):
    def __init__(self) -> None:
        super().__init__("controller")
        self.control_group = MutuallyExclusiveCallbackGroup()
        self.diag_group = ReentrantCallbackGroup()

        self.create_timer(0.01, self.control_step, callback_group=self.control_group)
        self.create_timer(1.0, self.publish_diagnostics, callback_group=self.diag_group)
        self.pub = self.create_publisher(Float32, "control_effort", 10)

    def control_step(self) -> None:
        msg = Float32()
        msg.data = 0.0   # compute control output here
        self.pub.publish(msg)

    def publish_diagnostics(self) -> None:
        self.get_logger().info("diagnostics tick")


def main() -> None:
    rclpy.init()
    node = Controller()
    executor = MultiThreadedExecutor(num_threads=2)
    executor.add_node(node)
    try:
        executor.spin()
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Key Points**

- A slow callback in a single-threaded executor delays every other callback in that executor, including time-critical ones.
- Separate time-critical control code from logging, visualization, and planning into distinct threads, executors, or processes, and assign priorities and affinities accordingly.
- Standard ROS 2 executors and DDS middleware are not inherently hard real-time; hard real-time designs generally require careful memory management, real-time safe middleware configuration, and validation [Unverified: achievable guarantees depend on the stack and hardware].
- `ros2_control` typically runs its controller manager update loop in a dedicated thread that can be given a real-time priority.

#### 7.2 Design Patterns

| Pattern | Description | Benefit |
| --- | --- | --- |
| Process-per-component | Each subsystem (driver, planner, perception) is its own process | Fault isolation, independent restarts |
| Thread-per-rate | One thread per control rate (1 kHz, 100 Hz, 10 Hz) | Predictable timing |
| Real-time core plus non-real-time shell | Small RT loop with lock-free hand-off to non-RT threads | Bounded latency for control |
| Lock-free queues / triple buffers | Exchange data without blocking the RT thread | Avoids priority inversion |
| Watchdog process or thread | Monitors heartbeats and triggers a safe state | Detects hangs and overruns |
| Supervisor (systemd or custom) | Restarts failed components with backoff | Availability |

```mermaid
flowchart LR
    subgraph RT["Isolated cores, SCHED_FIFO"]
        C[Control loop 1 kHz]
        W[Watchdog thread]
    end
    subgraph NRT["General cores, SCHED_OTHER"]
        P[Planner]
        V[Perception]
        L[Logging and telemetry]
    end
    V -->|lock-free queue| P
    P -->|lock-free setpoint buffer| C
    C -->|lock-free state buffer| L
    C -->|heartbeat| W
    W -->|safe stop command| C
```

### 8. Failure Modes and Troubleshooting

| Symptom | Likely cause | Diagnostic | Resolution |
| --- | --- | --- | --- |
| Control loop misses deadlines occasionally | Preemption by other tasks, IRQs, or SMIs | `cyclictest`, `perf sched`, `ftrace` | Isolate cores, raise priority, move IRQs, use RT kernel |
| System freezes when a real-time task runs | `SCHED_FIFO` task never blocks | Check for busy loops; serial console or SSH from another core | Add blocking points, keep RT throttling enabled, pin RT task to an isolated core |
| High latency after memory growth | Page faults or swapping | `pidstat -r`, `vmstat`, `/proc/<pid>/status` | `mlockall`, pre-fault memory, disable swap |
| Priority inversion | Low-priority lock holder blocks high-priority thread | Trace locks; review shared mutexes | `PTHREAD_PRIO_INHERIT`, redesign to lock-free |
| Zombie processes accumulate | Parent never calls `wait` | `ps -eo pid,ppid,stat,comm | grep ' Z'` | Fix parent (`SIGCHLD` handling, `waitpid`), or restart the parent |
| Processes stuck in `D` state | Blocked on hardware or storage I/O | `cat /proc/<pid>/stack` (privileged), `dmesg` | Investigate the device or filesystem; `kill -9` will not work until the I/O returns |
| Threads run slower than expected | Lock contention, false sharing, or CPU migration | `perf stat`, `perf c2c`, `pidstat -w` | Reduce shared state, align data to cache lines, pin threads |
| Many context switches | Too many runnable threads or fine-grained locking | `vmstat`, `pidstat -w` | Reduce threads to about core count for CPU-bound work, batch work |
| Cannot set real-time priority (`EPERM`) | Missing capability or rlimit | `ulimit -r`, `getcap` | Set `rtprio` limit, `CAP_SYS_NICE`, or service `LimitRTPRIO` |
| OOM killer terminates a node | Memory exhaustion or cgroup limit | `journalctl -k | grep -i oom` | Reduce usage, raise limits, set `OOMScoreAdjust=` for critical services |
| Timing differs between containers and host | cgroup limits, missing capabilities, different CPU sets | Inspect container runtime flags | Grant `SYS_NICE`, set `--cpuset-cpus`, set `--ulimit rtprio` |

Real-time scheduling permissions inside containers are often restricted by default. A container needs the appropriate capability and limits, and the host kernel must permit the requested policy.

### 9. Safety and Design Guidance

**Key Points**

- **Do not rely on Linux scheduling alone for safety functions.** Emergency stop, torque limiting, and safe-torque-off should be implemented in certified hardware or a dedicated safety controller. Linux processes can be delayed or terminated by many factors.
- Design for **graceful degradation**: on a missed deadline or a stalled thread, command a safe state, not a repeated stale command.
- Use a **watchdog** (software and, where available, the hardware watchdog through `/dev/watchdog` or `systemd`'s `WatchdogSec=`) so a hung process triggers recovery.
- Bound every real-time path: fixed-size buffers, no unbounded loops, no blocking calls, no dynamic allocation after initialization.
- Test **worst-case** latency under load for hours or days, not just averages; rare spikes decide safety margins.
- Treat the timing budget as part of the interface contract: document period, deadline, worst-case execution time (WCET), and jitter tolerance for each real-time task.
- Schedulability analysis for fixed-priority tasks can use utilization bounds, for example the Liu and Layland bound for rate-monotonic scheduling:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is the worst-case execution time and $T_i$ the period of task $i$. The bound is sufficient but not necessary, and it assumes independent tasks with deadlines equal to periods. Blocking, interrupts, and shared resources require a more detailed response-time analysis.

**Example:** three tasks with $(C, T)$ = (1 ms, 4 ms), (2 ms, 10 ms), (3 ms, 20 ms) give $U = 0.25 + 0.20 + 0.15 = 0.60$. The bound for $n = 3$ is $3(2^{1/3} - 1) \approx 0.780$, so the set is schedulable under rate-monotonic priorities, ignoring overhead and blocking.

```bash
# Enable the systemd software watchdog (service must call sd_notify("WATCHDOG=1") periodically)
# [Service]
# WatchdogSec=2
# Restart=on-failure
```

### 10. Worked Example: Configuring a 1 kHz Control Process

**Scenario:** A robot arm control process runs a 1 kHz loop on a 4-core Linux computer. Perception and logging run on other cores. The goal is to give the controller predictable timing and verify the result.

**Step 1 – Check the kernel and topology.**

```bash
uname -r
cat /sys/kernel/realtime 2>/dev/null || echo "not a PREEMPT_RT kernel"
lscpu -e
```

**Step 2 – Reserve cores 2 and 3 for real-time work (boot parameters; edit the bootloader configuration and reboot).**

```text
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3
```

**Step 3 – Set the CPU governor and keep IRQs off the reserved cores.**

```bash
sudo cpupower -c 2,3 frequency-set -g performance
for irq in /proc/irq/[0-9]*; do
  echo 3 | sudo tee "$irq/smp_affinity" >/dev/null 2>&1 || true   # cores 0-1 (bitmask 0x3)
done
```

Some IRQs reject affinity changes; the errors are expected and suppressed above. Verify with `cat /proc/interrupts`.

**Step 4 – Define the service with real-time attributes.**

```ini
# /etc/systemd/system/arm-control.service
[Unit]
Description=Robot arm control loop (1 kHz)
After=network.target

[Service]
User=robot
ExecStart=/opt/robot/bin/arm_control
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2
LimitRTPRIO=95
LimitMEMLOCK=infinity
WatchdogSec=2
Restart=on-failure
RestartSec=1
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now arm-control.service
```

**Step 5 – Confirm the settings took effect.**

```bash
pid=$(systemctl show -p MainPID --value arm-control.service)
chrt -p "$pid"
taskset -cp "$pid"
grep -E "voluntary_ctxt_switches" "/proc/$pid/status"
```

**Output (illustrative)**

```text
pid 2841's current scheduling policy: SCHED_FIFO
pid 2841's current scheduling priority: 80
pid 2841's current affinity list: 2
voluntary_ctxt_switches:	1204551
nonvoluntary_ctxt_switches:	17
```

**Step 6 – Place non-real-time services on the remaining cores.**

```ini
# /etc/systemd/system/perception.service (excerpt)
[Service]
CPUAffinity=0 1
Nice=5
CPUWeight=80
```

**Step 7 – Measure latency under load on the reserved core.**

```bash
stress-ng --cpu 2 --io 1 --timeout 600s &
sudo cyclictest -m -p80 -a 2 -t 1 -i 1000 -D 10m -q
```

Compare the reported maximum against the loop's deadline budget (for example, less than 20 percent of the 1 ms period, i.e. 200 µs, as a design margin chosen by the team).

**Step 8 – Add overrun handling in the loop.** Count deadline misses, and if the number in a sliding window exceeds a threshold, command a safe stop and raise an alarm rather than continuing.

**Step 9 – Validate over a long duration** with production-like load, thermal conditions, and network traffic, and record the worst observed latency in the release notes.

**Conclusion**

Processes provide isolation and resource ownership, threads provide lightweight concurrency inside a shared address space, and the scheduler arbitrates CPU time among them according to class, priority, weight, deadline, and affinity. For robotics and automation, correct behavior comes from matching the design to the timing requirement: use fair scheduling for perception and planning, fixed-priority or deadline scheduling on isolated cores for control loops, priority-inheriting or lock-free synchronization to avoid inversion, and preallocated, locked memory to avoid page faults. Measurement under realistic load, together with watchdogs and hardware-level safety functions, is what turns a configuration into a dependable system. Kernel versions, distributions, hardware, and middleware all influence achievable latency, so every configuration should be validated on the target platform.

**Related Topics**

- Real-time Linux (`PREEMPT_RT`) build, configuration, and validation
- Memory management: virtual memory, paging, huge pages, and `mlock`
- Interrupts, softirqs, and threaded IRQ handlers
- Lock-free data structures and memory ordering
- Inter-process communication and zero-copy transport in ROS 2 and DDS
- Containers, namespaces, and cgroup v2 resource control for robotics workloads
- Worst-case execution time (WCET) analysis and schedulability theory
- Tracing and profiling with `perf`, `ftrace`, and eBPF
- `systemd` service supervision and watchdog integration
- Hardware safety controllers and functional safety architecture