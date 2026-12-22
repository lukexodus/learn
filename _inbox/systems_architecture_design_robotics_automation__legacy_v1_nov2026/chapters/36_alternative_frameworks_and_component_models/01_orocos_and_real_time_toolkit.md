## Orocos and Real Time Toolkit


### Scope and Motivation

**Orocos** (Open Robot Control Software) is a family of C++ libraries for building real-time robot and machine controllers. Its core is the **Real-Time Toolkit (RTT)**, a component framework designed so that a control loop can run at a fixed rate on a real-time operating system with bounded latency. A **component** here is a unit of deployment with a declared interface (data ports, operations, properties) and its own execution context. A **real-time** system is one where correctness depends on meeting deadlines as well as on producing correct values. A **hard** deadline miss is a failure, and a **soft** deadline miss degrades quality.

General-purpose middleware optimizes for flexibility and discovery. RTT optimizes for **determinism**:

- Inter-component data flow uses **lock-free** buffers, with explicit, user-chosen semantics (latest value versus FIFO).
- Memory can be pre-allocated and served from a real-time allocator (TLSF, Two-Level Segregated Fit, an O(1) allocator).
- Each component has a defined **state machine**, a defined set of **hooks**, and a defined **thread of execution**.
- An **OS abstraction layer** lets the same component code run on Linux (with or without PREEMPT_RT), Xenomai, RTAI, macOS, and Windows.
- Components are wired together at **deployment time** by a deployer (scripts, XML, or Lua), not hard-coded.

**Key Points**

- An RTT component is a **`TaskContext`**: a state machine with ports, properties, attributes, operations, and services, executed by an **`ExecutionEngine`** inside an **`Activity`** (a thread or a caller-driven context).
- **Ports** carry data and are connected through explicit **connection policies** (`DATA`, `BUFFER`, `CIRCULAR_BUFFER`, with `LOCK_FREE`, `LOCKED`, or `UNSYNC` synchronization). **Operations** are synchronous or asynchronous calls whose execution thread is chosen by the callee (`OwnThread`) or the caller (`ClientThread`).
- Real-time quality is a **system property**. It comes from RTT mechanisms plus kernel configuration, memory locking, CPU isolation, priority assignment, and schedulability analysis.
- RTT 2.x is the line in current use. RTT 1.x (with "commands" and "events") is obsolete. Project activity, supported distributions, and ROS 2 integration status vary, so verify the maintenance state of each package before adopting it [Unverified].
- Behavior of hooks, scheduling, and transports varies by RTT version and by `OROCOS_TARGET`. Validate on the target platform.

### Ecosystem Overview

| Project | Role |
| --- | --- |
| **RTT** (Real-Time Toolkit) | Component model, ports, operations, properties, activities, lock-free data structures, OS abstraction, type system |
| **OCL** (Orocos Component Library) | Ready-made components and tools: **Deployer**, **TaskBrowser** (interactive shell), reporting, timer, logging, Lua integration |
| **KDL** (Kinematics and Dynamics Library) | Kinematic chains, forward/inverse kinematics, Jacobians, rigid-body dynamics, frame math |
| **BFL** (Bayesian Filtering Library) | Kalman, particle, and other Bayesian filters |
| **orogen / Rock** | Component generator (from a Ruby DSL) and robotics framework (DFKI) built on RTT |
| **rtt_ros_integration** | Bridges RTT ports and services to ROS 1 topics and services; ROS 2 integration may exist in separate repositories [Unverified] |
| **rFSM / rttlua** | Lua bindings for RTT and a Lua-based hierarchical state machine framework (rFSM) |

The toolkit distribution is commonly packaged as the **Orocos Toolchain** (RTT, OCL, typelib-based type tools, and supporting libraries). The RTT library is licensed under GPL with a linking exception, and KDL under LGPL [Unverified: confirm license terms for the versions in use].

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" font-family="sans-serif">
<title>Orocos Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">Orocos Layered Architecture (svg_diagram)</text>
<rect x="30" y="50" width="640" height="60" rx="6" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="350" y="75" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Application components (TaskContext subclasses)</text>
<text x="350" y="96" text-anchor="middle" font-size="11" fill="#111111">Drivers, controllers, planners, supervisors, state machines</text>
<rect x="30" y="120" width="640" height="60" rx="6" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="350" y="145" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">OCL: Deployer, TaskBrowser, Reporting, Timer, Lua</text>
<text x="350" y="166" text-anchor="middle" font-size="11" fill="#111111">Loading, configuring, wiring, scripting, inspection</text>
<rect x="30" y="190" width="640" height="90" rx="6" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="350" y="214" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">RTT core</text>
<text x="350" y="236" text-anchor="middle" font-size="11" fill="#111111">TaskContext, Ports, Operations, Properties, Services, ExecutionEngine</text>
<text x="350" y="256" text-anchor="middle" font-size="11" fill="#111111">Activities, lock-free buffers and data objects, Typekits, TLSF allocator</text>
<rect x="30" y="290" width="640" height="50" rx="6" fill="#f3e8fb" stroke="#7a3fa0" stroke-width="2" />
<text x="350" y="312" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Transports</text>
<text x="350" y="330" text-anchor="middle" font-size="11" fill="#111111">In-process (lock-free), POSIX MQueue, CORBA, ROS</text>
<rect x="30" y="350" width="640" height="45" rx="6" fill="#e8e8f8" stroke="#5a5aa6" stroke-width="2" />
<text x="350" y="370" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">OS abstraction (OROCOS_TARGET)</text>
<text x="350" y="387" text-anchor="middle" font-size="11" fill="#111111">gnulinux, xenomai, lxrt, macosx, win32</text>
<rect x="30" y="403" width="640" height="35" rx="6" fill="#f2f2f2" stroke="#777777" stroke-width="2" />
<text x="350" y="426" text-anchor="middle" font-size="12" fill="#111111">Kernel and hardware (PREEMPT_RT, Xenomai, RTAI, CPUs, I/O)</text>
<rect x="700" y="120" width="170" height="60" rx="6" fill="#fde8e8" stroke="#b03a3a" stroke-width="2" />
<text x="785" y="146" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">KDL / BFL</text>
<text x="785" y="166" text-anchor="middle" font-size="11" fill="#111111">Math libraries</text>
<rect x="700" y="190" width="170" height="60" rx="6" fill="#fde8e8" stroke="#b03a3a" stroke-width="2" />
<text x="785" y="216" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">orogen / Rock</text>
<text x="785" y="236" text-anchor="middle" font-size="11" fill="#111111">Component generation</text>
<rect x="700" y="260" width="170" height="60" rx="6" fill="#fde8e8" stroke="#b03a3a" stroke-width="2" />
<text x="785" y="286" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">ROS integration</text>
<text x="785" y="306" text-anchor="middle" font-size="11" fill="#111111">Topic and service bridges</text>
</svg>

### The Component Model: TaskContext

#### Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" font-family="sans-serif">
<title>TaskContext Anatomy (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#111111">TaskContext Anatomy (svg_diagram)</text>
<rect x="260" y="60" width="380" height="290" rx="10" fill="#e8f1ff" stroke="#3b6fb6" stroke-width="2" />
<text x="450" y="85" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">TaskContext</text>
<rect x="290" y="100" width="320" height="50" rx="5" fill="#ffffff" stroke="#3b6fb6" />
<text x="450" y="121" text-anchor="middle" font-size="12" fill="#111111">Properties (configuration) and Attributes (state)</text>
<text x="450" y="140" text-anchor="middle" font-size="11" fill="#111111">read at configure time, marshalled to XML</text>
<rect x="290" y="160" width="320" height="90" rx="5" fill="#cfe0fa" stroke="#3b6fb6" />
<text x="450" y="182" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">ExecutionEngine in Activity thread</text>
<text x="450" y="202" text-anchor="middle" font-size="11" fill="#111111">configureHook / startHook / updateHook</text>
<text x="450" y="220" text-anchor="middle" font-size="11" fill="#111111">stopHook / cleanupHook / errorHook</text>
<text x="450" y="238" text-anchor="middle" font-size="11" fill="#111111">runs operations, port events, state changes</text>
<rect x="290" y="262" width="320" height="70" rx="5" fill="#ffffff" stroke="#3b6fb6" />
<text x="450" y="284" text-anchor="middle" font-size="12" fill="#111111">Operations and Services</text>
<text x="450" y="304" text-anchor="middle" font-size="11" fill="#111111">OwnThread or ClientThread, call() or send()</text>
<text x="450" y="321" text-anchor="middle" font-size="11" fill="#111111">grouped into named, loadable services</text>
<rect x="30" y="110" width="150" height="50" rx="5" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="105" y="132" text-anchor="middle" font-size="12" fill="#111111">InputPort cmd_in</text>
<text x="105" y="149" text-anchor="middle" font-size="11" fill="#111111">(event port)</text>
<rect x="30" y="190" width="150" height="50" rx="5" fill="#e6f6e9" stroke="#2e8b57" stroke-width="2" />
<text x="105" y="212" text-anchor="middle" font-size="12" fill="#111111">InputPort state_in</text>
<text x="105" y="229" text-anchor="middle" font-size="11" fill="#111111">(polled)</text>
<rect x="720" y="150" width="150" height="50" rx="5" fill="#fff4e0" stroke="#c27c0e" stroke-width="2" />
<text x="795" y="172" text-anchor="middle" font-size="12" fill="#111111">OutputPort cmd_out</text>
<text x="795" y="189" text-anchor="middle" font-size="11" fill="#111111">(1 to N connections)</text>
<line x1="180" y1="135" x2="258" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arrTC)" />
<line x1="180" y1="215" x2="258" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#arrTC)" />
<line x1="642" y1="190" x2="718" y2="178" stroke="#333333" stroke-width="2" marker-end="url(#arrTC)" />
<text x="450" y="378" text-anchor="middle" font-size="12" fill="#111111">Data flows through ports, requests through operations, configuration through properties</text>
</svg>

| Interface Element | Purpose | Typical Use | ROS 2 Analogue |
| --- | --- | --- | --- |
| **`InputPort<T>` / `OutputPort<T>`** | Typed, many-to-many data flow with connection policies | Sensor samples, setpoints, commands | Topics |
| **Event port** (`addEventPort`) | Input port whose new data triggers `updateHook()` | Event-driven processing | Subscription callback |
| **`Property<T>`** | Named, documented configuration value, loadable from XML | Gains, limits, device names | Parameters |
| **`Attribute<T>`** | Named run-time value, scriptable but not persisted | Counters, diagnostics | Internal state, diagnostics |
| **Operation** | Callable function exposed to peers and scripts | `reset()`, `setLimit()`, `homeAxis()` | Services |
| **Service** | Named, loadable group of operations, ports, and properties | Plugin-style functionality (for example scripting, marshalling) | Service groups, plugins |
| **Peer** | Named reference to another `TaskContext` | Supervisor reaching its workers | Node handles |

#### Lifecycle State Machine

Every `TaskContext` runs a built-in state machine, so deployment and supervision code can treat all components uniformly. A **hook** is a virtual method the framework calls at a defined point of the lifecycle.

```mermaid
stateDiagram-v2
    [*] --> PreOperational: constructed with PreOperational
    [*] --> Stopped: constructed with Stopped
    PreOperational --> Stopped: configure() returns true
    Stopped --> Running: start() returns true
    Running --> Stopped: stop()
    Stopped --> PreOperational: cleanup()
    Running --> RunTimeError: error() called by component
    RunTimeError --> Running: recover()
    Running --> Exception: unhandled exception in a hook
    Stopped --> Exception: unhandled exception in a hook
    Exception --> Stopped: recover(), if the component allows it
    Running --> FatalError: fatal() called by component
    FatalError --> [*]
```

| Hook | Called When | Return | Guidance |
| --- | --- | --- | --- |
| `configureHook()` | `configure()` from `PreOperational` | `bool` (false keeps `PreOperational`) | Validate properties, allocate and size all buffers, open devices, call `setDataSample()` on output ports |
| `startHook()` | `start()` from `Stopped` | `bool` (false stays `Stopped`) | Check that required inputs are connected, reset controller state |
| `updateHook()` | Each period (periodic) or each trigger (event-driven) while `Running` | `void` | The real-time loop body: bounded time, no allocation, no blocking I/O |
| `stopHook()` | `stop()` | `void` | Drive outputs to a safe state (for example zero velocity) |
| `cleanupHook()` | `cleanup()` | `void` | Release resources acquired in `configureHook()` |
| `errorHook()` | While in `RunTimeError` | `void` | Run reduced or degraded behavior until `recover()` |
| `exceptionHook()` | After an unhandled exception | `void` | Last-chance safe shutdown of outputs |

The exact set of recoverable transitions out of `Exception` and `FatalError` differs between versions [Unverified]. Design components so that `stopHook()` always leaves outputs safe, regardless of which path led there.

### Execution Model

The **`ExecutionEngine`** belongs to a `TaskContext` and serializes everything that touches component state: hook calls, `OwnThread` operations, port-triggered updates, and state-machine transitions. An **`Activity`** supplies the thread of execution (or the calling context) for that engine. Because all of this runs in one context, a component's internal state normally needs no locks.

| Activity Type | Triggered By | Runs In | Typical Use |
| --- | --- | --- | --- |
| **`Activity` (period > 0)** | Real-time timer | Dedicated thread with chosen scheduler, priority, and CPU affinity | Fixed-rate control loops |
| **`Activity` (period = 0)** | Event ports, operation calls, `trigger()` | Dedicated thread | Event-driven filters, protocol handlers |
| **`SequentialActivity`** | Direct invocation | Caller's thread | Lightweight helpers executed inline |
| **`SlaveActivity`** | Master's `step()` or `execute()` | The master activity's thread | Several components executed in a fixed order within one thread |
| **`FileDescriptorActivity`** | Readiness of a file descriptor | Dedicated thread | Sockets, character devices, fieldbus drivers |

Choose the number of threads deliberately. Each thread adds scheduling, context-switch, and synchronization cost, and each cross-thread data flow is an opportunity for latency and jitter. A common design is **one high-priority periodic thread per control rate**, with several `SlaveActivity` components executing in a deterministic order inside it.

```mermaid
flowchart TD
    A["New component"] --> B{"Needs a fixed rate?"}
    B -->|"Yes"| C{"Hard deadline or tight jitter?"}
    C -->|"Yes"| D["Periodic Activity: ORO_SCHED_RT, high priority, pinned CPU"]
    C -->|"No"| E["Periodic Activity: ORO_SCHED_OTHER"]
    B -->|"No"| F{"Driven by data arrival?"}
    F -->|"Yes"| G["Non-periodic Activity with event ports"]
    F -->|"No"| H{"Waits on a device or socket?"}
    H -->|"Yes"| I["FileDescriptorActivity"]
    H -->|"No"| J["SequentialActivity or SlaveActivity under a master"]
    D --> K{"Must run in strict order with other components?"}
    K -->|"Yes"| L["Make it a SlaveActivity of one master thread"]
    K -->|"No"| M["Keep its own thread"]
```

### Data Flow: Ports and Connection Policies

A **connection policy** (`ConnPolicy`) is chosen per connection, not per port. This makes semantics explicit at wiring time.

| Policy Field | Values | Meaning |
| --- | --- | --- |
| `type` | `DATA` | A single slot holding the latest value. Writers overwrite. Readers always see the newest sample. |
|  | `BUFFER` | A bounded FIFO. When full, **new** samples are rejected. |
|  | `CIRCULAR_BUFFER` | A bounded FIFO. When full, the **oldest** sample is overwritten. |
| `lock_policy` | `LOCK_FREE` | Wait-free or lock-free implementation (the usual real-time choice). |
|  | `LOCKED` | Mutex-protected. Simple, but a priority-inversion risk if the mutex lacks priority inheritance. |
|  | `UNSYNC` | No synchronization. Only valid when reader and writer run in the same thread. |
| `size` | integer | Capacity for buffer types. |
| `pull` | boolean | For remote connections, whether the reader pulls data instead of the writer pushing. |
| `transport` | integer ID | Selects a transport plugin (0 means local). |

**Read semantics.** `InputPort<T>::read(sample)` returns a `FlowStatus`:

| Status | Meaning |
| --- | --- |
| `NewData` | A sample not yet read was delivered. |
| `OldData` | No new sample, and the previously read sample was returned again. |
| `NoData` | The connection has never delivered a sample. |

**Choosing a policy:**

- **State and setpoint streams** where only the newest value matters (joint positions, velocity commands): `DATA` with `LOCK_FREE`.
- **Event or command streams** where every item must be processed (trajectory points, discrete commands): `BUFFER`, sized for the worst-case burst.
- **Telemetry** where recent history is more valuable than old history: `CIRCULAR_BUFFER`.

Pre-allocation matters. Calling `setDataSample(sample)` on an `OutputPort` before connections are made lets RTT size buffers for dynamically sized types (such as `std::vector<double>`) up front, so later `write()` calls do not allocate.

### Operations and Services

An **operation** is a function that a component publishes by name. The **execution policy** decides which thread runs it:

| Policy | Runs In | Consequence |
| --- | --- | --- |
| `RTT::OwnThread` | The callee's activity thread (via its `ExecutionEngine`) | Serialized with `updateHook()`, so no locking is needed on component state. The caller of `call()` blocks until the callee's engine processes the request, which the callee's period and priority bound. |
| `RTT::ClientThread` | The caller's thread | Immediate, but the operation body must be thread-safe. |

A caller can use **`call()`** (blocking, returns the result) or **`send()`** (returns a `SendHandle` immediately, and the result is retrieved later with `collect()`).

```mermaid
sequenceDiagram
    participant S as Supervisor (non real-time)
    participant E as Callee ExecutionEngine
    participant H as Callee updateHook
    S->>E: send(setLimit, 0.5)
    Note over S: returns SendHandle immediately
    E->>H: updateHook() at next period
    E->>E: execute queued OwnThread operation
    Note over E: serialized with the hook, no data race
    S->>E: collect()
    E-->>S: result true
```

**Real-time guidance:** a real-time component should not `call()` an `OwnThread` operation on a slower peer from inside its own `updateHook()`, because the call can block for as long as the peer takes to respond. Use `send()`, or move non-real-time interaction to a supervisor thread.

### Real-Time Engineering Mechanisms

#### Memory

- **TLSF allocator.** RTT can serve its internal allocations from a pre-sized TLSF pool, which gives constant-time allocation and bounded fragmentation. This helps, but the strongest rule is still to **allocate everything in `configureHook()`** and keep the control loop allocation-free.
- **Memory locking.** A page fault in a control loop adds unbounded latency. Production deployments lock memory with `mlockall(MCL_CURRENT | MCL_FUTURE)` and pre-fault stacks. Whether the deployer already does this depends on target and version, so verify instead of assuming [Unverified].
- **Container reuse.** `std::vector::assign` or `resize` to a size not larger than existing capacity does not allocate. Growing past capacity does.

#### Synchronization

- Component state is protected by the single-threaded `ExecutionEngine` model. Locks appear only at the edges (`ClientThread` operations, `LOCKED` connections, shared libraries).
- Lock-free structures in RTT include atomic queues (multi-writer or multi-reader variants), lock-free data objects, and thread-safe memory pools.
- Where a mutex is unavoidable in a real-time path, use a **priority-inheritance** mutex so a low-priority holder is boosted while a high-priority task waits. This avoids unbounded **priority inversion**, which occurs when a medium-priority task preempts a low-priority lock holder while a high-priority task waits on that lock.

#### Time

Periodic activities should sleep until an **absolute** wake-up time ($t_{k+1}=t_k+T$) instead of sleeping for a relative duration, so execution time and scheduling delay do not accumulate as drift. RTT's real-time timer on the `gnulinux` target is built on POSIX high-resolution clocks. Use a monotonic clock for deadline measurement.

#### OS Targets

`OROCOS_TARGET` selects the OS abstraction at build and run time.

| Target | Underlying System | Notes |
| --- | --- | --- |
| `gnulinux` | POSIX Linux, optionally with the PREEMPT_RT patch set (a kernel configuration that makes most kernel code preemptible, giving bounded latencies on the order of tens of microseconds on suitable hardware [Inference]) | Most common choice today |
| `xenomai` | Xenomai co-kernel or native real-time API | Lower worst-case latency on supported hardware; support for current Xenomai generations varies [Unverified] |
| `lxrt` | RTAI LXRT | Legacy |
| `macosx`, `win32` | Desktop OSes | Development and simulation only, no hard real-time guarantee |

### Quantitative Foundations

#### Utilization and Schedulability

For $n$ independent periodic tasks with worst-case execution time $C_i$ and period $T_i$ under **rate-monotonic** priority assignment (shorter period gets higher priority), total utilization is:

$$U=\sum_{i=1}^{n}\frac{C_i}{T_i}$$

A sufficient (not necessary) schedulability condition is the Liu and Layland bound:

$$U\le n\left(2^{1/n}-1\right)$$

For large $n$ the bound approaches $\ln 2\approx 0.693$.

**Worked example.** Three tasks with $(C,T)$ of $(0.2,1)$, $(1,5)$, and $(3,20)$ milliseconds:

$$U=0.2+0.2+0.15=0.55\le 3\left(2^{1/3}-1\right)\approx 0.78$$

so the set is schedulable.

#### Response-Time Analysis

The exact worst-case response time $R_i$ of task $i$, with blocking time $B_i$ and the set $hp(i)$ of higher-priority tasks, is the smallest fixed point of:

$$R_i=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i}{T_j}\right\rceil C_j$$

Iterate from $R_i^{(0)}=C_i$ until $R_i^{(k+1)}=R_i^{(k)}$. For the third task above ($B_3=0$): $R^{(0)}=3$, then $R^{(1)}=3+\lceil 3/1\rceil(0.2)+\lceil 3/5\rceil(1)=4.6$, then $R^{(2)}=3+\lceil 4.6/1\rceil(0.2)+\lceil 4.6/5\rceil(1)=5.0$, then $R^{(3)}=5.0$. So $R_3=5\ \text{ms}\le T_3=20\ \text{ms}$. The deadline is met with margin.

#### Jitter

Define activation jitter for a periodic task with ideal release times $kT$ as:

$$J=\max_k\left|\left(t_k-t_0\right)-kT\right|$$

Report **maximum** and **high percentiles** (for example p99.9), because hard real-time behavior is governed by the tail, not the mean.

#### Buffer Sizing for Loss-Free FIFO Connections

For a `BUFFER` connection with producer rate $f_p$, consumer period $T_c$, and consumer activation jitter $J_c$, the consumer can fall behind by up to $T_c+J_c$ between drains, so the capacity must satisfy:

$$N\ge\left\lceil f_p\,(T_c+J_c)\right\rceil+1$$

The extra slot is a margin. Producers that emit bursts need $N$ sized for the burst, not the mean rate.

#### End-to-End Latency in a Sampled Chain

For a producer (period $T_p$, response time $R_p$) feeding a periodic consumer (period $T_c$, response time $R_c$) through a non-event-triggered port, the worst-case delay from sensing to actuation is bounded by:

$$L_{\max}\le R_p+T_c+R_c$$

The $T_c$ term is the sampling delay: data may arrive just after the consumer last read. Making the consumer **event-triggered** (an event port) removes that term at the cost of a variable activation rate.

### Example: Implementing a Component

This component saturates a joint-velocity command. It is event-driven (triggered by data arrival), uses no allocation in `updateHook()`, and drives its output to a safe value on stop.

```cpp
// src/joint_limiter.cpp
#include <rtt/RTT.hpp>
#include <rtt/Component.hpp>

#include <algorithm>
#include <cmath>
#include <string>
#include <vector>

class JointLimiter : public RTT::TaskContext
{
public:
  explicit JointLimiter(const std::string & name)
  : RTT::TaskContext(name, RTT::TaskContext::PreOperational),
    num_joints_(6), max_velocity_(1.0), saturation_count_(0)
  {
    addEventPort("cmd_in", cmd_in_)
      .doc("Raw joint velocity command [rad/s]; new data triggers updateHook()");
    addPort("cmd_out", cmd_out_)
      .doc("Saturated joint velocity command [rad/s]");

    addProperty("num_joints", num_joints_)
      .doc("Number of joints; read at configure time");
    addProperty("max_velocity", max_velocity_)
      .doc("Symmetric velocity limit per joint [rad/s]");
    addAttribute("saturation_count", saturation_count_);

    addOperation("resetCounters", &JointLimiter::resetCounters, this, RTT::OwnThread)
      .doc("Reset saturation statistics");
    addOperation("setLimit", &JointLimiter::setLimit, this, RTT::OwnThread)
      .doc("Change the velocity limit at run time")
      .arg("limit", "New limit [rad/s], must be positive and finite");
  }

  bool configureHook() override
  {
    if (num_joints_ == 0 || !(max_velocity_ > 0.0) || !std::isfinite(max_velocity_)) {
      RTT::log(RTT::Error) << "JointLimiter: invalid configuration" << RTT::endlog();
      return false;                       // stays PreOperational
    }
    in_.assign(num_joints_, 0.0);         // all allocation happens here
    out_.assign(num_joints_, 0.0);
    cmd_out_.setDataSample(out_);         // lets connections pre-size their buffers
    return true;
  }

  bool startHook() override
  {
    saturation_count_ = 0;
    return true;
  }

  void updateHook() override
  {
    // Drain every pending sample so a BUFFER connection cannot back up.
    while (cmd_in_.read(in_) == RTT::NewData) {
      if (in_.size() != out_.size()) {
        error();                          // enter RunTimeError instead of logging in the RT path
        return;
      }
      bool saturated = false;
      for (std::size_t i = 0; i < in_.size(); ++i) {
        const double v = std::isfinite(in_[i]) ? in_[i] : 0.0;   // reject NaN/Inf
        out_[i] = std::clamp(v, -max_velocity_, max_velocity_);
        saturated = saturated || (out_[i] != v);
      }
      if (saturated) {++saturation_count_;}
      cmd_out_.write(out_);
    }
  }

  void stopHook() override
  {
    std::fill(out_.begin(), out_.end(), 0.0);
    cmd_out_.write(out_);                 // leave the output in a safe state
  }

private:
  void resetCounters() { saturation_count_ = 0; }

  bool setLimit(double limit)
  {
    if (!(limit > 0.0) || !std::isfinite(limit)) {return false;}
    max_velocity_ = limit;                // safe: OwnThread serializes with updateHook()
    return true;
  }

  RTT::InputPort<std::vector<double>> cmd_in_;
  RTT::OutputPort<std::vector<double>> cmd_out_;
  std::vector<double> in_, out_;
  unsigned int num_joints_;
  double max_velocity_;
  unsigned int saturation_count_;
};

ORO_CREATE_COMPONENT(JointLimiter)
```

**Design notes**

- **Property versus operation.** A property written from another thread while the component is `Running` races with `updateHook()`. Change run-time values through an `OwnThread` operation, as `setLimit` does. Treat properties as configure-time values.
- **Error handling.** Calling `error()` moves the component to `RunTimeError`, which a supervisor can observe and handle. This is preferable to logging from a hard real-time loop, because the standard RTT logger may allocate or take locks [Unverified for the specific real-time log level in each version].
- **Standard library.** `std::clamp` requires C++17. Use `std::min` and `std::max` on older standards.

#### Measuring Execution Time Inside a Hook

```cpp
void updateHook() override
{
  auto * ts = RTT::os::TimeService::Instance();
  const auto t0 = ts->getTicks();

  // ... control computation ...

  last_exec_s_ = ts->secondsSince(t0);          // Attribute for diagnostics
  if (isPeriodic() && last_exec_s_ > getPeriod()) {
    ++overrun_count_;                           // count, do not log, in the RT path
  }
}
```

#### Calling an Operation on a Peer

```cpp
RTT::TaskContext * peer = getPeer("limiter");
RTT::OperationCaller<bool(double)> set_limit(peer->getOperation("setLimit"), engine());

bool ok = set_limit(0.5);                        // call(): blocks until the callee executes it
RTT::SendHandle<bool(double)> h = set_limit.send(0.5);   // send(): returns immediately
h.collect();                                     // wait for completion
bool ok2 = h.ret();                              // retrieve the result
```

The exact constructor and collection API varies slightly between RTT 2.x releases [Unverified].

### Build System

```cmake
cmake_minimum_required(VERSION 3.5)
project(joint_limiter)

find_package(OROCOS-RTT REQUIRED)
include(${OROCOS-RTT_USE_FILE_PATH}/UseOROCOS-RTT.cmake)

# Builds a plugin library that the deployer can import and instantiate by type name.
orocos_component(joint_limiter src/joint_limiter.cpp)

# Generates pkg-config and CMake package files so other projects can depend on it.
orocos_generate_package()
```

Orocos packages integrate with ROS 1 builds through catkin, and standalone through CMake and `pkg-config`. The macros (`orocos_component`, `orocos_library`, `orocos_typegen_headers`, `orocos_use_package`) come from `UseOROCOS-RTT.cmake`. A component is built as a **shared library plugin**, and the `RTT_COMPONENT_PATH` environment variable (plus installed package locations) tells the deployer where to find it.

### Deployment

**Deployment** means loading component libraries, instantiating components, assigning activities, setting properties, connecting ports, and starting everything. RTT provides several deployment mechanisms that all drive the same underlying API.

#### The Deployer and Orocos Scripts

```bash
export OROCOS_TARGET=gnulinux
export RTT_COMPONENT_PATH=/opt/robot/lib/orocos
deployer-gnulinux -s deploy.ops
```



```
// deploy.ops
import("joint_limiter")
import("my_driver")

loadComponent("driver",  "JointDriver")          // hypothetical hardware driver component
loadComponent("limiter", "JointLimiter")

// setActivity(name, period_s, priority, scheduler)
setActivity("driver",  0.001, 90, ORO_SCHED_RT)  // 1 kHz periodic, high RT priority
setActivity("limiter", 0,     80, ORO_SCHED_RT)  // non-periodic, event-driven

limiter.num_joints   = 6
limiter.max_velocity = 0.8

// FIFO for commands, latest-value for state
var ConnPolicy cmd_policy
cmd_policy.type        = BUFFER
cmd_policy.size        = 10
cmd_policy.lock_policy = LOCK_FREE

var ConnPolicy state_policy
state_policy.type        = DATA
state_policy.lock_policy = LOCK_FREE

connect("limiter.cmd_out", "driver.cmd_in", cmd_policy)
connect("driver.state_out", "limiter.state_in", state_policy)

driver.configure()
limiter.configure()
driver.start()
limiter.start()
```

Scripting syntax and available helpers (for example setting CPU affinity through `setActivityOnCPU`, or master and slave assignment) vary by OCL version [Unverified]. Inspect with `help` in the TaskBrowser.

#### Interactive Inspection

When the deployer is started with a TaskBrowser, an interactive shell lets an engineer list components, read and write properties, call operations, inspect port connections, and step through lifecycle transitions. Typical commands include `ls`, `cd <component>`, `help`, and direct operation calls such as `limiter.setLimit(0.5)`. This is the standard tool for commissioning and field debugging.

#### XML Deployment

The Deployer also reads XML (CPF, Component Property File format) that declares imports, components, activities, properties, and connections. XML suits fixed, reviewable configurations, and scripts suit logic (conditionals, loops, calls). The XML schema details depend on the OCL version [Unverified], so generate a starting file from a running deployment and adapt it.

#### Lua Deployment (rttlua)

```lua
require "rttlib"
rtt.setLogLevel("Warning")

local tc    = rtt.getTC()
local depl  = tc:getPeer("Deployer")

depl:import("joint_limiter")
depl:loadComponent("limiter", "JointLimiter")
local limiter = depl:getPeer("limiter")

depl:setActivity("limiter", 0, 80, rtt.globals.ORO_SCHED_RT)
limiter:getProperty("max_velocity"):set(0.8)

limiter:configure()
limiter:start()
```

Lua is garbage collected and not real-time safe by default, so use it for **supervision and coordination**, not inside hard real-time loops. Binding names and signatures differ between versions [Unverified].

### Type System and Typekits

A **typekit** is a plugin that teaches RTT about a C++ type: its name, how to copy it, print it, parse it, convert it to and from property bags (XML), and optionally how to transport it (CORBA, MQueue, ROS). Without a typekit for `T`, a port of type `T` still works locally and in-process, but scripting, property marshalling, and remote transports cannot handle it.

- **Built-in typekits** cover primitives, `std::string`, `std::vector<double>`, and common RTT types.
- **Custom types** need a typekit, generated from headers by the toolchain (typelib-based generation) or from a Ruby component description by **orogen**.
- Keep types **flat and fixed-size** where possible. Variable-length members force allocation, which in turn demands the pre-sizing pattern (`setDataSample`).

### Transports and Distribution

| Transport | Medium | Real-Time Suitability | Notes |
| --- | --- | --- | --- |
| **In-process** | Shared memory in one process, lock-free buffers | Best | Default when components share a deployer |
| **POSIX MQueue** | Kernel message queues between processes on one host | Good for inter-process on one machine | Needs a transport plugin and a typekit with a marshaller |
| **CORBA** | Network RPC and data transport (TAO ORB) | Not hard real-time over a general network | Supports remote component control and distributed ports; larger dependency footprint |
| **ROS bridging** | ROS topics and services | Non-real-time side | Use at the edge, outside the control loop |

**Guidance:** keep the control loop in one process (or at most one host through MQueue). Treat network transports as supervisory and telemetry paths that can lose data without affecting safety. When a connection crosses a transport, `pull` and `size` settings determine buffering behavior, and latency becomes the transport's, not RTT's.

### State Machines and Scripting

Orocos historically provided its own program and state-machine scripting languages, executed inside a component's `ExecutionEngine`. The more current approach is **rFSM**, a hierarchical, UML-style state machine framework written in Lua, running in a coordination component. The typical pattern:

1. **Computation components** run in C++ at real-time rates and expose events and operations.
2. **A coordinator** (rFSM in Lua) runs at a lower rate and non-real-time priority, reacting to events from ports, and calling `start()`, `stop()`, `setLimit()`, and similar operations.
3. The coordinator never sits inside a hard real-time loop. It requests, and the components enforce limits locally.

This separates **coordination** (discrete, changing logic) from **computation** (continuous, fixed-rate). It is a general pattern for robot software, not just for Orocos.

### Kinematics with KDL

KDL models a serial kinematic chain, supplies forward and inverse kinematics solvers, and computes Jacobians. For joint positions $\mathbf{q}$, the end-effector pose and velocity relation are:

$$\mathbf{x}=f(\mathbf{q}),\qquad \dot{\mathbf{x}}=J(\mathbf{q})\,\dot{\mathbf{q}}$$

A resolved-rate controller inverts the relation using a damped least-squares (Levenberg–Marquardt) pseudo-inverse, which stays well-behaved near singularities:

$$\dot{\mathbf{q}}=J^{\top}\left(JJ^{\top}+\lambda^{2}I\right)^{-1}\dot{\mathbf{x}}$$

where $\lambda$ is a damping factor that trades tracking accuracy against joint-velocity magnitude near singular configurations.

```cpp
#include <kdl/chain.hpp>
#include <kdl/chainfksolverpos_recursive.hpp>
#include <kdl/chainjnttojacsolver.hpp>

// Build once in configureHook() (allocates). Solve inside updateHook() (no allocation).
KDL::Chain chain;
chain.addSegment(KDL::Segment(KDL::Joint(KDL::Joint::RotZ),
                              KDL::Frame(KDL::Vector(0.0, 0.0, 0.3))));
chain.addSegment(KDL::Segment(KDL::Joint(KDL::Joint::RotY),
                              KDL::Frame(KDL::Vector(0.4, 0.0, 0.0))));

KDL::ChainFkSolverPos_recursive fk(chain);
KDL::ChainJntToJacSolver jac_solver(chain);

KDL::JntArray q(chain.getNrOfJoints());       // pre-sized in configureHook()
KDL::Frame pose;
KDL::Jacobian J(chain.getNrOfJoints());       // pre-sized

fk.JntToCart(q, pose);                         // forward kinematics
jac_solver.JntToJac(q, J);                     // Jacobian at q
```

KDL uses Eigen-based containers whose sizes are fixed after construction, so constructing solvers and arrays in `configureHook()` keeps `updateHook()` allocation-free. Verify this for the specific solver and version, because some solvers allocate temporaries [Unverified].

### Real-Time Linux Setup and Measurement

RTT only gives real-time behavior when the platform does. A typical Linux configuration:

```bash
# 1) Real-time privileges for a group
sudo groupadd -f realtime
sudo usermod -aG realtime "$USER"
# /etc/security/limits.d/99-realtime.conf
#   @realtime  -  rtprio   95
#   @realtime  -  memlock  unlimited

# 2) Fixed CPU frequency
sudo cpupower frequency-set -g performance

# 3) Kernel command line (example): isolate cores 2 and 3 from the general scheduler
#    isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3
#    Then pin the real-time deployer to those cores.
taskset -c 2,3 deployer-gnulinux -s deploy.ops

# 4) Measure scheduling latency of the platform itself, under load
sudo cyclictest -m -S -p 90 -i 1000 -D 10m -h 200 -q
```

**Procedure**

1. Measure the platform's baseline latency with `cyclictest` **under stress** (CPU, I/O, and network load), and record the maximum, not just the average.
2. Configure the control-loop period and priorities with margin against that maximum.
3. Measure the application's own jitter and execution times in situ (see the timing snippet above), and compare with the analysis in the quantitative section.
4. Repeat after every kernel, driver, or hardware change.

Other practices: keep the real-time core free of other workloads, route interrupts (IRQ affinity) away from real-time cores, disable SMT (hyper-threading) on those cores, avoid `printf`, `std::cout`, disk I/O, and dynamic allocation in the loop, and avoid page-fault sources (swap, lazy mapping). A general-purpose laptop gives a development environment, and the target's measured numbers decide whether the design meets its deadlines [Inference].

### Testing and Diagnostics

| Level | Technique |
| --- | --- |
| **Pure logic** | Keep algorithms in plain C++ classes without RTT dependencies and unit test them directly (for example with GoogleTest). |
| **Component** | Instantiate the `TaskContext` in a test, connect test ports, call `configure()` and `start()`, write inputs, then run the hook (through a `SlaveActivity` that the test steps, or a short-lived activity) and assert on outputs, state transitions, and error handling. The exact stepping API differs by version [Unverified]. |
| **Deployment** | Load the deployer script in a test harness and check that it reaches the expected states, with timeouts on every wait. |
| **Timing** | Run under load on the target and assert on maximum jitter and execution time, not mean. |
| **Fault injection** | Feed NaN, out-of-range, and wrong-size inputs, stop sending data, and kill peers. Check for `RunTimeError`, safe outputs, and recovery. |

Runtime diagnostics: expose counters as **attributes** (overruns, rejected inputs, saturation counts), use OCL's reporting component to record ports to files for offline plots, and use the TaskBrowser to inspect state on a live system. Use `perf`, `ftrace`, or LTTng (Linux kernel and user-space tracing frameworks) for scheduler-level analysis.

### Orocos and ROS 2 Concepts

ROS 2 provides lifecycle nodes, executors, parameters, topics, services, and the `ros2_control` framework (a real-time controller manager with hardware interfaces and controllers, built around a fixed-rate control loop). The two ecosystems solve overlapping problems.

| Orocos / RTT | Closest ROS 2 Concept | Difference |
| --- | --- | --- |
| `TaskContext` | Lifecycle node, or a `ros2_control` controller or hardware component | RTT's state machine and hooks are built in for every component |
| Port with `ConnPolicy` | Topic with QoS | RTT chooses buffer type, size, and lock policy explicitly, per connection, with lock-free in-process delivery. ROS 2 QoS is declared by endpoints and matched via discovery. |
| Operation (`OwnThread` / `ClientThread`) | Service | RTT lets the callee choose the execution thread, and supports `send()` and `collect()` |
| Property | Parameter | RTT properties are typed members loaded from XML or scripts |
| `Activity` | Executor and callback group, or `ros2_control` update thread | RTT activities directly set scheduler, priority, and CPU affinity |
| Deployer scripts, XML, Lua | Launch files, component containers | RTT deployment wires ports explicitly, instead of by name matching |
| Typekit | `rosidl` type support | Typekits also provide scripting and property marshalling |
| `Lock-free ports` | `realtime_tools` buffers and publishers | Similar goals, different APIs |

#### Integration Strategies

1. **Orocos at the core, ROS at the edge.** Keep the real-time control loop in an Orocos deployment, and bridge selected ports to ROS topics and services for planning, visualization, and fleet communication. This is the most mature pattern in ROS 1 systems.
2. **ROS 2 node wrapping an Orocos-style loop.** Run the real-time loop in a dedicated high-priority thread inside a ROS 2 process, using RTT-like patterns (pre-allocation, lock-free handoff), and exchange data with the rest of the node through real-time-safe buffers.
3. **Migration to `ros2_control`.** Re-implement controllers and hardware drivers against `ros2_control` interfaces, mapping ports to command and state interfaces and operations to services or parameters. A ROS 2 integration for RTT exists in separate repositories, but its coverage and maintenance status should be verified before depending on it [Unverified].

**Selection criteria:** choose RTT when the existing codebase, deployment tooling, or Xenomai/RTAI targets depend on it, or when per-connection port semantics and scripting-driven deployment are decisive. Choose `ros2_control` when integration with the ROS 2 ecosystem, community controllers, and active maintenance matter most [Inference].

### Common Pitfalls

1. **Allocating in `updateHook()`.** Growing containers, constructing strings, or calling `new` in the loop. Pre-size in `configureHook()` and use `setDataSample()` on outputs.
2. **Logging in the real-time path.** Standard log calls can allocate and take locks. Count events and publish diagnostics instead.
3. **Changing properties while `Running`** from another thread, causing a data race. Use `OwnThread` operations for run-time changes.
4. **Blocking `call()` from a fast loop** to a slow peer. Use `send()`, or isolate non-real-time interaction in a supervisor.
5. **Wrong connection policy.** Using `DATA` for events (lost commands) or `BUFFER` for state (stale backlog and growing latency).
6. **Undersized buffers.** Ignoring consumer jitter when sizing a `BUFFER`. Apply the sizing inequality.
7. **Reading only once per activation** with a `BUFFER` connection. Drain in a loop until `NewData` stops.
8. **`UNSYNC` between threads.** This policy is valid only within one thread.
9. **Priority inversion** through `LOCKED` connections or shared mutexes without priority inheritance.
10. **Too many threads.** More activities mean more jitter sources. Consolidate with `SlaveActivity` where ordering matters.
11. **Unchecked inputs.** NaN or Inf values propagating into actuator commands. Validate at component boundaries.
12. **Unsafe stop.** Leaving the last command on the output after `stop()` or an error. Always write a safe value in `stopHook()` and `exceptionHook()`.
13. **Missing typekit.** Ports that work locally but fail in scripts, XML, or across transports.
14. **Testing only on a development machine.** Real-time properties must be measured on the target kernel, hardware, and load.
15. **Version drift.** Script syntax, hook semantics, and package names differ across RTT, OCL, and ROS integration versions. Pin versions and test upgrades.

### Design Checklist

- [ ] Each component's activity type, period, priority, and CPU affinity are chosen and documented
- [ ] All allocation occurs in `configureHook()`, and output ports call `setDataSample()`
- [ ] Every connection has an explicit `ConnPolicy`, with `BUFFER` sizes justified by analysis
- [ ] Utilization and response-time analysis cover the full task set, with measured WCET and blocking
- [ ] `stopHook()`, `errorHook()`, and `exceptionHook()` drive outputs to a safe state
- [ ] Run-time parameter changes go through `OwnThread` operations
- [ ] Inputs are validated (finite, in range, correct size) before use
- [ ] Typekits exist for every type that crosses scripts, XML, or transports
- [ ] Non-real-time work (logging, scripting, networking) is isolated from the control loop
- [ ] Memory is locked, the kernel is configured, and `cyclictest` results under load are recorded
- [ ] Deployment is scripted or declarative and version-controlled
- [ ] Overrun counters and execution-time attributes are exposed for monitoring
- [ ] Fault-injection tests cover bad inputs, lost data, and component failure

**Conclusion**

Orocos and the Real-Time Toolkit provide a component model built around determinism. A `TaskContext` bundles a lifecycle state machine, typed ports with explicit connection policies, properties, and operations, and runs inside a single-threaded `ExecutionEngine` whose activity carries the scheduler, priority, and period. Lock-free data flow, pre-allocated memory, and a portable OS abstraction let the same component run on PREEMPT_RT Linux, Xenomai, or RTAI. Deployment through scripts, XML, or Lua wires components together without recompiling them. Real-time guarantees still depend on engineering discipline: allocation-free loops, bounded blocking, correct connection policies, schedulability analysis, and measurement on the target platform. Where Orocos is the right foundation, keep the control loop self-contained, safe on stop, and bridged to higher-level or networked systems only at its edges.

**Next Steps**

- Build the `JointLimiter` component, deploy it with a script, and drive it through the TaskBrowser while observing `saturation_count`
- Measure jitter for a 1 kHz periodic activity on a PREEMPT_RT kernel with and without CPU isolation, and compare with the response-time analysis
- Write a custom typekit for a fixed-size message struct and verify use in ports, properties, and a cross-process MQueue connection
- Implement a Lua rFSM coordinator that starts, stops, and reconfigures a controller component based on port events
- Evaluate a bridge from an Orocos deployment to ROS topics, keeping the control loop outside the bridge
- Prototype the same controller as a `ros2_control` controller and compare latency, jitter, and maintainability

**Related Topics**

- Real-time Linux: PREEMPT_RT, CPU isolation, interrupt affinity, and latency tracing
- Xenomai and dual-kernel real-time architectures
- Lock-free and wait-free data structures for control software
- Schedulability analysis: rate-monotonic, earliest-deadline-first, and mixed-criticality scheduling
- `ros2_control`: controller manager, hardware interfaces, and `realtime_tools`
- Rock framework and orogen component description language
- rFSM and hierarchical state machines for robot coordination
- KDL and constrained-motion frameworks (task-space control)
- Safety architectures for robot controllers: watchdogs, safe states, and independent safety hardware