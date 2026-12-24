## Network Diagnostics and Packet Analysis


### Introduction

**Network diagnostics** is the systematic process of observing, measuring, and reasoning about network behavior to locate the cause of a communication problem. **Packet analysis** is the inspection of captured frames and packets (headers, payloads, timing, and sequence) to reconstruct what actually happened on the wire.

In robotics and automation, diagnostics must cover a wide spread of media and protocols: Ethernet with TCP/UDP/IP, DDS/RTPS (the wire protocol under ROS 2), industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, OPC UA), CAN and CANopen, MQTT, and Wi-Fi. Faults are frequently intermittent, timing-sensitive, and tied to mobility, so evidence must be captured in a way that preserves timing and minimally disturbs the system.

> Behavior, flags, and output formats described here vary by tool version, kernel, driver, NIC, switch vendor, and middleware release. Validate commands in a safe environment before using them on a production cell. Capturing traffic may be restricted by policy, and captured payloads can contain sensitive data.

**Key Points**

- Diagnose by hypothesis: observe symptoms, localize the layer, capture evidence, then confirm or reject the hypothesis.
- The vantage point of a capture determines what it can prove. A capture on the sender's host does not prove what the receiver saw.
- Timestamps are only as trustworthy as the capture path (software, kernel, NIC hardware, or tap) and the clock behind it.
- Capture the smallest sufficient data, at the right place, for the right duration.

---

### Diagnostic Methodology

#### Layered Troubleshooting Approach

Work from the physical layer upward (bottom-up) when the failure is total, from the application downward (top-down) when the application reports a specific error, or use divide-and-conquer by testing a mid-layer (for example, IP reachability) and moving toward the failing side.

| Layer | Question | Typical Tools |
| --- | --- | --- |
| Physical | Is there link, and is signal quality adequate? | `ethtool`, link LEDs, cable tester, `iw`, spectrum analyzer |
| Link (L2) | Are frames flowing, and are there errors, loops, or VLAN mismatches? | `ip -s link`, `ethtool -S`, `bridge`, switch counters, Wireshark |
| Network (L3) | Is routing, addressing, and multicast membership correct? | `ip addr`, `ip route`, `ping`, `traceroute`, `ip maddr` |
| Transport (L4) | Are connections established, and is throughput or retransmission abnormal? | `ss`, `iperf3`, Wireshark TCP analysis |
| Middleware | Is discovery completing, are QoS policies compatible? | `ros2` CLI, `rtps` dissector, vendor tools |
| Application | Are messages valid, timely, and semantically correct? | Application logs, `ros2 topic hz/delay`, protocol dissectors |

```mermaid
flowchart TD
    A[Symptom reported] --> B[Define scope: which devices, links, times]
    B --> C{Link up and error counters clean?}
    C -- No --> D[Inspect cabling, PHY, duplex, EMI, switch port]
    C -- Yes --> E{IP reachability and routing correct?}
    E -- No --> F[Check addressing, VLAN, routes, ARP, firewall]
    E -- Yes --> G{Multicast and discovery working?}
    G -- No --> H[Check IGMP snooping and querier, domain ID, firewall]
    G -- Yes --> I{Data flowing at expected rate and latency?}
    I -- No --> J[Capture packets, analyze loss, delay, jitter, QoS]
    I -- Yes --> K[Inspect application semantics and timing]
    D --> L[Form hypothesis and test]
    F --> L
    H --> L
    J --> L
    K --> L
    L --> M{Resolved?}
    M -- No --> B
    M -- Yes --> N[Document root cause and add monitoring]
```

#### Evidence-Driven Practice

1. **Establish a baseline.** Record normal rates, latency, and error counters while the system is healthy. Without a baseline, "abnormal" is a guess.
2. **Change one variable at a time** and record each change.
3. **Capture at more than one point** (sender, receiver, and an intermediate tap or mirror port) to separate sender-side, network, and receiver-side faults.
4. **Correlate with logs and events** using a common time base.
5. **Preserve evidence** (raw capture files, counters snapshots) before applying fixes.

---

### Link and Interface Diagnostics

#### Interface Status and Counters

```bash
# Link state, speed, duplex, auto-negotiation
ethtool eth0

# Driver-level statistics (names vary by NIC)
ethtool -S eth0

# Kernel interface counters: RX/TX errors, drops, overruns
ip -s -s link show eth0

# Addresses, routes, neighbors (ARP/NDP)
ip addr show
ip route show
ip neigh show

# Multicast group membership on this host
ip maddr show dev eth0
cat /proc/net/igmp
```

Typical counters and their usual interpretations:

| Counter | Common Interpretation |
| --- | --- |
| CRC / FCS errors (`rx_crc_errors`) | Bad cable, connector, EMI, or duplex mismatch |
| Alignment, frame errors | Physical-layer problems |
| Late collisions | Duplex mismatch or oversized segment on half-duplex links |
| RX drops / `rx_missed_errors` / FIFO errors | Host or NIC buffer overrun, CPU or interrupt starvation |
| TX drops / queue drops | Local egress congestion, qdisc limits |
| Link flaps (`ethtool` messages in `dmesg`) | Marginal cable or connector, power issues |
| Pause frames | Flow control engaged, possible congestion or unhealthy peer |

[Inference: the interpretations above are common patterns, not guarantees. Counter semantics differ by driver.]

```bash
# Kernel messages about link changes and NIC resets
dmesg --ctime | grep -iE 'eth0|link|nic'

# Watch counters change in real time
watch -n 1 'ip -s link show eth0'
```

#### Duplex, Speed, and Auto-Negotiation

A fixed-speed setting on one end and auto-negotiation on the other can produce a duplex mismatch (one side half-duplex, one full-duplex). Symptoms are a link that is "up" but shows late collisions, CRC errors, and poor throughput under load. Prefer auto-negotiation on both ends unless a documented device requirement says otherwise.

#### Wi-Fi Diagnostics

```bash
# Association, signal, bitrate (iw tool)
iw dev wlan0 link
iw dev wlan0 station dump

# Scan for access points and channels
sudo iw dev wlan0 scan | grep -E 'SSID|freq|signal'
```

| Metric | Relevance for Mobile Robots |
| --- | --- |
| RSSI / signal level | Coverage; usable thresholds depend on the application and radio |
| SNR | Better predictor of rate selection than RSSI alone |
| TX/RX bitrate and retries | High retry counts indicate interference or marginal signal |
| Roaming events and gaps | Roaming can interrupt traffic for a noticeable time, depending on client and infrastructure [Unverified: gap duration is highly implementation dependent] |
| Channel utilization | Congested channels cause latency and loss |
| Multicast rate | Multicast and broadcast frames are often sent at low basic rates, which affects DDS discovery |

---

### Reachability, Path, and Throughput Tools

#### Reachability and Latency

```bash
# Basic reachability and round-trip time
ping -c 20 192.168.1.20

# Large packet with Don't Fragment set to probe the path MTU (payload 1472 + 28 header bytes = 1500)
ping -c 3 -M do -s 1472 192.168.1.20

# Interval tests (sub-second intervals may require root)
sudo ping -i 0.01 -c 500 192.168.1.20

# Path discovery
traceroute 192.168.1.20
mtr -rwzc 100 192.168.1.20
```

`ping` uses ICMP, which may be deprioritized or filtered, so it does not necessarily represent the behavior of application traffic. ICMP RTT is a coarse indicator, not a substitute for measuring the actual protocol.

#### Throughput and Loss Measurement

```bash
# TCP throughput (server on one host, client on the other)
iperf3 -s
iperf3 -c 192.168.1.20 -t 30

# UDP at a target bitrate, reporting loss and jitter
iperf3 -c 192.168.1.20 -u -b 50M -t 30

# Reverse direction (server sends) to test asymmetry
iperf3 -c 192.168.1.20 -R
```

UDP mode reports datagram loss and jitter, which approximates the behavior of best-effort robot traffic such as sensor streams.

#### Socket and Connection State

```bash
# Listening and established sockets with owning process
ss -tulpn
ss -tni               # TCP internals: rtt, cwnd, retransmits

# UDP receive buffer drops (key for DDS and sensor streams)
cat /proc/net/udp     # last column is drops
nstat -az | grep -iE 'UdpInErrors|RcvbufErrors|SndbufErrors'
netstat -su

# Kernel UDP buffer limits (important for large messages such as point clouds)
sysctl net.core.rmem_max net.core.rmem_default
```

**Key Points**

- `RcvbufErrors` increasing indicates the application did not read fast enough or the socket buffer is too small. This is a frequent cause of "lost" ROS 2 sensor messages even though the network delivered them.
- Large DDS or ROS 2 messages are fragmented into many UDP datagrams (IP fragmentation or RTPS-level fragmentation, depending on configuration), so loss of a single fragment can lose the whole message.

---

### Packet Capture Fundamentals

#### Capture Vantage Points

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Host capture (`tcpdump`, Wireshark) | Capture at the host NIC via libpcap or AF_PACKET | Easy, no hardware | Does not show what other hosts see, can drop under load, offload effects |
| Switch port mirroring (SPAN) | Switch copies traffic from port(s) to a monitor port | No change to end devices | Can drop frames when oversubscribed, alters timing, not all errors mirrored, uses switch resources |
| Network TAP (passive, in-line) | Hardware splits the link signal into a monitor feed | Complete, accurate, preserves errors and timing | Requires insertion (link interruption), hardware cost |
| Embedded / on-device capture | Device or controller records its own traffic | Direct view of the endpoint | Vendor-specific, limited storage |
| Wireless monitor mode | Radio captures 802.11 frames over the air | Shows retries, management frames, roaming | Needs a compatible adapter, per-channel, encryption requires keys to decode |
| Virtual / container capture | Capture on veth, bridge, or in a network namespace | Visibility into simulated and containerized systems | Different from physical behavior |

For latency analysis, a capture point as close as possible to each endpoint (or a TAP) is preferred, since host timestamps include kernel and scheduling effects.

#### NIC Offloads and Their Effect on Captures

Features such as TSO (TCP segmentation offload), GSO, GRO, LRO, and checksum offload cause captured packets on the sending host to appear larger than the MTU, or to show "bad" checksums, even though the wire traffic is correct.

```bash
# Inspect offload settings
ethtool -k eth0

# Temporarily disable offloads for cleaner captures (restore afterwards)
sudo ethtool -K eth0 gro off gso off tso off lro off
```

Disabling offloads can change performance and timing, so use it for diagnosis only and record the original settings.

#### Timestamps and Clock Quality

| Timestamp Source | Typical Quality |
| --- | --- |
| Userspace arrival time | Includes scheduling jitter, least precise |
| Kernel software timestamp (default for libpcap on Linux) | Microsecond or nanosecond resolution, includes interrupt and driver latency |
| NIC hardware timestamp (PTP-capable NICs) | Sub-microsecond potential when clocks are synchronized |
| TAP or capture-appliance timestamp | Highest consistency, often hardware-based |

When correlating captures from multiple hosts, synchronize clocks (PTP or well-tuned NTP) and verify the offset. [Inference: with unsynchronized clocks, cross-host one-way delay values are unreliable, and only round-trip measurements measured at one clock are trustworthy.]

```bash
# Check which timestamp types an interface supports
tcpdump -i eth0 --list-time-stamp-types

# Capture with nanosecond resolution and adapter-provided timestamps (if supported)
sudo tcpdump -i eth0 --time-stamp-precision=nano -j adapter_unsynced -w cap.pcap
```

Available timestamp types depend on NIC, driver, and libpcap version.

---

### tcpdump

`tcpdump` is the standard command-line capture tool on Linux and BSD, built on libpcap and BPF (Berkeley Packet Filter) capture filters.

#### Essential Options

| Option | Purpose |
| --- | --- |
| `-i <iface>` | Interface (`any` captures on all interfaces, with a Linux cooked header) |
| `-n` / `-nn` | Do not resolve names / also do not resolve port names |
| `-s <snaplen>` | Bytes captured per packet (`-s 0` for full packets in modern versions) |
| `-w <file>` | Write raw packets to a pcap file |
| `-r <file>` | Read from a pcap file |
| `-c <count>` | Stop after count packets |
| `-G <sec>` with `-w` and a time format | Rotate files on time |
| `-C <MB>` with `-W <n>` | Rotate by size and keep n files (ring buffer) |
| `-e` | Print link-layer headers (MAC addresses, VLAN tags) |
| `-v`, `-vv` | Verbose decode |
| `-X` / `-XX` | Print hex and ASCII (`-XX` includes link-layer header) |
| `-B <KB>` | Capture buffer size, enlarge to reduce drops |
| `-tttt` | Human-readable timestamps with date |
| `--immediate-mode` | Deliver packets immediately without buffering |

#### Capture Filter Examples (BPF)

```bash
# All traffic to or from one host
sudo tcpdump -i eth0 -nn host 192.168.1.20

# DDS/RTPS discovery and data for domain 0 (default RTPS ports)
sudo tcpdump -i eth0 -nn 'udp and portrange 7400-7500'

# Multicast traffic only
sudo tcpdump -i eth0 -nn 'ip multicast'

# IGMP membership messages
sudo tcpdump -i eth0 -nn igmp

# PROFINET (EtherType 0x8892) frames, including DCP and cyclic data
sudo tcpdump -i eth0 -e -nn ether proto 0x8892

# EtherNet/IP explicit and implicit messaging
sudo tcpdump -i eth0 -nn 'tcp port 44818 or udp port 44818 or udp port 2222'

# Modbus TCP
sudo tcpdump -i eth0 -nn 'tcp port 502'

# MQTT (plain) and MQTT over TLS (payload encrypted)
sudo tcpdump -i eth0 -nn 'tcp port 1883 or tcp port 8883'

# TCP SYN packets only (connection attempts)
sudo tcpdump -i eth0 -nn 'tcp[tcpflags] & (tcp-syn) != 0 and tcp[tcpflags] & (tcp-ack) = 0'

# VLAN-tagged traffic for VLAN 20
sudo tcpdump -i eth0 -e -nn 'vlan 20'

# ARP requests and replies
sudo tcpdump -i eth0 -e -nn arp
```

#### Long-Running and Ring-Buffer Capture

For intermittent faults, capture continuously into a ring buffer and stop when the fault occurs.

```bash
# 10 files of 100 MB each, oldest overwritten
sudo tcpdump -i eth0 -nn -s 0 -B 8192 -C 100 -W 10 -w /var/tmp/ring.pcap 'udp portrange 7400-7500'
```

Use `-Z <user>` to drop privileges after opening the interface, and store captures on a fast disk to avoid drops. Check the kernel's drop statistics printed on exit ("packets dropped by kernel"): drops mean the capture is incomplete, which invalidates conclusions about loss.

#### Capturing from a Remote Host into Wireshark

```bash
ssh robot@192.168.1.20 "sudo tcpdump -i eth0 -nn -s 0 -U -w - 'udp portrange 7400-7500'" | wireshark -k -i -
```

Streaming capture over the same network being diagnosed adds traffic and may distort the result. Use a management network when possible.

---

### Wireshark and tshark

**Wireshark** is a GUI protocol analyzer with extensive dissectors. **tshark** is its command-line counterpart suitable for scripting and automation.

#### Capture Filters versus Display Filters

| Aspect | Capture Filter (BPF) | Display Filter (Wireshark) |
| --- | --- | --- |
| Applied | During capture, before storage | After capture, on loaded packets |
| Syntax | libpcap/BPF (`udp port 7400`) | Wireshark (`udp.port == 7400`) |
| Purpose | Reduce volume | Explore and isolate |
| Reversible | No (discarded packets are gone) | Yes |

When uncertain, capture broadly (within storage limits) and filter at display time, because discarded packets cannot be recovered.

#### Useful Display Filters

| Goal | Filter |
| --- | --- |
| RTPS (DDS) traffic | `rtps` |
| RTPS discovery announcements (SPDP) | `rtps.sm.id == 0x15 && udp.port == 7400` is a rough starting point; refine for your domain and version |
| RTPS heartbeats and ACKNACKs | `rtps.sm.id == 0x07` (HEARTBEAT), `rtps.sm.id == 0x06` (ACKNACK) |
| RTPS DATA submessages | `rtps.sm.id == 0x15` |
| TCP retransmissions | `tcp.analysis.retransmission` |
| TCP duplicate ACKs | `tcp.analysis.duplicate_ack` |
| TCP zero window | `tcp.analysis.zero_window` |
| TCP resets | `tcp.flags.reset == 1` |
| Any TCP analysis problem flag | `tcp.analysis.flags` |
| IGMP | `igmp` |
| ARP | `arp` |
| ICMP unreachable or errors | `icmp.type == 3 || icmp.type == 11` |
| IP fragments | `ip.flags.mf == 1 || ip.frag_offset > 0` |
| PROFINET DCP | `pn_dcp` |
| PROFINET cyclic real-time | `pn_rt` |
| EtherNet/IP | `enip` |
| CIP | `cip` |
| Modbus/TCP | `mbtcp` |
| MQTT | `mqtt` |
| OPC UA | `opcua` |
| EtherCAT | `ecat` |
| CAN (SocketCAN capture) | `can` |
| 802.11 retries | `wlan.fc.retry == 1` |
| Frames in a time window | `frame.time_relative >= 10 && frame.time_relative <= 12` |
| Large inter-packet gaps | `frame.time_delta_displayed > 0.2` |

Protocol and field names depend on the Wireshark version and enabled dissectors. Use the "Protocol Hierarchy" and "Packet Details" panes to confirm exact field names.

#### Key Analysis Features

- **Statistics, Conversations / Endpoints**: who talks to whom, and how much.
- **Statistics, I/O Graphs**: throughput, packet rate, and arbitrary field values over time. Useful for spotting bursts, gaps, and periodic stalls.
- **Statistics, Protocol Hierarchy**: share of traffic by protocol.
- **Statistics, Flow Graph**: sequence diagram of packet exchange.
- **Analyze, Expert Information**: summary of warnings and errors detected by the dissectors (retransmissions, malformed packets, checksum issues).
- **Statistics, TCP Stream Graphs** (Time-Sequence Stevens, tcptrace, Throughput, Round Trip Time): diagnose congestion, window issues, and RTT.
- **Statistics, RTP/VoIP** and related: jitter analysis for RTP streams (video).
- **Decode As**: force a dissector on non-standard ports (for example, a DDS domain on a custom port range).
- **Coloring rules and time-reference marks**: highlight classes of traffic and compute relative times from a chosen packet.
- **Edit, Preferences, Name Resolution and Time Display Format**: switch to "Seconds Since Previous Displayed Packet" for gap analysis.

#### tshark Examples

```bash
# Packet rate per second for RTPS DATA submessages
tshark -r cap.pcap -Y 'rtps.sm.id == 0x15' -T fields -e frame.time_relative \
| awk '{ s=int($1); c[s]++ } END { for (k in c) print k, c[k] }' | sort -n

# Conversations summary (UDP)
tshark -r cap.pcap -q -z conv,udp

# Protocol hierarchy
tshark -r cap.pcap -q -z io,phs

# Inter-arrival times of a given flow, exported as CSV
tshark -r cap.pcap -Y 'udp.dstport == 7411' \
  -T fields -E separator=, -e frame.number -e frame.time_delta_displayed

# I/O statistics in 1-second buckets
tshark -r cap.pcap -q -z io,stat,1,"COUNT(frame) frame"

# Expert information summary
tshark -r cap.pcap -q -z expert

# TCP retransmissions by stream
tshark -r cap.pcap -Y 'tcp.analysis.retransmission' -T fields \
  -e tcp.stream -e ip.src -e ip.dst -e frame.time_relative
```

---

### Timing Analysis

#### Latency, Jitter, and Loss Definitions

| Metric | Definition |
| --- | --- |
| One-way delay (OWD) | Time from send at A to receive at B (needs synchronized clocks) |
| Round-trip time (RTT) | Time from send at A to reply received at A (single clock) |
| Jitter | Variation of delay, commonly measured as variation of inter-arrival time or delay difference between consecutive packets |
| Loss rate | Fraction of sent packets not received |
| Throughput / goodput | Raw bit rate / useful application payload rate |
| Packet inter-arrival time | Time between consecutive packets of a periodic flow |

For a periodic stream with nominal period $T$ and observed arrival times $t_i$, the inter-arrival times and jitter are:

$$\Delta_i = t_i - t_{i-1}, \qquad J_i = \Delta_i - T$$

A useful summary is the distribution of $\Delta_i$ (minimum, median, 99th percentile, maximum) rather than the mean alone, because tail behavior governs real-time failures.

The RFC 3550 style running jitter estimator (used for RTP) smooths the absolute difference $D$ between consecutive transit-time differences:

$$J \leftarrow J + \frac{|D| - J}{16}$$

For control traffic, worst-case values matter more than smoothed values, so compute percentiles and maxima directly from the capture.

#### Detecting Loss from Sequence Numbers

For protocols carrying sequence numbers (RTPS sequence numbers, RTP, application counters), loss and reordering can be computed from gaps and inversions:

- Gap: $s_i > s_{i-1} + 1$ implies $s_i - s_{i-1} - 1$ missing samples (or reordering, if later seen).
- Inversion: $s_i < s_{i-1}$ implies reordering or duplicate delivery.

#### Python Analysis of a pcap with Scapy

```python
from scapy.all import rdpcap, UDP, IP
import statistics as st

pkts = rdpcap("cap.pcap")

# Select one flow: UDP datagrams to port 7411
times = [float(p.time) for p in pkts if UDP in p and p[UDP].dport == 7411]

if len(times) < 3:
    raise SystemExit("not enough packets in the selected flow")

deltas = [b - a for a, b in zip(times, times[1:])]
deltas_sorted = sorted(deltas)

def pct(data, q):
    idx = min(len(data) - 1, max(0, int(round(q * (len(data) - 1)))))
    return data[idx]

print(f"packets          : {len(times)}")
print(f"mean interval    : {st.mean(deltas) * 1000:.3f} ms")
print(f"median interval  : {pct(deltas_sorted, 0.50) * 1000:.3f} ms")
print(f"p99 interval     : {pct(deltas_sorted, 0.99) * 1000:.3f} ms")
print(f"max interval     : {max(deltas) * 1000:.3f} ms")
print(f"stdev (jitter)   : {st.pstdev(deltas) * 1000:.3f} ms")

# Report suspicious gaps (more than 3x the median)
median = pct(deltas_sorted, 0.50)
for i, d in enumerate(deltas):
    if d > 3 * median:
        print(f"gap {d * 1000:.1f} ms after packet {i} at t={times[i]:.6f}")
```

**Output** (illustrative)



```
packets          : 5990
mean interval    : 10.004 ms
median interval  : 10.001 ms
p99 interval     : 10.912 ms
max interval     : 212.480 ms
stdev (jitter)   : 2.871 ms
gap 212.5 ms after packet 3011 at t=30.123456
```

A single 212 ms gap in a 100 Hz stream would stand out immediately in the max value even though the mean looks perfect. The next step is to capture at both ends to determine whether the gap originates at the sender (scheduling, a blocked thread), in the network (queueing, Wi-Fi roaming, switch event), or at the receiver (capture or socket drop).

#### Locating the Source of Delay with Two Capture Points

```mermaid
sequenceDiagram
    participant S as Sender application
    participant SN as Sender NIC and capture A
    participant N as Network path
    participant RN as Receiver NIC and capture B
    participant R as Receiver application
    S->>SN: write to socket at t0
    SN->>N: frame leaves at t1
    N->>RN: frame arrives at t2
    RN->>R: delivered to application at t3
    Note over S,SN: t1 - t0 = sender stack and scheduling delay
    Note over SN,RN: t2 - t1 = network delay, needs synchronized clocks
    Note over RN,R: t3 - t2 = receiver stack and scheduling delay
```

With synchronized clocks, comparing timestamps at capture A and capture B isolates network delay from end-host delay. Application-level timestamps (embedded in messages) add visibility into $t_0$ and $t_3$.

---

### Protocol-Specific Analysis

#### DDS / RTPS (ROS 2)

RTPS messages consist of a header followed by **submessages**. Common submessages include:

| Submessage | Role |
| --- | --- |
| `DATA` / `DATA_FRAG` | Carries a sample (or a fragment of a large sample) |
| `HEARTBEAT` | Writer announces which sequence numbers it has available |
| `ACKNACK` | Reader acknowledges and requests missing sequence numbers |
| `GAP` | Writer states certain sequence numbers are not available |
| `INFO_TS`, `INFO_DST`, `INFO_SRC` | Carry timestamp, destination, and source context |

**Discovery analysis.** The Simple Participant Discovery Protocol (SPDP) uses periodic best-effort announcements, typically to a multicast address on a port derived from the domain ID (default 7400 for domain 0). Endpoint discovery (SEDP) follows over reliable unicast or multicast exchanges. A capture during node startup should show SPDP announcements from each participant, followed by SEDP DATA submessages describing endpoints, then user DATA flowing.

| Observation in Capture | Likely Meaning |
| --- | --- |
| SPDP seen from remote host but no SEDP | Unicast path or firewall blocks follow-up traffic, or participant filtering (domain or security mismatch) |
| SPDP only seen from local host | Multicast not leaving the host or segment (IGMP, Wi-Fi filtering, container networking) |
| Repeated HEARTBEAT and ACKNACK with growing missing ranges | Reliable stream experiencing loss or slow reader |
| `DATA_FRAG` fragments missing | Large message losing fragments, tune fragment size, socket buffers, or reliability |
| Data flows one way only | Asymmetric reachability, or QoS incompatibility (check `ros2 topic info -v`) |
| Discovery traffic bursts with many participants | Discovery storm scaling with participant count |

```bash
# Quick ROS 2 level checks that complement packet capture
ros2 topic hz /scan
ros2 topic bw /camera/image_raw
ros2 topic delay /scan            # requires a header stamp in the message
ros2 topic info -v /scan          # shows endpoints and QoS profiles
ros2 doctor --report
ros2 multicast receive            # on host A
ros2 multicast send               # on host B, tests multicast reachability
```

#### TCP-Based Protocols

Key signatures in Wireshark's TCP analysis:

| Signature | Meaning | Common Cause |
| --- | --- | --- |
| Retransmissions | Sender did not receive ACK in time | Packet loss, congestion, receiver stall |
| Fast retransmit with duplicate ACKs | Receiver observed a gap | Loss, reordering |
| Zero window | Receiver buffer full | Slow application consumption |
| Window full | Sender filled the advertised window | Receiver or bandwidth-delay product limit |
| RST | Abrupt connection termination | Application abort, firewall, port closed |
| Long handshake (SYN to SYN-ACK delay) | Slow path or slow listener | Network delay, overloaded server |
| Keepalive probes | Idle-connection liveness checks | Long idle periods |
| Nagle and delayed-ACK interaction (about 40 ms stalls on small writes) | Latency on request/response patterns | Disable Nagle with `TCP_NODELAY` for latency-sensitive messages |

#### PROFINET

- **DCP** (Discovery and Configuration Protocol) uses a Layer 2 multicast destination `01:0E:CF:00:00:00` and EtherType `0x8892`. Identify requests and responses show station names, IP configuration, and device identity.
- **Cyclic real-time (RT) frames** are sent at a configured send clock and reduction ratio. A capture shows regular frames with a cycle counter. Gaps in the cycle counter, or missing frames beyond the watchdog factor, correspond to a connection abort and an application relationship (AR) restart.
- **Alarms and diagnosis** appear as acyclic real-time frames and can be correlated with the controller's diagnostic buffer.

#### EtherNet/IP and CIP

- **Explicit messaging** over TCP port 44818 (configuration, services). **Implicit I/O messaging** over UDP port 2222 (cyclic I/O). Forward Open requests establish connections with an RPI (requested packet interval) and a connection timeout multiplier.
- Check the RPI in the Forward Open versus the measured packet interval. Mismatches and "connection timeout" events in controller diagnostics correlate with gaps in the implicit stream.
- Multicast I/O relies on IGMP, so verify snooping and querier configuration when I/O connections intermittently time out.

#### EtherCAT

- EtherCAT frames use EtherType `0x88A4` and contain datagrams processed on the fly by each slave. Each datagram carries a **working counter** that increments as slaves process it. A working counter lower than expected indicates that one or more slaves did not process the datagram (offline slave, broken cable, or an slave state problem).
- A standard capture point is a TAP or a mirror on the line, since the master's ports see frames leaving and returning. Capturing on a standard switch is unsuitable because EtherCAT is not designed for general switched forwarding.
- Wireshark's `ecat` dissector decodes datagram commands, addresses, and working counters. Interpretation of cyclic process data requires the ENI/ESI configuration of the slaves.

#### Modbus TCP

- A Modbus/TCP ADU includes an MBAP header with a transaction identifier, protocol identifier, length, and unit identifier, followed by the function code and data.
- Check that responses match request transaction IDs, look for exception responses (function code with the high bit set), and measure request/response latency per transaction.

```bash
# Modbus request/response pairs with exceptions highlighted
tshark -r cap.pcap -Y 'mbtcp' -T fields \
  -e frame.time_relative -e ip.src -e ip.dst \
  -e mbtcp.trans_id -e modbus.func_code -e modbus.exception_code
```

#### OPC UA

- OPC UA Binary over TCP (commonly `opc.tcp://host:4840`) begins with HEL/ACK messages and a secure channel handshake. When security mode is `SignAndEncrypt`, message bodies are encrypted, and analysis is limited to message sizes, timing, and handshake structure unless keys are available to the analyzer.
- Typical diagnostics focus on session creation timing, certificate rejections (visible as service faults or connection closes), and publish-interval regularity for subscriptions.

#### MQTT

- Dissector view shows CONNECT, CONNACK, SUBSCRIBE, PUBLISH, PINGREQ/PINGRESP, and DISCONNECT. Watch the keepalive interval versus actual PINGREQ spacing, and the Last Will settings in CONNECT.
- Unexpected disconnect patterns often correlate with keepalive too short for the link's latency, duplicate client IDs (the broker disconnects the earlier session), or NAT timeouts.

#### CAN and CANopen

CAN is not captured by Ethernet tools. Use SocketCAN on Linux with a CAN interface adapter.

```bash
# Bring up a CAN interface at 500 kbit/s
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up

# Live dump with timestamps and error frames
candump -td -e can0

# Log to file and replay
candump -l can0
canplayer -I candump-2026-10-05_120000.log

# Interface statistics, bus state, error counters
ip -details -statistics link show can0

# Generate test frames
cansend can0 123#DEADBEEF
cangen can0 -g 10 -I 100 -L 8
```

| CAN Observation | Common Cause |
| --- | --- |
| Error frames, rising error counters | Termination, bit timing mismatch, cabling, EMI |
| `BUS-OFF` state | Node exceeded error thresholds, repeated transmit errors |
| Wrong bitrate (garbled or only error frames) | Bit-rate mismatch between nodes |
| Missing heartbeats (CANopen COB-ID `0x700 + node ID`) | Node failure or bus problem |
| Bus load too high | Excess traffic, babbling node |
| Duplicate identifiers from different nodes | Misconfigured node IDs |

Wireshark can read SocketCAN captures when using the `can` dissector (link-layer type SocketCAN). Bus-load figures should be computed with the bit-stuffing and frame overhead in mind. Dedicated CAN analyzers add features such as hardware timestamping and physical-layer measurement. [Unverified: availability of specific analyzer features depends on the product.]

---

### Multicast and Discovery Diagnostics

Multicast problems are among the most common causes of "works on one machine but not the other" behavior with DDS and mDNS.

```bash
# Group memberships on the host
ip maddr show

# Verify IGMP joins and queries on the wire
sudo tcpdump -i eth0 -nn -v igmp

# Check reverse path filtering, which can silently drop multicast on multi-homed hosts
sysctl net.ipv4.conf.all.rp_filter net.ipv4.conf.eth0.rp_filter

# Check the host firewall
sudo nft list ruleset
sudo iptables -S
```

| Check | What to Look For |
| --- | --- |
| IGMP querier present | Periodic General Membership Queries on the VLAN (commonly every 125 seconds by default, configurable) |
| Membership reports | Joins from hosts for the expected groups (for DDS, groups derived from the discovery address) |
| Snooping state | Without a querier, snooping switches can age out memberships and silently stop forwarding |
| TTL on multicast | Routed multicast requires TTL above 1 and a multicast routing protocol |
| Interface selection | On multi-homed hosts, middleware may announce or listen on the wrong interface |
| Wi-Fi | Multicast sent at basic rate, or filtered by the access point |
| Containers | Default bridge networks do not forward multicast. Use host networking or unicast peers |

---

### MTU, Fragmentation, and Large Messages

Large payloads (images, point clouds) exceed the Ethernet MTU of 1500 bytes and are fragmented.

- **IP fragmentation**: the IP layer splits datagrams. The loss of one fragment discards the entire datagram, and reassembly consumes kernel memory. Under heavy fragmented UDP traffic, drops show up in `ip -s` reassembly statistics.
- **RTPS-level fragmentation** (`DATA_FRAG`): the middleware splits samples, and reliable mode can retransmit individual fragments.
- **Path MTU issues**: tunnels, VPNs, and VLAN tags reduce effective MTU. ICMP "fragmentation needed" messages that are filtered cause "black hole" behavior where small packets pass and large ones vanish.

```bash
# Reassembly failures and fragment statistics
nstat -az | grep -iE 'IpReasm|IpFrag'

# Increase reassembly memory thresholds if fragments are dropped (use with care)
sysctl net.ipv4.ipfrag_high_thresh net.ipv4.ipfrag_time

# Check the path MTU
tracepath 192.168.1.20
```

A common diagnostic signature is a topic that works at small message sizes and fails or stalls at larger sizes. Mitigation options include tuning middleware fragment size, enlarging socket buffers, using reliable QoS for large messages, enabling jumbo frames end-to-end (only if every device in the path supports them), or reducing payload size through compression.

---

### Switch, Router, and Infrastructure Diagnostics

Packet captures on hosts cannot see everything. Infrastructure devices expose complementary information:

| Source | Information |
| --- | --- |
| Switch port counters | CRC errors, drops, discards, utilization, pause frames |
| MAC address table | Which port a device is learned on (detects loops and moves) |
| Spanning tree status | Topology changes, blocked ports, root bridge identity |
| IGMP snooping table | Active groups and ports per VLAN, querier address |
| LLDP / CDP neighbors | Physical topology verification |
| SNMP / streaming telemetry | Time series of counters for baselining |
| Syslog | Link up and down events, port-security violations, STP events |
| Port mirroring configuration | Source and destination for mirrored traffic |

A **broadcast storm** or **loop** typically appears as extremely high packet rates, rapid MAC table flapping, and saturated links. A **MAC flapping** log message (one MAC address learned on alternating ports) points to a loop or a duplicated MAC address.

```bash
# Poll interface counters via SNMP (example using the standard IF-MIB)
snmpwalk -v2c -c public 192.168.1.2 IF-MIB::ifInErrors
snmpwalk -v2c -c public 192.168.1.2 IF-MIB::ifInDiscards
```

SNMP v2c community strings are sent in clear text. Use SNMPv3 with authentication and encryption on production networks, and avoid default community strings.

---

### Continuous Monitoring and Observability

Packet capture explains incidents after the fact. Continuous monitoring detects them and provides baselines.

| Layer of Monitoring | Examples |
| --- | --- |
| Device and interface metrics | Node exporter, SNMP exporters, switch telemetry |
| Network quality probes | Periodic ping, `iperf3`, or custom UDP probes between key endpoints, recording RTT, loss, jitter |
| Middleware health | ROS 2 `diagnostic_msgs/DiagnosticArray`, topic rates and ages, DDS liveliness and deadline events |
| Flow records | NetFlow, IPFIX, sFlow for traffic composition and anomaly detection |
| Log aggregation | Centralized logs of link events, mode transitions, and application errors |
| Dashboards and alerts | Time series with thresholds on loss, latency percentiles, and link flaps |

**Key Points**

- Track percentiles and maxima, and alert on tail latency and gap counts instead of means.
- Record network state alongside robot state (position, mode, speed) so faults can be correlated with location (for example, a dead zone at a specific aisle).
- Keep a rolling ring-buffer capture, or trigger-on-event capture, on critical segments.

#### Example: Lightweight UDP Link Quality Probe

```python
import socket
import struct
import time
import sys

def server(port=9999):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("0.0.0.0", port))
    while True:
        data, addr = s.recvfrom(2048)
        s.sendto(data, addr)          # echo

def client(host, port=9999, rate_hz=50, duration_s=30):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.settimeout(0.0)
    period = 1.0 / rate_hz
    sent, got, rtts = 0, 0, []
    outstanding = {}
    t_end = time.monotonic() + duration_s
    next_t = time.monotonic()
    while time.monotonic() < t_end:
        now = time.monotonic()
        if now >= next_t:
            sent += 1
            outstanding[sent] = now
            s.sendto(struct.pack("!Id", sent, now), (host, port))
            next_t += period
        try:
            data, _ = s.recvfrom(2048)
            seq, t0 = struct.unpack("!Id", data[:12])
            if seq in outstanding:
                rtts.append((time.monotonic() - t0) * 1000.0)
                del outstanding[seq]
                got += 1
        except BlockingIOError:
            time.sleep(0.0005)
    rtts.sort()
    def pct(q):
        return rtts[min(len(rtts) - 1, int(q * (len(rtts) - 1)))] if rtts else float("nan")
    print(f"sent={sent} received={got} loss={100.0 * (sent - got) / max(sent, 1):.2f}%")
    print(f"rtt ms: p50={pct(0.5):.2f} p99={pct(0.99):.2f} max={rtts[-1] if rtts else float('nan'):.2f}")

if __name__ == "__main__":
    if sys.argv[1] == "server":
        server()
    else:
        client(sys.argv[2])
```

**Output** (illustrative)



```
sent=1500 received=1488 loss=0.80%
rtt ms: p50=2.10 p99=14.80 max=187.40
```

Run `python3 probe.py server` on one end and `python3 probe.py client <host>` on the other. A late reply counted as lost after the next send is a simplification here, and Python on a general-purpose OS adds scheduling jitter, so treat the results as indicative rather than precise.

---

### Security and Privacy Considerations in Diagnostics

- **Authorization**: capture only on networks you are authorized to monitor. Industrial networks may carry safety-relevant traffic, and a mirror port misconfiguration can disrupt operations.
- **Data sensitivity**: captures can contain credentials, proprietary process data, camera images, and map data. Store them encrypted, limit retention, and truncate payloads with `-s` (snaplen) when only headers are needed.
- **Encrypted traffic**: TLS, OPC UA SignAndEncrypt, and DDS-Security encrypt payloads, so analysis is limited to metadata and timing. Decryption requires session keys supplied to the analyzer through an approved mechanism.
- **Impact on devices**: active scans (`nmap`, aggressive discovery sweeps) can crash fragile PLCs and legacy devices. Prefer passive monitoring on operational networks, and test active tools on non-production equipment first.
- **Change control**: enabling port mirroring, changing offload settings, or injecting faults should follow the site's change process.
- **Anomaly detection**: unexpected new MAC addresses, unknown DDS participants, or unusual multicast groups can indicate misconfiguration or intrusion.

---

### Common Symptom-to-Cause Reference

| Symptom | Candidate Causes | First Checks |
| --- | --- | --- |
| Nodes not visible across hosts | Domain mismatch, multicast blocked, firewall, wrong interface | `printenv | grep ROS`, `ros2 multicast`, `tcpdump` on UDP 7400-7500 |
| Discovery works, data does not flow | QoS mismatch, data ports blocked, asymmetric path | `ros2 topic info -v`, capture on both ends |
| Periodic stalls of 100 ms to seconds | Wi-Fi roaming, bufferbloat, switch event, CPU starvation, garbage collection | I/O graph, inter-arrival histogram, logs at the same timestamps |
| Large messages lost, small messages fine | Fragmentation loss, MTU, socket buffers | `nstat` reassembly counters, `RcvbufErrors`, `tracepath` |
| High CRC or FCS errors | Bad cable, EMI, duplex mismatch | `ethtool -S`, replace cable, check grounding and cable routing |
| TCP throughput low despite capacity | Retransmissions, small windows, high RTT, CPU limits | Wireshark TCP stream graphs, `ss -ti` |
| Intermittent I/O connection timeouts on industrial Ethernet | Multicast flooding or snooping problems, congestion, cable fault | Switch counters, IGMP configuration, cyclic frame gap analysis |
| Cyclic frames present, but device reports connection loss | Wrong RPI or cycle settings, jitter above watchdog tolerance | Compare configured and observed cycle times |
| CAN bus-off events | Termination, bit timing, node fault | `ip -details -statistics link show can0`, scope the bus |
| Everything slow at certain locations | Wireless dead zone or interference | Site survey, per-location signal and retry metrics |
| Capture shows no traffic you expect | Wrong interface, mirror misconfiguration, filter too narrow, VLAN tagging | Remove the filter, check `-i any`, confirm SPAN settings |
| Capture shows "bad checksum" on outgoing packets | Checksum offload on the capturing host | `ethtool -k`, verify from another vantage point |

---

### Best Practices and Anti-Patterns

**Best Practices**

1. **Baseline first**: record healthy-state throughput, latency percentiles, counters, and topology.
2. **Capture where it counts**: use TAPs or switch mirrors near the suspected fault, and capture on both ends for timing questions.
3. **Verify the capture itself**: check kernel drop counts, snaplen, buffer size, and timestamp source before trusting results.
4. **Use ring buffers and triggers** for intermittent faults, and stop capture immediately after the event.
5. **Synchronize clocks** across devices (PTP where precision matters) and record offsets.
6. **Correlate layers**: line up packet timestamps with application logs, robot state, and infrastructure events.
7. **Document**: record the topology, commands, versions, capture files, and conclusion for each incident.
8. **Automate recurring analysis** with `tshark` or Scapy scripts, and turn root causes into permanent monitors and alerts.
9. **Protect the production system**: prefer passive observation, follow change control, and avoid heavy capture on constrained devices.
10. **Test hypotheses by intervention**: reproduce the fault with controlled impairment (for example, `tc netem`) to confirm the diagnosis.

**Anti-Patterns**

- Concluding "the network lost packets" from a single host capture that was itself dropping packets.
- Judging health by average latency or throughput while ignoring maxima and gaps.
- Relying on ICMP ping as proof that application traffic performs well.
- Capturing with an overly narrow capture filter that excludes the evidence.
- Comparing timestamps across hosts with unsynchronized clocks.
- Leaving diagnostic changes in place (disabled offloads, mirrors, debug logging) after the investigation.
- Running aggressive scanners against live industrial devices.
- Capturing over the congested link being investigated and storing the file on the same saturated path.
- Skipping the physical layer, and spending hours on protocol analysis for a bad cable.
- Ignoring encrypted traffic limitations and expecting payload visibility.
- Storing unprotected captures that contain sensitive process or credential data.

---

**Conclusion**

Network diagnostics and packet analysis turn vague symptoms ("the robot sometimes freezes") into evidence-based explanations. Effective practice combines a layered methodology, trustworthy capture technique (correct vantage point, adequate timestamps, verified lack of drops), protocol-aware analysis (RTPS, TCP, PROFINET, EtherNet/IP, EtherCAT, Modbus, OPC UA, MQTT, CAN), and quantitative timing analysis focused on tail behavior. Infrastructure telemetry, continuous monitoring, and fault injection complement captures by supplying baselines, early warning, and reproducibility. Carefully handled, diagnostic data both resolves incidents faster and feeds back into more resilient architectures.

**Related Topics**

- Time synchronization (PTP/gPTP) and hardware timestamping for measurement
- Time-Sensitive Networking (TSN) diagnostics and traffic scheduling verification
- Linux network stack tuning: socket buffers, interrupt affinity, `PREEMPT_RT`, and kernel bypass
- eBPF and `bpftrace` for in-kernel network observability
- DDS tooling: vendor monitors, `rtps` dissector deep dives, and DDS-Security analysis
- Industrial protocol conformance and interoperability testing
- Wireless site surveys, roaming optimization, and private 5G diagnostics
- Network fault injection and chaos engineering pipelines
- Intrusion detection and passive monitoring for OT networks (IEC 62443)
- Metrics, tracing, and dashboard design for fleet-scale robotics (Prometheus, Grafana, OpenTelemetry)