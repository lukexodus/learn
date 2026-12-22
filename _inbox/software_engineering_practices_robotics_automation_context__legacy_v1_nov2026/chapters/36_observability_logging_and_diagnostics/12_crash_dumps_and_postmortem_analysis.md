## Crash Dumps and Postmortem Analysis


### Purpose and Scope

A **crash dump** is a snapshot of a failed program's state: memory, CPU registers, thread stacks, and loaded modules. **Postmortem analysis** is the discipline of using that snapshot, together with logs, recordings, and version information, to explain why the failure happened and how to prevent it.

Robotics and automation make this harder than in typical server software:

- **Failures are rare and hard to reproduce.** A crash may depend on a specific floor, lighting condition, message timing, or sensor glitch.
- **Developers are rarely present.** Robots run in warehouses, farms, hospitals, and homes, so the evidence must be captured automatically.
- **Resources are constrained.** Embedded compute has limited disk, slow storage (eMMC, SD), and intermittent uplink.
- **The cost of failure is physical.** A crashed process can leave actuators in an unexpected state.
- **Data may be sensitive.** Memory images can contain camera frames, credentials, and personal data.

**Safety boundary**: Crash handling is a diagnostic mechanism, not a safety function. The robot must fail safe when a process dies, through hardware command timeouts, safety-rated controllers, and brake or stop logic that does not depend on any software crash handler. Dump collection must never delay or interfere with that behavior.

**Scope note**: This reference covers capturing, symbolizing, and analyzing crash artifacts, and the technical postmortem workflow. Organizational incident-response practices (roles, paging, communications) are a separate topic.

Behavior and defaults described below vary by Linux distribution, kernel, systemd, ROS 2 distribution, and toolchain version. Verify on your target platform.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Signal** | An asynchronous notification delivered to a process by the kernel or another process. Fatal signals such as `SIGSEGV` terminate the process |
| **Core dump** | A file (ELF core) containing the process's memory mappings, registers, and notes at the time of termination |
| **Minidump** | A compact crash file (Breakpad/Crashpad format) with thread contexts, stack memory, and a module list. It is much smaller than a core and needs separate symbol files |
| **Kernel crash dump** | A memory image of the whole system after a kernel panic (for example `kdump` / `vmcore`), or small persisted panic logs (`pstore`) |
| **Backtrace / stack trace** | The chain of function calls that led to the current point of execution. Frame #0 is the innermost frame, where the fault occurred |
| **Debug symbols** | DWARF data mapping addresses to functions, source lines, and variables. They may live inside the binary or in a separate `.debug` file |
| **Build ID** | A unique identifier (`NT_GNU_BUILD_ID` note) embedded in each ELF binary, used to match a crash artifact to the exact binary and symbols |
| **Symbolization** | Translating raw addresses into function names and source lines |
| **Crash signature** | A normalized fingerprint (for example the top few symbolized frames) used to group identical crashes |
| **Postmortem debugging** | Analysis of a failure after the fact, as opposed to attaching a debugger to a live process |

**Refreshers for related concepts**

- **ASLR (address space layout randomization)** places code and libraries at randomized addresses each run. Raw addresses in a crash report are only meaningful together with module load bases or offsets.
- **ROS 2 launch** is the orchestration system that starts and supervises nodes as OS processes. It reports a process's exit status when it ends.
- **rosbag2** records ROS 2 topics to files (SQLite3 or MCAP). It can also run in a snapshot mode, where it keeps a rolling in-memory buffer and writes it out on request.

---

### Failure Taxonomy for Robotic Software

| Failure | Typical signal or exit | Artifact produced | First step |
| --- | --- | --- | --- |
| Null or dangling pointer dereference | `SIGSEGV` | Core / minidump | Backtrace, inspect fault address and `this` |
| Use-after-free, heap corruption | `SIGSEGV` or `SIGABRT` (`free(): invalid pointer`) | Core | Reproduce under AddressSanitizer |
| Uncaught C++ exception | `SIGABRT` after `std::terminate` | Core, stderr message | Read `what()` in logs, backtrace of throw site |
| Failed assertion | `SIGABRT` | Core, assertion message | Read message, inspect arguments |
| Stack overflow (deep recursion, huge stack arrays) | `SIGSEGV` near stack guard | Core with a very deep or truncated stack | Check stack size and recursion |
| Out-of-memory kill | `SIGKILL` (exit 137) | **No core**; kernel log entry | `dmesg`/`journalctl -k`, memory trend |
| Illegal instruction | `SIGILL` | Core | Check build flags (for example `-march=native`) against the target CPU |
| Bus error | `SIGBUS` | Core | Truncated mmap file, unlinked shared memory, misaligned access on some ARM cores |
| Arithmetic fault | `SIGFPE` | Core | Integer divide by zero |
| Sandbox violation | `SIGSYS` | Core | Container seccomp profile |
| Deadlock or livelock | None (hang) | **None unless forced** | Force a dump with a watchdog signal or `gcore` |
| Python exception | Traceback, exit 1 | Log | Read traceback. Use `faulthandler` for native crashes in extensions |
| Real-time deadline overrun | Watchdog kill | Depends on watchdog | Check scheduling, priority inversion, blocking calls |
| Driver or GPU fault | Kernel messages, process error | Kernel log | `dmesg` for driver errors, vendor tools |
| Kernel panic or power loss | System reset | `pstore`, persistent journal, `vmcore` if configured | Persistent logs, file-system integrity |
| Hardware fault (memory, storage, brown-out) | Random crashes in unrelated code | Scattered signatures | Look for correlation by robot, not by code path |

**Exit status conventions**: A shell reports a signal-terminated process as `128 + signal` (139 for `SIGSEGV`, 134 for `SIGABRT`, 137 for `SIGKILL`, 143 for `SIGTERM`). ROS 2 launch commonly reports the negative signal number (for example -11) [Inference: the exact format depends on the launch version]. A rapid pattern of the same exit status across robots is a strong signal for software defects. A scatter of different signatures on one robot suggests hardware.

---

### Capture Pipeline Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" role="img" aria-label="Crash bundle anatomy">
<rect x="0" y="0" width="860" height="380" fill="#f8f9fb" stroke="#c9ced6" />
<text x="430" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Crash Bundle Anatomy (svg_diagram)</text>
<rect x="20" y="55" width="230" height="52" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="135" y="78" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Core dump / minidump</text>
<text x="135" y="96" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">memory, registers, thread stacks</text>
<rect x="20" y="118" width="230" height="52" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="135" y="141" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Binaries + debug symbols</text>
<text x="135" y="159" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">matched by build ID</text>
<rect x="20" y="181" width="230" height="52" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="135" y="204" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Logs</text>
<text x="135" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">journal, /rosout, kernel, middleware</text>
<rect x="20" y="244" width="230" height="52" rx="8" fill="#f3e8ff" stroke="#9333ea" />
<text x="135" y="267" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">Data snapshot</text>
<text x="135" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">rosbag ring buffer, diagnostics, TF</text>
<rect x="20" y="307" width="230" height="52" rx="8" fill="#fee2e2" stroke="#dc2626" />
<text x="135" y="330" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f2937">System + version manifest</text>
<text x="135" y="348" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">git SHA, images, firmware, map, config</text>
<rect x="330" y="140" width="200" height="100" rx="10" fill="#e5e7eb" stroke="#4b5563" />
<text x="430" y="175" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1f2937">Postmortem Analysis</text>
<text x="430" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">symbolize, correlate by time,</text>
<text x="430" y="214" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">classify, test hypotheses</text>
<rect x="620" y="95" width="220" height="60" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="730" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Root cause and</text>
<text x="730" y="138" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">contributing factors</text>
<rect x="620" y="165" width="220" height="50" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="730" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Fix + regression test</text>
<rect x="620" y="225" width="220" height="50" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="730" y="255" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Better detection + runbook</text>
<line x1="250" y1="81" x2="328" y2="175" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="250" y1="144" x2="328" y2="188" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="250" y1="207" x2="328" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="250" y1="270" x2="328" y2="212" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="250" y1="333" x2="328" y2="225" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="530" y1="180" x2="618" y2="125" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="530" y1="190" x2="618" y2="190" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
<line x1="530" y1="200" x2="618" y2="250" stroke="#374151" stroke-width="2" marker-end="url(#arr2)" />
</svg>

```mermaid
flowchart TD
    A["Process terminates abnormally"] --> B{"Signal or exit status"}
    B -->|"SIGSEGV, SIGABRT, SIGBUS, SIGFPE, SIGILL"| C["Kernel writes core or hands it to handler"]
    B -->|"SIGKILL (exit 137)"| D["No core: check kernel log for OOM or external kill"]
    B -->|"Hang detected by watchdog"| E["Watchdog sends SIGABRT or runs gcore"]
    C --> F["Crash handler: compress, store, enforce quota"]
    E --> F
    D --> G["Collect kernel and memory evidence"]
    F --> H["Bundle collector: logs, bag snapshot, manifest"]
    G --> H
    H --> I["Local storage on data partition"]
    I --> J["Upload metadata first, full core on demand"]
    J --> K["Symbolize, group by signature, analyze"]
    K --> L["Fix, regression test, deploy, monitor crash rate"]
```

---

### Enabling Core Dump Capture on Linux

Three things must be true for a core dump to appear: the resource limit must allow it, the kernel must have a destination for it, and the process must be dumpable.

#### Checking and Setting the Basics

```bash
# Where do cores go, and are they allowed?
cat /proc/sys/kernel/core_pattern
ulimit -c                       # 0 means disabled for this shell
sysctl fs.suid_dumpable kernel.core_uses_pid kernel.core_pipe_limit

# Allow cores in the current shell (child processes inherit)
ulimit -c unlimited
```

For processes started by systemd, the limit is a unit setting:

```ini
# /etc/systemd/system/nav_stack.service.d/coredump.conf
[Service]
LimitCORE=infinity
```

The `kernel.core_pattern` value controls the destination. It is either a file path template or a pipe (`|`) to a handler program:

```bash
# Option A: plain files on a dedicated data partition
sudo mkdir -p /data/cores && sudo chmod 1777 /data/cores
echo '/data/cores/core.%e.%p.%t.%s' | sudo tee /proc/sys/kernel/core_pattern

# Persist across reboots
echo 'kernel.core_pattern=/data/cores/core.%e.%p.%t.%s' | sudo tee /etc/sysctl.d/60-core.conf
```

Common template specifiers include `%e` (executable name), `%p` (PID), `%t` (timestamp), `%s` (signal number), and `%h` (hostname). See `man 5 core` for the full list on your system.

#### Using systemd-coredump

`systemd-coredump` is a service that acquires, saves, and processes core dumps handed to it by the kernel. systemd installs a sysctl file (`/usr/lib/sysctl.d/50-coredump.conf`) that points `kernel.core_pattern` at it, and that file can be masked or overridden to use a different handler. `coredumpctl` retrieves saved dumps regardless of where they are stored, shows information about them, and can pass them to gdb. It also records metadata and a backtrace in the journal, so crashes can be correlated with log lines from the same boot. [systemd coredump +2](https://gitweb-cdn-origin.gentoo.org/fork/systemd.git/tree/man/systemd-coredump.xml)

```bash
sudo apt install systemd-coredump gdb
sysctl kernel.core_pattern
# expect a pipe to /usr/lib/systemd/systemd-coredump with format arguments
```

Its behavior is configured in `/etc/systemd/coredump.conf` and drop-in snippets, and the dump size that will be processed (`ProcessSizeMax`) defaults to 32 GB on 64-bit systems. Setting `Storage=none` together with `ProcessSizeMax=0` disables all coredump handling except a log entry. [opensuse](https://manpages.opensuse.org/Leap-15.6/systemd-coredump/coredump.conf.d.5.en.html)[opensuse](https://manpages.opensuse.org/Leap-15.6/systemd-coredump/coredump.conf.d.5.en.html)

```ini
# /etc/systemd/coredump.conf.d/robot.conf
[Coredump]
Storage=external
Compress=yes
ProcessSizeMax=4G
ExternalSizeMax=4G
MaxUse=16G
KeepFree=4G
```

- `ProcessSizeMax` / `ExternalSizeMax`: limit per-dump size so one huge process cannot fill the disk.
- `MaxUse` / `KeepFree`: cap total space used and guarantee free space for the rest of the system.
- Cleanup of core files on disk and purging of journal entries are independent, and file retention is also governed by `systemd-tmpfiles`. [googlesource](https://third-party-mirror.googlesource.com/systemd/+/refs/heads/master/man/systemd-coredump.xml)

Typical `coredumpctl` usage:

```bash
coredumpctl list --since "-1d"
coredumpctl info nav_stack                     # metadata, signal, backtrace summary
coredumpctl gdb nav_stack                      # open the latest matching dump in gdb
coredumpctl dump nav_stack --output=core.nav   # extract the raw core file
```

#### Containers

- The `core_pattern` setting is host-global, not per-container.
- A **pipe handler** runs on the host. A **path template** is resolved inside the crashing process's own mount namespace, so the directory must exist (usually as a bind mount) inside the container.
- Set the limit at container start (for example `--ulimit core=-1` in Docker) and verify with `ulimit -c` inside the container.
- Debug symbols must be available where the analysis happens, not necessarily where the process ran. Keep them in an external symbol store.

Behavior varies by container runtime and kernel version.

#### Controlling Dump Size

A core dump contains the process's mapped memory. For a process with resident set size $S_{rss}$ and compression ratio $r$, the stored size is approximately

$$S_{stored} \approx \frac{S_{rss} + S_{extra}}{r}$$

where $S_{extra}$ covers mapped regions that are included even if not resident (depending on filter settings). The number of dumps a quota $B$ can retain is

$$N_{retain} = \left\lfloor \frac{B}{S_{stored}} \right\rfloor$$

**Example**: A navigation process with 2.5 GB resident memory, compression ratio around 3:1 [Inference: ratio depends on content, and image-heavy memory compresses poorly], and a 16 GB quota gives $S_{stored} \approx 0.83$ GB and $N_{retain} = \lfloor 16 / 0.83 \rfloor = 19$ dumps.

Each process has a bitmask in `/proc/PID/coredump_filter` selecting which mapping types are written:

| Bit | Mapping type |
| --- | --- |
| 0 | Anonymous private |
| 1 | Anonymous shared |
| 2 | File-backed private |
| 3 | File-backed shared |
| 4 | ELF headers |
| 5 | Private huge pages |
| 6 | Shared huge pages |

The usual default is `0x33`. Shared-memory transports and large shared buffers can inflate dumps. Whether they count as anonymous or file-backed shared depends on how they are mapped, so measure the resulting dump size on your system [Unverified for specific middleware]. A wrapper can set the filter before executing the node:

```bash
#!/usr/bin/env bash
# /opt/robot/bin/run_with_filter.sh
echo 0x31 > /proc/self/coredump_filter   # drop anonymous shared mappings
exec "$@"
```

#### Protecting Secrets and Privacy

- Core dumps contain environment variables, credentials loaded in memory, and any sensor data in buffers. Restrict file permissions, encrypt in transit and at rest, and define retention limits.
- Processes holding secrets can opt out with `prctl(PR_SET_DUMPABLE, 0)`, at the cost of no postmortem data from that process.
- Apply the same privacy policy to dumps as to raw camera and microphone data.

---

### Building for Postmortem Debuggability

A dump without matching symbols is a wall of hexadecimal addresses. Debuggability is decided at build time.

#### Build Types and Flags

For ROS 2 packages, a debug build can be requested by passing `-DCMAKE_BUILD_TYPE=Debug` through `--cmake-args` to `colcon build`, and without the `-g` flag you can still get backtraces but without line numbers. For deployed robots, `RelWithDebInfo` is the usual compromise: optimized code with debug information. [ros](https://docs.ros.org/en/iron/How-To-Guides/Getting-Backtraces-in-ROS-2.html)

```bash
colcon build --packages-up-to nav_stack \
  --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_CXX_FLAGS="-fno-omit-frame-pointer"
```

| Flag or setting | Effect |
| --- | --- |
| `-g` | Emit DWARF debug information |
| `-O2` (via `RelWithDebInfo`) | Realistic performance. Variables may show as `<optimized out>` |
| `-fno-omit-frame-pointer` | Keeps frame pointers, making stack walking more reliable, usually at small cost [Inference] |
| `-Wl,--build-id` | Embeds a build ID in the binary (default in many toolchains) |
| `-fsanitize=...` | Instrumentation for lab and CI builds (see Sanitizers) |

**Warning**: `RelWithDebInfo` typically defines `NDEBUG`, which compiles out `assert()` calls. If you depend on assertions as field diagnostics, use explicit checks that throw or log, or override the definition deliberately.

#### Separating Debug Symbols

Ship stripped binaries to robots (smaller footprint) and keep full debug files in a central symbol store keyed by build ID.

```bash
# Create the separate debug file, then strip the shipped binary
objcopy --only-keep-debug nav_stack nav_stack.debug
objcopy --strip-debug --add-gnu-debuglink=nav_stack.debug nav_stack

# Read the build ID
readelf -n nav_stack | grep "Build ID"

# Store in the layout gdb and debuginfod tools understand
BID=$(readelf -n nav_stack | awk '/Build ID/ {print $3}')
mkdir -p symbols/.build-id/${BID:0:2}
cp nav_stack.debug symbols/.build-id/${BID:0:2}/${BID:2}.debug
```

In gdb, point at the store with `set debug-file-directory /path/to/symbols`. Archive symbols for every released build permanently, because a crash from a robot running a year-old release must still be analyzable.

The `debuginfod` system is an option for retrieving symbols on some distributions and can be very helpful when the exact symbol files are hard to track down. Organizations can also run an internal server over their release artifacts. [googlesource](https://chromium.googlesource.com/chromium/src/+show/293eec91020ab397ab893d04ee36cb230ca94de5/docs/linux/debugging_minidump.md)

```bash
export DEBUGINFOD_URLS="https://debuginfod.internal.example.com"
# Example of serving a directory of release artifacts (flags are version-dependent)
debuginfod -F /srv/release-artifacts -p 8002
```

#### Version Provenance

Each deployed robot must be able to report exactly what was running. Embed or record:

- Git commit hashes, container image digests, and package versions
- Firmware and driver versions
- Map, calibration, and configuration file versions
- Hardware revision and serial number

Log a short manifest line at node startup so provenance is present in every log bundle.

#### Sanitizers (Lab, Simulation, CI)

| Sanitizer | Detects | Notes |
| --- | --- | --- |
| AddressSanitizer (ASan) | Use-after-free, buffer overflows, some leaks | Significant memory and CPU overhead, so not for production control loops |
| UndefinedBehaviorSanitizer (UBSan) | Signed overflow, invalid shifts, misaligned access | Low overhead, some checks usable in staging |
| ThreadSanitizer (TSan) | Data races | Cannot be combined with ASan in one build |
| MemorySanitizer (MSan) | Uninitialized reads | Clang only, requires instrumented dependencies |

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fsanitize=address -fno-omit-frame-pointer" \
  -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address"

export ASAN_OPTIONS=abort_on_error=1:symbolize=1:detect_leaks=1:disable_coredump=0
```

ASan disables core dumps by default because of its large shadow memory, which is why `disable_coredump=0` appears above. Its own report is usually more informative than a core in any case. Some ROS 2 workflows use colcon mixins for sanitizer builds [Unverified for current mixin names].

---

### In-Process Crash Handlers

A core dump may be unavailable (quota, permissions, slow storage) or too large to ship. A small in-process handler writes a backtrace to a log, giving a first clue even when no dump exists.

#### Options

| Mechanism | Output | Notes |
| --- | --- | --- |
| `backward-cpp` / `backward_ros` | Annotated stack trace on crash | `backward_ros` is a ROS 2 wrapper around backward-cpp, enabled by adding it as a dependency, finding the package in CMake, and building with Debug or RelWithDebInfo. |
| glibc `backtrace()` / `backtrace_symbols_fd()` | Raw addresses or symbols | Small and dependency-free |
| Boost.Stacktrace, libunwind | Stack traces | More control and features |
| Breakpad / Crashpad / Sentry Native | Minidump plus upload | Compact files and a mature symbol workflow [tencent](https://developer.cloud.tencent.cn/article/2039050) |

#### Writing a Safe Handler

Signal handlers may call only **async-signal-safe** functions. Calling `malloc`, `printf`, or C++ stream functions inside a handler can deadlock if the crash occurred while a lock was held. The sketch below writes a backtrace with `write()` and `backtrace_symbols_fd()`, then re-raises the signal so the kernel still produces a core.

```cpp
#include <execinfo.h>
#include <fcntl.h>
#include <signal.h>
#include <unistd.h>

#include <cstdlib>
#include <cstring>
#include <exception>
#include <iostream>

namespace {

constexpr int kMaxFrames = 64;
alignas(16) char g_alt_stack[64 * 1024];   // handler runs here, so stack overflow is survivable

void write_str(int fd, const char *s) { (void)!write(fd, s, strlen(s)); }

const char *signal_name(int sig) {
  switch (sig) {
    case SIGSEGV: return "SIGSEGV";
    case SIGABRT: return "SIGABRT";
    case SIGBUS:  return "SIGBUS";
    case SIGFPE:  return "SIGFPE";
    case SIGILL:  return "SIGILL";
    default:      return "SIGNAL";
  }
}

void crash_handler(int sig, siginfo_t *, void *) {
  int fd = open("/data/crash/last_backtrace.txt", O_WRONLY | O_CREAT | O_TRUNC, 0640);
  if (fd < 0) fd = STDERR_FILENO;
  write_str(fd, "FATAL: ");
  write_str(fd, signal_name(sig));
  write_str(fd, "\n");
  void *frames[kMaxFrames];
  int n = backtrace(frames, kMaxFrames);
  backtrace_symbols_fd(frames, n, fd);
  if (fd != STDERR_FILENO) close(fd);
  raise(sig);   // SA_RESETHAND restored the default action, so the kernel dumps core
}

}  // namespace

void install_crash_handlers() {
  // Preload libgcc so the first backtrace() call inside a handler does not allocate.
  void *warm[1];
  backtrace(warm, 1);

  stack_t ss{};
  ss.ss_sp = g_alt_stack;
  ss.ss_size = sizeof(g_alt_stack);
  sigaltstack(&ss, nullptr);

  struct sigaction sa{};
  sa.sa_sigaction = crash_handler;
  sa.sa_flags = SA_SIGINFO | SA_ONSTACK | SA_RESETHAND;
  sigemptyset(&sa.sa_mask);
  for (int sig : {SIGSEGV, SIGABRT, SIGBUS, SIGFPE, SIGILL}) sigaction(sig, &sa, nullptr);

  // Uncaught exceptions end in std::terminate: log the exception text, then abort.
  std::set_terminate([] {
    if (auto ep = std::current_exception()) {
      try { std::rethrow_exception(ep); }
      catch (const std::exception &e) { std::cerr << "terminate: " << e.what() << std::endl; }
      catch (...) { std::cerr << "terminate: unknown exception" << std::endl; }
    }
    std::abort();
  });
}
```

**Key Points**

- Re-raising the signal preserves core dump generation. Swallowing the signal hides the fault and can leave the process in a corrupt state.
- A handler cannot be fully robust against heap corruption. Keep it minimal.
- For position-independent executables, `backtrace_symbols_fd` prints module-relative offsets such as `nav_stack(+0x1a2b3c)`. Resolve them offline:

```bash
addr2line -e nav_stack.debug -f -C -i 0x1a2b3c
```

#### Python Nodes

Native crashes inside C extensions bypass Python's normal exception handling. `faulthandler` dumps Python tracebacks on fatal signals and can also detect hangs.

```python
import faulthandler

crash_log = open("/data/crash/py_fault.log", "a", buffering=1)
faulthandler.enable(file=crash_log, all_threads=True)

# Hang detector: dump all thread tracebacks if not cancelled within 30 s
faulthandler.dump_traceback_later(30, repeat=False, file=crash_log)
# ... call faulthandler.cancel_dump_traceback_later() when the critical section finishes
```

Setting `PYTHONFAULTHANDLER=1` enables it process-wide without code changes.

#### Minidumps with Breakpad or Crashpad

Breakpad is a set of client and server components forming a crash-reporting system, with `dump_syms` tools that extract debug information from binary formats including Linux ELF executables. Minidumps are small enough to upload over cellular links. Symbolization happens on the server side using stored `.sym` files. [github](https://github.com/daemonengine/breakpad)

```bash
# At build or release time: generate a symbol file and file it by module name and ID
dump_syms ./nav_stack > nav_stack.sym
MOD_ID=$(head -1 nav_stack.sym | cut -d' ' -f4)
mkdir -p symbols/nav_stack/$MOD_ID
mv nav_stack.sym symbols/nav_stack/$MOD_ID/

# After a crash: produce a symbolized trace
minidump_stackwalk crash.dmp symbols/ > crash_trace.txt
```

Breakpad tools report build identifiers in a GUID-like format that differs from what `readelf` prints, so converting between the two is needed when matching files by hand. The Breakpad toolset also includes `minidump-2-core`, which converts a minidump into a core file for use with gdb. Output from `minidump_stackwalk` is often sufficient, but a full debugger session can recover more detail from DWARF. [debugging minidump +2](https://chromium.googlesource.com/chromium/src/+show/HEAD/docs/linux/debugging_minidump.md)

---

### Analyzing a Core Dump with GDB

#### Prerequisites: Match the Binary

The analysis host needs the **exact** binary and libraries from the crashed robot (or their symbol files). A mismatch produces nonsense backtraces.

```bash
file core.nav_stack.1234.1700000000.11            # confirms ELF core and the program that produced it
eu-unstrip -n --core core.nav_stack.1234.1700000000.11   # lists build IDs of modules in the core
readelf -n /opt/robot/bin/nav_stack | grep "Build ID"    # compare with the binary you have
```

#### Opening and Core Commands

```bash
gdb /opt/robot/bin/nav_stack core.nav_stack.1234.1700000000.11
# or, with systemd-coredump:
coredumpctl gdb nav_stack
```

| Command | Purpose |
| --- | --- |
| `bt` / `bt full` | Backtrace of the crashing thread, with local variables for `full` |
| `thread apply all bt` | Backtraces for all threads |
| `info threads` | List threads and their names |
| `thread N`, `frame N`, `up`, `down` | Move around |
| `info locals`, `info args` | Variables in the selected frame |
| `print *ptr`, `print obj.member` | Inspect memory and objects |
| `set print pretty on` | Readable struct formatting |
| `print $_siginfo` | Signal details, including the faulting address |
| `info registers` | CPU registers at the crash |
| `x/16gx $sp` | Raw stack memory |
| `info sharedlibrary` | Loaded libraries and whether symbols were found |
| `info proc mappings` | Memory map |
| `disassemble` | Machine code around the fault |

Always interpret a backtrace starting at **frame #0**, the innermost frame where execution stopped. Higher-numbered frames are callers.

#### Batch Mode for Automation

```bash
gdb -batch -nx \
  -ex 'set pagination off' \
  -ex 'set print pretty on' \
  -ex 'thread apply all bt full' \
  -ex 'info sharedlibrary' \
  -ex 'print $_siginfo' \
  /opt/robot/bin/nav_stack core.nav_stack.1234.1700000000.11 > analysis.txt 2>&1
```

#### Worked Example (Illustrative)



```
Program terminated with signal SIGSEGV, Segmentation fault.
#0  nav2_costmap_2d::Costmap2D::getCost (this=0x0, mx=12, my=7) at costmap_2d.cpp:302
#1  nav2_costmap_2d::InflationLayer::updateCosts (this=0x55d0c0, master_grid=..., min_i=0, min_j=0, max_i=200, max_j=200) at inflation_layer.cpp:218
#2  nav2_costmap_2d::LayeredCostmap::updateMap (this=0x55a8f0, robot_x=4.1, robot_y=2.9, robot_yaw=1.57) at layered_costmap.cpp:140
#3  nav2_costmap_2d::Costmap2DROS::mapUpdateLoop (this=0x55a010, frequency=5) at costmap_2d_ros.cpp:561
```

**Reading it**: `this=0x0` in frame #0 means a member function was called on a null pointer. Frame #1 shows which code made the call. In `up`/`info locals` of frame #1, inspect the pointer that should have referenced the costmap. The question then becomes why it is null: for example an initialization step that failed or threw earlier, or an object destroyed on another thread. The logs from before the crash and the plugin's initialization messages answer that.

**Output** (what a responder records): signal and fault address, crashing function and thread, argument and member values that were invalid, the chain of callers, and the component version.

#### Missing Symbols and Cross-Architecture Analysis

| Symptom | Cause | Remedy |
| --- | --- | --- |
| Frames show `?? ()` | No symbols or no unwind info | Add debug files, check `info sharedlibrary` |
| `<optimized out>` for variables | Optimized build | Reproduce with a less optimized build, or use registers and disassembly |
| Wrong or mismatched source lines | Binary/source mismatch | Verify build ID and the commit |
| Cannot load the core on the analysis host | Different architecture (robot is ARM, laptop is x86) | Use `gdb-multiarch`, `set architecture aarch64`, and `set sysroot` pointing to a copy of the robot's root file system |



```
(gdb) set sysroot /srv/sysroots/robot-rootfs
(gdb) set debug-file-directory /srv/symbols
(gdb) file /srv/artifacts/release-4.2.0/nav_stack
(gdb) core-file core.nav_stack.1234.1700000000.11
```

#### Threads, Executors, and Components

- A ROS 2 process commonly has executor threads, middleware threads, timer threads, and driver I/O threads. Run `thread apply all bt` and look at what the other threads were doing at the moment of the crash, not only the faulting thread.
- Name your threads (`pthread_setname_np`) so `info threads` is readable.
- Attaching gdb or `gdbserver` to a specific node is done in the launch file with a `prefix`, and including debug information for just the package under investigation keeps build impact small. [ros](https://control.ros.org/jazzy/doc/ros2_control/doc/debugging.html)
- **Composable nodes** share a process. A crash in one component takes down every component in that container, so identify which component's callback was running from the frames below the executor.

---

### Hangs, Deadlocks, and Resource Exhaustion

#### Hangs

A hung process produces no dump unless something forces one.

```bash
# Snapshot a live, hung process without killing it
gcore -o /data/cores/hung_nav $(pidof nav_stack)

# Quick look at all stacks of a live process
gdb -p $(pidof nav_stack) -batch -ex 'thread apply all bt'
eu-stack -p $(pidof nav_stack)            # elfutils alternative
```

In the dump, look for many threads waiting in lock functions (`pthread_mutex_lock`, `__lll_lock_wait`, condition variable waits) and trace which thread holds each mutex. Lock cycles appear as threads that wait on locks held by each other.

**Watchdog-driven dumps**: A supervisor can detect a stalled heartbeat and send `SIGABRT` to produce a core. systemd does this with `WatchdogSec=` for services that use its watchdog protocol, and by default sends `SIGABRT` on timeout [version-dependent, check `WatchdogSignal=`]. First ensure the robot is held in a safe state by an independent mechanism.

```ini
[Service]
Type=notify
WatchdogSec=10
Restart=on-failure
LimitCORE=infinity
```

#### Out-of-Memory Kills

The Linux out-of-memory killer terminates a process with `SIGKILL`. There is no core and no handler runs. Evidence is in the kernel log and memory history:

```bash
journalctl -k -b | grep -i -E "out of memory|oom-kill|killed process"
dmesg -T | grep -i oom
cat /proc/$(pidof nav_stack)/status | grep -E "VmRSS|VmHWM|VmSwap"
```

Track resident memory over time as a metric. A steadily growing curve suggests a leak or unbounded queue. Consider `oom_score_adj` to protect critical processes, and cgroup memory limits to contain non-critical ones.

---

### ROS 2 Specific Crash Context

#### Debugging Launch and Run Workflows

With `ros2 run`, the `--prefix` option runs the node under gdb, for example `ros2 run --prefix 'gdb -ex run --args' <package> <executable>`, and after a crash you get a gdb prompt. [ros](https://docs.ros.org/en/lyrical/How-To-Guides/Getting-Backtraces-in-ROS-2.html)

```bash
ros2 run --prefix 'gdb -ex run --args' nav2_controller controller_server
```

In launch files, `prefix=['xterm -e gdb -ex run --args']` gives gdb its own terminal. A known limitation reported by Navigation2 maintainers was that a launch-file prefix did not return an interactive gdb prompt after a crash, which is why opening the executable in a separate terminal is the usual workaround. `gdbserver` is an alternative: attach a gdb command line or an IDE to it. [ros](https://discourse.ros.org/t/ros-2-backtrace-tutorial-navigation2/15781)[ros](https://control.ros.org/jazzy/doc/ros2_control/doc/debugging.html)

#### Detecting and Reacting to Process Exit

`respawn=True` restarts a crashed node, and an event handler can run a collection script when the process exits.

```python
from launch import LaunchDescription
from launch.actions import ExecuteProcess, LogInfo, RegisterEventHandler
from launch.event_handlers import OnProcessExit
from launch_ros.actions import Node


def generate_launch_description():
    controller = Node(
        package="nav2_controller",
        executable="controller_server",
        name="controller_server",
        output="screen",
        respawn=True,
        respawn_delay=2.0,
    )

    on_exit = RegisterEventHandler(
        OnProcessExit(
            target_action=controller,
            on_exit=[
                LogInfo(msg="controller_server exited; collecting crash bundle"),
                ExecuteProcess(
                    cmd=["/opt/robot/bin/collect_crash_bundle.sh", "controller_server"],
                    output="screen",
                ),
            ],
        )
    )

    return LaunchDescription([controller, on_exit])
```

Rapid respawn loops can fill storage with dumps. Combine `respawn_delay`, systemd `StartLimitBurst`, and the `MaxUse` quota.

#### Flight Recorder: Capturing the Seconds Before the Crash

A normal recording file may not contain the last moments before a crash if the recorder itself dies or buffers are unflushed. rosbag2's snapshot mode keeps a rolling in-memory buffer and writes it on demand.

```bash
ros2 bag record --snapshot-mode --max-cache-size 536870912 -s mcap \
  /tf /tf_static /scan /odom /imu/data /cmd_vel /diagnostics /rosout

# Trigger a write from the crash handler or collection script
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot "{}"
```

Option names and the service name depend on the rosbag2 version [version-dependent]. Size the buffer deliberately: if $r$ is the aggregate recorded data rate in bytes per second and $t$ the window of interest in seconds, the buffer must hold at least $r \cdot t$ bytes. For example, 5 MB/s over a 60 s window needs about 300 MB. Record compressed images and selected topics rather than everything.

Low-overhead tracing (for example with LTTng-based `ros2_tracing`) in snapshot mode can retain a ring buffer of recent events, showing callback timing and message flow leading up to a crash.

#### Logging for Postmortems

- Ensure logs are flushed before a crash. Prefer unbuffered or line-buffered logging in production (`RCUTILS_LOGGING_BUFFERED_STREAM=0`) and forward to the journal.
- Log at startup: software versions, parameters, and configuration file paths.
- Log state transitions (lifecycle changes, mode switches, mission start/stop) so the timeline can be reconstructed.
- Keep wall-clock timestamps consistent across the machine (time synchronization), so logs, journal entries, and bag data can be correlated.

---

### Crash Bundle Collection

Collect evidence at the moment of failure, before restarts overwrite state. A bundle script should be quick, tolerant of partial failure, and write to a dedicated partition.

```bash
#!/usr/bin/env bash
# /opt/robot/bin/collect_crash_bundle.sh
set -uo pipefail

NAME="${1:?usage: collect_crash_bundle.sh <process-name>}"
ROBOT_ID="${ROBOT_ID:-$(hostname)}"
TS="$(date -u +%Y%m%dT%H%M%SZ)"
OUT="/data/crash/${ROBOT_ID}_${NAME}_${TS}"
mkdir -p "$OUT"

# 1. Core dump metadata (and the core itself only if requested, because it can be huge)
coredumpctl info "$NAME" --no-pager > "$OUT/coredump_info.txt" 2>&1 || true
if [ "${INCLUDE_CORE:-0}" = "1" ]; then
  coredumpctl dump "$NAME" --output="$OUT/core" 2> "$OUT/coredump_dump.err" || true
fi

# 2. Logs
journalctl -b --since "-30min" --no-pager > "$OUT/journal_30min.txt" 2>&1 || true
journalctl -k -b --no-pager 2>/dev/null | tail -n 500 > "$OUT/kernel_tail.txt" || true
dmesg -T 2>/dev/null | grep -i -E "oom|out of memory|segfault|Xid|mce|hardware error" \
  > "$OUT/dmesg_findings.txt" || true

# 3. Version and environment manifest
{
  echo "robot_id=$ROBOT_ID"
  echo "timestamp_utc=$TS"
  echo "process=$NAME"
  echo "kernel=$(uname -a)"
  echo "software_version=$(cat /opt/robot/VERSION 2>/dev/null || echo unknown)"
  dpkg -l 2>/dev/null | grep -E "ros-|robot-" || true
  docker ps --format '{{.Names}} {{.Image}}' 2>/dev/null || true
} > "$OUT/manifest.txt"

# 4. ROS environment (best effort)
if [ -n "${ROS_DISTRO:-}" ] && [ -f "/opt/ros/${ROS_DISTRO}/setup.bash" ]; then
  # shellcheck disable=SC1090
  source "/opt/ros/${ROS_DISTRO}/setup.bash"
  timeout 20 ros2 doctor --report > "$OUT/ros2_doctor.txt" 2>&1 || true
  timeout 10 ros2 node list > "$OUT/ros2_nodes.txt" 2>&1 || true
  timeout 20 ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot "{}" \
    > "$OUT/bag_snapshot_call.txt" 2>&1 || true
fi

# 5. System state
{ free -m; echo; df -h; echo; uptime; echo; top -b -n1 | head -n 40; } > "$OUT/system_state.txt" 2>&1
command -v nvidia-smi >/dev/null && nvidia-smi > "$OUT/gpu_state.txt" 2>&1 || true

# 6. Compress and clean up
tar -C "$(dirname "$OUT")" -cf - "$(basename "$OUT")" | zstd -T0 -10 -o "$OUT.tar.zst" \
  && rm -rf "$OUT"
echo "bundle written: $OUT.tar.zst"
```

**Tiered upload** (important on limited links):

| Tier | Contents | Size (typical) | When |
| --- | --- | --- | --- |
| 1 | Signature, backtrace, signal, manifest, last log lines | KB | Always, immediately |
| 2 | Log bundle, bag snapshot, minidump | MB | When connectivity is adequate |
| 3 | Full core dump | 100s of MB to GB | On request, or when docked on a fast network |

---

### Postmortem Analysis Workflow

1. **Preserve**: Secure the bundle and the exact binaries and symbols before any redeploy. Record who handled the evidence.
2. **Symbolize and group**: Convert to a readable backtrace, compute a signature, and check whether it matches a known issue.
3. **Reconstruct the timeline**: Merge logs, journal, diagnostics, bag data, and deployment events on a common time axis. Note the last normal event, the first anomaly, and the crash.
4. **Form and test hypotheses**: Use frame arguments, memory contents, and surrounding thread states. Distinguish the **proximate cause** (the instruction that faulted) from **contributing factors** (what put the system in that state).
5. **Reproduce**: Try to recreate the failure in a debug or sanitizer build, in simulation, or by replaying captured data.
6. **Fix and guard**: Correct the defect, add validation or defensive checks at the boundary where bad data entered, and write a regression test.
7. **Verify and monitor**: Roll out progressively and watch the crash rate for the affected signature.
8. **Document**: Write a short analysis report and track follow-up actions.

#### Grouping Crashes by Signature

A signature built from the top symbolized frames collapses thousands of dumps into a manageable set of distinct bugs.

```python
import hashlib
import re
import subprocess


def crash_signature(binary: str, core: str, depth: int = 5):
    """Return (signature, frames) built from the top `depth` symbolized frames."""
    out = subprocess.run(
        ["gdb", "-batch", "-nx",
         "-ex", "set pagination off",
         "-ex", f"bt {depth}",
         binary, core],
        capture_output=True, text=True, timeout=300,
    ).stdout

    frames = []
    for line in out.splitlines():
        m = re.match(r"#\d+\s+(?:0x[0-9a-f]+ in )?([^\s(]+)", line)
        if m:
            frames.append(m.group(1))

    key = "|".join(frames[:depth])
    return hashlib.sha1(key.encode()).hexdigest()[:12], frames
```

This regex truncates C++ names that contain spaces (for example some template arguments) and counts generic frames such as `raise` and `abort`. Production systems usually normalize names more carefully, skip generic runtime frames, and combine the signature with the release version. Treat signature collisions and splits as imperfect.

#### Common Crash Patterns

| Pattern | Evidence | Typical causes | Remedies |
| --- | --- | --- | --- |
| Fault address near zero | `si_addr` below `0x1000`, `this=0x0` | Null pointer or null `shared_ptr` dereference | Validate at construction, check return values, avoid raw pointers |
| Fault in recently freed object | Fields hold junk, fault in destructor or callback | Use-after-free, callback outliving owner | Ownership review, `weak_ptr`, ASan reproduction |
| Crash only at shutdown | Backtrace in destructors, context teardown | Races between executor threads and shutdown | Orderly shutdown, join threads before destroying state |
| Crash during plugin load or unload | Frames in `dlopen`/`pluginlib` | ABI mismatch, library unloaded while callbacks remain | Match builds, keep libraries loaded while objects exist |
| Deep, repetitive stack | Hundreds of identical frames | Unbounded recursion | Iteration or depth limits, larger stack only as last resort |
| `std::bad_alloc` terminate | Abort with allocation failure | Huge allocation from corrupt size, or real exhaustion | Validate sizes from messages, set limits |
| `SIGILL` on some robots only | Illegal instruction at a vector instruction | Build with `-march=native` on a different CPU | Build for the lowest common target architecture |
| `SIGBUS` on memory-mapped data | Fault in `mmap`-backed region | File truncated or shared-memory segment removed | Lifetime management for shared segments |
| Corrupt heap messages | `double free or corruption`, `free(): invalid pointer` | Buffer overflow, double free | ASan, review unchecked indexing |
| Crash depends on timing | Different stacks, rare | Data race | TSan, lock review, record-and-replay in lab |
| Stack in message deserialization | Frames in generated serialization code | Malformed or oversized messages | Bound sequence sizes, validate before use |

---

### Reproduction and Verification

- **Replay captured data**: Feed the recorded messages from the snapshot into a debug build of the node. Use simulated time (`use_sim_time`) and `ros2 bag play --clock`. Timing-dependent bugs may not recur, so vary playback rate and repeat many times.
- **Record-and-replay debugging**: Tools such as `rr` record a process run deterministically and let you step backwards in time. They work best in the lab, require supported CPU performance counters, and have limits on some platforms [Unverified for specific hardware]. `rr record --chaos` perturbs scheduling to expose races.
- **Fuzzing**: Run libFuzzer or AFL++ over parsers, deserializers, and message handlers using the crashing input as a seed corpus.
- **Sanitizer CI**: Run integration tests and simulation scenarios under ASan, UBSan, and TSan on every change.
- **Regression tests**: Convert the crashing input or state into a permanent unit or integration test.
- **Staged rollout**: Deploy to a small canary group first and compare crash rates before expanding.
- **Hardware in the loop**: For suspected timing or driver issues, reproduce with the real sensors and compute module.

---

### Kernel, Hardware, and Power-Loss Failures

When the whole system fails, process-level tools see nothing. Prepare the platform:

```ini
# /etc/systemd/journald.conf.d/persistent.conf
[Journal]
Storage=persistent
SystemMaxUse=2G
```

| Mechanism | Purpose |
| --- | --- |
| Persistent journal | Keeps logs across reboots |
| `pstore` / `ramoops` | Stores kernel panic output in reserved RAM or firmware storage that survives a reset |
| `kdump` | Boots a secondary kernel to save a memory image after a panic (needs reserved memory via `crashkernel=` and enough storage) |
| Hardware watchdog (`/dev/watchdog`, `RuntimeWatchdogSec=`) | Resets a frozen system and leaves evidence |
| Separate data partition | Prevents dumps and logs from filling the root file system |
| Read-only root with overlay | Reduces corruption after power loss |
| ECC memory and storage health checks (SMART) | Surfaces hardware causes |

Kernel logs often reveal GPU and driver faults (for example NVIDIA Xid errors), machine-check exceptions, and storage errors. If crashes cluster on particular robots rather than particular code paths, investigate power supply, thermal limits, memory, and storage before assuming software defects.

**Real-time considerations**

- Writing a large core dump can stall I/O on slow eMMC or SD media. Use quota limits and fast storage for dumps.
- Memory locked with `mlockall` is included in dumps and may enlarge them.
- GPU memory and pinned device buffers are generally not part of a CPU core dump, so GPU-side state needs vendor tools.
- Safety and motion controllers must stop the robot on loss of their commands. They cannot rely on the crashed process's cleanup.

---

### Measuring Crash Health Across a Fleet

Treat crashes as a measurable quantity.

$$\lambda = \frac{N_{crashes}}{T_{op}} \times 1000 \quad \text{(crashes per 1000 robot-hours)}$$



$$\text{MTBF} = \frac{T_{op}}{N_{crashes}}$$



$$\text{Crash-free sessions} = 1 - \frac{N_{sessions\ with\ crash}}{N_{sessions}}$$

**Example**: 12 crashes over 4,800 robot-hours gives $\lambda = 2.5$ per 1000 hours and MTBF = 400 hours.

Useful practices:

- Export a counter such as `robot_process_crashes_total{process, signal, release}` from launch exit events or systemd restart counters, and graph it per release.
- Rank signatures by count and by operational impact. A small number of signatures usually accounts for most crashes.
- Compare rates before and after a release. For small counts, remember that crash events behave roughly like a Poisson process, so a few extra crashes may be noise [Inference]. Use a statistical test or confidence interval before declaring a regression.
- Track time-to-fix and time from first occurrence to detection.

---

### Crash Analysis Report Template

```markdown
# Crash Analysis: <short title>

## Summary
One paragraph: what failed, impact, status.

## Environment
Robot ID, site, software version (git SHA, image digest), firmware, map/config versions, uptime at crash.

## Evidence
Signal, fault address, crashing thread, signature, bundle location, symbols used (build ID).

## Timeline (UTC)
- HH:MM:SS last normal state
- HH:MM:SS first anomaly (log/metric)
- HH:MM:SS crash
- HH:MM:SS restart / recovery

## Analysis
Backtrace excerpt with annotations, relevant variables, supporting log and bag evidence.

## Cause and Contributing Factors
Proximate cause. Conditions that allowed it (design, missing validation, test gaps, environment).

## Fix
Change description, link to review, regression test added.

## Verification
Replay result, sanitizer run, canary results, post-release crash rate.

## Detection and Response Gaps
What would have caught this earlier? Alerts, tests, assertions, monitoring.

## Action Items
Owner, due date, tracking link.
```

Keep the tone **blameless**: ask how the system and process allowed the defect to reach production, not who wrote it.

---

### Tool Summary

| Tool | Use |
| --- | --- |
| `gdb`, `gdb-multiarch`, `lldb` | Interactive and batch core analysis |
| `coredumpctl`, `systemd-coredump` | Capture, list, and extract dumps |
| `eu-stack`, `eu-unstrip`, `addr2line`, `readelf`, `objdump`, `objcopy` | Stack inspection, module IDs, address resolution, symbol handling |
| `gcore` | Snapshot a live process |
| Breakpad / Crashpad / Sentry Native | Minidumps, symbol servers, upload workflows |
| `backward-cpp` / `backward_ros`, Boost.Stacktrace | In-process backtraces |
| ASan, UBSan, TSan, MSan | Defect detection in lab and CI |
| `valgrind`, `heaptrack` | Memory error and allocation analysis in test runs |
| `rr` | Deterministic record and replay (lab) |
| `debuginfod` | On-demand retrieval of debug symbols |
| rosbag2 snapshot mode, `ros2_tracing` | Data and event capture before the crash |
| `kdump`, `pstore`, `crash` utility | Kernel-level failures |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Core dumps disabled by default (`ulimit -c 0`) | No evidence after a crash | Set limits in units and verify in a fault-injection test |
| Stripped binaries with no archived symbols | Unreadable backtraces | Archive `.debug` files by build ID for every release |
| Analyzing with a different build than deployed | Misleading frames and variables | Match build IDs before reading anything |
| Dumps filling the disk | Robot fails for storage reasons | Quotas (`MaxUse`, `KeepFree`), dedicated partition, respawn rate limits |
| Respawn hides crash loops | Persistent defects go unnoticed | Count restarts and alert on them |
| `NDEBUG` removes assertions | Silent corruption, later unrelated crash | Explicit checks in production paths |
| Expecting a core after `SIGKILL` | Empty-handed after OOM | Collect kernel logs and memory metrics |
| Signal handler uses unsafe calls | Handler deadlocks, no data | Restrict to async-signal-safe functions, re-raise |
| Uploading full dumps over cellular | Cost, delay, failed uploads | Tiered upload |
| Ignoring privacy in dumps | Data exposure | Encryption, access control, retention, redaction policy |
| Treating the faulting line as the root cause | Fix a symptom | Trace how invalid state arose |
| Unsynchronized clocks | Impossible timelines | Time synchronization on all compute |
| Never testing the pipeline | First real crash reveals gaps | Inject a deliberate fault in staging and walk through analysis |

**Testing the pipeline safely** (staging or simulation only):

```bash
# Produce a core from a known-good test process, then verify capture and analysis
sleep 600 &
kill -SEGV $!            # or kill -ABRT $!
coredumpctl list | tail -n 3
```

---

### Best Practices Checklist

- Enable and verify core capture (limits, handler, storage, quotas) on every robot image.
- Build deployed binaries with debug info and build IDs, and archive symbols permanently per release.
- Record a version and configuration manifest at startup and with every crash bundle.
- Install a minimal, async-signal-safe crash handler and re-raise the signal.
- Run a flight-recorder snapshot of key topics so pre-crash data survives.
- Automate bundle collection on process exit, and upload small artifacts first.
- Keep dumps on a dedicated partition with strict size and retention limits.
- Give hangs a path to a dump (watchdog signal or `gcore`).
- Treat OOM, hardware, and power events as separate evidence classes.
- Use sanitizers and fuzzing in CI, and convert every analyzed crash into a regression test.
- Group crashes by signature and track crash rates per release.
- Protect dumps as sensitive data.
- Practice with fault injection and keep analysis tooling ready.

**Key Points**

- A useful crash dump requires three aligned things: **capture** (limits and handler), **symbols** (matched by build ID), and **context** (logs, data snapshot, version manifest).
- `SIGKILL` from the out-of-memory killer produces no core, and hangs produce none unless a watchdog or `gcore` forces one.
- `systemd-coredump` with `coredumpctl` provides a managed workflow to store, list, and open dumps in gdb, and its size and retention limits keep storage bounded. [gentoo](https://gitweb-cdn-origin.gentoo.org/fork/systemd.git/tree/man/systemd-coredump.xml)
- Minidumps trade detail for size, which suits constrained uplinks. Full cores suit deep investigation.
- Frame #0 is where the fault occurred. The cause is often further back in the chain of events.
- Postmortems end with fixes, regression tests, and better detection, not just an explanation.

**Conclusion**

Reliable postmortem analysis in robotics depends on preparation done long before any failure: builds that retain symbols, platforms configured to capture and bound dumps, automatic evidence collection, and disciplined analysis that converts each failure into a test and a safeguard. Combined with fleet-level crash metrics, this turns rare and expensive field failures into steady, measurable improvements in reliability.

**Related Topics**

- Core dump format internals (ELF notes, program headers) and `core(5)` configuration
- DWARF, build IDs, and symbol server architecture
- Sentry Native, Crashpad, and self-hosted crash-reporting back ends
- AddressSanitizer, ThreadSanitizer, and fuzzing for ROS 2 message handling
- Deterministic record-and-replay debugging with `rr`
- `ros2_tracing` and LTTng for event-level postmortems
- rosbag2 snapshot mode, MCAP recording, and flight-recorder design
- Memory profiling and leak diagnosis for long-running nodes
- Kernel crash analysis with `kdump`, `pstore`, and the `crash` utility
- Watchdog design (software, systemd, hardware) for robots
- Privacy, retention, and secure handling of diagnostic data
- Reliability engineering metrics (MTBF, crash-free sessions) for fleets