## CSMA/CD and Collision Domains

### Overview

**Carrier Sense Multiple Access with Collision Detection (CSMA/CD)** is the medium access control method defined in IEEE 802.3 for shared-medium Ethernet. It lets multiple stations contend for one shared transmission channel without a central arbiter. Each station listens before transmitting, listens while transmitting, and backs off for a random interval if another station transmits at the same time.

A **collision domain** is the set of network segments and devices whose transmissions can collide with one another because they share the same physical medium or are connected by repeaters or hubs. A collision domain defines the scope within which CSMA/CD must operate.

CSMA/CD is the origin of the "classic" Ethernet behavior, yet modern industrial networks rarely use it in practice. Switched full-duplex Ethernet has removed collisions from nearly all current installations. The topic remains important in industrial settings because:

- Legacy installations (10BASE2, 10BASE5, 10BASE-T with hubs) may still exist in brownfield plants.
- Half-duplex ports, duplex mismatches, and hubs still appear in older field devices, media converters, and test setups.
- Deterministic industrial protocols (PROFINET RT/IRT, EtherCAT, POWERLINK, SERCOS III) were designed specifically to avoid the non-deterministic delay that CSMA/CD contention introduces.
- Troubleshooting skills depend on recognizing collision-related counters (late collisions, excessive collisions, runts, CRC errors) and their causes.
- 10BASE-T1S (IEEE 802.3cg) is a modern multidrop single-pair standard that revives shared-medium access, using either PLCA or CSMA/CD. It is relevant to emerging field-level networks.

### The CSMA/CD Algorithm

The acronym describes the three behaviors in order.

| Component | Behavior |
| --- | --- |
| **Carrier Sense (CS)** | A station monitors the medium and transmits only when it detects no signal (the medium is idle). |
| **Multiple Access (MA)** | Many stations share the same medium with equal access rights. |
| **Collision Detection (CD)** | A transmitting station monitors the medium during transmission. If the signal it observes differs from what it sent (or excessive energy is present), it detects a collision. |

#### Transmission Procedure

```mermaid
flowchart TD
    A["Frame ready to send"] --> B["Set attempt counter n = 0"]
    B --> C{"Medium idle?"}
    C -->|No| C1["Defer, keep sensing"]
    C1 --> C
    C -->|Yes| D["Wait Inter-Packet Gap, 96 bit times"]
    D --> E["Begin transmitting frame, monitor for collision"]
    E --> F{"Collision detected?"}
    F -->|No| G["Frame sent completely, success"]
    F -->|Yes| H["Send 32-bit jam signal"]
    H --> I["n = n + 1"]
    I --> J{"n greater than 16?"}
    J -->|Yes| K["Abort, report excessive collision error"]
    J -->|No| L["Choose K from 0 to 2^min(n,10) - 1"]
    L --> M["Wait K x 512 bit times, slot time"]
    M --> C
```

The steps are as follows:

1. **Frame ready:** the MAC sublayer has a frame to send.
2. **Sense the carrier:** if the medium is busy, the station defers until it becomes idle (this is 1-persistent behavior).
3. **Inter-frame gap:** the station waits for the Inter-Packet Gap (IPG) of 96 bit times. At 10 Mb/s this is 9.6 µs, and at 100 Mb/s it is 0.96 µs.
4. **Transmit and listen:** the station transmits while monitoring the medium.
5. **Collision detected:** the station stops sending data and transmits a **jam signal** of 32 bits (the standard specifies a jam of 32 to 48 bits), which ensures all other stations in the domain notice the collision.
6. **Backoff:** the station waits a random number of slot times determined by the Truncated Binary Exponential Backoff algorithm.
7. **Retry or abort:** after 16 failed attempts, the MAC abandons the frame and reports an error to higher layers.

### Key Timing Parameters

| Parameter | 10 Mb/s | 100 Mb/s | 1000 Mb/s (half-duplex) |
| --- | --- | --- | --- |
| Bit time | 100 ns | 10 ns | 1 ns |
| Slot time | 512 bit times (51.2 µs) | 512 bit times (5.12 µs) | 4096 bit times (4.096 µs) |
| Inter-Packet Gap | 96 bit times (9.6 µs) | 96 bit times (0.96 µs) | 96 bit times (0.096 µs) |
| Jam signal | 32 bits | 32 bits | 32 bits |
| Minimum frame size | 64 bytes | 64 bytes | 64 bytes (512 bytes with carrier extension) |
| Maximum frame size | 1518 bytes (1522 with VLAN tag) | 1518 bytes | 1518 bytes |
| Attempt limit | 16 | 16 | 16 |
| Backoff limit | 10 | 10 | 10 |

**Key Points**

- Slot time is the fundamental unit of time in CSMA/CD. It must be at least as long as the maximum round-trip propagation delay of the collision domain plus the jam time and any repeater delays.
- The minimum frame size of 64 bytes (512 bits) exists so that a transmitter is still sending when the first bit of a colliding frame returns from the farthest station.
- Gigabit half-duplex extended the slot time to 4096 bit times, using **carrier extension** (and optionally **frame bursting**) so that a 512-byte slot could be filled without changing the 64-byte minimum frame size. Half-duplex Gigabit is rarely implemented and is effectively obsolete.

### Truncated Binary Exponential Backoff

After the $n$-th consecutive collision of the same frame, the station picks an integer $K$ uniformly at random from

$$0 \le K \le 2^{\min(n,\,10)} - 1$$

and waits $K \times$ slot time before sensing the carrier again.

| Collision count $n$ | Range of $K$ | Number of choices | Max wait at 10 Mb/s |
| --- | --- | --- | --- |
| 1 | 0 to 1 | 2 | 51.2 µs |
| 2 | 0 to 3 | 4 | 153.6 µs |
| 3 | 0 to 7 | 8 | 358.4 µs |
| 4 | 0 to 15 | 16 | 768 µs |
| 5 | 0 to 31 | 32 | 1.59 ms |
| 10 | 0 to 1023 | 1024 | 52.4 ms |
| 11 to 16 | 0 to 1023 | 1024 | 52.4 ms |
| 17 | Frame discarded | n/a | n/a |

The exponent is *truncated* at 10, so the contention window stops growing after the tenth collision. A frame is dropped after the sixteenth failed attempt.

#### Why Backoff Is Randomized

If two stations collide and both retry after the same fixed delay, they collide again indefinitely. Random selection from a growing window lets the stations separate in time. The window doubles after each collision, which adapts to the number of contending stations: few stations resolve quickly, and many stations spread out over a larger window.

**Example**

Two stations A and B collide on their first attempt, so $n = 1$ and each selects $K \in \{0, 1\}$.

| A picks | B picks | Result |
| --- | --- | --- |
| 0 | 0 | Collide again (probability 1/4) |
| 0 | 1 | A retries immediately, B waits one slot and finds the medium busy |
| 1 | 0 | B retries immediately, A waits one slot and finds the medium busy |
| 1 | 1 | Collide again (probability 1/4) |

The probability of a second collision is therefore $\frac{1}{2}$. On a second collision, each picks from four values, and the repeat probability drops to $\frac{1}{4}$.

#### The Capture Effect

A known characteristic of binary exponential backoff is that a station that has just succeeded resets its counter to zero for its next frame. A station that has been backing off holds a larger window. The winning station can thus win repeated contests and monopolize the channel for a short period, a behavior called the **capture effect**. [Inference] In a heavily loaded half-duplex segment this can increase the delay jitter experienced by the losing stations.

### Collision Types and Detection

#### Collision Detection Mechanisms by Medium

| Medium | How a collision is detected |
| --- | --- |
| 10BASE5 / 10BASE2 (coaxial) | Transmitter senses a DC voltage level on the cable higher than a single transmitter would produce |
| 10BASE-T / 100BASE-TX (twisted pair, hub) | Receiver detects signal on the receive pair while the station is also transmitting |
| 100BASE-FX (fiber, hub) | Receive-path activity during transmission |
| 10BASE-T1S (multidrop) | Collision detection or, in PLCA mode, collisions are avoided by a scheduled transmit opportunity scheme |

#### Collision Categories

| Type | Definition | Typical Cause |
| --- | --- | --- |
| **Early (normal) collision** | Detected within the first 512 bit times (before the slot time elapses) | Normal contention in half-duplex networks |
| **Late collision** | Detected after the first 512 bit times of the frame | Network diameter exceeds the specification, excessive cable length, too many repeaters, or a duplex mismatch |
| **Excessive collision** | 16 consecutive failed attempts for one frame | Severe congestion or a persistent fault on the segment |
| **Runt** | A frame shorter than 64 bytes, often the fragment left after a collision | Normal remnants of early collisions, or faulty hardware |
| **Jabber** | A station transmitting continuously beyond the maximum frame time (a fault) | Failed transceiver or NIC |

**Key Points**

- Early collisions are a normal, expected part of CSMA/CD and are resolved automatically by backoff.
- A **late collision** is a configuration or cabling fault. A frame that has already passed the slot time is assumed to be unaffected by collisions, so the MAC does **not** retransmit it automatically. The loss is left for higher layers (TCP, application timeouts) to recover. In real-time industrial traffic this means a silent data loss.
- A duplex mismatch (one side half-duplex, the other full-duplex) typically produces late collisions on the half-duplex side and CRC or runt errors on the full-duplex side.

### Collision Domains

#### Definition

A collision domain consists of all stations that can cause a collision when two of them transmit simultaneously. Devices that operate at the physical layer (repeaters, hubs) extend the collision domain, since they regenerate and forward all signals to every port. Devices that operate at Layer 2 and above (bridges, switches, routers) terminate collision domains, because they buffer frames and then transmit them independently on each port.

| Device | OSI Layer | Effect on Collision Domain |
| --- | --- | --- |
| Repeater | 1 | Extends the domain |
| Hub (multiport repeater) | 1 | All ports belong to one collision domain |
| Bridge | 2 | Each port is a separate collision domain |
| Switch | 2 | Each port is a separate collision domain |
| Router / L3 switch | 3 | Each interface is a separate collision domain (and a separate broadcast domain) |

```mermaid
flowchart LR
    subgraph CD1["Collision domain 1: hub"]
        H["Hub"]
        P1["PC 1"]
        P2["PC 2"]
        P3["PC 3"]
        H --- P1
        H --- P2
        H --- P3
    end
    SW["Switch"]
    subgraph CD2["Collision domain 2: single link"]
        D1["PLC"]
    end
    subgraph CD3["Collision domain 3: single link"]
        D2["HMI"]
    end
    H --- SW
    SW --- D1
    SW --- D2
```

In the diagram, the hub and its three PCs, plus the hub-to-switch link, form one collision domain. Each of the two remaining switch ports (PLC and HMI) is its own collision domain with a single device.

#### Collision Domains vs. Broadcast Domains

| Property | Collision Domain | Broadcast Domain |
| --- | --- | --- |
| What it bounds | Scope of simultaneous-transmission conflicts | Scope of broadcast frame propagation |
| Layer of operation | Layer 1 and 2 | Layer 2 and 3 |
| Separated by | Switches, bridges, routers | Routers, Layer 3 switches, VLANs |
| Unaffected by | Hubs, repeaters (they extend it) | Switches within the same VLAN (they extend it) |

A switch splits collision domains but does **not** split broadcast domains. A VLAN or a router is required to separate broadcast domains.

### Network Diameter and Slot Time Constraint

#### The Round-Trip Requirement

For CSMA/CD to work, a transmitting station must still be transmitting when news of a collision returns. If the farthest station begins sending just before the first bit arrives, the collision signal must propagate back within one slot time. The constraint is

$$T_{\text{slot}} \ge 2 \cdot T_{\text{prop,max}} + T_{\text{repeaters}} + T_{\text{jam}}$$

where $T_{\text{prop,max}}$ is the one-way propagation delay across the largest span of the domain. Equivalently, the minimum frame length in bits must satisfy

$$L_{\min} \ge 2 \cdot \frac{d}{v} \cdot R$$

with $d$ the maximum distance, $v$ the propagation speed in the medium, and $R$ the bit rate.

**Example**

For 10 Mb/s Ethernet, the slot time is 51.2 µs. Assuming a propagation speed of about $2 \times 10^8$ m/s (roughly 0.66 c for coaxial cable), the distance traveled in one slot is

$$d_{\text{round trip}} = 51.2 \times 10^{-6} \times 2 \times 10^{8} = 10{,}240 \text{ m}$$

The theoretical one-way limit is therefore around 5 km. The IEEE 802.3 limit is much smaller (2.5 km for 10 Mb/s) because repeater delays, transceiver delays, signal rise times, and the jam time consume part of the budget.

For 100 Mb/s, the slot time is 5.12 µs, so the same calculation gives a round trip of about 1024 m, and the practical maximum diameter of a Fast Ethernet collision domain is about 205 m (copper, Class II repeaters) as set by the standard's configuration rules. Higher speeds shrink the permitted diameter further, which is why Gigabit half-duplex required carrier extension.

#### Summary of Classic Design Rules

| Technology | Collision-Domain Limit |
| --- | --- |
| 10 Mb/s | The 5-4-3 rule: up to 5 segments, 4 repeaters, and 3 populated segments (a rule of thumb for coaxial and mixed topologies) |
| 100 Mb/s | Maximum diameter about 200 m with one or two Class II repeaters (exact values depend on cable and repeater class) |
| 1000 Mb/s half-duplex | Up to about 200 m, using carrier extension |

The IEEE 802.3 standard also provides a more rigorous **transmission system model** for calculating path delay values, so a detailed design should apply the Path Delay Value method (round-trip budgets expressed in bit times) rather than depend only on the rules of thumb.

### Performance and Determinism

#### Efficiency of CSMA/CD

The efficiency of a CSMA/CD network is the fraction of time the medium carries useful data. A classic approximation for a saturated network with $N$ stations is

$$E \approx \frac{1}{1 + 5a}$$

where $a = \frac{T_{\text{prop}}}{T_{\text{frame}}}$ is the ratio of propagation time to frame transmission time. The formula is an approximation based on idealized assumptions. [Inference] Real-world throughput is lower, because of capture effect, bursty traffic, and frame-size distributions.

The practical consequences are that efficiency decreases with:

- Longer cable spans (a larger $T_{\text{prop}}$).
- Higher bit rates (a smaller $T_{\text{frame}}$).
- Smaller frames.

Real half-duplex Ethernet segments often exhibit sharply degraded throughput once utilization exceeds roughly 30 to 40 percent, although the exact figure depends on load pattern and frame size.

#### Why CSMA/CD Is Non-Deterministic

Because the backoff delay is random, the worst-case delay for a frame is unbounded in the strict sense. A frame can be discarded after 16 attempts. The delay a frame experiences depends on the number of stations, traffic load, and random draws.

| Property | Half-Duplex CSMA/CD | Switched Full-Duplex |
| --- | --- | --- |
| Collisions | Normal and frequent under load | None |
| Latency bound | None guaranteed | Bounded by queuing and switch latency |
| Throughput per station | Shared | Dedicated per link |
| Real-time suitability | Poor | Good, especially with priority/scheduling extensions |

This is why industrial automation originally relied on token-passing or master-slave fieldbuses (PROFIBUS, CAN, DeviceNet) and why industrial Ethernet protocols add mechanisms on top of standard Ethernet to enforce determinism, as follows.

| Protocol | Technique Used to Avoid Collision-Related Jitter |
| --- | --- |
| PROFINET RT/IRT | Full-duplex switched links; IRT adds time-slotted scheduling and bandwidth reservation |
| EtherCAT | Master-initiated frames processed on the fly; a single frame circulates, so no contention occurs |
| Ethernet POWERLINK | Time-slotted Managing Node polling cycle disables CSMA/CD behavior by design |
| SERCOS III | Ring/line topology with a master-driven cycle |
| EtherNet/IP and Modbus TCP | Switched full-duplex networks, with QoS and traffic segmentation to bound latency |
| TSN (IEEE 802.1Qbv, 802.1Qbu) | Time-aware shaping and frame preemption on full-duplex links |

### From Shared Media to Switched Full-Duplex

```mermaid
flowchart TD
    A["10BASE5 / 10BASE2 coax bus, shared, CSMA/CD"] --> B["10BASE-T with hubs, star topology, still one collision domain"]
    B --> C["Bridges and switches, one collision domain per port"]
    C --> D["Full-duplex switched Ethernet, CSMA/CD disabled"]
    D --> E["Industrial real-time Ethernet and TSN, deterministic scheduling"]
```

Full-duplex operation uses separate transmit and receive paths (separate twisted pairs or fibers), so a link carries traffic in both directions at once. Because each link has exactly two endpoints and no shared medium, there is no contention. In this mode CSMA/CD is **disabled**: the station does not sense the carrier before transmitting and does not monitor for collisions. The sender simply obeys the Inter-Packet Gap, and flow control (IEEE 802.3x PAUSE) handles congestion.

**Key Points**

- 1000BASE-T and faster (including 2.5G, 5G, 10G, and above) are effectively full-duplex only in practice, and the standards for 10 Gb/s and above define only full-duplex operation.
- Auto-negotiation (IEEE 802.3 Clause 28/37) lets two link partners agree on speed and duplex.
- Hubs, being half-duplex shared devices, are not manufactured for new designs in most markets, but they may remain in legacy systems and in specific protocol analysis setups.

### Duplex Negotiation and Mismatch

#### Auto-Negotiation Behavior

- When both link partners support auto-negotiation, they exchange capabilities through Fast Link Pulses (FLPs) and pick the highest common mode.
- If one side is hard-coded to a fixed speed and duplex, and the other side is set to auto, the auto side usually detects the **speed** by parallel detection but **cannot** detect the duplex. According to the standard, it falls back to **half-duplex** at 10 or 100 Mb/s. This creates a mismatch if the fixed side is set to full-duplex.
- Gigabit copper links require auto-negotiation for clock master/slave resolution, so hard-coding the speed on 1000BASE-T is generally not recommended.

#### Mismatch Symptoms

A duplex mismatch is one of the most common causes of poor performance on industrial Ethernet links. The link usually comes up and passes light traffic, so a basic ping test succeeds, while throughput collapses under load.

| Side | Setting | Observed Counters |
| --- | --- | --- |
| Half-duplex side | Runs CSMA/CD | Late collisions, collisions, runts |
| Full-duplex side | Ignores carrier sense, keeps sending | FCS/CRC errors, alignment errors, giants/runts |

```mermaid
flowchart TD
    A["Symptom: slow or intermittent link"] --> B["Check interface counters"]
    B --> C{"Late collisions present?"}
    C -->|Yes| D{"Port set to half-duplex?"}
    D -->|Yes| E["Check partner duplex setting, fix mismatch or enable auto-negotiation on both ends"]
    D -->|No| F["Check for faulty cabling or exceeded segment length"]
    C -->|No| G{"CRC / FCS errors high?"}
    G -->|Yes| H["Check partner for half-duplex, inspect cable and connectors, test for EMI"]
    G -->|No| I["Investigate other causes: congestion, loops, QoS"]
```

### Diagnostic Examples

#### Linux

```bash
# Show negotiated speed and duplex
ethtool eth0

# Show detailed NIC statistics, filtered for collision counters
ethtool -S eth0 | grep -i -E "coll|crc|runt|err"

# Kernel-level interface statistics
ip -s link show eth0

# Force auto-negotiation (and advertise full capabilities)
sudo ethtool -s eth0 autoneg on
```

Example `ethtool` output (field availability varies with NIC and driver):

```plaintext
Settings for eth0:
        Supported link modes:   10baseT/Half 10baseT/Full
                                100baseT/Half 100baseT/Full
                                1000baseT/Full
        Speed: 100Mb/s
        Duplex: Half
        Auto-negotiation: on
        Link detected: yes
```

A result of `Duplex: Half` on a modern switched network is a red flag. It should prompt an investigation of the link partner's configuration.

#### Cisco IOS

Syntax and counters differ between platforms and software releases.

```plaintext
show interfaces GigabitEthernet1/0/5
  ...
  Full-duplex, 100Mb/s, media type is 10/100/1000BaseTX
  ...
  0 late collision, 0 deferred
  0 input errors, 0 CRC, 0 frame, 0 overrun, 0 ignored
  
! Configure fixed settings on both ends only if auto-negotiation is not possible
interface GigabitEthernet1/0/5
 speed 100
 duplex full
```

#### Reading Counters

| Counter | Interpretation |
| --- | --- |
| Collisions | Total collision events. A low, stable number is normal on half-duplex links. |
| Late collisions | Always a fault, and should be zero on a correctly built network. |
| Excessive collisions | Frames dropped after 16 attempts. Indicates congestion or a hardware fault. |
| Deferred | Frames delayed because the medium was busy at the first attempt. |
| Runts | Frames smaller than 64 bytes. They may be collision fragments. |
| CRC / FCS | Frames with checksum failures, a typical symptom on the full-duplex side of a duplex mismatch. |
| Giants | Frames larger than the maximum frame size. |

### Simulating CSMA/CD Backoff

The following Python example simulates a simple slotted model of N saturated stations contending under truncated binary exponential backoff. It is a teaching model and ignores propagation delay, frame length variation, and the capture effect's full dynamics.

**Example**

```python
import random

def simulate(num_stations: int, total_slots: int, seed: int = 1):
    rng = random.Random(seed)
    # Each station tracks: collision count and the slot when it may next transmit
    collisions = [0] * num_stations
    next_try = [0] * num_stations
    successes = 0
    collision_events = 0
    dropped = 0

    for slot in range(total_slots):
        ready = [i for i in range(num_stations) if next_try[i] <= slot]
        if len(ready) == 1:
            i = ready[0]
            successes += 1
            collisions[i] = 0
            next_try[i] = slot + 1           # saturated: always has another frame
        elif len(ready) > 1:
            collision_events += 1
            for i in ready:
                collisions[i] += 1
                if collisions[i] > 16:        # attempt limit reached
                    dropped += 1
                    collisions[i] = 0
                    next_try[i] = slot + 1
                else:
                    k = rng.randint(0, 2 ** min(collisions[i], 10) - 1)
                    next_try[i] = slot + 1 + k
    return successes, collision_events, dropped

for n in (2, 5, 10, 30):
    s, c, d = simulate(n, 100_000)
    print(f"stations={n:>3}  successes={s:>6}  collisions={c:>6}  dropped={d:>4}")
```

**Output**

The exact numbers depend on the random seed and Python version, but the trend is consistent: as the number of contending stations grows, collision events rise and the success rate per slot falls, and frame drops begin to appear under heavy contention. Do not treat any single run as a benchmark.

### 10BASE-T1S and Modern Shared-Medium Ethernet

IEEE 802.3cg (2019) defines **10BASE-T1S**, a 10 Mb/s single-pair Ethernet PHY that supports multidrop (shared bus) topologies in addition to point-to-point links. It targets automotive and industrial field-level and sensor/actuator networks.

| Mode | Description |
| --- | --- |
| CSMA/CD | Standard collision-based access, as in classic Ethernet |
| **PLCA** (Physical Layer Collision Avoidance), IEEE 802.3cg Clause 148 | A coordinator node (ID 0) emits a beacon, and each node gets a scheduled transmit opportunity in turn, so collisions are avoided and bounded latency is achieved |

PLCA exists to give multidrop Ethernet a deterministic access scheme without changing the MAC. [Inference] This is likely to matter for future industrial designs that replace fieldbus wiring, since it merges the topology of a fieldbus with Ethernet framing. The practical details (maximum node count, segment length, and power delivery options) are defined by the standard and by vendor implementations, so a design should consult the standard directly.

### Best Practices for Industrial Networks

- Use full-duplex switched links throughout. Avoid hubs and half-duplex ports in new designs.
- Leave auto-negotiation enabled on both ends, unless a specific device limitation requires fixed settings, and then set both ends identically and document the exception.
- Monitor late collision, CRC/FCS, and runt counters. Treat any non-zero late collision count on a switched network as a defect that needs correction.
- Verify duplex after replacing a device or media converter, since defaults differ among vendors.
- For legacy half-duplex segments, respect network diameter rules and keep them isolated behind a switch, so their collision domain does not spread.
- Do not rely on CSMA/CD for time-critical control traffic. Use a deterministic industrial Ethernet protocol or TSN features on top of full-duplex switching.
- When connecting a passive tap or analyzer, prefer a proper network TAP or a switch SPAN/mirror port. Inserting a hub into a full-duplex link will force half-duplex operation and change timing behavior.
- Document legacy equipment that depends on CSMA/CD, so it can be scheduled for replacement or isolation.

**Conclusion**

CSMA/CD is the medium access method that made shared-medium Ethernet workable. A station senses the carrier, transmits, detects collisions, sends a jam signal, and retries after a randomized truncated binary exponential backoff. The method depends on a physical relationship between slot time, minimum frame size, and network diameter. The collision domain defines the physical scope in which this contention occurs, and Layer 2 devices terminate it. Modern industrial networks run on full-duplex switched links, where CSMA/CD is not active and collisions do not occur. Even so, understanding it explains legacy equipment, duplex-mismatch faults, collision-related counters, and the reasons industrial Ethernet protocols adopt scheduling-based approaches for determinism. The 10BASE-T1S standard shows that shared-medium access remains relevant in field-level networks.

**Related Topics**

- Full-duplex operation and IEEE 802.3x flow control
- Auto-negotiation (Clause 28 / Clause 37) and parallel detection
- Ethernet frame format, minimum and maximum frame sizes
- Hubs, bridges, and switches: store-and-forward vs. cut-through
- Broadcast domains, VLANs, and segmentation
- Industrial Ethernet determinism (PROFINET IRT, POWERLINK, EtherCAT)
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1AS)
- Single Pair Ethernet (10BASE-T1S, PLCA) and 10BASE-T1L
- Physical layer media: coaxial, twisted pair, and fiber
- Interface error counters and Ethernet troubleshooting methodology