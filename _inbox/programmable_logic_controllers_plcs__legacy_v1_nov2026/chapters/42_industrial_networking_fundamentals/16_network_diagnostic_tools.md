## Network Diagnostic Tools


### Overview

Network diagnostic tools let engineers observe, measure, and test communication between PLCs, drives, I/O, HMIs, SCADA servers, switches, and gateways. Industrial networks differ from office networks in ways that shape tool choice: cyclic real-time traffic (for example PROFINET RT, EtherNet/IP implicit I/O), Layer 2 protocols that do not use IP, strict watchdog timeouts, non-standard devices that may crash on aggressive scanning, and the need to diagnose without disturbing production.

Diagnostic tools fall into six families:

| Family | Purpose | Examples |
| --- | --- | --- |
| **Reachability and path tools** | Is the device alive, and what path do packets take? | `ping`, `traceroute`/`tracert`, `arp`, `mtr` |
| **Name, port, and service tools** | Is the service listening and reachable? | `nslookup`/`dig`, `ss`/`netstat`, `nc` (netcat), `curl`, `telnet` |
| **Packet capture and analysis** | See exactly what is on the wire | Wireshark, `tcpdump`, `tshark`, port mirroring, network TAPs |
| **Performance and load tools** | Measure throughput, latency, jitter, loss | `iperf3`, `ping` statistics, `hping3` |
| **Infrastructure management and monitoring** | Switch counters, topology, alarms | SNMP, LLDP, syslog, switch CLI, NetFlow/IPFIX |
| **Protocol-specific and physical-layer tools** | Fieldbus and cabling checks | PROFINET diagnostics, EtherNet/IP tools, Modbus testers, cable certifiers, TDR, spectrum analyzers |

**Key Points**

- Work up the OSI stack: verify the physical layer and link first, then Layer 2, Layer 3, Layer 4, and the application protocol.
- Prefer **passive** methods (port mirroring, TAPs, SNMP reads) on live control networks. Active scans and floods can disrupt fragile controllers.
- Capture first, theorize second. A packet capture settles most disputes between "the PLC is wrong" and "the network is wrong".
- Average latency hides problems. Evaluate maximum values, percentiles, jitter, loss bursts, and counter growth over time.
- Always get authorization and a change window before using active tools on a production network.

---

### Diagnostic Methodology

#### Layered Troubleshooting

```mermaid
flowchart TD
    A["Symptom reported: device offline, slow, intermittent"] --> B["Define scope: one device, one segment, or all?"]
    B --> C["Layer 1: link LED, cable, SFP, power, speed and duplex"]
    C --> D{"Link up?"}
    D -->|No| C1["Replace cable or SFP, check port, test with cable tester"]
    D -->|Yes| E["Layer 2: MAC learned? VLAN correct? Errors on port?"]
    E --> F{"Switch sees MAC in the right VLAN?"}
    F -->|No| E1["Check VLAN, trunk, port security, loop or STP state"]
    F -->|Yes| G["Layer 3: IP, mask, gateway, ARP, routing, duplicate IP"]
    G --> H{"ping and ARP succeed?"}
    H -->|No| G1["Fix addressing, check ACLs and firewall"]
    H -->|Yes| I["Layer 4: TCP or UDP port reachable? Firewall?"]
    I --> J{"Port reachable?"}
    J -->|No| I1["Check service, port number, ACL, NAT"]
    J -->|Yes| K["Application layer: protocol exchange via packet capture"]
    K --> L["Compare with PLC diagnostics and device logs"]
```

#### Principles

1. **Define the symptom precisely.** "The HMI is slow" is not a symptom. "Tag reads take 3 s instead of 200 ms since 14:00 on cell 4" is.
2. **Ask what changed.** New devices, firmware updates, switch configuration changes, cabling work, and added traffic sources cause most incidents.
3. **Establish a baseline.** A capture, counter snapshot, or latency profile taken while the network is healthy is the most valuable diagnostic artifact. Without it, "abnormal" is a guess.
4. **Change one thing at a time** and record it.
5. **Correlate time.** Align PLC diagnostic buffer entries, switch logs, and packet capture timestamps. This requires synchronized clocks (see NTP/PTP time synchronization).
6. **Isolate by divide and conquer.** Disconnect branches, swap known-good components, or test device-to-device on a short patch cable.

---

### Physical Layer Tools

Most industrial network problems are physical: damaged connectors, flexing cable, EMI, bad shield terminations, failing SFPs, and incorrect speed or duplex negotiation.

#### Link Indicators and Port Statistics

| Indicator | Interpretation |
| --- | --- |
| Link LED off | No carrier: cable, port, power, or speed incompatibility |
| Link LED on, activity LED steady blinking | Traffic present |
| Link flapping | Intermittent cable, connector, EMI, or failing transceiver |
| Speed/duplex mismatch | Port statistics show late collisions, CRC errors, runts |

Autonegotiation should normally stay enabled on both ends. A common fault is one side hard-coded to 100/full and the other auto, which can leave the auto side at half duplex.

#### Cable Testers and Certifiers

| Tool | What It Measures | Typical Use |
| --- | --- | --- |
| **Wiremap tester** | Continuity, shorts, opens, miswires, split pairs | Basic M12/RJ45 termination check |
| **Cable certifier** | Length, attenuation, NEXT, return loss, propagation delay, per-category pass/fail | Acceptance testing against Cat 5e/6/6A |
| **TDR (Time Domain Reflectometer)** | Distance to a fault from the reflection time | Locating a break or crushed section |
| **Optical power meter and light source** | Fiber link loss in dB | Fiber acceptance and troubleshooting |
| **OTDR** | Loss versus distance along a fiber | Locating bad splices or bends |
| **Visual fault locator** | Visible red light shows breaks and tight bends | Quick check of patch cords |

TDR distance is computed from the round-trip time $t$ and the cable's nominal velocity of propagation (NVP), the fraction of the speed of light in vacuum $c$:

$$d=\frac{NVP\cdot c\cdot t}{2}$$

**Example: TDR fault location.** With NVP = 0.69, $c=3\times10^{8}$ m/s, and a measured round trip of 400 ns: $d=\frac{0.69\times3\times10^{8}\times400\times10^{-9}}{2}=41.4$ m. The fault is about 41 m from the tester. NVP varies by cable type and the instrument must be set to the right value.

**Fiber link loss budget:**

$$L_{budget}=\alpha\cdot D+N_{conn}\cdot L_{conn}+N_{splice}\cdot L_{splice}+M$$

With $\alpha$ the fiber attenuation (dB/km), $D$ the length (km), $L_{conn}$ and $L_{splice}$ the loss per connector pair and splice, and $M$ a safety margin (commonly 2 to 3 dB).

**Example: Multimode fiber budget.** Attenuation 3.0 dB/km at 850 nm, 0.3 km, 4 connector pairs at 0.5 dB, no splices, 3 dB margin: $0.9+2.0+0+3=5.9$ dB. The transceiver's power budget must exceed this [typical values; use the component datasheets].

#### SFP/Transceiver Diagnostics (DOM/DDM)

Most managed switches expose Digital Optical Monitoring: transmit power, receive power, temperature, supply voltage, and bias current. A falling receive power trend, or a value near the sensitivity limit, predicts a failure before the link drops.

```text
show interfaces transceiver detail      # command form varies by vendor
```

**Output**

```text
Port   Temp(C)  Voltage(V)  Tx Power(dBm)  Rx Power(dBm)
Gi1/1   41.2     3.29         -4.1          -9.8
Gi1/2   43.0     3.30         -4.3         -21.7   <-- weak receive: dirty or damaged fiber
```

(Illustrative; thresholds are given in the transceiver datasheet.)

#### EMI and Noise

Intermittent errors correlated with drive starts, welding, or relay switching point to EMI. Check shield terminations, cable segregation from power and VFD output cables, bonding, and cable category (industrial shielded cable with M12 connectors where specified). Count CRC errors on the port while operating the suspected noise source.

---

### Layer 2 Tools

#### Switch Port Counters

Managed switch counters are the first and cheapest diagnostic source:

| Counter | Meaning | Likely Cause When Rising |
| --- | --- | --- |
| **CRC/FCS errors** | Frames received with a bad checksum | Bad cable, EMI, duplex mismatch, failing PHY |
| **Alignment errors, runts, fragments** | Damaged or truncated frames | Duplex mismatch, collisions, cable fault |
| **Giants / oversize** | Frames above the MTU | MTU mismatch, VLAN tag overhead, jumbo frame settings |
| **Late collisions** | Collision after 512 bit times | Duplex mismatch, over-length half-duplex segments |
| **Input drops / output drops / discards** | Queue overflow | Congestion, microbursts, undersized buffers |
| **Pause frames** | Flow-control requests | Receiver cannot keep up |
| **Link flaps (up/down count)** | Link changes | Cable, connector, SFP, power instability |
| **Broadcast/multicast rate** | Storm indicator | Loops, misbehaving device, unmanaged multicast |

**Example: Error rate calculation.** A port received 4,820,000,000 frames in a day with 1,930 CRC errors: $\frac{1930}{4.82\times10^{9}}=4.0\times10^{-7}$. Ratio is low but non-zero. Check whether the count increases only at specific events (for example when a VFD starts). On a healthy link the count normally stays at zero.

#### MAC Address Table and ARP

```text
# Cisco-style syntax; other vendors differ
show mac address-table address 00a0.45bb.1234
show mac address-table interface Gi1/5
show vlan brief
show interfaces status
show interfaces Gi1/5 counters errors
```

Use the MAC table to locate a device physically (which port it appears on), to detect a device that moved ports, and to detect a MAC that flaps between ports (a loop or duplicate MAC).

```text
arp -a                      # Windows and Linux: IP-to-MAC cache
ip neigh show               # Linux
arp-scan -l                 # active ARP sweep of the local subnet (use with permission)
```

ARP resolves IPv4 addresses to MAC addresses. Diagnostic signs:

| ARP Observation | Meaning |
| --- | --- |
| Two IPs resolving to the same MAC | Proxy ARP, a router, or a misconfigured NIC |
| One IP resolving to two different MACs over time | **Duplicate IP address**, one of the most common industrial faults |
| `incomplete` or unresolved entries | Target is not responding at Layer 2 |

#### Spanning Tree and Loops

A Layer 2 loop causes a broadcast storm: very high broadcast rate, switch CPU saturation, rapidly changing MAC table entries, and loss of all communication. Check:

```text
show spanning-tree summary
show spanning-tree vlan 10
show spanning-tree detail | include occurr|from|is exec
```

Topology change counters that keep growing indicate instability (flapping link or a device repeatedly bringing a port up and down). Ring redundancy protocols used in industrial networks (RSTP, MRP, HSR/PRP, vendor rings) each have their own status and counters. Check the ring manager's state and the last topology change reason.

#### LLDP and Topology Discovery

**LLDP (Link Layer Discovery Protocol, IEEE 802.1AB)** lets neighbors advertise their identity. PROFINET uses LLDP extensively for topology detection and device replacement without engineering tools.

```text
show lldp neighbors detail
lldpctl                     # Linux (lldpd)
```

Use LLDP to confirm what is actually connected to each port and to validate it against the engineering plan. It reveals miscabled ports and unauthorized devices.

#### Port Mirroring (SPAN) and TAPs

Capturing traffic that is not addressed to the capture machine requires a copy of the traffic:

| Method | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| **SPAN / port mirroring** | Switch copies traffic from source ports or VLANs to a destination port | Free, quick to configure | Uses switch CPU/bandwidth. Can drop frames under load. Often drops errored frames. May alter timing |
| **RSPAN / ERSPAN** | Mirror delivered over Layer 2 or Layer 3 tunnels | Remote capture | Adds encapsulation and potential loss |
| **Passive network TAP** | Inline hardware splits the signal | Complete copy including errors, no switch load, fail-safe on power loss | Requires inserting hardware in the link, so a brief interruption |
| **Aggregation / packet broker** | Combines and filters multiple TAPs | Scales to many links | Cost |

```text
# Cisco-style SPAN example (syntax varies by vendor)
monitor session 1 source interface Gi1/5 both
monitor session 1 destination interface Gi1/24
```

Mirroring a full-duplex 1 Gb/s port can produce up to 2 Gb/s of mirrored data, which overflows a 1 Gb/s monitor port. Frames are then dropped silently. Verify the capture with sequence numbers or counters, and use a TAP when exact completeness matters.

---

### Layer 3 and Layer 4 Tools

#### Ping (ICMP Echo)

```text
ping 192.168.10.20                   # Windows: 4 echoes by default; Linux: continuous
ping -n 100 192.168.10.20            # Windows: 100 echoes
ping -c 100 -i 0.2 192.168.10.20     # Linux: 100 echoes at 200 ms intervals
ping -s 1472 -M do 192.168.10.20     # Linux: largest payload without fragmentation on 1500 MTU
ping -f -l 1472 192.168.10.20        # Windows: don't fragment, 1472-byte payload
```

For a 1500-byte MTU: 1500 − 20 (IP header) − 8 (ICMP header) = 1472 bytes of payload. If this size fails but a smaller size succeeds, a link along the path has a lower MTU.

| Result | Interpretation |
| --- | --- |
| Replies, consistent small RTT | Layer 3 path works |
| `Request timed out` | No reply: device down, firewall dropping ICMP, wrong address, VLAN or routing problem |
| `Destination host unreachable` | Local ARP failed or a router has no route |
| High RTT variation | Congestion, queuing, or CPU load on a device |
| Some losses | Check physical errors, congestion, or rate-limited ICMP |

**Caveat:** Many PLCs and field devices deprioritize ICMP, rate-limit it, or disable it. A failed ping does not prove the device is not working, and a successful ping does not prove its application is working. Always follow with a Layer 4 and application-level test.

**Output**

```text
PING 192.168.10.20 (192.168.10.20) 56(84) bytes of data.
64 bytes from 192.168.10.20: icmp_seq=1 ttl=64 time=0.612 ms
64 bytes from 192.168.10.20: icmp_seq=2 ttl=64 time=0.587 ms
64 bytes from 192.168.10.20: icmp_seq=3 ttl=64 time=38.201 ms
--- 192.168.10.20 ping statistics ---
100 packets transmitted, 98 received, 2% packet loss, time 19803ms
rtt min/avg/max/mdev = 0.541/1.903/38.201/5.114 ms
```

(Illustrative output. The 38 ms outlier and the 2% loss matter more than the 1.9 ms average for a cyclic I/O connection with a 16 ms update time.)

#### Traceroute

```text
traceroute 10.50.1.10          # Linux
tracert 10.50.1.10             # Windows
mtr -rwc 100 10.50.1.10        # Linux: combined traceroute and ping statistics per hop
```

Traceroute reveals the Layer 3 path through routers or firewalls. It sends probes with incrementing TTL values and records the ICMP Time Exceeded replies. Loss at one hop that does not continue to later hops is usually ICMP rate limiting on that router, not real loss.

#### Listening Ports and Connections

```text
ss -tulpn                      # Linux: listening TCP/UDP sockets with processes
ss -tn state established       # Linux: established TCP connections
netstat -ano                   # Windows: connections with owning process ID
netstat -an | findstr 502      # Windows: filter for Modbus TCP port
Get-NetTCPConnection -LocalPort 44818   # PowerShell
```

These commands show whether a local service (OPC UA server, SCADA driver, historian) is actually listening, how many sessions exist, and which sessions are stuck in states such as `SYN_SENT` (no response from the peer) or `CLOSE_WAIT` (the local application has not closed its side).

#### Port Reachability Tests

```text
nc -vz 192.168.10.20 502              # TCP connect test, Linux/macOS netcat
nc -vzu 192.168.10.20 161             # UDP probe (UDP results are not conclusive)
Test-NetConnection 192.168.10.20 -Port 44818     # PowerShell
curl -v http://192.168.10.20/         # HTTP interaction with a device web server
curl -vk https://192.168.10.20/       # HTTPS, skip certificate validation for a test
```

A successful TCP connect confirms the port is open and no firewall is blocking the path. It does not confirm the protocol is working correctly.

#### Common Industrial Port Numbers

| Protocol | Transport/Port | Notes |
| --- | --- | --- |
| Modbus TCP | TCP 502 |  |
| EtherNet/IP explicit messaging | TCP/UDP 44818 |  |
| EtherNet/IP implicit I/O | UDP 2222 |  |
| PROFINET | Layer 2 (EtherType 0x8892) for RT; UDP 34962-34964 for discovery-related and connection services | RT cyclic data does not use IP |
| OPC UA | TCP 4840 (default) | Configurable |
| S7 communication (ISO-on-TCP) | TCP 102 |  |
| MQTT | TCP 1883 / TLS 8883 |  |
| SNMP | UDP 161 (queries), UDP 162 (traps) |  |
| NTP | UDP 123 |  |
| PTP | UDP 319/320 or Layer 2 (EtherType 0x88F7) |  |
| DNP3 | TCP/UDP 20000 |  |
| IEC 60870-5-104 | TCP 2404 |  |
| BACnet/IP | UDP 47808 |  |
| HTTP / HTTPS | TCP 80 / 443 |  |
| SSH / Telnet | TCP 22 / 23 |  |
| Syslog | UDP 514 |  |

#### DNS Tools

```text
nslookup historian.plant.local
dig historian.plant.local +short
dig -x 10.20.1.15            # reverse lookup
```

Name resolution failures appear as intermittent connection delays (waiting on a DNS timeout) even though the target is reachable by IP. Prefer fixed IP addresses for control-level connections, and use DNS only where designed.

#### Routing and Interface Information

```text
ip addr show
ip route show
ip -s link show eth0          # per-interface byte, error, and drop counters
route print                   # Windows routing table
ipconfig /all                 # Windows interface and DHCP details
```

Confirm the interface's IP address, mask, and default gateway. Verify the subnet mask: a wrong mask can make a device unreachable in only some directions.

**Example: Subnet check.** A PLC at 192.168.10.20 with mask 255.255.255.0 (/24) and a device at 192.168.11.5. They are in different subnets (192.168.10.0/24 versus 192.168.11.0/24), so traffic requires a gateway. If the PLC has no gateway configured, the communication fails even though both are physically on the same switch.

---

### Packet Capture and Analysis

#### Capture Tools

| Tool | Description |
| --- | --- |
| **Wireshark** | GUI analyzer with industrial protocol dissectors (Modbus, EtherNet/IP and CIP, PROFINET, S7comm, OPC UA, DNP3, IEC 104, BACnet, MQTT, and others) |
| **tshark** | Command-line Wireshark for scripting and headless capture |
| **tcpdump** | Lightweight capture on Linux and embedded systems |
| **dumpcap** | Efficient capture engine used by Wireshark and tshark, suitable for long captures |
| **Npcap / libpcap** | Capture libraries on Windows and Unix |
| **Hardware analyzers** | Dedicated devices with line-rate timestamping |

Capture file formats are `pcap` (classic) and `pcapng` (supports multiple interfaces, comments, and metadata).

#### Capture Strategy

1. **Choose the capture point** that sees the conversation: at the server side, at the client side, or in the middle with a TAP. Capturing on both ends at once distinguishes drops in the network from drops in the device.
2. **Use capture filters** (applied while recording) to limit size. **Use display filters** (applied after) to analyze.
3. **Use ring buffers** for intermittent problems, and stop the capture when the fault occurs.
4. **Use a high-quality NIC** and avoid capturing on a busy laptop doing other work. A saturated capture machine drops packets and produces misleading evidence.
5. **Synchronize clocks** if comparing captures from several points.
6. **Record** the capture point, time, filters, and conditions.

#### Capture Filters (BPF Syntax)

```text
host 192.168.10.20                       # traffic to or from this host
host 192.168.10.20 and tcp port 502      # Modbus TCP to or from the host
net 192.168.10.0/24                      # a subnet
udp port 2222                            # EtherNet/IP implicit I/O
ether proto 0x8892                       # PROFINET real-time frames
ether proto 0x88cc                       # LLDP
ether proto 0x88f7                       # PTP over Layer 2
not broadcast and not multicast          # exclude broadcasts and multicasts
vlan 20                                  # a specific VLAN
```

#### Command-Line Capture Examples

```text
# Capture to a file, with a 100 MB x 10 file ring buffer (keeps the last 1 GB)
tcpdump -i eth0 -s 0 -w /tmp/cap.pcap -C 100 -W 10 'host 192.168.10.20'

# Same using dumpcap
dumpcap -i eth0 -b filesize:102400 -b files:10 -w /tmp/cap.pcapng -f "host 192.168.10.20"

# Read a file and print Modbus requests with field extraction
tshark -r cap.pcap -Y "mbtcp" -T fields -e frame.time_relative -e ip.src -e ip.dst \
       -e mbtcp.trans_id -e mbtcp.func_code -e mbtcp.reference_num
```

#### Wireshark Display Filters

| Purpose | Filter |
| --- | --- |
| Single host | `ip.addr == 192.168.10.20` |
| Modbus TCP | `mbtcp` or `tcp.port == 502` |
| Modbus exceptions | `mbtcp.func_code > 0x80` |
| EtherNet/IP and CIP | `enip` or `cip` |
| EtherNet/IP implicit I/O | `udp.port == 2222` |
| PROFINET real-time | `pn_rt` |
| PROFINET DCP discovery | `pn_dcp` |
| PROFINET alarms | `pn_io` and `pn_rt.frame_id` filters per alarm type |
| S7 communication | `s7comm` |
| OPC UA | `opcua` |
| TCP retransmissions | `tcp.analysis.retransmission` |
| TCP resets | `tcp.flags.reset == 1` |
| Zero window | `tcp.analysis.zero_window` |
| Any TCP analysis flag | `tcp.analysis.flags` |
| DNS errors | `dns.flags.rcode != 0` |
| ARP | `arp` |
| Duplicate IP warning | `arp.duplicate-address-detected` |
| Broadcast | `eth.dst == ff:ff:ff:ff:ff:ff` |
| Slow responses | `tcp.time_delta > 0.5` (needs "Calculate conversation timestamps" enabled) |
| Large frame gaps | `frame.time_delta_displayed > 0.1` |

#### Wireshark Features for Engineers

| Feature | Use |
| --- | --- |
| **Statistics → Conversations / Endpoints** | Find top talkers and unexpected devices |
| **Statistics → Protocol Hierarchy** | Understand traffic composition |
| **Statistics → I/O Graphs** | Plot packet rate, bytes, or custom filtered counts over time to find bursts and periodic events |
| **Statistics → Flow Graph** | Sequence diagram of a conversation |
| **Analyze → Expert Information** | Automatic list of retransmissions, resets, malformed frames |
| **Follow TCP Stream** | Reassemble a session's application data |
| **Time display formats** | Time since previous displayed frame is useful for measuring request/response gaps |
| **Name resolution** | Resolve OUIs to vendor names to identify devices |
| **Coloring rules and profiles** | Save a dedicated "Industrial" profile |

#### Interpreting TCP Behavior

| Observation | Meaning |
| --- | --- |
| `SYN` with no `SYN-ACK` | Destination unreachable, port filtered, or the device is not listening |
| `SYN` then `RST, ACK` | Port closed on the destination |
| Repeated retransmissions | Loss on the path or an unresponsive peer |
| Duplicate ACKs, then fast retransmit | Out-of-order delivery or loss |
| `TCP Zero Window` | The receiver cannot take more data, so the application is slow |
| `RST` mid-session | Application or firewall terminated the session abruptly |
| Long delay between a request and its response | Server-side processing delay (device CPU load or slow tag reads), not network delay |

A useful measurement is to subtract the TCP handshake round-trip time (network latency) from the request-to-response time (application latency). If the network portion is small and the application portion is large, the network is not the cause.

**Example: Round-trip decomposition.** The TCP handshake completes in 0.8 ms (network RTT). A Modbus read request is sent at $t=0$ and the response arrives at $t=412$ ms. Network RTT is about 0.8 ms, so roughly 411 ms is spent inside the server device, which is the part to investigate.

#### Interpreting Cyclic Real-Time Traffic

For cyclic protocols such as PROFINET RT and EtherNet/IP implicit I/O, the packet stream itself is the diagnostic:

1. Filter on the device's frames and plot the **inter-arrival time**: the time between consecutive frames from the same source.
2. Compare with the configured update interval (for example, 8 ms).
3. Look for gaps (missed cycles), bunching (delayed frames followed by a burst), and a growing tail.

For PROFINET, the frame carries a cycle counter, a data status byte, and a transfer status. A rise in missed cycles shows up as a jump in the cycle counter, which can be compared against the configured watchdog (for example 3 missed cycles).

```text
# Extract EtherNet/IP implicit I/O frame arrival times for one device
tshark -r cap.pcap -Y "udp.port==2222 && ip.src==192.168.10.20" \
       -T fields -e frame.time_epoch > times.txt
```

**Example: Python script to compute inter-arrival statistics**

```python
import statistics

with open("times.txt") as f:
    t = [float(line) for line in f if line.strip()]

deltas_ms = [(b - a) * 1000.0 for a, b in zip(t, t[1:])]
deltas_ms.sort()

def pct(p):
    idx = min(len(deltas_ms) - 1, int(p / 100.0 * len(deltas_ms)))
    return deltas_ms[idx]

print(f"frames          : {len(t)}")
print(f"mean interval   : {statistics.mean(deltas_ms):.3f} ms")
print(f"stdev (jitter)  : {statistics.pstdev(deltas_ms):.3f} ms")
print(f"p50 / p99 / p99.99 : {pct(50):.3f} / {pct(99):.3f} / {pct(99.99):.3f} ms")
print(f"max interval    : {deltas_ms[-1]:.3f} ms")
```

**Output**

```text
frames          : 125003
mean interval   : 8.000 ms
stdev (jitter)  : 0.412 ms
p50 / p99 / p99.99 : 7.998 / 9.104 / 17.935 ms
max interval    : 31.882 ms
```

(Illustrative output. For an 8 ms update interval with a 3-cycle watchdog of 24 ms, a 31.9 ms gap means the connection would have dropped. This kind of evidence ties network behavior directly to a PLC fault entry.)

#### Capture Accuracy Limits

- Timestamps come from the capture machine's NIC or operating system. Software timestamps can be off by tens to hundreds of microseconds, so use hardware timestamping (supported NICs or dedicated capture hardware) for microsecond-level work.
- Captures may lose packets if the capture host is overloaded or if the mirror port oversubscribes. Wireshark reports dropped packets for some capture libraries, and `tcpdump` prints a "dropped by kernel" count on exit.
- Checksum errors on locally captured outgoing frames are often false positives caused by NIC checksum offload.

---

### Performance and Load Testing

Active load tests generate traffic and can disturb production. Use them on a spare segment, in a maintenance window, or in a lab.

#### iperf3

```text
# Server side
iperf3 -s

# TCP throughput, 30 s
iperf3 -c 192.168.10.50 -t 30

# UDP at 10 Mb/s with small payloads to mimic cyclic traffic, report jitter and loss
iperf3 -c 192.168.10.50 -u -b 10M -l 200 -t 60

# Reverse direction
iperf3 -c 192.168.10.50 -R

# Parallel streams
iperf3 -c 192.168.10.50 -P 4
```

**Output**

```text
[ ID] Interval           Transfer     Bitrate         Jitter    Lost/Total Datagrams
[  5]   0.00-60.00  sec  71.5 MBytes  10.0 Mbits/sec  0.043 ms  3/45000 (0.0067%)
```

(Illustrative.) UDP tests report jitter and loss, which are more relevant to real-time traffic than TCP bulk throughput.

#### Latency and Jitter Measurements

| Method | Notes |
| --- | --- |
| `ping` at a high rate | Easy, but ICMP may be deprioritized by the target |
| `hping3` TCP/UDP probes | Application-port-level latency and custom packets (use carefully) |
| One-way delay measurement tools (for example, OWAMP/TWAMP) | Requires synchronized clocks for one-way measurements |
| Packet capture analysis | Passive measurement of the real traffic's inter-arrival times |
| PLC-side connection statistics | The device's own measured connection quality |

Jitter in RFC 3550 form is a smoothed estimate of the variation in packet transit time:

$$J_i=J_{i-1}+\frac{|D(i-1,i)|-J_{i-1}}{16}$$

where $D(i-1,i)$ is the difference in transit time between consecutive packets.

#### Throughput and Utilization Calculations

Link utilization from counters sampled at times $t_1$ and $t_2$:

$$U=\frac{(B_2-B_1)\times8}{(t_2-t_1)\times S}\times100\%$$

with $B$ the interface byte counter and $S$ the link speed in bits per second. Include both directions for full duplex links and evaluate each direction separately.

**Example: Utilization from SNMP counters.** Over a 300 s interval a 100 Mb/s port's input octet counter increases by 1,500,000,000 bytes: $U=\frac{1.5\times10^{9}\times8}{300\times10^{8}}\times100\%=40\%$. Five-minute averages hide bursts. Real-time traffic needs finer-grained measurements, because a link at 40% average can still have 100% utilization for tens of milliseconds.

For SNMP counters, handle counter wraparound. A 32-bit counter (`ifInOctets`) wraps at $2^{32}\approx4.29\times10^{9}$ bytes, which takes about 34 s at 1 Gb/s. Use the 64-bit `ifHCInOctets` counters for fast links.

---

### SNMP, Syslog, and Flow Monitoring

#### SNMP

**SNMP (Simple Network Management Protocol)** reads and writes management information stored in a hierarchical **MIB (Management Information Base)** of numbered **OIDs (object identifiers)**.

| Version | Security | Recommendation |
| --- | --- | --- |
| SNMPv1 | Community string in clear text | Avoid |
| SNMPv2c | Community string in clear text | Avoid on untrusted networks. Read-only and restricted by ACL if unavoidable |
| **SNMPv3** | Authentication (HMAC-SHA family) and encryption (AES) | Preferred |

Commonly used OIDs:

| OID | Object | Use |
| --- | --- | --- |
| 1.3.6.1.2.1.1.1.0 | sysDescr | Device description |
| 1.3.6.1.2.1.1.3.0 | sysUpTime | Detect unexpected reboots |
| 1.3.6.1.2.1.2.2.1.8 | ifOperStatus | Link up/down |
| 1.3.6.1.2.1.2.2.1.14 | ifInErrors | Receive errors |
| 1.3.6.1.2.1.2.2.1.19 | ifOutDiscards | Output drops |
| 1.3.6.1.2.1.31.1.1.1.6 | ifHCInOctets | 64-bit input counter |
| 1.3.6.1.2.1.31.1.1.1.10 | ifHCOutOctets | 64-bit output counter |
| 1.0.8802.1.1.2 | LLDP-MIB | Neighbor information |

```text
# SNMPv3 authenticated and encrypted query (net-snmp tools)
snmpget  -v3 -l authPriv -u monitor -a SHA -A 'AuthPassphrase' -x AES -X 'PrivPassphrase' \
         192.168.10.2 1.3.6.1.2.1.1.3.0

snmpwalk -v3 -l authPriv -u monitor -a SHA -A 'AuthPassphrase' -x AES -X 'PrivPassphrase' \
         192.168.10.2 1.3.6.1.2.1.2.2.1.14

# SNMPv2c walk (lab or isolated network only)
snmpwalk -v2c -c public 192.168.10.2 ifDescr
```

**Traps and informs** are device-initiated notifications (link down, cold start, authentication failure, ring break). **Polling** by a network management system (NMS) complements them.

Many PLCs and industrial switches expose diagnostics through SNMP. PROFINET devices that support the SNMP and LLDP-MIB profile offer topology and port data to monitoring tools.

#### Monitoring Platforms

| Platform Type | Examples | Function |
| --- | --- | --- |
| General NMS | Zabbix, PRTG, Nagios, LibreNMS, SolarWinds | SNMP polling, thresholds, graphs, alerts |
| Time-series stack | Telegraf with InfluxDB and Grafana, Prometheus with SNMP exporter | Custom dashboards and long retention |
| Industrial network monitors | Vendor tools and passive OT monitoring (for example, products from Siemens, Rockwell, Cisco, Claroty, Nozomi, Dragos, and others) | Protocol-aware asset discovery, anomaly detection |
| Engineering-system diagnostics | TIA Portal, Studio 5000, PRONETA, and similar | Fieldbus topology and device diagnostics |

#### Syslog

Syslog (UDP 514, or TCP/TLS variants) centralizes switch, firewall, and server logs. Time-synchronize all sources and forward to a central collector to correlate link flaps, configuration changes, authentication failures, and STP events with symptoms.

```text
# Typical syslog severities (0 highest)
0 Emergency   1 Alert   2 Critical   3 Error   4 Warning   5 Notice   6 Informational   7 Debug
```

#### NetFlow / IPFIX / sFlow

Flow protocols export per-conversation metadata (source/destination, ports, byte and packet counts) from switches and routers. They show who is talking to whom, in what volume, and which unexpected conversations appear, without capturing payloads. Flow data is valuable for baselining and for detecting unusual connections (for example, a PLC suddenly talking to the internet).

---

### Industrial Protocol-Specific Diagnostics

#### PROFINET

| Tool / Method | Use |
| --- | --- |
| **Engineering system online diagnostics** (for example TIA Portal) | Device status, diagnostic buffer, topology view, I/O module state |
| **PRONETA and similar free tools** | Topology scan, I/O test, device naming and IP assignment checks |
| **PROFINET DCP** (Discovery and Configuration Protocol) | Finds devices by MAC and shows name and IP, and sets them |
| **Wireshark** | Dissects `pn_dcp`, `pn_rt`, `pn_io`, and LLDP, including alarms |
| **SNMP and LLDP-MIB** | Port statistics, neighbors, and topology |
| **Diagnostic buffer in the controller** | Records connection loss, wrong module, watchdog expiry, and device name mismatches |

Frequent PROFINET faults and how to confirm them:

| Fault | Evidence |
| --- | --- |
| Wrong or duplicate device name | DCP identify shows two devices with the same name, or name mismatch in the controller |
| Device lost watchdog | Diagnostic buffer shows loss of cyclic data. Capture shows gaps in cyclic frames |
| IP conflict | Duplicate address ARP warnings |
| Wrong topology | LLDP neighbors differ from the configured topology |
| Device not reachable after replacement | Name not assigned or the neighbor information used for automatic naming is missing |

#### EtherNet/IP and CIP

| Tool / Method | Use |
| --- | --- |
| **Studio 5000 / RSLinx / vendor tools** | Connection status, module faults, RPI, connection timeouts, error codes |
| **Device web pages** | Network settings, counters, and diagnostic pages on many modules |
| **Wireshark `enip` and `cip` dissectors** | Forward Open requests and replies, implicit I/O (UDP 2222), explicit messages |
| **CIP Forward Open analysis** | Check the RPI, timeout multiplier, connection size, and error responses |
| **Switch IGMP snooping tables** | Multicast I/O membership issues |

Typical issues: a connection timeout (watchdog expired), IGMP snooping not configured correctly so multicast I/O flows to every port (or to none), duplicate IP, and RPI set faster than the network or device can support.

```text
# On the switch (command forms vary): verify IGMP snooping and querier
show ip igmp snooping groups
show ip igmp snooping querier
```

#### Modbus TCP and RTU

| Tool | Use |
| --- | --- |
| **Modbus master simulators** (for example, Modbus Poll, `mbpoll`, `modpoll`) | Read and write registers to confirm the device behaves correctly, independently of the PLC |
| **Modbus slave simulators** | Test a master without hardware |
| **Wireshark `mbtcp`** | Transaction IDs, function codes, exceptions |
| **Serial protocol analyzers** | For Modbus RTU on RS-485 |

```text
# Read 10 holding registers starting at address 0 from unit 1 via Modbus TCP
mbpoll -m tcp -a 1 -r 1 -c 10 -t 4 192.168.10.20

# Python example with pymodbus
python - <<'EOF'
from pymodbus.client import ModbusTcpClient
c = ModbusTcpClient("192.168.10.20", port=502, timeout=2)
c.connect()
rr = c.read_holding_registers(address=0, count=10, slave=1)   # parameter name may be `unit` or `device_id` in other versions
print(rr.registers if not rr.isError() else rr)
c.close()
EOF
```

Library APIs change between versions. Check the installed version's documentation.

Modbus exception codes: 01 illegal function, 02 illegal data address, 03 illegal data value, 04 slave device failure, 06 slave busy, 0A/0B gateway path unavailable / target failed to respond.

#### OPC UA

| Tool | Use |
| --- | --- |
| **UaExpert and similar OPC UA clients** | Browse the address space, read and write nodes, check subscriptions, and see status codes |
| **Wireshark `opcua`** | Secure channel setup and service calls (payloads encrypted when security mode is enabled) |
| **Certificate inspection (`openssl x509 -in cert.der -inform DER -noout -text`)** | Expired or untrusted certificates, a leading cause of connection failures |

Common failures: certificate not trusted, wrong security policy, endpoint URL mismatch, application URI mismatch, and clock offset beyond tolerance (which invalidates certificate validity periods and secure channel tokens).

#### Time Synchronization Checks

```text
chronyc tracking              # Linux: offset and status
ntpq -p                       # Linux: peer table
w32tm /query /status          # Windows
ptp4l log and `pmc -u -b 0 "GET TIME_STATUS_NP"`   # linuxptp
```

Time errors make log correlation unreliable and can break certificates and secure sessions.

---

### Wireless Diagnostics

| Tool | Use |
| --- | --- |
| **Wi-Fi analyzer / spectrum analyzer** | Channel utilization, interferers, signal level and noise floor |
| **Survey tools** | Coverage heat maps, SNR, roaming behavior |
| **Controller/AP dashboards** | Client RSSI, retry rate, data rate, roam events |
| **Packet capture in monitor mode** | 802.11 management and control frames (association, authentication, roaming) |
| **Cellular modem AT commands and RSRP/SINR readings** | Signal quality for LTE and 5G modems |

```text
iw dev wlan0 link
iw dev wlan0 station dump
```

Evaluate **retry rate**, **data rate**, **SNR**, and **roam time**. A weak signal, rising retries, and rate drops precede PLC connection timeouts.

---

### Security-Aware Diagnostics

Diagnostic tools can disturb or endanger industrial equipment, or expose information.

| Tool Type | Risk | Safer Practice |
| --- | --- | --- |
| Port scanners (`nmap`) | Fragile or older devices can crash, reboot, or fault their stack on scans | Obtain written approval, scan in a maintenance window, use low-rate, targeted scans (for example, `-T2`, specific ports), avoid scanning safety controllers, and test on a spare first |
| Packet generators and floods | Saturate links and devices | Restrict to a lab or isolated segment |
| Capture files | Contain credentials and process data | Store securely, limit retention, and sanitize before sharing |
| Cleartext management (Telnet, HTTP, SNMPv1/v2c) | Credentials exposed | Use SSH, HTTPS, SNMPv3, and a management VLAN |
| Default credentials on diagnostic tools | Unauthorized access | Change defaults and restrict access |
| Rogue laptops on the control network | Malware introduction | Use controlled maintenance devices, scanned before connection |

**Passive monitoring** (TAPs, SPAN with read-only analysis, and protocol-aware OT monitoring platforms) is preferred on live networks because it generates no traffic toward devices.

**Example: Careful nmap usage on a lab segment**

```text
# Host discovery only (ARP on local subnet), no port scan
nmap -sn -PR 192.168.10.0/24

# Targeted, slow check of two ports on one device
nmap -p 502,44818 -T2 --max-retries 1 192.168.10.20
```

Even these should follow the plant's change-control and authorization rules.

---

### Building a Diagnostic Toolkit

| Category | Recommended Items |
| --- | --- |
| **Hardware** | Rugged laptop with several NICs and USB Ethernet adapters, spare patch cables and M12 adapters, a cable tester and certifier, a passive network TAP, an RS-232/485 USB adapter, a multimeter and oscilloscope, a fiber inspection scope, and an optical power meter |
| **Software** | Wireshark and tshark, `iperf3`, net-snmp tools, `nmap` (restricted use), Modbus and OPC UA clients, vendor engineering software and diagnostic tools, terminal emulator (PuTTY, `minicom`), a TFTP/FTP server for firmware and configuration transfer, and a spectrum or Wi-Fi analyzer |
| **Documentation** | Network diagram, IP and VLAN plan, device inventory with MAC addresses, switch configuration backups, baseline captures, and a change log |
| **Access** | Documented credentials in a controlled vault, VPN or jump host for remote support, and a management VLAN reachable from the diagnostic laptop |

Keep diagnostic laptops hardened and virus-scanned, with the operating system patched, and update the toolkit according to the plant's policy.

---

### Worked Case Studies

#### Case 1: Intermittent I/O Device Dropouts

**Symptom:** A remote I/O station on a PROFINET line drops offline roughly every few hours for 1 to 2 seconds. The PLC logs "device failure; loss of cyclic data". The update time is 8 ms with a 3-cycle watchdog.

**Procedure and findings:**

1. Check the PLC diagnostic buffer and note the timestamps of the drops.
2. Check the switch port counters on the port facing the I/O station: CRC errors increment in steps that coincide with the drop times, and the link-down counter increments.
3. Inspect the cable: the patch cable runs beside a VFD motor cable for 15 m and has a damaged shield termination at the M12 connector.
4. Capture on a TAP between the switch and the device: the cyclic frames from the device show a gap of about 1.8 s at the fault time and the first frames after the gap carry data-status flags indicating a restart.
5. Replace the cable with a properly shielded industrial cable, separate it from the VFD cable, and fix the shield termination.
6. Monitor the port for 72 hours: CRC and link-down counters stay at zero and no further drops appear.

**Lesson:** The combination of PLC diagnostics, switch counters, and a TAP capture identified a physical-layer cause that the PLC alone would only show as "device lost".

#### Case 2: HMI Tags Update Slowly

**Symptom:** An HMI reads tags from a PLC over EtherNet/IP/S7/OPC UA, but updates arrive 2 to 4 seconds late.

**Procedure and findings:**

1. `ping` shows 0.5 ms with no loss, so the network path looks healthy.
2. A capture at the HMI shows the TCP handshake RTT of 0.6 ms, but request-to-response delays of 1.5 to 3.5 s.
3. The response delay is inside the PLC or the server application, not the network. The PLC's communication load is high because several clients are requesting large tag lists at fast rates.
4. Reduce the number of polled tags, group them into larger blocks, increase the scan times of low-priority screens, and use subscriptions with deadbands where OPC UA is available.
5. Request-to-response times fall below 100 ms.

**Lesson:** Separating network latency from application latency avoids wasting time on the wrong layer.

#### Case 3: Entire Cell Becomes Unresponsive

**Symptom:** Devices in one cell go offline simultaneously, the switch's CPU is high, and its lights show constant activity.

**Procedure and findings:**

1. The switch counters show a broadcast rate in the hundreds of thousands of packets per second.
2. The MAC address table shows the same MAC addresses moving between two ports repeatedly.
3. Spanning tree topology change counters are increasing rapidly.
4. A technician had connected an unmanaged switch with a patch cable between two ports of the same managed switch, creating a loop, and the device did not run spanning tree.
5. Remove the loop cable, enable BPDU guard and loop protection on edge ports, and document the change.

**Lesson:** Layer 2 loops produce a recognizable counter and MAC-table signature. Prevent them with edge-port protections.

#### Case 4: Duplicate IP Address

**Symptom:** A PLC loses communication with its HMI every few minutes. Connections re-establish automatically, and the pattern is irregular.

**Procedure and findings:**

1. Wireshark's expert information flags a duplicate IP address and `arp -a` shows the IP resolving to two different MAC addresses over time.
2. The OUI of the second MAC belongs to a laptop vendor, not a plant device.
3. A maintenance laptop was configured with the HMI's static address.
4. Remove the laptop from the network and implement DHCP reservations plus port-security or 802.1X for maintenance ports.

---

### Common Symptoms and Tool Selection

| Symptom | First Tools | Next Tools |
| --- | --- | --- |
| Device not reachable | Link LEDs, `ping`, ARP table, switch MAC table | Cable tester, port counters, packet capture, VLAN check |
| Intermittent dropouts | Switch error counters, diagnostic buffer, logs | TAP capture with cyclic timing analysis, cable and EMI inspection |
| Slow response | `ping` statistics, capture with request/response timing | Device CPU and load, tag-list optimization, QoS review |
| High network utilization | SNMP counters, NetFlow, Wireshark conversations | Identify top talkers, check broadcast/multicast, storms |
| Cannot connect to a service | Port test (`nc`, `Test-NetConnection`), `ss`/`netstat` | Firewall and ACL review, capture of SYN/RST |
| Duplicate IP or MAC | ARP table, expert info, DHCP logs | Switch MAC table to find the port, port security |
| Discovery fails | `pn_dcp`/LLDP captures, multicast/VLAN checks | Switch configuration for the discovery protocol |
| Multicast I/O issues | IGMP snooping tables, capture of group membership | Querier configuration, VLAN design |
| Wireless dropouts | Signal, SNR, retry rate, roam events | Spectrum analysis, survey, channel and power plan |
| Time mismatch | `chronyc`, `ntpq`, `w32tm`, PTP status | Source and hierarchy correction |

---

### Documentation and Reporting

A good diagnostic record includes:

1. Date, time, and affected systems.
2. Symptom and business impact.
3. Capture points, filters, tools, and versions used.
4. Evidence: counter values, screenshots, capture file names, and log excerpts, each with timestamps.
5. Root cause and the reasoning that supports it.
6. Corrective action, including who performed it and the verification result.
7. Preventive measures, such as monitoring thresholds, configuration standards, and training.
8. Baseline updates so the next incident has a better reference.

---

**Key Points**

- Diagnose layer by layer, starting with link and physical conditions, then Layer 2 (VLAN, MAC, STP), Layer 3 (IP, ARP, routes), Layer 4 (ports, TCP behavior), and finally the application protocol.
- Switch port counters, SNMP, LLDP, and logs are low-impact, high-value sources for continuous monitoring and first-line diagnosis.
- Packet capture (Wireshark, `tshark`, `tcpdump`) through a TAP or SPAN port provides objective evidence. A TAP gives the most complete copy.
- Compare TCP handshake RTT with request/response time to separate network delay from device (application) delay.
- For cyclic protocols, analyze frame inter-arrival time against the configured update interval and watchdog, using percentiles and maxima rather than averages.
- Use active tools (`nmap`, `iperf3`, floods) only with approval, on isolated segments or in maintenance windows, because industrial devices can be fragile.
- Maintain a baseline of captures, counters, and topology so abnormal behavior can be recognized quickly.
- Protect diagnostic data and tools: use secure protocols (SSH, HTTPS, SNMPv3), controlled laptops, and secure storage of captures.

**Conclusion**

Effective network diagnostics combines a disciplined method with the right tool at each layer. Physical testers and port counters catch most faults, ARP, MAC, and routing views explain addressing and path problems, packet captures reveal protocol and timing behavior, and SNMP, syslog, and flow data provide continuous visibility. In industrial settings, the additional constraints of fragile devices, cyclic real-time traffic, and production impact make passive observation, careful authorization, and baselining as important as technical skill. Engineers who build a standard toolkit, practice on a lab network, and document every investigation resolve faults faster and prevent repeat incidents.

**Related Topics**

- Wireshark industrial protocol dissectors and custom display filters
- Passive network TAP selection and placement
- SNMP MIBs, traps, and OT network monitoring platforms
- Passive OT asset discovery and anomaly detection
- PROFINET, EtherNet/IP, and OPC UA protocol diagnostics in depth
- Spanning tree, RSTP, MRP, and ring redundancy troubleshooting
- IGMP snooping and multicast troubleshooting
- Quality of Service (QoS) verification and queue statistics
- Industrial cabling standards, certification, and EMC best practices
- Wireless site surveys and spectrum analysis
- Time synchronization verification (NTP and PTP)
- Network baselining, capacity planning, and log correlation
- Network segmentation, firewall rule validation, and IEC 62443 zones and conduits

**Next Steps**

- Build a lab with a managed switch, two PLCs or simulators, and an HMI. Capture a baseline with Wireshark, record port counters, and then inject controlled faults (unplug cables, create a duplicate IP, enable a loop on a test VLAN) to practice recognizing each signature.
- Configure SNMPv3 monitoring and syslog collection for a set of switches, with dashboards for errors, utilization, and link state, and alert thresholds based on the baseline.
- Write a script that extracts inter-arrival times for a cyclic I/O stream from a capture and reports percentiles and gaps compared with the configured watchdog.
- Draft a standard operating procedure for connecting diagnostic equipment to the production network, covering authorization, TAP and SPAN use, approved tools, data handling, and rollback.