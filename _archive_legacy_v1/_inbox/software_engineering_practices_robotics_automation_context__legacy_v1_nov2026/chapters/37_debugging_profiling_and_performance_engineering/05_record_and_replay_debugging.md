## Record and Replay Debugging


### Overview

**Record and replay debugging** captures an execution of a program (or system) once and then lets engineers re-run that exact execution as many times as needed under a debugger. Instead of trying to reproduce a failure by re-running the robot, the failure is captured the first time it happens, and every later investigation runs against the captured trace.

The technique exists at several layers of a robotics software stack:

| Layer | What is recorded | Typical tools |
| --- | --- | --- |
| Process / instruction level | Results of every non-deterministic event (syscalls, signals, scheduling points, time reads) | `rr`, Undo LiveRecorder, WinDbg Time Travel Debugging, GDB `record` |
| Whole-machine level | Hardware-level non-determinism of an emulated machine (interrupts, I/O, clock) | QEMU record/replay, Renode |
| Message / data level | Sensor and inter-process messages with timestamps | ROS 2 `rosbag2` (SQLite3 or MCAP), ROS 1 `rosbag`, PX4 ULog, ArduPilot DataFlash logs |
| Application level | A journal of inputs to a deterministic core | Custom input journals, event sourcing, deterministic simulation |

Process-level tools give **reverse execution** (step backward, reverse watchpoints). Data-level tools give **scenario replay** (feed the same sensor stream into new software). Mature robotics workflows use both.

### Why Record and Replay Matters for Robotics

Robotics software has properties that make conventional "set a breakpoint and re-run" debugging inadequate:

- **Heisenbugs**: Data races, lock-order inversions, and timing-dependent bugs often disappear when a debugger perturbs timing.
- **Non-repeatable physical world**: A robot cannot be put back in the same lighting, terrain, wheel slip, or radio interference. Sensor data is the only handle on what happened.
- **Expensive and risky field time**: Reproducing a failure on hardware costs time, can damage equipment, and may be unsafe.
- **Real-time deadlines**: Stopping at a breakpoint on a live robot invalidates the control loop. Replay decouples inspection from real time.
- **Distributed systems**: A fault may involve a planner, a localization node, a driver, and a middleware layer interacting through DDS or other transports.
- **Intermittent field failures**: A failure seen once in thousands of operating hours needs always-on recording, because it will not be reproducible on demand.

### Core Principles

#### The Determinism Model

A program can be modeled as a state machine:

$$S_{t+1} = f(S_t, I_t)$$

where $S_t$ is the complete program state (registers, memory) at step $t$, $f$ is the deterministic CPU/program transition function, and $I_t$ is the set of non-deterministic inputs delivered at step $t$ (a syscall result, a signal, a timer interrupt, a network packet).

If the initial state $S_0$ and the complete input sequence $\{I_t\}$ are captured, replay can reproduce every $S_t$ exactly. The central engineering problem is deciding what belongs in $I_t$, how to capture it cheaply, and how to re-inject it at precisely the right point in execution.

Recording overhead is usually expressed as a slowdown factor:

$$O_{rec} = \frac{T_{record}}{T_{native}}$$

Overhead depends strongly on the workload (syscall rate, thread count, I/O volume), so measure it on your own application rather than relying on published figures.

#### Sources of Non-Determinism

| Source | Example in robot software | Process-level handling (e.g., `rr`) | Data-level handling (e.g., bags) |
| --- | --- | --- | --- |
| Syscall results | `read()` from a socket, serial port, or CAN socket | Result and written memory are recorded | Message payload is stored |
| Signals | `SIGINT`, `SIGALRM`, `SIGSEGV` | Delivery point recorded precisely | Not captured |
| Thread scheduling | Control thread vs. planner thread interleaving | Threads serialized onto one core; context switch points recorded | Not captured |
| Time reads | `clock_gettime`, `rdtsc` | Values recorded | `/clock` topic plus simulated time |
| Randomness | `getrandom`, `/dev/urandom`, unseeded PRNGs | Results recorded | Seeds must be logged by the application |
| Network | DDS/UDP packets, TCP streams | Received bytes recorded | Message payloads stored |
| Shared memory with unrecorded processes | DDS shared-memory transport, memory-mapped device buffers | Generally unsupported or unreliable | Not applicable |
| Hardware interrupts, DMA, GPU | CUDA kernels, camera DMA buffers | Generally unsupported at process level | Output messages are stored instead |
| Address space layout | ASLR | Recorded and reproduced on replay | Not applicable |

#### Levels of Record and Replay

- **Deterministic process replay**: Intercepts the boundary between user space and the kernel/hardware. Only user-space state is reproduced, which is sufficient for application debugging.
- **Instruction-level logging**: GDB `record full` single-steps and logs register and memory changes. It is simple but very slow and limited by memory.
- **Branch tracing**: GDB `record btrace` uses hardware branch tracing for control flow only. It cannot restore data values.
- **Full-system replay**: Emulators log the non-deterministic inputs of a virtual machine. Useful for firmware and kernel-level bugs.
- **Message replay**: Replays inputs into live, freshly started software. Execution is re-performed, not reproduced bit for bit, so internal scheduling can differ from the original run.
- **Deterministic core with input journal**: The application is designed so all non-determinism flows through a small set of recorded interfaces.

### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="rr-title rr-desc">
<title id="rr-title">Record and Replay Architecture (svg_diagram)</title>
<desc id="rr-desc">A live run passes non-deterministic inputs through a recorder into a trace; a replayer injects the trace into the same program under a debugger.</desc>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Record and Replay Architecture (svg_diagram)</text>
<text x="30" y="56" font-size="13" font-weight="bold" fill="currentColor">1. RECORD (live run)</text>
<rect x="30" y="70" width="190" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="95" text-anchor="middle" font-size="13" fill="currentColor">Non-deterministic world</text>
<text x="125" y="113" text-anchor="middle" font-size="11" fill="currentColor">sensors, clock, scheduler, network</text>
<rect x="290" y="70" width="170" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="95" text-anchor="middle" font-size="13" fill="currentColor">Recorder</text>
<text x="375" y="113" text-anchor="middle" font-size="11" fill="currentColor">interposes on inputs</text>
<rect x="530" y="70" width="190" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="625" y="95" text-anchor="middle" font-size="13" fill="currentColor">Program under test</text>
<text x="625" y="113" text-anchor="middle" font-size="11" fill="currentColor">runs normally</text>
<path d="M 220 100 H 290" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#rr-arrow)" />
<path d="M 460 100 H 530" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#rr-arrow)" />
<rect x="290" y="170" width="170" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<text x="375" y="192" text-anchor="middle" font-size="13" fill="currentColor">Trace / Log</text>
<text x="375" y="208" text-anchor="middle" font-size="11" fill="currentColor">inputs + event positions</text>
<path d="M 375 130 V 170" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#rr-arrow)" />
<text x="30" y="256" font-size="13" font-weight="bold" fill="currentColor">2. REPLAY (repeatable, any number of times)</text>
<rect x="30" y="270" width="190" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="295" text-anchor="middle" font-size="13" fill="currentColor">Replayer</text>
<text x="125" y="313" text-anchor="middle" font-size="11" fill="currentColor">injects recorded inputs</text>
<rect x="290" y="270" width="170" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="295" text-anchor="middle" font-size="13" fill="currentColor">Same program binary</text>
<text x="375" y="313" text-anchor="middle" font-size="11" fill="currentColor">identical state sequence</text>
<rect x="530" y="270" width="190" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="625" y="295" text-anchor="middle" font-size="13" fill="currentColor">Debugger</text>
<text x="625" y="313" text-anchor="middle" font-size="11" fill="currentColor">reverse-step, watchpoints</text>
<path d="M 290 195 H 125 V 270" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#rr-arrow)" />
<path d="M 220 300 H 290" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#rr-arrow)" />
<path d="M 460 300 H 530" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#rr-arrow)" />
</svg>

### Process-Level Record and Replay with rr

`rr` is an open-source record and replay debugger for Linux, originally developed at Mozilla and now maintained as the `rr-debugger` project. It records a process tree, then replays it under GDB with full reverse execution.

#### How rr Works

1. **Interposition via ptrace**: `rr` launches the target under `ptrace` and intercepts every syscall, signal, and traced instruction (such as `rdtsc` and `cpuid`).
2. **Single-core serialization**: All threads are scheduled onto one CPU core. Thread interleavings are decided by `rr` and logged, so a data race becomes a recorded schedule.
3. **Hardware performance counters for progress**: `rr` counts retired conditional branches ("ticks") using the CPU performance monitoring unit. An asynchronous event, such as a signal or preemption, is recorded as a (tick count, register state) pair and re-delivered at that exact position on replay.
4. **Syscall buffering**: A preloaded library (`librrpreload`) with seccomp-bpf filtering handles common syscalls in-process, avoiding a ptrace stop per call. This is the main reason overhead is practical.
5. **Trace storage**: Results of syscalls, memory written by the kernel, mapped file contents (cloned or hard-linked where possible), and scheduling events are written to a trace directory (by default under `~/.local/share/rr`, overridable with `_RR_TRACE_DIR`).
6. **Replay via a GDB server**: `rr replay` re-executes the trace deterministically and exposes a GDB remote stub. Reverse commands are implemented using checkpoints and re-execution forward to a target point.

Behavior and supported hardware vary by `rr` version, kernel version, and CPU generation. Consult the project documentation for the current support matrix.

#### Requirements and Environment Setup

- Linux on a CPU with a usable hardware performance counter implementation. Intel x86-64 is the most mature target. AMD Zen and AArch64 support exists in recent versions but verify against your version's documentation.
- Virtual machines must expose performance counters to the guest. Many cloud instance types do not; behavior varies by provider and hypervisor.
- `kernel.perf_event_paranoid` typically must be 1 or lower for non-root recording:

```bash
sudo sysctl kernel.perf_event_paranoid=1
```

- Build the target with debug symbols (`-g`) and moderate optimization (`-O0` to `-O2`). Fully optimized builds work but are harder to inspect.
- Containers need `ptrace` and unfiltered seccomp, and may need additional permissions for performance counters:

```bash
docker run --cap-add=SYS_PTRACE --security-opt seccomp=unconfined \
    -it my-robot-image bash
```

#### Essential Commands

```bash
# Record a program (arguments follow the program)
rr record ./robot_controller --config params.yaml

# Record using chaos mode to perturb scheduling and expose races
rr record --chaos ./robot_controller

# List processes captured in the most recent trace
rr ps

# Replay the latest trace in GDB (starts a debugging session)
rr replay

# Replay a specific trace directory
rr replay ~/.local/share/rr/robot_controller-3

# Debug a specific process from a multi-process trace
rr replay -p 12345

# Jump to a recorded event number at start
rr replay -g 4021

# Annotate replayed stdout/stderr with [pid event tick] markers
rr replay -M

# Run a GDB command script during replay
rr replay -x analyze.gdb

# Start a GDB server only, for IDEs and remote clients
rr replay -s 50505

# Make a trace self-contained so it can be moved to another machine
rr pack ~/.local/share/rr/robot_controller-3
```

#### Reverse Execution Commands

Inside the GDB session started by `rr replay`:

| Command | Behavior |
| --- | --- |
| `reverse-continue` (`rc`) | Run backward until a breakpoint or watchpoint triggers, or the start of the trace |
| `reverse-step` (`rs`) | Step backward one source line, entering calls |
| `reverse-next` (`rn`) | Step backward one source line, stepping over calls |
| `reverse-stepi` (`rsi`) | Step backward one machine instruction |
| `reverse-finish` | Run backward to the call site of the current function |
| `watch -l <expr>` + `reverse-continue` | Find the last write to a memory location |
| `when` | Print the current event number |
| `when-ticks` | Print the current tick count |
| `when-tid` | Print the current thread's recorded TID |
| `checkpoint` / `restart <n>` | Save and return to a replay position |
| `run <event>` | Restart replay and run to a given event number |

#### Finding a Torn Read in a Control Loop

The following program has a planner thread publishing a target pose and a controller thread reading it without synchronization. The pose lies on the unit circle, so a consistent pair always satisfies $x^2 + y^2 = 1$. A torn read (new `x`, old `y`) violates it.

**Example:**

```cpp
// planner_race.cpp
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <thread>

struct Pose { double x, y, yaw; };

Pose g_target{1.0, 0.0, 0.0};          // shared, unsynchronized (BUG)
std::atomic<bool> g_run{true};

void planner() {
  double a = 0.0;
  while (g_run.load()) {
    a += 0.01;
    g_target.x = std::cos(a);          // two separate stores:
    g_target.y = std::sin(a);          // a reader can observe one without the other
    g_target.yaw = a;
    std::this_thread::sleep_for(std::chrono::milliseconds(1));
  }
}

void controller() {
  for (int i = 0; i < 5000; ++i) {
    Pose p = g_target;                 // torn read possible here
    double r = std::hypot(p.x, p.y);
    if (std::fabs(r - 1.0) > 1e-9) {
      std::fprintf(stderr, "inconsistent pose: r=%.9f at iteration %d\n", r, i);
      std::abort();
    }
    std::this_thread::sleep_for(std::chrono::milliseconds(1));
  }
  g_run = false;
}

int main() {
  std::thread t1(planner), t2(controller);
  t2.join();
  t1.join();
  return 0;
}
```

Build and hunt for the failure with chaos mode:

```bash
g++ -g -O1 -pthread planner_race.cpp -o planner_race

# Loop until a recording captures the failure; rr returns the program's exit status
for i in $(seq 1 100); do
  rr record --chaos ./planner_race 2>/dev/null || { echo "failed on attempt $i"; break; }
done
```

Replay the failing recording and walk backward from the crash:

```text
$ rr replay
(rr) continue
Program received signal SIGABRT, Aborted.
(rr) bt
(rr) frame 5                      # select the controller() frame
(rr) print p
(rr) print g_target
(rr) watch -l g_target.x          # hardware watchpoint on the shared field
(rr) reverse-continue             # run backward to the last write of g_target.x
(rr) bt
(rr) info threads
(rr) when
```

**Output:** (illustrative; addresses, frame numbers, and event numbers will differ)

```text
inconsistent pose: r=0.999950000 at iteration 1873

Program received signal SIGABRT, Aborted.

(rr) print p
$1 = {x = 0.0707372016677029, y = 0.99682..., yaw = 1.5...}

Hardware watchpoint 2: -location g_target.x
Continuing.

Old value = 0.0657...
New value = 0.0707...
planner () at planner_race.cpp:19
19	    g_target.y = std::sin(a);
```

Reverse execution stopped in `planner()` immediately after the `x` store and before the `y` store. That is the torn-read window, and the evidence is deterministic: replaying again produces the identical sequence, so watchpoints and breakpoints can be added freely without disturbing the bug.

The fix is to publish the pose atomically, for example with a mutex, a seqlock, a double-buffered struct swapped through `std::atomic<Pose*>`, or a lock-free triple buffer. Then re-run the chaos loop to confirm the failure no longer appears. Because chaos mode explores scheduling randomly, the absence of a failure after N iterations raises confidence but does not prove the fix [Inference].

#### Chaos Mode

`rr record --chaos` randomizes scheduling decisions (thread priorities, timeslice lengths, and some syscall behaviors) so that rare interleavings happen more often. Typical use:

- Run the failing test repeatedly under `--chaos` until one run fails; keep that trace.
- Keep non-failing traces only while debugging the harness; delete them to save disk space.
- Combine with a fixed CPU binding if needed (`--bind-to-cpu`).

Chaos mode finds scheduling-dependent bugs. It does not help with bugs that depend on external inputs that did not occur in the run.

#### Recording ROS 2 Nodes Under rr

```bash
# Record a single node, then replay its behavior in isolation
ros2 run --prefix 'rr record --chaos' my_pkg planner_node
rr replay
```

In a Python launch file:

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package="my_pkg",
            executable="planner_node",
            name="planner",
            prefix="rr record --chaos",
            parameters=[{"use_sim_time": True}],
        ),
    ])
```

Key point: only processes under `rr` are recorded. Messages arriving from peer nodes that are *not* under `rr` are captured as recorded syscall results (socket reads). On replay, the node behaves exactly as it did, with the rest of the robot "baked in" to the trace. This makes single-node replay possible without bringing up the rest of the system.

**Shared-memory transports are a common blocker.** If the middleware uses shared memory to talk to unrecorded processes, those reads are not captured reliably. Force a socket-based transport while recording:

```bash
# Cyclone DDS: disable shared memory (iceoryx) transport
export CYCLONEDDS_URI='<CycloneDDS><Domain><SharedMemory><Enable>false</Enable></SharedMemory></Domain></CycloneDDS>'

# Fast DDS: restrict built-in transports to UDP (variable available in newer releases)
export FASTDDS_BUILTIN_TRANSPORTS=UDPv4
```

Configuration keys and variable names are version-dependent; confirm against your middleware's documentation.

For Python nodes, `rr` records the CPython interpreter. You debug interpreter C frames in GDB; install the interpreter's debug symbols and GDB Python support to use `py-bt` and related commands.

#### Scripting GDB During Replay

Because a replay is identical every time, addresses, event numbers, and tick counts are stable. This allows reusable analysis scripts:

```gdb
# analyze.gdb : find all writes to a suspect field, backward from the crash
continue
watch -l g_target.x
while 1
  reverse-continue
  if $_siginfo.si_signo == 0
    echo "--- start of trace reached\n"
    loop_break
  end
  bt 3
  when
end
```

Run with `rr replay -x analyze.gdb`. Event numbers printed by `when` can be passed to `rr replay -g` to return to the same moment in later sessions.

#### Limitations in Robotics Environments

- **GPU and accelerator access**: Processes that talk to GPU drivers or accelerators through opaque `ioctl`s and mapped device memory generally cannot be recorded reliably.
- **Hardware device I/O**: Custom character devices, USB class drivers with unusual `ioctl`s, and memory-mapped peripherals may be unsupported. Standard sockets (including SocketCAN), pipes, files, and serial ports are generally handled.
- **Real-time scheduling**: Single-core serialization and tracing overhead can cause a 1 kHz control loop to miss deadlines under `rr`. Failures that depend on real deadlines may not reproduce, and new timing failures may appear.
- **Parallel speedup lost**: Multi-threaded workloads that normally use many cores run serialized while recording.
- **User space only**: Kernel and driver bugs are not replayed.
- **Hardware-specific**: CPU model and VM environment matter. A trace recorded on one machine generally replays only on a machine with a compatible CPU feature set [Inference: cross-machine replay across very different CPU generations may fail].

### Other Time-Travel Debuggers

| Tool | Platform | Approach | Notes |
| --- | --- | --- | --- |
| GDB `record full` | Linux and others | Single-steps and logs every instruction's effects | Very slow and memory-bound; usable for short sections |
| GDB `record btrace` | Linux (Intel BTS/PT) | Hardware branch trace | Control flow only; data values cannot be restored |
| Undo LiveRecorder / UDB | Linux | Commercial process-level recorder with reverse debugging | Aims at multi-threaded and larger workloads; check vendor documentation |
| Pernosco | Linux (uses `rr` traces) | Cloud service indexing a trace for dataflow queries ("where did this value come from") | Traces are uploaded; consider confidentiality of proprietary code and data |
| WinDbg Time Travel Debugging | Windows | Process-level trace with reverse execution | Relevant for ROS or robotics software on Windows |
| QEMU record/replay | Cross-architecture emulation | Records non-deterministic inputs of a virtual machine | Useful for firmware and kernel-level bugs; supports reverse debugging via gdbstub |
| Renode | Embedded emulation | Deterministic simulation of MCU/SoC platforms with execution tracing | Good for firmware CI |

GDB native example (short, targeted regions only):

```text
(gdb) break control_step
(gdb) run
(gdb) record full
(gdb) set record full insn-number-max 500000
(gdb) continue
(gdb) reverse-continue
(gdb) record stop
```

QEMU record/replay sketch for firmware (options vary by QEMU version and machine type; reverse debugging also needs snapshot-capable storage, see QEMU documentation):

```bash
# Record
qemu-system-arm -M <machine> -kernel firmware.elf \
    -icount shift=auto,rr=record,rrfile=replay.bin

# Replay (optionally with GDB attached via -s -S for reverse debugging)
qemu-system-arm -M <machine> -kernel firmware.elf \
    -icount shift=auto,rr=replay,rrfile=replay.bin
```

### Data-Level Record and Replay with ROS 2 Bags

`rosbag2` records messages from ROS 2 topics (and optionally services and actions in newer releases) with timestamps and QoS metadata. Playback republishes the messages. For ROS 1 the equivalent tools are `rosbag record` and `rosbag play --clock`.

#### Recording

```bash
# Specific topics, MCAP storage, custom output name
ros2 bag record -o slip_event_01 --storage mcap /scan /imu/data /wheel_odom /tf /tf_static /cmd_vel

# All topics
ros2 bag record -a -o full_capture

# Compression, size and duration splitting
ros2 bag record -o field_run \
    --compression-mode file --compression-format zstd \
    --max-bag-duration 300 --max-bag-size 4000000000 \
    /scan /imu/data /tf /tf_static

# Topic filtering with regular expressions
ros2 bag record --regex "/camera/.*/compressed" --exclude "/camera/.*/depth.*"

# Inspect the result
ros2 bag info slip_event_01
```

The default storage plugin differs by ROS 2 distribution (SQLite3 in older releases, MCAP in newer ones); specify `--storage` explicitly for reproducibility. Available flags vary by distribution, so check `ros2 bag record --help`.

#### Playback

```bash
# Publish /clock, play at half speed, start paused
ros2 bag play slip_event_01 --clock 100 --rate 0.5 -p

# Loop a segment, skip the first 20 seconds, restrict topics, remap names
ros2 bag play slip_event_01 --loop --start-offset 20 \
    --topics /scan /imu/data --remap /scan:=/scan_replay

# Increase read-ahead for high-bandwidth bags
ros2 bag play field_run --read-ahead-queue-size 2000

# Override QoS when original profiles are incompatible with a new subscriber
ros2 bag play slip_event_01 --qos-profile-overrides-path qos_overrides.yaml
```

Nodes under test must use simulated time:

```bash
ros2 run my_pkg estimator_node --ros-args -p use_sim_time:=true
```

#### Time Handling

Bag playback uses the recorder's receive timestamp (log time) to schedule publication. Header stamps inside messages are preserved unchanged. When `--clock` is used, the player publishes `/clock`, and nodes with `use_sim_time` follow it. For playback at rate $r$, the scheduled replay time of a message with log time $t_{log}$ is:

$$t_{play} = t_{start} + \frac{t_{log} - t_{0}}{r}$$

where $t_0$ is the first message's log time. Rates below 1 slow replay for inspection; rates above 1 accelerate regression runs but can starve slow consumers.

#### Storage Format: MCAP

MCAP is a container format designed for multimodal robotics logs. It stores schemas, channels, and messages in chunks with optional per-chunk compression (for example zstd or lz4) and indexes (message index, chunk index, summary section) so that tools can seek by time or topic without scanning the whole file. It is self-describing, so a file can be read without the original message definitions installed, and it is supported by `rosbag2` and by visualization tools such as Foxglove.

#### Reading Bags Programmatically

Reading a bag directly lets you replay inputs into an algorithm as a plain function call, bypassing middleware non-determinism:

```python
import rosbag2_py
from rclpy.serialization import deserialize_message
from rosidl_runtime_py.utilities import get_message


def read_messages(bag_path, storage_id="mcap", topics=None):
    reader = rosbag2_py.SequentialReader()
    reader.open(
        rosbag2_py.StorageOptions(uri=bag_path, storage_id=storage_id),
        rosbag2_py.ConverterOptions(
            input_serialization_format="cdr",
            output_serialization_format="cdr",
        ),
    )
    if topics:
        reader.set_filter(rosbag2_py.StorageFilter(topics=topics))

    type_map = {t.name: t.type for t in reader.get_all_topics_and_types()}
    while reader.has_next():
        topic, raw, stamp_ns = reader.read_next()
        msg = deserialize_message(raw, get_message(type_map[topic]))
        yield topic, msg, stamp_ns


if __name__ == "__main__":
    for topic, msg, t_ns in read_messages("slip_event_01", topics=["/imu/data"]):
        print(t_ns, topic, msg.angular_velocity.z)
```

Because messages are consumed in a single thread in recorded order, the algorithm sees a repeatable input sequence. This is a *deterministic offline replay*, in contrast to live `ros2 bag play`, where delivery order across topics, executor scheduling, and callback timing can vary between runs.

#### Flight Data Recorder (Snapshot Mode)

For failures that cannot be reproduced on demand, run the recorder as an always-on ring buffer and persist it only when a fault is detected:

```bash
ros2 bag record --snapshot-mode --max-cache-size 500000000 -o blackbox /scan /imu/data /tf /tf_static /diagnostics

# On a fault trigger (service name and type may vary by distribution; verify)
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot
```

A watchdog or health monitor node calls the snapshot service when an anomaly (emergency stop, localization divergence, deadline overrun) occurs, preserving the seconds leading up to the failure.

#### Bandwidth and Storage Sizing

Recording bandwidth is the sum over topics of rate times serialized message size:

$$B = \sum_{i=1}^{N} f_i \cdot s_i$$

Example: an uncompressed 1920×1080 RGB8 camera at 30 Hz:

$$B_{cam} = 30 \times (1920 \times 1080 \times 3) = 186{,}624{,}000 \text{ B/s} \approx 186.6 \text{ MB/s}$$

That is about 11.2 GB per minute and roughly 672 GB per hour before compression. Total volume for duration $T$ with compression ratio $r_c$ is approximately:

$$V = \frac{B \cdot T}{r_c}$$

Practical consequences: record compressed image topics where possible, avoid recording raw point clouds at full rate unless needed, and verify the storage device sustains the write rate. Dropped messages in a recorder are silent failures unless you monitor them.

#### Replay Pitfalls

- **Duplicate publishers**: If real drivers or the original node are still running, they publish alongside the bag, producing conflicting data. Launch only the consumers under test.
- **Missing simulated time**: Without `use_sim_time` on every node, timers and TF lookups run on wall time and mismatch the replayed timestamps.
- **`/tf_static` and latched data**: Static transforms use a transient-local QoS profile. Recorded QoS metadata is reused by the player by default; if you override it, keep durability compatible, or late-joining subscribers will never receive static transforms.
- **Looping and time jumps**: When a looped bag restarts, time jumps backward. Consumers such as TF buffers may clear state; algorithms that assume monotonic time can misbehave.
- **Cross-topic ordering**: Messages recorded close in time can arrive in a different order at a subscriber on replay.
- **Back-pressure**: Rate above 1 or heavy subscribers can cause drops with best-effort QoS.
- **Hidden state**: A node started mid-bag lacks the internal state it had in the original run (filter covariance, map). Start replay from a point early enough to warm up state, or serialize node state at the start of the segment.

### Flight Controller Log Replay

Autopilot stacks have their own record and replay facilities that feed logged sensor data back into estimators:

- **PX4**: ULog files record uORB topics. PX4 documents a system replay feature in which estimator inputs are logged (through a replay-logging parameter, `EKF2_REC_RPL` in recent versions) and then re-injected in a simulation build, allowing estimator changes to be compared against the original flight.
- **ArduPilot**: DataFlash/BIN logs can be processed by the `Replay` tool, which re-runs the EKF on logged inputs when the log was made with replay logging enabled.

Exact parameters, build targets, and commands differ across versions [Unverified]; follow the "replay" sections of the PX4 and ArduPilot developer documentation for your release.

### Designing Software for Deterministic Replay

If you own the software architecture, you can make replay cheap and exact by funneling all non-determinism through narrow interfaces and journaling them.

Principles:

1. **Inject the clock**: Never call `std::chrono::system_clock::now()` inside core logic. Take time from an `IClock`.
2. **Inject entropy**: Seed every PRNG explicitly and log the seed.
3. **Single-threaded deterministic core**: Run state updates on one thread driven by an event queue; do I/O on edge threads that only enqueue events.
4. **Journal at the boundary**: Record what the core *sees* (post-parsing, post-ordering), not what the wire carried.
5. **Version the journal**: Include a schema version and build identifier in the header.
6. **Make output comparable**: Log core outputs (commands, estimates) so replay can be diffed against the original.

**Example:**

```cpp
// replay_boundary.cpp (sketch)
#include <cstdint>
#include <cstdio>
#include <memory>
#include <utility>

struct SensorFrame {
  uint64_t t_ns;
  double gyro[3];
  double accel[3];
};

class ISensor {
 public:
  virtual ~ISensor() = default;
  virtual bool read(SensorFrame& out) = 0;
};

// Wraps a live source and journals exactly what the core receives.
class RecordingSensor : public ISensor {
 public:
  RecordingSensor(std::unique_ptr<ISensor> inner, const char* path)
      : inner_(std::move(inner)), f_(std::fopen(path, "wb")) {}
  ~RecordingSensor() override { if (f_) std::fclose(f_); }
  bool read(SensorFrame& out) override {
    if (!inner_->read(out)) return false;
    std::fwrite(&out, sizeof out, 1, f_);
    return true;
  }
 private:
  std::unique_ptr<ISensor> inner_;
  std::FILE* f_;
};

// Feeds the journal back into the same core.
class ReplaySensor : public ISensor {
 public:
  explicit ReplaySensor(const char* path) : f_(std::fopen(path, "rb")) {}
  ~ReplaySensor() override { if (f_) std::fclose(f_); }
  bool read(SensorFrame& out) override {
    return f_ && std::fread(&out, sizeof out, 1, f_) == 1;
  }
 private:
  std::FILE* f_;
};

// The core takes time from the frames it is given, never from the OS.
class StateEstimator {
 public:
  void step(const SensorFrame& in) {
    // Deterministic update using only 'in' and internal state.
    last_t_ns_ = in.t_ns;
  }
 private:
  uint64_t last_t_ns_ = 0;
};

int main(int argc, char** argv) {
  bool replay = argc > 1;               // any argument selects replay mode
  std::unique_ptr<ISensor> src;
  if (replay) src = std::make_unique<ReplaySensor>("journal.bin");
  // else: src = std::make_unique<RecordingSensor>(make_live_imu(), "journal.bin");

  StateEstimator est;
  SensorFrame frame{};
  while (src && src->read(frame)) est.step(frame);
  return 0;
}
```

Raw `fwrite` of a struct is not portable across compilers, padding rules, or endianness. For journals that must outlive a build, use explicit serialization (Protocol Buffers, FlatBuffers, CDR, or MCAP).

**Floating-point caveat**: Bit-exact reproduction of numerical results across different CPUs, compilers, optimization flags, or math library versions is not guaranteed. Replay on the same binary and machine is exact; cross-platform comparisons should use tolerances.

### Regression Tests from Recorded Data

Turn a captured failure into a permanent test: select the shortest bag segment that triggers the bug, check it into artifact storage (not Git, if large), and assert on outputs.

**Example:**

```python
# test_estimator_regression.py
import numpy as np
import pytest

from my_pkg.estimator import Estimator          # pure-Python/C++-binding core
from replay_utils import read_messages          # the reader shown earlier


@pytest.mark.parametrize("bag", ["bags/wheel_slip_01", "bags/imu_dropout_02"])
def test_no_divergence(bag):
    est = Estimator(seed=0)
    positions = []
    for topic, msg, t_ns in read_messages(bag, topics=["/imu/data", "/wheel_odom"]):
        est.process(topic, msg, t_ns)
        positions.append(est.position())
    positions = np.asarray(positions)

    assert np.all(np.isfinite(positions)), "estimate contains NaN or inf"
    assert np.max(np.linalg.norm(np.diff(positions, axis=0), axis=1)) < 0.5, \
        "position jumped more than 0.5 m between consecutive updates"


def test_matches_golden():
    est = Estimator(seed=0)
    for topic, msg, t_ns in read_messages("bags/straight_line"):
        est.process(topic, msg, t_ns)
    golden = np.load("golden/straight_line_final_pose.npy")
    np.testing.assert_allclose(est.pose(), golden, rtol=1e-6, atol=1e-9)
```

### Debugging Workflow

```mermaid
flowchart TD
    A["Failure observed on robot or CI"] --> B{"Reproducible on demand?"}
    B -- Yes --> C["Record under rr or journal inputs"]
    B -- No --> D["Always-on flight recorder: ring-buffer bag or log"]
    D --> E["Trigger snapshot on fault"]
    E --> F["Offline replay with simulated clock"]
    F --> G{"Reproduced in replay?"}
    G -- Yes --> H["Bisect over time and add probes"]
    G -- No --> I["Loop rr chaos recording of the suspect node"]
    C --> J["rr replay: breakpoints and watchpoints"]
    I --> J
    J --> K["reverse-continue to last writer"]
    K --> L["Root cause identified"]
    H --> L
    L --> M["Fix and write regression test from trace or bag"]
```

Decision guide:

- **Crash, memory corruption, deadlock, data race** → process-level recorder (`rr`).
- **Wrong algorithm output on specific sensor data** → bag replay with deterministic offline reader.
- **Rare field failure** → flight recorder, then offline replay.
- **Firmware behavior** → emulator record/replay or logged ULog/DataFlash replay.
- **Cross-node integration issue** → bag replay of all inputs plus `rr` on the suspect node.

### CI Integration

Flaky tests are ideal targets: record every run under chaos mode and keep a trace only when a run fails.

```bash
#!/usr/bin/env bash
# flaky_hunt.sh : repeat a test under rr until it fails, then package the trace
set -u
export _RR_TRACE_DIR="${PWD}/rr-traces"
mkdir -p "${_RR_TRACE_DIR}"

for i in $(seq 1 "${ITERATIONS:-200}"); do
  if rr record --chaos ./build/test_motion_planner \
        --gtest_filter='Planner.*' > "run_${i}.log" 2>&1; then
    # Passing run: discard its trace to save disk space
    rm -rf "$(readlink -f "${_RR_TRACE_DIR}/latest-trace")"
  else
    echo "Failure on iteration ${i}"
    LATEST="$(readlink -f "${_RR_TRACE_DIR}/latest-trace")"
    rr pack "${LATEST}"
    tar czf failure-trace.tgz -C "$(dirname "${LATEST}")" "$(basename "${LATEST}")"
    exit 1
  fi
done
echo "No failure in ${ITERATIONS:-200} iterations (this does not prove absence of the bug)"
```

Publish `failure-trace.tgz` and the failing `run_N.log` as CI artifacts. A developer downloads the trace, extracts it under their trace directory, and runs `rr replay`. The CI runner must support performance counters (self-hosted bare-metal or suitable VM instances); behavior varies by provider.

### Comparison and Selection

| Criterion | rr | GDB `record full` | Undo / Pernosco | ROS 2 bag replay | Custom input journal |
| --- | --- | --- | --- | --- | --- |
| Reverse step/watch | Yes | Yes (slow) | Yes | No | No (re-run forward) |
| Reproduces races | Yes (recorded schedule) | Limited | Yes | No | Only if the core is deterministic |
| Works across processes | Yes (process tree) | No | Yes | Yes (topic level) | By design |
| Handles GPU/hardware I/O | Poor | Poor | Poor | Yes (records outputs of devices) | Yes (at boundary) |
| Overhead | Moderate (workload-dependent) | Very high | Vendor-dependent | Disk bandwidth | Low |
| Needs code changes | No | No | No | No | Yes |
| Portability of artifact | Same CPU family (with `rr pack`) | Session only | Vendor-defined | Highly portable | Portable if serialized properly |

### Common Pitfalls

- **Assuming bag replay equals reproduction**: Bag replay re-executes software against recorded inputs. Scheduling, DDS delivery order, and callback timing may differ, so a race may not recur.
- **Recording a system the recorder cannot see**: Shared memory to unrecorded peers, GPU buffers, and mmap'd devices silently lose information or abort the recording.
- **Debug builds hide the bug**: Optimization changes timing and memory layout. Prefer to record the same build that fails.
- **Chaos-loop false confidence**: Passing N chaos runs does not prove a race is fixed.
- **Missing symbols**: Traces are only as useful as the debug info available at replay time. Keep unstripped binaries (or separate debug files) matched to each trace's build ID.
- **Trace disk usage**: Long recordings of busy processes grow quickly; prune passing traces and use `rr pack` only on traces worth keeping.
- **Privacy and confidentiality**: Traces and bags contain camera frames, location, credentials, and proprietary code. Treat them as sensitive data and review before sharing with vendors or cloud services.
- **Clock drift between machines**: Multi-robot logs recorded on different hosts need time synchronization metadata, or merged replay will misorder events.

### Best Practices Checklist

- Build with `-g` and keep symbols archived per build ID.
- Always set `use_sim_time` for all nodes during bag replay, and publish `/clock`.
- Record `/tf_static` and other latched topics with their QoS metadata intact.
- Run an always-on snapshot recorder in the field, with a watchdog-triggered dump.
- Seed all PRNGs explicitly and log the seed at startup.
- Route time, randomness, and external I/O through injectable interfaces.
- Disable shared-memory middleware transports when recording under `rr`.
- Store reduced, minimal bags for regression tests; keep full captures in artifact storage.
- Prefer `rr` for crashes and races, and bag replay for algorithmic issues; use both when a failure spans nodes.
- Version bag metadata with software version, git commit, parameter files, and host information.
- Verify supported CPU and kernel before relying on `rr` in a fleet environment.

**Key Points**

- Record and replay converts an unreproducible failure into a reproducible artifact by capturing non-deterministic inputs $I_t$ so that $S_{t+1} = f(S_t, I_t)$ can be re-executed exactly.
- Process-level tools such as `rr` provide exact replay and reverse execution of user-space code, including recorded thread schedules, and are the strongest tool for races and memory corruption.
- Data-level tools such as `rosbag2` provide portable scenario replay but not exact reproduction of internal scheduling.
- Hardware, GPU, and shared-memory interactions are the main limits of process-level recording in robotics.
- Designing software with injectable clocks, seeded randomness, and a single-threaded core with a journaled boundary makes replay cheap and exact.
- Flight-data-recorder bags and CI chaos loops turn rare failures into artifacts that can be analyzed offline.

**Conclusion**

Record and replay debugging shifts the debugging problem from "make the failure happen again" to "analyze the failure that already happened." For robotics, the practical approach is layered: always-on message logging for field failures, deterministic offline replay for algorithm development, and process-level time-travel debugging for concurrency and memory bugs. Teams that design for replay (injectable time, seeded randomness, narrow I/O boundaries) and automate trace capture in CI resolve intermittent failures faster and convert each one into a permanent regression test. Tool behavior, supported hardware, and command-line options vary by version and platform, so validate them against your environment.

**Related Topics**

- Reverse debugging with GDB scripting and Python extensions
- Deterministic simulation testing and discrete-event simulators for robotics
- Hardware-in-the-loop and software-in-the-loop replay harnesses
- Data race detection with ThreadSanitizer and Helgrind
- Tracing with LTTng and `ros2_tracing` for latency analysis
- Real-time performance analysis (`perf`, `ftrace`, `cyclictest`)
- MCAP format internals and Foxglove-based log visualization
- Executor scheduling and determinism in ROS 2
- Fuzzing and property-based testing using recorded corpora
- Core dumps and post-mortem debugging of robot software
- Event sourcing and log-structured state management in control systems