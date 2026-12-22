## Pipes and Filters and Dataflow Architecture


### Overview

**Pipes and Filters** is an architectural style in which a system is decomposed into independent processing units (**filters**) that each transform an input stream into an output stream, connected by conduits (**pipes**) that carry data between them. **Dataflow Architecture** generalizes the idea: computation is organized as a directed graph in which nodes execute when data is available on their inputs, and edges carry data tokens. There is no explicit, centralized control flow; the availability of data drives execution.

In Robotics & Automation, this style underlies sensor-processing chains (image acquisition, undistortion, detection, tracking), signal-conditioning and estimation pipelines, block-diagram controller design (Simulink-style models, IEC 61131-3 Function Block Diagrams), GStreamer-style media pipelines, PLC scan-cycle data wiring, and robotic middleware graphs.

**Key Points**

- Filters are **independent, stateless-or-explicitly-stateful transformers** that know nothing about their neighbors, only about the data format on their ports.
- Pipes are **typed, buffered channels** that decouple producer and consumer rates.
- Pipes-and-filters is typically **linear or tree-shaped**; dataflow allows **arbitrary directed graphs**, including fan-out, fan-in, and (with care) feedback loops.
- The style excels at **reuse, reconfiguration, testability, and parallelism**, but is a poor fit for interactive control flow, complex shared state, or hard-real-time loops with unbounded buffering.

---

### Foundational Concepts

#### Terminology

| Term | Definition | Robotics Example |
| --- | --- | --- |
| Filter | Processing element that reads input, transforms it, writes output | Median filter on a range stream |
| Pipe | Channel connecting an output port to an input port | Bounded queue between undistortion and detection |
| Source | Filter with no input; produces data | Camera driver, encoder reader |
| Sink | Filter with no output; consumes data | Motor command writer, data logger |
| Port | Named, typed connection point on a filter | `image_in`, `detections_out` |
| Token | Unit of data traveling on a pipe | One camera frame, one IMU sample |
| Firing | One execution of a node consuming and producing tokens | Processing one scan |
| Fan-out | One output feeding several inputs | Frame sent to detector and recorder |
| Fan-in / Join | Several inputs combined into one node | Sensor fusion node |
| Backpressure | Mechanism by which a full pipe slows the producer | Blocking write on a bounded queue |

#### Filter Categories

| Category | Behavior | Example |
| --- | --- | --- |
| Stateless (pure) | Output depends only on the current input | Pixel-wise color conversion |
| Stateful | Output depends on history | Kalman filter, moving average |
| Source | Generates tokens | LiDAR driver |
| Sink | Terminates a chain | Actuator command output |
| Splitter / Tee | Duplicates a stream | Send frames to processing and recording |
| Merger / Joiner | Combines streams | Time-synchronized camera and LiDAR pairing |
| Router / Selector | Directs tokens by condition | Route to fast or accurate detector by mode |
| Buffer / Rate adapter | Changes rate or batches | Downsample 1 kHz IMU to 100 Hz |

#### Pipe Semantics

| Property | Options | Trade-off |
| --- | --- | --- |
| Capacity | Bounded or unbounded | Unbounded risks memory exhaustion; bounded requires a full-pipe policy |
| Full-pipe policy | Block producer, drop oldest, drop newest, error | Blocking preserves data but propagates delay; dropping bounds latency |
| Ordering | FIFO (typical) | Non-FIFO channels complicate reasoning |
| Blocking behavior | Blocking or non-blocking read and write | Blocking is simple; non-blocking needs polling or callbacks |
| Typing | Untyped bytes or typed messages | Typed pipes catch composition errors early |
| Transport | In-process queue, OS pipe, socket, shared memory, network | Latency and copy cost differ |

---

### Architectural Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Pipes and Filters Vision Pipeline (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Pipes and Filters Vision Pipeline (svg_diagram)</text>
<rect x="20" y="140" width="110" height="60" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="75" y="175" text-anchor="middle" font-weight="bold">Camera (source)</text>
<rect x="170" y="140" width="110" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="225" y="175" text-anchor="middle" font-weight="bold">Undistort</text>
<rect x="320" y="140" width="110" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="375" y="175" text-anchor="middle" font-weight="bold">Tee (split)</text>
<rect x="480" y="70" width="110" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="535" y="105" text-anchor="middle" font-weight="bold">Detector</text>
<rect x="480" y="220" width="110" height="60" fill="#fef9c3" stroke="#854d0e" rx="6" />
<text x="535" y="255" text-anchor="middle" font-weight="bold">Recorder (sink)</text>
<rect x="640" y="70" width="110" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="695" y="105" text-anchor="middle" font-weight="bold">Tracker</text>
<rect x="640" y="145" width="110" height="60" fill="#fee2e2" stroke="#991b1b" rx="6" />
<text x="695" y="180" text-anchor="middle" font-weight="bold">Actuator (sink)</text>
<line x1="130" y1="170" x2="170" y2="170" stroke="#333" stroke-width="2" />
<line x1="280" y1="170" x2="320" y2="170" stroke="#333" stroke-width="2" />
<line x1="430" y1="160" x2="480" y2="100" stroke="#333" stroke-width="2" />
<line x1="430" y1="180" x2="480" y2="250" stroke="#333" stroke-width="2" />
<line x1="590" y1="100" x2="640" y2="100" stroke="#333" stroke-width="2" />
<line x1="695" y1="130" x2="695" y2="145" stroke="#333" stroke-width="2" />
<text x="400" y="340" text-anchor="middle" font-size="11">Boxes are filters; lines are pipes. Data flows left to right; each filter sees only its own ports.</text>
</svg>

#### Execution Models

| Model | Description | Characteristics |
| --- | --- | --- |
| Push | Source pushes data downstream | Low latency; source rate dictates load |
| Pull | Sink requests data upstream | Demand-driven; avoids unnecessary computation |
| Push-pull hybrid | Active elements at boundaries | Common in media frameworks |
| Thread per filter | Each filter runs concurrently with queues between | Natural pipeline parallelism; context-switch and queue overhead |
| Single-threaded scheduler | One loop fires ready filters | Deterministic; no parallel speedup |
| Data-parallel replication | Multiple copies of a slow filter handle alternate tokens | Throughput scales; ordering must be restored |

```mermaid
sequenceDiagram
    participant Src as Camera (Source)
    participant F1 as Undistort
    participant F2 as Detector
    participant Snk as Actuator (Sink)
    Src->>F1: frame 1
    F1->>F2: frame 1 (corrected)
    Src->>F1: frame 2
    F2->>Snk: detections 1
    F1->>F2: frame 2 (corrected)
    Src->>F1: frame 3
    F2->>Snk: detections 2
    Note over Src,Snk: Stages overlap in time (pipeline parallelism)
```

---

### Pipes and Filters versus Dataflow Architecture

| Aspect | Pipes and Filters | Dataflow (general) |
| --- | --- | --- |
| Topology | Usually linear or tree | Arbitrary directed graph, possibly cyclic |
| Node firing rule | Whenever input is available | Formal firing rules (for example, all inputs have a token) |
| Token rates | Often implicit | Can be declared (synchronous dataflow) |
| Analyzability | Ad hoc | Formal models allow static scheduling and buffer sizing |
| Typical tools | Unix pipes, GStreamer, ROS 2 node chains | Simulink, LabVIEW, IEC 61131-3 FBD, TensorFlow graphs, Apache Beam |
| Control flow | Minimal; data implies control | Data implies control; conditionals via switch/select nodes |

#### Formal Dataflow Models

| Model | Key Property | Consequence |
| --- | --- | --- |
| Kahn Process Network (KPN) | Deterministic processes communicating over unbounded FIFOs with blocking reads | Output is deterministic regardless of timing; unbounded buffers may be needed |
| Synchronous Dataflow (SDF) | Each node consumes and produces a fixed number of tokens per firing | Static schedule and bounded buffers computable at design time |
| Cyclo-static Dataflow (CSDF) | Token rates vary periodically | More expressive than SDF, still analyzable |
| Dynamic Dataflow | Token rates depend on data | Most expressive; scheduling and boundedness are undecidable in general |
| Synchronous reactive languages (Lustre, Esterel, Simulink discrete semantics) | Time advances in logical ticks with deterministic reactions | Suited to safety-critical control code generation |

##### SDF Balance Equations

For an SDF edge from node $A$ to node $B$, where $A$ produces $p$ tokens per firing and $B$ consumes $c$ tokens per firing, a periodic schedule requires repetition counts $q_A$ and $q_B$ satisfying:

$$q_A \cdot p = q_B \cdot c$$

A graph with a valid set of positive integer repetitions (found by solving the system over all edges) is **consistent**. Consistency together with absence of deadlock (enough initial tokens on cycles) implies a bounded-memory periodic schedule exists.

**Example**: node $A$ produces 2 tokens per firing, node $B$ consumes 3. Then $2 q_A = 3 q_B$, so the smallest solution is $q_A = 3$, $q_B = 2$: in one schedule period $A$ fires three times and $B$ fires twice, moving 6 tokens.

---

### Throughput, Latency, and Performance

For a linear pipeline of $n$ filters with per-token processing times $t_1, \dots, t_n$ (ignoring queue and transport costs):

$$\text{Latency}_{\text{per token}} = \sum_{i=1}^{n} t_i \qquad \text{Throughput}_{\max} = \frac{1}{\max_i t_i}$$

The slowest stage (the **bottleneck**) bounds steady-state throughput, and stages faster than the bottleneck idle. Adding buffering does not raise sustained throughput beyond $1/\max_i t_i$; it only absorbs bursts.

With queues, per-token latency becomes:

$$L = \sum_{i=1}^{n} \left( t_i + w_i \right) + \sum_{i=1}^{n-1} t_{\text{pipe},i}$$

where $w_i$ is queue waiting time at stage $i$ and $t_{\text{pipe},i}$ is transport time on pipe $i$. Little's Law relates average queue occupancy $N$, arrival rate $\lambda$, and average time in system $W$:

$$N = \lambda W$$

This links buffer depth directly to latency: a deeper queue at a given arrival rate implies proportionally more waiting time when it is full.

**Practical consequences for robotics**

- A bounded queue with a **drop-oldest** policy keeps latency bounded for perception streams at the cost of discarding frames.
- A **blocking** full-pipe policy preserves every token but lets a slow stage back-pressure the sensor; this is acceptable for logging but dangerous for a closed control loop.
- **Data-parallel replication** of the bottleneck stage raises throughput; ordering must then be restored with sequence numbers.
- Pipelining improves throughput, **not** single-token latency.

---

### Practical Example: Generator-Based Pipeline (Python)

A minimal pull-driven pipeline using generators. Each filter is a function from an iterator to an iterator.

```python
import math
import random
from typing import Iterable, Iterator

def source(n: int) -> Iterator[float]:
    """Simulated noisy range sensor."""
    for k in range(n):
        yield 2.0 + 0.1 * math.sin(k / 5.0) + random.gauss(0.0, 0.05)

def reject_outliers(xs: Iterable[float], lo=0.5, hi=5.0) -> Iterator[float]:
    for x in xs:
        if lo <= x <= hi:
            yield x

def moving_average(xs: Iterable[float], window: int = 5) -> Iterator[float]:
    buf: list[float] = []
    for x in xs:
        buf.append(x)
        if len(buf) > window:
            buf.pop(0)
        yield sum(buf) / len(buf)

def to_command(xs: Iterable[float], target=1.0, kp=0.8) -> Iterator[float]:
    for d in xs:
        yield max(-0.5, min(0.5, kp * (d - target)))   # clamped velocity

def sink(xs: Iterable[float]) -> None:
    for i, v in enumerate(xs):
        print(f"cmd[{i}] = {v:+.3f} m/s")

random.seed(7)
sink(to_command(moving_average(reject_outliers(source(6)))))
```

**Output** (representative; exact digits depend on the seed and Python's random implementation)

```plaintext
cmd[0] = +0.500 m/s
cmd[1] = +0.500 m/s
cmd[2] = +0.500 m/s
cmd[3] = +0.500 m/s
cmd[4] = +0.500 m/s
cmd[5] = +0.500 m/s
```

The saturated output arises because the simulated distance (~2 m) minus the target (1 m) times the gain exceeds the 0.5 m/s clamp. The example demonstrates composition; tune parameters for real behavior.

**Key Points**

- Generators give **lazy, pull-driven** evaluation with implicit bounded buffering of one token.
- Each filter is independently testable by feeding it a list.
- Composition is expressed by function nesting; a reusable `compose` helper can build pipelines from configuration.

#### Reusable Composition Helper

```python
from functools import reduce
from typing import Callable, Iterable

Filter = Callable[[Iterable], Iterable]

def pipeline(*filters: Filter) -> Filter:
    return lambda src: reduce(lambda acc, f: f(acc), filters, src)

process = pipeline(reject_outliers, moving_average, to_command)
# process(source(100)) -> lazy iterator of commands
```

---

### Practical Example: Concurrent Pipeline with Bounded Queues (Python)

Thread-per-stage pipeline with bounded queues, sentinel-based shutdown, and a drop-oldest policy for a real-time stage.

```python
import queue
import threading
import time

SENTINEL = object()

class DropOldestQueue:
    """Bounded queue that discards the oldest token when full (latest-value semantics)."""
    def __init__(self, maxsize: int):
        self._q = queue.Queue(maxsize=maxsize)
        self._lock = threading.Lock()

    def put(self, item):
        with self._lock:
            if self._q.full():
                try:
                    self._q.get_nowait()
                except queue.Empty:
                    pass
            self._q.put_nowait(item)

    def get(self, timeout=None):
        return self._q.get(timeout=timeout)

def stage(fn, inq, outq):
    while True:
        item = inq.get()
        if item is SENTINEL:
            outq.put(SENTINEL)
            return
        outq.put(fn(item))

def slow_detect(frame):
    time.sleep(0.05)          # simulated heavy computation
    return ("detections", frame)

q1 = queue.Queue(maxsize=8)    # blocking backpressure between source and preprocess
q2 = DropOldestQueue(2)        # low-latency, drops stale frames before detector
q3 = queue.Queue()

threading.Thread(target=stage, args=(lambda f: f, q1, q2), daemon=True).start()
threading.Thread(target=stage, args=(slow_detect, q2, q3), daemon=True).start()

for i in range(10):
    q1.put(i)
    time.sleep(0.01)          # source faster than detector
q1.put(SENTINEL)

while True:
    out = q3.get()
    if out is SENTINEL:
        break
    print(out)
```

**Key Points**

- The **queue capacity and full-pipe policy are architectural decisions**: here the frame source is faster than the detector, so the drop-oldest queue bounds latency at the cost of skipping frames. Which frames are printed varies from run to run.
- The sentinel propagates downstream so every filter shuts down cleanly.
- Shutdown with a drop-oldest queue can lose the sentinel in a full queue in more elaborate variants; production code should use a separate shutdown signal.

---

### Practical Example: Unix Pipes and GStreamer

Unix pipes express the style directly at the shell level:

```plaintext
# Extract fault lines, count per device, sort by frequency
cat robot.log | grep "FAULT" | awk '{print $3}' | sort | uniq -c | sort -rn | head
```

Each command is a filter over byte streams; the kernel provides bounded pipe buffers with blocking backpressure.

GStreamer builds media pipelines from elements connected by pads:

```plaintext
gst-launch-1.0 v4l2src ! videoconvert ! videoscale ! video/x-raw,width=640,height=480 ! tee name=t \
  t. ! queue ! autovideosink \
  t. ! queue ! x264enc tune=zerolatency ! mp4mux ! filesink location=out.mp4
```

Element availability and property names depend on installed GStreamer plugins and version. The `queue` elements after the `tee` decouple branches into separate threads so a slow branch does not stall the other.

---

### Dataflow in Robotics Tools and Standards

| Technology | Dataflow Realization | Notes |
| --- | --- | --- |
| ROS 2 computation graph | Nodes as filters, topics as pipes with QoS | Asynchronous, decentralized, not statically scheduled |
| ROS 2 composition with intra-process communication | Filters co-located in one process | Reduces copy and serialization cost |
| GStreamer | Elements, pads, caps negotiation | Mature media and vision pipelines |
| Simulink / Simscape | Block diagrams with discrete or continuous semantics | Code generation for embedded controllers |
| IEC 61131-3 Function Block Diagram | Function blocks wired output-to-input, evaluated in the scan cycle | Execution order derived from wiring; PLC vendors differ on details |
| IEC 61499 | Event-driven function blocks with separate event and data connections | Distributed automation |
| LabVIEW | Graphical dataflow language | Node fires when all inputs are available |
| Node-RED | Flow-based programming for IoT and edge | Wires between nodes carry messages |
| Apache Beam / Flink / Kafka Streams | Streaming dataflow graphs | Fleet telemetry and analytics |
| TensorFlow / PyTorch computation graphs | Tensors flow through operator nodes | Perception inference |
| Behavior of `rosbag` replay | Recorded stream as a pipeline source | Deterministic offline testing |
| Flow-Based Programming (FBP) | Component network with bounded buffers and named ports | Origin of many visual dataflow tools |

#### PLC Scan-Cycle Dataflow

```mermaid
flowchart LR
    I[Read Inputs] --> P[Execute Program: FB1 -> FB2 -> FB3]
    P --> O[Write Outputs]
    O --> C[Communications and Housekeeping]
    C --> I
```

Within the program stage, function-block evaluation order follows data dependencies in the diagram. The scan time is the sum of stage times, so the bottleneck-and-latency analysis above applies directly, with the cycle time acting as the effective sample period.

---

### Design Guidelines

#### Filter Design

1. **Single responsibility:** one filter performs one coherent transformation.
2. **Uniform interfaces:** consistent token formats (for example, a common message with timestamp, frame ID, and units) allow arbitrary recomposition.
3. **Explicit state:** if a filter is stateful, expose reset, initialization, and parameters; avoid hidden global state.
4. **Determinism where possible:** the same input sequence should yield the same output sequence, which enables replay-based testing.
5. **Propagate metadata:** carry timestamps, sequence numbers, and coordinate-frame identifiers through the chain rather than regenerating them.
6. **Fail explicitly:** emit error or invalid-marker tokens (or a side channel) instead of silently dropping data.

#### Pipe and Topology Design

1. **Bound every queue** and choose a full-pipe policy per pipe based on the data's semantics (latest-value versus must-not-lose).
2. **Keep large payloads out of copies:** use shared memory or references for images and point clouds.
3. **Separate the data plane from the control plane:** configuration, start/stop, and mode changes travel on control channels, not inside data pipes.
4. **Insert queues at thread and rate boundaries,** and only there; every queue adds latency.
5. **Handle multiple rates explicitly** with rate-adapter filters (downsample, hold, interpolate) instead of implicit assumptions.
6. **Synchronize multi-input joins by timestamp** (approximate or exact policies), never by arrival order alone.

#### Error and Control Handling

| Concern | Approach |
| --- | --- |
| Malformed input | Validating first stage or per-filter checks; route rejects to a dead-letter sink |
| Stage failure | Supervisor restarts filter; downstream sees a gap marker |
| End of stream | Sentinel or end-of-stream token propagated downstream |
| Reconfiguration | Pause and drain, or swap filters between tokens |
| Feedback loops | Require initial tokens (delays) to avoid deadlock; check stability separately |
| Monitoring | Per-pipe occupancy and per-filter latency metrics |

#### Synchronizing Multiple Inputs

```python
from collections import deque

def pair_by_time(cam: deque, lidar: deque, tol: float = 0.02):
    """Yield (image, scan) pairs whose timestamps differ by <= tol seconds."""
    while cam and lidar:
        ic, il = cam[0], lidar[0]
        dt = ic["t"] - il["t"]
        if abs(dt) <= tol:
            yield cam.popleft(), lidar.popleft()
        elif dt < 0:
            cam.popleft()      # camera token too old, discard
        else:
            lidar.popleft()    # lidar token too old, discard
```

This approximate-time join discards unmatched stale tokens. The tolerance must reflect sensor jitter and downstream tolerance for temporal misalignment (for example, motion during a mismatch of $\Delta t$ at speed $v$ produces a position error of about $v \, \Delta t$).

---

### Quality Attributes

| Attribute | How the Style Supports It | Risk / Mitigation |
| --- | --- | --- |
| Reusability | Filters with uniform interfaces recombine freely | Interface drift; enforce shared message schemas |
| Modifiability | Insert, remove, or reorder filters without touching others | Hidden ordering assumptions; document invariants |
| Testability | Filters tested in isolation; recorded streams replayed | Timing bugs escape functional tests; add timing tests |
| Parallelism | Pipeline and data parallelism arise naturally | Bottleneck stages limit gains; profile first |
| Analyzability | SDF and KPN permit static reasoning | Dynamic dataflow loses analyzability |
| Latency | Pipelining increases throughput | Queues and stages add per-token latency |
| Robustness | Filter failure can be isolated | Silent data loss when errors are not signalled |
| Determinism | KPN semantics give timing-independent results | Merging non-deterministically or using timestamps from wall clocks reintroduces nondeterminism |
| Real-time suitability | Static SDF scheduling supports bounded execution | General queued pipelines lack hard latency bounds without analysis |

---

### Limitations and When Not to Use

- **Interactive or event-rich control** with complex mode logic maps poorly to pure dataflow; consider state machines, behavior trees, or event-driven components for supervisory logic.
- **Shared mutable global state** (world models, maps) does not fit stream-only communication; use a shared-state component or blackboard alongside the pipeline.
- **Tight control loops** at kilohertz rates typically avoid general-purpose queues and thread hops; use statically scheduled dataflow or a single real-time cycle [Inference: exact thresholds depend on hardware, operating system, and middleware].
- **Many-to-many coordination** and negotiation protocols are better expressed with messaging patterns.
- **Data-format overhead:** repeated parsing and serialization between filters can dominate cost; standardize a canonical in-memory representation.

---

### Comparison with Related Styles

| Style | Relationship to Pipes and Filters / Dataflow |
| --- | --- |
| Publish/Subscribe | Topic-based decoupled distribution; a pipe with dynamic, many-to-many wiring |
| Component-based architecture | Filters are components with stream-typed ports |
| Layered architecture | Layers constrain call direction; pipelines constrain data direction |
| Blackboard | Shared, pull-oriented data space instead of point-to-point streams |
| Batch sequential | Stages run to completion one at a time on whole datasets; pipes-and-filters is incremental and concurrent |
| Actor model | Message passing with private state; can implement dataflow nodes |
| Reactive streams | Dataflow with standardized backpressure signaling |
| Model-driven block diagrams | Graphical front end that compiles to a dataflow schedule |

---

### Common Pitfalls and Anti-Patterns

1. **Unbounded queues:** a slow stage causes memory growth and unbounded latency.
2. **Wrong full-pipe policy:** blocking a sensor driver in a control path, or dropping tokens that must never be lost.
3. **Hidden coupling between filters:** shared globals or implicit format assumptions defeat recomposition.
4. **Fat filters:** one stage performing many unrelated transformations, which destroys reuse and parallelism.
5. **Over-fine filters:** so many trivial stages that queue and copy overhead dominates.
6. **Lost or regenerated timestamps:** breaking temporal correlation downstream.
7. **Arrival-order joins:** fusing sensor streams without timestamp alignment.
8. **Feedback without initial tokens:** cycles that deadlock at startup.
9. **Ignoring bottlenecks:** optimizing fast stages while the slowest stage limits throughput.
10. **Silent error swallowing:** filters that drop bad data with no signal, hiding faults from monitoring and safety logic.
11. **Unsafe reconfiguration:** swapping filters mid-token, leaving stale state.
12. **Assuming determinism under threads:** nondeterministic merges producing irreproducible results.

---

### Testing and Validation

- **Unit tests per filter** with fixed input sequences and expected output sequences.
- **Golden-stream tests:** replay recorded sensor logs through the pipeline and compare outputs against stored references (tolerances for floating point).
- **Property-based tests:** for example, output length bounds, monotonic timestamps, idempotence of normalization filters.
- **Rate and load tests:** drive the source faster than the bottleneck and verify queue bounds and drop behavior.
- **Latency profiling:** timestamp tokens at entry and exit of each stage to attribute delay.
- **Fault injection:** malformed tokens, missing tokens, stalled stages, and reordered inputs.
- **Start-up and shutdown tests:** verify end-of-stream propagation and absence of deadlock.
- **Determinism checks:** run identical inputs repeatedly and compare outputs where determinism is claimed.

---

### Conclusion

Pipes and Filters and Dataflow Architecture organize computation as independent transformation stages connected by typed, buffered channels, so that data availability, rather than a central controller, drives execution. This yields highly reusable, testable, and parallelizable systems that map naturally to sensor processing, signal conditioning, block-diagram control design, and streaming analytics. The style's strengths depend on disciplined decisions about filter granularity, token formats and metadata, queue capacities and full-pipe policies, multi-rate handling, and timestamp-based synchronization. Formal dataflow models (KPN, SDF) add determinism and static schedulability where hard guarantees are needed, while general asynchronous pipelines require empirical latency analysis. It is best combined with other styles for supervisory logic, shared state, and safety supervision.

**Related Topics**

- Synchronous Dataflow Scheduling and Buffer Sizing
- Kahn Process Networks and Determinism
- Flow-Based Programming and Node-RED
- ROS 2 Composition and Intra-Process Communication
- GStreamer Pipeline Design
- Reactive Streams and Backpressure Protocols
- Sensor Fusion and Time Synchronization
- Model-Based Design with Simulink and Code Generation
- IEC 61131-3 Function Block Diagram and IEC 61499
- Blackboard and Shared-State Architectures