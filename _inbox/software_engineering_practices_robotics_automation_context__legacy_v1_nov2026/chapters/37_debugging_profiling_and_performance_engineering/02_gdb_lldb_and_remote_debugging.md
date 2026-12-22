## GDB, LLDB, and Remote Debugging


GDB (the GNU Debugger) and LLDB (the LLVM debugger) are source-level, symbolic debuggers. They let you control a running program, pause it at chosen points, and inspect or modify its memory, registers, threads, and call stack. In robotics and automation, the program is often not on your workstation. It runs on an embedded computer inside a robot, on a headless edge device, in a container, or on a microcontroller. **Remote debugging** is the practice of running the debugger front end on a development machine while a small stub (`gdbserver`, `lldb-server`, or a hardware probe server) controls the program on the target. This reference covers debugger internals, day-to-day command usage, scripting, core dump analysis, remote and embedded workflows, ROS 2 integration, and the safety and timing constraints that apply to physical systems.

### How Debuggers Work

#### Process Control with ptrace

On Linux, GDB and LLDB control a program (the **inferior**, or debuggee) through the `ptrace` system call. Through `ptrace` the debugger can:

- Attach to a process or launch one under its control.
- Stop and resume threads, and single-step one instruction at a time.
- Read and write the inferior's memory and registers.
- Receive notification of signals, `fork`/`exec`, thread creation, and syscalls.

The debugger receives stop events through `waitpid` (or an equivalent). Other platforms use different mechanisms (for example, Mach exception ports on macOS), but the model is the same.

#### Software Breakpoints

A software breakpoint replaces the first byte of the target instruction with a trap instruction.

| Architecture | Trap instruction |
| --- | --- |
| x86 / x86-64 | `INT3` (opcode `0xCC`) |
| AArch64 | `BRK #imm` |
| RISC-V | `EBREAK` |

When execution reaches the trap, the kernel reports a `SIGTRAP` stop to the debugger. The debugger shows you the stop and, on x86, rewinds the instruction pointer by one byte so it points at the original instruction. To resume, it restores the original byte, single-steps one instruction, re-inserts the trap, and continues.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-labelledby="bp-title bp-desc">
<title id="bp-title">Software Breakpoint Insertion (svg_diagram)</title>
<desc id="bp-desc">Shows original x86-64 instruction bytes and the same bytes after the debugger replaces the first byte with 0xCC to arm a breakpoint, followed by the three-step hit and resume sequence.</desc>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Software Breakpoint Insertion (svg_diagram)</text>
<text x="30" y="75" font-family="sans-serif" font-size="13" fill="currentColor">Original code</text>
<rect x="250" y="52" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="310" y="52" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="370" y="52" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="430" y="52" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="280" y="75" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">48</text>
<text x="340" y="75" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">8B</text>
<text x="400" y="75" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">45</text>
<text x="460" y="75" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">F8</text>
<text x="250" y="108" font-family="monospace" font-size="12" fill="currentColor">mov rax, [rbp-0x8]</text>
<line x1="280" y1="118" x2="280" y2="158" stroke="currentColor" stroke-width="1.5" marker-end="url(#bp-arrow)" />
<text x="294" y="142" font-family="sans-serif" font-size="12" fill="currentColor">debugger saves 0x48 and writes 0xCC</text>
<text x="30" y="195" font-family="sans-serif" font-size="13" fill="currentColor">Breakpoint armed</text>
<rect x="250" y="172" width="60" height="36" fill="none" stroke="#d33" stroke-width="2" />
<rect x="310" y="172" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="370" y="172" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<rect x="430" y="172" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="280" y="195" text-anchor="middle" font-family="monospace" font-size="14" font-weight="bold" fill="#d33">CC</text>
<text x="340" y="195" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">8B</text>
<text x="400" y="195" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">45</text>
<text x="460" y="195" text-anchor="middle" font-family="monospace" font-size="14" fill="currentColor">F8</text>
<text x="250" y="228" font-family="monospace" font-size="12" fill="currentColor">int3 (trap instruction)</text>
<text x="30" y="266" font-family="sans-serif" font-size="12" fill="currentColor">1. The CPU executes int3; the kernel reports a SIGTRAP stop to the debugger.</text>
<text x="30" y="286" font-family="sans-serif" font-size="12" fill="currentColor">2. The debugger rewinds the instruction pointer by 1 byte and shows the stop.</text>
<text x="30" y="306" font-family="sans-serif" font-size="12" fill="currentColor">3. On resume: restore 0x48, single-step one instruction, re-insert 0xCC, continue.</text>
</svg>

#### Hardware Breakpoints and Watchpoints

CPUs provide a small number of debug registers that can halt execution on an instruction fetch (hardware breakpoint) or a memory access (hardware watchpoint) without modifying code.

- On x86-64 there are four address registers (`DR0` to `DR3`), so at most four watched regions, each up to 8 aligned bytes.
- On ARM, RISC-V, and microcontrollers, the number of comparators depends on the specific implementation (on Cortex-M parts it is often small).
- Hardware breakpoints are required to break in read-only memory such as flash, because a software breakpoint cannot patch the code.
- If no hardware resource is available, GDB can fall back to a **software watchpoint**, which single-steps the program and compares the value after every instruction. This is orders of magnitude slower and distorts timing.

#### Debug Information

Source-level debugging relies on **DWARF** debug information, which maps machine addresses to source lines, describes variable locations and types, and describes call-frame layout for unwinding. Without it, debuggers still work at the assembly and symbol level, but you lose line numbers, variable names, and type-aware printing.

#### Debugger and Target Roles

In remote sessions, two roles exist. The **client** (GDB or LLDB) holds symbols, source, and the user interface. The **stub** or **server** (`gdbserver`, `lldb-server`, OpenOCD, a probe's built-in server) runs next to the inferior and performs the low-level control. The two communicate over the **GDB Remote Serial Protocol (RSP)**, a text protocol of packets shaped like `$packet-data#checksum`.

### GDB and LLDB at a Glance

| Aspect | GDB | LLDB |
| --- | --- | --- |
| Project | GNU Project | LLVM Project |
| Common default | Most Linux distributions and many embedded toolchains | macOS/Xcode, Android tooling, LLVM-based toolchains |
| Command style | Verb-oriented (`break`, `print`, `next`) with short aliases | Noun-verb (`breakpoint set`, `frame variable`) plus GDB-style aliases |
| Expression evaluation | Built-in expression interpreter | Compiles expressions with embedded Clang; strong for C++ and Objective-C types |
| Scripting | Python API; CLI command scripts | Python (SB API); command scripts |
| Remote debugging | `gdbserver`, RSP, broad embedded target coverage | `lldb-server` (platform and gdbserver modes); also speaks RSP |
| Reverse execution | Built-in `record`; works with `rr` | Primarily available through GDB-based tools |
| Bare-metal / MCU | Extensive (OpenOCD, vendor GDB builds) | Support varies by target |
| IDE protocols | GDB/MI; DAP in recent versions | `lldb-dap` (named `lldb-vscode` in older LLVM releases); CodeLLDB |

Feature support varies by version and distribution build. Check `gdb --version` / `lldb --version` and the corresponding documentation for your installed release.

### Preparing Binaries for Debugging

| Goal | Practice |
| --- | --- |
| Source-level info | Compile with `-g` (`-g3` also includes macro definitions) |
| Readable variables | Use `-O0`, or `-Og` for an optimized-but-debuggable compromise |
| Reliable stack unwinding in profiled/optimized code | Add `-fno-omit-frame-pointer` |
| Keep release speed with symbols | CMake `RelWithDebInfo` (typically `-O2 -g`) |
| Smaller deployed binary | Strip on the target, keep the unstripped copy and `.debug` files on the host |
| Faster linking of large projects | `-gsplit-dwarf` (debug info in separate `.dwo` files) |

Optimized builds may show `<optimized out>` for variables, merge or reorder lines, and inline functions so that frames disappear from the stack. For intermittent field bugs, a common practice is to ship `-O2 -g` builds with debug info stored separately.

**Example: Separating debug symbols**

```bash
# Build with symbols
g++ -g -O2 -std=c++17 controller.cpp -o controller

# Extract symbols, strip the deployable binary, record the link to the debug file
objcopy --only-keep-debug controller controller.debug
objcopy --strip-debug controller
objcopy --add-gnu-debuglink=controller.debug controller

# Inspect the build ID that ties a binary to its symbols
readelf -n controller | grep -i "build id"
```

The build ID uniquely identifies a build. When the binary on the robot and the symbols on your workstation must correspond, comparing build IDs is the fastest way to detect a mismatch.

**Example: CMake and colcon builds for ROS 2**

```bash
# Debug: -O0 -g
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug

# Release with symbols: -O2 -g
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo
```

**Debuginfod.** For distribution-provided libraries, GDB and LLDB can download symbols on demand from a `debuginfod` server by setting `DEBUGINFOD_URLS`. Teams can also host their own server for internal builds. Availability and behavior depend on the debugger version.

```bash
export DEBUGINFOD_URLS="https://debuginfod.ubuntu.com"   # example for Ubuntu system libraries
```

### GDB Fundamentals

#### Starting a Session

| Goal | Command |
| --- | --- |
| Debug a program with arguments | `gdb --args ./prog arg1 arg2` |
| Attach to a running process | `gdb -p PID` or `attach PID` inside GDB |
| Analyze a core dump | `gdb ./prog core` |
| Run with a startup script | `gdb -x script.gdb ./prog` |
| Non-interactive batch run | `gdb -batch -ex run -ex bt --args ./prog` |
| Text user interface | `gdb -tui ./prog`, then `layout src` or `layout split` |

#### Execution Control

| Goal | Command |
| --- | --- |
| Run / restart | `run` |
| Run and stop at `main` | `start` |
| Stop at the first instruction | `starti` |
| Continue | `continue` (`continue N` ignores the current breakpoint N-1 more times) |
| Step into / over a source line | `step` / `next` |
| Step into / over one machine instruction | `stepi` / `nexti` |
| Run until current function returns | `finish` |
| Run to a location in the current frame | `until LOCATION`, `advance LOCATION` |
| Skip stepping into library functions | `skip -rfu '^std::'` |
| Force an early return | `return [value]` |
| Resume at a different location | `jump LOCATION` |
| Terminate / detach | `kill` / `detach` |

`return` and `jump` change program flow without running the skipped code. They can leave actuators, locks, or state machines in an inconsistent state, so avoid them on live hardware.

#### Breakpoints, Watchpoints, and Catchpoints

| Goal | Command |
| --- | --- |
| Break on function | `break Class::method` |
| Break on file and line | `break controller.cpp:120` |
| Break at address | `break *0x401136` |
| Temporary (one-shot) breakpoint | `tbreak LOCATION` |
| Hardware breakpoint | `hbreak LOCATION` |
| Break on all functions matching a regex | `rbreak ^Controller::` |
| Conditional breakpoint | `break LOCATION if error > 0.5` or `condition N expr` |
| Ignore the next N hits | `ignore N COUNT` |
| Attach commands to a breakpoint | `commands N` ... `end` |
| List / enable / disable / delete | `info breakpoints`, `enable N`, `disable N`, `delete N` |
| Log without stopping | `dprintf controller.cpp:120,"error=%f\n", error` |
| Watch when value changes | `watch expr` |
| Watch reads / any access | `rwatch expr` / `awatch expr` |
| Watch a memory location independent of scope | `watch -location ptr->field` |
| Break on C++ exceptions | `catch throw`, `catch catch` |
| Break on a syscall / signal | `catch syscall write`, `catch signal SIGSEGV` |
| Break on `fork` / `exec` / library load | `catch fork`, `catch exec`, `catch load` |
| Allow breakpoints in not-yet-loaded libraries | `set breakpoint pending on` |

A watchpoint on a local variable is deleted automatically when the frame exits. Use `watch -location` to track the memory itself instead.

#### Inspecting State

| Goal | Command |
| --- | --- |
| Backtrace (all frames, with locals) | `bt`, `bt full`, `bt 10` |
| Select a frame | `frame N`, `up`, `down` |
| Locals and arguments | `info locals`, `info args` |
| Print an expression | `print expr`, `print/x value`, `print/t value` |
| Print an array through a pointer | `print *ptr@count`, `print vec[0]@5` |
| Dereference an object | `print *this` |
| Show type or struct layout | `ptype expr`, `whatis expr`, `ptype/o struct_name` |
| Auto-display after each stop | `display expr`, `undisplay N` |
| Examine memory | `x/16xb ADDR`, `x/8gx $sp`, `x/s ADDR`, `x/10i $pc` |
| Registers | `info registers`, `info registers rip`, `print $pc` |
| Modify a variable | `set var x = 3` |
| Call a function in the inferior | `call func(args)` |
| Disassemble mixed with source | `disassemble /s` |
| Memory map / libraries / signals | `info proc mappings`, `info sharedlibrary`, `info signals` |
| Threads and inferiors | `info threads`, `info inferiors` |

`call` and `set var` execute in the live process and can have side effects (motion commands, mutex acquisition, I/O). Treat them as modifications of the running system.

In prose and scripts, GDB convenience variables begin with a dollar sign (for example `$pc`, `$sp`, `$_exitcode`, `$bpnum`). Values from earlier `print` commands are recorded in history as `$1`, `$2`, and so on.

#### Useful Settings

```gdb
set pagination off
set confirm off
set print pretty on            # indent structs
set print elements 200         # truncate very long arrays/strings (0 = unlimited)
set print object on            # show dynamic type of polymorphic objects
set disassembly-flavor intel
set follow-fork-mode child     # follow the child after fork()
set detach-on-fork off         # debug both parent and child
set logging enabled on         # GDB 12+; older versions use `set logging on`
```

#### Per-Directory and Global Init Files

GDB reads `~/.gdbinit` at startup. For security, it refuses to auto-load a `.gdbinit` from the current working directory unless you allow it:

```gdb
# ~/.gdbinit
add-auto-load-safe-path /home/dev/ws
```

### Worked Example: Finding a NaN in a PID Controller

This example uses a small control loop with a division-by-zero defect and walks through a GDB session. The terminal output is illustrative. Addresses, spacing, and the text printed for infinity and NaN vary by platform and C library.

**Example**

```cpp
// pid_demo.cpp
#include <cstdio>
#include <cmath>

struct Pid {
  double kp, ki, kd;
  double integral{0.0};
  double prev_error{0.0};

  double step(double setpoint, double measured, double dt) {
    const double error = setpoint - measured;
    integral += error * dt;
    const double derivative = (error - prev_error) / dt;   // dt may be 0
    prev_error = error;
    return kp * error + ki * integral + kd * derivative;
  }
};

int main() {
  Pid pid{2.0, 0.5, 0.1};
  double position = 0.0;
  double t_prev = 0.0;
  for (int i = 0; i < 5; ++i) {
    const double t = i * 0.01;
    const double dt = t - t_prev;
    t_prev = t;
    const double cmd = pid.step(1.0, position, dt);
    position += cmd * 0.001;
    std::printf("i=%d cmd=%f pos=%f\n", i, cmd, position);
  }
  return 0;
}
```

```bash
g++ -g -O0 -std=c++17 pid_demo.cpp -o pid_demo
./pid_demo
```

**Output**

```text
i=0 cmd=inf pos=inf
i=1 cmd=-inf pos=-nan
i=2 cmd=-nan pos=-nan
i=3 cmd=-nan pos=-nan
i=4 cmd=-nan pos=-nan
```

On the first iteration `t` and `t_prev` are both zero, so `dt` is zero. The derivative term divides by zero and produces infinity. IEEE-754 floating-point division by zero does not raise a signal by default, so the program keeps running and the command output turns into NaN. The debugging session:

```text
$ gdb -q ./pid_demo
Reading symbols from ./pid_demo...
(gdb) break Pid::step if dt == 0
Breakpoint 1 at 0x1230: file pid_demo.cpp, line 10.
(gdb) run
Starting program: /home/dev/pid_demo

Breakpoint 1, Pid::step (this=0x7fffffffdc40, setpoint=1, measured=0, dt=0) at pid_demo.cpp:10
10	    const double error = setpoint - measured;
(gdb) next
11	    integral += error * dt;
(gdb) next
12	    const double derivative = (error - prev_error) / dt;   // dt may be 0
(gdb) next
13	    prev_error = error;
(gdb) print derivative
$1 = inf
(gdb) finish
Run till exit from #0  Pid::step (this=0x7fffffffdc40, setpoint=1, measured=0, dt=0) at pid_demo.cpp:13
0x0000555555555300 in main () at pid_demo.cpp:26
26	    const double cmd = pid.step(1.0, position, dt);
Value returned is $2 = inf
(gdb) watch position
Hardware watchpoint 2: position
(gdb) continue
Continuing.

Hardware watchpoint 2: position

Old value = 0
New value = inf
main () at pid_demo.cpp:28
28	    std::printf("i=%d cmd=%f pos=%f\n", i, cmd, position);
```

The conditional breakpoint stopped exactly when `dt` was zero, `print derivative` confirmed the infinity, and the hardware watchpoint showed the first moment the state variable became corrupted. A fix is to guard against non-positive `dt` before computing the derivative (for example, skip the derivative term and reuse the previous output), and to add a regression test for a zero time step.

### Customizing and Scripting GDB

#### Breakpoint Command Lists

```gdb
break controller.cpp:120 if error > 0.5
commands
  silent
  printf "error=%f integral=%f\n", error, integral
  bt 3
  continue
end
```

Each hit stops the program, runs the commands, and resumes. This costs a stop-and-resume cycle every time, which matters for timing-sensitive code (see the timing section below).

#### Python API

GDB embeds a Python interpreter. Common uses are custom commands, pretty printers, and logging breakpoints.

**Example: A logging breakpoint that never stops**

```python
# log_bp.py   (run with: source log_bp.py)
import gdb

class LogBreakpoint(gdb.Breakpoint):
    """Print selected variables at a source line, then keep running."""

    def stop(self):
        frame = gdb.selected_frame()
        error = float(frame.read_var("error"))
        integral = float(frame.read_var("integral")) if False else None
        print("step(): error=%f" % error)
        return False        # False = do not stop; True = stop

LogBreakpoint("pid_demo.cpp:11")
```

Returning `False` from `stop()` resumes the program. The debugger still halts the process for each hit, so this reduces interaction but not the per-hit stop cost.

**Example: A pretty printer for a custom type**

```python
# pose_printer.py
import gdb
import gdb.printing

class Pose2DPrinter:
    def __init__(self, val):
        self.val = val

    def to_string(self):
        yaw_deg = float(self.val["yaw"]) * 180.0 / 3.141592653589793
        return "Pose2D(x={:.3f}, y={:.3f}, yaw={:.1f} deg)".format(
            float(self.val["x"]), float(self.val["y"]), yaw_deg)

def build_printer():
    pp = gdb.printing.RegexpCollectionPrettyPrinter("robot")
    pp.add_printer("Pose2D", "^robot::Pose2D$", Pose2DPrinter)
    return pp

gdb.printing.register_pretty_printer(
    gdb.current_objfile(), build_printer(), replace=True)
```

With this loaded, `print pose` shows a compact, unit-converted summary instead of raw fields. Standard C++ library printers (for `std::vector`, `std::string`, `std::map`, and so on) usually ship with the compiler's runtime package and load automatically on common distributions. Printers for third-party types such as Eigen are separate downloads.

**Example: Batch crash triage from a core file**

```bash
#!/usr/bin/env bash
# triage_core.sh EXECUTABLE CORE [SYSROOT]
set -euo pipefail
exe="$1"; core="$2"; sysroot="${3:-}"

args=(-q -batch -ex 'set pagination off' -ex 'set print thread-events off')
if [ -n "$sysroot" ]; then
  args+=(-ex "set sysroot ${sysroot}")
fi
args+=(-ex 'info threads' -ex 'thread apply all bt full' \
       -ex 'info sharedlibrary' -ex 'print $_siginfo')

gdb "${args[@]}" "$exe" "$core"
```

Such scripts can run in CI or on a crash-collection server to attach a stack trace to every crash report.

### LLDB Fundamentals

LLDB commands follow a noun-verb structure (`breakpoint set`, `frame variable`, `thread backtrace`). Most common GDB-style abbreviations (`b`, `bt`, `n`, `s`, `c`, `p`) are available as aliases.

#### GDB-to-LLDB Command Map

| Task | GDB | LLDB |
| --- | --- | --- |
| Start with arguments | `gdb --args ./prog a b` | `lldb -- ./prog a b` |
| Run | `run` | `process launch` or `run` |
| Break on function | `break func` | `breakpoint set --name func` or `b func` |
| Break on file:line | `break f.cpp:12` | `breakpoint set --file f.cpp --line 12` or `b f.cpp:12` |
| Conditional breakpoint | `break X if cond` | `breakpoint set --name X --condition 'cond'` |
| One-shot breakpoint | `tbreak X` | `breakpoint set --name X --one-shot true` |
| List / delete breakpoints | `info breakpoints` / `delete N` | `breakpoint list` / `breakpoint delete N` |
| Continue | `continue` | `process continue` or `c` |
| Step over / into | `next` / `step` | `thread step-over` / `thread step-in` (`n` / `s`) |
| Step out | `finish` | `thread step-out` or `finish` |
| Backtrace | `bt` | `thread backtrace` or `bt` |
| All threads | `thread apply all bt` | `thread backtrace all` |
| Locals / args | `info locals` / `info args` | `frame variable` |
| Print expression | `print expr` | `expression -- expr` or `p expr` |
| Examine memory | `x/16xb addr` | `memory read --size 1 --format x --count 16 addr` (the `x/16xb` form also works) |
| Registers | `info registers` | `register read` |
| Watch a variable | `watch var` | `watchpoint set variable var` |
| Attach to PID | `gdb -p PID` | `lldb -p PID` or `process attach --pid PID` |
| Load core file | `gdb exe core` | `lldb exe --core core` |
| Connect to remote stub | `target remote host:port` | `gdb-remote host:port` |
| Change signal handling | `handle SIGUSR1 nostop noprint pass` | `process handle SIGUSR1 --stop false --notify false --pass true` |
| Disassemble | `disassemble` | `disassemble` |
| Run Python | `python ...` | `script ...` |

#### Sample LLDB Session

```text
$ lldb ./pid_demo
(lldb) breakpoint set --name Pid::step --condition 'dt == 0'
(lldb) run
(lldb) frame variable
(lldb) thread step-over
(lldb) expression -- (error - prev_error) / dt
(lldb) finish
(lldb) watchpoint set variable position
(lldb) continue
```

#### LLDB Breakpoint Commands and Auto-Continue

```text
(lldb) breakpoint set --file controller.cpp --line 120
(lldb) breakpoint command add --one-liner "frame variable error integral" 1
(lldb) breakpoint modify --auto-continue true 1
```

#### LLDB Python Formatter

```python
# pose_formatter.py
import lldb

def pose2d_summary(valobj, internal_dict):
    x = float(valobj.GetChildMemberWithName("x").GetValue())
    y = float(valobj.GetChildMemberWithName("y").GetValue())
    yaw = float(valobj.GetChildMemberWithName("yaw").GetValue())
    return "x={:.3f} y={:.3f} yaw={:.3f} rad".format(x, y, yaw)

def __lldb_init_module(debugger, internal_dict):
    debugger.HandleCommand(
        'type summary add -F pose_formatter.pose2d_summary "robot::Pose2D"')
```

```text
(lldb) command script import ~/pose_formatter.py
```

Put recurring commands in `~/.lldbinit`. LLDB loads a `.lldbinit` from the working directory only if the `target.load-cwd-lldbinit` setting is enabled.

### Core Dump Analysis

A **core dump** is a snapshot of a process's memory and register state written when it crashes (for example, on `SIGSEGV` or `SIGABRT`). It lets you debug a failure after the fact, which is valuable for robots in the field where a developer was not attached.

#### Enabling Core Dumps on Linux

```bash
ulimit -c unlimited                      # per-shell soft limit; services need LimitCORE=infinity in the unit file
cat /proc/sys/kernel/core_pattern        # where cores go (a file pattern or a pipe to a handler)
sudo sysctl -w kernel.core_pattern='/var/crash/core.%e.%p.%t'   # example pattern
```

Many distributions route cores to `systemd-coredump`:

```bash
coredumpctl list
coredumpctl info PID
coredumpctl gdb PID          # open the core in GDB
```

Containers share the host kernel's `core_pattern`, so cores may be handled on the host rather than inside the container. You may also need an explicit core size limit for the container (for example `--ulimit core=-1` with Docker).

#### Analyzing a Core

```bash
gdb ./controller core.1234           # GDB
lldb ./controller --core core.1234   # LLDB
```

```gdb
(gdb) bt                         # crashing thread
(gdb) thread apply all bt full   # every thread with locals
(gdb) info sharedlibrary         # check the right libraries were found
(gdb) frame 3
(gdb) info locals
```

**Key Points**

- The executable and shared libraries must match the ones that produced the core. Compare build IDs, and use `set sysroot` to point GDB at the correct library tree when analyzing a core from another machine.
- A core file can contain secrets (credentials, keys, user data). Restrict access to it and apply your organization's data-handling policy.
- Cores are large. Filtering (`/proc/PID/coredump_filter`) and compression reduce size, at the cost of potentially missing memory regions.

### Multithreaded and Multiprocess Debugging

| Goal | GDB | LLDB |
| --- | --- | --- |
| List threads | `info threads` | `thread list` |
| Switch thread | `thread N` | `thread select N` |
| Backtrace everything | `thread apply all bt` | `thread backtrace all` |
| Run a command on every thread | `thread apply all COMMAND` | `thread backtrace all` or script |
| Follow child after `fork` | `set follow-fork-mode child` | `settings set target.process.follow-fork-mode child` |
| Debug both parent and child | `set detach-on-fork off` | `settings set target.process.detach-on-fork false` |

#### Scheduler Locking

By default, when GDB resumes one thread during `step` or `next`, other threads may also run, so a step can be preempted by activity in other threads. `set scheduler-locking` controls this:

| Value | Behavior |
| --- | --- |
| `off` | All threads run on every resume (default) |
| `on` | Only the current thread runs |
| `step` | Only the current thread runs while stepping; all run on `continue` |

#### All-Stop vs Non-Stop Mode

In **all-stop** mode (default), when any thread hits a breakpoint, all threads halt. In **non-stop** mode (`set non-stop on`, which must be set before the program starts) only the thread that stopped is halted and others keep running. This can help keep background threads (such as heartbeats) alive while you inspect one thread, but you then inspect a system that is changing under you. Use it carefully.

#### Deadlock and Hang Triage

1. Attach (`gdb -p PID`) and run `thread apply all bt`.
2. Look for threads blocked in `pthread_mutex_lock`, `futex`, `pthread_cond_wait`, or `poll`.
3. In each blocked frame, print the mutex or condition object and identify its owner.
4. Check for lock-order inversions across threads.

### Remote Debugging

#### Architecture

```mermaid
flowchart LR
    subgraph Host["Developer workstation"]
        IDE["IDE (DAP or GDB/MI)"] --> C["gdb or lldb client"]
        SYM["Unstripped binary, debug files, source, sysroot"] --> C
    end
    subgraph Robot["Target robot or edge device"]
        S["gdbserver or lldb-server"]
        P["Inferior process (often stripped binary)"]
        K["Kernel: ptrace, debug registers"]
        S <-->|"ptrace"| P
        P --- K
    end
    C <-->|"GDB Remote Serial Protocol over TCP, SSH tunnel, serial, or stdio pipe"| S
```

#### What Happens on a Remote Breakpoint Hit

```mermaid
sequenceDiagram
    participant U as User
    participant G as gdb client
    participant S as gdbserver
    participant P as Inferior
    U->>G: break controller.cpp:120
    G->>S: Z0 insert software breakpoint
    S->>P: ptrace write 0xCC
    U->>G: continue
    G->>S: vCont continue
    S->>P: PTRACE_CONT
    P-->>S: SIGTRAP stop
    S-->>G: stop reply T05
    G->>S: g and m (read registers and memory)
    S-->>G: register and memory contents
    G-->>U: Breakpoint 1 hit
```

The client does most of the work (symbol lookup, expression evaluation, formatting). The stub only needs to read and write memory and registers, resume and stop threads, and insert breakpoints.

#### GDB: Using gdbserver

**Example: Launch under gdbserver**

On the target:

```bash
gdbserver :2345 ./controller            # listen on TCP port 2345 and start the program, paused
gdbserver :2345 --attach 1234           # attach to PID 1234 instead
gdbserver --multi :2345                 # persistent server; client chooses what to run
gdbserver --once :2345 ./controller     # exit after the first client session ends
```

On the development machine (with the unstripped binary):

```text
$ gdb ./controller
(gdb) target remote 192.168.1.50:2345
(gdb) break Controller::update
(gdb) continue
```

**Example: Persistent server with `extended-remote`**

```text
# target
gdbserver --multi :2345

# host
(gdb) target extended-remote 192.168.1.50:2345
(gdb) set remote exec-file /opt/robot/bin/controller
(gdb) file ./build/controller
(gdb) run
```

`target remote` ends when the program exits. `target extended-remote` against a `--multi` server lets you rerun the program or attach to other processes without restarting the stub.

#### Securing the Connection

`gdbserver` provides no authentication or encryption. Anyone who can reach the port can read and write the program's memory and control execution, which amounts to arbitrary code execution as the debugged user. Use one of the following:

```bash
# Option 1: bind gdbserver to loopback on the robot and forward the port over SSH
# (on the robot)
gdbserver localhost:2345 ./controller
# (on the host)
ssh -N -L 2345:localhost:2345 user@robot &
gdb -ex 'target remote localhost:2345' ./controller

# Option 2: tunnel the protocol over SSH stdin/stdout, so no port is opened at all
gdb -ex 'target remote | ssh -T user@robot gdbserver - ./controller' ./controller
```

Do not leave debug listeners enabled in production images, and do not expose debug ports on robot networks that other devices can reach.

#### Symbols and Source on a Remote Session

| Situation | Approach |
| --- | --- |
| Target has a stripped binary; host has the unstripped build | Load the host copy with `gdb ./controller`. Confirm build IDs match |
| Debug files are separate | Place `.debug` files where GDB finds them (`set debug-file-directory`) or use `debuginfod` |
| Source tree is in a different path than at build time | `set substitute-path /build/ws /home/dev/ws` |
| Shared libraries from the target are needed | Copy the target's root filesystem (or the SDK sysroot) and `set sysroot /path/to/sysroot` |
| Default behavior if no sysroot is set | GDB fetches libraries from the target over the connection (the `target:` sysroot), which can be slow |

#### Cross-Architecture Debugging

The GDB client must support the target architecture. Use `gdb-multiarch`, or the toolchain-specific GDB (for example `aarch64-linux-gnu-gdb`, `arm-none-eabi-gdb`).

```gdb
set architecture aarch64
set sysroot /opt/sysroots/aarch64-target
target remote 192.168.1.50:2345
```

An error such as `Remote 'g' packet reply is too long` typically indicates the client and server disagree about the target architecture or register layout.

#### Latency and Performance

Every client operation is one or more network round trips. Stepping, reading large structures, and evaluating conditions can be slow on high-latency links. If a conditional breakpoint's condition is evaluated by the client, each hit costs roughly one stop, one set of reads, and one resume:

$$T_{\text{overhead}} \approx N_{\text{hits}} \times t_{\text{rtt}} \times k$$

where $N_{\text{hits}}$ is the number of times the breakpoint location is reached, $t_{\text{rtt}}$ is the round-trip time, and $k$ is the number of round trips per evaluation [Inference: the exact value of $k$ depends on the GDB version, the target, and the condition]. Mitigations:

- `set breakpoint condition-evaluation target` asks the stub to evaluate conditions locally, where the target supports it. GDB falls back to client-side evaluation otherwise.
- Keep conditions simple, and break on narrower locations.
- Prefer `dprintf` or logging for high-frequency events.
- Use a wired connection or a tunnel with low overhead for interactive sessions.

#### Diagnosing Protocol Problems

```gdb
set debug remote 1       # log RSP packets
set remotetimeout 10     # raise the timeout for slow targets
show sysroot
info sharedlibrary
```

#### LLDB: Using lldb-server

`lldb-server` (installed as `lldb-server` or a versioned name such as `lldb-server-18`, depending on the distribution) supports two modes.

**Example: gdbserver mode**

```bash
# on the target
lldb-server gdbserver localhost:2345 -- ./controller
lldb-server gdbserver localhost:2345 --attach 1234
```

```text
# on the host
$ lldb ./controller
(lldb) gdb-remote localhost:2345
(lldb) breakpoint set --name Controller::update
(lldb) continue
```

**Example: platform mode**

```bash
# on the target
lldb-server platform --listen "*:10086" --server
```

```text
# on the host
(lldb) platform select remote-linux
(lldb) platform connect connect://robot.local:10086
(lldb) platform status
```

Platform mode lets LLDB manage processes and files on the target (for example, uploading an executable with `platform put-file`, listing processes, or launching programs). Because LLDB also speaks the GDB remote protocol, it can often connect to `gdbserver` for basic operations. Support for protocol extensions varies by version.

The same security guidance applies to `lldb-server`: bind it to loopback and tunnel through SSH rather than exposing it to the network.

### Debugging Embedded Targets

For microcontrollers and bare-metal firmware, the "server" is usually a program such as **OpenOCD** talking to a hardware probe (JTAG or SWD), or a probe with a built-in GDB server. The probe halts and controls the CPU through its debug interface, with no operating system or `ptrace`.

**Example: OpenOCD with an ARM Cortex-M target**

```bash
# terminal 1: start the probe server (interface and target config names depend on your hardware)
openocd -f interface/stlink.cfg -f target/stm32f4x.cfg
```

```text
# terminal 2
$ arm-none-eabi-gdb firmware.elf
(gdb) target extended-remote :3333
(gdb) monitor reset halt
(gdb) load
(gdb) hbreak main
(gdb) continue
```

| Command | Purpose |
| --- | --- |
| `monitor ...` | Pass a command to OpenOCD (reset, halt, flash operations) |
| `load` | Write the ELF to the target's flash or RAM |
| `hbreak` | Use a hardware breakpoint (needed for flash-resident code) |
| `info registers` | Core registers; peripheral registers often need SVD-based tooling or `x` on memory-mapped addresses |

**Key Points**

- The number of hardware breakpoints and watchpoints is small and device-specific.
- Halting the CPU does not necessarily stop peripherals. Timers and PWM generators may keep running, so motors can continue driving with their last configured output while the core is halted. Many MCUs provide debug-freeze configuration for timers and watchdogs. Check the device reference manual.
- An independent watchdog may reset the device when you stop at a breakpoint. Configure or pause it only for bench debugging and restore it before field use.
- RTOS thread awareness depends on the probe software and its configuration.

### Debugging ROS 2 Nodes

#### Launching Under GDB

```bash
# Interactive run under GDB on a development machine
ros2 run --prefix 'gdb -ex run --args' my_pkg controller_node --ros-args -p kp:=2.0

# Under gdbserver, for connecting from another machine
ros2 run --prefix 'gdbserver localhost:2345' my_pkg controller_node
```

**Example: Launch file with a debug prefix**

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_pkg',
            executable='controller_node',
            name='controller',
            output='screen',
            # Local interactive debugging in a terminal window:
            # prefix=['xterm -e gdb -ex run --args'],
            # Remote debugging (waits for a GDB client to connect):
            prefix=['gdbserver localhost:2345'],
        ),
    ])
```

Parameters, remappings, and `--ros-args` flow through `ros2 run` and `ros2 launch` to the executable, so you debug the node with the same configuration it uses in production.

#### Remote Workflow for a Single Node

1. Build with symbols (`RelWithDebInfo` or `Debug`), and deploy the build to the robot.
2. Start the node on the robot under `gdbserver` bound to loopback, either with `ros2 run --prefix` or a launch file as above.
3. On the workstation, open an SSH tunnel with `ssh -N -L 2345:localhost:2345 user@robot`.
4. Start GDB with the workstation's copy of the executable and the matching sysroot, then connect with `target remote localhost:2345`.

Executables built with `ament_cmake` are typically installed under `install/<package>/lib/<package>/<executable>`.

#### Attaching to a Running Node

```bash
pgrep -af controller_node
gdb -p 4321
```

Linux's Yama security module can restrict attaching to processes that are not your own children. Check the policy:

```bash
cat /proc/sys/kernel/yama/ptrace_scope
```

| Value | Meaning |
| --- | --- |
| 0 | Classic: a process may attach to any process with the same user ID |
| 1 | Restricted: only descendants (default on many distributions) |
| 2 | Admin-only attach |
| 3 | No attach allowed |

Attach as root or with the `CAP_SYS_PTRACE` capability, or temporarily relax the setting (`sudo sysctl -w kernel.yama.ptrace_scope=0`) on a development machine. Relaxing it on production robots reduces a security hardening measure.

#### Containers

```bash
docker run --cap-add=SYS_PTRACE --security-opt seccomp=unconfined \
           -p 127.0.0.1:2345:2345 my_robot_image
```

- `SYS_PTRACE` is needed so the debugger can control processes in the container. Whether the extra `seccomp` option is needed depends on the container runtime version and profile.
- The error `warning: Error disabling address space randomization: Operation not permitted` appears when the runtime blocks the `personality` call. You can silence it with `set disable-randomization off`, or relax the runtime restriction.
- In Kubernetes, add `SYS_PTRACE` to the container's `securityContext.capabilities`, and use `kubectl port-forward pod/NAME 2345:2345` for the connection. Ephemeral debug containers (`kubectl debug`) can share a pod's process namespace.

#### Mixed Python and C++ Nodes

For C or C++ crashes inside a Python process (`rclpy` nodes, C extensions), run GDB against the Python interpreter and load the CPython debugging extension if your distribution provides it:

```bash
gdb python3 -p PID
(gdb) py-bt          # Python-level backtrace (needs python-gdb support)
(gdb) bt             # native backtrace
```

Python debugging extensions come from the distribution's Python debug packages, and availability differs by distribution.

### IDE and Protocol Integrations

Debuggers expose machine-readable interfaces so that editors can drive them.

| Interface | Notes |
| --- | --- |
| **GDB/MI** (`gdb --interpreter=mi`) | Long-standing machine interface used by many IDEs |
| **Debug Adapter Protocol (DAP)** | Editor-neutral protocol; GDB offers a DAP mode in recent versions (`gdb -i dap`, GDB 14 and later); LLDB provides `lldb-dap` |
| **GDB RSP** | Client-to-stub protocol (not for IDEs directly) |

**Example: VS Code launch configuration for a remote GDB session**

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Remote: controller_node",
      "type": "cppdbg",
      "request": "launch",
      "program": "${workspaceFolder}/install/my_pkg/lib/my_pkg/controller_node",
      "cwd": "${workspaceFolder}",
      "miDebuggerPath": "/usr/bin/gdb-multiarch",
      "miDebuggerServerAddress": "localhost:2345",
      "stopAtEntry": false,
      "setupCommands": [
        { "text": "-enable-pretty-printing", "ignoreFailures": true },
        { "text": "set sysroot /opt/sysroots/aarch64-target", "ignoreFailures": false }
      ],
      "sourceFileMap": { "/build/ws": "${workspaceFolder}" }
    }
  ]
}
```

**Example: CodeLLDB configuration for a remote LLDB session**

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Remote LLDB: controller_node",
      "type": "lldb",
      "request": "launch",
      "targetCreateCommands": ["target create ${workspaceFolder}/install/my_pkg/lib/my_pkg/controller_node"],
      "processCreateCommands": ["gdb-remote localhost:2345"]
    }
  ]
}
```

Extension names and configuration keys change between releases, so verify against the current extension documentation.

### Advanced Techniques

#### Reverse Debugging

GDB's built-in recorder (`record full`) logs register and memory changes so you can step backward:

```gdb
break main
run
record full
continue                 # run until the failure
reverse-step             # step backward
reverse-continue         # run backward to the previous breakpoint or watchpoint
record stop
```

`record full` is slow and memory-hungry, and it does not support every instruction or syscall. The tool **rr** records a program's execution (including nondeterministic inputs) and replays it deterministically with full reverse execution under a GDB client. rr relies on hardware performance counters, so it may not work in some virtual machines or on some CPUs [Unverified for a specific platform; check the rr documentation]. For intermittent crashes and races, one recording can be examined repeatedly.

#### Watchpoint Strategies for Memory Corruption

1. Reproduce and find the address of the corrupted object.
2. Restart with deterministic addresses (GDB disables ASLR by default for programs it starts).
3. Set `watch -location *(int*)ADDR` (or the appropriate type) and `continue`.
4. When the watchpoint triggers, `bt` shows the writer.

Memory sanitizers can complement this. Build with `-fsanitize=address -fno-omit-frame-pointer` and break on the sanitizer's report function to stop at the first invalid access. LeakSanitizer can conflict with a debugger attached through `ptrace` in some environments. If you see a fatal error at startup, try `ASAN_OPTIONS=detect_leaks=0`.

#### Signals

```gdb
handle SIGUSR1 nostop noprint pass     # let the program see it without stopping
handle SIGINT stop print               # stop when Ctrl-C reaches the inferior
catch signal SIGSEGV
```

Libraries and runtimes sometimes use signals internally, which can produce confusing stops. Tune `handle` for those signals.

#### Debugging Optimized Code

- `<optimized out>` means the compiler did not keep the value in a recoverable location at this point. Try `-Og`, or inspect registers and nearby frames.
- Use `disassemble /s` and `layout split` to follow what the CPU is actually executing.
- Inlined functions can appear as separate frames in `bt` even though no call occurs.
- Frame-pointer-less builds can produce poor backtraces without CFI or `-fno-omit-frame-pointer`.

#### Useful Break Locations for Robot Software

```gdb
break abort                  # any call to abort()
break __cxa_throw            # C++ exception thrown (same as `catch throw`)
catch syscall write          # a particular syscall
break std::terminate         # unhandled exception path
```

### Debugging Timing-Sensitive Code Without Disturbing It

Stopping a process is intrusive. The controlled system keeps moving while the debugger holds the program, and time-based logic (deadlines, filters, watchdogs, network heartbeats) breaks. Even a logging breakpoint that resumes immediately adds a trap, a context switch to the debugger, and a resume, which can add significant latency per hit compared with a plain function call [Inference: typically tens of microseconds locally and more over a network; measure on your system].

| Technique | Intrusiveness | Notes |
| --- | --- | --- |
| Breakpoint with interactive stop | Highest | Suitable only when the system is safe to halt |
| `dprintf` / Python logging breakpoint | High per hit | Trap and resume on every hit |
| Hardware watchpoint | Low until triggered | No cost until the access occurs; limited count |
| Software watchpoint | Extreme | Single-steps; avoid |
| In-process logging, counters, ring buffers | Low | Design these in; read them with the debugger post-mortem |
| Tracing (LTTng, `ros2_tracing`, `perf`, kernel `ftrace`) | Low to moderate | Purpose-built for timing analysis |
| Dynamic probes (`uprobes`, eBPF tools such as `bpftrace`) | Low | Kernel-side instrumentation; availability depends on kernel configuration and privileges |
| Core dump on failure | None until failure | Post-mortem analysis |
| Bag or event recording and replay | Low | Reproduce offline, then debug the replay interactively |

Practical guidance:

- Capture first (bag, trace, flight recorder), then reproduce offline and debug the replay, so the live system is not halted.
- When you must pause a live process, make sure the system is in a safe, held state first (see the safety section).
- GDB tracepoints exist for non-stop data collection, but support depends on the target and `gdbserver` configuration. Check what your build supports before relying on them.
- Debug builds (`-O0`) run slower and may miss deadlines the optimized build meets. Use `RelWithDebInfo` when timing matters.

### Safety Considerations

Debugging a live robot is an activity with physical consequences.

- **Prefer safe configurations.** Lift wheels, disable actuators, or work in simulation whenever the bug does not require motion on the ground.
- **Know what happens when you stop the process.** A paused controller may leave actuators holding the last command or may trigger a watchdog fault. Understand your hold and fail-safe behavior before halting a control process.
- **Keep the emergency stop reachable and tested.** Use reduced speed and force limits, and establish an exclusion zone when motion is needed.
- **Never weaken safety functions.** Do not use `set var`, `call`, `return`, or `jump` to disable or bypass safety-rated functions (emergency stop, protective stop, speed-and-separation monitoring, safety controller limits). Changes to safety functions follow your functional-safety process and the standards applicable to your product.
- **Treat unexpected motion as a safety event.** Stop, secure the system, and follow the incident procedure before continuing the investigation.
- **Lock out energy sources** before physical inspection of mechanisms.
- **Protect debug access.** An exposed `gdbserver` is remote code execution. Use SSH tunnels or isolated debug networks, disable debug listeners in production, and remove or restrict `CAP_SYS_PTRACE` and relaxed Yama settings outside development.
- **Handle core files as sensitive data.** They can contain credentials and customer information.
- **Be careful attaching to safety-rated processes.** Follow your organization's rules for which processes may be attached to and in which states.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| `ptrace: Operation not permitted` or "check the setting of `/proc/sys/kernel/yama/ptrace_scope`" | Yama restriction, missing capability, or container policy | Attach as root or with `CAP_SYS_PTRACE`; adjust `ptrace_scope` on development hosts; add container capability |
| `Error disabling address space randomization: Operation not permitted` | Container blocks the `personality` syscall | Relax the runtime restriction, or `set disable-randomization off` |
| `No symbol table is loaded` / `(No debugging symbols found in ...)` | Binary built or stripped without debug info, or wrong file loaded | Rebuild with `-g`, load the unstripped binary, check build ID and `debuginfod` |
| Breakpoint stays "pending" | Library not loaded yet, or symbol name wrong | `set breakpoint pending on`; check names with `info functions REGEX` |
| `Remote 'g' packet reply is too long` | Client and stub disagree on architecture | Use `gdb-multiarch` or the matching toolchain GDB; `set architecture ...` |
| `Connection refused` / `Connection timed out` | Stub not listening, firewall, wrong host or port, tunnel not established | Verify with `ss -ltn` on the target; check SSH tunnel and firewall |
| Libraries not found, `Unable to find libthread_db matching inferior's thread library` | Sysroot mismatch for the remote target | `set sysroot` to a copy of the target's libraries; check `info sharedlibrary` |
| `Cannot access memory at address 0x...` | Invalid pointer, unmapped region, or missing memory in a core file | Check pointer validity, `info proc mappings`; verify the core came from this binary |
| `Cannot insert breakpoint N. Cannot access memory at address ...` | Software breakpoint in read-only memory (flash or ROM) | Use `hbreak` |
| Source lines do not match the code | Binary built from different source than the files shown | Rebuild, or fix the mapping with `set substitute-path` |
| Variables show `<optimized out>` | Optimizer removed or moved the variable | Rebuild with `-Og`/`-O0`, or inspect registers and caller frames |
| Stepping is very slow on a remote link | Many round trips | Reduce condition use, enable target-side condition evaluation, use a faster link |
| Program behaves differently under the debugger | Timing changes, different environment (ASLR off, different env vars) | Compare environments; use tracing or recorded data instead of live stops |

### Best Practices and Anti-Patterns

| Anti-pattern | Why it fails | Better practice |
| --- | --- | --- |
| Debugging only with `printf` and rebuilds | Slow iteration; changes timing and layout | Use breakpoints, watchpoints, and `dprintf` where safe |
| Shipping stripped binaries with no way to recover symbols | Field crashes cannot be analyzed | Archive `.debug` files and build IDs per release |
| Exposing `gdbserver` on an open network | Unauthenticated remote code execution | Bind to loopback and tunnel through SSH |
| Stopping a live control loop at a breakpoint | Actuators hold state or watchdog fires | Prefer tracing, recording, or bench setups; ensure a safe held state |
| Using software watchpoints on a running robot | Single-stepping destroys timing | Use hardware watchpoints or narrow the scope |
| Trusting one passing run after a fix | Intermittent bugs hide | Reproduce repeatedly (replay, simulation, stress) before declaring a fix |
| Editing live state with `set var` or `call` to "work around" a fault | Masks the cause and can create unsafe states | Fix the root cause; use these commands only for controlled experiments |
| Mismatched binary, symbols, and core | Misleading backtraces | Match build IDs and sysroots |

**Key Points**

- GDB and LLDB control programs through OS facilities (`ptrace` on Linux), insert trap instructions for breakpoints, and use a small number of hardware debug registers for watchpoints and hardware breakpoints.
- Build with debug info, keep the unstripped binary and `.debug` files for every deployed build, and match build IDs between the target and the host.
- Conditional breakpoints, hardware watchpoints, catchpoints, `dprintf`, and Python scripting turn a debugger into a precise diagnostic instrument. LLDB offers equivalent features with a noun-verb command style and GDB-style aliases.
- Core dumps give post-mortem access to field failures. They need the exact binary and libraries, and they are sensitive data.
- Remote debugging splits the work between a client on the workstation and a stub on the target (`gdbserver`, `lldb-server`, or a probe server). Use `set sysroot` and `set substitute-path` for correct symbols, `gdb-multiarch` for cross-architecture work, and SSH tunnels for security, because the stubs have no authentication or encryption.
- On embedded targets, hardware breakpoints are limited in number, and halting the core may not halt peripherals.
- Halting is intrusive for timing-sensitive robot software. Prefer tracing, recording, replay, and post-mortem analysis for live systems, and never weaken safety functions to make a bug easier to reproduce.
- Behavior and command availability vary by debugger version, distribution, kernel, container runtime, and target. Check the documentation for your installed versions.

**Conclusion**

GDB and LLDB are the foundation of low-level debugging for robot software. They are most effective when they are part of a prepared workflow. That workflow means building with recoverable symbols, collecting core dumps and recordings from the field, using secure remote connections to reach the target, and scripting repetitive inspection so it can run in CI and on crash servers. In robotics, the debugger has to be used with awareness of physical consequences and real-time constraints: choose the least intrusive technique that answers the question, keep safety functions intact, and use interactive stops where the system can be safely held.

**Related Topics**

- Systematic debugging methodology: hypothesis-driven bisection and isolation
- `rr` record-and-replay debugging in depth
- Sanitizers (ASan, UBSan, TSan) and Valgrind for robot software
- Tracing and profiling with LTTng, `ros2_tracing`, `perf`, and eBPF
- Core dump collection, symbol servers, and crash reporting pipelines
- OpenOCD, JTAG/SWD, and hardware debug probes for microcontrollers
- Debug Adapter Protocol and IDE debugging configurations
- Debugging containers and Kubernetes workloads on robot fleets
- Real-time scheduling, priority inversion, and jitter analysis
- Bag recording and deterministic replay for offline debugging