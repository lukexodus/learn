## Data Offloading and Bandwidth Management


### Overview

**Data offloading** is the process of moving data generated on a robot (sensor logs, telemetry, event clips, diagnostics, training data) to infrastructure where it can be stored, analyzed, and acted on. **Bandwidth management** is the set of techniques that keep that movement from starving more important traffic (control, safety, teleoperation, and OTA updates) or exceeding link, quota, or cost limits.

A robot fleet is a distributed data-producing system with uneven connectivity. Data is created at rates far above what most links can carry, and the links are intermittent, shared, and often metered. The engineering goal is to deliver the right data, at the right fidelity, at the right time, over the cheapest adequate link, without harming the robot's real-time behavior.

A useful ordering of levers, from most to least effective, is:

1. **Do not capture** data that has no downstream consumer.
2. **Do not keep** data that fails a retention policy.
3. **Do not send** data that can be summarized or processed on the robot.
4. **Send less** by compressing, downsampling, or sending features instead of raw data.
5. **Send later** by deferring bulk data to docks, unmetered networks, or off-peak windows.
6. **Send smarter** through shaping, scheduling, and prioritization.

### Problem Space and Data Sources

Typical robot data sources and approximate data rates are shown below. Figures are order-of-magnitude and vary widely by sensor model, resolution, and message encoding.

| Source | Typical Characteristics | Approx. Rate |
| --- | --- | --- |
| RGB camera, 1080p, 30 fps, raw RGB8 | $1920 \times 1080 \times 3 \times 30$ bytes/s | ≈ 186.6 MB/s (≈ 1.5 Gbit/s) |
| RGB camera, H.264/H.265 encoded | Depends on bitrate and scene | ≈ 2–8 Mbit/s (0.25–1 MB/s) |
| 3D lidar (point clouds as ROS messages) | Model, points per scan, and fields per point dominate | Roughly 5–40 MB/s [Inference: varies by model and encoding] |
| 2D lidar (about 1081 beams, 40 Hz, float ranges and intensities) | $1081 \times 8 \times 40$ bytes/s | ≈ 0.35 MB/s |
| IMU at 200 Hz | Small messages, high frequency | ≈ 0.06–0.1 MB/s |
| Odometry, TF, joint states, battery | Many small messages | ≈ 0.01–0.1 MB/s |
| Diagnostics and text logs | Bursty, compressible | KB/s range |
| Fault, event, and heartbeat telemetry | Tiny, latency-sensitive | Under 10 KB/s |

Raw logging for a single robot with a few cameras and a 3D lidar can reach tens of MB/s, which is on the order of a terabyte per 8-hour shift. Uploading all of it is neither feasible nor useful, so every production fleet needs an explicit data policy.

### Data Taxonomy and Priority Classes

Classify data by **value density**, **latency tolerance**, and **fidelity requirement** before choosing a transport. A common four-class scheme is below.

| Class | Content | Latency Target | Allowed Links | Transport | Overflow Behavior |
| --- | --- | --- | --- | --- | --- |
| **P0** | Heartbeat, fault codes, pose, battery, safety events | Seconds | Any (including cellular) | MQTT, gRPC, or Zenoh | Drop oldest |
| **P1** | Triggered incident clips (e-stop, localization loss, collision) | Minutes | Any with quota remaining | HTTPS multipart or resumable upload | Never drop before lower classes |
| **P2** | Continuous compressed logs, downsampled video, metrics | Hours | Unmetered (site Wi-Fi, dock) | HTTPS multipart | Drop oldest |
| **P3** | Full-fidelity raw sensor data, ML training candidates | Days | Dock or wired only | Bulk transfer, or physical media swap | Drop by retention policy |

**Key Points**

- Classes define *policy*, not just labels. Each class has its own link rules, rate budget, retention, and overflow behavior.
- Control-plane traffic (commands, safety, teleoperation) is outside this table. It must sit in a strictly higher traffic class than any offload traffic.
- A small random baseline sample of otherwise-uninteresting data prevents selection bias in downstream analytics and ML training.

### Reference Architecture

An offload pipeline has five stages: capture, reduce, spool, gate, and transfer. A site-level gateway often sits between robots and the cloud.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-labelledby="offload-title">
<title id="offload-title">Tiered Offload Path (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Tiered Offload Path (svg_diagram)</text>
<rect x="20" y="50" width="230" height="250" rx="8" fill="#eff6ff" stroke="#2563eb" stroke-width="2" />
<text x="135" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Robot (edge)</text>
<rect x="35" y="85" width="200" height="40" rx="5" fill="#ffffff" stroke="#60a5fa" />
<text x="135" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Sensors and topics</text>
<rect x="35" y="135" width="200" height="40" rx="5" fill="#ffffff" stroke="#60a5fa" />
<text x="135" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Ring buffer and triggers</text>
<rect x="35" y="185" width="200" height="40" rx="5" fill="#ffffff" stroke="#60a5fa" />
<text x="135" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Priority spool P0 to P3</text>
<rect x="35" y="235" width="200" height="40" rx="5" fill="#ffffff" stroke="#60a5fa" />
<text x="135" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Shaper and uploader</text>
<rect x="290" y="50" width="210" height="250" rx="8" fill="#fefce8" stroke="#ca8a04" stroke-width="2" />
<text x="395" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#713f12">Uplinks</text>
<rect x="305" y="85" width="180" height="60" rx="5" fill="#ffffff" stroke="#eab308" />
<text x="395" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Dock Ethernet</text>
<text x="395" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4b5563">unmetered, P0 to P3</text>
<rect x="305" y="155" width="180" height="60" rx="5" fill="#ffffff" stroke="#eab308" />
<text x="395" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Site Wi-Fi</text>
<text x="395" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4b5563">shared airtime, P0 to P2</text>
<rect x="305" y="225" width="180" height="60" rx="5" fill="#ffffff" stroke="#eab308" />
<text x="395" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">LTE or 5G</text>
<text x="395" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4b5563">metered, P0 to P1</text>
<rect x="540" y="50" width="160" height="250" rx="8" fill="#f0fdf4" stroke="#16a34a" stroke-width="2" />
<text x="620" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#14532d">Site gateway</text>
<rect x="552" y="85" width="136" height="60" rx="5" fill="#ffffff" stroke="#4ade80" />
<text x="620" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Local cache</text>
<text x="620" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">and spool</text>
<rect x="552" y="155" width="136" height="60" rx="5" fill="#ffffff" stroke="#4ade80" />
<text x="620" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Dedupe and</text>
<text x="620" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">WAN rate cap</text>
<rect x="552" y="225" width="136" height="60" rx="5" fill="#ffffff" stroke="#4ade80" />
<text x="620" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Off-peak</text>
<text x="620" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">forwarder</text>
<rect x="740" y="50" width="140" height="250" rx="8" fill="#faf5ff" stroke="#9333ea" stroke-width="2" />
<text x="810" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#581c87">Cloud</text>
<rect x="752" y="85" width="116" height="60" rx="5" fill="#ffffff" stroke="#c084fc" />
<text x="810" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Ingest API</text>
<rect x="752" y="155" width="116" height="60" rx="5" fill="#ffffff" stroke="#c084fc" />
<text x="810" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Object store</text>
<rect x="752" y="225" width="116" height="60" rx="5" fill="#ffffff" stroke="#c084fc" />
<text x="810" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Catalog and ML</text>
<line x1="250" y1="175" x2="288" y2="175" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="500" y1="175" x2="538" y2="175" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<line x1="700" y1="175" x2="738" y2="175" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<text x="450" y="333" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">P0 control and telemetry is prioritized over P3 bulk at every hop; bulk waits for dock or off-peak windows.</text>
</svg>

The on-robot decision flow is:

```mermaid
flowchart LR
    S[Sensors and ROS 2 topics] --> RB[Ring buffer]
    RB --> TR{Trigger fired?}
    TR -- yes --> EV[Event clip writer]
    TR -- no --> DS[Continuous downsampler]
    EV --> CL[Classifier P0 to P3]
    DS --> CL
    CL --> Q[(Persistent priority spool)]
    Q --> GATE{Link policy gate}
    GATE -- allowed --> UP[Shaped resumable uploader]
    GATE -- blocked --> Q
    UP --> GW[Site gateway or cloud ingest]
    GW --> ACK[Server verifies checksum and acks manifest]
    ACK --> EVICT[Eligible for eviction]
```

Each queued item moves through a lifecycle that must survive reboots and power loss:

```mermaid
stateDiagram-v2
    [*] --> Captured
    Captured --> Classified: apply policy
    Classified --> Queued
    Queued --> Uploading: link allowed and tokens available
    Uploading --> Queued: link lost or error, retry with backoff
    Uploading --> Verified: server checksum matches
    Verified --> Acknowledged: manifest committed
    Acknowledged --> Evictable
    Evictable --> [*]: deleted by retention
    Queued --> Dropped: TTL expired or disk watermark
    Dropped --> [*]
```

### Data Reduction Strategies

Reduction happens before bandwidth management and usually yields the largest savings.

#### Selective Capture

- **Topic allowlists.** Record only topics with a named consumer. Never use "record everything" as a fleet default.
- **Rate decimation.** Record `/tf` and odometry at full rate for incidents but at 1–5 Hz for routine logs.
- **Region and state gating.** Record high-rate perception only in zones or task states that need it (for example, during docking or near humans).
- **On-robot inference.** Transmit detections, track summaries, or embeddings instead of raw frames when the downstream consumer only needs those.

#### Event-Triggered Snippets

A **pre-trigger ring buffer** continuously holds the last $T_{pre}$ seconds of high-rate data in RAM or fast local storage. When a trigger fires, the buffer is snapshotted together with $T_{post}$ seconds of subsequent data and written as a self-contained clip.

Common triggers:

- Emergency stop or protective stop
- Localization covariance above a threshold, or loss of localization
- Low-confidence perception output or model disagreement
- Unexpected wheel slip, motor current spike, or thermal alarm
- Human near-miss or proximity-zone intrusion
- Operator request or remote "pull" command from the fleet backend
- Random baseline (for example, 0.1–1% of intervals) for unbiased sampling

#### Compression

| Data Type | Options | Notes |
| --- | --- | --- |
| Structured logs and telemetry | zstd (levels 1–3), lz4 | lz4 and zstd fast levels trade ratio for low CPU use. Ratios depend on data entropy. |
| MCAP or rosbag2 files | Chunk-level zstd or lz4 | Chunk compression keeps files seekable. Avoid stacking file-level compression on top of chunk compression. |
| Images | JPEG, WebP, H.264/H.265/AV1 via hardware encoder | Video codecs exploit temporal redundancy, but decoding a single frame needs keyframe context. |
| Depth images | 16-bit PNG, zstd, specialized depth codecs | Lossy compression can corrupt metric depth. Validate against the consuming algorithm. |
| Point clouds | Voxel downsampling, quantization, octree or Draco-style compression, range-image encoding | Quantization precision must match the downstream use (mapping versus obstacle avoidance). |
| Text logs | zstd, gzip | Highly compressible. |

Raw images and already-compressed payloads (JPEG, H.264) compress poorly under general-purpose compressors. Compress at the semantic level (codec choice, resolution, frame rate) instead.

#### Deduplication and Delta Transfer

- Content-addressed storage (SHA-256 of a chunk or file) lets the server skip chunks it already holds. This helps when a robot re-uploads after a partial failure or when many robots upload identical map files or models.
- Delta encoding is effective for maps and models that change incrementally.

### Offload Strategies and Trade-offs

| Strategy | Mechanism | Strengths | Weaknesses | Best For |
| --- | --- | --- | --- | --- |
| **Streaming telemetry** | Continuous low-rate publish over MQTT/gRPC/Zenoh | Real-time visibility | Constant link usage, cellular cost | P0 data, health dashboards |
| **Event-triggered upload** | Upload clips on trigger over any permitted link | Fast incident visibility, small data | Misses non-triggered anomalies | P1 incident analysis |
| **Opportunistic offload** | Upload when on unmetered Wi-Fi or idle | Cheap, no operator effort | Unpredictable completion time | P2 logs |
| **Dock-based offload** | Wired or high-rate connection while charging | Highest throughput, predictable window | Window bounded by charge time, many robots at once | P3 raw data |
| **Site-gateway store-and-forward** | Robots offload to LAN edge server, which forwards over WAN off-peak | Decouples robot LAN speed from WAN speed, WAN outage tolerance | Extra infrastructure to run | Large sites |
| **On-demand pull** | Backend requests a specific time range and topics | Targeted, operator-driven | Requires data retained long enough on robot | Debugging, forensics |
| **Physical media swap** | Remove and replace a drive or SD card | Maximum bandwidth, no network dependence | Manual labor, latency in days, chain of custody | Remote sites, field trials, data campaigns |
| **Edge preprocessing** | Send features, labels, or summaries | Dramatic data reduction | Raw data lost unless also retained | High-volume perception fleets |

The sustained **bandwidth-delay product** of a physical media swap often exceeds any wireless link. A 4 TB drive moved overnight transfers at roughly 46 MB/s equivalent over 24 hours.

### Connectivity Characteristics

| Link | Strengths | Constraints | Policy Implication |
| --- | --- | --- | --- |
| Wired dock (Ethernet) | Highest and most stable throughput, unmetered | Only available while docked | Primary path for P3 bulk |
| Site Wi-Fi | Cheap, high peak rate | Shared airtime across all robots and clients, roaming interruptions, dead zones | Shape per robot and per site, tolerate TCP resets on roam |
| Private LTE/5G | Wide coverage, mobility handling | Capacity shared across cell, uplink typically weaker than downlink | Budget uplink carefully |
| Public cellular | Works anywhere with coverage | Metered, variable signal, NAT, per-device caps | P0 and P1 only, with a daily budget governor |
| Satellite | Remote coverage | High latency, expensive, very low capacity | P0 summaries only, store and forward for everything else |
| Mesh or point-to-point radio | Works in sites without infrastructure | Capacity decays per hop, antenna alignment | Treat as low-bandwidth link, prioritize aggressively |

Behavior, uplink asymmetry, and roaming characteristics vary by carrier, access point vendor, and site RF environment. Measure on the actual deployment.

### Bandwidth Math and Capacity Planning

#### Core Relationships

Transfer time for a payload of $S$ bytes over a link with nominal rate $B$ bytes/s and protocol efficiency $\eta$ is:

$$T = \frac{S}{\eta \cdot B}$$

where $\eta$ accounts for protocol overhead, retransmissions, and contention. Values in the range 0.5–0.9 are common [Inference: environment-dependent; measure per link].

The **backlog stability condition** says the on-robot spool stays bounded only if the long-run average production rate $\lambda$ (after reduction) is below the long-run average offload capacity $\mu$:

$$\lambda < \mu = \sum_i B_i \, \eta_i \, u_i$$

where $B_i$ is the rate of link $i$ and $u_i$ is the fraction of time that link is both available and permitted by policy for the class under consideration.

The **dock window requirement** for a robot producing $D_{shift}$ bytes of dock-only data per shift is:

$$\eta \cdot B_{dock} \cdot T_{dock} \ge D_{shift}$$

When $N$ robots share a site uplink $B_{site}$ concurrently, each gets approximately $B_{site}/N$ under fair sharing. With weights $w_i$, weighted fair share is:

$$B_i = B_{site} \cdot \frac{w_i}{\sum_j w_j}$$

The on-robot **disk sizing** must absorb an outage of length $T_{outage}$ during which offload is unavailable:

$$C_{disk} \ge (\lambda - \mu_{eff}) \cdot T_{outage} + C_{margin}$$

where $\mu_{eff}$ is the effective offload rate during the outage and $C_{margin}$ is headroom for watermarks and filesystem overhead.

A **token bucket** limiter with rate $r$ and burst size $b$ guarantees the number of bytes sent in any window of length $t$ is at most:

$$b + r \cdot t$$

On lossy paths, loss-based TCP congestion control is limited approximately by the **Mathis model**:

$$BW \lesssim \frac{MSS}{RTT} \cdot \frac{C}{\sqrt{p}}$$

with $C \approx 1.22$, packet loss probability $p$, and round-trip time $RTT$. This is an approximation for Reno-like behavior and does not describe every congestion-control algorithm.

**Example (Mathis)**

For $MSS = 1460$ bytes, $RTT = 100$ ms, and $p = 1\%$:

$$BW \lesssim \frac{1460 \times 8}{0.1} \cdot \frac{1.22}{\sqrt{0.01}} \approx 116{,}800 \times 12.2 \approx 1.4 \text{ Mbit/s}$$

Lossy cellular or Wi-Fi paths can therefore deliver far less than their nominal rate with loss-based congestion control.

#### Worked Fleet Example

A warehouse operates 50 autonomous mobile robots, each running an 8-hour shift (28,800 s). Raw logging would be 40 MB/s per robot.

| Component | Policy | Per-Robot Volume per Shift |
| --- | --- | --- |
| Raw (not retained) | 40 MB/s × 28,800 s | 1,152 GB (not uploaded) |
| Continuous camera | H.265 at 2 Mbit/s (0.25 MB/s) | 7.2 GB |
| Telemetry and diagnostics | 50 kbit/s (6.25 KB/s) | 0.18 GB |
| Event clips | 0.5% of raw, zstd ratio ≈ 1.5 | 1,152 × 0.005 ÷ 1.5 ≈ 3.84 GB |
| **Total retained for upload** |  | **≈ 11.2 GB** |

Fleet total per day: $50 \times 11.2 \approx 560$ GB.

The site WAN uplink is 200 Mbit/s = 25 MB/s.

- At 100% utilization: $560{,}000 / 25 = 22{,}400$ s ≈ 6.2 h.
- At a 60% bulk budget (the rest reserved for P0/P1 and OTA coordination): $22{,}400 / 0.6 \approx 37{,}333$ s ≈ 10.4 h.

This fits the 16 hours outside the shift but not a naive in-shift upload. The policy therefore routes P2/P3 to a site gateway on dock, and the gateway forwards to the cloud off-peak. The reduction from 1,152 GB to about 11.2 GB per robot (roughly 100×) is what makes the plan feasible.

**Conclusion (worked example):** Reduction (retention policy and codecs) did far more than any bandwidth-management trick could. Shaping and scheduling then make the remaining volume safe to move.

#### Cost Model

Monthly cost is the sum of the cellular, cloud-storage, and cloud-transfer components:

$$C_{month} = V_{cell} \cdot c_{cell} + V_{store} \cdot c_{store} + V_{egress} \cdot c_{egress}$$

Cellular data is usually the most expensive per byte, then cross-region or internet egress, then storage, which tiers down with age. Ingest into most cloud object stores is typically free or cheap, but pricing varies by provider and contract.

### Bandwidth Management Techniques

#### Traffic Shaping and QoS

**Principle:** shape *egress* at a rate slightly below the real bottleneck so the robot owns the queue. Otherwise the queue builds in an upstream device (access point, modem) and delays control traffic (bufferbloat).

**Marking.** Classify traffic with DSCP (Differentiated Services Code Point) values:

| Class | DSCP | TOS byte (hex) | Intent |
| --- | --- | --- | --- |
| P0 control/telemetry | EF (46) | `0xb8` | Low latency |
| P1 incident clips | AF41 (34) | `0x88` | High priority bulk |
| P2 routine logs | AF21 (18) | `0x48` | Normal |
| P3 bulk | CS1 (8) | `0x20` | Scavenger, background |

DSCP markings may be rewritten or cleared by carriers and some Wi-Fi infrastructure. Treat them as local scheduling hints and verify end to end.

**Example: HTB with fq_codel leaf queues**

```bash
#!/usr/bin/env bash
# shape-uplink.sh - class-based egress shaping for a robot uplink
set -euo pipefail

IFACE="${1:-wlan0}"
RATE_KBIT="${2:-20000}"   # set to ~85-95% of measured usable uplink

tc qdisc del dev "$IFACE" root 2>/dev/null || true
tc qdisc add dev "$IFACE" root handle 1: htb default 40

# Parent class: total shaped capacity
tc class add dev "$IFACE" parent 1:  classid 1:1  htb rate "${RATE_KBIT}kbit" ceil "${RATE_KBIT}kbit"

# 1:10 P0 (20% guaranteed), 1:20 P1 (40%), 1:30 P2 (30%), 1:40 P3 (10%)
# Every class may borrow up to the full parent rate when others are idle.
tc class add dev "$IFACE" parent 1:1 classid 1:10 htb rate "$((RATE_KBIT*20/100))kbit" ceil "${RATE_KBIT}kbit" prio 0
tc class add dev "$IFACE" parent 1:1 classid 1:20 htb rate "$((RATE_KBIT*40/100))kbit" ceil "${RATE_KBIT}kbit" prio 1
tc class add dev "$IFACE" parent 1:1 classid 1:30 htb rate "$((RATE_KBIT*30/100))kbit" ceil "${RATE_KBIT}kbit" prio 2
tc class add dev "$IFACE" parent 1:1 classid 1:40 htb rate "$((RATE_KBIT*10/100))kbit" ceil "${RATE_KBIT}kbit" prio 3

# Fair queuing with active queue management on each leaf
for c in 10 20 30 40; do
  tc qdisc add dev "$IFACE" parent 1:$c handle ${c}0: fq_codel
done

# Classify by DSCP (IPv4). CS1 and unmarked traffic fall to the default class 1:40.
tc filter add dev "$IFACE" parent 1: protocol ip prio 1 u32 match ip tos 0xb8 0xfc flowid 1:10
tc filter add dev "$IFACE" parent 1: protocol ip prio 1 u32 match ip tos 0x88 0xfc flowid 1:20
tc filter add dev "$IFACE" parent 1: protocol ip prio 1 u32 match ip tos 0x48 0xfc flowid 1:30
```

**Simpler alternative: CAKE** combines shaping, flow isolation, and DSCP-aware tins in one qdisc, and handles IPv4 and IPv6 classification:

```bash
tc qdisc replace dev wlan0 root cake bandwidth 20mbit diffserv4 nat
```

Qdisc availability and behavior depend on kernel version and enabled modules. Validate on the target image.

**Marking by process identity with nftables** avoids modifying application code. Run the bulk uploader under a dedicated user and mark its traffic as scavenger:



```
table inet robot_qos {
  chain output {
    type route hook output priority mangle; policy accept;
    meta skuid "robot-offload" ip dscp set cs1
    meta skuid "robot-offload" ip6 dscp set cs1
  }
}
```

**Marking in application code** (per socket):

```python
import socket

def mark_dscp(sock: socket.socket, dscp: int) -> None:
    # IP_TOS carries DSCP in the upper six bits
    sock.setsockopt(socket.IPPROTO_IP, socket.IP_TOS, dscp << 2)
```

**Ingress (download) shaping**, for example OTA downloads, requires redirecting ingress traffic to an IFB device because Linux shapes only egress natively. Policing ingress is less effective than shaping at the sender, so prefer server-side rate caps for downloads.

#### Application-Level Rate Limiting

Kernel shaping controls the link. Application rate limiting controls *what* is sent and enforces budgets that the kernel cannot see (daily cellular quota, per-class caps).

- **Token bucket** per class and per link, with rate updated dynamically from measured link quality.
- **Adaptive rate** driven by observed throughput, RTT inflation, or loss. Back off when RTT rises more than a configured factor over baseline.
- **Chunked transfers** (4–16 MiB parts) so that a pause, link change, or priority preemption costs at most one part of rework.
- **Pause and resume gates** that check link type, battery level, robot state, and time window *between* chunks.

#### Congestion Control and Transport Selection

- Loss-based algorithms (for example, CUBIC) reduce throughput sharply on lossy wireless links. Model-based algorithms (for example, BBR) are less sensitive to random loss but can be aggressive toward competing flows. Behavior varies by kernel version and path, so test before changing the system default.
- Background bulk transfers should yield to foreground traffic. On Linux, combine low-priority DSCP, shaping classes, application rate limits, and `ionice`/CPU cgroup limits. A dedicated low-priority congestion-control algorithm (LEDBAT-style) is not part of mainline Linux [Unverified: check target kernel].
- **QUIC / HTTP/3** supports connection migration across network changes (Wi-Fi to cellular), which helps with roaming. Some industrial sites block UDP, so keep an HTTPS/TCP fallback.
- **VPN overhead** reduces the effective MTU (for example, WireGuard commonly needs an MTU around 1420). Clamp MSS to avoid fragmentation and stalls.

#### Protocol Selection

| Protocol | Use | Notes |
| --- | --- | --- |
| MQTT (QoS 0/1/2, persistent sessions) | Small telemetry and events | Broker-mediated, good through NAT, QoS 1 gives at-least-once delivery |
| gRPC streaming | Structured streams with flow control and bidirectional commands | HTTP/2 flow control helps backpressure |
| HTTPS multipart / presigned URLs | Bulk file upload | Resumable, firewall-friendly, parallelizable |
| tus-style resumable upload protocol | Resumable uploads over HTTP | Standardized resume semantics |
| Zenoh (including ROS 2 bridge or `rmw_zenoh`) | WAN-friendly pub/sub and query for ROS 2 | Availability and support tier vary by ROS 2 distribution |
| DDS across WAN | Generally avoided | Multicast discovery and chatty traffic perform poorly across WAN. Use a discovery server, router, or bridge if required |
| WebRTC | Low-latency teleoperation video | Adaptive bitrate, jitter handling |
| Foxglove bridge or similar | Live visualization over WebSocket | For interactive sessions, not bulk offload |

#### Fleet-Level Scheduling and Admission Control

Individually well-behaved robots can still overwhelm a shared uplink or backend when they behave identically.

- **Jittered start times.** Add randomized delays so that 50 robots docking at shift change do not all start uploading in the same second (thundering herd).
- **Admission control with leases.** The backend or site gateway issues upload leases with a granted rate. Robots request a lease before bulk transfer and renew it periodically.
- **Backpressure signals.** Servers return `429 Too Many Requests` or `503` with a `Retry-After` header. Clients must honor it and apply exponential backoff with **full jitter**: $\text{sleep} \sim U(0, \min(cap, base \cdot 2^{n}))$.
- **Per-site and per-link caps.** Enforce aggregate limits at the gateway so that no combination of robots can exceed the WAN budget.
- **Priority aging.** To prevent starvation of old low-priority items, use effective priority $p_{eff} = p_{base} - \frac{age}{\tau}$ so that items eventually rise in the queue.
- **Time-of-day windows.** Schedule P3 forwarding for off-peak WAN hours or when customer-facing traffic is low.
- **Dock slot management.** If chargers are fewer than robots, offload time per robot is bounded by charging rotation. Include offload requirements in dock scheduling.

#### Coexistence with OTA Updates

**OTA (over-the-air) update delivery** pushes new software, firmware, or model artifacts to robots, usually as large downlink transfers. OTA and offload compete for Wi-Fi airtime (which is shared in both directions), cellular quota, and gateway capacity. A site-level **bandwidth budget ledger** divides capacity among traffic classes. For example:

| Share | Traffic |
| --- | --- |
| 15% reserved | Control, teleoperation, P0 telemetry |
| 25% | OTA downloads (staged, rate-limited, off-shift) |
| 60% | P1–P3 offload (shaped, preemptible) |

Rules of thumb:

- Pause P3 offload during an OTA download window or schedule them separately.
- Stagger OTA rollouts in waves so that not all robots download concurrently.
- Cache update artifacts on the site gateway so the WAN carries each artifact once.

#### Cellular Data Budget Governor

A **budget governor** enforces monthly data caps locally:

$$Q_{day}(d) = \frac{Q_{month} - U_{used}(d)}{days\_remaining(d)}$$

The governor allows P0 always, P1 until the daily budget is consumed, and blocks P2/P3 on metered links entirely. It reports remaining quota in telemetry so the backend can see exhaustion before it becomes an outage.

### Implementation: On-Robot Pipeline

#### Recording with rosbag2 and MCAP

```bash
ros2 bag record \
  --storage mcap \
  --storage-preset-profile zstd_fast \
  --max-bag-duration 60 \
  --max-cache-size 268435456 \
  -o /var/lib/robot/logs/active/run_$(date -u +%Y%m%dT%H%M%SZ) \
  /tf /tf_static /odom /diagnostics /scan /camera/color/image_raw/compressed
```

- Use **one** compression layer. The MCAP storage preset compresses chunks internally, so do not additionally enable file-level compression.
- Short, time-bounded splits (here, 60 s) give small units that can be uploaded, retried, and evicted independently.
- Record `compressed` image topics instead of raw ones when raw pixels are not required.
- Flag names and preset availability vary by ROS 2 distribution and rosbag2 version.

Useful MCAP command-line operations (flags vary by tool version):

```bash
mcap info clip.mcap                               # summarize topics, counts, time range
mcap filter clip.mcap -o slim.mcap -y '/scan|/odom|/tf.*'   # keep topics by regex
mcap recover truncated.mcap -o repaired.mcap      # salvage a file after power loss
```

#### Pre-Trigger Ring Buffer and Event Recorder

```python
from collections import deque

class PreTriggerBuffer:
    """Holds the most recent pre_ns of messages, bounded by time and bytes."""
    def __init__(self, pre_ns: int, max_bytes: int):
        self.pre_ns, self.max_bytes = pre_ns, max_bytes
        self.buf, self.nbytes = deque(), 0

    def push(self, t_ns: int, topic: str, payload: bytes) -> None:
        self.buf.append((t_ns, topic, payload))
        self.nbytes += len(payload)
        while self.buf and (t_ns - self.buf[0][0] > self.pre_ns or self.nbytes > self.max_bytes):
            _, _, old = self.buf.popleft()
            self.nbytes -= len(old)

    def snapshot(self) -> list:
        return list(self.buf)

class EventRecorder:
    def __init__(self, pre_ns, post_ns, max_bytes, write_clip):
        self.ring = PreTriggerBuffer(pre_ns, max_bytes)
        self.post_ns, self.write_clip = post_ns, write_clip
        self.open_events = []

    def on_message(self, t_ns, topic, payload):
        for ev in self.open_events:
            ev["msgs"].append((t_ns, topic, payload))
        self.ring.push(t_ns, topic, payload)
        for ev in [e for e in self.open_events if t_ns >= e["end_ns"]]:
            self.open_events.remove(ev)
            # write to *.tmp, fsync, then atomic rename into the P1 spool directory
            self.write_clip(ev["reason"], ev["msgs"])

    def trigger(self, t_ns, reason):
        self.open_events.append(
            {"reason": reason, "end_ns": t_ns + self.post_ns, "msgs": self.ring.snapshot()}
        )
```

Production implementations should merge overlapping event windows to avoid duplicated data and bound memory when many triggers fire in quick succession.

#### Declarative Upload Policy

Keep policy as versioned configuration that the fleet backend can distribute and roll out in stages, rather than hard-coding it:

```yaml
policy_version: 7
classes:
  P0:
    description: heartbeat, faults, pose, battery
    transport: mqtt
    max_rate_kbps: 32
    allowed_links: [dock, wifi, lte]
    spool_ttl_h: 6
    on_overflow: drop_oldest
  P1:
    description: triggered incident clips
    transport: https_multipart
    allowed_links: [dock, wifi, lte]
    lte_daily_cap_mb: 150
    spool_ttl_h: 72
    on_overflow: evict_lower_classes_first
  P2:
    description: continuous compressed logs
    transport: https_multipart
    allowed_links: [dock, wifi]
    require_battery_pct_above: 25
    spool_ttl_h: 48
    on_overflow: drop_oldest
  P3:
    description: full-fidelity raw data
    transport: https_multipart
    allowed_links: [dock]
    spool_ttl_h: 168
    on_overflow: drop_oldest
triggers:
  - {name: estop,             pre_s: 20, post_s: 10, class: P1}
  - {name: localization_lost, pre_s: 30, post_s: 15, class: P1}
  - {name: low_confidence,    pre_s: 5,  post_s: 5,  class: P2}
sampling:
  random_baseline_fraction: 0.005
disk:
  low_watermark_pct: 70      # start evicting acknowledged data
  high_watermark_pct: 85     # drop expired and lowest-priority data
  critical_watermark_pct: 95 # stop P3 capture; protect P0/P1 and robot operation
```

#### Priority-Aware Resumable Uploader

This illustrative uploader implements a persistent spool, link-policy gating, token-bucket pacing, resumable S3 multipart uploads with per-part SHA-256 checksums, and full-jitter backoff. Production systems should obtain scoped, short-lived credentials (or presigned URLs from the backend) rather than embedding long-lived keys on the robot.

```python
#!/usr/bin/env python3
import base64, hashlib, json, os, random, threading, time
from dataclasses import dataclass
from pathlib import Path

import boto3
from botocore.exceptions import BotoCoreError, ClientError

SPOOL = Path("/var/lib/robot/spool")          # P0..P3 subdirectories
PART_SIZE = 8 * 1024 * 1024                    # S3: parts >= 5 MiB except the last; max 10,000 parts

class LinkRevoked(Exception):
    pass

class TokenBucket:
    """At most burst + rate*t bytes in any window t. Keep burst >= PART_SIZE."""
    def __init__(self, rate_bps: float, burst: int):
        self.rate, self.capacity = float(rate_bps), int(burst)
        self.tokens, self._ts = float(burst), time.monotonic()
        self._lock = threading.Lock()

    def set_rate(self, rate_bps: float) -> None:
        with self._lock:
            self.rate = max(1.0, float(rate_bps))

    def consume(self, n: int) -> None:
        n = min(n, self.capacity)
        while True:
            with self._lock:
                now = time.monotonic()
                self.tokens = min(self.capacity, self.tokens + (now - self._ts) * self.rate)
                self._ts = now
                if self.tokens >= n:
                    self.tokens -= n
                    return
                wait = (n - self.tokens) / self.rate
            time.sleep(min(wait, 0.5))

@dataclass
class LinkState:
    kind: str            # "dock", "wifi", "lte", "none"
    metered: bool
    quota_left_mb: float

@dataclass
class RobotState:
    docked: bool
    task_active: bool
    battery_pct: float

def allowed(prio: int, link: LinkState, robot: RobotState) -> bool:
    if link.kind == "none":
        return False
    if prio == 0:
        return True
    if prio == 1:
        return (not link.metered) or link.quota_left_mb > 500
    if prio == 2:
        return (not link.metered) and robot.battery_pct > 25 and (not robot.task_active or link.kind == "dock")
    return link.kind == "dock" and robot.docked

def next_candidate(link: LinkState, robot: RobotState):
    for prio in range(4):
        if not allowed(prio, link, robot):
            continue
        files = sorted((SPOOL / f"P{prio}").glob("*.mcap"), key=lambda p: p.stat().st_mtime)
        if files:
            return prio, files[0]
    return None

class Uploader:
    def __init__(self, bucket: str, prefix: str, robot_id: str, limiter: TokenBucket):
        self.s3 = boto3.client("s3")
        self.bucket, self.prefix, self.robot_id, self.limiter = bucket, prefix, robot_id, limiter

    @staticmethod
    def _save(state_path: Path, state: dict) -> None:
        tmp = state_path.with_suffix(".tmp")
        tmp.write_text(json.dumps(state))
        os.replace(tmp, state_path)            # atomic on POSIX

    def upload(self, path: Path, still_allowed) -> None:
        key = f"{self.prefix}/{self.robot_id}/{path.name}"
        state_path = path.with_name(path.name + ".upload.json")
        if state_path.exists():
            state = json.loads(state_path.read_text())
        else:
            r = self.s3.create_multipart_upload(Bucket=self.bucket, Key=key, ChecksumAlgorithm="SHA256")
            state = {"upload_id": r["UploadId"], "parts": {}}
            self._save(state_path, state)

        size = path.stat().st_size
        n_parts = max(1, (size + PART_SIZE - 1) // PART_SIZE)
        with path.open("rb") as f:
            for part_no in range(1, n_parts + 1):
                if str(part_no) in state["parts"]:
                    continue                    # already uploaded before an interruption
                if not still_allowed():
                    raise LinkRevoked()         # link or policy changed; resume later
                f.seek((part_no - 1) * PART_SIZE)
                data = f.read(PART_SIZE)
                self.limiter.consume(len(data)) # part-level pacing; tc smooths within a part
                checksum = base64.b64encode(hashlib.sha256(data).digest()).decode()
                r = self.s3.upload_part(
                    Bucket=self.bucket, Key=key, UploadId=state["upload_id"],
                    PartNumber=part_no, Body=data, ChecksumSHA256=checksum,
                )
                state["parts"][str(part_no)] = {"ETag": r["ETag"], "ChecksumSHA256": checksum}
                self._save(state_path, state)

        parts = [{"PartNumber": int(n), **v} for n, v in sorted(state["parts"].items(), key=lambda kv: int(kv[0]))]
        self.s3.complete_multipart_upload(
            Bucket=self.bucket, Key=key, UploadId=state["upload_id"], MultipartUpload={"Parts": parts},
        )
        state_path.unlink()
        acked = SPOOL / "acked"
        acked.mkdir(exist_ok=True)
        os.replace(path, acked / path.name)     # evictable after retention rules run

def run(get_link, get_robot, uploader: Uploader) -> None:
    attempt = 0
    while True:
        cand = next_candidate(get_link(), get_robot())
        if cand is None:
            time.sleep(5)
            continue
        prio, path = cand
        try:
            uploader.upload(path, lambda: allowed(prio, get_link(), get_robot()))
            attempt = 0
        except LinkRevoked:
            time.sleep(2)
        except (BotoCoreError, ClientError, OSError):
            attempt += 1
            ceiling = min(300, 2 ** attempt)
            time.sleep(random.uniform(0, ceiling))   # full jitter
```

Writers must create spool files as `*.tmp` and atomically rename to `*.mcap` after `fsync`, so the uploader never sees partial files. Completed multipart uploads can also be verified server-side against the per-part checksums.

#### Service Isolation with systemd

Bulk offload must never compete with navigation, perception, or control for CPU, memory, or disk I/O:

```ini
[Unit]
Description=Robot bulk data offload (P2/P3)
After=network-online.target
Wants=network-online.target

[Service]
User=robot-offload
ExecStart=/opt/robot/bin/offload-uploader --classes P2,P3
Nice=19
IOSchedulingClass=idle
CPUWeight=10
MemoryMax=512M
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

Pinning real-time and perception processes to dedicated CPU cores (cpusets) and keeping the offload service off those cores further reduces jitter. Effectiveness depends on kernel configuration and workload.

#### Dock Detection with NetworkManager Dispatcher

Start high-rate offload only when the dock interface comes up:

```bash
#!/usr/bin/env bash
# /etc/NetworkManager/dispatcher.d/90-offload
IFACE="$1"; EVENT="$2"
if [ "$IFACE" = "dock0" ]; then
  case "$EVENT" in
    up)   systemctl start --no-block robot-offload-bulk.service ;;
    down) systemctl stop  --no-block robot-offload-bulk.service ;;
  esac
fi
```

Mark cellular and tethered connections as **metered** in the connection manager so that other system components (package managers, update clients) also respect the constraint.

#### Upload Manifest

Every upload batch should carry a manifest so the backend can index, verify, and deduplicate without opening files:

```json
{
  "schema": "robot-upload-manifest/1",
  "robot_id": "amr-0042",
  "site": "wh-east-1",
  "software_version": "2026.09.3",
  "policy_version": 7,
  "files": [
    {
      "name": "event_20261006T031512Z_estop.mcap",
      "bytes": 48213344,
      "sha256": "<hex digest>",
      "class": "P1",
      "trigger": "estop",
      "t_start_ns": 1790000000000000000,
      "t_end_ns": 1790000030000000000,
      "topics": ["/tf", "/odom", "/scan", "/camera/color/image_raw/compressed"]
    }
  ]
}
```

### Server-Side Ingest

**Responsibilities of the ingest tier:**

- Authenticate robots with per-device identity (mutual TLS or short-lived signed tokens).
- Issue scoped upload credentials or presigned part URLs, so robots never hold broad storage permissions.
- Enforce per-robot and per-site rate limits and respond with `Retry-After` under load.
- Verify checksums and manifest completeness, then mark items acknowledged.
- Index metadata (robot, site, software version, time range, trigger reason, topics) in a catalog for search.
- Tier and expire stored data.

**Presigned part URLs (backend side):**

```python
import boto3

def issue_part_urls(bucket, key, upload_id, part_numbers, ttl_s=900):
    s3 = boto3.client("s3")
    return {
        n: s3.generate_presigned_url(
            "upload_part",
            Params={"Bucket": bucket, "Key": key, "UploadId": upload_id, "PartNumber": n},
            ExpiresIn=ttl_s,
        )
        for n in part_numbers
    }
```

**Lifecycle policy** (S3 syntax shown; other clouds offer equivalent features). Aborting incomplete multipart uploads prevents silent storage cost from abandoned transfers:

```json
{
  "Rules": [
    {
      "ID": "raw-logs-tiering",
      "Status": "Enabled",
      "Filter": {"Prefix": "raw/"},
      "Transitions": [
        {"Days": 30,  "StorageClass": "STANDARD_IA"},
        {"Days": 180, "StorageClass": "GLACIER"}
      ],
      "Expiration": {"Days": 730},
      "AbortIncompleteMultipartUpload": {"DaysAfterInitiation": 7}
    }
  ]
}
```

### Reliability and Failure Handling

| Failure | Required Behavior |
| --- | --- |
| Power loss mid-write | Write to temporary names, `fsync`, rename atomically. Recover truncated MCAP or bag files with recovery tooling. |
| Process kill mid-upload | Persist multipart state (upload ID and completed parts) so a restart resumes instead of restarting. |
| Link flap or roam | Treat TCP resets as normal. Retry with backoff and resume at the part boundary. |
| Server unavailable (5xx, DNS, TLS) | Exponential backoff with full jitter. Cap retry rate fleet-wide to avoid synchronized retry storms. |
| Disk filling | Apply tiered watermarks: evict acknowledged data first, then expired data, then lowest-priority data. Never evict unacknowledged P0/P1 before lower classes, and never let logging endanger robot operation. |
| Clock jump or skew | Use monotonic clocks for durations and rate limiting. Record sync status and offsets in metadata so timestamps can be corrected or flagged. |
| Duplicate uploads | Make uploads **idempotent** using deterministic keys (robot ID plus file name plus hash). The server accepts a repeat without creating a second copy. |
| Corrupted upload | Verify per-part and whole-object checksums. Re-upload only failed parts. |
| Credential expiry | Refresh credentials ahead of expiry and treat 401/403 as a re-authentication trigger, not as a retry-forever condition. |
| Policy push failure | Keep the last known-good policy and fall back to it. Policy version is reported in telemetry. |

Delete local data only after the server has acknowledged it (the manifest is committed and checksums match), not when the upload call returns.

### Security, Privacy, and Compliance

- **Transport security.** Use TLS with mutual authentication (device certificates) for all offload paths. Rotate certificates and handle expiry in the uploader.
- **Least privilege.** Scope credentials to one robot's prefix and to write-only operations where possible. Short-lived presigned URLs limit the blast radius of a leaked token.
- **At-rest protection.** Encrypt on-robot storage (for example, with LUKS or filesystem encryption) when robots operate in places where theft or disassembly is possible, because spool data may contain site maps, imagery, and operational patterns.
- **Privacy at the edge.** Camera data may capture people, license plates, or screens. Apply redaction (blurring) or avoid retaining identifiable imagery before it leaves the robot, where regulation or contract requires it.
- **Retention and residency.** Define retention periods per class and honor regional data-residency constraints (route uploads to a region-appropriate endpoint). Applicable requirements depend on jurisdiction and contract; consult compliance owners.
- **Integrity.** Sign manifests or use per-file checksums so data tampering is detectable. Preserve chain of custody for incident data used in safety investigations.
- **Auditability.** Log which policy version produced each upload and who requested each on-demand pull.

### Observability and SLOs

Instrument the pipeline itself. Typical metrics:

| Metric | Why It Matters |
| --- | --- |
| `offload_backlog_bytes` by class | Leading indicator of $\lambda > \mu$ |
| `offload_oldest_unsent_age_seconds` by class | Directly maps to latency SLOs |
| `offload_sent_bytes_total` by class and link | Cost and quota tracking |
| Upload throughput and RTT per link | Detects degraded links and shaper misconfiguration |
| Retry count and error codes | Reveals server, credential, or network faults |
| Disk usage and watermark state | Early warning before data loss |
| Cellular quota remaining | Prevents surprise exhaustion |
| Drop count by reason (TTL, overflow) | Quantifies data loss against policy |
| Control-plane latency while offloading | Verifies shaping protects safety traffic |

```python
from prometheus_client import Counter, Gauge, start_http_server

backlog_bytes = Gauge("offload_backlog_bytes", "Unsent bytes", ["prio"])
oldest_age_s = Gauge("offload_oldest_unsent_age_seconds", "Age of oldest unsent item", ["prio"])
sent_bytes = Counter("offload_sent_bytes_total", "Bytes acknowledged by server", ["prio", "link"])
retries = Counter("offload_retries_total", "Upload retries", ["prio", "reason"])

start_http_server(9105)   # scraped locally, or forwarded as P0 telemetry
```

**Example SLOs**

- 95% of P1 incident clips are available in the cloud within 15 minutes of the trigger, when a permitted link exists.
- 99% of P2 logs are uploaded within 12 hours.
- Fewer than 0.1% of P0 telemetry samples are dropped under normal link conditions.
- Control-plane round-trip latency stays below its own budget regardless of offload activity.

Define SLOs per class and alert on burn rate, not just on instantaneous failures.

### Testing and Validation

Test with a **network emulator** and fault injection, not only on a healthy lab network.

```bash
# Degraded cellular profile: latency, jitter, loss, and rate limit
tc qdisc add dev eth1 root netem delay 80ms 30ms distribution normal loss 1% rate 3mbit

# Simulate link flapping: 30 s up, 10 s down
while true; do ip link set eth1 up; sleep 30; ip link set eth1 down; sleep 10; done
```

`netem` option support (such as `rate`) depends on kernel version.

| Scenario | Expected Result |
| --- | --- |
| Kill the uploader during part 7 of 20 | Restart resumes at part 7, no re-upload of earlier parts |
| Pull power during clip write | Spool contains only complete files plus recoverable partials |
| 24 hours with no connectivity | Spool stays within disk watermarks, P0/P1 preserved, lower classes evicted per policy |
| Connectivity returns for 50 robots simultaneously | Jitter and admission control prevent a thundering herd |
| Saturate uplink with P3 bulk | P0 latency and loss stay within budget |
| Server returns 429 with `Retry-After` | Clients back off as instructed |
| Duplicate upload of the same file | Server stores one copy, returns success |
| Expired or revoked credentials | Uploader re-authenticates, no tight retry loop |
| System clock steps backward | Rate limiter and timers remain correct |
| Cellular quota exhausted | Only P0 flows, other classes wait for an allowed link |

Also run **soak tests** (days of continuous operation) to catch slow leaks, such as unbounded spool growth, leaked file descriptors, or accumulated partial multipart uploads.

### Common Pitfalls

- **Recording everything and deciding later.** The data volume overwhelms storage, links, and budgets. Define consumers and retention first.
- **Unbounded buffers.** Large queues in the shaper, modem, or application inflate latency (bufferbloat) and can delay control traffic.
- **Shaping above the real bottleneck.** If the shaper rate exceeds the true link rate, queues form elsewhere and priorities have no effect.
- **Synchronized behavior.** Shift change, dock arrival, post-outage recovery, and cron schedules all create fleet-wide bursts without jitter.
- **Single-file, non-resumable uploads.** One dropped connection restarts a multi-gigabyte transfer.
- **Retry storms.** Fixed-interval retries across a fleet amplify a backend outage.
- **Deleting before acknowledgment.** Local deletion after a client-side "success" can lose data if the server never committed it.
- **DDS discovery over WAN.** Multicast-based discovery and chatty traffic do not scale across WAN links. Use a bridge or WAN-aware middleware.
- **Offload competing with the control stack.** Bulk work on the same CPU cores, disk, or network queue as navigation causes intermittent control degradation.
- **Ignoring flash wear.** Continuous high-rate logging to low-endurance SD cards causes early failures. Use appropriate storage and monitor wear indicators.
- **Selection bias.** Triggers capture only what the team already expects to be interesting. Keep a random baseline.
- **Orphaned multipart uploads.** Incomplete uploads accumulate cost silently without lifecycle abort rules.
- **MTU and MSS issues behind VPNs.** Stalled large transfers with small transfers working usually indicate fragmentation or path-MTU problems.
- **Invisible cellular costs.** Without a local budget governor, one misbehaving robot can consume a pooled plan.

### Troubleshooting Matrix

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Backlog grows without bound | $\lambda > \mu$, link rarely permitted, uploader stuck | Check per-class backlog and link-allowed time, tighten reduction, add dock or gateway capacity |
| Oldest unsent age spikes for P1 | Link policy too strict, quota exhausted, credential failure | Inspect gate decisions, quota, and auth errors |
| Control latency rises during uploads | Shaper above bottleneck, DSCP bleached, no class isolation | Lower shaper rate, verify markings, switch to CAKE or fq_codel |
| Uploads stall at same percentage | MTU or MSS problem, middlebox timeout, expired presigned URL | Test with smaller packets, shorten parts, refresh URLs |
| Throughput far below nominal on cellular or Wi-Fi | Packet loss with loss-based congestion control, poor signal, airtime contention | Measure loss and RTT, test alternative congestion control, reduce concurrent flows |
| Many robots fail at the same time of day | Synchronized schedule, backend rate limit, certificate expiry | Add jitter, inspect server limits and certificate dates |
| Disk full despite working uploads | Acknowledged data not evicted, retention too long, spool growth above $\mu$ | Review eviction job, watermarks, and ack flow |
| Duplicate objects in storage | Non-deterministic keys, retry after ambiguous failure | Use content-addressed or deterministic keys, enforce idempotency |
| Cloud storage bill grows unexpectedly | Abandoned multipart uploads, missing lifecycle rules, over-retention | Add abort rule, tier data, review retention by class |

**Key Points**

- Offloading is a policy problem first and a networking problem second. Classify data (P0–P3), define link rules and retention per class, and make the policy a versioned, remotely deployable artifact.
- Data reduction (selective capture, event triggers, codecs, edge inference) typically delivers orders-of-magnitude savings, far more than shaping alone.
- Use the stability condition $\lambda < \mu$ and the dock-window inequality to size links, docks, and disk before deployment.
- Shape egress below the real bottleneck, mark traffic by class (DSCP), and isolate bulk work with cgroups so offload never harms control and safety traffic.
- Use chunked, resumable, checksummed, idempotent transfers with persistent spool state. Delete locally only after server acknowledgment.
- Coordinate across the fleet with jitter, admission control, backpressure (`429`/`Retry-After`), per-site caps, and site gateways with store-and-forward.
- Treat cellular as a budgeted resource with a local quota governor, and share capacity with OTA updates through an explicit bandwidth ledger.
- Instrument backlog, oldest-unsent age, throughput, drops, and quota, and test with network emulation, power loss, and fleet-wide recovery scenarios.
- Behavior of qdiscs, congestion control, Wi-Fi roaming, carrier QoS, and tool flags varies by kernel, hardware, carrier, and ROS 2 distribution, so validate on the target platform.

**Conclusion**

Effective data offloading treats the fleet as a pipeline with explicit budgets: what is captured, what is retained, what is sent, over which link, and when. Prioritized classes, event-driven capture, resumable transfers, and traffic shaping keep high-value data flowing while protecting real-time robot behavior. Fleet-level scheduling, quota governance, and observability keep the system predictable as the number of robots, sensors, and sites grows.

**Related Topics**

- Telemetry and observability architecture for robot fleets (metrics, logs, traces)
- Staged OTA rollout strategies and artifact caching at site gateways
- Edge inference and on-robot data curation for ML data engines
- MCAP and rosbag2 internals, indexing, and recovery
- Zenoh and `rmw_zenoh` for WAN-friendly ROS 2 communication
- Linux traffic control: HTB, fq_codel, CAKE, IFB, and cgroup/eBPF-based classification
- Wi-Fi roaming, airtime fairness, and private LTE/5G deployment for robotics
- Data lifecycle management, tiered storage, and retention governance
- Privacy-preserving perception data handling (redaction, anonymization)
- Fleet remote configuration, feature flags, and policy rollout