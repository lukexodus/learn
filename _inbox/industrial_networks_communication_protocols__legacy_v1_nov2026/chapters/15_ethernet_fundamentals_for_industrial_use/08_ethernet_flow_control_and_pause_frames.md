## Ethernet Flow Control and Pause Frames

### Overview

**Ethernet flow control** is a set of mechanisms that let a receiving station tell its link partner to temporarily stop or slow transmission, so that the receiver's buffers do not overflow and frames are not dropped. It addresses the case where a sender can produce traffic faster than the receiver, or an egress port, can absorb it.

The principal mechanisms are:

| Mechanism | Standard | Scope | Applies To |
| --- | --- | --- | --- |
| **IEEE 802.3x PAUSE** | IEEE 802.3 Annex 31B (MAC Control) | Whole link, all traffic | Full-duplex point-to-point links |
| **Asymmetric PAUSE** | IEEE 802.3 Annex 28B (negotiation) | Whole link, one direction only | Full-duplex links, negotiated |
| **Priority-based Flow Control (PFC)** | IEEE 802.1Qbb | Per priority class (up to 8) | Full-duplex links, data-center and converged designs |
| **Half-duplex back pressure** | Vendor practice (not standardized) | Whole segment | Legacy half-duplex links |
| **Credit-based and higher-layer flow control** | TCP windowing, application protocols | End to end | All networks |

In industrial networks, flow control interacts directly with determinism. A PAUSE frame stops every frame on the link, including high-priority real-time control frames, so many industrial designs disable link-level PAUSE on ports that carry cyclic I/O traffic. Understanding when it helps and when it harms is a core part of switch configuration.

**Key Points**

- IEEE 802.3x flow control operates **only on full-duplex links**. Half-duplex links use CSMA/CD, and collisions already act as a form of back pressure.
- PAUSE is a **hop-by-hop** mechanism between two directly connected devices. A PAUSE frame is never forwarded by a bridge.
- PAUSE prevents buffer-overflow loss at the cost of **head-of-line blocking**: traffic unrelated to the congestion is halted too.
- PFC (802.1Qbb) pauses individual priority classes and is a refinement of the same idea.

### Why Flow Control Exists

A frame is dropped whenever it arrives at a buffer that is full. Common congestion situations are:

- **Speed mismatch:** a 1 Gb/s sender feeding a 100 Mb/s receiver or egress port.
- **Many-to-one fan-in (oversubscription):** several ports sending to one uplink or one server port.
- **Microbursts:** short bursts exceeding the line rate of the egress port even though average utilization is low.
- **Slow receiver:** a host or embedded device whose CPU or DMA cannot drain the receive ring fast enough.

```mermaid
flowchart LR
    S1["Sender A, 1 Gb/s"] --> SW["Switch, shared egress buffer"]
    S2["Sender B, 1 Gb/s"] --> SW
    SW -->|"egress 100 Mb/s"| R["Receiver"]
    SW -.->|"buffer fills: drop frames, or send PAUSE upstream"| S1
    SW -.-> S2
```

Without flow control, the switch drops the excess, and recovery depends on higher layers (TCP retransmission or application timeouts). In a UDP-based or Layer 2 real-time industrial protocol, a dropped frame may be simply lost, which can trigger a watchdog timeout in the I/O device. With flow control, the switch signals the sender to pause, so frames are delayed rather than lost, though the delay itself may violate a latency bound.

### IEEE 802.3x PAUSE

#### MAC Control Sublayer

PAUSE is implemented in the optional **MAC Control sublayer** (IEEE 802.3 Clause 31), which sits between the MAC client and the MAC. MAC Control frames are identified by the EtherType `0x8808` and carry an opcode. PAUSE is opcode `0x0001`. Other MAC Control opcodes exist, such as `0x0101` for the PFC frame defined by 802.1Qbb.

#### PAUSE Frame Format

| Field | Size | Value |
| --- | --- | --- |
| Preamble and SFD | 8 bytes | Standard |
| Destination address | 6 bytes | `01:80:C2:00:00:01` (reserved multicast; a bridge does not forward it) |
| Source address | 6 bytes | Sender's unicast MAC |
| EtherType (Length/Type) | 2 bytes | `0x8808` (MAC Control) |
| MAC Control opcode | 2 bytes | `0x0001` (PAUSE) |
| `pause_time` | 2 bytes | 0 to 65535, in units of pause quanta |
| Padding | 42 bytes | Zeros, to reach the 64-byte minimum frame |
| FCS | 4 bytes | CRC-32 |

The total frame is the minimum 64 bytes. The frame is never VLAN-tagged by a compliant sender. The destination address is in the range of addresses that 802.1D and 802.1Q bridges are required not to relay, which is why PAUSE affects only one link.

A **pause quantum** is 512 bit times, the time needed to transmit 512 bits at the link rate:

$$t_{\text{quantum}} = \frac{512}{R}$$

where $R$ is the link rate in bits per second. The maximum duration requested by a single PAUSE frame is

$$T_{\text{pause,max}} = 65535 \times \frac{512}{R}$$

**Example**

| Link Rate | Pause Quantum | Maximum Single Pause |
| --- | --- | --- |
| 10 Mb/s | 51.2 µs | 3.36 s |
| 100 Mb/s | 5.12 µs | 335.5 ms |
| 1 Gb/s | 512 ns | 33.6 ms |
| 10 Gb/s | 51.2 ns | 3.36 ms |

Because the quantum scales with link speed, the same `pause_time` value represents a shorter absolute time on faster links.

#### Pause Behavior

1. The **receiver** detects that its receive buffer has crossed a high-water mark and sends a PAUSE frame with a nonzero `pause_time`.
2. The **transmitter** MAC Control sublayer receives the frame, and it stops starting new data frames for the requested duration. A frame already in transmission is allowed to complete.
3. If the receiver sends another PAUSE frame before the timer expires, the new value **replaces** the running timer.
4. A PAUSE frame with `pause_time = 0` **cancels** an active pause immediately (an "XON" function), allowing the transmitter to resume.
5. When the timer expires, the transmitter resumes.

PAUSE frames themselves, and other MAC Control frames, are not subject to a pause, so a station can always signal.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: Data frames at line rate
    Note over R: Rx buffer above high-water mark
    R->>S: PAUSE (pause_time = N quanta)
    Note over S: Stops starting new data frames
    Note over R: Buffer drains
    R->>S: PAUSE (pause_time = 0), optional early resume
    S->>R: Data frames resume
```

#### Headroom Calculation

PAUSE does not stop traffic instantly. After a receiver decides to send PAUSE, additional bytes keep arriving until the sender reacts. The receiver must reserve enough buffer **headroom** above the high-water mark to absorb this in-flight data. The main contributors are:

- The time to finish transmitting any PAUSE frame already queued at the receiver ahead of the new PAUSE, including a maximum-size frame in progress.
- The propagation delay of the cable in both directions, since the PAUSE travels to the sender and the data already on the wire continues to arrive.
- The response time of the sender's MAC Control sublayer, defined in the standard in pause quanta, and a maximum-size frame that the sender may have already started.

An approximate headroom estimate is

$$H \approx R \times \left( 2 t_{\text{prop}} + t_{\text{resp}} \right) + 2 L_{\max}$$

where $t_{\text{prop}}$ is the one-way propagation delay, $t_{\text{resp}}$ is the combined interface response time, and $L_{\max}$ is the maximum frame size in bits (one maximum-size frame in progress at the sender, and one at the receiver). This is a simplified engineering estimate. [Inference] Vendor implementations include additional margins, and the exact buffer thresholds are device-specific.

**Example**

For a 1 Gb/s link over 100 m of copper (about $5 \times 10^{-7}$ s one way) with 1518-byte frames (about 12,144 bits), and assuming a 1 µs response allowance:

$$H \approx 10^{9} \times (2 \times 5\times 10^{-7} + 10^{-6}) + 2 \times 12{,}144 = 2000 + 24{,}288 \approx 26{,}288\ \text{bits} \approx 3.3\ \text{KB}$$

The dominant term is the maximum-size frame allowance, and longer links (for example 10 km of fiber at roughly 50 µs one way) need much more headroom: about 100 µs of round trip at 1 Gb/s is 100,000 bits, or about 12.5 KB, in addition to the frame terms.

### Negotiating PAUSE Capability

Pause support is advertised during auto-negotiation (IEEE 802.3 Clause 28 for twisted pair, Clause 37 for 1000BASE-X fiber). Auto-negotiation is the procedure in which two directly connected link partners exchange abilities, such as speed, duplex, and flow control, and resolve to the highest common mode.

Two bits in the technology ability field are used:

| Bit | Name | Meaning |
| --- | --- | --- |
| PAUSE | Pause capable | The device supports the PAUSE operation |
| ASM_DIR | Asymmetric direction | The device supports asymmetric PAUSE, meaning pause in one direction only |

Typical combinations of the local advertisement:

| Local PAUSE | Local ASM_DIR | Interpretation |
| --- | --- | --- |
| 0 | 0 | No flow control |
| 1 | 0 | Symmetric: send and receive PAUSE |
| 0 | 1 | Asymmetric: send PAUSE only (does not honor received PAUSE) |
| 1 | 1 | Symmetric, or asymmetric toward the local device (honor received PAUSE only, do not send), depending on the partner |

#### Resolution Table

The negotiated result depends on both ends and follows the resolution table in IEEE 802.3 Annex 28B. The commonly published outcome is summarized below. [Unverified] Confirm each entry against the current edition of the standard.

| Local PAUSE / ASM_DIR | Partner PAUSE / ASM_DIR | Local Transmits PAUSE | Local Honors Received PAUSE |
| --- | --- | --- | --- |
| 0 / 0 | any | No | No |
| 1 / 0 | 1 / 0 | Yes | Yes |
| 1 / 0 | 1 / 1 | Yes | Yes |
| 1 / 0 | 0 / x | No | No |
| 0 / 1 | 1 / 1 | Yes | No |
| 0 / 1 | other | No | No |
| 1 / 1 | 1 / x | Yes | Yes |
| 1 / 1 | 0 / 1 | No | Yes |
| 1 / 1 | 0 / 0 | No | No |

Fixed (non-negotiated) configurations are possible, and then the administrator must set both ends consistently. A link where one end is forced and the other negotiates risks a mismatch, in which one side sends PAUSE frames that the other ignores, producing silent drops.

### Where PAUSE Helps and Where It Hurts

#### Benefits

- Reduces frame loss from short microbursts and speed mismatches, notably with non-TCP traffic that cannot back off by itself.
- Protects slow receivers, such as embedded devices with a limited CPU or small receive buffers, during large transfers (firmware downloads, file uploads, camera streams).
- Simple, standardized, and supported by most Ethernet silicon.

#### Drawbacks

| Problem | Explanation |
| --- | --- |
| **Head-of-line (HOL) blocking** | PAUSE stops all traffic on the link, including unrelated flows and high-priority real-time frames |
| **Congestion spreading** | A paused upstream port fills its own buffers, and then it pauses its upstream neighbors, which spreads congestion across the network (sometimes called a congestion tree or PAUSE storm) |
| **Latency and jitter** | Frames wait out the pause, so latency bounds required by deterministic protocols can be violated |
| **Deadlock risk** | In topologies with loops or cyclic buffer dependencies, mutual pausing can stall the network. [Inference] This risk is mainly discussed for lossless fabrics using PFC, but the same principle applies |
| **Interaction with TCP** | Flow control can hide congestion from TCP's own congestion control, and it may reduce fairness among flows |
| **Misbehaving endpoints** | A faulty NIC or device that continuously transmits PAUSE frames can effectively freeze its neighbor |

#### Guidance for Industrial Networks

| Port or Traffic Type | Recommendation |
| --- | --- |
| Ports carrying PROFINET RT/IRT, EtherCAT, POWERLINK, SERCOS III, or other cyclic real-time traffic | Disable PAUSE. Rely on QoS prioritization, scheduling, and bandwidth planning instead |
| TSN-enabled ports (IEEE 802.1Qbv, 802.1Qbu) | Disable 802.3x PAUSE, because it conflicts with time-aware scheduling |
| Uplinks between switches in a ring or redundant topology (RSTP, MRP, HSR, PRP) | Typically disabled, because PAUSE spreads congestion around the ring and can interfere with recovery behavior |
| Ports to bulk-transfer servers, engineering workstations, or video recorders on an isolated VLAN or switch | Optionally enabled to protect against microbursts |
| Ports to slow embedded devices that drop frames when flooded | Case by case, with vendor guidance. Enabling PAUSE on only that access port, in the switch-to-device direction, is a common compromise |
| Ports where one end cannot support auto-negotiation | Set both ends explicitly and identically |

Behavior and defaults differ by vendor and firmware, so check the device manuals, because some switches enable receive-side PAUSE by default.

### Priority-Based Flow Control (IEEE 802.1Qbb)

**PFC** extends PAUSE so that each of the eight IEEE 802.1p priority classes can be paused independently. It was developed for converged data-center networks that need a lossless class (such as storage traffic) alongside best-effort classes, and it is a component of the Data Center Bridging (DCB) standards.

| Feature | 802.3x PAUSE | 802.1Qbb PFC |
| --- | --- | --- |
| Granularity | Entire link | Per priority (8 classes) |
| MAC Control opcode | `0x0001` | `0x0101` |
| Destination address | `01:80:C2:00:00:01` | `01:80:C2:00:00:01` |
| Timer fields | One `pause_time` | A priority-enable vector and eight `time[n]` fields |
| Typical environment | General Ethernet | Data center, converged networks |
| Industrial usage | Occasional | Rare, mostly at server and aggregation layers |

The PFC frame contains a 16-bit **priority enable vector** (the low eight bits indicate which of the classes `time[0]` to `time[7]` are valid) followed by eight 16-bit timers. A PFC frame pauses only the selected classes, and other classes continue to flow.

PFC works best when:

- Only one or two priorities are treated as lossless, and all other traffic remains lossy.
- Buffer headroom is configured per priority and per port.
- Watchdog mechanisms detect and clear PFC storms and deadlocks.

[Inference] In an industrial environment, PFC may be considered for converged IT/OT backbones that carry storage or high-volume data traffic next to control traffic. It is usually not needed on the cell and field levels, where TSN scheduling and strict-priority queueing serve the same purpose.

### Half-Duplex Back Pressure

On half-duplex links, some switches implement **back pressure**: when the switch's buffer fills, it forces a collision, or sends a jam signal, or occupies the carrier on the port. The sender interprets this as a collision and backs off using CSMA/CD's exponential backoff. This method is not part of the standard flow control definition. It affects the whole segment, and it can cause late collisions or excessive collision counts. Because modern industrial networks use full-duplex switched links, back pressure matters only for legacy half-duplex devices.

### Interaction with QoS and TSN

Link-level PAUSE is blind to priority, so it conflicts with traffic-class mechanisms.

- **Strict-priority and weighted queueing** (IEEE 802.1p, 802.1Q) separate traffic into classes at the egress port. When the egress queue for the lowest class fills, the best practice is to drop low-priority frames and protect high-priority frames. PAUSE, however, would stop all classes on the upstream link.
- **Time-aware shaping (IEEE 802.1Qbv)** opens and closes queue gates on a fixed schedule. A PAUSE frame arriving at a port can interrupt the planned transmission window and break the schedule. Standards-conformant TSN designs therefore avoid 802.3x PAUSE.
- **Frame preemption (IEEE 802.1Qbu and 802.3br)** lets express frames interrupt preemptable frames. It addresses blocking by large frames, not buffer overflow.
- **Credit-Based Shaper (IEEE 802.1Qav)** bounds bursts for audio/video classes, reducing the need for link-level pause.

The latency impact of a PAUSE event is bounded below by the requested pause time. For example, a PAUSE frame with `pause_time = 0xFFFF` on a 100 Mb/s link can stall the link for up to 335.5 ms, a duration that exceeds typical industrial cycle times (1 ms to a few tens of ms) by a large factor.

### Flow Control Above Layer 2

| Layer | Mechanism | Notes |
| --- | --- | --- |
| Layer 2 | 802.3x PAUSE, PFC | Hop by hop, no knowledge of flows |
| Layer 3 | ICMP Source Quench (deprecated) | Obsolete, and it is not used in practice |
| Layer 4 (TCP) | Sliding receive window, congestion window (slow start, congestion avoidance) | End to end, adapts to loss and delay |
| Layer 4 (UDP) | None | The application must provide pacing |
| Application | Protocol-specific (for example EtherNet/IP and CIP connection parameters, Modbus TCP request-response, OPC UA subscription publishing intervals) | Controls the data rate at the producer |

Using the right layer for the job is important. TCP's own mechanisms usually handle bulk data transfers best, and cyclic control protocols avoid congestion by design through fixed update rates, reserved bandwidth, and prioritization.

### Configuration and Diagnostics

#### Linux

```bash
# Show pause (flow control) parameters of the NIC
ethtool -a eth0

# Enable negotiated flow control, accepting and sending PAUSE
sudo ethtool -A eth0 autoneg on rx on tx on

# Disable flow control in both directions (typical for real-time ports)
sudo ethtool -A eth0 autoneg off rx off tx off

# Counters: look for pause-related statistics (names vary by driver)
ethtool -S eth0 | grep -i pause
```

Representative output from `ethtool -a`:

```plaintext
Pause parameters for eth0:
Autonegotiate:  on
RX:             on
TX:             on
RX negotiated:  on
TX negotiated:  on
```

`RX` means the host honors received PAUSE frames, and `TX` means the host generates them. The driver may reject some combinations, and available fields depend on the NIC.

#### Windows

Flow control is exposed as an advanced adapter property, usually named **Flow Control**, with values such as Disabled, Rx Enabled, Tx Enabled, and Rx & Tx Enabled.

```plaintext
Get-NetAdapterAdvancedProperty -Name "Ethernet" -DisplayName "Flow Control"
Set-NetAdapterAdvancedProperty -Name "Ethernet" -DisplayName "Flow Control" -DisplayValue "Disabled"
```

The property name and allowed values differ by driver.

#### Cisco IOS

Syntax and output vary by platform and software release.

```plaintext
! Honor received PAUSE frames (desired / on / off). Most Catalyst switches cannot send PAUSE.
interface GigabitEthernet1/0/10
 flowcontrol receive off

! Show flow control status per port
show flowcontrol interface GigabitEthernet1/0/10

! Look for pause counters
show interfaces GigabitEthernet1/0/10 | include pause
```

Typical `show flowcontrol` output:

```plaintext
Port       Send FlowControl  Receive FlowControl  RxPause TxPause
           admin    oper     admin    oper
---------  -------- -------- -------- -------- ------- -------
Gi1/0/10   Unsupp.  Unsupp.  off      off      0       0
```

Some platforms show `Unsupp.` for the send direction because they do not originate PAUSE frames, so they respond to PAUSE but never send it. [Unverified] Support differs by model, so refer to the product documentation.

#### Wireshark and tshark

```plaintext
# Display filters
eth.type == 0x8808                  # all MAC Control frames
macc.opcode == 0x0001               # 802.3x PAUSE
macc.opcode == 0x0101               # PFC
eth.dst == 01:80:c2:00:00:01        # PAUSE destination address

# Capture filter (BPF)
ether proto 0x8808
```

```bash
# Count PAUSE frames in a capture, and show their source MAC addresses and pause times
tshark -r plant.pcapng -Y "macc.opcode == 0x0001" -T fields -e frame.time_relative -e eth.src -e macc.pause_time
```

A capture on a mirror (SPAN) port may not show PAUSE frames, since many switches do not mirror MAC Control frames, so a TAP or a capture directly on the host NIC is more reliable. Some NIC drivers also consume PAUSE frames before they reach the capture software.

#### Python: Building and Parsing a PAUSE Frame

**Example**

```python
import struct

PAUSE_DST = bytes.fromhex("0180C2000001")
ETHERTYPE_MAC_CONTROL = 0x8808
OPCODE_PAUSE = 0x0001
MIN_FRAME_NO_FCS = 60   # 64 bytes minus the 4-byte FCS (added by the NIC)


def build_pause(src_mac: str, pause_quanta: int) -> bytes:
    """Return a PAUSE frame without preamble and FCS (NIC adds them)."""
    if not 0 <= pause_quanta <= 0xFFFF:
        raise ValueError("pause_quanta must be 0..65535")
    src = bytes.fromhex(src_mac.replace(":", "").replace("-", ""))
    header = PAUSE_DST + src + struct.pack("!H", ETHERTYPE_MAC_CONTROL)
    payload = struct.pack("!HH", OPCODE_PAUSE, pause_quanta)
    frame = header + payload
    return frame.ljust(MIN_FRAME_NO_FCS, b"\x00")


def parse_pause(frame: bytes, link_rate_bps: float):
    dst, src = frame[0:6], frame[6:12]
    ethertype, opcode, quanta = struct.unpack("!HHH", frame[12:18])
    if ethertype != ETHERTYPE_MAC_CONTROL or opcode != OPCODE_PAUSE:
        return None
    duration_s = quanta * 512 / link_rate_bps
    return {
        "src": src.hex(":"),
        "dst": dst.hex(":"),
        "quanta": quanta,
        "duration_ms": duration_s * 1000,
        "is_resume": quanta == 0,
    }


frame = build_pause("00:11:22:33:44:55", 0xFFFF)
print(len(frame), "bytes before FCS")
for rate, name in ((100e6, "100M"), (1e9, "1G"), (10e9, "10G")):
    print(name, parse_pause(frame, rate))
```

**Output**

```plaintext
60 bytes before FCS
100M {'src': '00:11:22:33:44:55', 'dst': '01:80:c2:00:00:01', 'quanta': 65535, 'duration_ms': 335.5392, 'is_resume': False}
1G {'src': '00:11:22:33:44:55', 'dst': '01:80:c2:00:00:01', 'quanta': 65535, 'duration_ms': 33.55392, 'is_resume': False}
10G {'src': '00:11:22:33:44:55', 'dst': '01:80:c2:00:00:01', 'quanta': 65535, 'duration_ms': 3.355392, 'is_resume': False}
```

The build function only constructs the byte string. Transmitting it requires a raw socket with administrator privileges, and many NICs and drivers filter or intercept PAUSE frames in hardware, so do not rely on user-space injection to test flow control behavior on a production network.

### Troubleshooting

```mermaid
flowchart TD
    A["Symptom: throughput collapses, latency spikes, or I/O timeouts"] --> B["Check PAUSE counters on both ends of suspect links"]
    B --> C{"PAUSE frames being sent or received?"}
    C -->|No| D["Investigate other causes: duplex, errors, congestion, QoS, loops"]
    C -->|Yes| E{"One device sending constant PAUSE?"}
    E -->|Yes| F["Suspect a faulty or overloaded endpoint: check its CPU, NIC, firmware, and cabling"]
    E -->|No| G{"Pause propagates upstream across several switches?"}
    G -->|Yes| H["Congestion spreading: find the bottleneck port, disable PAUSE on trunks, apply QoS and rate limits"]
    G -->|No| I["Local microburst or speed mismatch: size buffers, change topology, or limit PAUSE to that access port"]
```

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| Whole segment becomes slow when one device is busy | A slow device sends PAUSE, and the switch honors it, which halts traffic to the device (and with congestion spreading, to others) | Disable PAUSE toward that device, fix the device load, or isolate it |
| Real-time I/O devices lose connection intermittently | PAUSE frames stalling a link beyond the watchdog time | Disable 802.3x flow control on ports carrying cyclic traffic, and verify with a capture |
| Frames dropped, but no PAUSE seen | Flow control disabled, or mismatch (one end sends PAUSE, the other ignores it) | Compare negotiated pause settings at both ends, and check drop counters |
| PAUSE frames sent continuously by a NIC | Faulty NIC, driver bug, or an overloaded host | Update the firmware and driver, replace the NIC, check host CPU and PCIe |
| PAUSE counters increment on an uplink | Egress congestion or oversubscription downstream | Apply QoS, add bandwidth, reduce fan-in, enable rate limiting |
| Flow control shows "off" after link up | Negotiation resolved without pause, or the peer does not advertise it | Check advertised abilities on both sides, or set both ends explicitly |
| Cannot see PAUSE frames in a mirror capture | SPAN session does not copy MAC Control frames | Capture on the host NIC or with a hardware TAP |
| Ring recovery slower than expected | PAUSE frames delaying topology change or protocol frames | Disable PAUSE on ring ports, and verify the redundancy protocol's frame handling |

### Best Practices for Industrial Networks

- Treat 802.3x PAUSE as **off by default** on every port that carries real-time or cyclic traffic, and enable it only after identifying a specific congestion problem it solves.
- Prefer **QoS design** (strict-priority queues for control traffic, rate limiting for bulk traffic, adequate buffers) over link-level flow control.
- Use **TSN mechanisms** (802.1Qbv, 802.1Qbu, 802.1Qav) for bounded latency in converged networks, and disable 802.3x PAUSE on those ports.
- Avoid enabling PAUSE on **inter-switch trunks and ring links**, so congestion does not spread through the network.
- Where flow control is used, apply it on **edge ports** toward specific endpoints, in the direction that the endpoint needs, and verify the negotiation outcome at both ends.
- Keep **both ends consistent**. Document each link's flow control setting, particularly where auto-negotiation is disabled.
- Reduce the need for flow control at the source: limit **oversubscription ratios**, avoid speed steps with bursty sources (such as cameras) next to control traffic, and segment bulk traffic using VLANs or separate switches.
- **Monitor PAUSE counters** (sent and received per port) as part of baseline network health. A sudden rise indicates congestion or a misbehaving device.
- Test **headroom and buffer behavior** on aggregation switches with representative traffic, since datasheets rarely give enough information on per-port buffer allocation.
- Update **NIC drivers and device firmware**. Several PAUSE-related faults trace back to known driver bugs.
- When capturing traffic, verify that the capture method **actually shows** MAC Control frames, and use a TAP when exact visibility is needed.

**Conclusion**

Ethernet flow control lets a receiver ask its link partner to stop sending temporarily, preventing buffer overflow and frame loss. IEEE 802.3x PAUSE does this through a MAC Control frame sent to the reserved address `01:80:C2:00:00:01`, with a `pause_time` expressed in 512-bit-time quanta, and it applies to full-duplex point-to-point links with its capability negotiated through the PAUSE and ASM_DIR bits. Its main weakness is that it halts all traffic on the link, so it causes head-of-line blocking, congestion spreading, and latency or jitter that deterministic industrial protocols cannot tolerate. For this reason, industrial designs normally disable link-level PAUSE on real-time and TSN ports, and they rely on QoS, scheduling, bandwidth planning, and, where needed, per-priority flow control (802.1Qbb) in converged backbones. Used selectively on edge ports for slow or bursty endpoints, and monitored through counters and captures, flow control remains a useful tool, as long as its effect on latency is understood.

**Related Topics**

- MAC Control sublayer (IEEE 802.3 Clause 31) and MAC Control frame types
- Auto-negotiation resolution of PAUSE and ASM_DIR (Annex 28B)
- Priority-based Flow Control (IEEE 802.1Qbb) and Data Center Bridging
- Quality of Service: IEEE 802.1p priorities, queueing, and scheduling
- Time-Sensitive Networking: 802.1Qbv, 802.1Qbu, 802.3br, and 802.1Qav
- Switch buffer architectures and microburst analysis
- Oversubscription and bandwidth planning in industrial networks
- Storm control and broadcast, multicast, and unknown-unicast rate limiting
- Redundancy protocols (RSTP, MRP, PRP, HSR) and their link-speed and flow-control interactions
- Network TAPs, SPAN limitations, and traffic capture methods
- TCP congestion control and application-level pacing in industrial protocols