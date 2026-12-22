## Middleware Benchmarking Methodology


### Overview

Middleware benchmarking is the practice of measuring how a communication layer (publish/subscribe frameworks, message brokers, RPC stacks, or a robotics middleware such as a ROS 2 RMW implementation) behaves under a defined workload, in a controlled environment, with statistics that support a decision. A benchmark is an experiment, so it needs a question, controlled variables, a measurement procedure, and an analysis that separates real differences from noise.

Robotics and automation workloads make this harder. Control loops care about **tail latency and jitter** more than averages. Traffic is mixed (small high-rate control messages next to large sensor payloads). Many deployments run on constrained or shared hardware. Quality-of-service (QoS) settings, such as reliable versus best-effort delivery and history depth, change what is being measured, so two middleware products can only be compared when their semantics are aligned.

**Key Points**

- Start from a **decision or requirement**, such as "does the control topic meet a 1 kHz, 99.9th-percentile latency budget?", not from a tool. Derive metrics from the question.
- Report **distributions and tail percentiles** (p50, p90, p99, p99.9, max), never only the mean. Latency distributions are typically skewed and multimodal.
- Use an **open-loop load generator** driven by an intended-send schedule, and measure latency from the *intended* send time. A closed-loop generator hides stalls (**coordinated omission**).
- Control and record the environment: CPU frequency policy, core pinning, scheduler policy, network path, clock source, and software versions. Without that record a result is not reproducible.
- Use each **run** (not each message) as the unit of statistical replication. Messages inside a run are autocorrelated.
- Always measure a **raw baseline** (plain sockets, shared memory, or an empty callback) so middleware overhead can be quantified as a difference.
- Align semantics before comparing products: reliability, durability, history depth, serialization, threading model, transport, and security settings.
- Benchmark results describe one workload on one platform. Extrapolation to other hardware or load is an inference and should be labeled as such.

### Purposes and Threats to Validity

| Purpose | Typical question | Typical output |
| --- | --- | --- |
| Selection | Which middleware meets our latency and throughput needs? | Ranked comparison under stated workloads |
| Tuning | Which QoS and OS settings minimize tail latency? | Sensitivity analysis across factors |
| Regression detection | Did a commit slow down the transport? | Pass/fail against a stored baseline in CI |
| Capacity planning | How many nodes and what rate can one host sustain? | Saturation point and headroom |
| Fault characterization | How long does recovery take after loss or failover? | Recovery time distribution |

| Threat | Meaning | Mitigation |
| --- | --- | --- |
| Construct validity | The metric does not measure what the requirement cares about | Derive metrics from requirements; measure at the application boundary the robot code sees |
| Internal validity | Uncontrolled factors explain the difference (thermal throttling, background jobs, different defaults) | Control and log the environment; randomize run order; repeat |
| External validity | Results do not carry over to the real system | Use representative payloads, rates, topologies, and co-running load |
| Statistical validity | Too few samples or runs, wrong tests, averaged percentiles | Size runs from tail requirements; replicate runs; use nonparametric methods |
| Observer effect | Measurement code perturbs the system | Preallocated buffers, no logging in the hot path, dedicated cores |

### Goal-Driven Design (GQM)

The **Goal-Question-Metric** approach keeps a benchmark tied to a decision. Each goal is refined into questions, and each question into measurable metrics with a threshold or comparison.

```mermaid
flowchart LR
    G["Goal and questions (GQM)"] --> W["Workload and factors"]
    W --> E["Controlled environment"]
    E --> R["Warm-up and steady-state runs"]
    R --> A["Statistical analysis"]
    A --> P["Report with environment manifest"]
    A -- "unexplained variance" --> E
    P -- "new question" --> G
```

**Example**

| Level | Content |
| --- | --- |
| Goal | Choose a middleware for joint-state streaming and map distribution in a robot cell |
| Question Q1 | Does a 1 KiB control message at 1 kHz, one publisher to four subscribers across hosts, meet its latency budget? |
| Metric Q1 | p99.9 one-way latency over at least 60 s per run, at least 20 runs, loss ratio |
| Question Q2 | How much does bulk traffic degrade control latency? |
| Metric Q2 | Ratio of control-topic p99.9 with and without concurrent bulk traffic |
| Question Q3 | What is the maximum sustainable rate for 64 KiB messages? |
| Metric Q3 | Highest offered rate with loss at or below a threshold and p99 within an SLO |
| Question Q4 | How long does discovery take with 20 participants? |
| Metric Q4 | Time from last participant start until all expected matches exist, over 30 cold starts |

### Benchmark Taxonomy

| Type | Scope | What it isolates | Typical caveat |
| --- | --- | --- | --- |
| Micro-benchmark | One mechanism (serialization, a queue, a single call) | Cost of one component | Does not predict end-to-end behavior |
| Component benchmark | Middleware API between two endpoints | Transport and middleware overhead | Excludes application logic |
| End-to-end benchmark | Real application path (sensor to actuator) | System behavior including scheduling | Harder to attribute causes |
| Load / stress benchmark | Increasing offered load until degradation | Saturation point, queueing behavior | Results depend on generator quality |
| Soak (endurance) benchmark | Hours to days at steady load | Leaks, drift, thermal effects | Slow to run and analyze |
| Scalability benchmark | Varying publisher, subscriber, or node counts | Growth in cost with participants | Topology must be fixed and documented |
| Fault and recovery benchmark | Injected loss, delay, partitions, crashes | Resilience, recovery time | Fault model must be realistic |
| Discovery benchmark | Startup and matching | Time to full connectivity | Cold versus warm start differ |

### Metrics

#### Latency

One-way latency of message $i$ is

$$L_i=t^{rx}_i-t^{tx}_i$$

It is only meaningful when both timestamps come from the same clock or from clocks with a known, small offset. When sender and receiver are on different hosts without tight synchronization, a **round trip** is measured on one clock and halved:

$$\hat{L}=\frac{RTT}{2}, \qquad \text{error}=\frac{d_f-d_r}{2}$$

where $d_f$ and $d_r$ are the forward and return path delays. The estimate is exact only when the path is symmetric. Echo-side processing time must be subtracted or kept negligible.

| Measurement choice | Advantage | Limitation |
| --- | --- | --- |
| Same-host, same-clock one-way | No synchronization error | Skips the network and NIC |
| Cross-host RTT/2 | Single clock | Assumes symmetry; includes echo processing |
| Cross-host one-way with PTP hardware timestamping | True one-way latency | Needs PTP-capable NICs and switches, and the residual offset must be measured |
| Wire-level (NIC hardware timestamps) | Isolates network and kernel from middleware | Needs NIC support and a capture setup |

#### Jitter

Jitter has several definitions. State which one is used.

| Definition | Formula or description | Use |
| --- | --- | --- |
| Latency spread | Standard deviation or interquartile range of $L_i$ | General variability |
| Tail spread | $p99.9-p50$ | Real-time budgets |
| Period jitter | $J^{per}_k=\left\lvert (t_k-t_{k-1})-T\right\rvert$ for nominal period $T$ | Periodic publishers and control loops |
| Interarrival jitter (RFC 3550 estimator) | $J_i=J_{i-1}+\frac{\left\lvert D(i-1,i)\right\rvert-J_{i-1}}{16}$ with $D(i-1,i)=(R_i-R_{i-1})-(S_i-S_{i-1})$ | Streaming-style smoothed estimate |

Here $S_i$ and $R_i$ are send and receive timestamps of packet $i$. Unlike plain latency spread, the RFC 3550 estimator needs no clock synchronization because it uses only differences between consecutive packets.

#### Throughput and Goodput

| Quantity | Definition |
| --- | --- |
| Offered load | $\lambda_{off}$, the rate the generator is scheduled to send (messages/s) |
| Achieved rate | $\lambda_{ach}=N_{rx}/T_{steady}$ |
| Goodput | $G=\dfrac{8\,N_{rx}\,S_{payload}}{T_{steady}}$ bit/s |
| Wire efficiency | $\eta=\dfrac{S_{payload}}{S_{wire}}$ where $S_{wire}$ includes middleware, transport, IP, and link headers |

Report both message rate and byte rate. Small messages are limited by per-message cost, and large messages are limited by bandwidth and copies.

**Example:** a 1 KiB payload (1024 B) sent as roughly 1100 B on the wire has $\eta\approx0.93$. If one publisher serves 8 subscribers by unicast at 1000 msg/s, publisher egress is $8\times1000\times1100\times8=70.4$ Mbit/s. Multicast, broadcast, or shared memory can change this, depending on the implementation.

#### Loss and Delivery

$$\ell=1-\frac{N^{unique}_{rx}}{N_{tx}}$$

Count **unique sequence numbers** so duplicates do not mask loss. Also record reordering (sequence numbers arriving out of order) and duplicates. For a reliable QoS (the middleware retransmits lost messages), loss should be near zero and the cost shows up instead as **latency inflation in the tail**, so report percentiles for reliable runs too.

#### Resource Cost

| Metric | How to measure | Note |
| --- | --- | --- |
| CPU cost per message | $c=\dfrac{\Delta t_{cpu}}{N}$ from process CPU time (`perf stat`, `/proc/<pid>/stat`, cgroup accounting) | Utilization is $U=\lambda c$ |
| Peak and steady memory | RSS over time, allocator statistics | A positive slope over a soak run suggests a leak |
| Context switches, cache misses | `perf stat` counters | Explains tail behavior |
| Network counters | NIC and kernel statistics | Reveals drops outside the middleware |

**Example:** $c=15\ \mu s$ per message at $\lambda=20{,}000$ msg/s gives $U=15\times10^{-6}\times20{,}000=0.30$, meaning 30% of one core.

#### Discovery and Recovery

| Metric | Definition | Replication |
| --- | --- | --- |
| Discovery time | From start of the last participant until every expected endpoint pair is matched | At least 30 cold starts |
| Reconnection time | From fault removal (cable replugged, process restarted) to first delivered message | Repeat per fault type |
| Failover time | From failure of a primary to first message from a backup | Include detection timeout settings in the report |

#### Scalability

Vary one dimension at a time (publishers, subscribers, topics, or nodes) and plot a metric against it. Fit or at least inspect the growth shape. Linear growth in per-message cost with subscriber count suggests per-subscriber copies, and flat cost suggests multicast or shared-memory fan-out. Report the topology explicitly (1→N, N→1, N→N).

### Latency Anatomy

A message passes through several stages, and each can be timestamped. Application-level latency includes all of them. Attribution requires timestamps at stage boundaries.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" font-family="monospace" font-size="11">
<title>Latency Decomposition of One Message (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Latency Decomposition of One Message (svg_diagram)</text>
<rect x="26" y="70" width="108" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="97" text-anchor="middle" fill="currentColor">Serialize</text>
<text x="80" y="113" text-anchor="middle" fill="currentColor">and copy</text>
<rect x="146" y="70" width="108" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="200" y="97" text-anchor="middle" fill="currentColor">Middleware</text>
<text x="200" y="113" text-anchor="middle" fill="currentColor">send path</text>
<rect x="266" y="70" width="108" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="320" y="97" text-anchor="middle" fill="currentColor">OS stack</text>
<text x="320" y="113" text-anchor="middle" fill="currentColor">and NIC tx</text>
<rect x="386" y="70" width="108" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="440" y="97" text-anchor="middle" fill="currentColor">Wire and</text>
<text x="440" y="113" text-anchor="middle" fill="currentColor">switches</text>
<rect x="506" y="70" width="108" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="560" y="97" text-anchor="middle" fill="currentColor">NIC rx and</text>
<text x="560" y="113" text-anchor="middle" fill="currentColor">OS stack</text>
<rect x="626" y="70" width="108" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="680" y="90" text-anchor="middle" fill="currentColor">Middleware</text>
<text x="680" y="105" text-anchor="middle" fill="currentColor">receive,</text>
<text x="680" y="120" text-anchor="middle" fill="currentColor">deserialize, dispatch</text>
<line x1="26" y1="62" x2="26" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="140" y1="62" x2="140" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="260" y1="62" x2="260" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="380" y1="62" x2="380" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="500" y1="62" x2="500" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="620" y1="62" x2="620" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="734" y1="62" x2="734" y2="138" stroke="currentColor" stroke-dasharray="3 3" />
<text x="26" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T0</text>
<text x="140" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T1</text>
<text x="260" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T2</text>
<text x="380" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T3</text>
<text x="500" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T4</text>
<text x="620" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T5</text>
<text x="734" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">T6</text>
<line x1="26" y1="165" x2="734" y2="165" stroke="currentColor" stroke-width="1.5" />
<line x1="26" y1="159" x2="26" y2="171" stroke="currentColor" stroke-width="1.5" />
<line x1="734" y1="159" x2="734" y2="171" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="185" text-anchor="middle" fill="currentColor">Application-level latency: T0 to T6</text>
<line x1="26" y1="205" x2="380" y2="205" stroke="currentColor" stroke-width="1.5" />
<line x1="26" y1="199" x2="26" y2="211" stroke="currentColor" stroke-width="1.5" />
<line x1="380" y1="199" x2="380" y2="211" stroke="currentColor" stroke-width="1.5" />
<text x="203" y="225" text-anchor="middle" fill="currentColor">Sender software: T0 to T3</text>
<line x1="380" y1="205" x2="500" y2="205" stroke="currentColor" stroke-width="1.5" />
<line x1="500" y1="199" x2="500" y2="211" stroke="currentColor" stroke-width="1.5" />
<text x="440" y="225" text-anchor="middle" fill="currentColor">Wire: T3 to T4</text>
<line x1="500" y1="205" x2="734" y2="205" stroke="currentColor" stroke-width="1.5" />
<line x1="734" y1="199" x2="734" y2="211" stroke="currentColor" stroke-width="1.5" />
<text x="617" y="225" text-anchor="middle" fill="currentColor">Receiver software: T4 to T6</text>
<text x="380" y="252" text-anchor="middle" opacity="0.8" fill="currentColor">T3 and T4 need NIC hardware timestamps. T0 and T6 are application-level timestamps.</text>
</svg>

The total decomposes as

$$L=L_{ser}+L_{mw,tx}+L_{os,tx}+L_{net}+L_{os,rx}+L_{mw,rx}+L_{sched}$$

where $L_{sched}$ is any wait for the consumer thread to be scheduled. On a loaded system, $L_{sched}$ often dominates the tail. A benchmark that only reports $L$ cannot tell whether a slow p99.9 is the network, the kernel, or the middleware.

### Workload Design

#### Traffic Patterns

| Pattern | Description | Measures |
| --- | --- | --- |
| Ping-pong (closed loop) | Send, wait for echo, repeat | Unloaded round-trip latency |
| One-way stream (open loop) | Fixed-rate publisher, passive subscriber | Latency and loss at a given rate |
| Fan-out (1→N) | One publisher, N subscribers | Per-subscriber cost, egress scaling |
| Fan-in (N→1) | N publishers, one subscriber | Receiver contention, ordering, queueing |
| N→M mesh | Many-to-many | Scalability and discovery load |
| Request-reply | Client calls server, waits for response | Service-call latency and throughput |
| Mixed traffic | Small high-rate control stream plus bulk stream | Interference between traffic classes |
| Burst | Idle periods followed by high-rate bursts | Buffering, queue overflow, recovery |

#### Open-Loop Versus Closed-Loop Generation

In a **closed-loop** generator the next send waits for the previous response. It cannot overload the system and it slows down when the system stalls, so it under-samples exactly the bad moments. In an **open-loop** generator, sends follow a schedule independent of responses, so queues can build and the tail becomes visible. Use ping-pong for unloaded base latency and open-loop for everything involving load, saturation, or tails.

#### Factors and Design Matrix

| Factor | Typical levels |
| --- | --- |
| Payload size | 64 B, 1 KiB, 64 KiB, 1 MiB |
| Rate | 100 Hz, 1 kHz |
| Reliability QoS | best-effort, reliable |
| Topology | 1→1, 1→4, 4→1 |
| Placement | same host, cross-host |
| Middleware | candidate A, candidate B |

A full factorial design multiplies levels. For this table, $4\times2\times2\times3\times2=96$ configurations per middleware, so 192 in total.

**Example:** with 30 runs of 60 s each, the campaign takes $192\times30\times60=345{,}600$ s, which is 96 hours before setup overhead. With 10 runs for screening, $192\times10\times60=115{,}200$ s, or 32 hours. Reduce further with a fractional factorial design, by dropping factor combinations that no requirement uses, or by running full replication only for the configurations near a decision threshold.

#### Payload Guidelines

- Include a header with a sequence number and a send timestamp inside the payload. Use the same layout for every middleware under comparison.
- Fill the remainder with fixed pseudo-random bytes so compression or deduplication (where enabled) does not distort results.
- Use payload sizes that correspond to real messages, such as joint states, IMU samples, camera frames, or point clouds, and also report a size sweep that crosses the transport's fragmentation threshold.

### Measurement Techniques

#### Clocks

| Clock | Use | Caveat |
| --- | --- | --- |
| `CLOCK_MONOTONIC` / `std::chrono::steady_clock` | Interval measurement on one host | Not comparable across hosts |
| `CLOCK_REALTIME` / `system_clock` | Cross-host timestamps after synchronization | Can be stepped or slewed by time services; avoid for same-host intervals |
| TSC (`rdtsc`) | Very low-overhead timestamps | Needs an invariant TSC and per-core consistency [Unverified for any specific CPU] |
| NIC hardware clock | Wire-level timestamps | Needs driver and NIC support and a mapping to the host clock |

For cross-host one-way latency, synchronize with the **Precision Time Protocol (PTP)** using hardware timestamping where possible. Typical NTP accuracy on a LAN is far coarser than microsecond-scale latencies, so it is usually unsuitable for this purpose [Inference]. Measure the residual offset between hosts during the run (for example from the synchronization daemon's logs) and report it as a bound on one-way error.

#### Where to Place Timestamps

- **Application boundary:** timestamp immediately before the publish call and at the start of the receive callback. This is the latency application code experiences.
- **Inside the middleware:** tracing hooks (for example LTTng tracepoints in a ROS 2 stack) split time per layer.
- **Wire:** NIC or switch hardware timestamps isolate the network.

Always state which boundary a number refers to. Numbers from different boundaries cannot be compared.

#### Coordinated Omission

If a generator waits for a slow response before issuing the next request, the stall suppresses the very samples that would have been delayed. The recorded distribution then understates the tail. The fix is to compute latency from the **intended** send time:

$$L^{CO\text{-}safe}_i=t^{rx}_i-t^{intended}_i, \qquad t^{intended}_i=t_0+i\,T$$

where $T$ is the scheduled period. A message that should have been sent during a stall counts the stall as part of its latency, even if the sender actually sent it late.

**Example:** a 1 kHz open-loop run lasts 10 s (10,000 intended sends). One stall of 100 ms freezes the pipeline. Assume a base latency of about 0.1 ms. The table is derived by hand with the nearest-rank percentile definition, ignoring the base latency inside the stalled samples.

| Percentile | Naive measurement (closed loop, about 9,901 samples: 9,900 normal and 1 at 100 ms) | Intended-time measurement (10,000 samples: 9,900 normal and 100 stalled samples with latencies of about 1 to 100 ms) |
| --- | --- | --- |
| p99 | about 0.1 ms | about 0.1 ms (rank 9,900 is the last normal sample) |
| p99.5 | about 0.1 ms | about 50 ms |
| p99.9 | about 0.1 ms | about 90 ms |
| p99.99 | 100 ms | about 100 ms |
| max | 100 ms | about 100 ms |

The naive result reports a stall only at p99.99 and misses it at p99.9. The intended-time result shows that 1% of the schedule was affected. Histogram libraries such as HdrHistogram offer a correction routine that back-fills missed samples from an expected interval, but measuring from the intended time at the source is cleaner [Unverified for specific library versions].

#### Controlling the Observer Effect

- Record timestamps into **preallocated** arrays or histograms. No printing, logging, or allocation in the hot path.
- Run the generator and recorder on cores separate from the system under test where the topology allows, and check that the generator itself is not saturated (for example keep its CPU use well below one core).
- Keep embedded timestamps the same size and position for every middleware.
- Avoid command-line introspection tools (topic echo, monitor GUIs) during a measured run, because they add subscribers and load.
- In managed runtimes (JVM, Python, .NET), warm up for JIT and class loading, log garbage collection pauses, and be aware of interpreter locks.

### Test Environment Control

#### Host Configuration

```bash
# CPU frequency: fixed performance governor
sudo cpupower frequency-set -g performance

# Kernel boot parameters (example): isolate cores 2-3 from scheduler ticks and RCU callbacks
#   isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3

# Pin and prioritize the benchmark process (SCHED_FIFO priority 80)
sudo taskset -c 2,3 chrt -f 80 ./bench --config run.yaml

# Baseline OS scheduling latency on the same core, before measuring middleware
sudo cyclictest -m -p 95 -t 1 -a 2 -n -i 1000 -l 100000

# Socket buffers (example values; size to the workload)
sudo sysctl -w net.core.rmem_max=33554432 net.core.wmem_max=33554432
```

Exact flags, boot parameters, and defaults vary by distribution and kernel version. Other items to control: disable turbo boost or record it, set IRQ affinity for the NIC, disable power-saving states where tails matter, stop unrelated services, fix NIC offload settings (and record them), and confirm that no thermal throttling occurred (log CPU temperatures and frequencies).

A real-time kernel patch set (PREEMPT_RT) can reduce scheduling jitter. Whether it helps a particular middleware is an empirical question to benchmark, not an assumption.

#### Network

- Use a dedicated switch or VLAN for the test, with background traffic absent or deliberately injected.
- Fix MTU, link speed, flow control, and multicast configuration (such as IGMP snooping) and record them.
- For cross-host tests, record cable, NIC, and switch models. Same-host loopback tests skip the NIC and switch, so label them as such.
- Do not benchmark over Wi-Fi unless wireless is the target. Wireless adds variance that dominates the middleware effect.

#### Time Synchronization

```bash
# Illustrative linuxptp usage; options vary by version and hardware
sudo ptp4l -i eth0 -m -H           # hardware timestamping; one host acts as grandmaster
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

#### Environment Manifest

Store a machine-readable manifest with every run so results can be reproduced and audited.

```yaml
run_id: <timestamp>-<short-id>
benchmark_commit: <git sha of the benchmark repository>
middleware:
  name: <name>
  version: <version>
  build: Release
  config_file: configs/best_effort_tuned.xml
workload:
  pattern: one_to_four_open_loop
  rate_hz: 1000
  payload_bytes: 1024
  qos:
    reliability: best_effort
    history: keep_last
    depth: 1
  warmup_s: 10
  measure_s: 60
hosts:
  - role: publisher
    cpu: <model>
    governor: performance
    turbo: off
    isolated_cores: [2, 3]
    kernel: <version>
    nic: <model, speed, MTU, offload settings>
clock:
  within_host: CLOCK_MONOTONIC
  cross_host: PTP hardware timestamping
  measured_offset_bound_ns: <value from sync logs>
```

### Run Protocol

```mermaid
flowchart TD
    ORCH["Orchestrator: config, launch, seed, manifest"] --> LG["Load generator: open-loop scheduler"]
    ORCH --> SUT["System under test: middleware binding"]
    ORCH --> NOISE["Background load and fault injector"]
    LG --> SUT
    SUT --> SINK["Receiver and recorder"]
    SINK --> HIST["Preallocated sample buffer or histogram"]
    CLK["Time source: monotonic or PTP"] -.-> LG
    CLK -.-> SINK
    MON["System monitor: CPU, memory, NIC counters"] -.-> ORCH
    HIST --> STORE["Raw results store"]
    MON --> STORE
    STORE --> ANA["Analysis: percentiles, CIs, tests"]
```

#### Procedure for One Configuration

1. Reset state: restart processes, clear queues, and record environment counters.
2. Start receivers first, then wait for discovery or connection to complete (verify matches, do not sleep an arbitrary time).
3. **Warm-up** period: send at the target rate and discard samples (caches, JIT, connection setup, CPU frequency ramp).
4. **Measurement window**: fixed duration at steady state.
5. **Drain**: stop sending and wait for in-flight messages (bounded timeout) so tail samples and loss counts are complete.
6. Save raw samples and a summary together with the manifest.
7. Randomize or interleave run order across configurations so slow drift (temperature, other users of the network) does not align with one configuration.

#### Choosing Duration and Repetitions

To observe a percentile $q$ with at least $k$ samples beyond it, a run needs

$$N\ge\frac{k}{1-q}$$

**Example:** for $q=0.999$ and $k=10$, $N\ge10{,}000$. At 1 kHz that is 10 s, so a 60 s run provides 60,000 samples and about 60 samples beyond p99.9. For $q=0.9999$ with $k=10$, $N\ge100{,}000$, which is 100 s at 1 kHz. With the nearest-rank definition, a sample of $N$ messages cannot distinguish p99.99 from the maximum when $N<10{,}000$, and p99 from the maximum when $N<100$.

Use at least 20 to 30 independent runs per configuration when comparing alternatives. This is a common rule of thumb [Inference]. More are needed when run-to-run variance is large. Each run is one observation of the statistic of interest (for example one p99.9 value).

### Statistical Analysis

#### Summarizing Distributions

| Statistic | Why |
| --- | --- |
| Median (p50) | Typical behavior |
| p90, p99 | Frequent outliers |
| p99.9, p99.99, max | Real-time and safety-relevant tails (only with enough samples) |
| Interquartile range | Robust spread |
| CCDF on a log scale | Shows tail shape across several decades |
| Histogram with log-spaced buckets (for example HdrHistogram-style) | Compact, mergeable, bounded relative error |

The mean and standard deviation are poor summaries of skewed, heavy-tailed latency. A mean can sit far above the median because of a few outliers.

**Example:** percentiles on 20 latency samples, using the nearest-rank definition (rank $=\lceil p\,n/100\rceil$):

```python
import math

samples_us = [101, 103, 104, 104, 105, 106, 106, 107, 108, 108,
              109, 110, 111, 112, 114, 118, 125, 140, 310, 1200]

def nearest_rank(sorted_vals, p):
    n = len(sorted_vals)
    rank = max(1, min(n, math.ceil(p * n / 100)))
    return sorted_vals[rank - 1]

for p in (50, 90, 95, 99, 100):
    print(f"p{p}: {nearest_rank(samples_us, p)} us")
print(f"mean: {sum(samples_us) / len(samples_us):.2f} us")
```

**Output**

The values below were derived by hand from the listing (the list is already sorted), not captured from a run.



```
p50: 108 us
p90: 140 us
p95: 310 us
p99: 1200 us
p100: 1200 us
mean: 175.05 us
```

The mean (175.05 µs) is about 62% above the median (108 µs) because of two slow samples. With only 20 samples, p99 and the maximum coincide, so p99 carries no information beyond the single worst sample.

#### Combining Samples and Runs

- **Do not average percentiles across runs** and call the result the percentile of the whole experiment. Percentiles are not additive.
- To report a pooled percentile, **merge the runs' histograms** (or concatenate raw samples from equal-length runs) and compute it once.
- To report run-to-run variability, keep one statistic per run and describe the distribution of those values (median and a confidence interval).

#### Dependence Within a Run

Consecutive latencies are correlated (queues, scheduler state, cache state). Treating $n$ messages as $n$ independent observations overstates confidence. An approximate effective sample size is

$$n_{eff}\approx\frac{n}{1+2\sum_{k\ge1}\rho_k}$$

where $\rho_k$ is the lag-$k$ autocorrelation. The practical remedy is to use **per-run statistics** as the replicated unit.

#### Confidence Intervals

For a mean of per-run values with $n$ runs, sample standard deviation $s$, and Student's $t$ quantile:

$$\bar{x}\pm t_{1-\alpha/2,\,n-1}\,\frac{s}{\sqrt{n}}$$

**Example:** $n=30$ runs, $\bar{x}=108\ \mu s$, $s=6\ \mu s$. Then $s/\sqrt{n}=6/5.477=1.095$, and with $t_{0.975,29}=2.045$ the half-width is $1.095\times2.045=2.24$. The 95% interval is about $[105.8,\ 110.2]\ \mu s$.

For percentiles and other non-normal statistics, use a **bootstrap** over runs: resample the per-run values with replacement many times, compute the statistic each time, and take the 2.5% and 97.5% quantiles of the resampled statistics.

#### Comparing Two Configurations

| Tool | Purpose |
| --- | --- |
| Mann-Whitney U test | Nonparametric test on two sets of per-run statistics; does not assume normality |
| Hodges-Lehmann estimator | Typical shift between A and B: the median of all pairwise differences $a_i-b_j$ |
| Cliff's delta | Effect size: $\delta=\dfrac{\#(a>b)-\#(a<b)}{n_an_b}$, ranging from $-1$ to $1$ |
| Bootstrap CI of the difference | Uncertainty of the shift |

Report the effect size and its interval, not only a p-value. When many comparisons are made, adjust for multiple testing or state that the analysis is exploratory. A statistically significant difference can be operationally irrelevant, so compare it with the requirement's tolerance.

### Load Curves and Capacity

Sweep the offered load in steps (for example 10% increments up to and beyond the expected limit), run each step for a full measurement window, and plot latency percentiles and loss against offered load. Latency typically stays flat and then rises steeply near saturation (the "knee"). **Sustainable capacity** is the highest offered rate at which loss stays below a threshold and a chosen percentile stays within an SLO.

A simple model explains the shape. For an M/M/1 queue (Poisson arrivals, exponential service, one server) with service rate $\mu$ and arrival rate $\lambda$, the mean time in system is

$$W=\frac{1}{\mu-\lambda}$$

and utilization is $\rho=\lambda/\mu$. Real middleware is not M/M/1 [Inference], but the hockey-stick shape is generic.

**Example:** $\mu=10{,}000$ msg/s.

| Offered load $\lambda$ (msg/s) | Utilization | Mean time in system (µs) |
| --- | --- | --- |
| 1,000 | 0.10 | 111 |
| 5,000 | 0.50 | 200 |
| 8,000 | 0.80 | 500 |
| 9,000 | 0.90 | 1,000 |
| 9,500 | 0.95 | 2,000 |
| 9,900 | 0.99 | 10,000 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" font-family="monospace" font-size="11">
<title>Latency Versus Offered Load, M/M/1 Illustration (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Latency Versus Offered Load, M/M/1 Illustration (svg_diagram)</text>
<line x1="60" y1="60" x2="60" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="300" x2="640" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="55" y1="300" x2="60" y2="300" stroke="currentColor" />
<line x1="55" y1="180" x2="60" y2="180" stroke="currentColor" />
<line x1="55" y1="60" x2="60" y2="60" stroke="currentColor" />
<text x="50" y="304" text-anchor="end" fill="currentColor">100</text>
<text x="50" y="184" text-anchor="end" fill="currentColor">1,000</text>
<text x="50" y="64" text-anchor="end" fill="currentColor">10,000</text>
<text x="14" y="185" transform="rotate(-90 14 185)" text-anchor="middle" fill="currentColor">mean time in system (µs, log scale)</text>
<line x1="60" y1="300" x2="60" y2="306" stroke="currentColor" />
<line x1="176" y1="300" x2="176" y2="306" stroke="currentColor" />
<line x1="292" y1="300" x2="292" y2="306" stroke="currentColor" />
<line x1="408" y1="300" x2="408" y2="306" stroke="currentColor" />
<line x1="524" y1="300" x2="524" y2="306" stroke="currentColor" />
<line x1="640" y1="300" x2="640" y2="306" stroke="currentColor" />
<text x="60" y="320" text-anchor="middle" fill="currentColor">0</text>
<text x="176" y="320" text-anchor="middle" fill="currentColor">2,000</text>
<text x="292" y="320" text-anchor="middle" fill="currentColor">4,000</text>
<text x="408" y="320" text-anchor="middle" fill="currentColor">6,000</text>
<text x="524" y="320" text-anchor="middle" fill="currentColor">8,000</text>
<text x="640" y="320" text-anchor="middle" fill="currentColor">10,000</text>
<text x="350" y="342" text-anchor="middle" fill="currentColor">offered load (msg/s)</text>
<line x1="640" y1="60" x2="640" y2="300" stroke="currentColor" stroke-dasharray="5 4" />
<text x="636" y="76" text-anchor="end" fill="currentColor">service rate 10,000 msg/s</text>
<line x1="60" y1="180" x2="640" y2="180" stroke="currentColor" stroke-dasharray="2 4" opacity="0.7" />
<text x="70" y="174" fill="currentColor">illustrative 1 ms SLO</text>
<polyline points="60,300 118,294.5 176,288.4 234,281.4 350,263.9 466,237.3 524,216.1 582,180 611,143.9 622.6,117.3 634.2,60" fill="none" stroke="currentColor" stroke-width="2.5" />
<circle cx="582" cy="180" r="3.5" fill="currentColor" />
<text x="575" y="196" text-anchor="end" fill="currentColor">SLO crossed at 9,000</text>
<text x="350" y="366" text-anchor="middle" opacity="0.8" fill="currentColor">Analytical M/M/1 curve with service rate 10,000 msg/s. Real middleware deviates from this model.</text>
</svg>

Measured load curves have the same character, so capacity statements should always come with the SLO, for example "up to 9,000 msg/s at mean latency of 1 ms". The mean of an M/M/1 queue understates the tail. Tail percentiles rise earlier and faster.

**Little's law** relates average in-flight messages $\bar{N}$ to throughput and latency:

$$\bar{N}=\lambda\,\bar{W}$$

**Example:** $\lambda=6000$ msg/s and $\bar{W}=200\ \mu s$ give $\bar{N}=6000\times200\times10^{-6}=1.2$ messages in flight on average. This is a quick check for queue and history-depth sizing and for validating that measured rate and latency are consistent.

### Interference, Fault, and Stress Tests

| Test | Setup | Metric |
| --- | --- | --- |
| Noisy neighbor | Run the control stream (small, high rate) alone, then with concurrent bulk traffic (for example images or point clouds) | Ratio of control-stream p99.9 with and without bulk traffic |
| CPU contention | Run a CPU burner on non-isolated cores or the same cores | Tail inflation, scheduling jitter |
| Network impairment | Inject delay, jitter, and loss | Latency, loss, recovery for reliable and best-effort QoS |
| Burst | Idle then burst above steady capacity | Drops, queue growth, recovery time |
| Process restart | Kill and restart publisher or subscriber | Reconnection time, loss window |
| Partition | Disconnect a link for a fixed time | Time to resume, backlog behavior |

```bash
# Linux netem on the egress interface: 5 ms delay, 1 ms jitter, 1% loss
sudo tc qdisc add dev eth0 root netem delay 5ms 1ms loss 1%
# Change parameters between runs
sudo tc qdisc change dev eth0 root netem delay 5ms 1ms loss 2%
# Remove the impairment
sudo tc qdisc del dev eth0 root
```

Netem acts on outgoing traffic of the interface it is applied to, so apply it on both ends for symmetric impairment. Interface names are placeholders. Record the impairment parameters in the manifest.

### Tooling

| Tool | Role | Note |
| --- | --- | --- |
| `performance_test` (ROS 2 ecosystem) | Latency, throughput, CPU, and memory across RMW implementations | Check current feature set and supported middleware [Unverified] |
| `ros2_tracing` with LTTng | Per-layer tracepoints in a ROS 2 stack | Requires a tracing-enabled build [Unverified for specific distributions] |
| HdrHistogram | Mergeable histogram with bounded relative error | Use for recording latencies without storing every sample |
| `iperf3`, `netperf` | Raw network throughput and latency baseline | Run before the middleware |
| `cyclictest` | OS scheduling latency baseline | Run on the same cores as the benchmark |
| `perf`, `perf stat`, eBPF tools | CPU counters, context switches, off-CPU analysis | Explains tail events |
| Wireshark / `tcpdump` | Wire-level inspection of traffic | Verify packet sizes, rates, retransmissions |
| `tc netem` | Network fault injection | See above |
| `wrk2` and similar | Constant-throughput HTTP load with coordinated-omission-aware latency | Relevant when the middleware is HTTP-based |
| OpenMessaging-style benchmarks | Broker-style messaging systems | Check suitability for your protocol [Unverified] |

Prefer an established, documented tool as a cross-check even if a custom harness is needed for the actual application workload. Disagreement between the two points to a methodology bug.

### Reference Harness

The C++ program below is **illustrative**. It demonstrates an open-loop, intended-time schedule, preallocated sample buffers, and tail reporting against a stand-in transport (an in-process queue). To benchmark a real middleware, replace `LoopbackTransport` with publish and subscribe calls of the candidate. Because sender and receiver share one process and one clock here, it measures no network or serialization cost. Build with `g++ -std=c++17 -O2 -pthread`.

```cpp
#include <algorithm>
#include <chrono>
#include <cmath>
#include <condition_variable>
#include <cstdint>
#include <cstdio>
#include <deque>
#include <mutex>
#include <thread>
#include <vector>

using Clock = std::chrono::steady_clock;

static int64_t now_ns() {
    return std::chrono::duration_cast<std::chrono::nanoseconds>(
               Clock::now().time_since_epoch()).count();
}

struct Message {
    uint64_t seq;
    int64_t  intended_ns;  // time the schedule said to send
    int64_t  actual_ns;    // time send() was really called
};

// Stand-in for a middleware binding (publish and subscribe calls).
class LoopbackTransport {
public:
    void send(const Message& m) {
        {
            std::lock_guard<std::mutex> lk(mu_);
            q_.push_back(m);
        }
        cv_.notify_one();
    }
    bool recv(Message& out, std::chrono::milliseconds timeout) {
        std::unique_lock<std::mutex> lk(mu_);
        if (!cv_.wait_for(lk, timeout, [this] { return !q_.empty(); })) return false;
        out = q_.front();
        q_.pop_front();
        return true;
    }
private:
    std::mutex mu_;
    std::condition_variable cv_;
    std::deque<Message> q_;
};

// Nearest-rank percentile on a sorted vector (floating-point rounding can shift a rank by one).
static int64_t percentile_sorted(const std::vector<int64_t>& v, double p) {
    if (v.empty()) return 0;
    size_t rank = static_cast<size_t>(std::ceil(p / 100.0 * static_cast<double>(v.size())));
    rank = std::max<size_t>(1, std::min(rank, v.size()));
    return v[rank - 1];
}

int main() {
    const int64_t rate_hz = 1000, duration_s = 10, warmup_s = 2;
    const int64_t period_ns = 1'000'000'000LL / rate_hz;
    const uint64_t total  = static_cast<uint64_t>(rate_hz * (duration_s + warmup_s));
    const uint64_t warmup = static_cast<uint64_t>(rate_hz * warmup_s);

    LoopbackTransport tp;
    std::vector<int64_t> from_intended, from_actual;
    from_intended.reserve(total);   // preallocated: no allocation in the hot path
    from_actual.reserve(total);

    std::thread receiver([&] {
        Message m{};
        uint64_t got = 0;
        while (got < total && tp.recv(m, std::chrono::milliseconds(2000))) {
            const int64_t t = now_ns();
            ++got;
            if (m.seq >= warmup) {
                from_intended.push_back(t - m.intended_ns);  // coordinated-omission-safe
                from_actual.push_back(t - m.actual_ns);      // service latency only
            }
        }
    });

    const int64_t t0 = now_ns() + 200'000'000LL;  // first intended send 200 ms from now
    for (uint64_t i = 0; i < total; ++i) {
        const int64_t intended = t0 + static_cast<int64_t>(i) * period_ns;
        // Wait until the intended time. If already late, send immediately and keep the
        // schedule: never skip or re-base it, so a stall is charged to later messages.
        std::this_thread::sleep_until(Clock::time_point(
            std::chrono::duration_cast<Clock::duration>(std::chrono::nanoseconds(intended))));
        tp.send(Message{i, intended, now_ns()});
    }
    receiver.join();

    std::sort(from_intended.begin(), from_intended.end());
    std::sort(from_actual.begin(), from_actual.end());

    auto report = [](const char* name, const std::vector<int64_t>& v) {
        const double max_us = v.empty() ? 0.0 : static_cast<double>(v.back()) / 1e3;
        std::printf("%-14s n=%zu  p50=%.1f us  p99=%.1f us  p99.9=%.1f us  max=%.1f us\n",
                    name, v.size(),
                    static_cast<double>(percentile_sorted(v, 50.0)) / 1e3,
                    static_cast<double>(percentile_sorted(v, 99.0)) / 1e3,
                    static_cast<double>(percentile_sorted(v, 99.9)) / 1e3,
                    max_us);
    };
    report("from intended", from_intended);
    report("from actual", from_actual);
    return 0;
}
```

The "from intended" figures are never smaller than the "from actual" figures. The gap between them is the time the sender spent behind schedule, which a closed-loop harness would silently discard. Results from this program depend on the machine and will vary between runs.

### Analysis Script

The script below compares two configurations from per-run latency files (one latency in microseconds per line, one file per run) using per-run p99 values, a bootstrap interval, the Mann-Whitney U test, the Hodges-Lehmann shift, and Cliff's delta. Requires NumPy and SciPy.

```python
#!/usr/bin/env python3
"""compare_runs.py A_run*.txt -- B_run*.txt"""
import math
import sys

import numpy as np
from scipy import stats


def nearest_rank(sorted_vals, p):
    n = len(sorted_vals)
    rank = max(1, min(n, math.ceil(p * n / 100.0)))
    return sorted_vals[rank - 1]


def per_run_stat(latencies_us, p, warmup_frac=0.1):
    # A time-based warm-up cut is preferable; a fraction is used here for brevity.
    x = np.asarray(latencies_us, dtype=float)
    x = np.sort(x[int(len(x) * warmup_frac):])
    return float(nearest_rank(x, p))


def bootstrap_ci(values, stat=np.median, n_boot=10_000, alpha=0.05, seed=12345):
    rng = np.random.default_rng(seed)
    v = np.asarray(values, dtype=float)
    boots = np.empty(n_boot)
    for b in range(n_boot):
        boots[b] = stat(rng.choice(v, size=v.size, replace=True))
    lo, hi = np.quantile(boots, [alpha / 2, 1 - alpha / 2])
    return float(lo), float(hi)


def hodges_lehmann(a, b):
    return float(np.median(np.subtract.outer(np.asarray(a), np.asarray(b))))


def cliffs_delta(a, b):
    d = np.subtract.outer(np.asarray(a), np.asarray(b))
    return float(((d > 0).sum() - (d < 0).sum()) / d.size)


def main(paths_a, paths_b, p=99.0):
    a = [per_run_stat(np.loadtxt(f), p) for f in paths_a]
    b = [per_run_stat(np.loadtxt(f), p) for f in paths_b]
    u = stats.mannwhitneyu(a, b, alternative="two-sided")
    lo_a, hi_a = bootstrap_ci(a)
    lo_b, hi_b = bootstrap_ci(b)
    print(f"A: runs={len(a)} median p{p:g}={np.median(a):.1f} us  95% CI [{lo_a:.1f}, {hi_a:.1f}]")
    print(f"B: runs={len(b)} median p{p:g}={np.median(b):.1f} us  95% CI [{lo_b:.1f}, {hi_b:.1f}]")
    print(f"Mann-Whitney U={u.statistic:.1f}  p-value={u.pvalue:.4g}")
    print(f"Hodges-Lehmann shift (A - B): {hodges_lehmann(a, b):.1f} us")
    print(f"Cliff's delta (A vs B): {cliffs_delta(a, b):.3f}")


if __name__ == "__main__":
    args = sys.argv[1:]
    sep = args.index("--")
    main(args[:sep], args[sep + 1:])
```

### Worked Example: Control Topic Comparison

**Scenario:** a robot cell needs a middleware for a 1 kHz joint-state stream (1 KiB messages, one publisher to four subscribers on two hosts) plus an occasional 4 MiB map. Two candidates, A and B, are evaluated.

**Step 1: acceptance criteria (assumed values for illustration).**

| Criterion | Threshold |
| --- | --- |
| Control stream p99.9 one-way latency | at most 500 µs |
| Control stream loss | at most 0.01% (best-effort) |
| p99.9 inflation under 50 MB/s bulk traffic | at most 2x |
| Discovery of 20 participants | at most 5 s |
| Publisher CPU at 1 kHz, 1→4 | at most 10% of one core |

**Step 2: baselines.** Measure plain UDP ping-pong between the same hosts, `cyclictest` on the pinned cores, and a clock-offset log. These bound what any middleware can achieve and expose environment problems before any candidate is run.

**Step 3: campaign plan.**

| Test | Design | Run length | Runs per configuration |
| --- | --- | --- | --- |
| T1 control stream | 1→4, 1 KiB, 1 kHz, best-effort and reliable, both candidates | 60 s plus 10 s warm-up | 30 |
| T2 interference | T1 plus concurrent bulk stream at 10, 25, 50 MB/s | 60 s plus 10 s warm-up | 20 |
| T3 capacity | 64 KiB messages, offered load swept in 10% steps | 30 s per step | 10 |
| T4 discovery | 20 participants, cold start | until fully matched | 30 |
| T5 fault | 1% and 5% loss via netem, reliable QoS | 60 s | 20 |

For T1, a 60 s run at 1 kHz gives 60,000 samples and about 60 beyond p99.9, which satisfies $N\ge k/(1-q)$ with $k=10$.

**Step 4: analysis.** Compute each run's p99.9, then compare A and B with the script above and a bootstrap interval. Check each result against its threshold, not only against the other candidate. If both pass, decide on the remaining criteria (CPU, discovery, operational fit). If A and B are statistically indistinguishable at the tolerance that matters, say so and do not rank them.

**Step 5: validation.** Confirm sequence continuity, absence of negative latencies, send count equal to receive count plus counted loss, generator CPU well below saturation, no thermal throttling, and agreement of the raw-baseline numbers with expectations.

### Fair-Comparison Checklist

| Item | Align across candidates |
| --- | --- |
| Delivery semantics | Reliability, durability, history depth, ordering |
| Serialization | Same message definition and encoding cost accounted for |
| Transport | Same path (loopback, UDP, shared memory, TCP) and security setting |
| Batching and coalescing | Enabled or disabled equally, and documented |
| Threading | Same number of threads and callback model |
| Copies | Same zero-copy or copy behavior, or documented difference |
| Configuration effort | Both tuned with comparable effort, plus a defaults-only run for each |
| Language binding | Same language and runtime for the application code |
| Build | Same compiler, flags, and optimization level |
| Measurement | Same timestamp points, same payload, same generator |

### Reporting

A report should let a reader reproduce the experiment and judge the claim.

| Section | Contents |
| --- | --- |
| Question and criteria | The goal, the acceptance thresholds, and why they matter |
| Setup | Hardware, OS, kernel, network, middleware versions, configuration files (or the manifest) |
| Workload | Pattern, rates, payloads, QoS, topology, durations, number of runs |
| Method | Timestamp points, clock handling, warm-up, outlier policy |
| Results | Percentile tables, CCDF or histogram plots, load curves, resource usage, with confidence intervals |
| Statistics | Tests used, effect sizes, multiple-comparison handling |
| Threats and limits | What the results do not show |
| Artifacts | Raw data, scripts, and manifests (stored or published) |

Present tail data on a logarithmic scale and keep outliers visible. If outliers were removed for a documented reason (for example a confirmed external disturbance), say how many and why, and show the result with and without them.

### Best Practices

- Write down the question and acceptance thresholds before measuring.
- Measure baselines first: raw transport, OS scheduling latency, clock offset.
- Use open-loop generation and compute latency from intended send time.
- Size runs from the tail requirement $N\ge k/(1-q)$ and replicate whole runs.
- Pin cores, fix CPU frequency, control the network, and record everything in a manifest.
- Randomize or interleave run order across configurations.
- Store raw samples, not only summaries, so analysis can be redone.
- Summarize with percentiles, CCDFs, and run-level confidence intervals.
- Automate the campaign (one command regenerates results) and keep the scripts under version control.
- Run a reduced version in CI to catch regressions, and run the full campaign for decisions.
- Repeat the key experiment on the target hardware before trusting laboratory numbers.

### Common Pitfalls

- **Reporting only averages:** hides tail behavior that decides real-time suitability.
- **Closed-loop generators:** coordinated omission understates the tail.
- **Averaging percentiles across runs:** the result does not equal the percentile of the combined data.
- **Treating messages as independent:** inflates confidence. Use runs as replicates.
- **Too few samples for the percentile reported:** p99.99 from a few thousand samples is effectively the maximum.
- **Comparing different semantics:** best-effort versus reliable, different history depth, or different durability produce incomparable numbers.
- **Comparing defaults against a tuned candidate:** unequal tuning effort biases the result.
- **Same-host loopback presented as network performance:** skips the NIC and switch.
- **Using `system_clock` for intervals:** adjustments can create negative or inflated latencies.
- **Unsynchronized clocks for one-way latency:** the offset appears as latency.
- **No warm-up or no drain:** startup effects pollute the data and in-flight messages are lost from counts.
- **Generator saturation:** the harness becomes the bottleneck and the result describes the harness.
- **Logging in the hot path:** perturbs timing and creates artificial tails.
- **Thermal and power-state drift:** later runs differ from earlier ones. Randomize order and log frequencies.
- **Ignoring co-running load:** a clean-room result may not hold on a robot that is also running perception and planning.
- **Unrecorded environment:** a number without its setup cannot be reproduced or trusted.
- **Extrapolating beyond the tested envelope:** results for one payload, rate, and topology do not automatically hold elsewhere.

**Conclusion**

Middleware benchmarking is experimental design applied to communication software. A sound benchmark begins with a requirement, measures the right quantity at a stated boundary, uses an open-loop schedule so stalls are not hidden, controls and records the environment, and replicates whole runs so statistics describe the system and not one lucky or unlucky execution. In robotics and automation, tail latency, jitter under mixed traffic, and recovery behavior usually matter more than peak throughput. Results should be reported as distributions with confidence intervals and compared against explicit acceptance thresholds, with the limits of the experiment stated.

**Next Steps**

- Build a small open-loop harness for the candidate middleware, wire in a raw-UDP baseline, and validate it against an established tool.
- Define acceptance thresholds for each robot data class (control, state, sensor, bulk).
- Automate campaign execution with manifests and a results store.
- Add a reduced regression benchmark to CI with stored baselines and tolerance bands.

**Related Topics**

- Real-time Linux tuning (PREEMPT_RT, CPU isolation, IRQ affinity)
- PTP and hardware timestamping for one-way latency measurement
- Latency tracing with LTTng, ros2_tracing, and eBPF
- HdrHistogram and mergeable quantile sketches
- Queueing theory for message systems (Little's law, M/G/1, tail behavior)
- Statistical methods for performance data (bootstrap, nonparametric tests, effect sizes)
- Network fault injection and chaos testing for robot fleets
- QoS configuration and semantics alignment across middleware products
- Continuous performance regression testing in CI
- Time-Sensitive Networking and deterministic Ethernet measurements