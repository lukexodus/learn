## Spanning Tree Protocol Family (STP, RSTP, MSTP)


### Introduction

Ethernet bridges flood broadcast, multicast, and unknown-unicast frames out of every port except the ingress port. The Ethernet frame header has no hop counter or TTL. If the physical topology contains a loop, a flooded frame circulates indefinitely. Industrial networks still want physical loops (rings and meshes), because a loop gives redundant paths and tolerates cable, port, or switch failure.

The **Spanning Tree Protocol family** reconciles these two needs. Bridges exchange control frames called **BPDUs** (Bridge Protocol Data Units) and compute a loop-free logical tree over the physical topology. Redundant links are placed in a non-forwarding state and are reactivated when an active link fails.

| Protocol | Defined in | Purpose |
| --- | --- | --- |
| **STP** | IEEE 802.1D-1990/1998 | Original loop prevention; one tree for the whole network; convergence in tens of seconds |
| **RSTP** | IEEE 802.1w, then IEEE 802.1D-2004 | Rapid convergence through explicit handshakes and new port roles |
| **MSTP** | IEEE 802.1s, then IEEE 802.1Q-2005 and later | Multiple trees mapped to VLAN groups, allowing per-VLAN-group load balancing |

Related amendments: IEEE 802.1t added the 12-bit system ID extension in the Bridge ID and 32-bit "long" path costs. Later editions of IEEE 802.1Q absorb the bridging content, and Clause 13 specifies the spanning tree protocols. [Verify the edition you are working with, since clause numbering changes between revisions.]

**Key Points**

- The STP family is standardized, vendor-neutral, and works on arbitrary mesh topologies.
- Recovery is not deterministic in the way ring-specific or parallel-redundancy protocols are. STP recovers in tens of seconds and RSTP typically in a fraction of a second to a few seconds, depending on topology and configuration.
- IEEE 802.1D-2004 removed the original STP as a standalone protocol, but every RSTP bridge retains an STP compatibility mode.

### The Layer 2 Loop Problem

A loop in a bridged network causes three distinct failure symptoms:

1. **Broadcast storm.** Flooded frames are re-flooded by every bridge in the loop and can multiply. Minimum-size frames occupy 84 bytes on the wire (64 bytes plus preamble and inter-frame gap), so a 1 Gb/s link carries at most $10^9 / (84 \times 8) \approx 1.49$ million frames per second. A loop can reach this rate within milliseconds and consume link capacity and switch CPU.
2. **MAC address table instability.** The same source MAC address is learned alternately on different ports as looping frames arrive, so unicast traffic is forwarded to the wrong port.
3. **Multiple frame copies.** Receivers see duplicate frames, which upsets protocols that assume unique delivery (for example, cyclic I/O update counters).

Neither the storm nor the table instability clears on its own. The network remains unusable until the loop is physically removed. STP therefore treats a loop as a design defect to be prevented, not tolerated.

### Core Concepts

#### Bridge Identifier

The **Bridge ID** is a 64-bit value that uniquely ranks a bridge:

| Bits | Field | Notes |
| --- | --- | --- |
| 4 | Bridge Priority | Multiples of 4096 (0 to 61440); default 32768 |
| 12 | System ID Extension | 0 for STP/RSTP; VLAN ID in per-VLAN vendor variants; MSTI ID in MSTP |
| 48 | Bridge MAC address | Base MAC of the bridge |

Bridges compare priority first and MAC address second. Lower is better. Priority increments are 4096 because the low 12 bits are occupied by the system ID extension. For example, a bridge shown by a vendor CLI as priority 4106 is configured priority 4096 plus system ID extension 10.

#### Path Cost

Each port has a **path cost** that reflects link speed. The **root path cost** of a bridge is the sum of the port costs along the best path to the root bridge, where each cost is added by the port on which a BPDU is received.

Two cost methods exist:

| Link speed | Short (802.1D-1998, 16-bit) | Long (802.1D-2004, 32-bit) |
| --- | --- | --- |
| 10 Mb/s | 100 | 2,000,000 |
| 100 Mb/s | 19 | 200,000 |
| 1 Gb/s | 4 | 20,000 |
| 10 Gb/s | 2 | 2,000 |
| 100 Gb/s | 1 (cannot distinguish faster links) | 200 |

The long method follows this recommended formula:

$$C = \frac{2 \times 10^{13}\ \text{bit/s}}{\text{link speed in bit/s}}$$

For example, a 25 Gb/s link has $C = 2\times10^{13} / 2.5\times10^{10} = 800$. All bridges in a network must use the same method, otherwise root path costs are not comparable and the tree can choose unintended paths. A bridge using the short method and a neighbor using the long method produce costs an order of magnitude or more apart, so the long-method neighbor's paths look far more expensive.

#### Port Identifier

The **Port ID** is 16 bits: a 4-bit port priority (multiples of 16, default 128) and a 12-bit port number. It is the final tie-breaker when two ports on the same bridge offer equal paths.

#### Port Roles

| Role | Meaning |
| --- | --- |
| **Root port** | The single port on a non-root bridge with the best path toward the root bridge |
| **Designated port** | The port on a segment that offers the best path to the root; it forwards traffic onto that segment |
| **Alternate port** (RSTP/MSTP) | A discarding port that offers an alternate path to the root through a different bridge |
| **Backup port** (RSTP/MSTP) | A discarding port that offers a redundant path to a segment already served by another port on the same bridge |
| **Disabled port** | Not participating in spanning tree |
| **Master port** (MSTP) | The port that connects an MST region to the root of the CIST |

In original STP the alternate and backup cases are simply "blocking" ports.

#### BPDUs and the Priority Vector

BPDUs are sent to the reserved group address `01-80-C2-00-00-00`, which standard bridges consume and never forward. They use LLC encapsulation (DSAP `0x42`, SSAP `0x42`, control `0x03`). Cisco per-VLAN variants use a different destination address (`01-00-0C-CC-CC-CD`) and SNAP encapsulation.

Bridges rank BPDU information with a **priority vector**, compared field by field. Lower is superior:

$$\{\text{Root ID},\ \text{Root Path Cost},\ \text{Designated Bridge ID},\ \text{Designated Port ID},\ \text{Receiving Port ID}\}$$

#### BPDU Frame Format

| Field | Size | Notes |
| --- | --- | --- |
| Protocol Identifier | 2 B | `0x0000` |
| Protocol Version | 1 B | 0 = STP, 2 = RSTP, 3 = MSTP |
| BPDU Type | 1 B | `0x00` configuration, `0x80` TCN, `0x02` RST/MST |
| Flags | 1 B | See below |
| Root Identifier | 8 B | MSTP: CIST Root ID |
| Root Path Cost | 4 B | MSTP: CIST External Root Path Cost |
| Bridge Identifier | 8 B | MSTP: CIST Regional Root ID |
| Port Identifier | 2 B | Sender's designated port |
| Message Age | 2 B | Units of 1/256 s |
| Max Age | 2 B | Set by root, default 20 s |
| Hello Time | 2 B | Set by root, default 2 s |
| Forward Delay | 2 B | Set by root, default 15 s |
| Version 1 Length | 1 B | RSTP/MSTP only; value 0 |
| Version 3 Length | 2 B | MSTP only |
| MST Configuration ID | 51 B | Format selector, region name (32 B), revision (2 B), 16-byte digest |
| CIST Internal Root Path Cost | 4 B | MSTP only |
| CIST Bridge Identifier | 8 B | MSTP only |
| CIST Remaining Hops | 1 B | MSTP only |
| MSTI Configuration Messages | 16 B each | MSTP only, one per MSTI |

Resulting sizes: STP configuration BPDU 35 B, TCN BPDU 4 B, RST BPDU 36 B, MST BPDU $102 + 16n$ B for $n$ MSTIs.

The flags byte in RSTP/MSTP BPDUs is used as follows (bit 0 = least significant):

| Bit | Meaning |
| --- | --- |
| 0 | Topology Change |
| 1 | Proposal |
| 2–3 | Port Role (`01` alternate/backup, `10` root, `11` designated) |
| 4 | Learning |
| 5 | Forwarding |
| 6 | Agreement |
| 7 | Topology Change Acknowledgment (STP), unused in RSTP |

#### Timers and Parameters

| Parameter | Default | Purpose |
| --- | --- | --- |
| Hello Time | 2 s | Interval between BPDU transmissions |
| Max Age | 20 s | Lifetime of stored BPDU information (STP) |
| Forward Delay | 15 s | Time in each of Listening and Learning states (STP), fallback timer (RSTP) |
| Ageing Time | 300 s | MAC table entry lifetime |
| Migrate Time | 3 s | Minimum time before a port changes BPDU mode (RSTP) |
| Tx Hold Count | 6 | Maximum BPDUs per Hello per port (RSTP/MSTP) |
| Max Hops | 20 | MSTP intra-region hop limit |

Only the root bridge's timer values take effect. The root advertises Hello, Max Age, and Forward Delay in every BPDU, and all other bridges adopt those values. Timers configured on non-root bridges are ignored until that bridge becomes root.

The standard's consistency conditions on the timers are:

$$2\,(T_{Hello} + 1) \le T_{MaxAge} \le 2\,(T_{FD} - 1)$$

With defaults, $6 \le 20 \le 28$, which holds. The default timers assume a maximum network diameter of 7 bridges. Message Age increments by at least one second per hop, so a BPDU is discarded once its age reaches Max Age.

**Key Points**

- Priority vector comparison (root, then cost, then bridge, then port) drives every election in the family.
- Path cost method and timer values must be uniform across the network.
- Timers matter only on the root bridge, so root placement also determines the effective timers.

### Spanning Tree Construction

The algorithm runs in four steps. Every bridge runs it independently, and all reach the same result because they use identical rules:

1. **Root bridge election.** The bridge with the lowest Bridge ID becomes root. Every bridge initially assumes it is the root and advertises itself. Superior information (a lower root ID) overrides that claim.
2. **Root port selection.** Each non-root bridge chooses the port with the lowest root path cost. Ties break on the lowest sender Bridge ID, then lowest sender Port ID, then lowest local Port ID.
3. **Designated port selection.** On each segment, the port advertising the best priority vector (lowest root path cost, then lowest Bridge ID, then lowest Port ID) becomes designated.
4. **Pruning.** Ports that are neither root nor designated stop forwarding data frames. They become blocking (STP) or alternate/backup (RSTP/MSTP).

#### Worked Example

Four switches form a ring. All links are 1 Gb/s with long path cost 20,000. SW-A has priority 4096. The others keep the default 32768 and have MAC addresses ending in `0B`, `0C`, and `0D`.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img">
<title>Spanning Tree Roles in a Four-Switch Ring (svg_diagram)</title>
<rect x="0" y="0" width="720" height="360" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Spanning Tree Roles in a Four-Switch Ring (svg_diagram)</text>
<line x1="235" y1="88" x2="485" y2="88" stroke="#333333" stroke-width="2" />
<line x1="560" y1="120" x2="560" y2="236" stroke="#333333" stroke-width="2" />
<line x1="485" y1="268" x2="235" y2="268" stroke="#333333" stroke-width="2" />
<line x1="160" y1="236" x2="160" y2="120" stroke="#333333" stroke-width="2" />
<line x1="470" y1="254" x2="470" y2="282" stroke="#c0392b" stroke-width="4" />
<rect x="85" y="56" width="150" height="64" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="160" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-A (Root Bridge)</text>
<text x="160" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">priority 4096</text>
<text x="160" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">root path cost 0</text>
<rect x="485" y="56" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="560" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-B</text>
<text x="560" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">priority 32768</text>
<text x="560" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">root path cost 20000</text>
<rect x="85" y="236" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="160" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-C</text>
<text x="160" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">priority 32768</text>
<text x="160" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">root path cost 20000</text>
<rect x="485" y="236" width="150" height="64" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="560" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-D</text>
<text x="560" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">priority 32768</text>
<text x="560" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">root path cost 40000</text>
<text x="360" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">cost 20000</text>
<text x="572" y="182" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#555555">cost 20000</text>
<text x="360" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">cost 20000</text>
<text x="148" y="182" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#555555">cost 20000</text>
<text x="241" y="104" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Desg</text>
<text x="479" y="104" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Root</text>
<text x="568" y="136" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Desg</text>
<text x="568" y="228" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Root</text>
<text x="462" y="260" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Alt (blocked)</text>
<text x="241" y="260" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Desg</text>
<text x="168" y="230" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Root</text>
<text x="168" y="136" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1a5276">Desg</text>
<text x="20" y="326" font-family="Arial, sans-serif" font-size="11" fill="#555555">Root = root port, Desg = designated port, Alt = alternate port (discarding). The red bar marks the pruned port.</text>
<text x="20" y="342" font-family="Arial, sans-serif" font-size="11" fill="#555555">Costs are long-format 802.1D-2004 path costs (1 Gb/s = 20000).</text>
</svg>

Election reasoning:

| Bridge | Root path cost | Root port | Reasoning |
| --- | --- | --- | --- |
| SW-A | 0 | none | Lowest priority (4096), so it is root; all ports designated |
| SW-B | 20,000 | toward SW-A | Direct link to root: 20,000; path via SW-D costs 60,000 |
| SW-C | 20,000 | toward SW-A | Direct link to root: 20,000; path via SW-D costs 60,000 |
| SW-D | 40,000 | toward SW-B | Both neighbors offer 40,000; tie broken by lower sender Bridge ID (SW-B, MAC ending `0B`, beats SW-C, MAC ending `0C`) |

On the SW-D to SW-C segment, SW-C advertises root path cost 20,000 and SW-D advertises 40,000. SW-C's port is designated and SW-D's port is pruned. The single blocked port sits on SW-D, the bridge farthest from the root.

**Failure behavior on this ring.** If the SW-B to SW-D link fails, SW-D loses its root port. Its pruned port toward SW-C offers a path to the root at cost $20{,}000 + 20{,}000 = 40{,}000$ and must take over.

- In **STP**, that port must pass through Listening and Learning, taking $2 \times 15 = 30$ s.
- In **RSTP**, the alternate port becomes the root port and forwards immediately (typically within milliseconds to a small fraction of a second, implementation-dependent).

#### Reference Implementation of the Election

```python
import heapq

bridges = {
    "SW-A": (4096,  "00:00:00:00:00:0A"),
    "SW-B": (32768, "00:00:00:00:00:0B"),
    "SW-C": (32768, "00:00:00:00:00:0C"),
    "SW-D": (32768, "00:00:00:00:00:0D"),
}

# (bridge1, port1, bridge2, port2, path cost)
links = [
    ("SW-A", 1, "SW-B", 1, 20000),
    ("SW-B", 2, "SW-D", 1, 20000),
    ("SW-D", 2, "SW-C", 2, 20000),
    ("SW-C", 1, "SW-A", 2, 20000),
]

def bridge_id(name):
    return bridges[name]          # (priority, MAC): lower is better

root = min(bridges, key=bridge_id)

# Root path cost via Dijkstra from the root bridge
dist = {n: float("inf") for n in bridges}
dist[root] = 0
heap = [(0, root)]
while heap:
    d, n = heapq.heappop(heap)
    if d > dist[n]:
        continue
    for a, pa, b, pb, cost in links:
        if n in (a, b):
            m = b if n == a else a
            if d + cost < dist[m]:
                dist[m] = d + cost
                heapq.heappush(heap, (dist[m], m))

roles = {}

# Root port: lowest (cost, sender bridge ID, sender port, local port)
for n in bridges:
    if n == root:
        continue
    candidates = []
    for a, pa, b, pb, cost in links:
        if n == a:
            local, peer, peer_port = pa, b, pb
        elif n == b:
            local, peer, peer_port = pb, a, pa
        else:
            continue
        candidates.append((dist[peer] + cost, bridge_id(peer), peer_port, local))
    best = min(candidates)
    roles[(n, best[3])] = "Root"

# Designated port per segment: best (advertised cost, bridge ID, port ID)
for a, pa, b, pb, cost in links:
    if roles.get((a, pa)) == "Root":
        roles[(b, pb)] = "Designated"
    elif roles.get((b, pb)) == "Root":
        roles[(a, pa)] = "Designated"
    else:
        end_a = (dist[a], bridge_id(a), pa)
        end_b = (dist[b], bridge_id(b), pb)
        if end_a < end_b:
            roles[(a, pa)] = "Designated"
            roles[(b, pb)] = "Alternate (blocked)"
        else:
            roles[(b, pb)] = "Designated"
            roles[(a, pa)] = "Alternate (blocked)"

print(f"Root bridge: {root}")
for (n, p), role in sorted(roles.items()):
    print(f"{n} port {p}: {role}  (root path cost {dist[n]})")
```

**Output**



```
Root bridge: SW-A
SW-A port 1: Designated  (root path cost 0)
SW-A port 2: Designated  (root path cost 0)
SW-B port 1: Root  (root path cost 20000)
SW-B port 2: Designated  (root path cost 20000)
SW-C port 1: Root  (root path cost 20000)
SW-C port 2: Designated  (root path cost 20000)
SW-D port 1: Root  (root path cost 40000)
SW-D port 2: Alternate (blocked)  (root path cost 40000)
```

This is a static model of the election result. It does not model BPDU timing, state transitions, or transient behavior.

**Key Points**

- The outcome is fully determined by Bridge IDs, port IDs, and path costs, so it can be predicted and engineered.
- Leaving priorities at default lets the bridge with the lowest MAC address, often the oldest hardware, become root by accident.

### STP (IEEE 802.1D-1998)

#### Port States

| State | Receives BPDUs | Sends BPDUs | Learns MACs | Forwards data |
| --- | --- | --- | --- | --- |
| Disabled | No | No | No | No |
| Blocking | Yes | No | No | No |
| Listening | Yes | Yes | No | No |
| Learning | Yes | Yes | Yes | No |
| Forwarding | Yes | Yes | Yes | Yes |

Listening and Learning each last one Forward Delay. Listening lets the bridge confirm that the port should forward before it starts learning addresses. Learning populates the MAC table before forwarding starts, which avoids unnecessary flooding.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Blocking: port enabled
    Blocking --> Listening: selected root or designated
    Listening --> Learning: forward delay 15 s
    Learning --> Forwarding: forward delay 15 s
    Listening --> Blocking: role lost
    Learning --> Blocking: role lost
    Forwarding --> Blocking: role lost
```

#### BPDU Handling

In STP, only the root bridge originates configuration BPDUs. Every other bridge **relays** a BPDU received on its root port out of its designated ports, with Message Age increased and its own Bridge ID and Port ID. A bridge that stops receiving BPDUs on its root port for Max Age ages out the stored information and starts a new election.

#### Convergence Timing

$$T_{\text{direct}} = 2\,T_{FD} = 30\ \text{s}$$



$$T_{\text{indirect}} = T_{MaxAge} + 2\,T_{FD} = 20 + 30 = 50\ \text{s}$$

- **Direct failure** (the bridge sees its own link go down): a stored BPDU on a blocked port is still valid, so that port immediately becomes the new root port. It then takes 30 s to pass through Listening and Learning.
- **Indirect failure** (a failure elsewhere silences the BPDUs): the bridge must first wait for Max Age to expire before it reacts, and then pass through both transitional states.

These timings are far outside the tolerance of typical industrial control applications, whose connection timeouts commonly range from milliseconds to a few seconds.

#### Topology Change Handling

A bridge that detects a topology change sends a **TCN BPDU** out its root port. Each upstream bridge acknowledges it (Topology Change Acknowledgment flag in the reply) and forwards it toward the root. The root then sets the **Topology Change** flag in its configuration BPDUs for $T_{MaxAge} + T_{FD} = 35$ s. Bridges receiving the flag reduce their MAC ageing time to the Forward Delay (15 s) so stale entries expire quickly. Until the entries age out, unicast frames may be flooded or misdirected.

#### Limitations

- Slow, timer-driven convergence (30 to 50 s).
- A blocked link carries no traffic, so the capacity is wasted.
- A single tree is used for all VLANs, so every VLAN sees the same blocked links.
- A topology change affects the entire bridged domain.

Vendors added proprietary accelerators to STP (for example uplink and backbone fast-recovery features and an edge-port feature), which the standard RSTP subsumes. [Behavior and naming differ by vendor.]

**Key Points**

- STP is timer-driven, so its recovery time is dominated by Max Age and Forward Delay, not by processing speed.
- Reducing timers on a non-root bridge has no effect, because the root's timers apply.
- Shrinking timers aggressively on the root can produce temporary loops if BPDUs are delayed.

### RSTP (IEEE 802.1w / 802.1D-2004)

#### Design Changes

RSTP keeps the same election (root bridge, root port, designated port) but replaces timer-driven transitions with explicit negotiation between neighboring bridges.

**Simplified port states.**

| STP state | RSTP state |
| --- | --- |
| Disabled | Discarding |
| Blocking | Discarding |
| Listening | Discarding |
| Learning | Learning |
| Forwarding | Forwarding |

**Extended port roles.** RSTP separates role from state. A port's role describes its position in the tree and its state describes what it currently does with frames.

| Role | Normal state |
| --- | --- |
| Root | Forwarding |
| Designated | Forwarding (Discarding or Learning during a handshake) |
| Alternate | Discarding |
| Backup | Discarding |
| Disabled | Discarding |

An **alternate port** received a superior BPDU from a different bridge, so it is a precomputed replacement for the root port. A **backup port** received a superior BPDU from its own bridge (for example, two ports of one bridge attached to the same shared segment), so it is a replacement for a designated port.

**BPDUs as keepalives.** Every bridge sends a BPDU from each designated port every Hello interval, whether or not it received one from upstream. A neighbor is considered lost after three missed Hellos:

$$T_{\text{detect}} = 3\,T_{Hello} = 6\ \text{s}$$

This is a fallback for silent failures. A physical link-down event is detected immediately and does not wait for this timer.

**Link type.** RSTP determines whether a port is on a **point-to-point** link (typically full duplex) or a **shared** link (half duplex). Rapid transitions are only applied to point-to-point links and edge ports. Many implementations infer link type from duplex, so a duplex mismatch or forced half-duplex setting can silently disable rapid behavior.

**Edge ports.** A port connected to an end device can be configured as an **edge port**. It transitions directly to forwarding, does not trigger topology changes, and never forms a loop through the device. If a BPDU arrives on an edge port, the port loses its edge status (in vendor implementations the bridge may instead disable the port through BPDU protection).

#### The Proposal and Agreement Handshake

When a new link comes up, or a port needs to become designated and forward quickly, the designated port sends a BPDU with the **Proposal** flag. The receiving bridge then:

1. Confirms that the proposal comes from a superior bridge and makes the receiving port its root port.
2. **Synchronizes**: sets all its other non-edge designated ports to discarding, so no loop can form while the tree is reconfigured.
3. Replies with a BPDU carrying the **Agreement** flag.
4. Moves its root port to forwarding.

The proposer, on receiving the Agreement, immediately moves its designated port to forwarding. The downstream bridge then sends proposals on its own designated ports, and the wave propagates outward from the root.

```mermaid
sequenceDiagram
    participant U as Upstream bridge
    participant D as Downstream bridge
    Note over U: Designated port, discarding
    U->>D: BPDU with Proposal flag
    Note over D: Superior info, port becomes root port
    Note over D: Sync, block other non-edge designated ports
    D->>U: BPDU with Agreement flag
    Note over U: Designated port to forwarding immediately
    Note over D: Root port to forwarding
    D->>D: Send proposals on downstream designated ports
```

If the handshake cannot complete (a shared link, a neighbor running STP, or a neighbor that does not respond), the designated port falls back to the timer-based transition: Discarding, then Learning after one Forward Delay, then Forwarding after another. That fallback reproduces the 30 s STP behavior on that port.

#### Fast Failover Cases

- **Root port fails, alternate exists.** The alternate becomes the root port and forwards immediately. No handshake is needed, because the alternate is known to be loop-free.
- **Designated port fails, backup exists.** The backup port takes over similarly.
- **Root port fails, no alternate.** The bridge must renegotiate through proposals and agreements, and convergence time depends on how far the change must propagate.
- **Silent failure** (link stays up but BPDUs stop): the neighbor's information ages out after $3\,T_{Hello}$.

RSTP recovery time increases with topology size, because a sync wave crosses each hop in sequence. [Inference: per-hop handshake latency is typically on the order of milliseconds to tens of milliseconds and depends on bridge CPU load and implementation.]

#### Topology Change Handling

- Commonly, only a **non-edge port moving to forwarding** counts as a topology change. Loss of connectivity does not.
- The bridge detecting the change starts a **TC While** timer on its non-edge designated and root ports, and sends BPDUs with the Topology Change flag on those ports. The value is Hello + 1 s in IEEE 802.1D-2004, and some vendors document it as twice Hello.
- Receiving bridges **flush MAC entries immediately** on their other ports (except edge ports) and propagate the flag onward. The flush is direct, unlike the ageing-time reduction used in STP.
- A flush makes the network flood unicast frames until addresses are relearned, so frequent topology changes cause bursts of traffic.

#### Compatibility with STP

An RSTP bridge that receives a version 0 (STP) BPDU on a port falls back to STP behavior on that port and sends STP BPDUs there. That port loses rapid transitions and reverts to timer-based behavior. An RSTP port does not automatically return to RSTP mode when the STP neighbor is replaced, unless the STP neighbor stops sending or the operator forces a protocol migration check (often called mcheck). [Exact behavior depends on the implementation.]

**Key Points**

- RSTP convergence relies on negotiation, so it needs point-to-point links and RSTP-capable neighbors to be fast.
- Edge port configuration prevents end devices from causing topology changes and avoids forwarding delays.
- Recovery is usually fast but not bounded or deterministic. Application timeouts shorter than the worst-case RSTP recovery will see connection loss.

### MSTP (IEEE 802.1s / 802.1Q)

#### Motivation

With a single spanning tree, the same links are blocked for every VLAN, so redundant links carry no traffic. Per-VLAN spanning trees (a proprietary approach in some vendors' products) allow load balancing but run one protocol instance per VLAN. With hundreds of VLANs, the BPDU and CPU load becomes significant.

**MSTP** maps groups of VLANs onto a small number of spanning tree instances. Each instance has its own root, its own blocked ports, and its own forwarding topology.

#### Key Terms

| Term | Meaning |
| --- | --- |
| **MST Region** | A set of bridges sharing the same MST configuration (name, revision, and VLAN-to-instance mapping digest) |
| **MSTI** | Multiple Spanning Tree Instance, identified by an ID from 1 to 4094; the standard supports up to 64 MSTIs per region, and many devices support fewer [device-dependent] |
| **IST** | Internal Spanning Tree, instance 0 in each region; carries all VLANs not mapped to an MSTI |
| **CST** | Common Spanning Tree, which connects regions and non-MST bridges; each region appears as a single virtual bridge to it |
| **CIST** | Common and Internal Spanning Tree: the IST inside each region combined with the CST between regions |
| **CIST Root** | The bridge with the best Bridge ID in the whole network |
| **Regional Root** | The root of the IST (the CIST regional root) or of an MSTI in a region |

```mermaid
flowchart TD
    CST["CST between regions"]
    subgraph R1["MST Region 1"]
        IST1["IST instance 0"]
        M11["MSTI 1"]
        M12["MSTI 2"]
    end
    subgraph R2["MST Region 2"]
        IST2["IST instance 0"]
        M21["MSTI 1"]
    end
    IST1 --- CST
    IST2 --- CST
```

The CIST is the union of the IST in each region and the CST that joins them. It is the tree that also interoperates with STP and RSTP bridges.

#### Region Definition

Two bridges are in the same region only if all three of the following match exactly:

1. **Region name** (up to 32 characters, case-sensitive).
2. **Revision level** (16-bit integer).
3. **VLAN-to-instance mapping**, compared as a 16-byte digest computed from the 4096-entry mapping table.

A single typo in the name, a differing revision number, or one VLAN mapped differently places the bridge in a different region. That bridge is then treated as an external neighbor, and traffic follows the CIST across the boundary. The network remains loop-free but loses the intended load balancing, and inconsistent VLAN mappings can produce unexpected blocked paths.

#### BPDU Structure

A single MST BPDU carries the CIST information and one 16-byte **MSTI configuration message** per instance. The per-instance fields are flags, regional root ID, internal root path cost, bridge priority, port priority, and remaining hops. One BPDU per port therefore covers all instances. In a per-VLAN design, each VLAN sends its own BPDU.

**Example**

For 100 VLANs and 48 designated ports at a 2 s Hello interval, the upper bound of BPDU transmissions is:

$$\text{Per-VLAN: } \frac{100 \times 48}{2} = 2400\ \text{BPDU/s} \qquad \text{MSTP: } \frac{48}{2} = 24\ \text{BPDU/s}$$

This is an upper bound. Only designated ports send periodic BPDUs.

#### Hop Count and Boundary Behavior

Inside a region, MSTP uses **remaining hops** (default Max Hops 20) instead of Message Age and Max Age. The region's root sets the value and each bridge decrements it. At the region boundary, the Message Age field is used, and the region behaves like a single bridge that receives and re-advertises the CST BPDU.

**Boundary ports** connect to a different region or to an STP/RSTP bridge. For MSTIs, a boundary port takes the **Master** role if it is the CIST root port, and otherwise mirrors the CIST role. Boundary ports also fall back to RSTP or STP BPDUs when the peer is not an MSTP bridge.

#### Load Balancing Design

Two distribution switches (SW-D1, SW-D2) connect to an access switch (SW-A1) with one uplink each:

- **MSTI 1** carries VLANs 10 and 20, with SW-D1 as regional root.
- **MSTI 2** carries VLANs 30 and 40, with SW-D2 as regional root.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>MSTP Load Balancing with Two Instances (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">MSTP Load Balancing with Two Instances (svg_diagram)</text>
<line x1="260" y1="85" x2="460" y2="85" stroke="#333333" stroke-width="2" />
<line x1="300" y1="230" x2="200" y2="120" stroke="#333333" stroke-width="2" />
<line x1="420" y1="230" x2="520" y2="120" stroke="#333333" stroke-width="2" />
<rect x="90" y="50" width="170" height="70" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="175" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-D1</text>
<text x="175" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MSTI 1 root (prio 4096)</text>
<text x="175" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MSTI 2 backup (prio 8192)</text>
<rect x="460" y="50" width="170" height="70" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="545" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-D2</text>
<text x="545" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MSTI 2 root (prio 4096)</text>
<text x="545" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MSTI 1 backup (prio 8192)</text>
<rect x="275" y="230" width="170" height="50" rx="6" fill="#fef7e0" stroke="#333333" stroke-width="1.5" />
<text x="360" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">SW-A1 (access)</text>
<text x="360" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">priority 32768</text>
<text x="360" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">forwarding in both instances</text>
<text x="238" y="170" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#1e8449">MSTI 1: forwarding</text>
<text x="238" y="186" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">MSTI 2: blocked at SW-A1</text>
<text x="482" y="170" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">MSTI 1: blocked at SW-A1</text>
<text x="482" y="186" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="#1e8449">MSTI 2: forwarding</text>
<text x="20" y="306" font-family="Arial, sans-serif" font-size="11" fill="#555555">VLANs 10 and 20 are mapped to MSTI 1. VLANs 30 and 40 are mapped to MSTI 2.</text>
<text x="20" y="322" font-family="Arial, sans-serif" font-size="11" fill="#555555">Both uplinks carry traffic, each for a different VLAN group.</text>
</svg>

Each uplink is forwarding for one instance and discarding for the other, so both carry traffic. If one uplink fails, both VLAN groups converge onto the remaining link.

#### Interoperability

- An MST region interoperates with STP and RSTP bridges through the CST. The region appears as one bridge, and the outside bridge sees only RSTP or STP BPDUs on the boundary port.
- Some vendors provide a per-VLAN interoperation feature so an MST region can connect to that vendor's per-VLAN spanning tree. The MST region's CIST root must then be consistent with the per-VLAN roots, or the boundary port enters an inconsistent state. [Vendor-specific behavior.]

**Key Points**

- MSTP scales because one BPDU carries all instances, and the number of instances is small and independent of the number of VLANs.
- Region configuration must match exactly on every bridge in the region.
- A VLAN must exist in the topology of the instance it is mapped to. If a trunk that carries the VLAN is blocked in that instance's tree, the VLAN loses connectivity.

### Comparison

| Feature | STP | RSTP | MSTP |
| --- | --- | --- | --- |
| Standard | 802.1D-1998 | 802.1w, 802.1D-2004 | 802.1s, 802.1Q |
| BPDU version | 0 | 2 | 3 |
| Port states | 5 | 3 | 3 (per instance) |
| Port roles | Root, designated, non-designated | Adds alternate, backup | Adds master and boundary handling |
| Number of trees | 1 | 1 | CIST plus up to 64 MSTIs |
| BPDU origination | Root only, others relay | Every bridge on designated ports | Every bridge on designated ports |
| Failure detection | Max Age (20 s) | 3 missed Hellos (6 s), or link down | Same as RSTP |
| Typical recovery | 30–50 s | Milliseconds to seconds | Milliseconds to seconds per instance |
| Topology change reaction | Shortened MAC ageing | Immediate MAC flush | Immediate MAC flush, per instance |
| VLAN load balancing | No | No | Yes |
| Backward compatibility | Baseline | Falls back to STP per port | Interoperates with RSTP/STP through the CST |

### Protection Features

The following features are commonly available, although names and behavior are vendor-specific:

| Feature | Purpose | Risk if misused |
| --- | --- | --- |
| **Edge port (fast start)** | Immediate forwarding on end-device ports, no topology change | A loop through an edge port is not detected unless BPDU protection is on |
| **BPDU guard** | Disables an edge port when a BPDU arrives | An unintended shutdown if a small switch is legitimately attached |
| **BPDU filter** | Stops sending and processing BPDUs on a port | Removes loop protection on that port, so a loop can form |
| **Root guard** | Prevents a port from becoming a root port, so a rogue or misconfigured switch cannot take over as root | Can block a legitimately superior bridge |
| **Loop guard** | Keeps a port that stops receiving BPDUs from becoming designated and forwarding | Ports may stay inconsistent until BPDUs resume |
| **Unidirectional link detection** | Detects links where traffic flows in only one direction | Needs to be enabled on both ends |
| **Bridge assurance (BPDU on all ports)** | Sends BPDUs on all ports, including alternate ports, to detect unresponsive neighbors | Peer must support it, or the port is placed in an inconsistent state |

A unidirectional link is a classic cause of loops. If BPDUs stop arriving on a blocked port because the link works in only one direction, the bridge concludes the peer is gone, moves the port to designated, and starts forwarding. The port now forwards into a loop. Loop guard and unidirectional link detection address this.

### Industrial Network Design Guidance

**Where the STP family fits**

| Requirement | Suitable choice |
| --- | --- |
| Arbitrary mesh, plant backbone or enterprise-to-plant coupling | RSTP or MSTP |
| Multiple VLAN groups with load balancing | MSTP |
| Ring with recovery below a few hundred milliseconds | A ring protocol such as MRP, ERPS (G.8032), or a vendor ring protocol |
| Zero-recovery-time delivery | Parallel or seamless redundancy (PRP, HSR, IEEE 802.1CB) |

An application with a connection timeout of, say, 12 ms cannot tolerate even a good RSTP recovery. If recovery exceeds the timeout, the application sees a connection loss and adds its own restart time on top of the network recovery time.

**Design rules**

- **Set the root deliberately.** Configure a primary root (priority 4096) and a secondary root (priority 8192) at the network core or the center of the topology. Do not leave the choice to MAC addresses.
- **Use one path cost method** on every bridge, preferably the long method when links faster than 1 Gb/s exist.
- **Mark end-device ports as edge ports** (PLCs, drives, HMIs, I/O) and protect them with BPDU guard.
- **Keep the diameter within the timer assumptions.** The default timers assume a diameter of at most 7 bridges. In MSTP, the Max Hops value limits the diameter inside a region.
- **Do not run STP inside another redundancy protocol's ring** unless the vendor documents the interaction. Ring redundancy protocols and STP make independent blocking decisions, and interaction can cause unexpected blocking or loops. Disable STP on the ring ports, or use a documented coupling method.
- **Avoid unmanaged switches in redundant segments.** Many unmanaged switches flood BPDUs instead of consuming them, which makes the spanning tree see the wrong topology and hides loops.
- **Daisy-chained devices with embedded switches** typically do not run STP. Treat them as edge segments, and design the chain so it cannot connect back to the redundant network.
- **Keep VLAN-to-instance mapping identical** everywhere in an MST region, and document the region name and revision.
- **Test failover.** Pull cables and power off switches during commissioning, and measure recovery time against the application tolerance.

### Configuration Examples

The following are illustrative. Syntax is Cisco IOS-style and differs on other vendors' platforms.

**Rapid spanning tree with a deliberate root**



```
spanning-tree mode rapid-pvst
spanning-tree pathcost method long
spanning-tree vlan 10,20,30,40 priority 4096
!
interface GigabitEthernet1/0/10
 description PLC-01
 switchport mode access
 spanning-tree portfast
 spanning-tree bpduguard enable
!
interface GigabitEthernet1/0/48
 description Uplink-to-core
 spanning-tree link-type point-to-point
 spanning-tree guard loop
```

**MSTP on SW-D1 (root of MSTI 1, backup for MSTI 2)**



```
spanning-tree mode mst
spanning-tree pathcost method long
spanning-tree mst configuration
 name PLANT-A
 revision 1
 instance 1 vlan 10,20
 instance 2 vlan 30,40
exit
spanning-tree mst 0 priority 4096
spanning-tree mst 1 priority 4096
spanning-tree mst 2 priority 8192
```

On SW-D2, the same `spanning-tree mst configuration` block is used (name, revision, and mapping must be identical), and the priorities are swapped: MSTI 2 gets 4096 and MSTI 1 gets 8192.

**Linux bridge (kernel STP, legacy 802.1D behavior)**



```
ip link add br0 type bridge stp_state 1 priority 4096
ip link set eth0 master br0
ip link set eth1 master br0
ip link set br0 up
bridge -d link show
```

The kernel bridge implements classic STP. A user-space daemon such as mstpd is used to obtain RSTP or MSTP on Linux. [Verify support in your kernel and distribution.]

**Verification**

Common commands on Cisco-style platforms:



```
show spanning-tree summary
show spanning-tree root
show spanning-tree detail
show spanning-tree mst configuration
show spanning-tree mst 1
show spanning-tree inconsistentports
```

Representative MSTI status output (formatting varies by platform and software version):



```
##### MST1    vlans mapped:   10,20
Bridge        address 0011.2233.4401  priority      4097 (4096 sysid 1)
Root          this switch for MST1

Interface        Role Sts Cost      Prio.Nbr Type
---------------- ---- --- --------- -------- ----------------
Gi1/0/1          Desg FWD 20000     128.1    P2p
Gi1/0/2          Desg FWD 20000     128.2    P2p
```

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Check | Remedy |
| --- | --- | --- | --- |
| Broadcast storm, CPU high, links saturated | Loop, often from a failed BPDU exchange, an unmanaged switch, or a bridged patch cable | Interface counters, CPU load, spanning tree status | Remove the loop physically, enable storm control, identify why STP missed it |
| Loop after a link fault | Unidirectional link or BPDU loss on an alternate port | Neighbor BPDU timers, link diagnostics | Enable loop guard or unidirectional link detection |
| Unexpected root bridge | Default priorities, a new switch with a lower MAC or priority | `show spanning-tree root` | Set priorities deliberately, enable root guard on ports facing untrusted bridges |
| Frequent topology changes and unicast flooding | Flapping ports, end devices not set as edge ports | Topology change counters and the port that last triggered it | Configure edge ports, fix the flapping link |
| Slow convergence (30 s) on an RSTP network | Port on shared link, half-duplex mismatch, or STP neighbor forcing fallback | Link type, duplex, port protocol mode | Correct duplex, set link type, replace or upgrade the STP neighbor |
| Different bridges in different MST regions | Name, revision, or VLAN mapping mismatch | `show spanning-tree mst configuration` on each bridge | Align configuration; bump revision on all bridges together |
| VLAN loses connectivity after MSTP change | VLAN mapped to an instance whose tree blocks the only trunk carrying it | Instance mapping and per-instance port states | Allow the VLAN on all relevant trunks, or change the mapping |
| Inconsistent path selection | Mixed short and long path cost methods | Path cost method per bridge | Use one method everywhere |
| Redundant link never takes over | Alternate port never received BPDUs, or the blocked link is dead | Port status and BPDU counters on the alternate port | Test the blocked link, enable Bridge Assurance or loop guard |
| BPDUs delayed, bridge briefly forwards in a loop | Bridge CPU overloaded, BPDU starvation | CPU and control-plane counters | Reduce load, apply control-plane protection, limit storms |

**Common pitfalls**

- Assuming RSTP is always fast. It is fast only on point-to-point links between RSTP-capable bridges.
- Filtering BPDUs on ports that connect to other bridges, which silently removes loop protection.
- Changing MST revision or VLAN mapping on one bridge at a time, which splits the region mid-change.
- Ignoring the blocked links. A blocked port that has silently failed leaves the network with no working redundancy, and the first real failure becomes an outage.
- Relying on default timers in networks larger than the assumed diameter.

**Conclusion**

The STP family turns a physically meshed Layer 2 network into a loop-free tree and re-forms the tree after failures. STP is the timer-driven baseline, with 30 to 50 s recovery. RSTP replaces the timers with explicit proposal and agreement handshakes and adds alternate and backup ports for near-immediate failover. MSTP extends RSTP by mapping VLAN groups to multiple trees, so redundant links carry traffic and BPDU load stays small. In industrial networks, the family suits meshed backbones and IT/OT coupling points, while deterministic or zero-loss requirements are better served by ring and parallel-redundancy protocols. Correct results depend on deliberate root placement, uniform path cost and region configuration, edge-port and guard features, and failover testing. Recovery times quoted here are typical and vary with vendor implementation, topology, link types, and load.

**Related Topics**

- Ring redundancy protocols (MRP, ERPS G.8032, DLR) and how they interact with STP at coupling points
- Parallel and seamless redundancy (PRP, HSR, IEEE 802.1CB FRER)
- Per-VLAN spanning tree variants (PVST+, Rapid PVST+) and vendor interoperation
- Link aggregation (IEEE 802.1AX) and its interaction with spanning tree
- Shortest Path Bridging (IEEE 802.1aq) and TRILL as alternatives to spanning tree
- Broadcast storm control and loop detection
- Network availability metrics and failure modes
- VLAN design and trunk pruning for MSTP
- Commissioning and failover testing for redundant networks
- Gateway redundancy (VRRP, HSRP) above the Layer 2 domain