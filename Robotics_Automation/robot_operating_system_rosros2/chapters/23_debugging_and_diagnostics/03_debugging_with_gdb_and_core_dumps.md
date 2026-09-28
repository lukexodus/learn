## Debugging With gdb and Core Dumps

### Overview

Debugging ROS 2 C++ nodes with `gdb` and core dumps addresses crash and hang investigation at the native code level, beyond what logging or diagnostics can reveal about internal program state at the moment of failure. This is essential for segmentation faults, assertion failures, and other native crashes where the process terminates abnormally, as well as for interactively inspecting a running node's state during a hang or unexpected behavior.

### Key Points

- **Live debugging** attaches `gdb` to a running node process (or launches it directly under `gdb`) to set breakpoints and step through execution interactively.
- **Post-mortem debugging** analyzes a **core dump** — a file capturing the complete memory image of a crashed process — after the fact, without needing to reproduce the crash live.
- ROS 2 launch files support a `prefix` argument to wrap a node's executable with `gdb` (or other debugging tools) transparently, without modifying the node's own launch configuration.
- Debug symbols require a **Debug** (or `RelWithDebInfo`) build configuration; a fully optimized Release build strips or reorders information that makes meaningful stack traces and variable inspection difficult or impossible.

### Building with Debug Symbols

```bash
colcon build --cmake-args -DCMAKE_BUILD_TYPE=Debug --packages-select my_robot_pkg
```

| Build Type | Debug Symbols | Optimization | Use Case |
| --- | --- | --- | --- |
| `Debug` | Full | None | Active debugging, gdb sessions |
| `RelWithDebInfo` | Full | Yes | Debugging performance-sensitive issues where full Debug build behavior differs meaningfully from Release |
| `Release` | Stripped/minimal | Full | Production deployment |

[Inference] `RelWithDebInfo` is often preferred over plain `Debug` for reproducing timing-sensitive bugs, since a fully unoptimized Debug build's altered timing characteristics can sometimes mask or alter the behavior of race conditions or performance-related issues that only manifest under optimized execution.

### Launching a Node Under gdb via Launch Files

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='my_robot_pkg',
            executable='my_node',
            prefix='gdb -ex run --args',
        ),
    ])
```

| `prefix` Value | Behavior |
| --- | --- |
| `gdb -ex run --args` | Launches the node directly under gdb, auto-starting execution (`-ex run`), stopping at any crash or breakpoint |
| `gdb --args` | Launches under gdb but waits at the `(gdb)` prompt for manual `run` command |
| `xterm -e gdb -ex run --args` | Opens gdb in a separate terminal window, useful when the launch file starts multiple nodes and interleaved output would otherwise be confusing |

### Running a Node Directly Under gdb (Without Launch)

```bash
gdb --args ros2 run my_robot_pkg my_node
(gdb) run
```

Or, more directly against the installed executable (bypassing the `ros2 run` wrapper for a cleaner debugging session):

```bash
gdb ~/ros2_ws/install/my_robot_pkg/lib/my_robot_pkg/my_node
(gdb) run --ros-args -p some_param:=value
```

### Common gdb Commands

```plaintext
(gdb) run                    # start execution
(gdb) break my_file.cpp:42   # set breakpoint at file:line
(gdb) break MyClass::method  # set breakpoint at a function/method
(gdb) continue               # resume after a breakpoint
(gdb) next                   # step over (don't enter function calls)
(gdb) step                   # step into function calls
(gdb) print variable_name    # inspect a variable's current value
(gdb) backtrace              # show the current call stack
(gdb) frame 3                # switch to stack frame 3 for inspection
(gdb) info locals            # show all local variables in current frame
(gdb) watch some_variable    # break when this variable's value changes
```

### Investigating a Segfault Interactively

```mermaid
flowchart TD
    A[Launch node under gdb] --> B[Node crashes - SIGSEGV]
    B --> C[gdb automatically stops at crash point]
    C --> D[backtrace: identify crashing frame]
    D --> E[frame N: navigate to relevant stack frame]
    E --> F[print/info locals: inspect variable state at crash]
    F --> G[Identify root cause: null pointer, out-of-bounds, etc.]
```

```plaintext
Program received signal SIGSEGV, Segmentation fault.
0x0000555555559a21 in MyController::update (this=0x7fffffffd8a0) at controller.cpp:87
87          double result = data_ptr_->value * gain_;
(gdb) print data_ptr_
$1 = (DataType *) 0x0
(gdb) backtrace
#0  MyController::update (this=0x7fffffffd8a0) at controller.cpp:87
#1  0x0000555555559c14 in main (argc=1, argv=0x7fffffffdc38) at main.cpp:23
```

This example immediately reveals the crash's root cause: `data_ptr_` is a null pointer at the point of dereference, directly visible from `print data_ptr_` after the backtrace localizes the crashing frame.

### Core Dumps

A core dump captures a crashed process's complete memory image for later analysis, useful when a crash occurs in an environment where live gdb attachment wasn't set up in advance (e.g. a production deployment or an intermittent crash that's impractical to reproduce interactively).

**Enabling core dumps:**

```bash
ulimit -c unlimited
echo '/tmp/core_%e_%p' | sudo tee /proc/sys/kernel/core_pattern
```

| Setting | Purpose |
| --- | --- |
| `ulimit -c unlimited` | Removes the default core dump size limit (often 0, disabling cores entirely) for the current shell session |
| `core_pattern` | Kernel-level template controlling core dump filename/location; `%e` (executable name), `%p` (PID) are common substitutions |

**Analyzing a core dump:**

```bash
gdb ~/ros2_ws/install/my_robot_pkg/lib/my_robot_pkg/my_node /tmp/core_my_node_12345
(gdb) backtrace
(gdb) frame 2
(gdb) print some_variable
```

The workflow is largely identical to live debugging once the core file is loaded — `backtrace`, `frame`, and `print` operate the same way, examining the frozen memory state at the moment of the crash rather than a live, continuing process.

### Debugging Multi-Threaded Nodes

ROS 2 nodes commonly use multi-threaded executors; gdb supports inspecting and switching between threads:

```plaintext
(gdb) info threads
  Id   Target Id                    Frame
* 1    Thread 0x7ffff7d5f740 (LWP)  MyController::update () at controller.cpp:87
  2    Thread 0x7ffff6d5e700 (LWP)  rclcpp::spin () at executor.cpp:112

(gdb) thread 2
(gdb) backtrace
```

This is particularly relevant when diagnosing deadlocks or race conditions involving multiple callback groups/threads, where the actual problematic interaction may not be visible from a single thread's stack alone.

### Attaching to a Running Process

For hangs (rather than crashes), attaching to an already-running node allows inspecting its current state without restarting it:

```bash
ros2 node list  # identify the target node
ps aux | grep my_node  # find its PID

gdb -p <PID>
(gdb) backtrace           # what is it currently doing?
(gdb) info threads        # are any threads blocked/deadlocked?
```

This is the standard approach for diagnosing a node that has become unresponsive but hasn't crashed — attaching reveals exactly where execution is currently stuck (e.g. blocked on a mutex, waiting on a condition variable) without needing to have anticipated the hang in advance.

### GDB with Python Nodes

For `rclpy`-based nodes, native gdb primarily helps when the crash originates in a C extension (e.g. a compiled dependency like `numpy` or `rclpy`'s own C bindings) rather than pure Python logic, where Python's own traceback mechanism and `pdb` are generally more directly useful:

```bash
gdb --args python3 -m pdb my_node.py
```

[Inference] For most pure-Python node debugging, `pdb` (or an IDE's integrated Python debugger) is typically more directly useful than gdb, since gdb operates at the level of the CPython interpreter's own C implementation rather than Python source lines — gdb becomes specifically valuable when a crash occurs inside compiled/native extension code that pdb cannot see into.

### Common Issues

- **Backtrace shows `??` or missing function names**: binary was built without debug symbols (Release build) or symbols have been stripped; rebuild with `-DCMAKE_BUILD_TYPE=Debug` or `RelWithDebInfo`.
- **Core dump not generated despite a crash**: check `ulimit -c` (may still be 0 in the actual crashing process's shell/environment) and verify `core_pattern` points to a writable, sufficiently large filesystem location.
- **gdb breakpoints never hit despite code definitely executing that line**: possible mismatch between the running binary and the source/symbols gdb loaded (stale build); rebuild and verify the exact binary path being debugged matches the one actually installed/run.
- **Crash only reproduces intermittently, not under gdb**: timing-sensitive bugs (race conditions) can be masked by gdb's own overhead altering execution timing; core dump analysis from a genuine production crash, or tools like ThreadSanitizer, may be more effective than live gdb attachment for such cases.
- **Attaching gdb to a real-time control loop process disrupts its timing**: gdb attachment itself introduces overhead/pauses that can violate real-time deadlines; prefer core-dump-based post-mortem analysis or non-invasive tracing tools for real-time-sensitive processes where possible.

**Related Topics**

- ROS2 Logging System as a lower-overhead complementary diagnostic approach
- Real Time Control Considerations regarding the disruptive effect of interactive debuggers on real-time threads
- Diagnostic Aggregator and Messages for structured health monitoring versus crash-specific debugging
- Valgrind/AddressSanitizer for memory-error detection beyond what gdb alone reveals
- Multi-threaded executor debugging and callback group deadlock diagnosis