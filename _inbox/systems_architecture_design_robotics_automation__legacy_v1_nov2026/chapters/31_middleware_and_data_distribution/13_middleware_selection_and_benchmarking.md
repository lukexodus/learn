## Middleware Selection and Benchmarking


### Purpose and Scope

Middleware is the layer that moves data between processes, hosts, and networks in a robotic or automation system. It provides discovery, serialization, transport, quality-of-service (QoS) policies, and often tooling and security. Choosing it affects latency, determinism, scalability, and long-term maintainability, and replacing it late in a project is expensive because every node depends on its API and semantics.

This reference covers a repeatable process in four parts:

1. Turn system requirements into measurable selection criteria.
2. Shortlist candidate middleware by category.
3. Benchmark candidates with a statistically sound methodology.
4. Make and document a defensible decision.

**Key Points**

- Select against **requirements**, not reputation. A middleware that wins a generic benchmark can lose on your message sizes, topology, or network.
- Benchmarks must be **workload-representative, reproducible, and statistically honest**. Report distributions and tails, not just averages.
- Separate **hard constraints** (pass/fail gates) from **weighted preferences** (scored trade-offs).
- A selection is a hypothesis. Re-validate it when workloads, hardware, or middleware versions change.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| **Middleware** | Software that provides communication, discovery, and data-distribution services between application components |
| **Publish/subscribe (pub/sub)** | Producers publish to named topics, and consumers subscribe without knowing producer identity |
| **QoS** | Per-endpoint policies (reliability, durability, history depth, deadline, liveliness, lifespan) that govern delivery behavior |
| **RMW (ROS Middleware Interface)** | The abstraction layer in ROS 2 that lets one application binary run over different middleware implementations, selected at runtime via the `RMW_IMPLEMENTATION` environment variable |
| **DDS (Data Distribution Service)** | OMG standard for data-centric pub/sub with a rich QoS model, using the RTPS wire protocol |
| **Latency** | Elapsed time from message send to message availability at the receiver |
| **Jitter** | Variation in latency or in message inter-arrival period |
| **Tail latency** | High percentiles of the latency distribution (p99, p99.9) |
| **Throughput** | Sustained data rate (messages per second or bytes per second) |
| **Zero-copy** | Delivery in which the payload is not copied between publisher and subscriber, typically via shared memory |

### Requirements Capture

Selection starts by quantifying what the system needs. Unquantified requirements ("fast", "reliable") cannot be tested.

#### Requirement Dimensions

| Dimension | Questions to answer | Example quantified requirement |
| --- | --- | --- |
| **Latency** | What is the end-to-end budget for each data flow? | Joint state to controller: p99 under 2 ms on one host |
| **Determinism** | Is bounded worst-case latency required, or is a good average enough? | p99.9 under 5 ms, no unbounded stalls |
| **Throughput** | Message sizes, rates, and the number of concurrent streams? | 3 cameras at 30 Hz, 1080p RGB, plus 10 kHz IMU |
| **Topology** | Single host, LAN, Wi-Fi, WAN, multi-robot fleet? | 20 robots, intermittent Wi-Fi, cloud uplink |
| **Scale** | Number of nodes, topics, and participants? | 150 nodes, 600 topics per robot |
| **Reliability semantics** | Which streams tolerate loss and which do not? | Commands reliable, lidar best effort |
| **Platform** | OS, architecture, RTOS, microcontrollers? | Linux PREEMPT_RT plus Cortex-M micro nodes |
| **Security** | Authentication, encryption, access control? | Mutual authentication, topic-level permissions |
| **Safety/certification** | Is any path part of a safety function? | Stop commands use a certified channel, not general middleware |
| **Operations** | Tooling, introspection, logging, record/replay? | Must integrate with existing bag recording |
| **Ecosystem and licensing** | Language bindings, vendor support, license terms? | C++ and Python, permissive license, commercial support option |
| **Footprint** | CPU, memory, binary size budget? | Under 5% of one core idle, under 50 MB RSS |

#### Hard Constraints vs. Preferences

Split requirements into two groups:

- **Gates (hard constraints):** a candidate failing any gate is eliminated (for example, "must run on the target RTOS" or "must support mutual authentication").
- **Preferences (soft criteria):** scored and weighted (for example, tooling quality, memory footprint).

Applying gates first shrinks the benchmark matrix and avoids wasted effort.

### Candidate Landscape

The categories below are not mutually exclusive. Many systems combine several, for example DDS inside a robot with MQTT toward the cloud.

| Category | Examples | Strengths | Typical limitations |
| --- | --- | --- | --- |
| **Data-centric DDS** | eProsima Fast DDS, Eclipse Cyclone DDS, RTI Connext | Rich QoS, peer-to-peer, standardized, ROS 2 native | Multicast discovery can be awkward on Wi-Fi/WAN, configuration complexity |
| **Zenoh-based** | Eclipse Zenoh, `rmw_zenoh` for ROS 2 | Routed topology, WAN/NAT friendly, low overhead, pub/sub plus queries | Newer in the ROS ecosystem, needs a router or peer configuration, tuning guidance still maturing |
| **Brokered messaging** | MQTT (Mosquitto, EMQX), AMQP (RabbitMQ), NATS | Simple, cloud-friendly, decoupled via broker | Broker is a hop and a single point of failure, limited QoS vocabulary, higher latency |
| **Log/stream platforms** | Apache Kafka, Redpanda | Durable, replayable, high aggregate throughput | Not designed for sub-millisecond control loops |
| **RPC frameworks** | gRPC, Thrift | Strong typing, request/response, streaming, language support | Point-to-point, no built-in discovery or multicast |
| **Industrial** | OPC UA (client/server and PubSub), PROFINET, EtherCAT | Standard information models, vendor interoperability | Domain-specific, model-heavy, varying real-time capability |
| **Lightweight/embedded** | micro-ROS (XRCE-DDS), MQTT-SN | Runs on microcontrollers | Requires an agent or bridge, reduced feature set |
| **Intra-host shared memory** | Eclipse iceoryx, DDS shared-memory transports | Very low latency, zero-copy for fixed-size data | Same host only, payload type restrictions |
| **Lightweight libraries** | ZeroMQ, LCM, eCAL | Minimal footprint, simple APIs | Fewer built-in QoS and security features, fewer robotics integrations |

In ROS 2, the default RMW and the set of supported RMW implementations vary by distribution and support tier [Unverified: check the REP-2000 platform table and release notes for your distribution]. Switching RMW without recompiling is one of the main reasons to benchmark inside ROS 2: the application stays fixed and only the middleware changes.

### Selection Criteria in Detail

#### QoS Fit

QoS policies decide whether a stream behaves correctly under loss, late joiners, and slow consumers. Check that each stream's required behavior has a native mapping:

| Stream type | Typical QoS intent |
| --- | --- |
| Sensor stream (lidar, camera) | Best effort, volatile, small history depth: drop old data rather than block |
| Command stream | Reliable, small history depth, optionally a deadline to detect staleness |
| Configuration/state (latched) | Reliable, transient-local durability so late joiners receive the last value |
| Heartbeat/liveness | Liveliness policy or application-level heartbeat with timeout |

If a candidate lacks a policy you need, you must implement it at the application layer. Include that cost in the comparison.

#### Discovery and Scalability

In simple full-mesh discovery, every participant discovers every other participant, so the number of participant pairs grows as:

$$P(N) = \frac{N(N-1)}{2}$$

For $N = 150$ participants that is $11{,}175$ pairs, each exchanging endpoint information. Discovery traffic and startup time therefore grow faster than linearly. Mitigations include a centralized discovery server, static peer lists, a routed fabric, or splitting systems into domains. Measure discovery time and discovery bandwidth at your expected scale, not only steady-state latency.

#### Network Environment

- **Wired LAN, single subnet:** multicast discovery usually works.
- **Wi-Fi:** multicast is often rate-limited or dropped by access points, so discovery can be slow or unreliable. Prefer unicast discovery, a discovery server, or a routed protocol.
- **WAN/NAT/cloud:** peer-to-peer multicast does not traverse these. Use a router-based or brokered approach.

#### Data Path Efficiency

The cost of moving a message has several components:

- **Serialization:** converting the in-memory type to bytes (CDR, Protobuf, JSON, CBOR).
- **Copies:** user buffer to middleware buffer to socket buffer to network card and back.
- **Fragmentation:** large messages split into UDP datagram fragments, where one lost fragment can lose the whole message on a best-effort stream.
- **Kernel/network stack traversal**, avoided by shared-memory transports.

For large fixed-size data on one host, zero-copy delivery through loaned messages (a publisher borrows a middleware-owned buffer, fills it, and publishes it without copying) can remove most of the per-message copy cost. This requires fixed-size ("plain") message types and middleware and transport support [Unverified: support varies by RMW and version].

#### Security

Compare the following across candidates:

- Authentication method (certificates, tokens, mutual TLS).
- Encryption of data in transit.
- Access control granularity (per topic, per participant, per domain).
- Key and certificate management effort.
- Measurable overhead of enabling security, which should be benchmarked with security on.

#### Operational Maturity

Weigh the following (a large share of cost over a system's lifetime sits here, not in raw speed):

- Introspection and debugging tools.
- Record and replay support.
- Quality of documentation and the error messages seen during misconfiguration.
- Release cadence, long-term support, and community or vendor responsiveness.
- Licensing terms and any commercial support options.

### Benchmark Design

#### Principles

1. **Representative workloads:** use your real message types, sizes, rates, and topology. Synthetic "hello world" strings hide serialization and fragmentation costs.
2. **One variable at a time:** change only the middleware (or only one tuning knob) between runs.
3. **Control the environment:** fixed hardware, kernel, CPU frequency policy, network, and software versions, all recorded.
4. **Open-loop load generation:** send at a fixed schedule independent of receipt, so slow responses are not hidden (see Coordinated Omission below).
5. **Enough samples:** tail percentiles need large sample counts.
6. **Repeat and report variation:** multiple independent runs with confidence intervals.

#### Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| **One-way latency** | $L = t_{\text{recv}} - t_{\text{send}}$ | Needs a shared clock (same host, or PTP-synchronized hosts) |
| **Round-trip time (RTT)** | Time for a ping to be echoed back | Needs only one clock; one-way latency is estimated as $\hat{L} \approx \text{RTT}/2$, which assumes a symmetric path |
| **Throughput** | $B = \dfrac{n \cdot s}{T}$ for $n$ messages of $s$ bytes over time $T$ | Report both message rate and byte rate |
| **Loss rate** | $\dfrac{n_{\text{sent}} - n_{\text{received}}}{n_{\text{sent}}}$ | Meaningful for best-effort streams |
| **Jitter** | Standard deviation of latency, or the spread $p_{99} - p_{50}$ | Also measure period jitter of received messages |
| **Period jitter** | $\Delta t_k = t_k - t_{k-1}$ compared with the nominal period | Relevant for cyclic control and sensor streams |
| **Discovery time** | Time from endpoint creation to first successful match | Measure at scale |
| **CPU and memory** | Per-process utilization and resident memory | Sample over the whole run |
| **Max sustainable rate** | Highest rate with loss below a threshold and bounded latency | Find by stepping the offered load |

#### Measurement Points

The one-way latency of a message decomposes into stages, and instrumenting where time is spent helps explain results, not only rank them:

$$L = L_{\text{ser}} + L_{\text{queue}} + L_{\text{tx}} + L_{\text{net}} + L_{\text{rx}} + L_{\text{deser}} + L_{\text{sched}}$$

Here $L_{\text{sched}}$ is the delay before the receiving thread actually runs the callback, which is often the dominant tail contributor on a non-real-time OS.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" role="img" aria-labelledby="mp1">
<title id="mp1">Latency Measurement Points (svg_diagram)</title>
<rect x="1" y="1" width="898" height="248" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Latency Measurement Points (svg_diagram)</text>
<rect x="20" y="60" width="115" height="60" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="77" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Publisher</text>
<text x="77" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">application</text>
<rect x="165" y="60" width="115" height="60" rx="6" fill="#eaf7ea" stroke="#2f855a" />
<text x="222" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Serialize</text>
<text x="222" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">+ queue</text>
<rect x="310" y="60" width="115" height="60" rx="6" fill="#fff5c2" stroke="#b7791f" />
<text x="367" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Transport</text>
<text x="367" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">UDP / TCP / SHM</text>
<rect x="455" y="60" width="115" height="60" rx="6" fill="#fdf1e3" stroke="#c05621" />
<text x="512" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Receive</text>
<text x="512" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">+ reassemble</text>
<rect x="600" y="60" width="115" height="60" rx="6" fill="#eaf7ea" stroke="#2f855a" />
<text x="657" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Deserialize</text>
<text x="657" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">+ dispatch</text>
<rect x="745" y="60" width="135" height="60" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="812" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Subscriber</text>
<text x="812" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">callback runs</text>
<line x1="135" y1="90" x2="165" y2="90" stroke="#333333" stroke-width="2" />
<line x1="280" y1="90" x2="310" y2="90" stroke="#333333" stroke-width="2" />
<line x1="425" y1="90" x2="455" y2="90" stroke="#333333" stroke-width="2" />
<line x1="570" y1="90" x2="600" y2="90" stroke="#333333" stroke-width="2" />
<line x1="715" y1="90" x2="745" y2="90" stroke="#333333" stroke-width="2" />
<line x1="77" y1="125" x2="77" y2="160" stroke="#555555" stroke-dasharray="4 3" />
<text x="77" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T0: stamp taken</text>
<line x1="222" y1="125" x2="222" y2="160" stroke="#555555" stroke-dasharray="4 3" />
<text x="222" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T1: publish() returns</text>
<line x1="367" y1="125" x2="367" y2="160" stroke="#555555" stroke-dasharray="4 3" />
<text x="367" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T2: on the wire</text>
<line x1="512" y1="125" x2="512" y2="160" stroke="#555555" stroke-dasharray="4 3" />
<text x="512" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T3: received</text>
<line x1="657" y1="125" x2="657" y2="160" stroke="#555555" stroke-dasharray="4 3" />
<text x="657" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T4: decoded</text>
<line x1="812" y1="125" x2="812" y2="160" stroke="#555555" stroke-dasharray="4 3" />
<text x="812" y="178" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">T5: callback entry</text>
<text x="450" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">Application-level latency = T5 - T0. Internal stamps (T1 to T4) need middleware tracing support.</text>
</svg>

Application-level latency ($T_5 - T_0$) is what the system experiences and is the primary figure for comparison. Intermediate stamps require tracing support in the middleware, for example via LTTng-based tracing in ROS 2 (`ros2_tracing`).

#### Open-Loop vs. Closed-Loop Load and Coordinated Omission

A **closed-loop** benchmark sends the next message only after the previous one completes. If the system stalls for one second, the benchmark simply sends fewer messages during that second. The stall is under-represented in the data, a distortion known as **coordinated omission**. An **open-loop** benchmark sends on a fixed schedule regardless of responses and measures each message against its *intended* send time, so stalls show up as many delayed samples.

For control and sensor pipelines, which run on timers, open-loop is the realistic model.

#### Workload Matrix

Define a matrix and run every cell for every candidate:

| Axis | Values to cover |
| --- | --- |
| **Payload size** | 64 B, 1 KB, 64 KB, 1 MB, plus your largest real message |
| **Publish rate** | 10 Hz, 100 Hz, 1 kHz, and the maximum you can sustain |
| **Topology** | 1 pub / 1 sub, 1 pub / N subs, N pubs / 1 sub, N pubs / N subs |
| **Locality** | Same process, same host, across a LAN, across Wi-Fi |
| **QoS** | Reliable and best effort, small and large history depth |
| **Security** | Disabled and enabled |
| **Background load** | Idle, CPU-loaded, network-loaded |

Large matrices explode quickly, so prune with the gates and run the full matrix only for finalists.

#### Statistical Treatment

**Warm-up and steady state.** Discard the first part of each run (discovery, cache warming, frequency scaling). Verify steady state by plotting latency versus time.

**Use percentiles, not means.** Latency distributions are right-skewed with heavy tails, so the mean and standard deviation misrepresent them. Report the median, p95, p99, p99.9, and the maximum.

**Required sample count.** To observe at least $k$ samples beyond the $p$-th quantile, you need roughly:

$$n \ge \frac{k}{1 - p}$$

For $p = 0.999$ and $k = 100$ you need $n \ge 100{,}000$ samples. At 100 Hz that is 1000 s (about 16.7 minutes) per run. Short runs cannot say anything reliable about p99.9.

**Confidence intervals.** Estimate the uncertainty of a percentile by bootstrap resampling the samples (or, better, resampling whole runs to capture run-to-run variation), then taking the 2.5th and 97.5th percentiles of the resampled statistic.

**Comparing candidates.** Overlapping confidence intervals mean the difference may not be real. For comparing two distributions, a non-parametric test such as the Mann-Whitney U test avoids assuming normality. Practical significance matters too: a 20 microsecond difference is irrelevant if your budget is 2 ms.

**Throughput capacity.** Using Little's law, the average number of messages in flight $N$ relates to arrival rate $\lambda$ and mean time in system $W$:

$$N = \lambda W$$

A sustained rate of $\lambda = 1000$ msg/s with a mean latency of $W = 2$ ms implies on average 2 messages in flight. When the offered rate exceeds the service rate, queues grow without bound and latency diverges, which is how the saturation point is detected.

#### Bandwidth Sanity Check

Before benchmarking, compute the raw bandwidth of each stream to see whether the network or the bus can carry it at all:

$$B = f \cdot s$$

**Example.** An uncompressed 1920x1080 RGB8 image is $1920 \times 1080 \times 3 = 6{,}220{,}800$ bytes. At $f = 30$ Hz:

$$B = 30 \times 6{,}220{,}800 = 186{,}624{,}000 \text{ B/s} \approx 1.49 \text{ Gbit/s}$$

That exceeds a 1 Gbit/s Ethernet link before any protocol overhead. No middleware choice fixes this, so compress the stream, reduce the resolution or rate, or move to a faster link.

### Environment Control

Results are only comparable if the environment is controlled and recorded. Typical Linux controls:

```bash
# Fix CPU frequency policy to reduce run-to-run variance
sudo cpupower frequency-set -g performance

# Pin processes to specific cores and set a real-time scheduling priority
taskset -c 2,3 chrt -f 50 ros2 run <pkg> <node>

# Raise socket buffer limits (relevant for large messages and high rates)
sudo sysctl -w net.core.rmem_max=2147483647
sudo sysctl -w net.core.rmem_default=2147483647

# Make IP fragment reassembly more tolerant for large UDP messages
sudo sysctl -w net.ipv4.ipfrag_time=3
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728
```

Record the following with every run:

- Hardware (CPU model, core count, NIC), kernel version, and kernel configuration (for example PREEMPT_RT or not).
- Middleware and RMW versions, plus the exact configuration files used.
- Compiler and build type (Release versus Debug changes results dramatically).
- Network topology, switch model, link speed, and MTU.
- Background load and any competing processes.

Randomize or interleave the order of candidates across repeated runs, because thermal state and background activity drift over time and can bias whichever candidate always runs last.

### Tooling

| Tool | Purpose |
| --- | --- |
| `ros2 topic hz`, `ros2 topic bw`, `ros2 topic delay` | Quick rate, bandwidth, and header-stamp delay checks |
| `ros2 topic info -v` | Inspect endpoint QoS and verify compatibility |
| Apex.AI `performance_test` | Configurable ROS 2 latency, throughput, and resource benchmark across RMW implementations [Unverified: command-line flags differ between versions] |
| `ros2_tracing` (LTTng) | Low-overhead tracing of publish, take, and callback events for latency decomposition |
| `iperf3`, `ping`, `tc netem` | Baseline network capacity, latency, and impairment emulation |
| `perf`, `htop`, `pidstat` | CPU, context-switch, and memory profiling |
| `cyclictest` | Measure the scheduling-latency floor of the OS and hardware |
| Wireshark / `tcpdump` | Inspect discovery traffic and verify what is on the wire |

**Always establish baselines.** Measure raw network RTT (`ping`) and OS scheduling latency (`cyclictest`) first. No middleware can beat these floors, and they tell you how much of a measured latency belongs to the middleware at all.

### Example: Selecting the RMW at Runtime in ROS 2

The same application can run on different RMW implementations by setting an environment variable, which makes A/B comparison straightforward:

```bash
# Check which RMW implementations are installed
ros2 doctor --report | grep -i middleware

# Run the same benchmark on each RMW implementation
for rmw in rmw_fastrtps_cpp rmw_cyclonedds_cpp rmw_zenoh_cpp; do
  echo "=== $rmw ==="
  RMW_IMPLEMENTATION=$rmw python3 pingpong.py \
      --payload 1024 --rate 100 --samples 100000 --out results_${rmw}.npy
done
```

Some implementations need extra setup. For example, `rmw_zenoh_cpp` expects a Zenoh router to be running, started in a separate terminal:

```bash
ros2 run rmw_zenoh_cpp rmw_zenohd
```

Package names, installation steps, and required companion processes differ between distributions and versions [Unverified: consult each RMW's documentation].

#### Tuning Knobs to Control

Transport and discovery settings often matter more than the choice of vendor. Compare candidates both with defaults and with documented, equivalent tuning, and report which is which.

Cyclone DDS shared-memory transport (illustrative; requires the iceoryx runtime and a matching build):

```xml
<CycloneDDS>
  <Domain id="any">
    <SharedMemory>
      <Enable>true</Enable>
      <LogLevel>info</LogLevel>
    </SharedMemory>
  </Domain>
</CycloneDDS>
```

```bash
export CYCLONEDDS_URI=file:///path/to/cyclonedds.xml
```

Fast DDS is configured through XML profiles pointed to by an environment variable:

```bash
export FASTRTPS_DEFAULT_PROFILES_FILE=/path/to/fastdds_profile.xml
```

XML element names and the set of supported transports vary by version [Unverified: check your installed version's documentation]. Restricting transports (for example, forcing UDP versus shared memory) is a common way to separate the effect of the transport from the effect of the middleware core.

### Example: Round-Trip Latency Harness

This Python harness measures open-loop RTT between a pinger and an echo node. It is illustrative. Python adds interpreter and GIL overhead that inflates tails, so for final measurements implement the same logic in C++ with a real-time executor configuration.

```python
# pingpong.py: open-loop RTT measurement for one RMW implementation
import argparse
import struct
import time

import numpy as np
import rclpy
from rclpy.executors import SingleThreadedExecutor
from rclpy.node import Node
from rclpy.qos import (QoSProfile, ReliabilityPolicy,
                       HistoryPolicy, DurabilityPolicy)
from std_msgs.msg import UInt8MultiArray

HDR = struct.Struct("<Qq")  # sequence number, send time in ns


def make_qos(reliable: bool, depth: int) -> QoSProfile:
    return QoSProfile(
        reliability=(ReliabilityPolicy.RELIABLE if reliable
                     else ReliabilityPolicy.BEST_EFFORT),
        durability=DurabilityPolicy.VOLATILE,
        history=HistoryPolicy.KEEP_LAST,
        depth=depth,
    )


class Echo(Node):
    def __init__(self, qos):
        super().__init__("echo")
        self.pub = self.create_publisher(UInt8MultiArray, "pong", qos)
        # Republish every received message unchanged
        self.create_subscription(UInt8MultiArray, "ping", self.pub.publish, qos)


class Pinger(Node):
    def __init__(self, qos, payload, rate_hz, total):
        super().__init__("pinger")
        self.pub = self.create_publisher(UInt8MultiArray, "ping", qos)
        self.create_subscription(UInt8MultiArray, "pong", self.on_pong, qos)
        self.pad = bytes(max(0, payload - HDR.size))
        self.total = total
        self.seq = 0
        self.rtt_ns = []
        self.create_timer(1.0 / rate_hz, self.tick)  # open-loop schedule

    def tick(self):
        if self.seq >= self.total:
            return
        msg = UInt8MultiArray()
        msg.data = HDR.pack(self.seq, time.monotonic_ns()) + self.pad
        self.pub.publish(msg)
        self.seq += 1

    def on_pong(self, msg):
        now = time.monotonic_ns()
        _, t_send = HDR.unpack(bytes(msg.data[:HDR.size]))
        self.rtt_ns.append(now - t_send)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--payload", type=int, default=1024)
    ap.add_argument("--rate", type=float, default=100.0)
    ap.add_argument("--samples", type=int, default=10000)
    ap.add_argument("--warmup", type=int, default=500)
    ap.add_argument("--reliable", action="store_true")
    ap.add_argument("--depth", type=int, default=10)
    ap.add_argument("--out", default="rtt.npy")
    a = ap.parse_args()

    rclpy.init()
    qos = make_qos(a.reliable, a.depth)
    pinger = Pinger(qos, a.payload, a.rate, a.samples + a.warmup)
    echo = Echo(qos)
    ex = SingleThreadedExecutor()
    ex.add_node(pinger)
    ex.add_node(echo)

    # Run until all messages are sent, then drain for a grace period
    while rclpy.ok() and pinger.seq < pinger.total:
        ex.spin_once(timeout_sec=0.01)
    t_end = time.monotonic() + 2.0
    while time.monotonic() < t_end:
        ex.spin_once(timeout_sec=0.01)

    rtt = np.array(pinger.rtt_ns[a.warmup:], dtype=np.int64) / 1e3  # microseconds
    sent = pinger.total - a.warmup
    loss = 1.0 - len(rtt) / max(1, sent)
    np.save(a.out, rtt)

    pct = np.percentile(rtt, [50, 95, 99, 99.9])
    print(f"samples={len(rtt)} loss={loss:.4%}")
    print(f"RTT us  p50={pct[0]:.1f} p95={pct[1]:.1f} "
          f"p99={pct[2]:.1f} p99.9={pct[3]:.1f} max={rtt.max():.1f}")

    ex.shutdown()
    pinger.destroy_node()
    echo.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Running both nodes in one process, as above, exercises the intra-process path of the middleware only if intra-process communication is enabled. In most RMW configurations the messages still traverse the middleware. To measure the inter-process path, run the echo node in a separate process, and to measure the network path, run it on a separate host (using PTP-synchronized clocks if you want one-way latency rather than RTT).

**Output**

The format below is the shape of the result. The numbers are placeholders, not measurements:

```text
samples=100000 loss=0.0000%
RTT us  p50=XXX.X p95=XXX.X p99=XXX.X p99.9=XXXX.X max=XXXX.X
```

### Example: Statistical Comparison of Two Runs

```python
# compare.py: percentile comparison with bootstrap confidence intervals
import sys

import numpy as np
from scipy.stats import mannwhitneyu

rng = np.random.default_rng(seed=42)


def bootstrap_ci(x, q, n_boot=2000, alpha=0.05):
    stats = np.empty(n_boot)
    for i in range(n_boot):
        resample = rng.choice(x, size=x.size, replace=True)
        stats[i] = np.percentile(resample, q)
    lo, hi = np.percentile(stats, [100 * alpha / 2, 100 * (1 - alpha / 2)])
    return lo, hi


a = np.load(sys.argv[1])
b = np.load(sys.argv[2])

for name, x in (("A", a), ("B", b)):
    print(name)
    for q in (50, 99, 99.9):
        lo, hi = bootstrap_ci(x, q)
        print(f"  p{q}: {np.percentile(x, q):9.1f} us   95% CI [{lo:.1f}, {hi:.1f}]")

u, p = mannwhitneyu(a, b, alternative="two-sided")
print(f"Mann-Whitney U p-value = {p:.3g}")
```

Plain bootstrap resampling of individual messages assumes independent samples. Latency samples are usually autocorrelated (a stall affects consecutive messages), so the intervals are optimistic. Resampling whole runs, or blocks of consecutive samples, is more defensible.

### Weighted Decision Matrix

After gates and benchmarks, score the surviving candidates. Normalize each criterion's measured value to a common scale $\hat{x}_{ij} \in [0, 1]$ or to a 1-5 rubric, then compute a weighted sum:

$$S_j = \sum_{i=1}^{m} w_i \, \hat{x}_{ij}, \qquad \sum_{i=1}^{m} w_i = 1$$

where $w_i$ is the weight of criterion $i$ and $\hat{x}_{ij}$ is candidate $j$'s normalized score on it. For a "lower is better" metric such as latency, min-max normalization is:

$$\hat{x}_{ij} = \frac{x_{\max,i} - x_{ij}}{x_{\max,i} - x_{\min,i}}$$

**Example** (hypothetical candidates and illustrative 1-5 scores):

| Criterion | Weight | Candidate A | Candidate B | Candidate C |
| --- | --- | --- | --- | --- |
| Tail latency (p99) | 0.25 | 4 | 5 | 3 |
| Throughput | 0.15 | 4 | 4 | 3 |
| Determinism/jitter | 0.15 | 3 | 4 | 3 |
| Ecosystem/interoperability | 0.15 | 5 | 3 | 4 |
| Operational tooling | 0.10 | 4 | 3 | 4 |
| Security features | 0.10 | 4 | 4 | 5 |
| Footprint | 0.10 | 3 | 4 | 5 |
| **Weighted score $S$** | 1.00 | **3.90** | **4.00** | **3.65** |

The scores of A and B are close. A margin that small should not be treated as a decision. Run a **sensitivity analysis**: perturb the weights (for example, sample them from a Dirichlet distribution centered on your estimates) many times and count how often each candidate ranks first. If the winner changes under plausible weight changes, the decision rests on judgment about priorities, not on the numbers, and that judgment should be made explicitly and recorded.

Scoring has real limits. A weighted sum lets a strength compensate for a serious weakness. Keep non-negotiable requirements as gates rather than heavily weighted scores.

### Selection and Benchmarking Process

```mermaid
flowchart TD
    A["Capture requirements and quantify budgets"] --> B["Separate hard gates from soft preferences"]
    B --> C["Shortlist candidates by category"]
    C --> D{"Passes all gates?"}
    D -- No --> E["Eliminate candidate"]
    D -- Yes --> F["Establish baselines: network RTT, cyclictest"]
    F --> G["Design workload matrix from real traffic"]
    G --> H["Run open-loop benchmarks, interleaved and repeated"]
    H --> I["Analyze percentiles with confidence intervals"]
    I --> J["Score with weighted matrix and sensitivity analysis"]
    J --> K{"Clear, stable winner?"}
    K -- No --> L["Prototype the top two in the real system"]
    L --> J
    K -- Yes --> M["Record decision, assumptions, and re-evaluation triggers"]
```

### Benchmark Pipeline Architecture

```mermaid
flowchart LR
    subgraph CFG["Configuration"]
        W["Workload definition: sizes, rates, topology"]
        Q["QoS and tuning profiles"]
    end
    subgraph RUN["Execution"]
        O["Orchestrator: launches runs in randomized order"]
        P["Publisher process"]
        S["Subscriber process"]
        M["Resource monitor: CPU, memory, network"]
    end
    subgraph OUT["Analysis"]
        R["Raw sample store"]
        T["Statistics: percentiles, bootstrap CI"]
        V["Report: tables and distributions"]
    end
    W --> O
    Q --> O
    O --> P
    O --> S
    O --> M
    P --> R
    S --> R
    M --> R
    R --> T
    T --> V
```

### Common Pitfalls

- **Benchmarking only the average:** hides the tail latency that actually causes control-loop deadline misses. Always report p99 and above.
- **Coordinated omission:** closed-loop tests under-report stalls. Use open-loop scheduling.
- **Tiny payloads and unrealistic rates:** a string of a few bytes at 10 Hz tells you nothing about image or point-cloud workloads.
- **Comparing tuned versus untuned:** giving one candidate expert tuning and another defaults invalidates the comparison. Either tune all equally or compare defaults only and label them so.
- **Debug builds:** unoptimized builds can change relative rankings. Benchmark Release (or RelWithDebInfo) builds.
- **Ignoring discovery:** steady-state results look excellent while startup takes minutes at fleet scale or on Wi-Fi.
- **Same-host results generalized to the network:** shared-memory wins on one host do not carry over to cross-host traffic.
- **Clock mismatch:** one-way latency across hosts without a synchronized clock (PTP) is meaningless. Use RTT instead.
- **Short runs:** a 30-second run cannot support a p99.9 claim.
- **Thermal and frequency drift:** CPU frequency scaling and thermal throttling bias later runs. Fix the governor and interleave candidates.
- **Over-trusting a single score:** weighted sums hide trade-offs. Keep gates explicit and test sensitivity.
- **Skipping the safety boundary:** general-purpose middleware must not be assumed to meet safety-function requirements. Safety communication should use channels designed and certified for that purpose.
- **Vendor benchmark reuse:** published numbers come from the vendor's hardware, workload, and tuning. Treat them as hints and reproduce them on your own system.

### Documenting the Decision

Record the decision so that it can be audited and revisited. A decision record (often called an architecture decision record) typically includes:

1. **Context:** the requirements, budgets, and constraints that drove the decision.
2. **Candidates considered** and the gates that eliminated some.
3. **Benchmark methodology and results**, including environment, versions, configurations, raw data location, and confidence intervals.
4. **Scoring and sensitivity analysis.**
5. **Decision and rationale**, including accepted trade-offs and known weaknesses.
6. **Mitigations** for those weaknesses (for example, application-level heartbeats where QoS is missing).
7. **Re-evaluation triggers:** conditions that should reopen the question, such as a fleet size above a threshold, a new network type, a major middleware release, or a change in the largest message size.

Isolating the middleware behind a thin abstraction layer in application code (for instance, using the RMW abstraction where available, or a small in-house interface elsewhere) keeps the cost of revisiting the decision bounded.

**Conclusion**

Middleware selection is an engineering decision under uncertainty. It works best as a staged filter. Quantified requirements define the gates, representative open-loop benchmarks with proper statistics measure the survivors, and a transparent weighted analysis with sensitivity testing turns the measurements into a decision. The result should be recorded together with its assumptions and the conditions under which it should be revisited.

**Next Steps**

- Build a reusable benchmark harness in C++ with the real message types and open-loop scheduling, and keep it in version control alongside results.
- Add automated regression benchmarks to continuous integration to detect latency regressions across middleware upgrades.
- Extend the workload matrix to security-enabled runs and impaired-network runs.

**Related Topics**

- QoS policy design and compatibility rules in DDS and ROS 2
- Discovery mechanisms: multicast, discovery server, static peers, routed fabrics
- Zero-copy and loaned-message transport with shared memory
- Real-time executors, scheduling, and PREEMPT_RT tuning
- Tracing and latency analysis with `ros2_tracing` and LTTng
- Time synchronization with PTP and clock-offset handling
- Data serialization formats: CDR, Protobuf, CBOR, FlatBuffers
- Network impairment emulation with `tc netem` for fault-injection testing
- Architecture decision records and technology re-evaluation practices