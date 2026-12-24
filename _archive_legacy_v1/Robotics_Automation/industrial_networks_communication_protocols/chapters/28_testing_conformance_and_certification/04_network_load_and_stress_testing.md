## Network Load and Stress Testing


### 1. Overview

**Network load testing** measures how a network or a network device behaves under expected and peak traffic. **Stress testing** pushes beyond specified limits to find the breaking point, observe failure behavior, and verify recovery. In industrial networks both are applied with a distinctive priority: the question is rarely "how fast can data move" but "does time-critical cyclic communication keep working while other traffic competes for the same links, queues, and CPUs?"

| Term | Meaning | Typical question |
| --- | --- | --- |
| Load test | Traffic at expected or peak design level | Do all requirements hold at design load? |
| Capacity / throughput test | Increase load to the maximum sustainable level | What is the highest zero-loss rate? |
| Stress test | Load beyond specification | What fails first, and how? |
| Spike test | Short, sharp burst on top of normal load | Do queues absorb bursts without disturbing cyclic traffic? |
| Soak (endurance) test | Sustained load for hours or days | Are there leaks, drift, or thermal and counter-overflow problems? |
| Breakpoint test | Ramp until a criterion is violated | At what load does latency or loss exceed the budget? |
| Recovery test | Remove or reduce load after overload | How quickly and completely does normal operation return? |
| Scalability test | Increase the number of nodes, flows, or connections | Where do tables, sessions, or CPU limits bite? |
| Robustness test | Valid and invalid traffic that targets the device itself | Does the device stay functional under undirected traffic and malformed frames? |

**Key Points**

- Industrial traffic mixes **periodic real-time flows** (small frames, fixed cycle, strict deadlines) with **best-effort flows** (engineering, diagnostics, IT). Tests must measure the real-time flows while the best-effort load is varied.
- The primary pass/fail evidence is application-level: missed cycles, watchdog events, connection drops, and cycle jitter, supported by frame-level counters and latency distributions.
- Always test in an isolated lab or a controlled maintenance window. Stress traffic on a live control network can stop production or create unsafe states.

### 2. Why Industrial Networks Need Load and Stress Tests

1. **Determinism under contention.** A single port carrying cyclic I/O, a firmware download, and a diagnostic tool can exceed a latency budget even when average utilization is low.
2. **Undirected traffic.** Broadcast and multicast frames are flooded to every participant, and unicast frames for unknown addresses are flooded as well. Field devices with small CPUs must still handle their cyclic traffic while receiving this load.
3. **Failure events create bursts.** Link failures, ring re-convergence, controller restarts, and mass device startup produce storms of discovery, ARP, and connection-setup traffic.
4. **Switch limits.** Buffer depth, MAC table size, multicast group count, and control-plane CPU capacity are finite and differ by product.
5. **Gateways and firewalls.** Session setup rate, concurrent sessions, and deep-packet inspection throughput limit what crosses zone boundaries.
6. **Change management.** Adding devices, enabling a new protocol, or upgrading uplinks changes the load profile. Tests turn "should be fine" into evidence.
7. **Certification.** Some protocol programs include netload tests. For PROFINET, a netload class describes how robust a device is against the amount of network traffic it must process, and an older article reports that passing the netload test became mandatory for certification under specification version 2.3.

### 3. Traffic Model

Industrial networks carry several traffic classes with different tolerance to delay and loss.

| Traffic class | Examples | Pattern | Tolerance |
| --- | --- | --- | --- |
| Cyclic real-time | PROFINET RT/IRT, EtherNet/IP implicit I/O, EtherCAT, OPC UA PubSub | Periodic, small frames, often multicast or fixed addresses | Very low delay and jitter; few consecutive misses before watchdog trips |
| Time synchronization | PTP / gPTP | Periodic, small frames | Needs bounded, symmetric delay |
| Acyclic / alarm | Alarms, parameter reads and writes, diagnostics | Event-driven | Moderate; must not be lost |
| Discovery / management | LLDP, DCP, ARP, DHCP, SNMP, mDNS | Bursts at startup and topology changes | Low priority but can load device CPUs |
| Supervisory | OPC UA client/server, MQTT, SCADA polling | Periodic, larger messages | Seconds-level tolerance |
| Bulk | Firmware downloads, backups, historians, video | High-volume streams | Best effort |
| Faulty / undirected | Broadcast storms, floods of unknown unicast, loops, malformed frames | Unplanned | Device must survive and recover |

A **workload model** specifies, per class: frame size distribution, rate, burstiness, addressing (unicast, multicast, broadcast), VLAN and priority, and the topology path.

### 4. Metrics and Definitions

| Metric | Definition | Notes |
| --- | --- | --- |
| Throughput (zero-loss) | Highest offered rate with no frame loss | Standard benchmarking definition; report per frame size |
| Goodput | Application payload rate delivered | Lower than line rate due to headers and overhead |
| Frame loss rate | Lost frames divided by offered frames, in percent | Also record where loss occurred (ingress, queue, egress) |
| Latency | Delay between transmission and reception | One-way needs synchronized clocks; round-trip does not |
| Jitter / packet delay variation | Variation of delay between packets | Specify the definition (difference from minimum, from mean, or successive differences) |
| Back-to-back burst capacity | Longest burst forwarded without loss | Indicates buffering |
| Reordering | Frames arriving out of sequence | Relevant for sequence-sensitive protocols |
| Cycle jitter | Deviation of cyclic frame arrival from the nominal period | Key industrial metric |
| Missed cycles / consecutive misses | Number of expected frames not seen in time | Compare with the protocol's watchdog tolerance |
| Connection stability | Application relationships or sessions dropped or restarted | Binary, high severity |
| Recovery time | Time from end of overload to normal operation | Specify the recovery criterion |
| Resource use | CPU, memory, queue occupancy, table fill | Collect from device counters or SNMP |

### 5. Quantitative Foundations

#### 5.1 Frame rate and utilization

For link rate $R$ (bit/s) and Ethernet frame length $L$ bytes (including the 4-byte FCS, so 64 to 1518), each frame occupies $L + 20$ bytes on the wire (7 bytes preamble, 1 byte start-of-frame delimiter, 12 bytes inter-frame gap). The maximum frame rate is:

$$FPS_{max}(L) = \frac{R}{8\,(L + 20)}$$

and the utilization produced by a rate $FPS$ is:

$$U = \frac{FPS \cdot 8\,(L + 20)}{R}$$

| Frame length (bytes) | 100 Mbit/s (frames/s) | 1 Gbit/s (frames/s) |
| --- | --- | --- |
| 64 | 148,810 | 1,488,095 |
| 128 | 84,459 | 844,595 |
| 512 | 23,496 | 234,962 |
| 1518 | 8,127 | 81,274 |

#### 5.2 Cyclic load

For devices $i$ sending frames of $L_i$ bytes every $T_i$ seconds, the load in one direction on a link is:

$$B = \sum_i \frac{8\,(L_i + 20)}{T_i}$$

**Example:** 100 devices, each sending one 100-byte frame every 2 ms toward a controller. Each frame uses $8 \times 120 = 960$ bits on the wire, so $B = 100 \times 960 / 0.002 = 48$ Mbit/s. That is 48 percent of a 100 Mbit/s link, but only 4.8 percent of a 1 Gbit/s link. Design guidelines for real-time protocols commonly reserve headroom for best-effort traffic; confirm the guideline for your protocol.

#### 5.3 Burst delay

Average utilization hides bursts. If all 100 devices in the example transmit in the same instant (phase-aligned cycles), the last frame waits behind 99 others at the aggregation port. Modeling the flow with an arrival curve $\alpha(t) = b + r\,t$ (burst $b$, sustained rate $r$) and a switch service curve $\beta(t) = R\,(t - T_s)^+$ (rate $R$, fixed latency $T_s$), network calculus gives the bounds for $r \le R$:

$$D \le T_s + \frac{b}{R} \qquad\qquad B_{max} \le b + r\,T_s$$

For the example, $b = 100 \times 960 = 96{,}000$ bits, so on a 100 Mbit/s link the queuing delay bound is $96{,}000 / 10^8 = 0.96$ ms (plus $T_s$). On 1 Gbit/s the bound falls to 0.096 ms. This shows why uplink speed and cycle phase staggering matter more than average utilization.

#### 5.4 Queueing and the knee of the curve

For a simple M/M/1 queue with utilization $\rho = \lambda / \mu$, mean time in system is $W = \frac{1}{\mu - \lambda} = \frac{1}{\mu}\cdot\frac{1}{1-\rho}$. Mean delay inflates sharply near saturation:

| Utilization $\rho$ | Delay inflation $1/(1-\rho)$ |
| --- | --- |
| 0.5 | 2 |
| 0.8 | 5 |
| 0.9 | 10 |
| 0.95 | 20 |
| 0.99 | 100 |

Industrial traffic is periodic and bursty, so the M/M/1 model is only a qualitative guide. The measured latency-versus-load curve has a **knee**; define the usable load as the largest load where the latency percentile of interest stays within budget:

$$\rho^{*} = \max\{\rho : L_{99}(\rho) \le L_{budget}\}$$

Also useful is Little's law, $L = \lambda W$, which relates mean queue content to arrival rate and mean delay.

#### 5.5 How long to run

To claim a loss probability below $p$ with confidence $C$ after $n$ loss-free trials:

$$n \ge \frac{-\ln(1-C)}{p}$$

**Example:** For $p = 10^{-6}$ and $C = 0.95$, $n \approx 3 \times 10^{6}$ frames. A 50,000 frames/s cyclic stream delivers that in about 60 s. Claims about rarer events (for example, $p = 10^{-9}$) require hours to days, which is the purpose of soak tests.

### 6. Reference Methodologies

| Methodology | Scope | Main tests |
| --- | --- | --- |
| RFC 1242 / RFC 2544 | Terminology and methodology for network interconnect devices | Throughput, latency, frame loss rate, back-to-back frames, system recovery, reset |
| RFC 2889 | LAN switching devices | Forwarding rate, address caching capacity, address learning rate, errored frame filtering, broadcast forwarding and latency, congestion control |
| RFC 6349 | TCP throughput | Path MTU, baseline round-trip time, bandwidth-delay product, TCP efficiency, buffer delay |
| ITU-T Y.1564 | Ethernet service activation | Configuration tests (committed and excess rates) and performance tests (loss, delay, delay variation, availability) |
| RFC 3393 | IP packet delay variation | Defines delay-variation metrics |
| PROFINET netload classes | Device robustness against network traffic | Cyclic traffic plus unicast, multicast, and broadcast load at class-defined levels |

Details such as frame sizes, trial durations, and number of repetitions are defined in the documents; verify against the current text. In RFC 2544, the standard Ethernet frame sizes are 64, 128, 256, 512, 1024, 1280, and 1518 bytes, and throughput is found by searching for the highest rate with no loss.

**Limitations to keep in mind:** RFC 2544-style tests use constant-rate streams, a single flow pair, and fixed frame sizes. Real industrial traffic uses many periodic flows, mixed sizes, multicast, and priority queues, so these tests must be supplemented with a realistic mix (an IMIX-style distribution) and cyclic emulation.

#### 6.1 PROFINET netload as an industrial example

- The netload class describes device robustness in relation to the amount of network traffic to be processed, with Class I as basic, Class II as standard, and Class III as advanced robustness.
- In normal operation the device must stay fully functional: an established PROFINET connection is not interrupted, a new connection can still be established, the device remains synchronized, remains reachable, and can send alarms. Non-real-time services may respond, but their availability is not guaranteed.
- The test adds unicast, broadcast, and multicast traffic of several protocols to the real-time traffic, simulating load levels from regular traffic up to overload.
- One training deck summarizes the maximum load for normal operation as 0.01 percent (Class I), 1 percent (Class II), and 5 percent (Class III) per traffic type [Unverified: confirm the exact figures in the current PI test specification].
- PI's test bundle includes a tester for netload robustness at 100 Mbit/s (formerly called the Security Level 1 tester) together with real-time and isochronous real-time testers, and is intended for preparing the mandatory certification tests.

### 7. Test Profiles

The figure shows a combined load profile that exercises several test types in one session.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="100%" role="img">
<rect x="0" y="0" width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Combined Load and Stress Profile (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="360" stroke="#495057" stroke-width="2" />
<line x1="80" y1="360" x2="840" y2="360" stroke="#495057" stroke-width="2" />
<text x="70" y="364" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">0%</text>
<text x="70" y="239" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">50%</text>
<text x="70" y="114" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">100%</text>
<text x="30" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a" transform="rotate(-90 30 210)">Offered background load (% of link capacity)</text>
<text x="460" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Time</text>
<line x1="80" y1="110" x2="840" y2="110" stroke="#c92a2a" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="838" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#c92a2a">Link capacity</text>
<line x1="80" y1="235" x2="840" y2="235" stroke="#868e96" stroke-width="1" stroke-dasharray="3,4" />
<text x="838" y="229" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#495057">Design load</text>
<path d="M80,310 L140,310 L140,235 L300,235 L300,110 L330,110 L330,235 L460,235 L460,85 L540,85 L540,235 L620,235 L620,185 L820,185" fill="none" stroke="#3b5bdb" stroke-width="3" />
<circle cx="110" cy="290" r="11" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="110" y="294" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">1</text>
<circle cx="220" cy="215" r="11" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="220" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">2</text>
<circle cx="315" cy="90" r="11" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="315" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">3</text>
<circle cx="395" cy="215" r="11" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="395" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">4</text>
<circle cx="500" cy="62" r="11" fill="#ffe3e3" stroke="#c92a2a" />
<text x="500" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">5</text>
<circle cx="580" cy="215" r="11" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="580" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">6</text>
<circle cx="720" cy="165" r="11" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="720" y="169" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">7</text>

<text x="450" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">1 Warm-up 2 Steady at design load 3 Spike 4 Recovery check 5 Overload 6 Recovery check 7 Soak</text>

</svg>

| Phase | Purpose | Pass criteria (example) |
| --- | --- | --- |
| 1 Warm-up | Establish connections, fill tables, stabilize | No errors; baseline latency and jitter recorded |
| 2 Steady design load | Verify requirements at expected peak | Cycle jitter, loss, and latency within budget |
| 3 Spike | Check buffering and priority handling | No missed cycles beyond tolerance |
| 4 Recovery check | Confirm return to baseline | Latency back to baseline within the specified time |
| 5 Overload | Find failure behavior | Cyclic connections survive or fail safe; no device crash or lockup |
| 6 Recovery check | Confirm complete recovery | No manual intervention needed |
| 7 Soak | Detect slow degradation | Metrics stay stable for the full duration |

Other profiles: **stepwise ramp** (increase in fixed steps with a dwell time per step), **breakpoint search** (binary search for the highest zero-loss or in-budget load), **saw-tooth** (repeated ramp and drop), and **randomized mix** (seeded random flows for reproducibility).

### 8. Test Workflow

```mermaid
flowchart TD
    A["Define objectives and requirements"] --> B["Build workload model and traffic matrix"]
    B --> C["Define metrics and acceptance criteria"]
    C --> D["Prepare isolated test bed and instrumentation"]
    D --> E["Calibrate generators and measurement path"]
    E --> F["Run baseline with no background load"]
    F --> G["Run load profile: steady, ramp, spike"]
    G --> H{"Criteria met?"}
    H -->|"Yes"| I["Run stress: overload and recovery"]
    H -->|"No"| J["Record failure point and diagnose"]
    J --> K["Tune design: QoS, shaping, topology, firmware"]
    K --> F
    I --> L["Run soak test"]
    L --> M["Analyze results and percentiles"]
    M --> N["Report, archive configuration, define regression suite"]
```

**Calibration** is essential: connect the generator directly to the analyzer (loopback) and verify that it can produce the intended rate and frame spacing, and that the capture path records every frame without drops and with known timestamp accuracy.

### 9. Test Bed and Tools

**Typical topology:** a controller and its field devices on the device under test (DUT), usually a switch or a device network segment; one or more traffic generators injecting background load; a passive tap or mirror port feeding a capture device; a time source if one-way delay or cross-device timing is measured; and a management path for collecting counters.

| Tool class | Examples | Notes |
| --- | --- | --- |
| Hardware testers | Commercial multi-port traffic generators and analyzers | Line-rate at all frame sizes, accurate hardware timestamps, standard test suites |
| Software line-rate generators | TRex, MoonGen, kernel pktgen | High rate on commodity hardware with suitable NICs and drivers; accuracy depends on host tuning |
| General generators | iperf3, Ostinato, Scapy, tcpreplay | Convenient; limited rate and timing accuracy, especially at small frames |
| Impairment emulation | Linux `netem`, dedicated hardware | Add delay, jitter, loss, reordering |
| Capture and analysis | tcpdump, tshark, Wireshark with industrial dissectors | Use hardware-timestamping NICs or taps for timing work |
| Device monitoring | SNMP, switch port counters, device diagnostics, sFlow | Correlate queue drops and CPU with observed effects |
| Protocol-specific testers | Vendor and consortium test tools (for example, real-time and netload testers in protocol test bundles) | Needed for certification-style runs |

#### 9.1 Background load with iperf3

```bash
# Receiver (sink)
iperf3 -s

# Sender: 200 Mbit/s of UDP with 1200-byte payloads for 5 minutes, JSON output
iperf3 -c 192.0.2.50 -u -b 200M -l 1200 -t 300 --json > load_200M.json

# Several parallel streams (distinct source ports) to create flow diversity
iperf3 -c 192.0.2.50 -u -b 50M -l 512 -P 4 -t 300 --json > load_4x50M.json
```

iperf3 rates are expressed for UDP payload, so wire-level utilization is higher than the configured rate. For frame sizes near the 64-byte minimum or for line-rate small-frame tests, use a hardware tester or a DPDK-based generator.

#### 9.2 Zero-loss throughput search (RFC 2544 style)

```python
import json
import subprocess


def run_trial(server: str, rate_mbps: float, payload: int, seconds: int = 60):
    cmd = ["iperf3", "-c", server, "-u", "-b", f"{rate_mbps:.2f}M",
           "-l", str(payload), "-t", str(seconds), "--json"]
    out = subprocess.run(cmd, capture_output=True, text=True, check=True).stdout
    summary = json.loads(out)["end"]["sum"]
    return summary["lost_percent"], summary.get("jitter_ms")


def zero_loss_rate(server: str, link_mbps: float, payload: int,
                   resolution: float = 1.0, loss_limit: float = 0.0) -> float:
    """Binary search for the highest offered rate with loss <= loss_limit."""
    lo, hi, best = 0.0, float(link_mbps), 0.0
    while hi - lo > resolution:
        mid = (lo + hi) / 2
        loss, jitter = run_trial(server, mid, payload)
        print(f"{mid:8.2f} Mbit/s  loss={loss:.4f}%  jitter={jitter} ms")
        if loss <= loss_limit:
            best, lo = mid, mid
        else:
            hi = mid
    return best


if __name__ == "__main__":
    print("zero-loss rate:", zero_loss_rate("192.0.2.50", 940.0, 1200), "Mbit/s")
```

**Output** (illustrative)

```text
  470.00 Mbit/s  loss=0.0000%  jitter=0.021 ms
  705.00 Mbit/s  loss=0.0000%  jitter=0.034 ms
  822.50 Mbit/s  loss=1.8300%  jitter=0.210 ms
  763.75 Mbit/s  loss=0.0000%  jitter=0.052 ms
  ...
zero-loss rate: 781.4 Mbit/s
```

Field names in iperf3 JSON can vary slightly across versions. Check your version's output.

#### 9.3 Software line-rate stream (TRex stateless profile, illustrative)

```python
from trex_stl_lib.api import *


class SmallFrameFlood(object):
    def create_stream(self):
        base = Ether() / IP(src="16.0.0.1", dst="48.0.0.1") / UDP(dport=12, sport=1025)
        pad = max(0, 128 - len(base) - 4) * "x"        # 128-byte frame including FCS
        return STLStream(packet=STLPktBuilder(pkt=base / pad),
                         mode=STLTXCont(pps=100000))      # 100,000 frames/s

    def get_streams(self, direction=0, **kwargs):
        return [self.create_stream()]


def register():
    return SmallFrameFlood()
```

API details differ across TRex versions; consult the documentation of the version in use.

#### 9.4 Cyclic traffic monitor

The most important observation is whether cyclic frames keep arriving on time. Extract timestamps of one cyclic stream from a capture, then compute inter-arrival statistics and missed cycles.

```bash
# Timestamps of one device's cyclic frames (filter and address are examples)
tshark -r load_test.pcapng -Y "pn_rt && eth.src == 00:1b:1b:aa:bb:cc" \
       -T fields -e frame.time_epoch > cyc_times.txt
```

```python
import sys
import numpy as np

T = float(sys.argv[1])                  # nominal cycle time in seconds, e.g. 0.002
WATCHDOG_CYCLES = int(sys.argv[2])      # tolerated consecutive misses, e.g. 3

ts = np.loadtxt(sys.stdin)
dt = np.diff(ts)
jitter = dt - T
missed = np.maximum(np.rint(dt / T).astype(int) - 1, 0)   # absent cycles inside each gap

print(f"frames: {len(ts)}")
print(f"mean interval: {dt.mean()*1e3:.4f} ms")
print(f"jitter p99 / max: {np.percentile(np.abs(jitter), 99)*1e6:.1f} us / "
      f"{np.abs(jitter).max()*1e6:.1f} us")
print(f"missed cycles total: {missed.sum()}")
print(f"longest run of missed cycles: {missed.max()}")
print("WATCHDOG RISK" if missed.max() >= WATCHDOG_CYCLES else "within watchdog tolerance")
```

Run as `python3 cycle_monitor.py 0.002 3 < cyc_times.txt`.

**Output** (illustrative)

```text
frames: 150000
mean interval: 2.0000 ms
jitter p99 / max: 38.2 us / 412.7 us
missed cycles total: 0
longest run of missed cycles: 0
within watchdog tolerance
```

#### 9.5 Impairment and counters

```bash
# Add 2 ms delay with 0.5 ms variation and 0.1% loss on the uplink interface
sudo tc qdisc add dev eth1 root netem delay 2ms 0.5ms loss 0.1%
# ... run the profile ...
sudo tc qdisc del dev eth1 root

# Interface statistics before and after a run (compare drops, errors, overruns)
ip -s link show dev eth1
ethtool -S eth1 | grep -Ei "drop|err|over|pause"
```

### 10. What to Test per Device Type

| DUT | Load/stress focus | Typical observations |
| --- | --- | --- |
| Unmanaged / managed switch | Forwarding rate, buffer behavior, MAC table size, multicast handling, QoS under congestion, control-plane CPU under topology change, redundancy re-convergence under load | Queue drops per priority, latency percentiles, table overflow behavior, flooding of unknown unicast |
| TSN switch | Overload of non-scheduled traffic, stream policing, gate schedule integrity | Scheduled traffic unaffected, policing counters, no schedule violations |
| Router / firewall | Session setup rate, concurrent sessions, inspection throughput, rule-set size | Throughput versus rule count, session table exhaustion behavior, latency added |
| Gateway (protocol conversion) | Translation rate, queue overflow, subscription counts | Data staleness, dropped updates, memory use |
| Controller / PLC | Ingress robustness, communication task CPU share, connection scaling | Scan time impact, connection drops, diagnostic buffer |
| Field device | Undirected traffic robustness, cyclic maintenance under flooding | Cyclic exchange continues, alarms still sent, no reset |
| Wireless link | Contention with other traffic, retransmissions, roaming under load | Latency tail, loss bursts, retry statistics |
| Redundancy protocol (ring, parallel paths) | Failover time under background load | Recovery time and frames lost during switchover |

### 11. Stress Behavior and Failure Analysis

Specify **expected failure semantics** before the test:

| Behavior | Acceptable? | Comment |
| --- | --- | --- |
| Graceful degradation: non-real-time services slow down, cyclic traffic continues | Yes | The target behavior for priority-aware designs |
| Controlled loss of non-critical traffic with counters incremented | Yes | Verify counters are accurate |
| Cyclic connection drops and re-establishes automatically after load ends | Depends on the process | Check the application's tolerance and safe-state behavior |
| Device restarts or locks up | Normally not | Record as a robustness failure |
| Memory growth, handle leaks, counter overflow over time | No | Found in soak tests |
| Corrupted or reordered data delivered as valid | No | Safety-relevant |
| Incomplete recovery that needs manual intervention | No | Fail the recovery criterion |

Link observed effects to causes using counters from each hop: ingress errors, queue drops per priority, pause frames, CPU, and table occupancy. When the network is loaded by frames targeted at a device (not just passing through), distinguish between losses in the switch fabric and losses in the device's network interface or software stack.

### 12. Acceptance Criteria Example

| Criterion | Requirement (example) |
| --- | --- |
| Cyclic loss at design load | 0 missed cycles over 1 hour |
| Cycle jitter at design load | p99.99 under 10 percent of the cycle time |
| Cyclic loss at spike | Fewer consecutive misses than the watchdog tolerance (for example, at most 1) |
| Latency budget | End-to-end p99.9 under the control-loop budget |
| Connection stability | 0 dropped application relationships through overload and recovery |
| Recovery time | Latency and jitter back to baseline within 30 s after overload |
| Soak | No metric drift above 5 percent over 24 hours |
| Resource headroom | Switch queue occupancy and device CPU below defined limits at design load |

Requirements here are examples. Derive real values from the process: control loop timing, protocol watchdog settings, and safety analysis.

### 13. Analysis and Reporting

- **Report distributions, not only averages.** Use p50, p99, p99.9, p99.99, and the maximum. A single worst-case outlier can be the event that trips a watchdog.
- **Use time-aligned series.** Plot offered load, latency, loss, queue depth, and CPU on a common time axis to see causality.
- **Plot the latency-versus-load curve** and mark the knee and the budget line.
- **Account for measurement artifacts.** Closed-loop generators that wait for a response before sending the next request under-report latency during stalls (the "coordinated omission" problem). Use open-loop load for latency measurements.
- **State uncertainty.** Record timestamp accuracy, clock synchronization method, and capture loss.
- **Archive the configuration:** firmware versions, switch configuration, VLAN and QoS maps, generator profiles, random seeds, tool versions.

**Report outline**

1. Objective and scope
2. Test bed description (topology, devices, versions)
3. Workload model and profiles
4. Metrics and acceptance criteria
5. Results per phase (tables and plots)
6. Failure analysis and root causes
7. Conclusions, limits, and recommendations
8. Appendices: raw data location, scripts, configurations

### 14. Safety and Practical Rules

- Use an isolated lab network or a controlled maintenance window. Never inject stress traffic into a live production network without a risk assessment.
- Disconnect or protect actuators and safety functions in the tested segment, and ensure outputs go to a safe state if communication fails.
- Limit stress traffic to the intended ports with ingress filtering and physical separation.
- Keep a kill switch (physical or automated) on traffic generators.
- Monitor temperature and power for long soak tests of embedded devices.
- Treat discovered vulnerabilities (a device crashing on specific frames) as security findings and follow responsible disclosure.

### 15. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Testing only average utilization | Missed burst-induced violations | Test bursts, phase alignment, and microbursts |
| Ignoring multicast and broadcast | Real networks flood these frames | Include all three address types and unknown-unicast flooding |
| Uncalibrated generator | Results reflect the tool, not the DUT | Loopback calibration; verify rates and timestamps |
| Software generator at small frames | Cannot reach line rate; jittery timing | Use hardware or DPDK generators |
| Single frame size | Hides per-packet and per-byte limits | Use multiple sizes and an IMIX |
| Short runs | Rare events not observed | Size runs with the confidence formula; add soak tests |
| No recovery measurement | Overload "passes" but the system stays degraded | Always include recovery phases |
| Mixing generator traffic with the observed flow | Self-interference | Separate paths or flows and tap points |
| Closed-loop latency measurement | Underestimated tail latency | Use open-loop generation |
| Different firmware on each run | Not reproducible | Version-control the full configuration |
| Not testing management and control-plane load | Switch CPU saturation under topology change goes unnoticed | Include protocol storms (discovery, ring events) |

### 16. Checklist

1. Define the requirement set: cycle times, watchdog tolerances, latency budgets, availability needs.
2. Build the traffic matrix, including cyclic, acyclic, management, and bulk traffic.
3. Choose metrics and acceptance criteria with explicit percentiles.
4. Prepare an isolated test bed with taps, time source, and counters.
5. Calibrate the generators and capture path.
6. Run baseline, steady, spike, overload, recovery, and soak phases.
7. Test unicast, multicast, and broadcast load, and failure events (link loss, ring switchover, controller restart).
8. Analyze distributions, correlate with device counters, and identify the knee.
9. Document, archive, and convert findings into regression tests for each design or firmware change.

**Conclusion**

Network load and stress testing translates the abstract question of whether an industrial network is "fast enough" into measurable evidence about cyclic determinism, buffer and table limits, undirected-traffic robustness, failure behavior, and recovery. Effective tests combine a realistic workload model, calibrated generators, precise timestamps, application-level observation of cycles and connections, and quantitative analysis such as frame-rate arithmetic, burst-delay bounds, and statistical run-length planning. Results should be reported as distributions with explicit acceptance criteria, and repeated whenever the topology, configuration, or firmware changes.

**Related Topics**

- Benchmarking methodology for network devices (RFC 2544, RFC 2889, RFC 6349, ITU-T Y.1564)
- PROFINET netload classes and robustness testing
- Quality of Service, VLAN priority mapping, and traffic shaping in industrial Ethernet
- TSN scheduled traffic, stream policing, and overload isolation
- Network calculus for worst-case latency bounds
- Broadcast and multicast management (IGMP snooping, storm control)
- Ring and redundancy protocol recovery time measurement
- Packet capture with hardware timestamps and PTP-based one-way delay measurement
- Fuzzing and communication robustness testing for industrial devices
- Firewall and gateway performance testing for OT/IT boundaries
- Digital twins and network simulation for capacity planning