## Latency, Bandwidth, and Reliability Trade-offs


### Overview

Every communication link in a robotics or automation system is judged on three interdependent properties: how long a message takes to arrive (**latency**), how much data can be moved per unit time (**bandwidth** or throughput), and how dependably messages arrive intact and in order (**reliability**). Improving one usually costs another. Retransmissions raise reliability but add latency. Large batches raise throughput but delay the first byte. Redundant links raise availability but consume bandwidth and complexity. A servo loop, a LiDAR stream, an emergency stop, and a fleet telemetry feed sit at very different points in this trade-off space, so protocol and network choices must be made per traffic class rather than globally.

**Key Points**

- **Latency** is a time (seconds), **bandwidth** is a capacity (bits per second), and **throughput** is the achieved rate. **Jitter** is variation in latency, and it is often more damaging to control loops than the mean latency.
- **Reliability** has several meanings: delivery (no loss), integrity (no corruption), ordering, and availability (link uptime). Each has a different cost.
- Bandwidth and latency are not the same thing. A high-bandwidth satellite link can have very high latency, and a low-bandwidth serial link can have very low latency.
- Reliable transport (retransmission, acknowledgment, ordering) trades worst-case latency for delivery guarantees. Unreliable transport trades delivery for bounded, low latency.
- Determinism (a bounded worst-case latency) is often more valuable in automation than low average latency. Standard Ethernet and Wi-Fi are best-effort, while industrial fieldbuses and Time-Sensitive Networking (TSN) provide bounded delay.
- Figures quoted here are typical orders of magnitude. Actual values depend on hardware, drivers, operating system scheduling, network configuration, and load, so measure on the real system.

### Core Definitions and Metrics

#### Latency Components

End-to-end latency is the sum of several delays:

$$L_{total} = L_{proc} + L_{queue} + L_{tx} + L_{prop} + L_{rx}$$

| Component | Meaning | Typical driver |
| --- | --- | --- |
| Processing $L_{proc}$ | Serialization, encoding, protocol stack, driver, interrupt handling | CPU load, OS scheduling, software design |
| Queuing $L_{queue}$ | Waiting in buffers at hosts, switches, routers | Congestion, buffer depth, priority policy |
| Transmission $L_{tx}$ | Time to push all bits onto the medium | Packet size divided by link rate |
| Propagation $L_{prop}$ | Signal travel time through the medium | Distance and medium speed |
| Receive $L_{rx}$ | Deserialization, delivery to the application | Stack and application scheduling |

Transmission delay and propagation delay:

$$L_{tx} = \frac{S}{B}, \qquad L_{prop} = \frac{d}{v}$$

where $S$ is the packet size in bits, $B$ the link bandwidth in bits per second, $d$ the distance, and $v$ the propagation speed (roughly two-thirds of the speed of light in copper or fiber, so about $2\times10^8$ m/s).

**Example**

A 1500-byte frame ($S = 12{,}000$ bits) over 100 Mbit/s Ethernet and a 100 m cable:

$$L_{tx} = \frac{12000}{100\times10^{6}} = 120\ \mu s, \qquad L_{prop} = \frac{100}{2\times10^{8}} = 0.5\ \mu s$$

Transmission delay dominates on short links, and propagation dominates on long ones. The same frame on a 1 Mbit/s CAN-class link would take about 12 ms just to serialize, which shows why small frames matter on slow buses (CAN frames themselves are limited to 8 data bytes in classic CAN, and CAN FD carries up to 64).

#### Throughput, Goodput, and Overhead

- **Bandwidth** is the raw link capacity.
- **Throughput** is what actually flows, after contention and protocol behavior.
- **Goodput** is application payload delivered per second, excluding headers, retransmissions, and control traffic.

Header overhead makes small messages expensive. A 4-byte joint command sent in a UDP/IP/Ethernet frame carries substantial framing (Ethernet header and frame check sequence, IP header, UDP header) around it, so goodput is a small fraction of link capacity. Aggregating several commands into one frame improves goodput but delays the earliest command.

$$\text{efficiency} = \frac{\text{payload bytes}}{\text{payload bytes} + \text{overhead bytes}}$$

#### Bandwidth-Delay Product

The amount of data "in flight" on a link:

$$BDP = B \times RTT$$

A reliable windowed protocol such as TCP needs a window at least this large to keep the link full. On a 10 Mbit/s link with 100 ms round-trip time, $BDP = 10\times10^{6} \times 0.1 = 10^{6}$ bits, about 125 kB. A smaller window leaves the link idle while waiting for acknowledgments, which is why a high-latency link can show poor throughput even when bandwidth is plentiful.

#### Jitter

Jitter is the variation in latency between packets. It comes from queuing variation, OS scheduling, retransmission, and wireless contention. Control loops that assume a fixed sample period degrade when data arrives irregularly. Common mitigations are timestamping at the source, playout buffers (which add fixed latency to absorb jitter), and time synchronization.

#### Reliability Metrics

| Metric | Definition |
| --- | --- |
| Packet loss rate | Fraction of packets not delivered |
| Bit error rate (BER) | Fraction of bits corrupted (caught by CRC or checksums) |
| Availability | Fraction of time the link is usable |
| MTBF / MTTR | Mean time between failures and mean time to repair |
| Deadline miss rate | Fraction of messages arriving after their deadline |

For automation, the deadline miss rate is usually the most meaningful figure, because a late message is often equivalent to a lost one.

### The Fundamental Trade-offs

```mermaid
flowchart TD
    R[Reliability mechanisms<br/>ACK, retransmit, ordering, FEC, redundancy]
    L[Latency<br/>average and worst case]
    B[Bandwidth and goodput]
    R -->|retransmission and head-of-line blocking add delay| L
    R -->|redundancy and FEC consume capacity| B
    B -->|batching and large frames raise efficiency but delay first byte| L
    L -->|shorter timeouts and small frames lower delay but raise overhead| B
    L -->|tight deadlines limit how much recovery is affordable| R
```

#### Reliability versus Latency

Reliable delivery is usually implemented with acknowledgments and retransmission. When a packet is lost, the receiver waits for the retransmitted copy, and an in-order stream stalls later packets behind it (**head-of-line blocking**). The cost is a latency spike on loss, and the spike size depends on the retransmission timeout and round-trip time.

| Approach | Latency behavior | Delivery behavior |
| --- | --- | --- |
| Fire-and-forget (UDP-style) | Low and predictable | Loss possible, no ordering guarantee |
| Acknowledged with retransmission (TCP-style) | Spikes on loss, timeout-dependent | Delivery and order guaranteed |
| Forward error correction (FEC) | Fixed added delay for encoding blocks | Recovers limited loss without retransmission |
| Redundant transmission (duplicate paths or repeated sends) | Low, best of the paths | High, at the cost of bandwidth |
| Bounded retries with deadline (retry only if time allows) | Bounded by design | Best effort within the deadline |

For a control command stream, resending the *latest* value is often better than retransmitting a stale one. For a configuration or firmware transfer, guaranteed delivery matters more than delay.

#### Bandwidth versus Latency

- **Batching and large packets** amortize headers and improve throughput but delay early data.
- **Compression** saves bandwidth but adds processing latency and can make latency less predictable (data-dependent compression time).
- **Nagle-style coalescing and delayed acknowledgments** in general-purpose stacks improve efficiency but add delay to small messages, so latency-sensitive TCP applications commonly disable them (for example with the `TCP_NODELAY` socket option).
- **Large buffers** absorb bursts and prevent loss but add queuing delay under load (**bufferbloat**).

#### Bandwidth versus Reliability

- **Redundancy** (duplicate streams, FEC parity, repeated messages) directly spends bandwidth to buy reliability.
- **Acknowledgment traffic** consumes reverse-direction capacity.
- **Retransmissions** reduce goodput under loss, and a lossy link can enter a state where retransmissions themselves cause congestion.

#### The Determinism Dimension

Average latency is a poor predictor of control performance. Worst-case latency and jitter set the achievable control bandwidth and stability margin. Networks differ mainly in whether they can *bound* delay:

| Network type | Delay bound | Example |
| --- | --- | --- |
| Best-effort packet network | None | Standard switched Ethernet with mixed traffic, typical Wi-Fi |
| Prioritized best-effort | Statistical improvement only | Ethernet with QoS (VLAN priority, DSCP) |
| Scheduled or arbitrated network | Bounded under design conditions | CAN (priority arbitration), EtherCAT, PROFINET IRT, TSN with time-aware scheduling |

### Latency Budgeting for Control Loops

#### Loop Timing

A feedback loop's sensor-to-actuator delay reduces phase margin. As a rule of thumb, a pure time delay $\tau$ contributes phase lag at the crossover frequency $\omega_c$:

$$\Delta\phi = -\omega_c\,\tau$$

so for a fixed delay, higher-bandwidth control loops lose more phase margin. Keep total loop delay (sensing, communication both ways, computation, actuation, and sample-and-hold) small compared with the control period and the plant's fastest dynamics.

**Example: budget for a 1 kHz joint control loop (1 ms period)**

| Stage | Allocation (illustrative) |
| --- | --- |
| Sensor sampling and encoding | 0.10 ms |
| Network transit to controller | 0.15 ms |
| Controller computation | 0.30 ms |
| Network transit to actuator | 0.15 ms |
| Actuator interface and update | 0.10 ms |
| Margin for jitter | 0.20 ms |
| **Total** | **1.00 ms** |

The allocations are design targets and not measured values. The exercise shows how a slow or jittery link consumes the whole budget, and why fieldbuses built for cycle-synchronous exchange are used at this rate.

#### Typical Requirements by Traffic Class

| Traffic class | Typical latency need | Bandwidth | Reliability need |
| --- | --- | --- | --- |
| Motion control (servo loops) | Sub-millisecond to a few ms, with very low jitter | Low (bytes per cycle) | High, but a stale value is worthless, so drop-and-replace beats retransmit |
| Safety signals (E-stop, safe torque off) | Bounded, guaranteed reaction time | Very low | Very high, with fail-safe behavior on loss (a silent link must be treated as a trip) |
| Sensor streaming (encoders, IMU) | Low ms | Low to moderate | Moderate, latest sample matters most |
| Vision and LiDAR | Tens of ms tolerable for many uses | High (Mbit/s to Gbit/s) | Moderate, frame loss usually tolerable |
| Supervisory control and coordination | Tens to hundreds of ms | Low | High |
| Configuration and firmware | Seconds acceptable | Moderate to high | Must be lossless and verified |
| Telemetry and logging | Seconds acceptable | Moderate | Loss tolerable or buffered locally |
| Remote teleoperation | Round trip under a few hundred ms for usable feel, with video adding load | Moderate to high | Moderate |

These are indicative ranges that vary by application, robot dynamics, and safety analysis.

### Protocol Choices Through the Trade-off Lens

#### Transport Layer

| Protocol | Latency | Reliability | Notes |
| --- | --- | --- | --- |
| UDP | Low, no connection setup | None by default | Applications add their own sequence numbers, timestamps, and loss handling. Supports multicast |
| TCP | Higher, variable under loss | Full ordered delivery | Congestion control and retransmission cause delay spikes. Good for configuration and file transfer |
| QUIC-style transports | Reduced setup latency, per-stream loss isolation | Reliable streams with multiplexing | Avoids cross-stream head-of-line blocking at the transport level. Ecosystem support in embedded stacks varies |
| SCTP-style transports | Multi-streaming, optional partial reliability | Configurable | Less widely deployed in robotics tooling [Unverified for specific stacks] |
| Custom reliable-UDP layers | Tunable | Tunable | Fit-for-purpose, but require careful design and testing |

#### Field-Level and Industrial Protocols

| Protocol | Typical role | Latency and determinism | Bandwidth | Reliability approach |
| --- | --- | --- | --- | --- |
| CAN / CAN FD | Vehicle and joint-level buses | Priority arbitration gives bounded worst-case for the highest priority messages | Up to 1 Mbit/s (classic), higher data phase in CAN FD | CRC, automatic retransmission on error, error confinement |
| EtherCAT | Real-time motion and I/O | Very low cycle times with tight jitter (processing on the fly) | 100 Mbit/s class Ethernet PHY | Cyclic exchange, working counter checks, optional cable redundancy |
| PROFINET (RT/IRT) | Factory automation | RT is prioritized, IRT is scheduled | 100 Mbit/s and above | Cyclic data with watchdog supervision |
| Modbus (RTU/TCP) | Simple polled devices | Request-response, not real-time | Low | CRC (RTU), TCP delivery, master-side timeouts |
| OPC UA | Information modeling, supervisory data | Not hard real-time in the base client-server mode. Pub-sub over UDP or with TSN targets lower latency | Moderate | Session and subscription mechanisms, configurable quality of service |
| MQTT | Telemetry, event distribution over TCP | Broker adds delay, latency variable | Low overhead per message | QoS levels 0, 1, 2 trade delivery guarantee against added handshakes |
| DDS (as used by ROS 2) | Robot middleware | Tunable with QoS policies | Scales with configuration | QoS reliability, durability, deadline, history, and liveliness policies |
| Serial (UART/RS-485) | Simple links to drives and sensors | Predictable at fixed baud, low overhead | Low | Application-level CRC and timeouts |

Protocol figures are typical characteristics, and specific latencies and cycle times depend on implementation, node count, and network topology [Unverified for particular products].

#### MQTT QoS as a Concrete Trade-off

| QoS | Delivery | Handshake cost | Use |
| --- | --- | --- | --- |
| 0 | At most once | None | High-rate telemetry where loss is fine |
| 1 | At least once (duplicates possible) | One acknowledgment | Events where loss is unacceptable but duplicates are tolerable |
| 2 | Exactly once | Four-part exchange | Rare, when duplication is harmful. Highest latency and overhead |

#### ROS 2 and DDS Quality of Service

DDS exposes the trade-off directly as QoS policies. In ROS 2 the commonly used ones are reliability, durability, history, depth, deadline, lifespan, and liveliness.

```cpp
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/laser_scan.hpp>
#include <std_msgs/msg/string.hpp>

class QosDemo : public rclcpp::Node {
public:
    QosDemo() : Node("qos_demo") {
        // High-rate sensor data: prefer freshness and low latency, tolerate loss
        auto sensorQos = rclcpp::SensorDataQoS();      // best effort, small history, volatile
        scanPub_ = create_publisher<sensor_msgs::msg::LaserScan>("scan", sensorQos);

        // Commands or configuration: prefer delivery
        auto cmdQos = rclcpp::QoS(rclcpp::KeepLast(10)).reliable();
        cmdPub_ = create_publisher<std_msgs::msg::String>("command", cmdQos);

        // Latched-style state for late joiners
        auto stateQos = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();
        statePub_ = create_publisher<std_msgs::msg::String>("robot_state", stateQos);
    }
private:
    rclcpp::Publisher<sensor_msgs::msg::LaserScan>::SharedPtr scanPub_;
    rclcpp::Publisher<std_msgs::msg::String>::SharedPtr cmdPub_;
    rclcpp::Publisher<std_msgs::msg::String>::SharedPtr statePub_;
};
```

Publisher and subscriber QoS must be compatible (for example, a reliable subscriber cannot receive from a best-effort publisher), and mismatches result in no connection. A `deadline` QoS combined with a deadline-missed callback turns latency violations into observable events. Behavior varies with the DDS implementation and ROS 2 distribution [Unverified for specific versions].

### Design Patterns for Managing the Trade-offs

#### Latest-Value Semantics

For state that is periodically refreshed (setpoints, sensor readings), retransmitting old data wastes bandwidth and adds latency. Send sequence-numbered, timestamped samples at a fixed rate, let the receiver keep only the newest, and treat gaps as expected. Use a small history depth (often one) so stale data never queues.

#### Sequence Numbers, Timestamps, and Staleness Checks

```cpp
#include <chrono>
#include <cstdint>
#include <optional>

struct Setpoint {
    std::uint32_t seq;
    std::int64_t  stampNs;      // source timestamp from a synchronized clock
    float         velocity;
};

class SetpointReceiver {
    using Clock = std::chrono::steady_clock;
    std::optional<Setpoint> last_;
    Clock::time_point lastArrival_{};
    std::uint32_t lostCount_ = 0;
    std::chrono::milliseconds maxAge_;
public:
    explicit SetpointReceiver(std::chrono::milliseconds maxAge) : maxAge_(maxAge) {}

    void onPacket(const Setpoint& s) {
        if (last_) {
            const std::uint32_t expected = last_->seq + 1;
            const std::uint32_t delta = s.seq - last_->seq;      // wraps correctly for unsigned
            if (delta == 0 || delta > 0x80000000u) return;       // duplicate or reordered older packet
            if (s.seq != expected) lostCount_ += (s.seq - expected);
        }
        last_ = s;
        lastArrival_ = Clock::now();
    }

    // Returns a command only if fresh; otherwise the caller must enter a safe state
    std::optional<float> currentVelocity() const {
        if (!last_) return std::nullopt;
        if (Clock::now() - lastArrival_ > maxAge_) return std::nullopt;   // link considered lost
        return last_->velocity;
    }
    std::uint32_t lost() const noexcept { return lostCount_; }
};
```

The receiver drops duplicates and reordered packets, counts losses, and reports staleness so the caller can fall back to a safe state. Local arrival time uses a monotonic clock, while the source timestamp is meant for cross-node alignment and requires synchronized clocks (see time synchronization below).

#### Watchdogs and Fail-Safe Defaults

A link that goes silent must not leave an actuator running its last command. Cyclic protocols use a **watchdog**: if no valid message arrives within a timeout, the receiver enters a defined safe state (stop, hold, or ramp down). The timeout is itself a trade-off: too short causes nuisance trips on jitter, too long delays reaction to real failure.

$$T_{watchdog} \gtrsim N_{tolerated}\, T_{cycle} + J_{max}$$

where $N_{tolerated}$ is the number of consecutive lost cycles you accept and $J_{max}$ is the worst-case jitter. Safety-rated functions require certified mechanisms (for example, safety protocols layered over fieldbuses) rather than ad hoc watchdogs, and are outside the scope of a general software design.

#### Priority and Traffic Separation

Prevent bulk traffic from delaying critical traffic:

- **QoS marking and queues:** assign control traffic to high-priority queues (IEEE 802.1p priority, DSCP), so switches serve it first. Priority reduces but does not eliminate delay if a large low-priority frame is already being transmitted.
- **Separate networks or VLANs:** isolate control from video and telemetry.
- **Traffic shaping and rate limiting:** cap bulk flows so they cannot saturate links.
- **TSN mechanisms:** time-aware scheduling (IEEE 802.1Qbv), frame preemption (802.1Qbu/802.3br), and time synchronization (802.1AS) provide bounded latency on standard Ethernet hardware that supports them. Support depends on switches and network interfaces, and configuration is nontrivial.

#### Batching with Bounded Delay

```cpp
#include <chrono>
#include <cstddef>
#include <vector>

template <typename Msg, typename SendFn>
class Batcher {
    using Clock = std::chrono::steady_clock;
    std::vector<Msg> buf_;
    Clock::time_point first_{};
    std::size_t maxCount_;
    std::chrono::microseconds maxDelay_;
    SendFn send_;
public:
    Batcher(std::size_t maxCount, std::chrono::microseconds maxDelay, SendFn f)
        : maxCount_(maxCount), maxDelay_(maxDelay), send_(std::move(f)) { buf_.reserve(maxCount); }

    void add(const Msg& m) {
        if (buf_.empty()) first_ = Clock::now();
        buf_.push_back(m);
        if (buf_.size() >= maxCount_) flush();            // size trigger: efficiency
    }
    void poll() {                                          // call periodically
        if (!buf_.empty() && Clock::now() - first_ >= maxDelay_) flush();   // time trigger: latency bound
    }
    void flush() { send_(buf_); buf_.clear(); }
};
```

A batcher with both a size trigger and a delay bound makes the trade-off explicit: throughput improves up to the batch size, and the added latency never exceeds `maxDelay`.

#### Redundancy

| Technique | Benefit | Cost |
| --- | --- | --- |
| Duplicate messages on separate paths (for example, parallel redundancy in some industrial protocols) | Zero-time recovery from a single path failure | Doubles bandwidth, needs duplicate elimination at the receiver |
| Ring topology with failover | Survives a single cable break | Recovery time (often milliseconds or more) is a latency gap unless the protocol uses seamless redundancy |
| Repeated transmission (send each critical message twice, spaced) | Protects against isolated loss | Bandwidth and a small added delay |
| Forward error correction | Recovers some loss without retransmission | Parity bandwidth and block-encoding delay |
| Redundant controllers and heartbeat failover | Availability of the compute side | Cost, synchronization complexity, split-brain risk |

#### Time Synchronization

Comparing timestamps across devices requires synchronized clocks. Options include NTP (millisecond-class accuracy on typical networks), PTP/IEEE 1588 (sub-microsecond to microsecond class with hardware timestamping support), and IEEE 802.1AS (gPTP) profiles used by TSN. Accuracy depends on hardware timestamping support and network asymmetry [Unverified for specific deployments]. Without synchronization, one-way latency cannot be measured, only round-trip time.

### Wireless and Long-Haul Considerations

Wireless links change the trade-off balance because loss, jitter, and bandwidth vary with distance, interference, and contention.

| Link | Latency | Bandwidth | Reliability characteristics |
| --- | --- | --- | --- |
| Wi-Fi | Typically a few ms, with occasional large spikes from contention and retries | High | Retransmission at the MAC hides loss but increases jitter. Roaming can cause gaps |
| Bluetooth / BLE | Tens of ms class | Low to moderate | Connection intervals set latency floor |
| Cellular (4G/5G) | Tens of ms class, lower with 5G features designed for low latency | Moderate to high | Coverage and handover dependent |
| Satellite | Hundreds of ms for geostationary links | Moderate | High latency limits interactive control |
| LoRa-class low-power radio | High per message (seconds), heavily duty-cycled | Very low | Suited for sparse telemetry, not control |

These are indicative characteristics and vary by standard revision, spectrum conditions, and vendor equipment.

Design implications:

- Do not close fast control loops over Wi-Fi or cellular. Keep fast loops on the robot on wired or dedicated links, and send only high-level commands over wireless.
- Use local autonomy: the robot should remain safe and functional when the link degrades, with timeouts that trigger safe behavior.
- For teleoperation, budget end-to-end delay including video capture, encoding, transport, decoding, and display. Video compression adds encode and decode delay, and low-latency codec settings trade quality and bandwidth for reduced delay.
- Adapt to conditions: reduce image resolution or frame rate when bandwidth drops, and prioritize control and status messages over video.

### Measurement and Analysis

#### What to Measure

| Quantity | Method |
| --- | --- |
| Round-trip latency | Ping-style echo with timestamps taken on one host (no clock sync needed) |
| One-way latency | Source timestamps with synchronized clocks (PTP/gPTP), or hardware timestamping |
| Jitter distribution | Histogram or percentiles of inter-arrival intervals over long runs |
| Throughput and goodput | Traffic generators and counters, comparing raw and payload rates |
| Loss and reordering | Sequence numbers at the receiver |
| Deadline misses | Compare arrival against per-message deadlines |
| Tail latency | 99th, 99.9th percentiles and the maximum, not just mean |

Report percentiles and maxima. A mean of 200 µs with a rare 20 ms outlier can break a 1 kHz loop.

#### A Round-Trip Latency Probe

```cpp
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <vector>

// pingOnce() sends a probe and blocks until the echo returns (transport-specific).
template <typename PingFn>
void measureRtt(PingFn pingOnce, int samples) {
    using Clock = std::chrono::steady_clock;
    std::vector<double> us;
    us.reserve(static_cast<std::size_t>(samples));

    for (int i = 0; i < samples; ++i) {
        const auto t0 = Clock::now();
        pingOnce();
        const auto t1 = Clock::now();
        us.push_back(std::chrono::duration<double, std::micro>(t1 - t0).count());
    }
    std::sort(us.begin(), us.end());
    auto pct = [&](double p) { return us[static_cast<std::size_t>(p * static_cast<double>(us.size() - 1))]; };
    std::printf("min %.1f  p50 %.1f  p99 %.1f  p99.9 %.1f  max %.1f (us)\n",
                us.front(), pct(0.50), pct(0.99), pct(0.999), us.back());
}
```

Use a monotonic clock, run long enough to catch rare events, and test under realistic background load. Measurements taken in software include OS and stack delay. Hardware timestamping in the NIC gives a cleaner picture of network-only latency where supported.

#### Common Tools

| Tool | Purpose |
| --- | --- |
| `ping`, `traceroute`/`mtr` | Basic RTT and path inspection |
| `iperf3` | Throughput, loss, and jitter tests (TCP and UDP) |
| Wireshark / `tcpdump` | Packet capture and timing analysis |
| `tc` (Linux traffic control), `netem` | Emulate delay, jitter, loss, and rate limits to test the design under degraded conditions |
| `cyclictest` (real-time Linux) | Scheduling latency of the host OS |
| `linuxptp` (`ptp4l`, `phc2sys`) | PTP synchronization on Linux |
| ROS 2 tooling (`ros2 topic hz`, `ros2 topic delay`, QoS introspection) | Rate, latency, and QoS compatibility checks [Unverified for specific distributions] |
| Vendor fieldbus diagnostics | Cycle-time, working-counter, and error statistics |

**Example: emulating a degraded link for testing**

```bash
# Add 20 ms delay, 5 ms jitter, and 1% loss on eth0 (requires root; remove afterwards)
sudo tc qdisc add dev eth0 root netem delay 20ms 5ms loss 1%

# ... run the robot software and observe behavior ...

sudo tc qdisc del dev eth0 root
```

Fault injection like this shows whether watchdogs, staleness checks, and QoS settings behave as intended before the fault occurs on a real robot.

### Queueing and Capacity Planning

Utilization drives queuing delay sharply. For a simple single-queue model with random arrivals (M/M/1), the mean time in the system is:

$$W = \frac{1}{\mu - \lambda}$$

where $\mu$ is the service rate and $\lambda$ the arrival rate. As utilization $\rho = \lambda/\mu$ approaches 1, delay grows without bound. Real traffic is not exactly M/M/1, but the lesson holds: links kept near saturation have large and variable queuing delay.

| Utilization $\rho$ | Relative mean delay $\dfrac{1}{1-\rho}$ (in units of $1/\mu$) |
| --- | --- |
| 0.50 | 2 |
| 0.80 | 5 |
| 0.90 | 10 |
| 0.99 | 100 |

Planning guidance:

- Keep utilization of latency-critical links well below saturation. Many designs target a modest fraction of capacity for real-time traffic and use the remainder for best-effort traffic behind lower priority [Inference: chosen thresholds depend on the traffic model and the required tail latency].
- Sum worst-case bursts, not just averages, when sizing capacity. Multiple sensors transmitting simultaneously can create bursts far above average rate.
- Use scheduled or time-triggered transmission to avoid collisions where the network supports it.
- Size buffers deliberately. Too small drops bursts, and too large adds delay under sustained overload.

**Example: bandwidth budget for a mobile manipulator**

| Stream | Rate | Notes |
| --- | --- | --- |
| 6 joint controllers at 1 kHz, 16 bytes payload each, plus overhead | Small, dominated by per-frame overhead | Consider a cyclic protocol that packs all joints into one frame |
| IMU at 500 Hz, 32 bytes | Small | Latest-value semantics |
| 2D LiDAR at 25 Hz, roughly 1000 ranges of 4 bytes | About 100 kB/s | Best-effort acceptable |
| Camera stream, 1080p at 30 fps compressed | Several Mbit/s, codec dependent | Isolate on separate link or priority class |
| Diagnostics and logs | Variable | Rate limit, buffer locally |

The control and IMU streams need little bandwidth but strict timing, while the camera needs bandwidth but tolerates delay. This is why traffic separation, rather than raw link speed, is usually the decisive design step.

### Decision Framework

```mermaid
flowchart TD
    A[Classify the message stream] --> B{Hard deadline<br/>and periodic?}
    B -->|Yes| C{Loss tolerable<br/>if latest value replaces it?}
    C -->|Yes| D[Cyclic unreliable delivery<br/>latest-value semantics<br/>watchdog and staleness check]
    C -->|No| E[Deterministic network<br/>scheduled or redundant paths<br/>certified safety layer if safety-related]
    B -->|No| F{Must every message arrive?}
    F -->|Yes| G[Reliable transport<br/>ACK and retransmit<br/>bounded retries and timeouts]
    F -->|No| H{High volume?}
    H -->|Yes| I[Best-effort with rate control<br/>compression and adaptive quality]
    H -->|No| J[Best-effort or QoS 0/1 telemetry]
```

| Question | If yes | If no |
| --- | --- | --- |
| Does a late message have no value? | Prefer drop-and-replace over retransmit | Retransmission is acceptable |
| Is worst-case latency more important than average? | Use bounded-delay networks and measure tails | A best-effort network may suffice |
| Is the payload tiny and frequent? | Pack multiple values per frame, use protocols with low per-message overhead | Larger frames improve efficiency |
| Must delivery be guaranteed? | Reliable transport with timeouts, end-to-end verification | Unreliable transport with monitoring |
| Is the link wireless or shared? | Keep fast loops off it, add local autonomy | Wired dedicated links can carry control loops |
| Is the function safety-related? | Use certified safety protocols and fail-safe design | Standard protocol practices apply |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Optimizing average latency and ignoring tail latency | Rare spikes break control loops | Measure percentiles and maximum, and design for the worst case |
| Using reliable, ordered transport for streaming state | Head-of-line blocking delays fresh data behind lost old data | Use latest-value semantics over unreliable transport, or QoS with small history |
| Confusing bandwidth with latency | A fast link chosen for a latency problem, or the reverse | Analyze each component of the delay budget |
| Oversized buffers | Bufferbloat, latency grows under load | Bound queue depth, apply active queue management where available |
| Saturating a link with bulk traffic | Control messages delayed or dropped | Separate, prioritize, and rate-limit traffic classes |
| Missing watchdogs | Actuators continue on stale commands after link loss | Implement timeouts with defined safe states |
| Watchdog timeout set without considering jitter | Nuisance trips or slow reaction | Base timeout on cycle time, tolerated losses, and measured jitter |
| Trusting unsynchronized timestamps across machines | Wrong latency and ordering conclusions | Use PTP/gPTP, or rely on round-trip measurement |
| Ignoring per-message overhead for small payloads | Low goodput, link saturates at small data rates | Aggregate payloads, choose compact protocols |
| Incompatible ROS 2 / DDS QoS between endpoints | Silent lack of communication | Check QoS compatibility and use introspection tools |
| Testing only on an idle network | Latency and loss appear only under load in the field | Test with realistic background traffic and emulated impairments |
| Closing fast control loops over Wi-Fi or cellular | Jitter and outages destabilize control | Keep fast loops local and wired, send high-level goals over wireless |
| Adding retries without a deadline | Retries deliver stale data or amplify congestion | Bound retries by deadline and apply backoff |
| Treating redundancy as free | Duplicate handling bugs, doubled bandwidth | Design duplicate elimination and account for capacity |
| Assuming a protocol's headline figures apply to your network | Actual cycle times and latencies differ | Benchmark with your topology, node count, and payloads |

### Best Practices Checklist

1. Classify every traffic stream by deadline, rate, size, and loss tolerance before choosing a protocol.
2. Build an end-to-end latency budget covering processing, queuing, transmission, propagation, and OS scheduling, and verify it with measurements.
3. Design for worst-case latency and jitter, and report percentiles and maxima.
4. Use latest-value semantics with sequence numbers and timestamps for periodic state, and reserve reliable transport for data that must arrive.
5. Add watchdogs and staleness checks so a silent link leads to a defined safe state, and use certified mechanisms for safety functions.
6. Separate and prioritize traffic (VLANs, QoS queues, TSN where available), and rate-limit bulk flows.
7. Keep latency-critical links well below saturation, and size for bursts.
8. Bound buffers and retries, and tie both to deadlines.
9. Aggregate small payloads where the added delay is acceptable, and bound the aggregation delay.
10. Keep fast control loops on wired, deterministic links, and give wirelessly connected robots local autonomy.
11. Synchronize clocks (PTP/gPTP) when one-way latency or cross-device ordering matters.
12. Choose middleware QoS settings deliberately (for example, ROS 2 sensor-data versus reliable profiles), and confirm compatibility between endpoints.
13. Test under load and with injected delay, jitter, and loss (`tc netem`), and record the results as regression baselines.
14. Document the assumptions behind each choice (rates, deadlines, tolerated loss) next to the configuration.

### Conclusion

Latency, bandwidth, and reliability form a triangle in which improving one property generally costs another, and the right balance is different for every traffic class in an automation system. Control and safety traffic need bounded, predictable delay with fail-safe handling of loss. Bulk sensor and video traffic need capacity and can tolerate delay and occasional loss. Configuration and firmware traffic need guaranteed delivery and can tolerate seconds of delay. Practical designs follow from making these requirements explicit, budgeting delay end to end, separating traffic classes, choosing transport and middleware QoS to match each class, and validating the result by measuring tail behavior under realistic load and impairments.

**Related Topics**

- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1AS) configuration
- EtherCAT, PROFINET, and CAN/CAN FD protocol internals
- DDS QoS policies and ROS 2 middleware tuning
- Real-time Linux, PREEMPT_RT, and scheduling latency analysis
- Precision Time Protocol (IEEE 1588) deployment and hardware timestamping
- Queueing theory and network calculus for delay bounds
- Congestion control and bufferbloat mitigation
- Forward error correction and erasure coding for lossy links
- Safety communication protocols (for example, functional-safety layers over fieldbuses)
- Wireless coexistence, roaming, and link-quality monitoring for mobile robots
- Low-latency video encoding for teleoperation
- Network fault injection and chaos testing for robotic systems