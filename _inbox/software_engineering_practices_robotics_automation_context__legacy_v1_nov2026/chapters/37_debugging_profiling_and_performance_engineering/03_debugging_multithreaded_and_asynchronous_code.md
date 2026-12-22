## Debugging Multithreaded and Asynchronous Code


Concurrent code runs several flows of control whose relative timing is not fully determined by the program text. Those flows are OS threads, executor callbacks, `async`/`await` tasks, interrupt handlers, vendor-SDK callback threads, and GPU streams. A concurrency bug is a defect whose visible behavior depends on how those flows interleave. Typical symptoms are hangs, corrupted state, lost messages, wrong results that appear only sometimes, and unexplained latency spikes. Robot software is concurrent almost by definition: sensor drivers, perception, planning, control loops, and communication run side by side, and many of them must meet deadlines. This reference covers the concepts, tools, workflows, and fix patterns for finding and removing concurrency defects, with C++, Python, and ROS 2 examples.

### Why Concurrency Bugs Are Different

- **Non-determinism.** The same inputs can produce different interleavings from run to run, because scheduling, cache state, interrupts, and network timing differ.
- **Heisenbugs.** Adding a log line, attaching a debugger, or switching optimization levels changes timing and can make the failure disappear.
- **Distance between cause and effect.** The corrupting write and the crash that reveals it can be seconds apart and in different threads.
- **Hardware dependence.** Code that works on an x86 development laptop can fail on an ARM robot computer because ARM allows more memory reordering.
- **Build dependence.** An optimizer may keep a shared variable in a register at `-O2` and never reload it, so a program that works at `-O0` hangs in release.
- **Silent degradation.** A worker thread that dies from an uncaught exception may leave the rest of the process running while a whole subsystem is gone.
- **Physical consequences.** A hung control thread can leave actuators holding their last command, and a stalled perception thread can feed stale data to the planner.
- **Expensive reproduction.** A once-a-day failure on a fleet robot cannot be single-stepped, so evidence must be captured automatically.

### Concurrency Fundamentals for Debugging

#### Data Race vs Race Condition

These two terms are often confused.

| Term | Meaning | Example |
| --- | --- | --- |
| **Data race** | Two threads access the same memory location, at least one access is a write, they are not ordered by synchronization, and they are not both atomic operations. In C and C++ this is undefined behavior. | Two threads execute `++counter` on a plain `int` |
| **Race condition** | The program's correctness depends on the relative timing of events, even if every individual access is properly synchronized. | Check whether a queue is empty, release the lock, then pop. Another thread empties the queue between the check and the pop. |

A program can have a race condition without a data race (every access is locked, but the check and the action are not one atomic step). It can also have a data race without any visible misbehavior in a given run. Fixing one does not fix the other. Compilers are permitted to assume data races do not exist, so there is no reliably "benign" data race in C++.

#### Happens-Before

Correct concurrent code relies on the **happens-before** relation, which says that one operation's effects are guaranteed visible to another. Common ways to establish it:

- Unlocking a mutex happens-before the next lock of that same mutex.
- A release store to an atomic happens-before an acquire load that reads the stored value.
- Starting a thread happens-before the thread body, and the end of the thread body happens-before a successful `join`.
- Setting a `std::promise` happens-before the corresponding `std::future::get` returns.

If two conflicting accesses are not ordered by happens-before, they race.

#### The Interleaving Explosion

For two threads executing $n$ and $m$ indivisible steps, the number of distinct interleavings is:

$$\binom{n+m}{n}$$

For threads with step counts $n_1, \dots, n_k$ the count is the multinomial coefficient:

$$\frac{\left(\sum_i n_i\right)!}{\prod_i n_i!}$$

Two threads of 10 steps each give $\binom{20}{10} = 184{,}756$ interleavings. Three threads of 5 steps each give $\frac{15!}{(5!)^3} = 756{,}756$. Running a test a few times samples only a tiny fraction of these, which is why tools that reason about happens-before, or that systematically perturb the schedule, find bugs that repeated runs miss.

#### Why Rare Races Still Matter

Suppose a race exists only when two accesses, each lasting a window of width $w$, overlap. Assume they happen once per period $T$ at independent, uniformly distributed phases. The probability of overlap per period is approximately:

$$p \approx \frac{2w}{T}$$

For example, with $w = 10\,\text{ns}$ and a 100 Hz loop ($T = 10\,\text{ms}$), $p = 2 \times 10^{-6}$ per cycle. At 100 cycles per second the expected time to the first failure is about $\frac{1}{100 \times 2\times 10^{-6}} = 5000\,\text{s}$, roughly 83 minutes. Across a fleet of 100 robots, that is a failure somewhere roughly every minute. [Inference: this model assumes independent uniform phases. Real systems with correlated triggers, such as two timers driven from the same clock edge, can be much worse or much better.]

### Taxonomy of Concurrency Defects

| Defect | Description | Typical symptom | First probe |
| --- | --- | --- | --- |
| Data race | Unsynchronized conflicting accesses | Corrupted values, rare crashes, torn reads | ThreadSanitizer, stress runs |
| Atomicity violation | A multi-step operation is interrupted by another thread | Check-then-act failures, lost updates | Review critical sections, assertions |
| Order violation | Operation B assumed to follow A without enforcement | Use-before-init, null dereference at startup | Trace event ordering, delay injection |
| Deadlock | Cycle of threads each waiting for a resource another holds | Process alive, no progress, 0% CPU | Thread dump, lock owner analysis |
| Lost wakeup | Notification sent before the waiter waits, or no predicate | Thread waits forever | Thread dump, review `condition_variable` use |
| Livelock / spin | Threads keep reacting to each other without progress | No progress, high CPU | Repeated stack samples |
| Starvation | A thread never gets the resource or CPU time | One task never runs or runs very late | Scheduling trace, priorities |
| Priority inversion | A high-priority task waits on a lock held by a low-priority task that is preempted by a medium-priority task | Deadline misses, watchdog resets | Scheduler trace, lock holder priorities |
| Memory-ordering bug | Missing acquire/release or fences | Works on x86, fails on ARM | TSan, run on target hardware |
| Lifetime bug | A callback or thread uses an object after it is destroyed | Use-after-free at shutdown or reconfigure | AddressSanitizer, ownership review |
| Async misuse | Blocking the event loop, un-awaited coroutines, swallowed task exceptions | Stalls, missing work, silent failures | Async debug mode, task dumps |
| Executor deadlock | A callback blocks waiting for work only its own executor thread could do | Node stops responding | Backtrace shows wait inside a callback |

### Where Concurrency Lives in Robot Software

| Source | Notes |
| --- | --- |
| Executor callbacks (ROS 2) | Timers, subscriptions, services, and actions run on executor threads |
| Application threads | Control loops, logging, network I/O, planners started with `std::thread` or `threading.Thread` |
| Vendor SDK callbacks | Camera, lidar, and motor-driver libraries call back on threads you do not own |
| Interrupt and DMA handlers | Firmware-level concurrency that shares state with main loops |
| Async runtimes | `asyncio`, Boost.Asio, tokio, and similar event loops |
| Futures and thread pools | `std::async`, `std::future`, parallel algorithms |
| GPU work | CUDA kernel launches and memory copies are asynchronous with respect to the host |
| Inter-process messages | Different nodes progress independently; no global ordering across topics |

Name your threads. A descriptive OS thread name appears in `gdb`, `top -H`, and scheduler traces, which makes every later diagnosis faster.

```cpp
#include <pthread.h>

// Linux-specific; the name is limited to 15 characters plus the terminating NUL.
inline void name_this_thread(const char* name) {
  pthread_setname_np(pthread_self(), name);
}
```

### The Debugging Workflow

```mermaid
flowchart TD
    S["Concurrency symptom"] --> Q1{"Is progress stalled?"}
    Q1 -->|"yes"| Q2{"Per-thread CPU use"}
    Q2 -->|"near 0 percent, threads blocked"| D1["Deadlock or lost wakeup: capture stacks with gdb or gcore, find lock owners and the wait cycle"]
    Q2 -->|"high CPU, no output"| D2["Livelock, spin loop, or starvation: sample stacks repeatedly, check retry loops and priorities"]
    Q1 -->|"no"| Q3{"Wrong data, crash, or corruption?"}
    Q3 -->|"yes"| D3["Data race, lifetime bug, or ordering bug: build with ThreadSanitizer and AddressSanitizer in separate builds, run stress, try rr chaos mode"]
    Q3 -->|"no"| Q4{"Late or jittery?"}
    Q4 -->|"yes"| D4["Contention, priority inversion, or executor starvation: trace scheduling and callback durations"]
    Q4 -->|"no"| D5["Lost or dropped work: check task lifetimes, queue bounds, swallowed exceptions, message ordering"]
```

1. **Classify the symptom.** Stalled with low CPU, stalled with high CPU, wrong data, crash, or timing. The class selects the tools.
2. **Capture evidence before restarting.** Thread stacks, a core snapshot, traces, logs with thread IDs, and software versions.
3. **Confirm concurrency is involved.** Run with one executor thread or pin the process to one CPU with `taskset -c 0`. If the symptom vanishes, concurrency is a strong suspect. Absence of the symptom is not proof, because pinning also changes timing.
4. **Make the failure frequent.** Use stress, delay injection, varied CPU affinity, and seeded simulation, and measure the failure rate.
5. **Detect automatically.** ThreadSanitizer, Helgrind, Clang thread-safety analysis, async debug modes.
6. **Localize.** Stack analysis for hangs, record-and-replay with reverse watchpoints for corruption, tracing for timing.
7. **Fix the design.** Remove sharing, enforce ordering, or synchronize, rather than adding sleeps.
8. **Prove the fix statistically and add a regression test** that runs under the sanitizer and under stress.

### Capturing Evidence from a Live or Hung Process

**Example**

```bash
PID=$(pgrep -n my_controller)

# Per-thread view: CPU, scheduling class, RT priority, state, kernel wait channel
ps -L -o pid,tid,psr,cls,rtprio,ni,pcpu,stat,wchan:24,comm -p "$PID"
top -H -p "$PID"

# User-space stacks of every thread (briefly pauses the process)
gdb -q -batch -ex 'set pagination off' -ex 'thread apply all bt' -p "$PID"

# Core snapshot of a hung process for offline analysis (process continues afterwards)
gcore -o /tmp/hung "$PID"

# Which system calls are threads blocked in? (only one tracer can attach at a time)
strace -f -T -tt -e trace=futex,poll,epoll_wait -p "$PID"

# Kernel stack of one thread (needs privileges)
sudo cat /proc/$PID/task/$TID/stack
```

**Key Points**

- Threads in state `S` with kernel wait channel `futex_wait` are blocked on a lock or condition variable. Threads in state `R` consuming CPU with no progress point to spinning or livelock. State `D` means uninterruptible sleep, usually inside a driver or I/O. State `T` means stopped, which on a robot is sometimes a forgotten debugger.
- `ptrace`-based tools (`gdb`, `strace`, `gcore`) are intrusive and are subject to the same attach restrictions as any debugger (Yama `ptrace_scope`, container capabilities). Only one tracer can attach to a process at a time.
- For Python processes, `py-spy dump --pid PID` (a third-party tool) prints Python-level stacks of all threads without modifying the target. Python's built-in `faulthandler` can do the same from inside the process.

**Example: Python dump-on-signal and hang watchdog**

```python
import faulthandler
import signal
import sys

# Send SIGUSR1 to dump every thread's Python traceback to stderr: kill -USR1 PID
faulthandler.register(signal.SIGUSR1, file=sys.stderr, all_threads=True)

# Or arm a watchdog: dump all tracebacks if the program is still running 60 s from now.
# Re-arm periodically from a healthy main loop; omit the re-arm and it fires.
faulthandler.dump_traceback_later(60, repeat=False, file=sys.stderr)
```

### Making Failures Reproducible

| Technique | How | Notes |
| --- | --- | --- |
| Repeat many times | Loop the test hundreds of times; record pass/fail/hang counts | Needed for statistics; see the harness below |
| Vary CPU affinity | `taskset -c 0`, `taskset -c 0,1`, and so on | Exposes timing assumptions about parallelism |
| Add CPU load | `stress-ng --cpu N` | Changes scheduling and cache behavior |
| Delay injection | Temporary `yield()` or short sleeps at suspected points | Widens the race window; remove afterwards |
| Run under sanitizers | ThreadSanitizer perturbs timing and checks happens-before | Often reveals races that never corrupt output |
| Randomized scheduling | `rr record --chaos`, systematic testers such as Loom (Rust) | Explores more interleavings per run |
| Single-thread comparison | One executor thread, or a deterministic test executor | Narrows down whether threading is the trigger |
| Seeded simulation | Randomize inputs, record the seed with every run | Makes failing runs repeatable |
| Slow the system | Lower CPU frequency, throttle with cgroups | Can shift timing enough to expose the bug |

**Example: A stress harness that counts failures and captures hang evidence**

```python
#!/usr/bin/env python3
"""Repeat a command under varied CPU affinity; count failures; capture stacks of hangs.

Usage: stress_repeat.py --runs 200 --timeout 30 --cpus 4 --seed 1729 -- ./race_test
"""
import argparse
import math
import random
import shutil
import subprocess
import sys
from pathlib import Path


def wilson(k: int, n: int, z: float = 1.96):
    """95% Wilson score interval for k failures in n runs."""
    phat = k / n
    denom = 1 + z * z / n
    center = (phat + z * z / (2 * n)) / denom
    half = z * math.sqrt(phat * (1 - phat) / n + z * z / (4 * n * n)) / denom
    return max(0.0, center - half), min(1.0, center + half)


def capture_hang(pid: int, path: Path) -> None:
    gdb = shutil.which("gdb")
    if not gdb:
        path.write_text("gdb not found; no stacks captured\n")
        return
    try:
        res = subprocess.run(
            [gdb, "-q", "-batch", "-ex", "set pagination off",
             "-ex", "thread apply all bt", "-p", str(pid)],
            capture_output=True, text=True, timeout=60)
        path.write_text(res.stdout + res.stderr)
    except subprocess.TimeoutExpired:
        path.write_text("gdb timed out\n")


def run_once(cmd, timeout_s, ncpu, rng, art_dir, idx):
    prefix, pinned = [], ""
    if ncpu and shutil.which("taskset"):
        chosen = sorted(rng.sample(range(ncpu), k=rng.randint(1, ncpu)))
        pinned = ",".join(map(str, chosen))
        prefix = ["taskset", "-c", pinned]   # taskset execs the command, so the PID is unchanged
    proc = subprocess.Popen(prefix + cmd, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True)
    try:
        out, _ = proc.communicate(timeout=timeout_s)
    except subprocess.TimeoutExpired:
        capture_hang(proc.pid, art_dir / f"hang_{idx:04d}_stacks.txt")
        proc.kill()
        out, _ = proc.communicate()
        (art_dir / f"hang_{idx:04d}.log").write_text(out)
        return "hang", pinned
    if proc.returncode != 0:
        (art_dir / f"fail_{idx:04d}.log").write_text(out)
        return "fail", pinned
    return "pass", pinned


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--runs", type=int, default=100)
    ap.add_argument("--timeout", type=float, default=30.0)
    ap.add_argument("--cpus", type=int, default=0,
                    help="number of CPUs to sample affinity masks from (0 = no pinning)")
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--artifacts", default="stress_artifacts")
    ap.add_argument("cmd", nargs=argparse.REMAINDER)
    args = ap.parse_args()
    cmd = args.cmd[1:] if args.cmd[:1] == ["--"] else args.cmd
    if not cmd:
        ap.error("missing command to run")

    art = Path(args.artifacts)
    art.mkdir(parents=True, exist_ok=True)
    rng = random.Random(args.seed)
    counts = {"pass": 0, "fail": 0, "hang": 0}
    for i in range(args.runs):
        verdict, pinned = run_once(cmd, args.timeout, args.cpus, rng, art, i)
        counts[verdict] += 1
        if verdict != "pass":
            print(f"run {i}: {verdict} (affinity={pinned or 'none'})")

    bad = counts["fail"] + counts["hang"]
    lo, hi = wilson(bad, args.runs)
    print(f"runs={args.runs} pass={counts['pass']} fail={counts['fail']} "
          f"hang={counts['hang']} seed={args.seed}")
    print(f"failure+hang rate = {bad / args.runs:.1%} (95% CI {lo:.1%}-{hi:.1%})")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
```

**Output**

Illustrative output. Actual counts depend on the test and the machine:

```text
run 17: fail (affinity=0,2)
run 42: hang (affinity=1)
run 77: fail (affinity=0,1,2,3)
...
runs=200 pass=187 fail=9 hang=4 seed=1729
failure+hang rate = 6.5% (95% CI 3.8%-10.8%)
```

The same harness verifies a fix. If a failure occurs with probability $p$ per run and runs are independent, observing at least one failure with confidence $c$ requires:

$$n \ge \frac{\ln(1-c)}{\ln(1-p)}$$

For $p = 0.02$ and $c = 0.99$ this gives $n = 228$ runs. After a fix, 228 consecutive clean runs under the same stress conditions give 99% confidence that the original failure rate no longer exists, not proof that the bug is gone.

Built-in repeat features also help:

```bash
# GoogleTest: repeat and shuffle test order
./my_tests --gtest_repeat=1000 --gtest_shuffle --gtest_break_on_failure

# CTest: stop at the first failure within N repeats (verify syntax against your CMake version)
ctest --repeat until-fail:200 --timeout 60 --output-on-failure
```

### Detecting Races and Deadlocks Automatically

#### ThreadSanitizer (TSan)

ThreadSanitizer is a compiler-instrumented dynamic race detector available in GCC and Clang. It tracks the happens-before relation at run time and reports conflicting accesses that are not ordered by synchronization. It can report a race even if the bad interleaving did not occur during that run. It also detects potential lock-order inversions (potential deadlocks) and some misuse of mutexes.

```bash
g++ -std=c++17 -g -O1 -fsanitize=thread -fno-omit-frame-pointer -pthread app.cpp -o app_tsan

# Useful runtime options
export TSAN_OPTIONS="halt_on_error=0 second_deadlock_stack=1 history_size=4 suppressions=tsan.supp"
./app_tsan
```

| Aspect | Guidance |
| --- | --- |
| Overhead | Clang documentation cites roughly 5x to 15x slowdown and 5x to 10x memory; measure your own workload. The slowdown can make real-time deadlines unattainable, so test logic rather than timing. |
| Compatibility | Do not combine with AddressSanitizer in one build. Use separate builds for each. |
| Whole-program instrumentation | Uninstrumented libraries hide their internal synchronization from TSan and can cause false positives. Rebuild dependencies with TSan where possible, or suppress known library reports. |
| Fences | Standalone `std::atomic_thread_fence` is not modeled completely by all compiler versions. Expect possible false positives with fence-based algorithms. [Unverified for your toolchain: check the compiler's documentation.] |
| Custom synchronization | Lock-free code and hand-written primitives can be annotated with `__tsan_acquire` and `__tsan_release` or the `ANNOTATE_HAPPENS_BEFORE` family of macros. |
| Bounded memory | TSan keeps limited shadow state per memory word, so very distant conflicting accesses can be missed. |
| Startup failures | On some Linux kernels with high ASLR entropy, older TSan runtimes abort with an "unexpected memory mapping" error. Newer runtimes handle this, and lowering `vm.mmap_rnd_bits` is a known workaround. Behavior depends on kernel and compiler versions. |
| Suppressions file | Lines such as `race:SomeLib::function`, `deadlock:FunctionName`, or `called_from_lib:libname.so` |

**Building a ROS 2 workspace with TSan** (adjust to your distribution and compiler):

```bash
colcon build --cmake-args \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fsanitize=thread -fno-omit-frame-pointer" \
  -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=thread" \
  -DCMAKE_SHARED_LINKER_FLAGS="-fsanitize=thread"
```

The middleware and DDS libraries shipped as binary packages are normally uninstrumented, so expect to triage reports that originate inside them. When the main executable is not instrumented but loads instrumented shared objects (for example, a Python process importing a C++ extension), the TSan runtime typically has to be preloaded with `LD_PRELOAD`. Some workspaces also provide a colcon mixin for sanitizer builds [Unverified: check your mixin repository].

#### Valgrind: Helgrind and DRD

`valgrind --tool=helgrind ./app` and `valgrind --tool=drd ./app` detect data races and lock-order problems by running the unmodified binary on a synthetic CPU. Use them when you cannot recompile. They are much slower than native execution, can produce false positives with custom or lock-free synchronization, and work best on small test programs.

#### Clang Thread Safety Analysis

A compile-time check driven by annotations. It proves, within its model, that annotated data is only accessed while holding the right lock. It cannot find every race, but it catches the common "forgot the lock" mistake on every build with no run-time cost.

```cpp
// Compile with: clang++ -std=c++17 -Wthread-safety -c pose_buffer.cpp
#include <mutex>

#define CAPABILITY(x)      __attribute__((capability(x)))
#define SCOPED_CAPABILITY  __attribute__((scoped_lockable))
#define GUARDED_BY(x)      __attribute__((guarded_by(x)))
#define ACQUIRE(...)       __attribute__((acquire_capability(__VA_ARGS__)))
#define RELEASE(...)       __attribute__((release_capability(__VA_ARGS__)))

class CAPABILITY("mutex") Mutex {
 public:
  void Lock() ACQUIRE() { m_.lock(); }
  void Unlock() RELEASE() { m_.unlock(); }
 private:
  std::mutex m_;
};

class SCOPED_CAPABILITY MutexLock {
 public:
  explicit MutexLock(Mutex& m) ACQUIRE(m) : m_(m) { m_.Lock(); }
  ~MutexLock() RELEASE() { m_.Unlock(); }
 private:
  Mutex& m_;
};

struct Pose { double x, y, yaw; };

class PoseBuffer {
 public:
  void Update(const Pose& p) { MutexLock l(mu_); latest_ = p; }
  Pose Latest() { return latest_; }      // warning: reading 'latest_' requires holding mutex 'mu_'
 private:
  Mutex mu_;
  Pose latest_ GUARDED_BY(mu_);
};
```

#### rr: Record, Replay, and Chaos Mode

`rr` records a program execution, including every source of non-determinism, and replays it identically under a GDB-compatible interface with reverse execution (`reverse-continue`, `reverse-step`). It serializes threads onto one core while recording, which can hide races that need true parallelism, so its **chaos mode** randomizes scheduling decisions to compensate.

```bash
rr record --chaos ./app_under_test          # repeat until the failure is captured
rr replay                                   # opens GDB on the recording
```

```text
(rr) continue                               # run forward to the crash or wrong value
(rr) watch -l shared_state.field            # hardware watchpoint on the corrupted memory
(rr) reverse-continue                       # run backward to the write that changed it
(rr) thread apply all bt                    # who was that thread, and what else was running?
```

A single recording of a rare failure can then be examined repeatedly. `rr` depends on hardware performance counters and may not work in some virtual machines, on some CPUs, or on some architectures [Unverified for a specific platform: check the rr documentation].

#### Other Detectors and Aids

| Tool | Purpose |
| --- | --- |
| `compute-sanitizer --tool racecheck` (NVIDIA) | Shared-memory hazards inside GPU kernels |
| `CUDA_LAUNCH_BLOCKING=1` | Makes CUDA launches synchronous so errors are reported at the offending call instead of at a later synchronization point |
| Rust: Miri, Loom, `tokio-console` | Miri detects data races in `unsafe` code; Loom explores interleavings of small concurrent primitives; `tokio-console` inspects async tasks |
| Safe Rust | Prevents data races in safe code at compile time, but deadlocks, logic races, and async cancellation problems remain possible |
| Go: `go test -race` | TSan-based detector for Go programs |

### Worked Example 1: A Data Race and Its Fix

**Example**

```cpp
// race_demo.cpp
#include <iostream>
#include <thread>
#include <vector>

int counter = 0;                       // shared and unsynchronized

void worker(int iterations) {
  for (int i = 0; i < iterations; ++i) {
    ++counter;                         // read-modify-write: not atomic
  }
}

int main() {
  constexpr int kThreads = 4;
  constexpr int kIterations = 1'000'000;
  std::vector<std::thread> threads;
  for (int t = 0; t < kThreads; ++t) threads.emplace_back(worker, kIterations);
  for (auto& t : threads) t.join();
  std::cout << "expected " << kThreads * kIterations << " got " << counter << "\n";
}
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-labelledby="lu-title lu-desc">
<title id="lu-title">Lost Update Interleaving (svg_diagram)</title>
<desc id="lu-desc">Timeline of two threads incrementing a shared counter. Both load the value 5 before either stores, so both store 6 and one increment is lost.</desc>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Lost Update Interleaving (svg_diagram)</text>
<text x="150" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Thread A</text>
<text x="330" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Thread B</text>
<text x="520" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Shared counter</text>
<line x1="150" y1="66" x2="150" y2="272" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.5" />
<line x1="330" y1="66" x2="330" y2="272" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.5" />
<line x1="520" y1="66" x2="520" y2="272" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.5" />
<text x="30" y="100" font-family="sans-serif" font-size="12" fill="currentColor">t1</text>
<text x="30" y="150" font-family="sans-serif" font-size="12" fill="currentColor">t2</text>
<text x="30" y="200" font-family="sans-serif" font-size="12" fill="currentColor">t3</text>
<text x="30" y="250" font-family="sans-serif" font-size="12" fill="currentColor">t4</text>
<rect x="70" y="77" width="160" height="36" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="150" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">load counter (gets 5)</text>
<rect x="450" y="77" width="140" height="36" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="520" y="100" text-anchor="middle" font-family="monospace" font-size="13" fill="currentColor">5</text>
<rect x="250" y="127" width="160" height="36" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="330" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">load counter (gets 5)</text>
<rect x="450" y="127" width="140" height="36" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="520" y="150" text-anchor="middle" font-family="monospace" font-size="13" fill="currentColor">5</text>
<rect x="70" y="177" width="160" height="36" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="150" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">store 5 + 1 = 6</text>
<rect x="450" y="177" width="140" height="36" rx="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="520" y="200" text-anchor="middle" font-family="monospace" font-size="13" fill="currentColor">6</text>
<rect x="250" y="227" width="160" height="36" rx="5" fill="none" stroke="#d33" stroke-width="2" />
<text x="330" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#d33">store 5 + 1 = 6</text>
<rect x="450" y="227" width="140" height="36" rx="5" fill="none" stroke="#d33" stroke-width="2" />
<text x="520" y="250" text-anchor="middle" font-family="monospace" font-size="13" fill="#d33">6 (expected 7)</text>
<text x="320" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Thread B stored a value computed from a stale load, overwriting Thread A's update.</text>
</svg>

**Output**

Without instrumentation, at `-O0` (illustrative; the number varies every run, and an optimizing build may keep the counter in a register and behave differently):

```text
expected 4000000 got 1873264
```

With ThreadSanitizer (`g++ -std=c++17 -g -O1 -fsanitize=thread -pthread race_demo.cpp -o race_demo_tsan`), an abbreviated, illustrative report:

```text
==================
WARNING: ThreadSanitizer: data race (pid=12345)
  Write of size 4 at 0x000000c0a1b0 by thread T2:
    #0 worker(int) race_demo.cpp:10
  Previous write of size 4 at 0x000000c0a1b0 by thread T1:
    #0 worker(int) race_demo.cpp:10
  Location is global 'counter' of size 4 at 0x000000c0a1b0 (race_demo_tsan+0x0000000c0a1b0)
  Thread T2 (tid=12348, running) created by main thread at:
    #0 pthread_create
    #1 main race_demo.cpp:19
SUMMARY: ThreadSanitizer: data race race_demo.cpp:10 in worker(int)
==================
```

**Fix.** For a pure statistics counter, an atomic increment is sufficient, and relaxed ordering is enough because no other data depends on the counter:

```cpp
#include <atomic>
std::atomic<int> counter{0};
void worker(int iterations) {
  for (int i = 0; i < iterations; ++i) {
    counter.fetch_add(1, std::memory_order_relaxed);
  }
}
```

If the counter guards or publishes other data, use a mutex or acquire/release ordering instead.

### Worked Example 2: A Lock-Order Deadlock

**Example**

```cpp
// deadlock_demo.cpp
#include <chrono>
#include <mutex>
#include <thread>

std::mutex map_mutex;     // protects the occupancy map
std::mutex plan_mutex;    // protects the current plan

void update_map_then_plan() {
  std::lock_guard<std::mutex> a(map_mutex);
  std::this_thread::sleep_for(std::chrono::milliseconds(10));   // widens the window for the demo
  std::lock_guard<std::mutex> b(plan_mutex);
}

void replan_then_map() {
  std::lock_guard<std::mutex> a(plan_mutex);
  std::this_thread::sleep_for(std::chrono::milliseconds(10));
  std::lock_guard<std::mutex> b(map_mutex);
}

int main() {
  std::thread t1(update_map_then_plan);
  std::thread t2(replan_then_map);
  t1.join();
  t2.join();
}
```

The program hangs. Attach `gdb` to the stuck process:

```text
$ gdb -q -p $(pgrep -n deadlock_demo)
(gdb) set pagination off
(gdb) info threads
  Id   Target Id                                     Frame
* 1    Thread 0x7ffff7d8a740 (LWP 4101) "deadlock"   in __futex_abstimed_wait_common64 () from libc.so.6
  2    Thread 0x7ffff7d89640 (LWP 4102) "deadlock"   in __lll_lock_wait () from libc.so.6
  3    Thread 0x7ffff7588640 (LWP 4103) "deadlock"   in __lll_lock_wait () from libc.so.6
(gdb) thread 2
(gdb) bt
#0  __lll_lock_wait () from libc.so.6
#1  pthread_mutex_lock () from libc.so.6
#2  std::mutex::lock ()
#3  std::lock_guard<std::mutex>::lock_guard ()
#4  update_map_then_plan () at deadlock_demo.cpp:12
(gdb) frame 4
(gdb) print plan_mutex._M_mutex.__data.__owner
$1 = 4103
(gdb) print map_mutex._M_mutex.__data.__owner
$2 = 4102
```

The output above is illustrative. Thread LWP 4102 holds `map_mutex` and waits for `plan_mutex`, which LWP 4103 owns. LWP 4103 holds `plan_mutex` and waits for `map_mutex`. That is a wait cycle. The `__owner` field holds the owning thread's kernel thread ID. Member names depend on the glibc and libstdc++ versions, so use `ptype plan_mutex` to find them on your system.

ThreadSanitizer can report this defect even when the run did not hang, because it builds a lock-order graph:

```text
WARNING: ThreadSanitizer: lock-order-inversion (potential deadlock) (pid=4210)
  Cycle in lock order graph: M1 (0x...) => M2 (0x...) => M1
  Mutex M2 acquired here while holding mutex M1 in thread T1:
    #0 update_map_then_plan() deadlock_demo.cpp:12
  Mutex M1 acquired here while holding mutex M2 in thread T2:
    #0 replan_then_map() deadlock_demo.cpp:18
```

The four necessary conditions for deadlock are mutual exclusion, hold-and-wait, no preemption, and circular wait. Breaking any one prevents it, and the practical choices are:

| Strategy | How |
| --- | --- |
| Consistent lock order | Define a global hierarchy, for example map (level 1) before plan (level 2) before actuator (level 3), and always acquire in ascending order |
| Acquire together | `std::scoped_lock lk(map_mutex, plan_mutex);` (C++17) uses a deadlock-avoidance algorithm for that set of locks |
| Timed or try locks | `try_lock_for` with a bounded wait, then back off and log, for code that must not hang |
| Do not call out while locked | Never invoke callbacks, publish messages, or call into other components while holding a lock |
| Reduce sharing | Copy the data under a short lock and work on the copy |

### Memory Ordering and Visibility

#### Plain Flags Are Not Synchronization

```cpp
bool stop = false;                          // BUG: plain bool shared between threads

void worker() {
  while (!stop) { /* poll sensor */ }       // the optimizer may hoist the load out of the loop
}
```

At `-O0` this often works. At `-O2` the compiler may read `stop` once, producing an infinite loop. `volatile` does not fix this in C++, because it provides neither atomicity nor inter-thread ordering. Use `std::atomic<bool>`, and `std::stop_token` (C++20) for cooperative cancellation.

#### Publishing Data with Release and Acquire

```cpp
#include <atomic>

Config cfg;                                 // plain data
std::atomic<bool> ready{false};

void producer() {
  cfg = load_config();
  ready.store(true, std::memory_order_release);       // publishes cfg
}

void consumer() {
  if (ready.load(std::memory_order_acquire)) {        // synchronizes with the release store
    use(cfg);
  }
}
```

With `memory_order_relaxed` on both operations, the consumer may observe `ready == true` and still read stale `cfg`. Intel and AMD x86 processors have a strong hardware memory model that often hides this mistake, while ARM processors commonly found in robot computers reorder more aggressively. A defect that never appears on the development laptop but shows up on the target is a classic signature of an ordering bug. Compilers can also reorder independently of the hardware.

#### Related Pitfalls

- `std::shared_ptr`'s reference count is thread-safe, but concurrently reading and replacing the same `shared_ptr` object is a data race. Use a mutex or `std::atomic<std::shared_ptr<T>>` (C++20).
- Standard containers are not safe for concurrent modification. `std::map::operator[]` inserts, so even a "read" through it can be a write.
- A `const` member function is not automatically thread-safe if it touches `mutable` state such as a lazily computed cache.
- Python's GIL does not make compound operations atomic. `counter += 1` is a load, an add, and a store, and threads can interleave between them. Free-threaded Python builds (PEP 703) remove the GIL entirely, which makes races in pure Python and C extensions more visible [behavior depends on the Python version and build].

### Condition Variables

```cpp
// BUG: no predicate. A notify that fires before wait() is lost, and spurious wakeups are not handled.
std::unique_lock<std::mutex> lk(m);
cv.wait(lk);

// FIX: always wait with a predicate that checks real shared state
std::unique_lock<std::mutex> lk(m);
cv.wait(lk, [&] { return !queue.empty() || stop_requested; });
```

Rules that prevent lost wakeups:

- The shared state that the predicate reads (`queue`, `stop_requested`) must be modified while holding the same mutex the waiter uses.
- Notify after changing the state. Whether to hold the lock while notifying is a performance choice and not a correctness one.
- Use `wait_for` or `wait_until` with a timeout on paths that must not hang, and log when the timeout fires.

### ROS 2 Executors and Callback Groups

In ROS 2, an **executor** is the object that runs callbacks (timers, subscriptions, services, clients, actions) on one or more threads. A **callback group** controls which callbacks may run concurrently. A *mutually exclusive* group never runs two of its callbacks at the same time. A *reentrant* group allows any of its callbacks, including the same one, to overlap.

| Setup | Concurrency | Risks |
| --- | --- | --- |
| Single-threaded executor (the default for `spin`) | One callback at a time across everything it manages | No races between callbacks in it, but one long or blocking callback stalls all the others |
| Multi-threaded executor, default groups | Callbacks in the same mutually exclusive group are serialized. Different groups may run in parallel | Races on state shared across groups. Waiting on a callback in your own group deadlocks |
| Reentrant group | The same callback can overlap itself | Callback bodies must be thread-safe |
| Multiple executors on separate threads | Fully independent | Races across executors, shutdown ordering |
| Other threads (drivers, `std::thread`) | Concurrent with executor callbacks | Shared state needs explicit synchronization |

#### Example: Blocking on a Service Call Inside a Callback

```mermaid
sequenceDiagram
    participant EX as Executor thread
    participant TM as Timer callback
    participant CL as Service client
    participant SV as Service server
    EX->>TM: run callback
    TM->>CL: async_send_request
    CL->>SV: request sent
    TM->>TM: future get blocks the executor thread
    SV-->>CL: response arrives
    Note over EX,CL: The response must be dispatched by the same blocked executor thread, so the future never becomes ready
```

**Example: The buggy pattern**

```cpp
void tick() {
  auto req = std::make_shared<AddTwoInts::Request>();
  req->a = 1; req->b = 2;
  auto future = client_->async_send_request(req);
  auto res = future.get();      // BUG: blocks the only thread that could deliver the response
}
```

A backtrace of the hung node shows the wait inside the callback (illustrative):

```text
Thread 1 (LWP 7312 "planner"):
#0  futex_wait ()
#1  std::__basic_future<...>::wait ()
#2  PlannerNode::tick () at planner.cpp:23
#3  rclcpp::GenericTimer<...>::execute_callback ()
#4  rclcpp::Executor::execute_any_executable ()
#5  rclcpp::executors::SingleThreadedExecutor::spin ()
```

**Example: A fix using a separate callback group, a multi-threaded executor, and a bounded wait**

```cpp
#include <chrono>
#include <future>
#include <memory>
#include "rclcpp/rclcpp.hpp"
#include "example_interfaces/srv/add_two_ints.hpp"

using namespace std::chrono_literals;
using AddTwoInts = example_interfaces::srv::AddTwoInts;

class PlannerNode : public rclcpp::Node {
 public:
  PlannerNode() : Node("planner") {
    // The client lives in its own group so its response can be dispatched
    // on another thread while the timer callback waits.
    client_group_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
    client_ = create_client<AddTwoInts>(
        "add_two_ints", rmw_qos_profile_services_default, client_group_);
    // The timer stays in the node's default callback group.
    timer_ = create_wall_timer(500ms, [this]() { tick(); });
  }

 private:
  void tick() {
    if (!client_->service_is_ready()) {
      RCLCPP_WARN(get_logger(), "service not ready; skipping tick");
      return;
    }
    auto req = std::make_shared<AddTwoInts::Request>();
    req->a = 1;
    req->b = 2;
    auto future = client_->async_send_request(req);
    // Never wait forever inside a callback.
    if (future.wait_for(2s) != std::future_status::ready) {
      RCLCPP_ERROR(get_logger(), "service call timed out");
      return;
    }
    RCLCPP_INFO(get_logger(), "sum = %ld", static_cast<long>(future.get()->sum));
  }

  rclcpp::CallbackGroup::SharedPtr client_group_;
  rclcpp::Client<AddTwoInts>::SharedPtr client_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char** argv) {
  rclcpp::init(argc, argv);
  auto node = std::make_shared<PlannerNode>();
  rclcpp::executors::MultiThreadedExecutor executor(rclcpp::ExecutorOptions(), 2);
  executor.add_node(node);
  executor.spin();
  rclcpp::shutdown();
  return 0;
}
```

**Key Points**

- Placing the client in a different group is necessary but not sufficient. A single-threaded executor still has only one thread, so use a multi-threaded executor with at least two threads. If the client and the timer share one mutually exclusive group, the deadlock remains even with many threads.
- The most robust design avoids blocking entirely: send the request asynchronously and handle the response in a callback or continuation.
- The exact signatures of `create_client` and the return type of `async_send_request` differ between ROS 2 distributions, so check the API of your release.
- `rclpy` has the same hazard: calling `future.result()` or spinning on a future inside a callback on a single-threaded executor can stall.

#### Other ROS 2 Concurrency Checks

- **Shared state between callbacks.** Subscriptions and timers in different groups can run in parallel on a multi-threaded executor, so shared members need a lock or an atomic.
- **Message ownership.** With intra-process communication, a subscriber may receive a shared `const` message pointer. Modifying it, or holding it while the publisher reuses the buffer, is a race.
- **Driver threads.** Do not touch node state from vendor SDK callbacks. Push data into a thread-safe queue and process it in an executor callback.
- **Shutdown and lifetime.** Timers and subscriptions can fire while objects are being destroyed. Capture `weak_from_this()` in callbacks that can outlive the node, and join your own threads before the node is destroyed.
- **Executor starvation.** A long callback delays every other callback in that thread. Measure callback durations (tracing below) instead of guessing.
- **Ordering across topics.** Messages on different topics have no mutual ordering guarantee. Use message timestamps and synchronizers when fusing data, and use QoS `deadline` and `liveliness` policies to detect stalled publishers.
- **Tracing.** `ros2_tracing` (built on LTTng) records callback start and end events and executor activity with low overhead. Run `ros2 trace -s my_session` to start a trace session and see `ros2 trace --help` for kernel-event options on your distribution.

### Asynchronous Code with asyncio and Futures

`asyncio` runs many tasks cooperatively on one thread. Tasks switch only at `await` points, so plain data races between tasks are impossible, but three other failure families are common: blocking the event loop, un-awaited or abandoned work, and logical races across `await` points.

**Example: Three classic async bugs**

```python
#!/usr/bin/env python3
"""asyncio pitfalls: blocking the loop, un-awaited coroutine, lost task exception."""
import asyncio
import time


async def read_lidar() -> str:
    await asyncio.sleep(0.05)
    return "scan"


async def failing_logger() -> None:
    await asyncio.sleep(0.1)
    raise RuntimeError("disk full")        # nobody ever observes this exception


async def planner_tick() -> None:
    time.sleep(0.4)                        # BUG: blocks the entire event loop


async def main() -> None:
    asyncio.create_task(failing_logger())  # BUG: fire-and-forget, no reference, no handler
    read_lidar()                           # BUG: coroutine created but never awaited
    await planner_tick()
    await asyncio.sleep(0.5)


asyncio.run(main(), debug=True)
```

**Output**

Illustrative; exact message formats vary between Python versions:

```text
WARNING:asyncio:Executing <Task pending name='Task-1' coro=<main() running at demo.py:25> ...> took 0.401 seconds
demo.py:24: RuntimeWarning: coroutine 'read_lidar' was never awaited
Task exception was never retrieved
future: <Task finished name='Task-2' coro=<failing_logger() done, ...> exception=RuntimeError('disk full')>
```

**Example: Corrected version**

```python
#!/usr/bin/env python3
import asyncio
import logging
import time

logging.basicConfig(level=logging.INFO)
_background: set[asyncio.Task] = set()      # the event loop keeps only weak references to tasks


def spawn(coro, name: str) -> asyncio.Task:
    """Start a background task, keep a strong reference, and log any failure."""
    task = asyncio.create_task(coro, name=name)
    _background.add(task)

    def _done(t: asyncio.Task) -> None:
        _background.discard(t)
        if not t.cancelled() and t.exception() is not None:
            logging.error("task %s failed", t.get_name(), exc_info=t.exception())

    task.add_done_callback(_done)
    return task


async def read_lidar() -> str:
    await asyncio.sleep(0.05)
    return "scan"


async def failing_logger() -> None:
    await asyncio.sleep(0.1)
    raise RuntimeError("disk full")


async def planner_tick() -> None:
    await asyncio.to_thread(time.sleep, 0.4)   # move blocking work off the loop (Python 3.9+)


async def main() -> None:
    spawn(failing_logger(), "logger")
    scan = await read_lidar()
    await planner_tick()
    await asyncio.sleep(0.5)
    logging.info("got %s", scan)


asyncio.run(main(), debug=True)
```

On Python 3.11 and later, `asyncio.TaskGroup` provides structured concurrency: child tasks cannot outlive the group, and an exception in one child cancels its siblings and is propagated.

#### Async Debugging Aids

| Aid | Purpose |
| --- | --- |
| `asyncio.run(main(), debug=True)`, `PYTHONASYNCIODEBUG=1`, or `python -X dev` | Logs callbacks that run longer than `loop.slow_callback_duration` (default 0.1 s), reports un-awaited coroutines with creation context, and enables extra checks |
| `asyncio.all_tasks()` and `task.print_stack()` | Enumerate and inspect pending tasks from inside the program |
| `python -m asyncio ps PID` and `pstree PID` | Inspect a running process's task tree from outside (available in Python 3.14 and later) |
| `loop.set_exception_handler(...)` | Central place to log exceptions that escape tasks |
| `threading.excepthook` | Reports uncaught exceptions that would otherwise silently kill a thread |
| `asyncio.wait_for(...)`, `asyncio.timeout(...)` (3.11+) | Bound every external wait |

#### Logical Races Across `await`

```python
async def bump(state: dict) -> None:
    current = state["count"]
    await asyncio.sleep(0)              # another task can run here
    state["count"] = current + 1        # BUG: may overwrite an update made in the meantime
```

Protect the read-modify-write with `asyncio.Lock`, or restructure so that no `await` occurs between the read and the write.

#### Mixing Threads and Event Loops

Event loop objects are not thread-safe. From another thread, use the thread-safe entry points:

```python
# From a worker thread, schedule work on the loop that owns the tasks
loop.call_soon_threadsafe(callback, arg)
future = asyncio.run_coroutine_threadsafe(coro(), loop)
result = future.result(timeout=2.0)       # bounded wait
```

Calling a loop method such as `loop.call_soon` or touching a task directly from another thread is a data race. A thread-pool worker that raises an exception and is never awaited loses that exception unless it is retrieved from its `Future` or logged by a hook.

#### C++ Futures

- A future returned by `std::async` with the `std::launch::async` policy blocks in its destructor until the task finishes. Discarding the returned future therefore turns "fire and forget" into a blocking call.
- An exception thrown in an async task is stored in the future and rethrown by `get()`. If `get()` is never called, the failure is silent.
- Destroying a joinable `std::thread` calls `std::terminate`, which is the usual cause of "terminate called without an active exception". Prefer `std::jthread` (C++20), which joins on destruction and supports `std::stop_token`.

### Real-Time Concerns: Priority Inversion, Contention, and Jitter

**Priority inversion.** A high-priority real-time thread blocks on a mutex held by a low-priority thread. A medium-priority thread then preempts the low-priority holder, so the high-priority thread effectively waits on the medium one. The 1997 Mars Pathfinder resets are a widely cited real example, where the fix was enabling priority inheritance on the affected mutex.

```cpp
#include <pthread.h>

pthread_mutex_t g_state_mutex;

void init_pi_mutex() {
  pthread_mutexattr_t attr;
  pthread_mutexattr_init(&attr);
  pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);   // holder inherits waiter's priority
  pthread_mutex_init(&g_state_mutex, &attr);
  pthread_mutexattr_destroy(&attr);
}
```

`std::mutex` does not expose a protocol choice, so real-time sections that need priority inheritance typically use pthread mutexes directly. Real-time behavior depends on the kernel configuration (for example, a PREEMPT_RT kernel) and on the scheduling policy and priorities in use.

**Contention sizing.** For a mutex acquired at rate $\lambda$ per second with mean hold time $s$ seconds, the lock utilization is:

$$\rho = \lambda s$$

As $\rho$ approaches 1, waiting times grow rapidly. For example, 1000 acquisitions per second with a 0.5 ms hold time gives $\rho = 0.5$. Shorten critical sections, split the lock, or copy-on-read before looking at anything else.

**Measuring.**

```bash
# Scheduling latency and run/wait timeline across the system
sudo perf sched record -- sleep 10
sudo perf sched latency
sudo perf sched timehist | head -50

# Real-time scheduling jitter on the machine (rt-tests package)
sudo cyclictest -m -p 95 -i 1000 -l 100000

# Run a process under SCHED_FIFO for experiments
sudo chrt -f 80 ./controller
```

**Key Points**

- Avoid locks, heap allocation, and blocking I/O inside hard real-time loops. Communicate with non-real-time threads through bounded lock-free queues or triple buffers.
- Lock-free structures bring their own failure modes (ABA problems, memory-ordering mistakes), so test them with TSan, stress runs, and where possible a model checker.
- Debug builds and sanitizers change timing. Use them to verify logic, then verify timing separately on an optimized build with tracing.

### Low-Intrusion Instrumentation

Logging with `printf` or a mutex-protected logger adds synchronization and I/O delay, and it can hide the very race being investigated. A fixed-size, lock-free **trace ring buffer** records events with a few tens of nanoseconds of overhead [Inference: measure on your target hardware] and can be read post-mortem from a core file.

**Example**

```cpp
// trace_ring.hpp
#pragma once
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <sys/syscall.h>
#include <unistd.h>

struct TraceEvent {
  std::uint64_t t_ns{0};
  std::uint32_t tid{0};
  std::uint32_t id{0};
  std::uint64_t arg{0};
};

inline std::uint32_t current_tid() {
  thread_local const std::uint32_t tid = static_cast<std::uint32_t>(::syscall(SYS_gettid));
  return tid;
}

template <std::size_t N>
class TraceRing {
  static_assert((N & (N - 1)) == 0, "N must be a power of two");

 public:
  void record(std::uint32_t id, std::uint64_t arg = 0) noexcept {
    const std::uint64_t slot = head_.fetch_add(1, std::memory_order_relaxed);
    TraceEvent& e = buf_[slot & (N - 1)];
    e.t_ns = static_cast<std::uint64_t>(
        std::chrono::duration_cast<std::chrono::nanoseconds>(
            std::chrono::steady_clock::now().time_since_epoch()).count());
    e.tid = current_tid();
    e.id = id;
    e.arg = arg;
  }

  // Call only after writer threads have stopped. Reading while writers run races with them
  // and can return torn entries; the same applies if a writer stalls for a full wrap of N events.
  void dump(std::FILE* out) const {
    const std::uint64_t head = head_.load(std::memory_order_acquire);
    const std::uint64_t count = std::min<std::uint64_t>(head, N);
    std::vector<TraceEvent> events;
    events.reserve(static_cast<std::size_t>(count));
    for (std::uint64_t i = head - count; i < head; ++i) events.push_back(buf_[i & (N - 1)]);
    std::sort(events.begin(), events.end(),
              [](const TraceEvent& a, const TraceEvent& b) { return a.t_ns < b.t_ns; });
    for (const auto& e : events) {
      std::fprintf(out, "%llu tid=%u id=%u arg=%llu\n",
                   static_cast<unsigned long long>(e.t_ns), e.tid, e.id,
                   static_cast<unsigned long long>(e.arg));
    }
  }

 private:
  std::atomic<std::uint64_t> head_{0};
  std::array<TraceEvent, N> buf_{};
};

enum : std::uint32_t { EV_LOCK_WAIT = 1, EV_LOCK_ACQUIRED, EV_LOCK_RELEASED, EV_CB_BEGIN, EV_CB_END };
inline TraceRing<4096> g_trace;
```

Usage around a suspect lock:

```cpp
g_trace.record(EV_LOCK_WAIT, reinterpret_cast<std::uint64_t>(&map_mutex));
std::lock_guard<std::mutex> lk(map_mutex);
g_trace.record(EV_LOCK_ACQUIRED, reinterpret_cast<std::uint64_t>(&map_mutex));
```

**Output**

Illustrative post-mortem dump sorted by time. The interleaving of `LOCK_WAIT` and `LOCK_ACQUIRED` events with the mutex address in `arg` shows which thread waited on which lock:

```text
118200000100 tid=4102 id=1 arg=140737488346400
118200000180 tid=4102 id=2 arg=140737488346400
118200000220 tid=4103 id=1 arg=140737488346448
118200000290 tid=4103 id=2 arg=140737488346448
118210000500 tid=4102 id=1 arg=140737488346448
118210000540 tid=4103 id=1 arg=140737488346400
```

The last two lines show each thread waiting on the lock the other holds, with no later `LOCK_ACQUIRED` event for either. In a core file, inspect `g_trace.head_` and `g_trace.buf_` with GDB or a script, which avoids running code in a possibly inconsistent process.

Additional low-intrusion guidance:

- Log thread ID, a monotonic timestamp, and a sequence or mission ID with every event.
- Prefer per-thread buffers or counters over shared logging in hot paths.
- Treat logging as a probe that can itself change behavior, and compare runs with and without it.

### Designing Concurrency to Be Debuggable

| Pattern | Benefit |
| --- | --- |
| **Thread confinement**: each mutable object is owned by exactly one thread or executor group | Removes whole classes of races by construction |
| **Message passing / actor style**: threads exchange immutable messages through bounded queues | Makes ordering and ownership explicit and traceable |
| **Immutable or copy-on-write snapshots** | Readers never need a lock; writers publish a new snapshot atomically |
| **Lock hierarchy** documented in code and enforced with annotations | Makes lock-order inversions impossible to introduce silently |
| **Small critical sections** with no callbacks or I/O inside | Reduces contention and deadlock opportunities |
| **RAII for all locks and threads** (`std::scoped_lock`, `std::jthread`) | Prevents leaked locks and `std::terminate` on destruction |
| **Timeouts on every blocking wait** with logging on expiry | Turns silent hangs into diagnosable errors |
| **Bounded queues** with an explicit overflow policy | Prevents unbounded memory growth and hidden latency |
| **Structured concurrency** (`TaskGroup`, `jthread` plus `stop_token`) | Child work cannot outlive its parent |
| **Heartbeats and progress counters** for each critical thread | A watchdog can detect a dead or stalled thread |
| **Explicit state machines** (for example, lifecycle nodes) | Prevents commands from being applied in the wrong state |
| **Named threads and tasks** | Every dump and trace becomes readable |
| **Dependency-injected clocks and executors** | Tests can run the code deterministically |

### Regression Testing and CI

- Add a test that reproduces the defect, and run it many times: `--gtest_repeat`, `ctest --repeat until-fail:N`, or the stress harness above.
- Run the unit and integration suites under ThreadSanitizer in CI on at least one job, with a maintained suppressions file for known third-party reports.
- Run AddressSanitizer in a separate job to catch lifetime bugs that appear at shutdown or reconfiguration.
- Seed all randomness, record the seed, and keep failing seeds as permanent test cases.
- Keep stress parameters (CPU count, affinity, load) fixed in CI so rates are comparable between runs.
- Size repeat counts with $n \ge \ln(1-c)/\ln(1-p)$ before declaring a flaky test fixed.
- Test on the target architecture (for example, ARM) at least periodically, because ordering bugs may not appear on x86.

### Safety Considerations

- **Hangs are physical events.** A deadlocked control thread may leave actuators holding the last command, and a stalled perception thread may feed stale data to the planner. Design an independent watchdog or safety controller that brings the robot to a safe state when progress counters stop advancing.
- **Never weaken safety functions to remove a deadlock or a race.** Do not delete locks, disable safety-monitoring threads, or lengthen watchdog timeouts to make a symptom disappear. Changes to safety-related software follow your organization's functional-safety process and the applicable standards.
- **Pausing threads is intrusive.** Stopping a control thread in a debugger, or using `scheduler-locking` to freeze others, may trip a watchdog or leave outputs in a hazardous state. Prefer tracing, recording, and replay on live hardware, and debug with actuators disabled or the robot on a stand whenever motion is not required.
- **Keep the emergency stop reachable** and use reduced speed and force limits during any live concurrency experiment.
- **Delay injection and chaos testing belong in simulation or bench setups first.** Only run them on hardware with the hazards assessed.
- **Do not attach debuggers to safety-rated processes** unless your procedures allow it, and treat unexpected motion or a missed protective stop as a safety event to be secured and investigated before debugging continues.
- **Protect debug access.** Core files and ptrace access expose process memory. Restrict who can attach, store cores securely, and remove relaxed `ptrace` settings from production images.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Process alive, no progress, CPU near 0% | Deadlock, lost wakeup, or wait on an event that never comes | `thread apply all bt`, check lock owners, review predicates and timeouts |
| Process alive, no progress, one core at 100% | Spin loop, livelock, retry storm | Sample stacks several times, inspect loop exit conditions and backoff |
| Works at `-O0`, hangs at `-O2` | Plain shared flag or missing atomic | Use `std::atomic`, run under TSan |
| Works on x86, fails on ARM | Memory-ordering bug | Use acquire/release, test on the target, run TSan |
| Failure disappears with logging or under the debugger | Timing perturbation | Use a trace ring, rr chaos mode, or sanitizer runs |
| `terminate called without an active exception` | Destroyed a joinable `std::thread` | Join or detach deliberately, or use `std::jthread` |
| TSan: "unexpected memory mapping" at startup | Kernel ASLR entropy incompatible with that runtime version | Update the toolchain, or adjust `vm.mmap_rnd_bits` on development machines |
| TSan reports races inside middleware or other libraries | Uninstrumented library or custom synchronization | Rebuild with TSan, add targeted suppressions, verify they are false positives |
| ROS 2 node stops responding after a service call | Blocking wait in a callback on the same executor or group | Separate callback groups plus a multi-threaded executor, or make the call non-blocking |
| Timers fire late or drift | A long or blocking callback occupying the executor thread | Measure callback durations, move work off the executor, add threads or groups |
| Python worker thread vanished, rest of the app runs | Uncaught exception in the thread | Install `threading.excepthook`, add heartbeats |
| `Task was destroyed but it is pending!` | Task garbage-collected or loop closed early | Keep strong references, cancel and await tasks on shutdown |
| `coroutine ... was never awaited` | Missing `await` | Add `await` or schedule with `create_task` and keep the reference |
| `Task exception was never retrieved` | Fire-and-forget task failed silently | Add a done callback, use `TaskGroup`, or install a loop exception handler |
| Discarded `std::async` future blocks | Future destructor waits for the task | Keep the future, or use a thread pool |
| CUDA error reported at an unrelated later call | Asynchronous kernel failure surfaced at the next sync point | Run with `CUDA_LAUNCH_BLOCKING=1`, use `compute-sanitizer` |
| `strace` or `gdb` cannot attach | Another tracer attached, or `ptrace` restrictions | Detach the other tool, check Yama `ptrace_scope` and container capabilities |

### Anti-Patterns

| Anti-pattern | Why it fails | Better practice |
| --- | --- | --- |
| Adding `sleep` calls to "fix" ordering | Hides the bug until timing changes; adds latency | Establish a real happens-before relation |
| Using `volatile` for thread communication | No atomicity or ordering guarantee in C++ | `std::atomic` or a mutex |
| Treating a "benign" data race as acceptable | Undefined behavior; compilers can transform the code | Make the access atomic or protect it |
| Wrapping everything in one big lock | Contention, priority inversion, hidden deadlocks | Reduce sharing; use small, ordered locks |
| Calling callbacks or publishing while holding a lock | Re-entrancy and lock-order inversions | Copy the data, release the lock, then call out |
| Waiting on `future.get()` inside the executor that must deliver the result | Executor deadlock | Separate groups plus threads, or asynchronous continuations |
| Fire-and-forget threads or tasks | Lost exceptions, shutdown crashes | Own every thread and task; join or cancel at shutdown |
| Waiting without a timeout | Silent infinite hangs | Bounded waits with logging |
| Declaring a flaky bug fixed after one clean run | Insufficient evidence | Repeat to a calculated confidence |
| Debugging only on the development laptop | Misses ARM ordering and real-time timing issues | Test on target hardware as well |
| Disabling a safety thread or watchdog to get past a hang | Removes protection | Diagnose the cause; follow the safety process |

### Debugging Checklist

- Is the symptom classified (stalled idle, stalled spinning, corruption, crash, timing)?
- Were thread stacks, a core snapshot, logs with thread IDs, and software versions captured before restarting?
- Does the failure change with one thread, one CPU, a different optimization level, or a different architecture?
- Is there an automated reproduction with a measured failure rate and a recorded seed?
- Has the code run under ThreadSanitizer (and, separately, AddressSanitizer) with known third-party reports triaged?
- Are all shared mutable objects either confined to one thread, immutable, atomic, or protected by a documented lock?
- Is there a documented lock order, and does every multi-lock path follow it?
- Do all blocking waits have timeouts, and do all condition-variable waits use predicates?
- Do executor callbacks avoid blocking on work that depends on their own executor?
- Are every thread and async task owned, named, and cleaned up on shutdown, with exceptions logged?
- Does a regression test fail before the fix and pass after it over enough repeated runs?
- Were safety functions and watchdogs left intact throughout?

**Key Points**

- Concurrency bugs depend on interleavings. Count on non-determinism, so replace "it ran fine once" with measured failure rates and confidence intervals computed from many runs.
- Distinguish data races (unsynchronized conflicting accesses, undefined behavior in C++) from race conditions (timing-dependent logic), because they are found and fixed differently.
- Classify hangs by CPU use: blocked threads at 0% suggest deadlock or lost wakeups, while a busy core suggests spinning or livelock. Capture stacks with `gdb`, `gcore`, `py-spy`, or `faulthandler` before restarting.
- ThreadSanitizer finds races from happens-before analysis even when the bad interleaving did not occur. Use it with Clang thread-safety annotations, Helgrind or DRD where recompilation is impossible, and rr chaos mode plus reverse watchpoints for corruption.
- Deadlocks need a wait cycle. Break it with a global lock order, `std::scoped_lock`, timed locks, and by never calling out while locked.
- Memory-ordering bugs can hide on x86 and surface on ARM robot hardware. Use `std::atomic` with release/acquire for publication, and never use plain flags or `volatile` for inter-thread signals.
- In ROS 2, callback groups and executor thread counts decide what can run in parallel. Blocking on a service response inside the callback group that must process it deadlocks the node.
- In `asyncio`, avoid blocking the event loop, keep references to tasks, retrieve their exceptions, and never share loop objects across threads without thread-safe entry points.
- Prefer designs that remove sharing: thread confinement, immutable snapshots, message passing, structured concurrency, timeouts, heartbeats, and named threads.
- Verify fixes with repeated stress runs sized by $n \ge \ln(1-c)/\ln(1-p)$, and keep TSan and stress jobs in CI.
- Behavior, flags, and tool availability vary by compiler, kernel, Python and ROS 2 version, and hardware, so confirm details against your own toolchain.
- Never disable or weaken safety functions, and treat hung or stalled control paths as safety-relevant.

**Conclusion**

Debugging concurrent and asynchronous robot software combines tools with design discipline. The tools make hidden orderings visible: sanitizers analyze happens-before relations, record-and-replay turns a rare failure into a repeatable one, thread dumps expose wait cycles, and traces show where time and contention accumulate. The design practices shrink the problem: confine state to one owner, publish immutable data, enforce a lock order, bound every wait, and own every thread and task. With statistical evidence for reproduction and for verification, intermittent defects that once appeared only in the field can be diagnosed, fixed, and prevented from returning, while safety functions stay intact throughout.

**Related Topics**

- Memory model details: C++ atomics, acquire/release, and fences
- Lock-free queues, triple buffering, and wait-free design for real-time loops
- Real-time Linux (PREEMPT_RT), scheduling policies, and CPU isolation
- Tracing with LTTng, `ros2_tracing`, ftrace, and `perf` for latency analysis
- Executor internals and scheduling analysis in ROS 2
- Sanitizers in depth: ThreadSanitizer, AddressSanitizer, UBSan, and MemorySanitizer
- Systematic concurrency testing and model checking (Loom, stateless model checkers)
- GPU and asynchronous I/O debugging (CUDA streams, `compute-sanitizer`)
- Fault injection and chaos testing for robotic systems
- Watchdogs, heartbeats, and safe-state design for stalled control loops