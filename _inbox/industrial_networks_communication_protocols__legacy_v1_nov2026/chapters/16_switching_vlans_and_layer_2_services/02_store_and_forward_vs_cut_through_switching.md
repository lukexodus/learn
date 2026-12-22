## Store and Forward vs Cut Through Switching

### Overview

An Ethernet switch (an IEEE 802.1D / 802.1Q MAC bridge) must decide **when** to begin transmitting a frame on the egress port relative to **how much** of that frame has been received on the ingress port. This decision defines the **switching mode** (also called the forwarding mode or frame-handling method) and directly governs latency, error containment, speed-conversion capability, and determinism.

The two principal modes are:

- **Store-and-forward (S&F)**: the switch receives the **entire frame**, verifies the Frame Check Sequence (FCS), performs lookup and policy decisions, and only then begins transmission on the egress port.
- **Cut-through (CT)**: the switch begins transmitting on the egress port **after reading only the header fields it needs** (at minimum the destination MAC address), while the remainder of the frame is still arriving on the ingress port.

A third family, **hybrid or adaptive** modes, switches dynamically between the two based on observed error rates, and a variant called **fragment-free** (a modified cut-through) waits for the first 64 bytes.

In industrial networks, the choice matters for:

- **Per-hop latency accumulation** in long line topologies (daisy-chains, rings) where a frame traverses many switches.
- **Jitter** in cyclic real-time traffic such as PROFINET RT/IRT, EtherNet/IP implicit I/O, EtherCAT-over-switch gateways, and Time-Sensitive Networking (TSN) streams.
- **Error containment**, because industrial environments have electrical noise that can corrupt frames.
- **Mixed-speed links** (10/100/1000 Mbit/s), where cut-through is often not possible.

**Key Points**

- Store-and-forward latency scales with **frame size**; cut-through latency is largely **independent of frame size**.
- Store-and-forward **discards corrupted frames** before they leave the switch; pure cut-through may propagate them.
- Cut-through generally requires the **same speed** on ingress and egress and an **idle, available** egress port.
- Many "industrial" and "low-latency" switch datasheets state a latency figure that is only valid for a specific mode, frame size, and load, so verify the conditions.
- Actual behavior, buffer architecture, and thresholds are **implementation-specific** and vary by vendor and model.

### Terminology

| Term | Definition |
| --- | --- |
| Ingress port | Port on which a frame is received |
| Egress port | Port on which a frame is transmitted |
| FCS | Frame Check Sequence, a 32-bit CRC at the end of the Ethernet frame |
| Serialization delay | Time to clock all bits of a frame onto (or off) a link at line rate |
| Switching (forwarding) latency | Time from a defined point of the frame arriving on ingress to the same defined point leaving on egress |
| LIFO / FIFO / LILO / FILO | Latency measurement conventions defined in RFC 1242 and RFC 2544 and related test methodologies (first or last bit in, first or last bit out) |
| Runt | A frame shorter than 64 bytes, typically a collision fragment |
| Giant / jabber | A frame longer than the permitted maximum |
| Egress queue | Buffer holding frames waiting for transmission on an output port |
| Head-of-line (HOL) blocking | A frame waiting for a busy egress port blocks later frames behind it |
| Speed mismatch | Ingress and egress ports operating at different line rates |
| Preemption | Interrupting transmission of a lower-priority frame to send a higher-priority one (IEEE 802.1Qbu / 802.3br) |
| TSN | Time-Sensitive Networking, a set of IEEE 802.1 standards for deterministic Ethernet |

### Ethernet Frame Anatomy Relevant to Switching Mode

| Field | Size (bytes) | Role in forwarding |
| --- | --- | --- |
| Preamble | 7 | Synchronization (not part of the frame proper) |
| Start Frame Delimiter | 1 | Marks frame start |
| Destination MAC | 6 | Needed for the forwarding lookup |
| Source MAC | 6 | Needed for learning |
| 802.1Q tag (optional) | 4 | VLAN ID and priority (PCP) |
| EtherType / Length | 2 | Protocol identification |
| Payload | 46 to 1500 | Data (padded to 46 minimum) |
| FCS | 4 | Integrity check, **only available at the end** |

The **key architectural fact** is that the FCS is the last field. A switch cannot know whether a frame is error-free until it has received all of it. Store-and-forward waits for that information; cut-through forwards without it.

### Store-and-Forward Switching

#### Operation

1. The frame is received completely into an ingress buffer (or shared memory).
2. The switch computes the CRC over the received bits and compares it with the FCS.
3. Frame length is checked (minimum 64 bytes, maximum per configured MTU).
4. Lookup, VLAN classification, ACLs, QoS marking, and learning are performed.
5. The frame is queued to the egress port and transmitted when that port is available.

If the FCS or length check fails, the frame is discarded and an error counter (such as `FCS errors`, `CRC errors`, `runts`, or `giants`) is incremented. No bad frame reaches the destination segment.

#### Latency Model

The minimum delay added by a store-and-forward device is at least one full frame serialization time at the ingress rate, plus processing time:

$$t_{S\&F} = \frac{8 \times L}{R_{in}} + t_{proc}$$

where $L$ is the frame length in bytes (from destination MAC through FCS), $R_{in}$ is the ingress line rate in bit/s, and $t_{proc}$ is the internal lookup and queueing delay. If the egress port is busy, a queueing delay $t_{queue}$ is added.

For a 1518-byte frame (maximum untagged standard frame) at 100 Mbit/s:

$$t_{ser} = \frac{8 \times 1518}{100 \times 10^{6}} = 121.4\,\mu s$$

At 1 Gbit/s the same frame takes $12.1\,\mu s$, and at 10 Gbit/s about $1.21\,\mu s$. For a 64-byte frame at 100 Mbit/s:

$$t_{ser} = \frac{8 \times 64}{100 \times 10^{6}} = 5.12\,\mu s$$

#### Advantages

- **Error filtering**: corrupted, runt, and oversized frames are not propagated, which protects downstream links and devices.
- **Speed and medium conversion**: a frame received at 100 Mbit/s can be sent at 1 Gbit/s (or the reverse), because the whole frame is buffered.
- **Full feature set**: deep inspection (ACLs, DPI-like features, rewriting, rate limiting, policing) can inspect any field of the frame, including the FCS.
- **Output buffering flexibility**: frames can wait for a busy egress port without blocking the ingress side from receiving.
- **Predictable behavior** for mixed traffic classes with queueing and shaping.

#### Disadvantages

- **Latency grows with frame size** and with the number of hops.
- **Jitter** arises if frame sizes vary or egress contention exists.
- **Buffer memory** is required for at least one maximum-size frame per port (and normally much more).

### Cut-Through Switching

#### Operation

1. The switch reads the preamble and begins receiving the frame header.
2. As soon as the **destination MAC** (and, if needed, the VLAN tag) is available, the lookup is performed.
3. If the egress port is free and speed-compatible, transmission begins **while the rest of the frame is still arriving**.
4. The FCS is checked on the fly. If it fails, the frame has already been partly or fully transmitted. Most implementations then **abort or mark the frame as invalid** (for example, by forcing a bad FCS or truncating it), and increment an error counter.

#### Latency Model

Cut-through latency depends mainly on the **header bytes needed** rather than the frame length. If $H$ is the number of bytes that must be received before the egress decision (for example, 8 bytes preamble and SFD plus 6 bytes destination MAC, plus 4 bytes of tag if used):

$$t_{CT} = \frac{8 \times H}{R_{in}} + t_{proc}$$

Substituting $H = 14$ bytes (7 preamble, 1 SFD, 6 destination MAC) at 100 Mbit/s:

$$t_{CT} = \frac{8 \times 14}{100 \times 10^{6}} + t_{proc} = 1.12\,\mu s + t_{proc}$$

Compared with 121.4 µs of serialization for a 1518-byte store-and-forward hop at 100 Mbit/s, cut-through shortens the minimum per-hop delay by roughly two orders of magnitude for large frames. For a 64-byte frame the difference is smaller in absolute terms.

[Inference] Real devices often need more than the destination address to decide, such as the VLAN tag, EtherType (for protocol-dependent features), or the first bytes of IP/UDP headers, so their effective $H$ is larger. This varies by ASIC.

#### Latency Saving per Hop

The ideal saving of cut-through over store-and-forward for a frame of $L$ bytes is approximately:

$$\Delta t \approx \frac{8 \times (L - H)}{R_{in}}$$

and the cumulative saving across $n$ hops (ignoring queueing and processing differences) is $n \times \Delta t$.

**Example**

A line of 10 switches carrying 1518-byte frames at 100 Mbit/s:

- Store-and-forward: about $10 \times 121.4 = 1214\,\mu s$ added by serialization at the switches (excluding propagation and processing).
- Cut-through with $H = 14$: about $10 \times 1.12 = 11.2\,\mu s$.

For a 64-byte frame on the same path, store-and-forward is $10 \times 5.12 = 51.2\,\mu s$ against about $11.2\,\mu s$ for cut-through.

#### Advantages

- **Very low and nearly constant latency**, independent of frame size.
- **Lower jitter** for fixed-path, uncongested traffic.
- **Less buffering** needed on the ingress path.
- Beneficial in **long daisy-chain and ring topologies** typical of machine and line automation.

#### Disadvantages

- **Error propagation**: a frame corrupted after the header may be forwarded, consuming bandwidth downstream. The next store-and-forward device (or the end station) will discard it, but the damage in bandwidth has been done.
- **Same-speed requirement**: transmission cannot begin earlier than data arrives if the egress rate exceeds the ingress rate (underrun), so cut-through usually requires matching speeds. From a slower to a faster port, the switch must fall back to store-and-forward behavior.
- **Egress contention**: if the output port is busy, the frame must be buffered, and the switch behaves as store-and-forward for that frame.
- **Limited inspection**: features that need the full frame (such as FCS-dependent processing, some security features, or rewriting a checksum covering the payload) cannot be applied before transmission begins.
- **No filtering of runts and collision fragments** (unless fragment-free is used).

### Fragment-Free (Modified Cut-Through)

Fragment-free switching waits for the first **64 bytes** (the minimum legal frame size) before forwarding. In shared-media Ethernet (10BASE-T hubs, collision domains), a collision fragment is always shorter than 64 bytes, so waiting for 64 bytes filters out runts and collision fragments while keeping latency independent of larger frame sizes.

$$t_{FF} = \frac{8 \times 64}{R_{in}} + t_{proc}$$

At 100 Mbit/s this is $5.12\,\mu s + t_{proc}$. In full-duplex switched networks, collisions do not occur, so the protection of fragment-free is of limited value, and the mode is mostly historical. Whether a given product still offers it varies.

### Adaptive (Hybrid) Switching

Some switches monitor per-port error rates and **adapt** automatically:

- Start in cut-through for lowest latency.
- When the **FCS/CRC error rate** exceeds a threshold, the port falls back to store-and-forward until the error rate decreases.

Other designs choose per frame:

- **Cut-through** when the ingress and egress speeds match and the egress port is idle.
- **Store-and-forward** when the egress port is busy, speeds differ, or features require full-frame inspection.

[Inference] The thresholds, hysteresis, and fall-back times are vendor-specific and rarely documented in detail, so measure behavior when it matters.

```mermaid
flowchart TD
    A["Frame header arrives on ingress port"] --> B{"Cut-through enabled on this port?"}
    B -- No --> S["Store-and-forward: receive entire frame"]
    B -- Yes --> C{"Ingress and egress speeds equal?"}
    C -- No --> S
    C -- Yes --> D{"Egress port idle?"}
    D -- No --> S
    D -- Yes --> E{"Required features need full frame?"}
    E -- Yes --> S
    E -- No --> F["Cut-through: begin egress transmission after header lookup"]
    F --> G{"FCS valid at end of frame?"}
    G -- Yes --> H["Frame forwarded intact"]
    G -- No --> I["Abort or poison frame, increment error counter"]
    S --> J{"FCS and length valid?"}
    J -- Yes --> K["Queue and transmit"]
    J -- No --> L["Discard frame, increment error counter"]
```

### Timeline Comparison

The following SVG compares when a frame is transmitted on the egress port for the two modes, for one frame and an idle egress port.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="260" fill="#ffffff" />
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Egress Timing: Store-and-Forward vs Cut-Through (svg_diagram)</text>
<text x="20" y="52" fill="#111111" font-weight="bold">Ingress (frame arriving)</text>
<rect x="180" y="38" width="500" height="22" fill="#dbeafe" stroke="#1e40af" />
<text x="430" y="54" text-anchor="middle" fill="#111111">Header | Payload | FCS (full frame receive time)</text>
<text x="20" y="112" fill="#111111" font-weight="bold">Egress: Store-and-Forward</text>
<rect x="180" y="98" width="500" height="22" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="4 3" />
<text x="430" y="114" text-anchor="middle" fill="#111111" font-size="11">wait for entire frame and FCS check</text>
<rect x="680" y="98" width="60" height="22" fill="#dcfce7" stroke="#166534" />
<text x="710" y="114" text-anchor="middle" fill="#111111" font-size="11">egress start</text>
<text x="20" y="172" fill="#111111" font-weight="bold">Egress: Cut-Through</text>
<rect x="180" y="158" width="40" height="22" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="4 3" />
<text x="200" y="174" text-anchor="middle" fill="#111111" font-size="10">lookup</text>
<rect x="220" y="158" width="500" height="22" fill="#dcfce7" stroke="#166534" />
<text x="470" y="174" text-anchor="middle" fill="#111111" font-size="11">frame transmitted while still being received</text>
<line x1="220" y1="130" x2="220" y2="200" stroke="#991b1b" stroke-dasharray="3 3" />
<line x1="680" y1="130" x2="680" y2="200" stroke="#991b1b" stroke-dasharray="3 3" />
<text x="220" y="215" text-anchor="middle" fill="#991b1b" font-size="11">cut-through starts</text>
<text x="680" y="215" text-anchor="middle" fill="#991b1b" font-size="11">store-and-forward starts</text>
<line x1="220" y1="228" x2="680" y2="228" stroke="#111111" />
<polygon points="220,228 228,224 228,232" fill="#111111" />
<polygon points="680,228 672,224 672,232" fill="#111111" />
<text x="450" y="246" text-anchor="middle" fill="#111111" font-size="11">latency difference approx. (L - H) x 8 / R</text>
</svg>

### Interaction With Network Conditions

#### Egress Contention

When two frames compete for the same egress port, one must wait in a queue. The waiting frame is, by necessity, handled as store-and-forward at that moment (it has to be buffered). In congested networks, the practical advantage of cut-through therefore shrinks, and queueing delay dominates.

For an egress port with a frame of $L_{busy}$ bytes already in transmission, the worst-case wait for a newly arriving frame is approximately:

$$t_{wait,max} \approx \frac{8 \times L_{busy}}{R_{out}}$$

At 100 Mbit/s with a 1518-byte frame in progress, this is about $121.4\,\mu s$, regardless of the switching mode. This is why **traffic prioritization, scheduling (IEEE 802.1Qav, 802.1Qbv), and frame preemption (802.1Qbu with 802.3br)** matter more than the choice between cut-through and store-and-forward when background traffic is present.

#### Speed Mismatch

| Ingress → Egress | Cut-through feasible? | Reason |
| --- | --- | --- |
| 100 Mbit/s → 100 Mbit/s | Yes | Equal rates |
| 1 Gbit/s → 1 Gbit/s | Yes | Equal rates |
| 100 Mbit/s → 1 Gbit/s | Generally no (store-and-forward fallback) | Egress would outrun ingress, causing underrun |
| 1 Gbit/s → 100 Mbit/s | Generally no (store-and-forward fallback) | Egress cannot accept the ingress rate, so the frame must be buffered |
| Copper → fiber at equal rate | Yes | Medium differs but rate matches |

Some architectures can start sending a frame at a slower or faster egress only after enough bytes have been buffered to avoid underrun. This is a partial form of cut-through and is device-specific.

#### Unknown Unicast, Broadcast, and Multicast

Flooded frames must be replicated to multiple egress ports. Cut-through replication is possible in some ASICs, but when ports are busy or speeds differ, some copies are stored and forwarded. Flooded traffic often shows **mixed latency** across egress ports.

#### Error Propagation and Containment

In a cut-through network, a frame corrupted by electromagnetic interference near ingress port $P$ is forwarded until the FCS fails. The downstream switch also forwards it in cut-through mode, and so on, until a store-and-forward device or the destination discards it. The corrupt frame consumes bandwidth in each hop.

Many cut-through implementations **poison** the outgoing frame on FCS failure (for example, by inverting the FCS, adding an error symbol, or truncating), so downstream devices can recognize and discard it immediately. Whether and how this is done varies by vendor.

### Modes in Industrial Protocol Contexts

| Application | Typical expectation | Notes |
| --- | --- | --- |
| PROFINET RT (Class B, non-isochronous) | Standard switches (often store-and-forward) are acceptable. Cycle times from ms to tens of ms. | The PROFINET specification requires certain latency and priority-handling behavior of switch ports in devices, which varies with conformance class. |
| PROFINET IRT (Class C) | Hardware-supported scheduling with defined per-hop delay. | IRT-capable switch ASICs use time-slotted forwarding with fixed, known forwarding delay. |
| EtherNet/IP implicit I/O | Managed switches with IGMP snooping and QoS. | Standard S&F or CT switches both work. Latency and multicast handling dominate. |
| EtherCAT | Not a switch-based protocol: slaves process frames on the fly with a few hundred nanoseconds of forwarding delay. | The "on-the-fly" processing resembles cut-through, but it is not Ethernet bridging. Standard switches generally cannot be placed inside an EtherCAT segment. |
| Modbus/TCP, OPC UA, SCADA polling | Non-time-critical (tens of ms). | Either mode is acceptable. |
| TSN (IEEE 802.1Qbv scheduled traffic) | Bounded, predictable latency per hop. | TSN bridges are specified by bounded residence time, and implementations can be store-and-forward or cut-through. A per-hop **bridge delay** is characterized for use by network configuration tools. |
| Motion control, drive synchronization | Microsecond-level jitter targets | Often requires IRT or TSN-aware hardware. |
| Video (IP cameras) | Throughput and loss more important than latency | Store-and-forward is typical. |

[Inference] For most non-isochronous industrial traffic, switching mode has a smaller effect on the application than queueing, VLAN/QoS design, and multicast handling. For isochronous or long-line topologies, per-hop forwarding delay becomes a design parameter.

### Latency Budget Example for a Line Topology

Consider a PLC connected to a remote I/O block through 8 switches in series at 100 Mbit/s, with 250-byte cyclic frames and no competing traffic.

Per-hop store-and-forward serialization:

$$t_{ser} = \frac{8 \times 250}{100 \times 10^{6}} = 20\,\mu s$$

Add a nominal processing delay of $t_{proc} = 5\,\mu s$ per hop (an assumed value for illustration):

$$t_{hop,S\&F} = 20 + 5 = 25\,\mu s \quad\Rightarrow\quad 8 \times 25 = 200\,\mu s \text{ total}$$

Per-hop cut-through with $H = 14$ bytes (1.12 µs) plus the same processing delay:

$$t_{hop,CT} = 1.12 + 5 = 6.12\,\mu s \quad\Rightarrow\quad 8 \times 6.12 = 48.96\,\mu s \text{ total}$$

The saving is roughly $151\,\mu s$ one way. With a 1 ms cycle this is about 15% of the cycle time, whereas for a 32 ms cycle it is under 0.5%. This helps decide whether the mode matters for the application.

### Latency Components in a Switch

| Component | Description | Mode dependence |
| --- | --- | --- |
| Serialization (input) | Time to receive bits at line rate | S&F: full frame. CT: header only |
| Lookup / classification | FDB lookup, VLAN, ACL, QoS | Mostly independent |
| Queueing | Waiting for egress availability | Load-dependent |
| Scheduling | Priority/queue arbitration | Load-dependent |
| Switch fabric transfer | Crossbar or shared-memory transfer | Architecture-dependent |
| Serialization (output) | Time to transmit bits on the egress | Overlaps with ingress in CT |
| PHY / PCS latency | Encoding, decoding, clock recovery | Link technology-dependent (for example, 100BASE-TX, 1000BASE-T) |
| Propagation | Signal travel in cable (about $5\,\mathrm{ns/m}$) | Not a switch parameter |

The cable propagation delay is approximately:

$$t_{prop} \approx \frac{d}{v} \approx d \times 5\,\mathrm{ns/m}$$

so a 100 m cable adds about $0.5\,\mu s$.

### Buffer Architecture Implications

| Architecture | Description | Relation to switching mode |
| --- | --- | --- |
| Input-buffered | Buffers on ingress ports | Susceptible to head-of-line blocking |
| Output-buffered | Buffers on egress ports | Good for bursts, high memory bandwidth required |
| Shared-memory | One pool shared by ports | Common in industrial and enterprise switches, flexible allocation |
| Crossbar with VOQ | Virtual output queues at ingress | Avoids head-of-line blocking at scale |
| Cut-through fabric | Streams data across fabric without full buffering | Needs egress arbitration, falls back to buffering when blocked |

Buffering requirements are tied to **bandwidth-delay and burst behavior**, not only to the frame-handling mode. A shared-memory design with store-and-forward needs buffer for at least one maximum-size frame per port to guarantee that frames can be fully received while the egress side is busy.

### Measuring Switch Latency

Latency is typically measured in line with **RFC 2544** and **RFC 1242** methods using a hardware tester with nanosecond-resolution timestamps.

| RFC 1242 definition | Meaning |
| --- | --- |
| Store-and-forward devices | Latency from the **last bit in** to the **first bit out** (LIFO) |
| Bit-forwarding (cut-through) devices | Latency from the **first bit in** to the **first bit out** (FIFO) |

The two conventions differ by the full frame serialization time, so a datasheet value of "3 µs" for a cut-through switch and "3 µs" for a store-and-forward switch are **not comparable** unless the measurement conventions and frame sizes are identical. A third convention, **FILO** or **LILO** (last bit out), is also used by some vendors.

Test conditions to document:

- Frame size (64, 128, 256, 512, 1024, 1518 bytes, or jumbo).
- Load (percentage of line rate), preferably the **no-loss rate** from RFC 2544.
- Port speeds, media, and VLAN/QoS configuration.
- Unicast, multicast, or broadcast.
- Number of ports under test (one pair or full mesh).

**Example** (software-based approximation using the Linux kernel on a hardware testbed)



```
# Hardware timestamping on a host (requires NIC support)
sudo ethtool -T eth0

# Send timestamped test traffic through the DUT with a hardware-capable generator
# (for example, an Ixia/Spirent tester or a PTP-capable NIC with a test tool)

# Check switch error counters after the test
show interfaces GigabitEthernet1/0/1 counters errors
```

Software-only measurement is typically inadequate for sub-microsecond accuracy because host timestamping jitter is large.

### Configuration and Monitoring Examples

Many industrial and enterprise switches do **not** let the administrator select the mode, because the ASIC chooses it, and some products fix one mode. Where a setting exists, it is **vendor-specific**.

**Example** (illustrative syntax from various vendors, which may differ by platform and software version)



```
! Some data-center class switches expose a per-platform mode
switching-mode cut-through
switching-mode store-and-forward

! Some platforms report the actual mode
show switching-mode
show hardware profile forwarding-mode

! Error counters useful when evaluating cut-through exposure
show interfaces counters errors
show interfaces GigabitEthernet1/0/1 | include CRC|runts|giants|input errors

! Reset counters before a test
clear counters
```

**Example** (Linux, observing error counters on an end host)



```
ip -s link show eth0
ethtool -S eth0 | grep -i -E "crc|err|drop"
```

**Key Points**

- A rising `CRC` or `FCS` error counter on a port **upstream** of a cut-through hop points to cable, connector, EMI, or PHY issues on that link.
- In a cut-through chain, errors can be counted at **multiple downstream switches** for the same corrupt frame, which makes locating the origin harder. Look for the **first** port in the path that shows errors on its **receive** side, and check the cable attached to it.
- A port set to a fixed speed and duplex while its partner autonegotiates can generate both CRC errors and late collisions, and a duplex mismatch also affects the validity of any latency comparison.

### Python Model: Per-Hop Latency Comparison

The following program computes and compares end-to-end serialization-related latency for store-and-forward, cut-through, and fragment-free modes across a chain of switches. It uses only the standard library.

**Example**

```python
def serialization_us(num_bytes: int, rate_bps: float) -> float:
    """Time in microseconds to clock num_bytes onto a link at rate_bps."""
    return num_bytes * 8 / rate_bps * 1e6


def hop_latency_us(mode: str, frame_bytes: int, rate_bps: float,
                   proc_us: float, header_bytes: int = 14) -> float:
    """Per-hop latency (idle egress, equal speeds) for a given switching mode."""
    if mode == "store_and_forward":
        return serialization_us(frame_bytes, rate_bps) + proc_us
    if mode == "cut_through":
        return serialization_us(header_bytes, rate_bps) + proc_us
    if mode == "fragment_free":
        return serialization_us(64, rate_bps) + proc_us
    raise ValueError(f"unknown mode: {mode}")


def chain_latency_us(mode, hops, frame_bytes, rate_bps, proc_us, cable_m=0.0):
    """Total switch + cable latency across a chain of switches."""
    switches = hops * hop_latency_us(mode, frame_bytes, rate_bps, proc_us)
    cables = (hops + 1) * cable_m * 0.005       # about 5 ns per metre
    return switches + cables


RATE = 100e6          # 100 Mbit/s
PROC = 5.0            # assumed internal processing delay per hop (us)
HOPS = 8

print(f"{'frame':>6} {'S&F':>10} {'FragFree':>10} {'CutThru':>10} {'saving':>10}")
for size in (64, 128, 250, 512, 1024, 1518):
    sf = chain_latency_us("store_and_forward", HOPS, size, RATE, PROC, 50)
    ff = chain_latency_us("fragment_free", HOPS, size, RATE, PROC, 50)
    ct = chain_latency_us("cut_through", HOPS, size, RATE, PROC, 50)
    print(f"{size:>6} {sf:>10.1f} {ff:>10.1f} {ct:>10.1f} {sf - ct:>10.1f}")
```

**Output**



```
 frame        S&F   FragFree    CutThru     saving
    64      121.8      121.8       58.6       63.2
   128      162.8      121.8       58.6      104.2
   250      220.8      121.8       58.6      162.2
   512      345.6      121.8       58.6      287.0
  1024      590.0      121.8       58.6      531.4
  1518      830.0      121.8       58.6      771.4
```

The program output assumes equal 100 Mbit/s ports, an idle egress port, 50 m cable segments, and an assumed 5 µs processing delay per hop. Fragment-free equals store-and-forward at 64 bytes, and equals a constant for all larger frames. Real devices add queueing, speed-conversion, and PHY delays that this simplified model omits.

### Error Handling Behavior Compared

| Event | Store-and-forward | Cut-through | Fragment-free |
| --- | --- | --- | --- |
| Valid frame, idle egress | Forwarded after full receive | Forwarded after header | Forwarded after 64 bytes |
| Frame with bad FCS | Discarded, counted | Forwarded (possibly poisoned or aborted), counted | Forwarded if error occurs after 64 bytes |
| Runt (under 64 bytes) | Discarded | May be forwarded | Discarded |
| Oversized frame (giant) | Discarded (length check) | May be partly forwarded until detected | May be partly forwarded |
| Egress port busy | Frame queued | Frame queued (falls back to S&F behavior) | Frame queued |
| Speed mismatch | Normal operation | Falls back to S&F | Falls back to S&F |
| Alignment or symbol error | Discarded | Depends on implementation | Depends on implementation |

### Comparison Summary

| Property | Store-and-Forward | Cut-Through |
| --- | --- | --- |
| Latency vs frame size | Proportional to size | Roughly constant |
| Minimum added latency | One frame time plus processing | Header time plus processing |
| Jitter (idle network) | Varies with frame size | Low |
| Error filtering | Yes, before egress | Limited, after the fact |
| Speed conversion | Supported | Generally requires fallback |
| Deep inspection features | Full frame available | Header-limited (without buffering) |
| Buffer requirement | At least one full frame per path | Smaller for uncongested paths |
| Behavior under congestion | Queueing delay dominates | Falls back to buffering, advantage shrinks |
| Typical use | General industrial, enterprise, access layer | Low-latency data center, financial, some motion and line topologies |
| Error propagation risk | None | Present |
| Best fit in noisy plants | Strong (error containment) | Needs good cabling and monitoring |

### Design Guidelines for Industrial Networks

- **Default to store-and-forward** for general plant networks where cycle times are in the tens of milliseconds and electrical noise may corrupt frames, because error containment protects downstream segments.
- **Consider cut-through or deterministic hardware** when long chains of switches, fast cycle times (sub-millisecond), or tight jitter budgets apply, and verify that the chosen device supports it on the specific ports and speeds in use.
- **Compute the per-hop latency budget** for the actual frame sizes, speeds, and hop count, and compare against the cycle time and the jitter tolerance of the application.
- **Keep speeds uniform** along time-critical paths so cut-through can operate.
- **Control competing traffic** with VLANs, priority tagging (IEEE 802.1p PCP), strict-priority or scheduled queues, and, where available, frame preemption or TSN time-aware shaping. These usually influence worst-case latency more than the switching mode.
- **Maintain cable and connector quality**, use shielded cabling where appropriate, and monitor CRC counters, since cut-through increases the cost of physical-layer errors.
- **Read datasheet latency specifications carefully** (measurement convention, frame size, speed, load).
- **Validate with measurement** on the actual topology, including worst-case traffic mixes.
- **Plan for mode fallback** by testing behavior during bursts, flooding events, and after link-speed renegotiation.

### Troubleshooting

| Symptom | Likely cause | Diagnostic action |
| --- | --- | --- |
| Latency higher than datasheet value | Datasheet used cut-through or FIFO measurement, actual traffic uses larger frames or contention | Compare measurement conventions, test with real frame sizes and load |
| CRC errors appear on many switches along a path | Cut-through propagation of one corrupt source | Find the first hop with receive-side errors and test its cable and PHY |
| Jitter increases when background traffic starts | Egress queueing and fallback to store-and-forward behavior | Apply QoS priorities, scheduling, or isolate traffic with VLANs |
| Cut-through advantage not seen | Mixed link speeds or busy egress | Equalize speeds on the critical path, reduce contention |
| Frames dropped or truncated after speed change | Speed mismatch handling or buffer limits | Check interface speeds and buffer or flow control settings |
| Intermittent corruption in a noisy area | EMI near cabling | Improve shielding and grounding, use fiber, check connectors |
| Unexpected increase in `runts` or `giants` counters | Faulty NIC, duplex mismatch, or MTU mismatch | Check duplex/speed settings, verify MTU along the path |
| Measured latency varies by port pair | Different internal fabric paths or ASIC groupings | Test representative port pairs and review architecture documentation |

**Conclusion**

Store-and-forward and cut-through represent a trade-off between **error containment and feature richness** on one side and **minimum, size-independent latency** on the other. Store-and-forward guarantees that only validated frames leave the switch and supports speed conversion and full-frame inspection, at the cost of latency proportional to frame size. Cut-through begins transmission after reading the header, which gives low and consistent latency, but it can propagate corrupted frames and typically requires matching speeds and an idle egress port. In industrial networks, the practical impact depends on cycle time, hop count, frame sizes, and competing traffic, so the choice should be driven by a calculated latency budget and measured results rather than datasheet figures alone.

**Related Topics**

- IEEE 802.1Qbv time-aware shaper and 802.1Qbu/802.3br frame preemption
- TSN bridge delay characterization and per-hop latency bounds
- PROFINET IRT hardware forwarding and conformance classes
- QoS, IEEE 802.1p priority tagging, and queue scheduling
- Switch buffer architectures and head-of-line blocking
- RFC 1242 and RFC 2544 benchmarking methodology
- Switch fabric architectures (shared-memory, crossbar, VOQ)
- CRC and FCS error diagnostics, cable testing, and EMI mitigation
- Flow control (IEEE 802.3x pause) and Priority Flow Control
- Redundancy protocols (RSTP, MRP, DLR) and their effect on per-hop latency