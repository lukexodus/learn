## Network Analysis (Wireshark, iperf)


### Overview

Network analysis is the practice of measuring, capturing, and interpreting network behavior to answer concrete questions: *Is the link fast enough? Where are packets lost or delayed? Why does a topic stutter across machines? Does a control cycle arrive on time?*

Two complementary families of tools cover most needs:

- **Passive analysis** observes traffic that already exists. **Wireshark** (GUI), **tshark** (CLI), **dumpcap**, and **tcpdump** capture packets and decode protocols so you can see exactly what crossed the wire, with timestamps.
- **Active analysis** generates controlled synthetic traffic and measures the result. **iperf** (iperf3 and iperf2) measures achievable throughput, loss, and jitter between two endpoints, and `ping` and `mtr` measure latency and path behavior.

Passive tools explain *what the application did*. Active tools measure *what the network can do*. Together they separate "the network is the bottleneck" from "the software is misusing the network."

This reference covers measurement theory, capture architecture, Wireshark and tshark workflows, iperf test design, controlled impairment with `tc netem`, and a systematic diagnostic method, using robotics and automation examples: ROS 2 and DDS traffic, industrial fieldbus protocols, wireless telemetry, and large sensor streams.

### Why Network Analysis Matters in Robotics

| Robotics situation | Network consequence |
| --- | --- |
| Distributed nodes (robot computer, operator station, cloud) | Topic data crosses real networks. Discovery, multicast, MTU, and Wi-Fi behavior become part of the software's behavior. |
| Large sensor messages (images, point clouds, maps) | Bandwidth, IP fragmentation, socket buffers, and loss amplification dominate perceived performance. |
| Periodic control or fieldbus traffic (for example 1 kHz cyclic frames) | Jitter and tail latency matter more than average throughput. One late frame can trip a watchdog. |
| Wireless links (Wi-Fi, 4G/5G) | Signal quality, retries, roaming, and power-save modes cause intermittent stalls that are invisible to application logs. |
| Mixed traffic on one network (control, video, diagnostics) | Queueing and priority (VLAN PCP, DSCP) determine whether critical frames are delayed behind bulk data. |
| Industrial networks with deterministic requirements | Active testing can disturb production traffic, so passive capture with a TAP is often the only safe method. |
| Safety and compliance evidence | Packet captures and repeatable throughput tests give auditable proof of network behavior. |

### Network Performance Fundamentals

#### Core Metrics

| Metric | Definition | Typical tool |
| --- | --- | --- |
| **Bandwidth (capacity)** | Maximum bit rate of a link | Link negotiation (`ethtool`), iperf (achievable) |
| **Throughput** | Measured transfer rate of all bits | iperf, Wireshark I/O graph |
| **Goodput** | Application-useful bits per second, excluding headers and retransmissions | iperf (payload), application counters |
| **Latency / RTT** | One-way delay, or round-trip time | `ping`, Wireshark TCP RTT, `owping` |
| **Jitter** | Variation in packet delay or inter-arrival time | iperf UDP, Wireshark inter-arrival analysis |
| **Packet loss** | Fraction of packets not delivered | iperf UDP, Wireshark sequence analysis |
| **Reordering / duplication** | Packets arriving out of sequence or twice | Wireshark TCP analysis |
| **Packets per second (pps)** | Packet rate, which stresses CPU and NIC independently of bit rate | iperf, `sar -n DEV`, `ethtool -S` |

#### Key Relationships

**Serialization delay.** The time to place an $L$-byte frame on a link of rate $B$ bits/s is:

$$t_{ser} = \frac{8L}{B}$$

A 1538-byte slot (a full 1500-byte IP packet plus Ethernet header, FCS, preamble, and inter-frame gap) takes about $123\ \mu s$ at 100 Mbit/s and about $12.3\ \mu s$ at 1 Gbit/s. Without frame preemption, a high-priority frame can wait up to one such interval per hop behind a bulk frame already on the wire.

**Wire efficiency.** Every Ethernet frame carries per-frame overhead outside the IP packet: 14 B header, 4 B FCS, 8 B preamble, and 12 B inter-frame gap, totaling 38 B. The efficiency for payload size $P$ with protocol headers $H$ (for UDP over IPv4, $H = 28$ B) is:

$$\eta = \frac{P}{P + H + 38}$$

- UDP with a 1472 B payload on 1 Gbit/s Ethernet gives $\eta = 1472/1538 \approx 0.957$, so about 957 Mbit/s of payload.
- TCP with a 1448 B payload (1500 B MTU with timestamp option) gives about 941 Mbit/s.
- A 200 B UDP payload gives $\eta = 200/266 \approx 0.75$, and the maximum rate is about $10^9 / (266 \times 8) \approx 470{,}000$ packets/s. Small-packet control traffic is therefore limited by pps and CPU long before it saturates bandwidth.

**Bandwidth-delay product.** The amount of data in flight needed to fill a path is:

$$BDP = B \cdot RTT$$

For a 100 Mbit/s path with 40 ms RTT, $BDP = 12.5\times10^6\ \text{B/s} \times 0.04\ \text{s} = 500{,}000$ B. A TCP window smaller than this cannot saturate the link:

$$\text{Throughput} \le \frac{W}{RTT}$$

**Loss sensitivity of TCP.** The Mathis approximation for loss-based congestion control (Reno-like) with segment size $MSS$ and loss probability $p$ is:

$$\text{Throughput} \approx \frac{MSS}{RTT}\cdot\frac{1.22}{\sqrt{p}}$$

With $MSS = 1460$ B, $RTT = 40$ ms, and $p = 0.1\%$, this gives roughly 11 Mbit/s on a 100 Mbit/s link. It is an approximation, and modern algorithms such as CUBIC and BBR behave differently, but it explains why a small loss rate on Wi-Fi or cellular links collapses TCP throughput.

**Jitter estimator.** The RTP-style interarrival jitter (RFC 3550), used by iperf for UDP, is an exponentially smoothed estimate. With $D(i-1,i) = (R_i - R_{i-1}) - (S_i - S_{i-1})$ for receive times $R$ and send times $S$:

$$J_i = J_{i-1} + \frac{|D(i-1,i)| - J_{i-1}}{16}$$

Smoothed jitter hides individual outliers, so for deadline analysis also compute percentiles of raw inter-arrival times.

**Loss amplification by fragmentation.** If a datagram is split into $k$ IP fragments and each fragment is lost independently with probability $p$, the whole datagram is lost with probability:

$$P_{datagram\ loss} = 1 - (1-p)^k$$

A 1 MB message split into about 676 fragments of 1480 B with $p = 0.1\%$ is lost about 49% of the time. Large messages over lossy links fail dramatically even when the link loss rate looks small.

**Capture storage.** Capture volume is $S = R \cdot T$. At 100 Mbit/s of captured traffic, $S \approx 12.5$ MB/s, or about 45 GB per hour. Use ring buffers and filters for long-running captures.

### Toolbox Overview

| Tool | Type | Role |
| --- | --- | --- |
| **Wireshark** | Passive, GUI | Interactive capture, dissection, statistics, graphs |
| **tshark** | Passive, CLI | Scriptable Wireshark: capture, filtering, field export, statistics |
| **dumpcap** | Passive | Lightweight capture engine used by Wireshark and tshark; best for long captures |
| **tcpdump** | Passive | Ubiquitous, minimal capture tool, often the only one available on a robot |
| **editcap / mergecap / capinfos / reordercap** | Offline | Split, trim, merge, summarize, and reorder capture files |
| **iperf3** | Active | Throughput, loss, jitter, retransmissions (TCP and UDP). Point-to-point |
| **iperf2** | Active | Older, separate codebase with multicast, enhanced reports, and latency features |
| **ping / fping / mtr** | Active | RTT, loss, per-hop behavior |
| **ethtool / ip / ss / nstat** | Local inspection | Link state, offloads, NIC statistics, socket and kernel counters |
| **tc netem** | Impairment | Emulate delay, jitter, loss, reordering, and rate limits |
| **ptp4l / phc2sys / pmc** | Time sync | Synchronize clocks (IEEE 1588 PTP) for multi-point timing analysis |
| **ros2 topic hz/bw/delay** | Application | Application-level rate, bandwidth, and latency to compare with wire-level findings |

### Capture Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="960" height="420" role="img" aria-labelledby="cap-title">

<title id="cap-title">Capture Points in a Robot Network (svg_diagram)</title>

<rect x="0" y="0" width="960" height="420" fill="`#ffffff`" />

<text x="480" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="`#111827`">Capture Points in a Robot Network (svg_diagram)</text>

<rect x="30" y="120" width="170" height="80" rx="6" fill="`#e0f2fe`" stroke="`#0369a1`" />

<text x="115" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Robot computer</text>

<text x="115" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">nodes, NIC, driver</text>

<rect x="250" y="140" width="100" height="40" rx="6" fill="`#fde68a`" stroke="`#b45309`" />

<text x="300" y="165" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">TAP</text>

<rect x="400" y="110" width="180" height="100" rx="6" fill="`#bbf7d0`" stroke="`#166534`" />

<text x="490" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Managed switch</text>

<text x="490" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">with SPAN / mirror port</text>

<rect x="700" y="120" width="170" height="80" rx="6" fill="`#e0f2fe`" stroke="`#0369a1`" />

<text x="785" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Operator station</text>

<text x="785" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">GUI, planner, logger</text>

<line x1="200" y1="160" x2="250" y2="160" stroke="`#374151`" stroke-width="2" />

<line x1="350" y1="160" x2="400" y2="160" stroke="`#374151`" stroke-width="2" />

<line x1="580" y1="160" x2="700" y2="160" stroke="`#374151`" stroke-width="2" />

<rect x="300" y="300" width="250" height="64" rx="6" fill="`#fbcfe8`" stroke="`#9d174d`" />

<text x="425" y="328" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Capture host</text>

<text x="425" y="348" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">Wireshark / dumpcap, dedicated NIC</text>

<polyline points="300,180 300,240 360,240 360,300" fill="none" stroke="`#9d174d`" stroke-width="2" stroke-dasharray="6 4" />

<polyline points="490,210 490,250 490,300" fill="none" stroke="`#9d174d`" stroke-width="2" stroke-dasharray="6 4" />

<text x="312" y="232" font-family="sans-serif" font-size="11" fill="`#9d174d`">TAP monitor output</text>

<text x="502" y="262" font-family="sans-serif" font-size="11" fill="`#9d174d`">mirrored copy</text>

<circle cx="115" cy="104" r="12" fill="`#111827`" />

<text x="115" y="109" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#ffffff`">A</text>

<circle cx="300" cy="124" r="12" fill="`#111827`" />

<text x="300" y="129" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#ffffff`">B</text>

<circle cx="490" cy="94" r="12" fill="`#111827`" />

<text x="490" y="99" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#ffffff`">C</text>

<circle cx="785" cy="104" r="12" fill="`#111827`" />

<text x="785" y="109" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#ffffff`">D</text>

<text x="30" y="392" font-family="sans-serif" font-size="12" fill="`#111827`">A, D: host capture (sees offload artifacts, misses frames dropped before the driver) B: inline TAP (sees the wire, no load on the link)</text>

<text x="30" y="410" font-family="sans-serif" font-size="12" fill="`#111827`">C: SPAN port (convenient, but may drop, reorder, or filter frames under load)</text>

</svg>

#### Choosing a Capture Point

| Method | Advantages | Limitations |
| --- | --- | --- |
| **Host capture** (tcpdump or dumpcap on the robot or station) | No extra hardware. Sees exactly what the host sends and receives. | Adds CPU load. Offloads change what is captured. Cannot see frames dropped by the NIC or on the wire. Software timestamps. Misses traffic that never leaves the host (for example shared-memory transports). |
| **SPAN / port mirroring** | No cabling change. Captures several ports. | The mirror port can oversubscribe and drop frames. Some switches alter VLAN tags, drop errored frames, or reorder. Mirrors add switch CPU or ASIC load on some models. |
| **Network TAP** | Passive and complete copy of both directions, including errors. Preserves timing. Safe for production industrial networks. | Extra hardware. Capture host needs one NIC per direction on simple TAPs (or an aggregating TAP). |
| **Inline bridge/probe** (Linux bridge with capture) | Cheap lab setup. Can combine with `netem`. | Adds latency and a failure point. Not for production control networks. |

Use more than one capture point when diagnosing latency or loss. Comparing the sender's capture with the receiver's capture shows *where* a packet disappeared or was delayed.

#### Capture-Side Artifacts

- **Offloads.** With TCP/UDP segmentation offload (TSO/GSO) and receive offload (GRO/LRO), the host's capture can show "packets" larger than the MTU (up to 64 KB). Transmit checksum offload makes outgoing packets appear with bad checksums, because the NIC computes them after the capture point. These are not network faults. For clean analysis, capture at a TAP or SPAN port, or temporarily disable offloads (restore afterwards, since this changes performance).
- **Timestamps.** Host captures use software timestamps taken at kernel receive or transmit time, with scheduling noise. Hardware timestamps from the NIC, where the driver and `libpcap` support them, are more precise. Check `ethtool -T eth0` and `tcpdump -J -i eth0`.
- **Capture drops.** If the capture tool cannot keep up, the kernel drops packets before the tool sees them. A capture with drops under-reports loss on the wire and hides bursts. Always read the "dropped by kernel" statistic.
- **Loopback and shared memory.** Traffic between processes on one host may use loopback (visible on `lo`) or shared memory (invisible to any packet capture).

### Capturing Traffic

#### Permissions

Avoid running the Wireshark GUI as root. Let only the capture engine have privileges:

```bash
# Debian/Ubuntu: allow members of the 'wireshark' group to capture via dumpcap
sudo dpkg-reconfigure wireshark-common
sudo usermod -aG wireshark "$USER"        # log out and in afterwards

# Alternative: grant capabilities directly to dumpcap
sudo setcap cap_net_raw,cap_net_admin+eip /usr/bin/dumpcap
```

#### Capture Commands

```bash
# Long-running ring-buffer capture with dumpcap
# -B is the kernel buffer in MiB, -s 0 captures full packets,
# -b filesize is in kB (204800 kB = 200 MB), keep the newest 20 files
sudo dumpcap -i eth0 -B 256 -s 0 -f "not port 22" \
     -w /var/tmp/robot.pcapng -b filesize:204800 -b files:20

# tcpdump equivalent (here -B is in KiB; nanosecond timestamps)
sudo tcpdump -i eth0 -nn -s 0 -B 8192 --time-stamp-precision=nano \
     -w /var/tmp/robot.pcap "not port 22"

# Time-limited, headers-only capture to reduce size and avoid recording payloads
sudo tcpdump -i eth0 -nn -s 128 -G 60 -W 1 -w /var/tmp/headers.pcap

# Capture on all interfaces (Linux 'any' pseudo-interface; link-layer header is synthetic)
sudo tcpdump -i any -nn -w /var/tmp/any.pcap
```

The `any` interface mixes interfaces with a cooked link-layer header. Use a specific interface when you need Ethernet-level detail such as VLAN tags.

#### Remote and Containerized Capture

Robots rarely have a display, so capture on the robot and analyze on a workstation:

```bash
# Stream a live capture over SSH into a local Wireshark.
# The filter excludes the SSH session itself to avoid a feedback loop.
ssh robot "sudo tcpdump -i eth0 -U -s 0 -w - 'not port 22'" | wireshark -k -i -

# Capture inside a container's network namespace from the host
PID=$(docker inspect -f '{{.State.Pid}}' my_ros_container)
sudo nsenter -t "$PID" -n tcpdump -i eth0 -nn -w /var/tmp/container.pcap
```

Wireshark also provides an `sshdump` extcap interface for remote capture from its capture dialog.

#### Capture Filters (BPF)

Capture filters use Berkeley Packet Filter syntax and discard packets *before* they are stored. They are efficient but cannot be changed after capture, so choose carefully. Display filters (covered below) are applied afterwards and are much richer.

```bash
host 192.168.1.20 and udp                    # one peer, UDP only
net 10.0.0.0/24 and not port 22              # subnet, excluding SSH
udp portrange 7400-7600                      # default RTPS port range for low domain IDs
ether proto 0x88a4                           # EtherCAT frames (EtherType 0x88A4)
ether proto 0x88f7 or udp port 319 or udp port 320    # PTP over L2 and over UDP
tcp port 502                                 # Modbus TCP
tcp port 4840                                # OPC UA binary
tcp port 1883 or tcp port 8883               # MQTT, plain and TLS
vlan 100                                     # frames tagged with VLAN 100
ip multicast                                 # all IPv4 multicast
```

#### Avoiding Capture Drops

```bash
# Check for drops and errors on the capture interface
ip -s link show eth0
ethtool -S eth0 | grep -iE 'drop|err|miss|fifo'

# Increase NIC ring buffers if supported
ethtool -g eth0
sudo ethtool -G eth0 rx 4096

# Kernel-level counters of interest
nstat -az | grep -E 'UdpRcvbufErrors|IpReasmFails|TcpRetransSegs'
```

Write captures to fast local storage, use a ring buffer, apply a capture filter, reduce `-s` when payloads are not needed, and capture with the lightweight `dumpcap` or `tcpdump` rather than the GUI. Always record the drop count with the result.

### Wireshark

#### Components and File Formats

| Component | Purpose |
| --- | --- |
| `wireshark` | GUI analyzer |
| `tshark` | Terminal analyzer: capture, filter, export fields, statistics |
| `dumpcap` | Capture engine with minimal overhead (used by the others) |
| `capinfos` | Summarize a file: duration, packet count, average rate, drops recorded |
| `editcap` | Trim, split, convert, and adjust timestamps |
| `mergecap` | Merge captures by timestamp |
| `reordercap` | Reorder packets by timestamp |
| `text2pcap` | Build a capture from a hex dump |

**pcap vs. pcapng.** The classic **pcap** format is simple and universally supported. **pcapng** supports multiple interfaces per file, per-packet comments, interface metadata, nanosecond timestamps, and embedded decryption secrets, so it is the default for Wireshark.

```bash
capinfos robot.pcapng                              # duration, packets, data rate, drops
editcap -A "2025-01-15 10:00:00" -B "2025-01-15 10:05:00" in.pcapng slice.pcapng
editcap -c 100000 in.pcapng part.pcapng            # split into 100,000-packet files
mergecap -w merged.pcapng robot.pcapng station.pcapng
```

#### Workspace Setup

- **Configuration profiles** (Edit, Configuration Profiles) let you keep a dedicated "Robotics" profile with its own columns, colors, and filter buttons.
- **Useful columns:** `frame.time_delta` (time since previous captured packet), `ip.src`, `ip.dst`, `udp.srcport`, `udp.dstport`, `frame.len`, and protocol-specific fields (for example RTPS sequence numbers). Add a column by right-clicking a field in the packet details and selecting Apply as Column.
- **Time display format** (View, Time Display Format): choose *Seconds Since Beginning of Capture* for event timelines, *Seconds Since Previous Displayed Packet* for inter-arrival timing of a filtered flow, and UTC date and time when correlating with logs.
- **Time reference** (`Ctrl+T` on a packet): sets a zero point for relative timing from an event such as a command or a fault.
- **Name resolution:** disable DNS resolution on captures from isolated networks to avoid stalls, and use a hosts file for robot names if desired.

#### Display Filters

Display filters select what is shown after capture. Common operators are `==`, `!=`, `>`, `<`, `contains`, `matches` (regular expression), `in {a b c}`, and logical `and`, `or`, `not`.

| Goal | Filter |
| --- | --- |
| One host, either direction | `ip.addr == 192.168.1.20` |
| One UDP port | `udp.port == 7411` |
| All RTPS (DDS) traffic | `rtps` |
| RTPS DATA submessages | `rtps.sm.id == 0x15` |
| RTPS HEARTBEAT and ACKNACK | `rtps.sm.id == 0x07 or rtps.sm.id == 0x06` |
| TCP problems of any kind | `tcp.analysis.flags` |
| TCP retransmissions | `tcp.analysis.retransmission` |
| Zero-window events | `tcp.analysis.zero_window` |
| IP fragments | `ip.flags.mf == 1 or ip.frag_offset > 0` |
| "Fragmentation needed" ICMP (MTU problems) | `icmp.type == 3 and icmp.code == 4` |
| IGMP (multicast group management) | `igmp` |
| Duplicate IP detected by ARP | `arp.duplicate-address-detected` |
| Specific DSCP marking | `ip.dsfield.dscp == 46` |
| VLAN tag | `vlan.id == 100` |
| Gap of more than 10 ms from the previous captured packet | `frame.time_delta > 0.010` |
| EtherCAT, PROFINET RT, Modbus TCP | `ecat`, `pn_rt`, `mbtcp` |
| OPC UA, MQTT, PTP | `opcua`, `mqtt`, `ptp` |
| Wi-Fi retransmitted frames (monitor-mode capture) | `wlan.fc.retry == 1` |
| Wi-Fi reassociation requests (roaming events) | `wlan.fc.type_subtype == 0x0002` |

Notes:

- Field names can differ between Wireshark versions and dissector updates. Discover exact names with `tshark -G fields | grep -i rtps`, or right-click a field and choose Apply as Filter.
- In Wireshark 4.x, `ip.addr != X` means none of the addresses equals X, while older releases behaved differently for fields that occur twice per packet. The portable form is `not ip.addr == X` [version-dependent].
- `frame.time_delta` in a filter is relative to the previous *captured* packet, not the previous *displayed* one, so it cannot isolate a single flow's gaps. Apply the flow filter first and use the "since previous displayed packet" time column, or compute per-flow timing with tshark (shown below).

#### TCP Expert Analysis

Wireshark tracks TCP state per conversation and flags anomalies. These flags are inferred from the capture at the capture point, so a "retransmission" seen near the sender is a different observation than one seen near the receiver.

| Flag | Meaning | Typical robotic cause |
| --- | --- | --- |
| `tcp.analysis.retransmission` / `fast_retransmission` | A segment was sent again, either after a timeout or after duplicate ACKs | Wi-Fi loss, congestion, overloaded receiver |
| `tcp.analysis.duplicate_ack` | Receiver signals a gap | Loss or reordering |
| `tcp.analysis.lost_segment` | Gap in sequence seen in the capture | Loss upstream of the capture point, or capture drop |
| `tcp.analysis.out_of_order` | Segment arrived after a later one | Multipath, reordering, parallel links |
| `tcp.analysis.zero_window` | Receiver advertises zero buffer space | The receiving application is not reading fast enough |
| `tcp.analysis.window_full` | Sender filled the receiver's advertised window | Receiver-limited transfer, or a window too small for the BDP |
| `tcp.analysis.ack_rtt` | Measured RTT between data and its ACK | Path latency, queueing, delayed ACK |
| `tcp.analysis.bytes_in_flight` | Unacknowledged data | Compare with the BDP to see if the pipe is filled |

Enable "Calculate conversation timestamps" in the TCP protocol preferences to use `tcp.time_delta` and `tcp.time_relative`.

**Nagle's algorithm and delayed ACK.** A small TCP write may be held by Nagle's algorithm until the previous data is acknowledged, while the receiver's delayed ACK can hold that acknowledgment, commonly for tens of milliseconds on Linux. A recognizable signature is repeated gaps of roughly 40 ms between small request segments. Setting `TCP_NODELAY` on latency-sensitive TCP sockets (for example custom command protocols or Modbus TCP clients) removes the stall.

#### Statistics Tools

| Menu item | Use |
| --- | --- |
| Statistics, Capture File Properties | Duration, average rate, packet counts, drops recorded in the file |
| Statistics, Protocol Hierarchy | Which protocols consume the bytes (for example how much is DDS discovery versus data) |
| Statistics, Conversations / Endpoints | Top talkers by bytes and packets, per flow |
| Statistics, I/O Graphs | Rate over time. Set the interval to 1 to 10 ms to reveal microbursts that one-second averages hide |
| Statistics, Flow Graph | Message sequence view for a conversation |
| Statistics, TCP Stream Graphs | Time-sequence, throughput, RTT, and window plots for one TCP flow |
| Statistics, UDP Multicast Streams | Multicast stream rates and burst behavior |
| Statistics, Packet Lengths | Message-size distribution (reveals fragmentation or unexpected payload growth) |
| Analyze, Expert Information | Aggregated warnings and errors |
| Telephony, RTP | Loss and jitter analysis for RTP video or audio (for example camera streams) |

#### Scripting with tshark

```bash
# Per-second packet and byte counts
tshark -r robot.pcapng -q -z io,stat,1

# Conversations and endpoints
tshark -r robot.pcapng -q -z conv,udp
tshark -r robot.pcapng -q -z endpoints,ip

# Protocol hierarchy and Expert Information summary
tshark -r robot.pcapng -q -z io,phs
tshark -r robot.pcapng -q -z expert

# Count TCP retransmissions per second
tshark -r robot.pcapng -q -z io,stat,1,"COUNT(tcp.analysis.retransmission) tcp.analysis.retransmission"

# Export fields for one flow to CSV for external analysis
tshark -r robot.pcapng -Y "udp.dstport == 7411 and ip.src == 192.168.1.20" \
       -T fields -E header=y -E separator=, \
       -e frame.number -e frame.time_epoch -e frame.len -e ip.src -e ip.dst \
       > flow.csv
```

#### Decrypting TLS Traffic

For MQTT over TLS, HTTPS, or gRPC, packet payloads are encrypted. Wireshark can decrypt TLS if the endpoint exports session secrets:

```bash
export SSLKEYLOGFILE=/tmp/tls_keys.log     # honored by curl, browsers, and many TLS libraries
./my_client
# Wireshark: Preferences, Protocols, TLS, (Pre)-Master-Secret log filename
```

This works only for the clients and libraries that support key logging, and never for payloads protected by the application layer (for example DDS-Security encryption) without the corresponding keys. Treat key logs and decrypted captures as sensitive.

### Robotics Protocol Analysis

#### ROS 2 and DDS (RTPS) Traffic

ROS 2 uses DDS (Data Distribution Service), a publish-subscribe middleware, as its transport. DDS endpoints exchange messages using the RTPS (Real-Time Publish-Subscribe) wire protocol, typically over UDP. Wireshark includes an RTPS dissector.

**Default port mapping.** In the standard RTPS mapping, with domain ID $d$ and participant ID $p$, the default ports are:

| Purpose | Port formula |
| --- | --- |
| Discovery, multicast | $7400 + 250\,d$ |
| User data, multicast | $7400 + 250\,d + 1$ |
| Discovery, unicast | $7400 + 250\,d + 10 + 2p$ |
| User data, unicast | $7400 + 250\,d + 11 + 2p$ |

For domain 0 this gives multicast discovery on 7400, multicast user data on 7401, and unicast ports starting at 7410 and 7411. The default multicast group is commonly 239.255.0.1. Vendors may override these defaults, so confirm with the middleware documentation and observed traffic.

**Common RTPS submessages.**

| Submessage | ID | Meaning |
| --- | --- | --- |
| DATA | 0x15 | One sample (or discovery data) |
| DATA_FRAG | 0x16 | One fragment of a large sample |
| HEARTBEAT | 0x07 | Writer announces which sequence numbers it has |
| ACKNACK | 0x06 | Reader acknowledges and requests missing sequence numbers |
| GAP | 0x08 | Writer says some sequence numbers are no longer available |
| NACK_FRAG | 0x12 | Reader requests missing fragments |
| HEARTBEAT_FRAG | 0x13 | Writer announces fragment availability |

**Reliable delivery exchange.** With reliable QoS, the writer sends DATA, periodically announces what it has with HEARTBEAT, and the reader replies with ACKNACK listing what is missing. Retransmissions follow:

```mermaid
sequenceDiagram
    participant W as DataWriter
    participant R as DataReader
    W->>R: DATA seq 1
    W-xR: DATA seq 2 lost
    W->>R: DATA seq 3
    W->>R: HEARTBEAT first 1 last 3
    R->>W: ACKNACK base 2 missing seq 2
    W->>R: DATA seq 2 retransmitted
    W->>R: HEARTBEAT first 1 last 3
    R->>W: ACKNACK base 4 all received
```

In a capture, a healthy reliable flow shows mostly DATA with occasional HEARTBEAT and ACKNACK pairs. Signs of trouble:

- Frequent ACKNACKs listing missing sequence numbers indicate loss on the path or receiver overload.
- Bursts of repeated DATA for the same sequence number indicate retransmission storms (these can themselves consume bandwidth and worsen congestion).
- Large volumes of discovery traffic on a bandwidth-limited link indicate a heavy multicast discovery load from many participants.

**Practical caveats for ROS 2 captures:**

- Same-host communication may use shared memory, so a capture on the NIC or `lo` may show nothing. Some stacks, such as Fast DDS, enable a shared-memory transport by default between co-located participants. To capture traffic for analysis, force a UDP-only configuration through the vendor's XML profile or environment variable (for example `FASTDDS_BUILTIN_TRANSPORTS=UDPv4` on Fast DDS releases that support it) [version-dependent].
- Restricting discovery to localhost (via `ROS_LOCALHOST_ONLY` on older distributions or the automatic discovery range setting on newer ones) means no cross-machine traffic exists to capture [version-dependent].
- Wireshark shows serialized payload bytes, not decoded ROS message fields. Message *size*, rate, and sequence behavior are still fully visible.
- Compare the wire-level rate with `ros2 topic hz` and `ros2 topic bw` to separate publisher problems from network problems.

#### Fragmentation of Large Messages

A 1 MB image or a large point cloud cannot fit in one Ethernet frame. Two fragmentation layers can occur:

1. **DDS-level fragmentation** (DATA_FRAG submessages) splits a sample according to the middleware's maximum message size, with fragment-level recovery (NACK_FRAG) under reliable QoS.
2. **IP-level fragmentation** splits datagrams larger than the MTU. If any IP fragment is lost, the whole datagram is dropped (see the loss amplification formula above).

What to look for and how to respond:

- In Wireshark, filter `ip.flags.mf == 1 or ip.frag_offset > 0` to find IP fragments, and `rtps.sm.id == 0x16` for DDS fragments.
- Check reassembly failures and receive-buffer overflow counters on the receiver:

```bash
nstat -az | grep -E 'IpReasmFails|UdpRcvbufErrors'
```

- Documented ROS 2 and DDS tuning guidance for large messages commonly raises kernel parameters such as the IP reassembly memory and socket buffer limits. Apply values suited to your hardware and validate with measurement rather than copying them blindly:

```bash
sudo sysctl -w net.ipv4.ipfrag_time=3
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728
sudo sysctl -w net.core.rmem_max=2147483647
```

- Reduce payload size (compressed image transport, downsampled point clouds), lower the publish rate, or use a QoS profile suited to the data (best-effort for streaming sensors where a stale sample is useless).

#### Multicast Problems

DDS discovery commonly relies on UDP multicast. Failures are frequent on managed switches and Wi-Fi:

- With IGMP snooping enabled but no IGMP querier on the network, switches can stop forwarding multicast after the group membership times out. Look for `igmp` membership reports in the capture, and absence of periodic queries.
- Wi-Fi sends multicast at a low basic rate without per-frame acknowledgment, so multicast-heavy discovery is slow and lossy on wireless links.
- Verify multicast delivery between two hosts with iperf2 (iperf3 does not support multicast):

```bash
# Receiver joins the group
iperf -s -u -B 239.255.0.1 -i 1
# Sender uses a TTL that crosses the required hops
iperf -c 239.255.0.1 -u -T 4 -t 10 -b 1M
```

Inspect group membership on a host with `ip maddr show`.

#### Industrial and Fieldbus Protocols

| Protocol | Layer and identification | Wireshark dissector | Analysis notes |
| --- | --- | --- | --- |
| **EtherCAT** | Layer 2, EtherType 0x88A4, no IP | `ecat` | Frames traverse the slave ring and return. Capture with a TAP so the analyzer is not part of the ring. Measure master cycle time and jitter from the delta between successive master frames. |
| **PROFINET RT/IRT** | Layer 2, EtherType 0x8892 | `pn_rt`, `pn_dcp` | Cyclic real-time frames. DCP handles device discovery. Check cycle counters and missing cycles. |
| **Modbus TCP** | TCP port 502 | `mbtcp` | Request and response pairs. Check response time, `TCP_NODELAY` effects, and exception codes. |
| **OPC UA** | TCP port 4840 (binary) | `opcua` | Session and subscription behavior. Often TLS-protected at the message level. |
| **MQTT** | TCP 1883, TLS 8883 | `mqtt` | QoS handshakes (PUBACK, PUBREC), keepalive pings, and reconnect storms. |
| **PTP (IEEE 1588)** | EtherType 0x88F7, or UDP 319 and 320 | `ptp` | Sync, Follow_Up, Delay_Req, Delay_Resp intervals and path asymmetry. PTP synchronizes clocks across devices. |
| **CAN (SocketCAN)** | Local `can0` interface | `can` | Wireshark can capture from SocketCAN interfaces. Bus-level timing is often easier with `candump -ta`. |

For deterministic industrial protocols, do not insert an active device or run bandwidth-saturating tests on a live production network. Use a TAP and passive analysis.

#### Wireless Links

- Capture on the robot (host view) and optionally with a separate adapter in **monitor mode** on the same channel to see 802.11 frames, retries, and roaming. Monitor mode requires a supporting adapter and driver.
- A high rate of frames with `wlan.fc.retry == 1`, or low `radiotap.dbm_antsignal` values, points to poor signal or interference.
- Roaming appears as reassociation request frames. Gaps in robot data aligned with reassociation events show roaming-induced stalls.
- Disable client Wi-Fi power saving for latency-sensitive links (`iw dev wlan0 set power_save off`) and verify with `iw dev wlan0 link`. Behavior depends on the driver.

### Measuring Timing From Captures

For periodic traffic (control commands, sensor streams, fieldbus cycles), derive inter-arrival time statistics directly from the capture. Export timestamps for the flow with tshark and compute percentiles:

```bash
tshark -r robot.pcapng -Y "udp.dstport == 7411 and ip.src == 192.168.1.20" \
       -T fields -e frame.time_epoch | python3 interarrival.py 10
```

```python
#!/usr/bin/env python3
"""Inter-arrival statistics for a periodic flow.

Usage:
  tshark -r cap.pcapng -Y "<flow filter>" -T fields -e frame.time_epoch | python3 interarrival.py <period_ms>
"""
import math
import statistics
import sys


def percentile(sorted_vals, p):
    if not sorted_vals:
        return math.nan
    k = (len(sorted_vals) - 1) * p
    lo = int(math.floor(k))
    hi = min(lo + 1, len(sorted_vals) - 1)
    return sorted_vals[lo] + (sorted_vals[hi] - sorted_vals[lo]) * (k - lo)


def main() -> int:
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    period_ms = float(sys.argv[1])

    stamps = []
    for line in sys.stdin:
        try:
            stamps.append(float(line.strip()))
        except ValueError:
            continue
    stamps.sort()
    if len(stamps) < 3:
        print("not enough packets")
        return 1

    deltas = [(b - a) * 1000.0 for a, b in zip(stamps, stamps[1:])]
    ds = sorted(deltas)
    late = sum(1 for d in deltas if d > 1.5 * period_ms)     # more than 50 percent late
    bunched = sum(1 for d in deltas if d < 0.5 * period_ms)  # arrivals bunched together

    print(f"packets            : {len(stamps)}")
    print(f"nominal period     : {period_ms:.3f} ms")
    print(f"mean delta         : {statistics.mean(deltas):.3f} ms")
    print(f"stdev              : {statistics.pstdev(deltas):.3f} ms")
    print(f"p50 / p99 / p99.9  : {percentile(ds, 0.50):.3f} / "
          f"{percentile(ds, 0.99):.3f} / {percentile(ds, 0.999):.3f} ms")
    print(f"max delta          : {ds[-1]:.3f} ms")
    print(f"late (>1.5x)       : {late} ({100.0 * late / len(deltas):.2f}%)")
    print(f"bunched (<0.5x)    : {bunched} ({100.0 * bunched / len(deltas):.2f}%)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

Interpretation guidance:

- A "late" arrival followed by a "bunched" arrival usually means a packet was delayed in a queue, and its successor was not. The pair sums to roughly two periods.
- Inter-arrival jitter at a *receiver-side* capture includes sender scheduling jitter, network queueing, and capture timestamping noise. Capture at the sender as well to separate them.
- The Wireshark I/O Graph at 1 ms resolution reveals **microbursts**: for example, 1 MB leaving in a single burst occupies a 1 Gbit/s link for $8\times10^6 / 10^9 = 8$ ms, which can exceed a switch port's buffer and delay unrelated control frames even though the one-second average load is low.

### iperf

#### iperf3 versus iperf2

| Aspect | iperf3 | iperf2 |
| --- | --- | --- |
| Origin | Rewrite (ESnet), different code base and protocol | Original lineage, actively maintained separately |
| Compatibility | **Not** interoperable with iperf2 | **Not** interoperable with iperf3 |
| Default port | 5201 | 5001 |
| Output | Clean reports, native JSON (`-J`) | Enhanced reports with `-e` (latency, pps), CSV |
| Multicast | Not supported | Supported |
| Latency features | Limited (RTT shown for TCP in some builds) | Enhanced options such as one-way delay with synchronized clocks and bounce-back RTT in recent releases [version-dependent] |
| Parallel streams | Releases from about 3.16 use multiple threads. Earlier releases are single-threaded, so `-P` cannot use several cores [version-dependent] | Multi-threaded |
| Typical use | Throughput, loss, retransmissions, scripted tests | Multicast tests, latency histograms, isochronous traffic emulation |

Always state which iperf and which version you used, and run the same version on both ends.

#### Basic Usage

```bash
# Server (receiver). -1 handles one client then exits; -D daemonizes
iperf3 -s
iperf3 -s -p 5201 -1

# TCP test, client to server, 30 s, report every second, skip the first 3 s of slow start
iperf3 -c 192.168.1.50 -t 30 -i 1 -O 3

# Reverse direction (server sends to client): tests robot DOWNLOAD without swapping roles
iperf3 -c 192.168.1.50 -R

# Both directions at the same time
iperf3 -c 192.168.1.50 --bidir

# Parallel TCP streams
iperf3 -c 192.168.1.50 -P 4

# UDP at a fixed offered rate with a chosen payload size (iperf3 UDP default rate is only 1 Mbit/s)
iperf3 -c 192.168.1.50 -u -b 50M -l 1200 -t 30

# Machine-readable output, with the server's view included
iperf3 -c 192.168.1.50 -u -b 50M -J --get-server-output > run.json
```

#### Key Options

| Option | Purpose |
| --- | --- |
| `-c host` / `-s` | Client or server mode |
| `-p port` | Port |
| `-t secs` | Test duration |
| `-i secs` | Reporting interval |
| `-O secs` | Omit the first seconds from results (skip TCP slow start) |
| `-u` | UDP mode |
| `-b rate[/pps]` | Target bitrate. **For UDP the default is 1 Mbit/s**, so set it explicitly |
| `-l bytes` | Length of each read or write buffer (UDP payload size). Match your application's message size |
| `-P n` | Parallel streams |
| `-R` / `--bidir` | Reverse or bidirectional |
| `-w size` | Socket buffer or window size |
| `-C algo` | TCP congestion control algorithm (for example `cubic`, `bbr`), where the OS supports it |
| `-M mss` / `-N` | MSS and TCP_NODELAY |
| `-S tos` / `--dscp` | Set IP type of service or DSCP to test QoS |
| `-B addr` / `-A cpu` | Bind to a local address, pin to a CPU core |
| `-Z` | Zero-copy send |
| `-V` | Verbose (includes CPU utilization) |
| `-J` | JSON output |
| `--get-server-output` | Include the server-side report |
| `--pacing-timer us` | UDP/pacing timer granularity (default about 1000 us) |

#### Interpreting Output

The following shows the *shape* of iperf3 output (placeholders, not measured values):



```
TCP:
[ ID] Interval           Transfer     Bitrate         Retr  Cwnd
[  5]   0.00-1.00   sec  <MBytes>     <Mbits/sec>     <n>   <KBytes>
...
[ ID] Interval           Transfer     Bitrate         Retr
[  5]   0.00-30.00  sec  <GBytes>     <Mbits/sec>     <n>             sender
[  5]   0.00-30.00  sec  <GBytes>     <Mbits/sec>                     receiver

UDP:
[ ID] Interval           Transfer     Bitrate         Jitter    Lost/Total Datagrams
[  5]   0.00-30.00  sec  <MBytes>     <Mbits/sec>     <ms>      <lost>/<total> (<pct>%)  receiver
```

| Field | Reading it |
| --- | --- |
| **Bitrate** (TCP) | Achieved throughput. Compare sender and receiver lines. |
| **Retr** | TCP retransmission count (sender side). A high count indicates loss or congestion. |
| **Cwnd** | Sender congestion window. A window that repeatedly collapses indicates loss events. |
| **Bitrate** (UDP) | The receiver-reported rate is what actually arrived. Compare with the offered rate. |
| **Jitter** | Smoothed interarrival variation computed by the receiver, in the RTP style shown earlier. |
| **Lost/Total** | Datagrams missing at the receiver, based on sequence numbers. |

The receiver's view is the truth for UDP. The sender can happily report the offered rate even when most packets are dropped downstream.

#### Designing a Valid Test

1. **State the question.** Capacity, loss knee, behavior at the application's message size, or latency under load are different tests.
2. **Establish a host-capability baseline.** Run `iperf3 -c 127.0.0.1` to confirm the CPU can generate the target rate. Embedded boards often saturate a core long before the link is full. Watch CPU with `-V` or `mpstat`.
3. **Match the application.** Use the same payload size (`-l`), direction (`-R` or `--bidir`), and protocol. A robot streaming sensors uplink and receiving commands downlink needs both directions tested.
4. **Skip slow start.** Use `-O 3` (or more) so TCP results reflect steady state.
5. **Run long enough and repeat.** Run at least 30 seconds, preferably several repetitions at different times, and report variation rather than a single number. Wireless links vary with position and interference.
6. **Test at the operating conditions.** Place the robot where it operates, with other traffic present, motors running (electrical interference), and expected distance.
7. **Record the environment.** Link speed and duplex (`ethtool eth0`), Wi-Fi band, channel and signal, congestion control algorithm (`sysctl net.ipv4.tcp_congestion_control`), kernel and iperf versions, and CPU governor.

#### Finding the Loss Knee with a UDP Sweep

Raise the offered rate step by step and find where loss starts. This indicates the usable capacity for loss-intolerant streams:

```python
#!/usr/bin/env python3
"""UDP offered-load sweep with iperf3. Usage: sweep.py <server> [payload_bytes]"""
import json
import subprocess
import sys

RATES_MBPS = [5, 10, 20, 40, 60, 80, 100, 150, 200]
DURATION_S = 10
LOSS_LIMIT_PCT = 0.1


def run_udp(server, rate_mbps, payload):
    cmd = ["iperf3", "-c", server, "-u", "-b", f"{rate_mbps}M",
           "-l", str(payload), "-t", str(DURATION_S), "-J"]
    res = subprocess.run(cmd, capture_output=True, text=True, timeout=DURATION_S + 30)
    try:
        data = json.loads(res.stdout)
    except json.JSONDecodeError:
        raise RuntimeError(res.stderr.strip() or "iperf3 produced no JSON")
    if "error" in data:
        raise RuntimeError(data["error"])
    end = data["end"]
    s = end.get("sum") or end.get("sum_received")    # JSON layout differs between versions
    return {
        "offered": rate_mbps,
        "achieved": s["bits_per_second"] / 1e6,
        "loss_pct": s.get("lost_percent", 0.0),
        "jitter_ms": s.get("jitter_ms", 0.0),
    }


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    server = sys.argv[1]
    payload = int(sys.argv[2]) if len(sys.argv) > 2 else 1200
    knee = None
    print(f"{'offered':>8} {'achieved':>9} {'loss%':>7} {'jitter_ms':>10}")
    for rate in RATES_MBPS:
        r = run_udp(server, rate, payload)
        print(f"{r['offered']:>8} {r['achieved']:>9.1f} {r['loss_pct']:>7.2f} {r['jitter_ms']:>10.3f}")
        if knee is None and r["loss_pct"] > LOSS_LIMIT_PCT:
            knee = rate
    if knee is None:
        print("No loss above threshold in the tested range.")
    else:
        print(f"Loss exceeded {LOSS_LIMIT_PCT}% at an offered rate of {knee} Mbit/s.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

Restart or wait between steps if the server must be reused (iperf3 servers accept one test at a time). Use headroom: operate comfortably below the knee, because the knee shifts with interference and load.

#### Latency Under Load (Bufferbloat)

Throughput tests alone miss a classic failure: a saturating transfer fills queues, and unrelated latency-sensitive traffic waits behind it. Measure latency during a load test:

```bash
# Terminal 1: saturate the path
iperf3 -c 192.168.1.50 -t 30
# Terminal 2: measure RTT during the transfer (intervals below 0.2 s need root)
sudo ping -i 0.05 -c 400 -q 192.168.1.50
```

Compare with RTT on an idle link. A large increase indicates queueing delay in a deep buffer. Mitigation options include traffic shaping with a modern queue discipline such as `fq_codel` or `cake` on the bottleneck, rate-limiting bulk streams, or using priority classes (DSCP or VLAN PCP) for control traffic.

#### Local Link Health Checks

Before blaming the network, inspect the endpoints:

```bash
ethtool eth0 | grep -E 'Speed|Duplex|Link detected'     # negotiated rate (a gigabit port stuck at 100 Mbit/s is common)
ethtool -S eth0 | grep -iE 'err|drop|crc'                # physical-layer problems (bad cable or connector)
ethtool -k eth0 | grep -E 'segmentation|receive-offload|checksum'
sudo ethtool --show-eee eth0                             # Energy Efficient Ethernet can add wake-up latency on some links
ss -tin dst 192.168.1.50                                 # per-socket TCP stats: rtt, cwnd, retrans
```

#### Limits of iperf

- iperf measures **achievable throughput between two endpoints at one moment**, not what your application will get.
- iperf3 UDP pacing uses a timer (default about 1 ms), so it produces bursts at small packet intervals. It cannot faithfully emulate a precisely paced 1 kHz control stream. For latency and jitter of periodic traffic, use a purpose-built echo test, `ping` with a small interval, iperf2's isochronous or latency features, or timestamped application-level probes.
- iperf3 does not measure one-way delay. One-way delay needs synchronized clocks.
- Results depend on CPU, buffers, congestion control, and offloads, so a slow embedded CPU can look like a slow network.
- Active tests consume bandwidth and can disturb live traffic.

### Controlled Impairment with netem

To reproduce field conditions (a cellular uplink with 60 ms RTT and 1% loss, a congested Wi-Fi) in the lab, emulate them with Linux `tc netem` and measure with iperf and Wireshark. Network namespaces give a self-contained, reproducible setup:

```bash
# Two namespaces connected by a virtual Ethernet pair
sudo ip netns add robot
sudo ip netns add station
sudo ip link add veth-r type veth peer name veth-s
sudo ip link set veth-r netns robot
sudo ip link set veth-s netns station
sudo ip -n robot   addr add 10.0.0.1/24 dev veth-r
sudo ip -n station addr add 10.0.0.2/24 dev veth-s
sudo ip -n robot   link set veth-r up
sudo ip -n station link set veth-s up

# Impair both directions (netem acts on egress only)
sudo ip netns exec robot   tc qdisc add dev veth-r root netem delay 30ms 10ms distribution normal loss 0.5% rate 20mbit
sudo ip netns exec station tc qdisc add dev veth-s root netem delay 30ms 10ms distribution normal loss 0.5% rate 20mbit

# Run the server, capture, and test
sudo ip netns exec station iperf3 -s -D
sudo ip netns exec station dumpcap -i veth-s -w /var/tmp/emulated.pcapng &
sudo ip netns exec robot iperf3 -c 10.0.0.2 -t 20
sudo ip netns exec robot ping -c 20 10.0.0.2

# Cleanup
sudo pkill iperf3; sudo pkill dumpcap
sudo ip netns del robot
sudo ip netns del station
```

Other `netem` options include `reorder`, `duplicate`, `corrupt`, and `loss` with correlation. For rate limiting combined with realistic queue behavior, pair `netem` with an appropriate queue discipline. Always verify the emulation with `ping` and `iperf3` before testing the application, because the effective impairment depends on kernel version and configuration. ROS 2 nodes can be run inside the namespaces to test their behavior under degraded links.

### Time Synchronization and One-Way Delay

Comparing packet timestamps from two machines assumes their clocks agree. If the clock offset is $\theta$ (receiver clock minus sender clock), then:

$$d_{one\text{-}way} = t_{rx} - t_{tx} - \theta$$

An unknown offset corrupts any one-way delay estimate. Practical approaches:

- Synchronize hosts with **PTP** (IEEE 1588, a protocol that distributes precise time over the network) using `ptp4l` and `phc2sys`, ideally with NICs and switches that support hardware timestamping, and check the residual offset with `pmc`. Software-only NTP typically gives millisecond-class accuracy, which is too coarse for control-loop analysis.
- Use a single capture point where possible. Measuring round-trip time at one host avoids clock comparison entirely.
- When merging captures from two points (`mergecap`), match packets by an identifier that survives transport (IP ID, RTPS sequence number plus writer GUID, or a payload counter), then compute per-packet delay as the timestamp difference between the two captures.
- Document the synchronization method and its estimated error bound next to any one-way delay figure.

### Systematic Diagnostic Workflow

```mermaid
flowchart TD
    A["Symptom: stutter, lag, loss, or missed cycles"] --> B["Define scope: which flow, which hosts, when"]
    B --> C["Check local link health: speed, duplex, errors, drops, offloads"]
    C --> D{"Link or host fault?"}
    D -- Yes --> E["Fix cable, port, driver, power saving, or buffers"]
    D -- No --> F["Active baseline: iperf3 TCP and UDP, ping during load"]
    F --> G{"Capacity and loss adequate for the application?"}
    G -- No --> H["Locate bottleneck: wireless quality, queues, QoS, path MTU"]
    G -- Yes --> I["Passive capture at sender and receiver (TAP or SPAN if possible)"]
    I --> J{"Capture drops zero and clocks usable?"}
    J -- No --> K["Fix capture method, then recapture"]
    J -- Yes --> L["Analyze: expert info, inter-arrival, fragments, RTPS or TCP behavior"]
    L --> M{"Root cause found?"}
    M -- No --> N["Reproduce with netem and add capture points"]
    N --> L
    M -- Yes --> O["Apply one change, re-measure with the same method"]
    H --> O
    E --> O
    K --> I
    O --> P["Record results, captures, and settings for regression comparison"]
```

Work bottom-up through the network layers: physical link and errors, then IP and MTU, then transport (TCP or UDP behavior), then the middleware and application protocol. Change one variable at a time and re-measure with the same method.

### Symptom Reference

| Symptom | Likely causes | Where to look | Typical remedy |
| --- | --- | --- | --- |
| Topics discovered but no data across machines | Firewall blocking UDP data ports, domain or QoS mismatch, multicast filtered | Capture: discovery visible, data absent or unanswered. `igmp` traffic. | Open ports or use unicast peers, align QoS and domain IDs, fix IGMP querier |
| Large messages (images, clouds) drop or lag | IP fragmentation loss, small socket or reassembly buffers, Wi-Fi loss | Fragment filter, `nstat` counters, loss probability estimate | Reduce size and rate, compression, tune buffers, use wired link |
| Periodic stalls at fixed intervals | Discovery storms, ARP or DHCP renewals, Wi-Fi scans, roaming | I/O graph around stall times, `wlan.fc.type_subtype`, ARP and DHCP traffic | Static addressing, disable background scans, tune roaming |
| TCP throughput far below link rate | Loss with long RTT, small window versus BDP, receiver-limited | `tcp.analysis.*`, Stevens graph, `window_full`, `zero_window` | Fix loss source, adjust buffers and congestion control, speed up the reader |
| Small command messages delayed by about 40 ms | Nagle's algorithm with delayed ACK | Time gaps between small segments and ACKs | `TCP_NODELAY` |
| Control loop jitter appears under video load | Queueing behind bulk traffic, no prioritization | Latency during load, microburst I/O graph, DSCP/PCP values | VLAN and DSCP QoS, shaping bulk streams, separate networks |
| Low throughput on a gigabit port | Link negotiated at 100 Mbit/s, bad cable, EEE, CPU-bound | `ethtool`, NIC error counters, per-core CPU during iperf | Replace cable, fix negotiation, pin cores, enlarge packets |
| Burst loss with low average load | Microbursts overflowing a switch buffer | 1 ms I/O graph, switch counters | Pace the sender, increase buffers, smooth traffic |
| Wi-Fi robot loses data when moving | Weak signal, retries, roaming delay | Monitor-mode capture, retry rate, RSSI, reassociation frames | Access point placement, roaming tuning, 5 GHz, data rate limits |
| Captures show impossible gaps or huge packets | Offloads or capture drops | `capinfos`, drop counts, packet size over MTU | Capture at TAP or SPAN, disable offloads for analysis, increase capture buffers |
| Traffic invisible on the NIC | Shared-memory or loopback transport between co-located processes | `lo` capture, middleware transport settings | Force UDP for debugging |

### Worked Example: Image Stream Stutters Over Wi-Fi

**Scenario.** A mobile robot publishes a 1 MB sample (for example an uncompressed depth image or a dense point cloud) at 10 Hz over Wi-Fi to an operator station. The operator sees stutter and dropped frames. The application's bandwidth requirement is:

$$R_{app} = 8 \cdot S \cdot f = 8 \cdot 10^6 \cdot 10 = 80\ \text{Mbit/s}$$

**Example**

Step 1, check the endpoints and the link:

```bash
# On the robot
iw dev wlan0 link                                 # signal strength, bitrate
ethtool -S wlan0 2>/dev/null | head               # driver statistics, if supported
```

Step 2, measure what the path can carry in the robot-to-station direction, at the operating location, with a payload size similar to the DDS fragment size:

```bash
# Station
iperf3 -s
# Robot
iperf3 -c <station_ip> -t 30 -O 3                          # TCP capacity
python3 sweep.py <station_ip> 1400                         # UDP loss knee
sudo ping -i 0.05 -c 200 -q <station_ip>                   # latency while idle
```

Step 3, capture the real application traffic at both ends while it stutters, with zero capture drops:

```bash
# Robot and station, simultaneously, ring-buffered
sudo dumpcap -i wlan0 -B 256 -s 0 -f "udp portrange 7400-7600" \
     -w /var/tmp/img.pcapng -b duration:60 -b files:5
```

Step 4, analyze the capture file:

```bash
capinfos /var/tmp/img_*.pcapng | grep -E 'Number of packets|Capture duration|Data bit rate'

# Per-second data rate of the flow
tshark -r /var/tmp/img_00001.pcapng -q -z io,stat,1,"SUM(frame.len)frame.len"

# How many DDS fragments, and how many ACKNACK requests (reliable QoS)?
tshark -r /var/tmp/img_00001.pcapng -Y "rtps.sm.id == 0x16" | wc -l
tshark -r /var/tmp/img_00001.pcapng -Y "rtps.sm.id == 0x06 or rtps.sm.id == 0x12" | wc -l

# Receiver-side kernel counters
nstat -az | grep -E 'UdpRcvbufErrors|IpReasmFails'
```

Step 5, compute per-flow inter-arrival statistics for the image topic and compare with the 100 ms period, using the script from the timing section.

**Output**

The table shows the *kind* of hypothetical findings that would lead to a diagnosis. These are illustrative, not measured values.

| Observation | What it would indicate |
| --- | --- |
| UDP sweep shows loss starting around 60 Mbit/s offered, while the application needs 80 Mbit/s | The link cannot carry the stream. Loss is capacity-driven, not a software bug. |
| Packet captures show many retry-flagged 802.11 frames and low signal | The wireless link is the limiting factor. |
| A burst of ACKNACK and NACK_FRAG submessages follows each frame | Reliable QoS is retransmitting fragments, which adds load to an already saturated link. |
| `IpReasmFails` or `UdpRcvbufErrors` increments on the station | Receiver-side buffers are overflowing, an additional loss point. |
| 1 ms I/O graph shows each frame sent as a burst lasting tens of milliseconds | The sender emits microbursts that overrun queues. |

**Remediation (apply one change at a time, then re-measure):** reduce the payload (compressed image transport or downsampling, which can cut $R_{app}$ well below the measured knee), switch the sensor stream to best-effort QoS if stale frames are useless, move to a cleaner Wi-Fi band or a wired link, raise receive buffers and reassembly limits on the station, and re-run the same iperf sweep and capture to confirm that loss, retransmissions, and the late-frame percentage dropped.

**Conclusion of the example:** iperf established the capacity and loss knee independently of the application. The capture explained *how* the application interacted with the lossy link (fragmentation, retransmission, bursts). Neither alone would have identified both the cause and the effective fix.

### Security, Safety, and Etiquette

- **Authorization.** Capture and test only networks you are authorized to analyze. Packet captures may contain credentials, personal data, camera streams, and proprietary robot telemetry. Store and share them under your organization's data-handling policy.
- **Minimize exposure.** Use capture filters and short snap lengths when payloads are not needed. Redact or anonymize before sharing captures externally. Delete key log files after use.
- **Least privilege.** Do not run the Wireshark GUI as root. Capture with `dumpcap` privileges and analyze as a regular user. Treat capture files as untrusted input, since dissector vulnerabilities have existed historically, so keep Wireshark updated.
- **Protect production.** On live industrial and motion-control networks, prefer passive TAP captures. Run bandwidth-saturating iperf tests only in maintenance windows or on isolated test networks, since they can starve deterministic traffic.
- **Lock down test servers.** An iperf server accepts connections from anyone who can reach its port. Run it only for the duration of the test and restrict it with firewall rules. Recent iperf3 releases also offer optional client authentication [version-dependent].

### Common Pitfalls

- **Treating one iperf number as the network's capacity.** It is one direction, one protocol, one moment, and one pair of hosts, and depends on CPU, buffers, and congestion control.
- **Forgetting UDP's 1 Mbit/s default in iperf3** and concluding the network is slow.
- **Trusting the sender's UDP report.** Read the receiver's loss and jitter.
- **Ignoring capture drops.** A capture with kernel drops under-counts loss and can hide the very bursts being investigated.
- **Misreading offload artifacts** (oversized packets, bad checksums) as network faults when capturing on a host.
- **Analyzing only averages.** Control traffic fails in the tail, so use percentiles and 1 ms resolution graphs.
- **Comparing timestamps from unsynchronized clocks** to compute one-way delay.
- **Capturing the wrong place.** Same-host shared-memory or loopback traffic does not appear on the NIC, and SPAN ports can drop frames.
- **Using the display filter `!=` or `frame.time_delta` with wrong assumptions**, which silently selects the wrong packets.
- **Changing several variables at once**, which makes the cause of any improvement unknowable.
- **Testing in the lab only.** Robots move, motors add interference, and production traffic differs. Repeat tests at the operating location and under load.
- **Running active tests on live control networks** without coordination.
- **Not recording versions and settings** (tool versions, kernel, driver, link settings, QoS), which makes results irreproducible.

**Key Points**

- Combine passive analysis (Wireshark, tshark, tcpdump) to see what traffic did with active analysis (iperf, ping) to measure what the network can do.
- Capture location matters: host captures show offload artifacts and miss drops below the driver, TAPs show the wire, and SPAN ports can lose frames. Always check capture drop counters.
- Understand the arithmetic: serialization delay, wire overhead, bandwidth-delay product, loss sensitivity of TCP, and loss amplification from fragmentation explain most surprising results.
- Wireshark's strengths are decoding (RTPS, EtherCAT, PROFINET, Modbus, MQTT, OPC UA, PTP, 802.11), TCP expert analysis, and statistics. Use tshark to script field exports and compute inter-arrival percentiles for deadline analysis.
- iperf3 measures achievable throughput, retransmissions, UDP loss, and smoothed jitter. Match payload size, direction, and protocol to the application, skip slow start, repeat tests, and read the receiver's report.
- iperf is not a precise periodic-traffic or one-way-latency tool. Complement it with timestamped probes, synchronized clocks (PTP), and passive captures.
- Use `tc netem` in network namespaces to reproduce field impairments and validate software behavior under delay, jitter, and loss.
- Diagnose bottom-up and change one variable at a time. Record captures, settings, and versions for reproducibility.
- Behavior varies across Wireshark, iperf, kernel, driver, and middleware versions, so verify field names, flags, and defaults on your actual toolchain.

**Conclusion**

Effective network analysis in robotics is a disciplined loop: form a precise hypothesis, measure capacity and loss actively with iperf, observe real application behavior passively with Wireshark at well-chosen capture points, correlate the two with sound timing, and validate fixes under reproducible emulated conditions. The tools are simple, but the value comes from methodology: confirming capture integrity, understanding the protocol layers involved (from Wi-Fi retries and IP fragmentation to RTPS reliability traffic and fieldbus cycles), analyzing tail behavior instead of averages, and keeping production control networks safe. Teams that archive captures, configurations, and test scripts can turn one-off debugging sessions into repeatable network performance regression checks for their robotic systems.

**Related Topics**

- Time-Sensitive Networking (TSN): VLAN priorities, time-aware shaping, and frame preemption
- PTP (IEEE 1588) deployment, hardware timestamping, and clock quality monitoring
- DDS QoS profiles, discovery configuration, and discovery servers for ROS 2
- Real-time Linux networking: PREEMPT_RT, IRQ affinity, and NIC tuning
- Queue management and traffic shaping (`fq_codel`, `cake`, `tc` qdiscs)
- Wireless site surveys, roaming tuning, and 5G/LTE link characterization for mobile robots
- Latency tracing for ROS 2 (`ros2_tracing`, LTTng) correlated with packet captures
- Industrial protocol diagnostics (EtherCAT, PROFINET, OPC UA, Modbus) and network TAP selection
- eBPF and `bpftrace` for in-kernel network observability
- Statistical treatment of latency distributions and tail-latency budgeting
- Continuous network performance regression testing in CI and field-test pipelines