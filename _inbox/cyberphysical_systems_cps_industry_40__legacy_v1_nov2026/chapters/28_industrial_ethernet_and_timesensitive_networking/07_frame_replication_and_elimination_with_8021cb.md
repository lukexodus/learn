## Frame Replication and Elimination with 802.1CB

### Overview

**IEEE 802.1CB, Frame Replication and Elimination for Reliability (FRER)**, protects critical streams by sending duplicate copies of each frame over separate paths and discarding the duplicates at a merge point. If one copy is lost, because of a link failure, a bridge failure, or a bit error, another copy still arrives, so there is no failover delay and no retransmission. This is called **seamless redundancy**.

The standard was published in 2017 and is a stand-alone standard rather than part of IEEE 802.1Q. Related amendments exist for extended stream identification and for YANG management [Unverified: confirm current amendment numbers and titles, such as 802.1CBdb and 802.1CBcv]. In Industry 4.0 cyber-physical systems, FRER is used for motion control, safety signals, and process-critical I/O, where a recovery time of tens or hundreds of milliseconds would stop a machine.

**Key Points**

- FRER works per stream. Only frames identified as part of a protected stream are replicated.
- Each frame gets a 16-bit **sequence number**, carried in a 6-octet **R-tag**. The receiver uses it to recognize copies of the same frame.
- Replication happens at a **splitting point** (talker or first bridge). Elimination happens at a **merge point** (last bridge or listener).
- Recovery time after a path failure is zero, because the other path was already carrying the traffic.
- FRER does not need synchronized time. It is often combined with scheduling (IEEE 802.1Qbv) and policing (IEEE 802.1Qci), which do.
- The protection is only as good as the path disjointness. Shared links or bridges are common-mode failures.

---

### Motivation and Fault Model

Conventional Ethernet redundancy reacts after a failure. Rapid Spanning Tree Protocol (RSTP) typically converges in a time range of up to seconds, and the Media Redundancy Protocol (MRP) ring protocol is typically specified at hundreds of milliseconds down to about 10 ms depending on profile [Inference: figures vary by implementation and topology]. Frames in flight during that interval are lost. Industrial control loops with cycle times of 250 µs to a few milliseconds may tolerate only a few consecutive lost frames before a watchdog trips.

FRER avoids the interval entirely.

| Failure | Protected by FRER? |
| --- | --- |
| Random frame loss (bit error, buffer drop) on one path | Yes |
| Link or cable failure on one path | Yes |
| Bridge failure on one path | Yes |
| Failure of a shared (common-mode) link, bridge, or power supply | No |
| Failure of the talker or listener itself | No |
| A faulty talker emitting wrong data | No (the copies are consistently wrong) |
| Lost frames on both paths within the same history window | No |

---

### Terminology

| Term | Meaning |
| --- | --- |
| Stream | A unidirectional flow of frames from one talker to one or more listeners, identified by a `stream_handle` |
| Compound stream | The end-to-end stream before splitting and after merging, as the application sees it |
| Member stream | One of the copies of a compound stream, carried over one path |
| Sequence number | A 16-bit per-stream counter, incremented for every frame of the compound stream |
| Splitting point | The node that creates the member streams |
| Merge point | The node where member streams are combined and duplicates are removed |
| Relay-based FRER | Replication and elimination performed in bridges, so end stations need no FRER support |
| End-station FRER | The talker replicates and the listener eliminates |

---

### Functional Architecture

IEEE 802.1CB specifies a set of functions that are combined in a node according to its role.

| Function | Role | Typical location |
| --- | --- | --- |
| Stream identification | Maps a received frame to a `stream_handle` using fields such as destination MAC and VLAN, and may rewrite them on output | Every FRER-aware port |
| Sequence generation | Assigns the next sequence number from a per-stream counter | Talker or first bridge |
| Sequence encode/decode | Writes the sequence number into an R-tag, or reads and removes it | Ports at the stream boundary |
| Stream splitting | Copies one stream into several member streams on different output ports or identities | Splitting point |
| Individual recovery | Removes duplicates inside a single member stream, before merging | Merge point (optional) |
| Sequence recovery | Removes duplicates across member streams using the sequence number | Merge point |
| Latent error detection | Watches for a path that has silently stopped delivering frames | Merge point |

```mermaid
flowchart LR
    T["Talker (end station)"] --> S1["Bridge S1: sequence generation, R-tag insertion, stream splitting"]
    S1 -- "member stream A (VLAN 100)" --> S2["Bridge S2"]
    S1 -- "member stream B (VLAN 200)" --> S3["Bridge S3"]
    S2 --> S4["Bridge S4: sequence recovery, duplicate elimination, R-tag removal"]
    S3 --> S4
    S4 --> L["Listener (end station)"]
```

```mermaid
flowchart TB
    subgraph TX["Splitting point (transmit side)"]
        A1["Frame arrives"] --> A2["Stream identification (stream_handle)"]
        A2 --> A3["Sequence generation"]
        A3 --> A4["Sequence encode (insert R-tag)"]
        A4 --> A5["Stream splitting"]
        A5 --> A6["Output port / identity A"]
        A5 --> A7["Output port / identity B"]
    end
    subgraph RX["Merge point (receive side)"]
        B1["Member stream A frames"] --> B3["Stream identification and sequence decode"]
        B2["Member stream B frames"] --> B3
        B3 --> B4["Individual recovery (per member stream)"]
        B4 --> B5["Sequence recovery (merged)"]
        B5 --> B6["Forward one copy, optionally remove R-tag"]
    end
```

Intermediate bridges that sit on the member paths do not need FRER. They forward each member stream like any other stream, using its destination address and VLAN, but they must forward the R-tag unchanged and support the 6 octets of extra frame length.

---

### Topologies and Placement

| Pattern | Description | Notes |
| --- | --- | --- |
| Relay-based | First bridge sequences and splits, last bridge recovers and strips the tag | Works with legacy end stations that are unaware of FRER |
| End-station based | Talker adds the R-tag and replicates, listener eliminates | Covers the full path, including the edge links |
| Ring | Two member streams travel in opposite directions around the ring | Common in factory lines, tolerant of one break |
| Ladder or dual-homed | Two disjoint rails, with the end station attached to both | Typical for dual-NIC controllers |
| Partial | FRER only on the most failure-prone section | Cheaper but leaves unprotected segments |

A frame sent through two disjoint paths is protected only between the splitting and merge points. If a relay-based design replicates at the first bridge, the link between the talker and that bridge is a single point of failure.

---

### Stream Identification

Stream identification assigns each received frame to a stream. IEEE 802.1CB defines several identification types:

| Type | Fields examined | Use |
| --- | --- | --- |
| Null stream identification | Destination MAC address, VLAN ID | Default for streams that already have a unique DA and VLAN |
| Source MAC and VLAN stream identification | Source MAC address, VLAN ID | Streams distinguished by source |
| Active destination MAC and VLAN stream identification | Destination MAC and VLAN, with the ability to rewrite them | Give each member stream a distinct VLAN or address so it follows its own path |
| IP stream identification | IP addresses, ports, protocol | Added by an amendment for IP-based flows [Unverified: confirm in the current amendment text] |

A common technique is to split one stream into two member streams that differ only in VLAN ID (for example 100 and 200), with each VLAN mapped by static forwarding entries onto one of the disjoint paths.

The `stream_handle` is an integer that other mechanisms reuse. For example, IEEE 802.1Qci (Per-Stream Filtering and Policing, which filters and meters frames per stream) and IEEE 802.1Qbv (the Time-Aware Shaper, which opens and closes queue gates on a schedule) both key off it.

---

### Sequence Generation and the R-tag

The sequence generation function keeps a counter per stream. It stamps each outgoing frame with the current value and increments it modulo $2^{16}$. All member copies of a frame carry the same sequence number.

The **R-tag** has a VLAN-tag-like layout and is placed after any VLAN tags, immediately before the original EtherType:

| Field | Size | Value |
| --- | --- | --- |
| R-tag EtherType | 2 octets | `0xF1C1` |
| Reserved | 2 octets | Zero on transmit, ignored on receive |
| Sequence number | 2 octets | 16-bit counter |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 190" width="900" height="190" font-family="sans-serif" font-size="12">
<rect width="900" height="190" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">VLAN-Tagged Frame with R-tag (svg_diagram)</text>
<rect x="20" y="60" width="70" height="40" fill="#777777" />
<text x="55" y="84" text-anchor="middle" fill="#ffffff">DA (6)</text>
<rect x="90" y="60" width="70" height="40" fill="#777777" />
<text x="125" y="84" text-anchor="middle" fill="#ffffff">SA (6)</text>
<rect x="160" y="60" width="70" height="40" fill="#4a7fd4" />
<text x="195" y="84" text-anchor="middle" fill="#ffffff">VLAN (4)</text>
<rect x="230" y="60" width="60" height="40" fill="#e07b39" />
<text x="260" y="78" text-anchor="middle" font-size="11" fill="#ffffff">Type</text>
<text x="260" y="92" text-anchor="middle" font-size="11" fill="#ffffff">0xF1C1</text>
<rect x="290" y="60" width="60" height="40" fill="#e07b39" />
<text x="320" y="84" text-anchor="middle" font-size="11" fill="#ffffff">Reserved</text>
<rect x="350" y="60" width="60" height="40" fill="#e07b39" />
<text x="380" y="78" text-anchor="middle" font-size="11" fill="#ffffff">Sequence</text>
<text x="380" y="92" text-anchor="middle" font-size="11" fill="#ffffff">number</text>
<rect x="410" y="60" width="60" height="40" fill="#4f9d73" />
<text x="440" y="84" text-anchor="middle" fill="#ffffff">Type (2)</text>
<rect x="470" y="60" width="300" height="40" fill="#cfcfcf" />
<text x="620" y="84" text-anchor="middle" fill="#222222">Payload</text>
<rect x="770" y="60" width="70" height="40" fill="#777777" />
<text x="805" y="84" text-anchor="middle" fill="#ffffff">FCS (4)</text>
<line x1="230" y1="112" x2="410" y2="112" stroke="#222222" />
<line x1="230" y1="108" x2="230" y2="116" stroke="#222222" />
<line x1="410" y1="108" x2="410" y2="116" stroke="#222222" />
<text x="320" y="132" text-anchor="middle" fill="#222222">R-tag (6 octets)</text>
<text x="450" y="170" text-anchor="middle" font-size="11" fill="#555555">Not to scale. The original EtherType follows the R-tag; octet counts shown in parentheses.</text>
</svg>

Other encodings of the same sequence number are defined for interworking: the HSR tag (EtherType `0x892F`, placed after the MAC addresses) and the PRP Redundancy Control Trailer (a trailer ending in the suffix `0x88FB`). The sequence encode/decode function can translate between them.

**Example**

The following Python code inserts and removes an R-tag in a raw Ethernet frame.

```python
import struct

RTAG_ETHERTYPE = 0xF1C1
VLAN_TPIDS = (b"\x81\x00", b"\x88\xa8")

def _tag_offset(frame: bytes) -> int:
    off = 12                       # after DA and SA
    while frame[off:off + 2] in VLAN_TPIDS:
        off += 4                   # skip each VLAN tag (TPID + TCI)
    return off

def add_rtag(frame: bytes, seq: int) -> bytes:
    off = _tag_offset(frame)
    rtag = struct.pack("!HHH", RTAG_ETHERTYPE, 0, seq & 0xFFFF)
    return frame[:off] + rtag + frame[off:]

def parse_rtag(frame: bytes):
    off = _tag_offset(frame)
    if struct.unpack("!H", frame[off:off + 2])[0] != RTAG_ETHERTYPE:
        return None, frame
    seq = struct.unpack("!H", frame[off + 4:off + 6])[0]
    return seq, frame[:off] + frame[off + 6:]

frame = bytes.fromhex(
    "010203040506" "0a0b0c0d0e0f"   # DA, SA
    "8100" "e064"                    # VLAN TPID, TCI (PCP 7, VID 100)
    "88b5"                           # EtherType (local experimental)
) + b"PAYLOAD"

tagged = add_rtag(frame, 0x0102)
print(tagged.hex(" "))
seq, stripped = parse_rtag(tagged)
print(seq, stripped == frame)
```

**Output**



```
01 02 03 04 05 06 0a 0b 0c 0d 0e 0f 81 00 e0 64 f1 c1 00 00 01 02 88 b5 50 41 59 4c 4f 41 44
258 True
```

The frame check sequence (FCS) is omitted here. A real implementation recomputes it after the tag is inserted or removed.

---

### Stream Splitting

Stream splitting duplicates each tagged frame onto two or more member streams. Each member stream must follow a different path, so the splitting function typically does one or both of the following:

- Sends the copies out of different physical ports.
- Uses active stream identification to give each copy a different destination address or VLAN ID, so that static forwarding entries steer each copy onto its own path.

Unless the member streams are kept apart by VLAN or by static forwarding entries, replicated frames can be flooded or can create loops. In practice, FRER deployments disable dynamic MAC learning and flooding for the member streams, or confine them with VLAN configuration and static filtering database entries.

---

### Sequence Recovery

The sequence recovery function receives frames from all member streams and forwards the first copy of each sequence number. Two algorithms are defined.

#### Vector Recovery Algorithm

The vector algorithm tolerates out-of-order arrival. It keeps:

- `RecovSeqNum`: the highest sequence number accepted so far.
- A **history vector** of $H$ bits (`frerSeqRcvyHistoryLength`): bit $i$ is set if sequence number $\mathrm{RecovSeqNum}-i$ has already been passed on.

For each frame with sequence number $s$, compute the signed difference in modulo $2^{16}$ arithmetic:

$$\Delta=\operatorname{signed}_{16}\left(s-\mathrm{RecovSeqNum}\right)$$

| Condition | Verdict |
| --- | --- |
| Recovery in "take any" state (after reset) | Pass, adopt $s$ as `RecovSeqNum` |
| $\Delta\ge H$ or $\Delta\le -H$ | Discard as a **rogue** packet |
| $0<\Delta<H$ | Pass, shift the history by $\Delta$, set bit 0, update `RecovSeqNum` |
| $-H<\Delta\le 0$ and bit $-\Delta$ set | Discard as a **duplicate** |
| $-H<\Delta\le 0$ and bit $-\Delta$ clear | Pass as **out of order**, set the bit |

The structure follows the standard's Vector Recovery Algorithm. Confirm the exact boundary conditions against the standard revision in use.

```mermaid
flowchart TD
    A["Frame with sequence number s"] --> B{"Recovery in take-any state?"}
    B -- yes --> C["RecovSeqNum = s, history = 1, PASS"]
    B -- no --> D["delta = signed16(s - RecovSeqNum)"]
    D --> E{"delta >= H or delta <= -H ?"}
    E -- yes --> F["DISCARD (rogue)"]
    E -- no --> G{"delta > 0 ?"}
    G -- yes --> H["Shift history by delta, set bit 0, RecovSeqNum = s, PASS"]
    G -- no --> I{"History bit (-delta) already set?"}
    I -- yes --> J["DISCARD (duplicate)"]
    I -- no --> K["Set history bit (-delta), PASS (out of order)"]
```

#### Match Recovery Algorithm

The match algorithm stores only the last passed sequence number. A frame whose number equals it is discarded, and any other frame is passed and becomes the new reference. It is cheaper than the vector algorithm, but it cannot cope with reordering: if a late copy of an older frame arrives after a newer one, it is passed and corrupts the reference, which can let later duplicates through. It is therefore only suitable when frames of each member stream arrive in order and the path skew is small.

#### Reset and Timeout

If no frame arrives for `frerSeqRcvyResetMsec`, the recovery function resets and returns to the "take any" state. This lets the stream resume cleanly when a talker restarts and its sequence counter begins again from a different value. The timeout should be:

- Longer than the largest normal gap between frames of the stream, including the time needed to ride out a path failure.
- Short enough that a restarted talker is not treated as a source of rogue frames for long.

Frames that arrive without an R-tag are handled according to the `frerSeqRcvyTakeNoSequence` parameter, which controls whether they are passed or counted and dropped.

**Example**

The following Python code implements the vector algorithm and runs it on two member streams, A and B. Frame 4 is lost on path A, frame 7 on path B, and frame 9 on path A. Path B delivers frame 9 after frame 10 has already arrived on path A. The final frame has a corrupted sequence number.

```python
class VectorRecovery:
    def __init__(self, history_len=8):
        self.h = history_len
        self.mask = (1 << history_len) - 1
        self.passed = self.duplicates = self.out_of_order = self.rogue = 0
        self.reset()

    def reset(self):
        self.recov = None      # RecovSeqNum, None means "take any"
        self.history = 0       # bit i set: sequence (recov - i) was already passed

    def accept(self, seq):
        if self.recov is None:
            self.recov, self.history = seq, 1
            self.passed += 1
            return "PASS (first)"
        delta = (seq - self.recov) & 0xFFFF
        if delta >= 0x8000:
            delta -= 0x10000
        if delta >= self.h or delta <= -self.h:
            self.rogue += 1
            return "DISCARD (rogue)"
        if delta > 0:
            self.history = ((self.history \<\< delta) | 1) & self.mask
            self.recov = seq
            self.passed += 1
            return "PASS"
        if (self.history \>\> -delta) & 1:
            self.duplicates += 1
            return "DISCARD (duplicate)"
        self.history |= 1 << -delta
        self.out_of_order += 1
        self.passed += 1
        return "PASS (out of order)"

    def stats(self):
        return {"passed": self.passed, "duplicates": self.duplicates,
                "out_of_order": self.out_of_order, "rogue": self.rogue}

rx = VectorRecovery(history_len=8)
arrivals = [("A", 0), ("B", 0), ("A", 1), ("B", 1), ("A", 2), ("B", 2),
            ("A", 3), ("B", 3), ("B", 4), ("A", 5), ("B", 5), ("A", 6),
            ("B", 6), ("A", 7), ("A", 8), ("B", 8), ("A", 10), ("B", 9),
            ("B", 10), ("A", 200)]
for path, seq in arrivals:
    print(f"{path}{seq}: {rx.accept(seq)}")
print(rx.stats())
```

**Output**



```
A0: PASS (first)
B0: DISCARD (duplicate)
A1: PASS
B1: DISCARD (duplicate)
A2: PASS
B2: DISCARD (duplicate)
A3: PASS
B3: DISCARD (duplicate)
B4: PASS
A5: PASS
B5: DISCARD (duplicate)
A6: PASS
B6: DISCARD (duplicate)
A7: PASS
A8: PASS
B8: DISCARD (duplicate)
A10: PASS
B9: PASS (out of order)
B10: DISCARD (duplicate)
A200: DISCARD (rogue)
{'passed': 11, 'duplicates': 8, 'out_of_order': 1, 'rogue': 1}
```

Eleven frames (0 to 10) are delivered exactly once, even though each path lost frames. Frames passed out of order are also counted in `passed`.

---

### Individual Recovery and Latent Error Detection

**Individual recovery** runs the recovery algorithm separately on each member stream before the streams are merged. It discards duplicates that appear within one member stream (for example, caused by upstream replication or loops) and gives per-path counters.

**Latent error detection** addresses a subtle problem: with two paths, if one path silently stops delivering frames, the application sees nothing wrong, because the other path still delivers everything. The network has lost its redundancy and the next failure will cause an outage. Latent error detection monitors this by comparing counters over a period. In a healthy network with $N$ member streams, each passed frame is accompanied by about $N-1$ discarded duplicates, so a persistent shortfall in discards indicates that a path has gone quiet. When the shortfall exceeds a configured threshold, the node raises a latent error, which a network management system can act on. The recovery function can also be reset when a latent error is flagged. Parameter names and exact thresholds are defined in the standard's management objects.

Typical counters exposed per recovery function (names follow the standard's MIB and may vary by vendor):

| Counter | Meaning |
| --- | --- |
| `frerCpsSeqRcvyPassedPackets` | Frames forwarded |
| `frerCpsSeqRcvyDiscardedPackets` | Duplicates discarded |
| `frerCpsSeqRcvyOutOfOrderPackets` | Frames passed out of order |
| `frerCpsSeqRcvyRoguePackets` | Frames discarded for implausible sequence numbers |
| `frerCpsSeqRcvyTaglessPackets` | Frames received without an R-tag |
| `frerCpsSeqRcvyResets` | Recovery resets, for example by timeout |
| `frerCpsSeqRcvyLatentErrorResets` | Resets triggered by latent error detection |

---

### Dimensioning

#### History Length and Path Skew

The history window must cover the largest time difference between the arrival of the fastest and slowest copy, plus any reordering within a member stream. For a stream with period $T$:

$$H\ \ge\ \left\lceil\frac{\Delta t_{skew}}{T}\right\rceil+n_{reorder}+m$$

where $\Delta t_{skew}$ is the maximum latency difference between member streams, $n_{reorder}$ is the maximum number of frames that can overtake one another within a stream, and $m$ is a safety margin. $H$ must stay well below half of the sequence space ($2^{15}$), because the signed difference cannot distinguish older from newer frames beyond that range.

#### Sequence Number Wrap

The 16-bit counter wraps after $65536\cdot T$. Recovery is unaffected by wrap-around because it uses modulo arithmetic, but a wrap interval shorter than the reset or latent-error time constants needs care.

**Example**

```python
import math

def history_length(max_skew_us, period_us, reorder_frames=0, margin=2):
    return math.ceil(max_skew_us / period_us) + reorder_frames + margin

def wrap_time_s(period_us):
    return 65536 * period_us / 1e6

print(history_length(900, 250, reorder_frames=1))
for T in (31.25, 125, 250, 1000):
    print(f"T = {T:>7} us -> wraps every {wrap_time_s(T):.3f} s")
```

**Output**



```
7
T =   31.25 us -> wraps every 2.048 s
T =     125 us -> wraps every 8.192 s
T =     250 us -> wraps every 16.384 s
T =    1000 us -> wraps every 65.536 s
```

#### Bandwidth

Each member stream consumes bandwidth on its own path, so the total network load is multiplied by the number of paths. The R-tag adds 6 octets per frame. For a stream with a 128-octet payload and VLAN tag sent every 250 µs:

- Frame on the wire: 14 (DA, SA, EtherType) + 4 (VLAN) + 6 (R-tag) + 128 + 4 (FCS) + 20 (preamble and inter-frame gap) = 176 octets, which takes 1.408 µs at 1 Gbit/s (1.36 µs without the R-tag).
- Load per path: $176\cdot 8/250\ \mu s=5.632$ Mbit/s.
- Total with two member streams: 11.264 Mbit/s.

The R-tag also increases the maximum frame size by 6 octets. Check that every bridge on the path accepts the larger frame.

#### Latency and Jitter

The listener receives the first copy of each frame, so end-to-end latency is the minimum of the member stream latencies. When the faster path fails, latency steps up to that of the slower path. The design must therefore guarantee the latency requirement on each member stream individually, not just on the faster one.

---

### Reliability Analysis

If the member streams fail independently, the probability that a frame is lost on all $N$ paths is the product of the per-path loss probabilities:

$$P_{loss}=\prod_{i=1}^{N}p_i$$

For $h$ hops with per-hop loss probability $q$, the per-path loss is:

$$p=1-(1-q)^h\approx h\,q$$

Path availability combines in the same way:

$$A=1-\prod_{i=1}^{N}(1-A_i)$$

| Paths $N$ | Residual frame loss ($q=10^{-6}$, $h=6$) | Availability ($A_i=0.999$) |
| --- | --- | --- |
| 1 | $\approx6\times10^{-6}$ | 99.9% (about 8.76 h downtime per year) |
| 2 | $\approx3.6\times10^{-11}$ | 99.9999% (about 31.5 s per year) |
| 3 | $\approx2.2\times10^{-16}$ | 99.9999999% |

These figures assume statistically independent paths. Shared links, shared bridges, shared power, and correlated congestion reduce the gain, so path disjointness has to be engineered and verified. Failures hidden by redundancy accumulate unless latent error detection is monitored.

---

### Management and Configuration

#### Workflow

1. Select maximally disjoint paths for the stream, using topology knowledge or a Path Computation Element.
2. Assign a `stream_handle` and identification rule at each FRER-aware port.
3. At the splitting point, configure sequence generation, R-tag insertion, and stream splitting. Give each member stream its own VLAN or output port.
4. Install static forwarding entries for each member stream on every intermediate bridge, and disable learning and flooding for them.
5. Configure schedule windows (Qbv) and per-stream policing (Qci) for each member stream on its path.
6. At the merge point, configure sequence recovery (algorithm, history length, reset timeout) and latent error detection.
7. Validate by disconnecting each path in turn while watching the counters and the application.

In the IEEE 802.1Qcc user/network configuration model, a talker can ask the Centralized Network Configuration (CNC) entity to provision redundancy by requesting a number of seamless trees. The CNC then computes the paths and pushes the configuration to the bridges.

#### YANG (illustrative)

The FRER and stream identification YANG modules expose these functions over NETCONF or RESTCONF. The sketch below shows the general structure only. Node names, nesting, and identifiers vary by module revision and vendor, so check the target device's YANG models.

```json
{
  "ieee802-dot1cb-stream-identification:stream-identity": [
    {
      "index": 1,
      "handle": 10,
      "null-stream-identification": {
        "destination-address": "01-00-5e-00-00-10",
        "tagged": "tagged",
        "vlan": 100
      }
    }
  ],
  "ieee802-dot1cb-frer:frer": {
    "sequence-generation": [
      { "index": 1, "stream": [10], "direction-out-facing": true }
    ],
    "sequence-recovery": [
      {
        "index": 1,
        "stream": [10],
        "algorithm": "vector",
        "history-length": 16,
        "reset-timeout": 100,
        "individual-recovery": true
      }
    ]
  }
}
```

Mainline Linux has no generic FRER configuration interface [Unverified: this may have changed in recent kernels]. FRER is generally configured through bridge vendor tooling or through NETCONF on devices with hardware support.

---

### Interworking with PRP and HSR

IEC 62439-3 defines two older zero-recovery-time protocols, and IEEE 802.1CB generalizes their ideas.

| Protocol | Topology | Sequence field | Typical use |
| --- | --- | --- | --- |
| FRER (IEEE 802.1CB) | Arbitrary topologies, per stream | R-tag (`0xF1C1`) | Converged TSN networks |
| PRP (Parallel Redundancy Protocol) | Two independent parallel LANs | Trailer (RCT, suffix `0x88FB`) | Dual-LAN installations, substations |
| HSR (High-availability Seamless Redundancy) | Ring, frames sent both ways | HSR tag (`0x892F`) after the MAC addresses | Ring-wired devices |
| MRP (Media Redundancy Protocol) | Ring, with a blocked port | None | Recovery by topology change, not duplication |

PRP and HSR apply to all traffic on a port, while FRER selects streams individually, which saves bandwidth because only critical streams are duplicated. The sequence encode/decode function can read and write the HSR and PRP encodings, so a FRER domain can interconnect with an HSR ring or a PRP network.

---

### Interaction with Other TSN Mechanisms

| Mechanism | Relationship to FRER |
| --- | --- |
| IEEE 802.1AS (gPTP) | Provides synchronized time for scheduling. FRER itself does not require it |
| IEEE 802.1Qbv (Time-Aware Shaper) | Each member stream needs its own gate windows on its own path, and the different path latencies determine the skew the recovery history must absorb |
| IEEE 802.1Qbu / 802.3br (frame preemption) | Lets express frames interrupt preemptable frames, which reduces blocking on each path |
| IEEE 802.1Qci (per-stream filtering and policing) | Limits each member stream to its contract and filters out rogue frames before they reach recovery. It complements the rogue-frame check in recovery |
| IEEE 802.1Qcc | Configuration architecture in which the CNC computes disjoint paths and distributes FRER and schedule settings |
| IEEE 802.1Qca | Path control and reservation, which can compute explicit trees for member streams [Unverified: confirm applicability to the target deployment] |

Whether FRER is required or optional in a given industrial TSN profile, such as IEC/IEEE 60802, depends on the profile text [Unverified: check the current profile revision].

---

### Verification and Troubleshooting

1. **Check path disjointness.** Trace each member stream hop by hop and confirm that no link, bridge, or power domain is shared.
2. **Check recovery counters.** In a healthy network the discarded-duplicates counter should grow at about $(N-1)$ times the passed counter. A near-zero discard count means a path is not delivering.
3. **Watch rogue and tagless counters.** Rising rogue counts suggest a history length that is too small for the path skew, or a talker restart without recovery reset. Tagless counts suggest a missing sequence encode function or a misconfigured identification rule.
4. **Look for MAC table flapping.** If member streams share a VLAN and learning is enabled, bridges may learn the talker's address on alternating ports. Use static entries for stream VLANs.
5. **Check frame size.** Frames that were at the maximum size before tagging can exceed the limit by 6 octets and be dropped.
6. **Inject failures.** Disconnect each path in turn and confirm that the application sees no loss. Also confirm that latent error detection raises an alarm.
7. **Check for loops.** Unconstrained replication can create broadcast storms. Confirm that member stream forwarding is restricted to the intended ports.

---

### Limitations and Trade-offs

- **Bandwidth multiplication.** Each member stream reserves bandwidth on its path, so the cost scales with the number of paths and the number of protected streams.
- **Path diversity is required.** Without disjoint paths the redundancy is partly or wholly illusory, and many installed networks have limited physical diversity.
- **Configuration effort.** Stream identification, static forwarding, scheduling, and recovery must be set consistently on every node, usually with CNC support.
- **Hidden degradation.** A failed path goes unnoticed unless latent error detection or counter monitoring is in place.
- **Hardware support varies.** The number of supported streams, recovery functions, and history length depends on the silicon, so check device data sheets.
- **Latency step on failure.** The delivered latency rises to that of the slower path when the faster one fails.
- **Not a security mechanism.** Sequence numbers are not authenticated, so a malicious sender could inject frames. Policing and network access control are separate concerns.

**Conclusion**

IEEE 802.1CB gives Ethernet seamless redundancy for individual streams. The splitting point numbers each frame with a sequence number in an R-tag and sends copies over disjoint paths, and the merge point runs a recovery algorithm that forwards the first copy of each frame and discards the rest. The result is zero recovery time after a single failure and a residual frame loss that falls roughly as the product of the per-path loss probabilities. The gain depends on genuinely independent paths, on a history window that covers the path skew, on static forwarding that keeps member streams apart, and on monitoring that exposes silent path failures. In converged industrial networks it is typically combined with time-aware scheduling and per-stream policing, so that every member stream also has bounded latency.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper scheduling per member stream
- IEEE 802.1Qci Per-Stream Filtering and Policing
- IEEE 802.1Qcc CUC and CNC configuration with seamless trees
- IEEE 802.1AS (gPTP) time synchronization
- Frame preemption with IEEE 802.1Qbu and IEEE 802.3br
- PRP and HSR (IEC 62439-3) and interworking with FRER
- Disjoint path computation for redundant stream routing
- FRER YANG models and NETCONF provisioning
- Reliability and availability modeling of redundant industrial networks
- IEC/IEEE 60802 TSN profile for industrial automation