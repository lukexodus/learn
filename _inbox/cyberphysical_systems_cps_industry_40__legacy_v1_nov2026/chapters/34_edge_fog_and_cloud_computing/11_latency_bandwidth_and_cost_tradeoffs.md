## Latency, Bandwidth, and Cost Trade-Offs


### Overview and Definitions

In a Cyber-Physical System (CPS), computation must be placed somewhere between the sensor and the data center. Three quantities dominate that placement decision:

- **Latency:** the time between a physical event and the system's response, usually measured end to end (sensing, processing, transport, decision and actuation).
- **Bandwidth:** the data-carrying capacity of a link (bit/s), and by extension the *volume* of data a design pushes through it.
- **Cost:** the total cost of ownership (TCO) of hardware, connectivity, cloud services, energy and operations.

**Refresher: the edge-fog-cloud continuum.** *Edge* nodes sit at or near sensors and actuators (devices, gateways, industrial PCs). *Fog* nodes are plant-level or regional aggregation servers. *Cloud* is elastic, centralized compute and storage reachable over a wide-area network (WAN). Moving computation up the stack gains scale and elasticity, and moving it down gains proximity and data locality.

**Core idea.** No tier is best on all three axes. Edge processing reduces latency and WAN bandwidth but adds hardware and operations cost. Cloud processing offers elasticity and low upfront cost but exposes the system to network delay, jitter, data-transfer charges and link capacity limits. Good architectures *quantify* these trade-offs per workload instead of choosing a tier by habit.

### The Core Tension

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="800" height="430" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#0f172a">Latency-Bandwidth-Cost Trade-Off (svg_diagram)</text>
<polygon points="400,70 120,360 680,360" fill="#f1f5f9" stroke="#334155" stroke-width="2" />
<text x="400" y="58" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Low latency</text>
<text x="120" y="384" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Low WAN bandwidth use</text>
<text x="680" y="384" text-anchor="middle" font-size="14" font-weight="bold" fill="#0f172a">Low cost (CapEx and OpEx)</text>
<circle cx="285" cy="225" r="9" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="302" y="229" font-size="13" fill="#0f172a">Edge-centric</text>
<circle cx="565" cy="305" r="9" fill="#dbeafe" stroke="#334155" stroke-width="1.5" />
<text x="549" y="309" text-anchor="end" font-size="13" fill="#0f172a">Cloud-centric</text>
<circle cx="400" cy="270" r="9" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="416" y="274" font-size="13" fill="#0f172a">Hybrid / hierarchical</text>
<text x="400" y="404" text-anchor="middle" font-size="11" font-style="italic" fill="#475569">Qualitative positioning of architectures: closer to a corner means stronger on that axis.</text>
<text x="400" y="420" text-anchor="middle" font-size="11" font-style="italic" fill="#475569">No placement is best on all three axes.</text>
</svg>

**Key Points**

- Latency and bandwidth pull computation *toward the data source*, and cost (especially elasticity and operations effort) often pulls it *toward the cloud*.
- A fourth force, reliability and data governance, usually reinforces the pull toward local processing.
- The right answer is often *hierarchical*: reduce data at the edge, correlate at the fog tier, and train and archive in the cloud.

### Latency

#### End-to-End Decomposition

$$T_{e2e} = T_{sense} + T_{dev} + T_{queue} + T_{tx} + T_{prop} + T_{remote} + T_{return} + T_{act}$$

| Component | Meaning | Typical drivers |
| --- | --- | --- |
| $T_{sense}$ | Sampling, exposure, ADC and sensor readout | Sampling rate, camera exposure and readout |
| $T_{dev}$ | Local preprocessing and feature extraction | MCU/CPU speed, algorithm |
| $T_{queue}$ | Waiting in buffers, switches, schedulers or server queues | Utilization, burstiness |
| $T_{tx}$ | Serialization delay, $L/R$ for $L$ bits on a link of rate $R$ | Payload size, link rate |
| $T_{prop}$ | Propagation delay, $d/v$ | Distance; light in fiber travels at about $2 \times 10^{8}$ m/s (about 5 µs per km one way) |
| $T_{remote}$ | Inference or processing at the remote tier | Hardware, model size, batching |
| $T_{return}$ | Result transport back | Same factors as the forward path |
| $T_{act}$ | Actuator and mechanical response | Valve, drive or gate response time |

**Propagation floor.** A 1,000 km one-way path costs at least $1000 \times 5\,\mu s = 5$ ms, so the round trip is at least 10 ms, regardless of how fast the equipment is. Geostationary satellite links have a physical minimum RTT of about $4 \times 35{,}786\ \text{km} / (3 \times 10^{5}\ \text{km/s}) \approx 477$ ms. Low-earth-orbit links are far shorter in principle, but real RTTs depend on routing and constellation geometry.

#### Industrial Timing Classes

| Class | Typical cycle or deadline (indicative) | Example | Natural placement |
| --- | --- | --- | --- |
| Motion / servo control | ~30 µs to ~1 ms | CNC axes, robot joints | Drive or controller, hard real-time fieldbus |
| Machine control (PLC) | ~1 ms to tens of ms | Interlocks, sequencing | PLC or edge controller |
| Inline analytics | ~10 ms to a few hundred ms | Vision-based reject decisions | Edge or fog |
| Supervisory (SCADA/HMI) | ~100 ms to seconds | Alarms, dashboards | Plant servers |
| Production management (MES) | Seconds to minutes | Scheduling, genealogy | Plant or cloud |
| Enterprise / fleet analytics | Minutes to days | Model training, benchmarking | Cloud |

Values are indicative and vary by application and standard.

#### Mean Latency Is Not Enough: Jitter and Tail Latency

Control and quality decisions fail on the *worst* cases, not the average. Specify latency as a percentile target (for example "p99 under 50 ms") together with a jitter bound.

Network delay is often heavy-tailed. A log-normal model with median $m$ and shape $s$ has percentile

$$x_q = m \cdot e^{\,s\,z_q}$$

where $z_q$ is the standard normal quantile ($z_{0.99} \approx 2.326$). For $m = 60$ ms and $s = 0.5$, $x_{0.99} \approx 60 \times e^{1.163} \approx 192$ ms, about 3.2 times the median.

**Tail amplification (fan-out).** If a decision requires $n$ independent sub-calls and each has probability $p$ of being slow, then

$$P(\text{at least one slow}) = 1 - (1-p)^n$$

For $p = 0.01$ and $n = 100$ this is $1 - 0.99^{100} \approx 0.63$. So a 1% slow-path rate per call becomes a 63% slow-path rate per decision.

#### Queueing Effects

**Refresher: M/M/1 queue.** A single server with Poisson arrivals (rate $\lambda$) and exponential service (rate $\mu$), with utilization $\rho = \lambda/\mu < 1$. The mean time in system is

$$W = \frac{1}{\mu - \lambda}$$

and the time in system is exponentially distributed with rate $\mu - \lambda$, so its $q$-th percentile is

$$W_q = \frac{-\ln(1-q)}{\mu - \lambda}$$

For $q = 0.99$ the numerator is $\ln 100 \approx 4.605$. For deterministic service (M/D/1) the mean waiting time in queue is $W_{q}^{wait} = \frac{\rho}{2\mu(1-\rho)}$, half the M/M/1 value, so predictable service times help latency.

At $\rho = 0.9$, the mean M/M/1 time in system is $10/\mu$, ten times the bare service time. High utilization is therefore a latency risk, not just an efficiency win.

**Capacity planning rule.** To keep the percentile $q$ of time in system below a budget $D_q$:

$$\mu \ge \lambda + \frac{-\ln(1-q)}{D_q}$$

For $\lambda = 40$/s, $q = 0.99$ and $D_q = 0.1$ s, this requires $\mu \ge 40 + 46.05 \approx 86$/s.

#### Determinism

Hard real-time control needs *bounded* delay, not just low average delay. Mechanisms include:

- **Time-Sensitive Networking (TSN):** a set of IEEE 802.1 standards for deterministic Ethernet, including time synchronization (802.1AS), scheduled traffic with the time-aware shaper (802.1Qbv), frame preemption (802.1Qbu/802.3br) and redundancy (802.1CB).
- **Industrial fieldbuses:** EtherCAT, PROFINET IRT and similar, with cyclic scheduled communication.
- **Local execution** on a real-time operating system, avoiding any shared WAN dependency.

### Bandwidth

#### Raw Data Rates

| Source | Parameters | Raw rate |
| --- | --- | --- |
| Temperature / pressure | 1 Hz, 4 B per sample | 4 B/s (32 bit/s) |
| Vibration, 3-axis | 25.6 kHz, 16-bit | 153.6 kB/s (about 1.23 Mbit/s) |
| Audio | 16 kHz, 16-bit mono | 32 kB/s (256 kbit/s) |
| Industrial camera | 5 MP, 8-bit mono, 20 fps | 100 MB/s (800 Mbit/s) |
| Uncompressed 1080p30 video | 1920 × 1080 × 3 B × 30 fps | about 186.6 MB/s (about 1.49 Gbit/s) |
| Compressed 1080p30 video | H.264/H.265 | roughly 2 to 10 Mbit/s, depending on content and settings |
| 3D lidar | e.g., 300k points/s × 16 B | about 4.8 MB/s (about 38 Mbit/s) before compression; varies by sensor |

#### Protocol Overhead and Payload Efficiency

For a payload of $P$ bytes and per-message overhead $H$ bytes, efficiency is

$$\eta = \frac{P}{P + H}$$

**Example.** An 8-byte reading published over MQTT with TLS on Ethernet/IP/TCP:

- MQTT PUBLISH: 2 B fixed header + 2 B topic length + 30 B topic = 34 B (plus the 8 B payload = 42 B)
- Ethernet + IP + TCP headers: 14 + 20 + 20 = 54 B
- TLS record overhead: about 29 B (varies with cipher suite)

Wire total is about 125 B for 8 B of data, so $\eta \approx 6.4\%$ (TCP acknowledgements not counted). Overhead is about 117 B per message.

#### Batching Trade-Off

Batching $n$ readings per message amortizes headers but adds buffering delay at sampling frequency $f$:

$$B_{reading} = P + \frac{H}{n}, \qquad T_{batch} = \frac{n-1}{f}$$

| Batch size $n$ | Bytes per reading ($P=8$, $H=117$) | Efficiency | Added delay at $f=10$ Hz |
| --- | --- | --- | --- |
| 1 | 125.0 | 6.4% | 0 s |
| 10 | 19.7 | 40.6% | 0.9 s |
| 60 | 9.95 | 80.4% | 5.9 s |

Choose $n$ from the latency budget, not just from bandwidth savings. Some cloud IoT services also meter messages in fixed-size blocks, commonly a few KB, so many tiny messages can cost more than fewer batched ones. Verify metering rules with the provider.

#### Bandwidth-Delay Product and TCP Limits

The data "in flight" needed to fill a path is the bandwidth-delay product:

$$BDP = R \times RTT$$

For $R = 100$ Mbit/s and $RTT = 60$ ms, $BDP = 6$ Mbit = 750 kB. A TCP sender with window $W$ is limited to $R \le W/RTT$. With a 64 KB window, that is $65536 \times 8 / 0.06 \approx 8.7$ Mbit/s, far below the link rate.

Loss also caps loss-based TCP throughput. The Mathis approximation is

$$R \approx \frac{MSS}{RTT}\cdot\frac{1.22}{\sqrt{p}}$$

For $MSS = 1460$ B, $RTT = 60$ ms and loss $p = 0.001$, $R \approx 7.5$ Mbit/s, even on a much faster link. This is an approximation for classic congestion control, and algorithms such as BBR behave differently. The practical lesson is that *long, lossy paths deliver far less than their nominal capacity*.

#### Network Technologies

| Technology | Typical latency (indicative) | Typical throughput (indicative) | Notes |
| --- | --- | --- | --- |
| Wired industrial Ethernet (EtherCAT, PROFINET IRT) | cycles from ~30 µs to a few ms | 100 Mbit/s to 1 Gbit/s | Deterministic, scheduled |
| TSN-enabled Ethernet | bounded, µs to ms for scheduled classes | 100 Mbit/s to 10 Gbit/s | Coexists with best-effort traffic |
| Wi-Fi 6/6E | a few ms to tens of ms, variable | hundreds of Mbit/s | Contention-based, jitter under load |
| Private 5G | commonly ~5 to 20 ms in practice [Inference]; URLLC *targets* 1 ms with very high reliability | hundreds of Mbit/s | Deterministic behavior needs careful configuration |
| LTE-M | tens to hundreds of ms | up to about 1 Mbit/s | Low power, wide area |
| NB-IoT | can reach seconds | tens of kbit/s | Very low power, deep coverage |
| LoRaWAN | seconds | ~0.3 to 50 kbit/s | Duty-cycle limits, small payloads |
| Fiber/leased WAN to cloud region | ~10 to 50 ms RTT regionally; 100 to 300+ ms intercontinental | 100 Mbit/s to 10 Gbit/s | Stable but distance-limited |
| Satellite | LEO tens of ms, GEO about 500 to 700 ms | Mbit/s class | For remote sites |

Figures vary strongly with deployment, and measurement on the real network is required.

### Cost

#### Cost Components

| Category | Examples | Behavior |
| --- | --- | --- |
| Edge hardware (CapEx) | Gateways, industrial PCs, accelerators (GPU/NPU/TPU), MCUs, enclosures, spares | Upfront, amortized over life |
| Edge operations | Fleet management, OTA updates, patching, monitoring, site visits ("truck rolls"), hardware replacement | Scales with *number of sites and nodes* |
| Connectivity | Private 5G/Wi-Fi infrastructure, leased lines, cellular data plans, SIMs | Fixed plus per-volume |
| Cloud compute | vCPU-hours, GPU-hours, serverless invocations | Scales with usage, can be elastic |
| Cloud storage | GB-months by storage class, requests, retention | Scales with retained volume |
| Data transfer | Egress, inter-region and inter-zone transfer, NAT or gateway processing | Often a surprise at scale; ingress is frequently free but pricing varies by provider |
| Managed IoT/messaging services | Per-message or per-connection charges, rules engines | Scales with message count |
| Energy | Device power, cooling, radio transmission | Critical for battery nodes |
| People | Data science, MLOps, DevOps, OT/IT integration, security | Often dominant and underestimated |
| Compliance and security | Certifications, audits, security tooling | Fixed to moderate |

Cloud provider pricing structures and rates change frequently, so use the current price lists in any real calculation. The examples below use symbolic or illustrative values.

#### Monthly TCO Model

$$C_{month} = \frac{C_{edge}}{M} + O_{edge} + C_{net} + C_{ingest} + C_{compute} + C_{storage} + C_{egress} + C_{people}$$

where $C_{edge}$ is edge capital cost amortized over $M$ months, and $O_{edge}$ is monthly edge operations cost. Network, ingest, compute, storage and egress terms are typically volume-dependent.

#### Break-Even Volume for Edge Data Reduction

Let $V$ be monthly raw data volume per node (GB), $r$ the data reduction factor achieved by edge processing, and $c_{path}$ the combined cost per GB of moving, ingesting, storing and processing data in the central path. Edge processing is cheaper when

$$\frac{H}{M} + O_{edge} + c_{path}\frac{V}{r} < c_{path} V$$

which gives

$$V^{*} = \frac{H/M + O_{edge}}{c_{path}\,(1 - 1/r)}$$

**Example (hypothetical numbers).** $H = 400$ USD amortized over $M = 36$ months gives 11.11 USD/month. Operations are $O_{edge} = 3$ USD/month, the central path costs $c_{path} = 8$ USD/GB (cellular-heavy), and the reduction is $r = 100$:

$$V^{*} = \frac{11.11 + 3}{8 \times 0.99} \approx 1.78 \text{ GB/month}$$

Any node generating more than about 1.8 GB/month would justify edge reduction under these assumptions. Cheap, wired, high-capacity networks (small $c_{path}$) push $V^*$ much higher, so the same node may not justify edge compute.

#### Hidden Costs

- **Edge:** device lifecycle management, security patching, spares and truck rolls, environmental hardening, skills for distributed systems, model and firmware version drift across a fleet.
- **Cloud:** egress and cross-zone charges, idle or over-provisioned GPUs, log and telemetry storage growth, premium support, and migration or lock-in costs.
- **Both:** integration with OT systems, security and compliance work, and data quality effort.

#### Value of Latency

Latency has diminishing value beyond the process time constant. Predictive maintenance on a pump with weeks of degradation lead time gains little from sub-second inference, while rejecting a defective part on a moving conveyor loses all value if the decision arrives after the part passes the reject gate. Compare the *business value lost per unit delay* with the *cost of the infrastructure that removes the delay*.

### Additional Trade-Off Dimensions

| Dimension | Effect on placement |
| --- | --- |
| Reliability and autonomy | Local processing keeps operating through WAN outages; cloud dependence needs store-and-forward and degraded modes |
| Privacy and data governance | Keeping raw video, audio and process recipes on site simplifies compliance and IP protection |
| Energy | For battery nodes, radio transmission frequently costs more energy than small-model local computation [varies by radio and workload], favoring local reduction |
| Model capability | Larger models fit cloud or fog GPUs, while MCU-class devices need compact models, so accuracy may trade against latency |
| Scalability and elasticity | Cloud absorbs bursty or growing workloads. Edge capacity must be provisioned for peak |
| Maintainability | Fewer, centralized deployments are easier to update than thousands of distributed ones |
| Security attack surface | More distributed nodes means more physical and network exposure, but less aggregated sensitive data in transit |
| Sustainability | Reduced data movement lowers network energy, while extra edge hardware adds embodied carbon [Inference on the net effect, which is workload-specific] |

### Quantitative Placement Modeling

#### Offload Decision

For a task with local processing time $T_{loc}$ and remote processing time $T_{rem}$, payload $D$ and link rate $B$:

$$\text{offload if } \; T_{rem} + \frac{D}{B} + RTT < T_{loc}$$

For battery devices, also compare energy:

$$E_{loc} = P_{active}T_{loc} \quad\text{vs.}\quad E_{off} = P_{tx}\frac{D}{B} + P_{idle}T_{rem}$$

#### Constrained Optimization

Choose a placement $x$ (which tier runs each function) to minimize cost subject to service-level constraints:

$$\min_{x} \; C(x) \quad \text{s.t.} \quad T_q(x) \le D_q,\;\; R(x) \le \phi\, B_{link},\;\; \rho(x) \le \rho_{max},\;\; A(x) \ge A_{min}$$

where $T_q$ is the percentile latency, $R$ the required link throughput, $\phi$ the planned utilization cap (for example 0.7), $\rho$ node utilization and $A$ availability. When multiple objectives matter without hard constraints, use a weighted normalized score

$$J(x) = \alpha\,\hat{T}(x) + \beta\,\hat{B}(x) + \gamma\,\hat{C}(x), \qquad \alpha + \beta + \gamma = 1$$

where hats denote values normalized to a common scale. Weights are subjective, so presenting the **Pareto front** (placements not dominated on any axis) is usually more honest.

#### Hybrid Cascade (Offload on Low Confidence)

A local model handles most inputs, and only low-confidence cases go to a larger remote model. With offload probability $p$:

$$E[T] = T_{loc} + p\,(T_{net} + T_{rem}), \qquad E[C] = c_{loc} + p\,(c_{net} + c_{rem})$$

**Example.** $T_{loc} = 5$ ms, $p = 0.05$, and $T_{net} + T_{rem} = 150$ ms gives $E[T] = 5 + 7.5 = 12.5$ ms, with remote calls reduced 20-fold. The *tail* is still governed by the offloaded 5%, so if the p99 requirement is tight, these cases need an explicit fallback (for example a safe default decision at the deadline).

### Worked Examples

#### Example A: Inline Vision Inspection

**Scenario.** Four 5 MP monochrome (8-bit) cameras each run at 10 fps. Parts move at 0.5 m/s and the reject gate is 0.2 m downstream.

**Raw data.** Each frame is 5 MB, so each camera produces 50 MB/s (400 Mbit/s) and four cameras produce 1.6 Gbit/s. With roughly 10:1 JPEG compression, a frame is about 0.5 MB, and 40 frames/s total is 20 MB/s (160 Mbit/s), or about 1.73 TB/day. That exceeds a typical plant WAN uplink budget.

**Deadline.** The part reaches the gate in $0.2 / 0.5 = 400$ ms. Subtracting about 30 ms for exposure and readout and about 50 ms for actuator response leaves roughly 320 ms for transport, inference and decision.

**Cloud path (illustrative).** Uploading a 0.5 MB frame at 100 Mbit/s takes $4 / 100 = 40$ ms, plus 60 ms RTT and 25 ms inference, so the median is about 125 ms. The aggregate of 160 Mbit/s still exceeds a 100 Mbit/s uplink, so the queue grows without bound. Even with sufficient bandwidth, p99 tail latency and WAN outages put the deadline at risk.

**Edge/fog path.** Run inference locally. If only about 0.5% of frames (defects) and their metadata are uploaded, the upload rate is $20\ \text{MB/s} \times 0.005 = 0.1$ MB/s, about 8.64 GB/day, a 200x reduction.

**Key Points**

- Bandwidth alone rules out the naive cloud design.
- Even when bandwidth suffices, the *tail* latency and availability of the WAN threaten a mechanical deadline.
- The cloud remains valuable for training on uploaded defect samples and fleet-wide analytics.

#### Example B: Vibration Sensor Fleet

**Scenario.** 1,000 sensors, each 3-axis at 25.6 kHz, 16-bit.

- Continuous streaming per sensor: $3 \times 25600 \times 2 = 153{,}600$ B/s, or 13.27 GB/day. Streaming raw data continuously from 1,000 sensors is rarely practical.
- Duty-cycled capture of 1 s every 10 min gives 144 captures/day, so $144 \times 153.6$ kB $\approx 22.1$ MB/day per sensor, or about 22.1 GB/day for the fleet (about 663 GB/month).
- With on-node feature extraction, each capture becomes a 128-byte feature record: $144 \times 128 = 18{,}432$ B/day per sensor, a **1,200x** reduction versus duty-cycled raw capture.

Because the response horizon (days to weeks) is slow relative to the cycle, the latency requirement is relaxed. The *bandwidth and battery* pressure drives the on-node reduction, and the central tier handles trend analysis across the fleet.

#### Example C: Placement Evaluation with a Queueing Model

See the code below. With the sample parameters, the hand-computed results are:

| Tier | Link check | $T_{tx}$ | p99 time in system | Estimated p99 latency | Monthly cost |
| --- | --- | --- | --- | --- | --- |
| Edge ($\mu=60$/s, RTT 1 ms, 1 Gbit/s) | 160 of 700 Mbit/s cap: pass | 4 ms | 230.3 ms ($\rho=0.67$) | about 235 ms | about 207 USD |
| Fog ($\mu=400$/s, RTT 8 ms, 1 Gbit/s) | pass | 4 ms | 12.8 ms ($\rho=0.10$) | about 25 ms | about 311 USD |
| Cloud ($\mu=1000$/s, RTT 60 ms, 100 Mbit/s) | 160 of 70 Mbit/s cap: **fail** | not evaluated | not evaluated | infeasible | not evaluated |

For a 320 ms deadline the edge tier is feasible and cheapest. For a 100 ms deadline only the fog tier qualifies, unless edge capacity is raised: at $\mu = 120$/s the edge p99 time in system falls to $4.605/80 \approx 57.6$ ms, giving about 62.6 ms total. Costs use hypothetical per-inference and per-GB rates.

### Code: Placement Evaluator

```python
import math
from dataclasses import dataclass

SECONDS_PER_MONTH = 30 * 24 * 3600

@dataclass(frozen=True)
class Tier:
    name: str
    rtt_ms: float               # fixed round-trip delay from the data source
    uplink_mbps: float          # usable link capacity from source to this tier
    mu_per_s: float             # service rate (inferences/s) for this model
    cost_per_inference: float   # USD: amortized compute + energy + operations (hypothetical)
    cost_per_gb: float          # USD: transport/ingest cost per GB sent to this tier (hypothetical)

@dataclass(frozen=True)
class Workload:
    rate_hz: float              # arrival rate (requests/s)
    payload_bytes: float        # bytes per request
    deadline_ms: float          # latency target at percentile q
    q: float = 0.99
    util_cap: float = 0.7       # maximum planned link utilization

def evaluate(t: Tier, w: Workload) -> dict:
    need_mbps = w.rate_hz * w.payload_bytes * 8 / 1e6
    if need_mbps > w.util_cap * t.uplink_mbps:
        return {"tier": t.name, "feasible": False,
                "reason": f"needs {need_mbps:.0f} Mbit/s > {w.util_cap * t.uplink_mbps:.0f} cap"}
    if w.rate_hz >= t.mu_per_s:
        return {"tier": t.name, "feasible": False, "reason": "unstable queue (lambda >= mu)"}

    tx_ms = w.payload_bytes * 8 / (t.uplink_mbps * 1e6) * 1000
    # M/M/1 sojourn-time percentile; summing percentiles is a conservative approximation
    resp_ms = -math.log(1 - w.q) / (t.mu_per_s - w.rate_hz) * 1000
    latency_ms = t.rtt_ms + tx_ms + resp_ms

    n_req = w.rate_hz * SECONDS_PER_MONTH
    gb = n_req * w.payload_bytes / 1e9
    cost = n_req * t.cost_per_inference + gb * t.cost_per_gb
    return {"tier": t.name, "feasible": latency_ms <= w.deadline_ms,
            "latency_ms": round(latency_ms, 1),
            "monthly_cost_usd": round(cost, 2),
            "need_mbps": round(need_mbps, 1)}

def pareto(results):
    """Keep options not dominated on (latency, cost); only meaningful for evaluated tiers."""
    ok = [r for r in results if "latency_ms" in r]
    front = []
    for r in ok:
        dominated = any(
            o is not r and o["latency_ms"] <= r["latency_ms"]
            and o["monthly_cost_usd"] <= r["monthly_cost_usd"]
            and (o["latency_ms"] < r["latency_ms"] or o["monthly_cost_usd"] < r["monthly_cost_usd"])
            for o in ok)
        if not dominated:
            front.append(r)
    return front

tiers = [
    Tier("edge",   1.0, 1000,   60, 2e-6, 0.00),
    Tier("fog",    8.0, 1000,  400, 3e-6, 0.00),
    Tier("cloud", 60.0,  100, 1000, 4e-6, 0.05),
]
w = Workload(rate_hz=40, payload_bytes=500_000, deadline_ms=320)

results = [evaluate(t, w) for t in tiers]
feasible = [r for r in results if r.get("feasible")]
best = min(feasible, key=lambda r: r["monthly_cost_usd"]) if feasible else None

for r in results:
    print(r)
print("cheapest feasible:", best)
print("pareto front:", [r["tier"] for r in pareto(results)])
```

### Code: Tail-Latency Monte Carlo

```python
import numpy as np

rng = np.random.default_rng(0)
N = 200_000

net_ms  = rng.lognormal(mean=np.log(60), sigma=0.5, size=N)   # RTT: median 60 ms, heavy tail
proc_ms = rng.exponential(scale=25, size=N)                   # processing plus queueing, mean 25 ms
total   = net_ms + proc_ms

for deadline in (100, 150, 200, 300):
    print(f"deadline {deadline:>3} ms -> miss probability {np.mean(total > deadline):.4f}")

p50, p95, p99 = np.percentile(total, [50, 95, 99])
print(f"p50={p50:.0f} ms  p95={p95:.0f} ms  p99={p99:.0f} ms")
```

The exact numbers depend on the seed and parameters. The qualitative result is that the median sits well inside the deadline, while the p99 sits several times above it. A design validated only on average latency can therefore miss a meaningful fraction of deadlines.

### Code: Emulating and Measuring Network Conditions

```bash
# Emulate a WAN path on a Linux test host (requires root; adjust the interface name)
sudo tc qdisc add dev eth0 root netem delay 60ms 15ms distribution normal loss 0.1% rate 100mbit

# Measure round-trip latency distribution and loss
ping -c 200 -i 0.2 <target-host>

# Measure achievable TCP throughput, then UDP at a target rate (reports jitter and loss)
iperf3 -s                                  # on the server
iperf3 -c <server> -t 30                   # TCP throughput
iperf3 -c <server> -u -b 100M -t 30        # UDP at 100 Mbit/s

# Remove the emulation
sudo tc qdisc del dev eth0 root
```

For true one-way delay and deterministic networks, clocks must be synchronized, for example with PTP (IEEE 1588) using `ptp4l`. Ordinary NTP-level accuracy is typically insufficient for sub-millisecond measurements. Behavior of `tc netem` options can vary by kernel version.

### Architecture Patterns

#### Data Tiering (Hot, Warm, Cold)

```mermaid
flowchart LR
    S["Sensors and machines"] --> E["Edge: hot tier, raw data for hours to days"]
    E -->|"features, events, aggregates"| F["Fog: warm tier, plant history for weeks to months"]
    F -->|"downsampled aggregates, model updates"| C["Cloud: cold tier, long-term archive and fleet analytics"]
    C -->|"models, configs, thresholds"| F
    F -->|"models, configs, thresholds"| E
```

Raw data stays where it is cheapest to hold and process, and each hop upward carries progressively smaller, more refined data. Control information (models, configuration, thresholds) flows downward.

#### Pattern Summary

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Cloud-centric | Stream everything to the cloud | Simplest, elastic, centralized management | High bandwidth cost, WAN latency and outage exposure, egress charges |
| Edge-first, cloud for analytics | Infer and filter locally; send events and aggregates | Low latency, low bandwidth, resilient | Edge fleet operations, limited local model size |
| Hierarchical (device, edge, fog, cloud) | Reduction and aggregation at each tier | Balanced; data stays in trust zones | Architectural complexity, more components to manage |
| Hybrid cascade | Local model plus remote model on low confidence | Low average latency and cost | Tail latency for offloaded cases, needs fallback logic |
| Store-and-forward | Buffer locally and sync opportunistically | Tolerates intermittent links | Delayed visibility, buffer sizing and ordering concerns |
| Split computing | Early layers on device, rest on gateway or fog | Reduces payload via compact intermediate features | Tight coupling between tiers |

### Data Reduction Techniques

| Technique | Mechanism | Typical effect (indicative) |
| --- | --- | --- |
| Report by exception / deadband | Send only when the value changes by more than a threshold | Often 10x to 100x for slowly varying signals |
| Downsampling with anti-aliasing | Reduce the sampling rate to the information bandwidth | Proportional to the rate ratio |
| Windowed aggregation | Send mean, min, max, RMS or percentiles per interval | Proportional to the window length |
| Feature extraction | FFT bands, statistical features, embeddings | Frequently 100x to 1,000x or more (see Example B) |
| Event-triggered capture | Buffer continuously, upload only around triggers (pre/post window) | Depends on event rate; can reach 100x to 10,000x |
| On-edge inference | Send labels, scores and metadata instead of raw data | 100x to 10,000x for vision and audio [workload dependent] |
| Lossless compression | LZ4, zstd, gzip | Often 2x to 10x on JSON and text |
| Time-series codecs | Delta-of-delta timestamps, XOR-encoded floats | Frequently several-fold to about an order of magnitude on regular series |
| Lossy media compression | JPEG, H.264/H.265 | Often 10x to 100x for images and video, with quality trade-offs |
| Compact encodings | Protobuf, CBOR instead of JSON | Commonly 2x to 5x smaller messages |
| Batching | Amortize protocol headers | See the batching table |
| Sampling | Upload a representative subset of normal data and all anomalies | Tunable |
| Tiered retention | Downsample older data progressively | Reduces storage cost over time |

**Caution.** Every reduction step loses information. Keep enough raw or near-raw data (locally, or sampled centrally) to retrain models, investigate incidents and detect drift.

### Decision Framework

```mermaid
flowchart TD
    A["Define task: deadline, percentile, data rate, privacy needs"] --> B{"Hard real-time or safety related? Deadline in single-digit ms?"}
    B -->|Yes| C["Device or edge-local deterministic path, fieldbus or TSN"]
    B -->|No| D{"Raw data rate exceeds usable WAN budget?"}
    D -->|Yes| E["Reduce at edge: filter, aggregate, infer locally"]
    D -->|No| F{"Needs heavy compute or fleet-wide context?"}
    F -->|Yes| G["Fog or cloud inference with edge pre-filtering"]
    F -->|No| H["Choose lowest-TCO tier that meets the latency SLO"]
    C --> I["Validate p99 latency, jitter and failure modes"]
    E --> I
    G --> I
    H --> I
    I --> J{"Cost and operations acceptable?"}
    J -->|No| K["Revisit placement or reduction level"]
    J -->|Yes| L["Deploy, monitor SLOs and cost, re-evaluate periodically"]
    K --> A
```

### Industry 4.0 Use Cases

| Use case | Latency need | Data volume | Typical placement | Rationale |
| --- | --- | --- | --- | --- |
| Inline machine vision | 10 to 300 ms, hard deadline | Very high | Edge / fog GPU or NPU | Bandwidth and deadline both rule out cloud inference |
| Closed-loop motion control | below ~1 ms | Low per loop | Drive or PLC | Needs determinism; no WAN dependence |
| Predictive maintenance | seconds to days | Medium to high raw, low after features | Edge feature extraction, fog/cloud trending | Slow response horizon, high raw volume |
| AMR/AGV fleet coordination | tens to hundreds of ms | Medium | On-vehicle perception, fog for traffic management | Local safety, shared planning |
| Worker safety monitoring (vision) | tens to hundreds of ms | High | Edge | Latency, privacy of video |
| Energy and utility optimization | seconds to minutes | Low to medium | Fog / cloud | Not latency critical; benefits from fleet-wide data |
| Digital twin synchronization | 100 ms to seconds | Medium | Fog with cloud for heavy simulation | Balance between fidelity and traffic |
| Remote monitoring over cellular or satellite | seconds | Constrained link | Edge aggregation and store-and-forward | Link cost and intermittent connectivity |

### Measurement and Service-Level Objectives

- Define **SLOs** with percentiles and windows, for example "p99 end-to-end latency below 50 ms over 5 minutes" plus a jitter bound and an availability target.
- Maintain a **latency budget** per stage (sensing, preprocessing, transport, inference, actuation) and verify each stage in isolation.
- Instrument with timestamps at each hop, using synchronized clocks.
- Track **cost per unit of useful output** (for example cost per inspected part or per monitored machine-month), not just aggregate spend.
- Monitor link utilization, queue depth, packet loss and retransmissions. Track cloud bills by category (compute, storage, transfer, messaging).
- Re-run the placement model whenever workloads, models, prices or network conditions change.

### Common Pitfalls

1. **Optimizing for mean latency** and ignoring p99 and jitter.
2. **Ignoring bandwidth utilization limits**: planning links near 100% utilization causes queueing delay and loss.
3. **Underestimating egress and message-metering charges** in cloud-centric designs.
4. **Underestimating edge operations cost**: patching, monitoring and replacement across hundreds of sites.
5. **Over-reducing data**, then lacking raw samples to retrain or audit models.
6. **Assuming nominal link speeds** instead of measured throughput under loss and RTT.
7. **Running edge nodes at high utilization**, producing long queues. Provision for peak and tail.
8. **Neglecting offline behavior**: no degraded mode when the WAN fails.
9. **Mixing best-effort and time-critical traffic** without traffic classes, scheduling or segmentation.
10. **Treating latency requirements as universal**: applying hard real-time constraints to workloads that tolerate minutes, which inflates cost.

### Best-Practice Checklist

1. Classify each function by deadline, percentile target, determinism need and data rate before choosing a tier.
2. Compute raw data rates and the reduction factor needed to fit the link at a planned utilization (for example 70% or less).
3. Model latency including queueing and tails, not only propagation and processing.
4. Build a TCO model with symbolic inputs, then plug in current prices and quotes. Include operations and people.
5. Compute break-even volumes for edge processing versus central processing.
6. Use hierarchical reduction: filter at the edge, aggregate at the fog, retain selectively in the cloud.
7. Keep deterministic control on local, bounded-latency networks (fieldbus or TSN), separate from best-effort IT traffic.
8. Design for disconnection with store-and-forward, local fallbacks and a safe default decision at the deadline.
9. Retain representative raw data and ground-truth feedback for retraining and auditing.
10. Monitor SLOs and cost continuously, and re-evaluate placement as the system evolves.

**Conclusion**

Latency, bandwidth and cost are coupled through physics (propagation delay, link capacity), queueing behavior and economics (hardware amortization, data-transfer pricing, operations effort). In Industry 4.0 settings, hard deadlines and high-rate sensors pull analytics toward the edge, while elasticity, fleet-wide context and operational simplicity pull it toward the cloud. The reliable approach is quantitative: measure data rates and tail latencies, model queueing and TCO, express requirements as percentile SLOs, and choose a hierarchical placement that reduces data close to the source while retaining the information needed for learning and oversight.

**Related Topics**

- Time-Sensitive Networking (IEEE 802.1 TSN) configuration and scheduling
- Private 5G and URLLC for industrial automation
- Queueing theory for capacity planning (M/G/1, priority queues)
- Network calculus and deterministic latency bounds
- OPC UA Pub/Sub and MQTT Sparkplug design patterns
- Time-series compression and tiered retention strategies
- Cloud cost management (FinOps) for IoT and data pipelines
- Edge fleet management and OTA update strategies
- Split computing and early-exit inference
- Digital twin architectures and synchronization fidelity
- Energy models for wireless transmission versus local computation
- Resilience patterns: store-and-forward, graceful degradation and failover