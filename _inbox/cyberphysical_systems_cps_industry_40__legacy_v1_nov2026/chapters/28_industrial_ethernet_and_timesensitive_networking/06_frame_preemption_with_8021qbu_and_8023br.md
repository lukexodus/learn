## Frame Preemption with 802.1Qbu and 802.3br

### Overview

**Frame preemption** lets a high-priority ("express") frame interrupt a low-priority ("preemptable") frame that is already on the wire. The preemptable frame is split into fragments, the express frame is sent, and the remaining fragments are sent afterwards. The receiver reassembles the original frame, so higher layers never see the fragmentation.

The mechanism is defined by two cooperating standards:

- **IEEE 802.3br (Interspersing Express Traffic, IET)** defines the link-level mechanism: the MAC Merge sublayer, the fragment (mPacket) format, the verification handshake, and the managed objects. It is now part of IEEE 802.3 (Clause 99).
- **IEEE 802.1Qbu (Frame Preemption)** defines the bridge-level behavior: which priorities are express or preemptable, the Hold/Release interface used by gate control, and the managed objects and YANG models. It is now part of IEEE 802.1Q-2018.

Both amendments were published in 2016. In Industry 4.0 cyber-physical systems, preemption allows servo or safety traffic to share a link with video, diagnostics, or engineering traffic without paying the cost of a full-size frame in the worst case.

**Key Points**

- Preemption removes the largest source of per-hop blocking: a maximum-size frame that is already being transmitted.
- It works on a single full-duplex point-to-point link, and both link partners must support it.
- There are only two classes, express and preemptable. An express frame is never preempted.
- Preemption is a local, per-link mechanism and does not itself need synchronized time. It is often combined with the Time-Aware Shaper (IEEE 802.1Qbv) to shrink guard bands.
- Every extra fragment costs 24 octets of overhead, so preemption trades a small amount of bandwidth for much lower blocking.

---

### Motivation: Non-Preemptive Blocking

Standard IEEE 802.1Q bridges use strict-priority transmission selection. A high-priority frame beats waiting lower-priority frames but cannot interrupt one already being transmitted. The worst-case blocking per hop is:

$$T_{block}=\frac{(L_{max}+20)\cdot 8}{R}$$

Here $L_{max}=1522$ octets (maximum VLAN-tagged frame), 20 octets is the preamble/SFD (8) plus inter-packet gap (12), and $R$ is the link rate. For a 1542-octet occupancy this gives 123.36 µs at 100 Mbit/s and 12.336 µs at 1 Gbit/s. The blocking accumulates over hops: five 1 Gbit/s hops add up to 61.68 µs of worst-case delay and jitter, which is too much for control loops with cycles of tens of microseconds.

Preemption reduces this to roughly the time of one small fragment plus overhead (derived below).

---

### Division of Labor Between the Standards

| Aspect | IEEE 802.3br (link level) | IEEE 802.1Qbu (bridge level) |
| --- | --- | --- |
| Scope | MAC Merge sublayer between the MACs and the PHY | Bridge port behavior and management |
| Defines | mPacket format, SMD codes, FRAG_COUNT, mCRC, verification, fragment size rules | Priority-to-express/preemptable assignment, Hold/Release requests, timing parameters |
| Management | `aMACMerge*` attributes (Clause 30 / 99) | `framePreemptionStatusTable`, `holdAdvance`, `releaseAdvance`, `preemptionActive`, `holdRequest` |
| Interaction with scheduling | Executes hold/release | Gate control issues Hold/Release (`SetAndHoldMAC`, `SetAndReleaseMAC`) |

---

### Architecture

A preemption-capable port contains two MAC instances, the **express MAC (eMAC)** and the **preemptable MAC (pMAC)**. The **MAC Merge sublayer** multiplexes them onto a single PHY and demultiplexes on receive. The PHY itself is unchanged.

```mermaid
flowchart TB
    subgraph Upper["Bridge relay / MAC client"]
        EQ["Express queues (for example TC7, TC6)"]
        PQ["Preemptable queues (for example TC0-TC5)"]
    end
    EQ --> EMAC["eMAC (express MAC)"]
    PQ --> PMAC["pMAC (preemptable MAC)"]
    EMAC --> MM["MAC Merge sublayer: fragmentation, SMD insertion, reassembly, verification"]
    PMAC --> MM
    MM --> RS["Reconciliation sublayer / MII"]
    RS --> PHY["Single PHY, full-duplex point-to-point link"]
    HOLD["Hold / Release requests from gate control"] -.-> MM
```

Preemption is active in the transmit direction only when all of the following hold:

1. The link is full duplex and point to point.
2. The local pMAC is enabled and transmit preemption is enabled.
3. The partner is known to support MAC Merge, either through a successful verification or because verification is disabled by configuration.

---

### mPacket Format

Each piece of a preemptable frame is carried in an **mPacket**. The mPackets of one frame are delimited by SMD (Start mPacket Delimiter) codes that replace the standard Ethernet SFD (`0xD5`).

| Code | Value | Meaning |
| --- | --- | --- |
| SMD-E | `0xD5` | Express frame (identical to the standard SFD) |
| SMD-S0 … S3 | `0xE6`, `0x4C`, `0x7F`, `0xB3` | Start of a preemptable frame, subscript is the frame number modulo 4 |
| SMD-C0 … C3 | `0x61`, `0x52`, `0x9E`, `0x2A` | Continuation of a preemptable frame |
| SMD-V | `0x07` | Verify mPacket |
| SMD-R | `0x19` | Response mPacket |

```text
Start mPacket (first fragment, or a whole preemptable frame)
| Preamble | SMD-Sx | mData: DA SA type payload ... | mCRC (non-final) or FCS (final) |

Continuation mPacket
| Preamble (shortened) | SMD-Cx | FRAG_COUNT | mData ... | mCRC (non-final) or FCS (final) |
```

- **FRAG_COUNT** is one octet that numbers the continuation fragments modulo 4, using the values `0xE6`, `0x4C`, `0x7F`, `0xB3`. The receiver uses it together with the SMD-Cx subscript to detect lost or misordered fragments.
- **mCRC** is a CRC-32 over a non-final fragment, deliberately distinguishable from a valid FCS. This tells the receiver whether an mPacket ended a fragment or a complete frame. The final fragment carries the original frame's FCS.
- When preemption is active, **every** preemptable frame is sent with an SMD-Sx, whether or not it is actually preempted.
- [Unverified] The preamble of a continuation mPacket is shortened so that preamble, SMD-Cx, and FRAG_COUNT together occupy 8 octets. Confirm the exact octet split in IEEE 802.3 Clause 99.
- A receiver without MAC Merge does not recognize SMD-S/C codes as an SFD and cannot decode these mPackets. This is why verification is needed before preemption is enabled.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="900" height="250" font-family="sans-serif" font-size="12">
<rect width="900" height="250" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Preempting One Frame on the Wire (svg_diagram)</text>
<text x="250" y="50" text-anchor="middle" fill="#222222">Express frame becomes ready</text>
<line x1="250" y1="54" x2="250" y2="68" stroke="#222222" stroke-width="1.5" />
<polygon points="245,66 255,66 250,74" fill="#222222" />
<rect x="20" y="78" width="858" height="26" fill="#f2f2f2" stroke="#cccccc" />
<rect x="20" y="78" width="300" height="26" fill="#4a7fd4" />
<text x="170" y="95" text-anchor="middle" fill="#ffffff">pMAC sends fragment 1</text>
<rect x="320" y="78" width="318" height="26" fill="#cfcfcf" />
<text x="479" y="95" text-anchor="middle" fill="#222222">pMAC held</text>
<rect x="638" y="78" width="240" height="26" fill="#4a7fd4" />
<text x="758" y="95" text-anchor="middle" fill="#ffffff">pMAC resumes</text>
<rect x="20" y="110" width="858" height="26" fill="#f2f2f2" stroke="#cccccc" />
<rect x="344" y="110" width="270" height="26" fill="#e07b39" />
<text x="479" y="127" text-anchor="middle" fill="#ffffff">eMAC sends express frame</text>
<rect x="20" y="148" width="70" height="40" fill="#777777" />
<text x="55" y="172" text-anchor="middle" font-size="10" fill="#ffffff">Pre+SMD-S0</text>
<rect x="90" y="148" width="190" height="40" fill="#4a7fd4" />
<text x="185" y="172" text-anchor="middle" fill="#ffffff">Fragment 1 (pMAC)</text>
<rect x="280" y="148" width="40" height="40" fill="#2f56a0" />
<text x="300" y="172" text-anchor="middle" font-size="10" fill="#ffffff">mCRC</text>
<rect x="320" y="148" width="24" height="40" fill="#eeeeee" stroke="#999999" />
<text x="332" y="172" text-anchor="middle" font-size="9" fill="#222222">IPG</text>
<rect x="344" y="148" width="70" height="40" fill="#b85c1c" />
<text x="379" y="172" text-anchor="middle" font-size="10" fill="#ffffff">Pre+SFD</text>
<rect x="414" y="148" width="160" height="40" fill="#e07b39" />
<text x="494" y="172" text-anchor="middle" fill="#ffffff">Express frame</text>
<rect x="574" y="148" width="40" height="40" fill="#b85c1c" />
<text x="594" y="172" text-anchor="middle" font-size="10" fill="#ffffff">FCS</text>
<rect x="614" y="148" width="24" height="40" fill="#eeeeee" stroke="#999999" />
<text x="626" y="172" text-anchor="middle" font-size="9" fill="#222222">IPG</text>
<rect x="638" y="148" width="90" height="40" fill="#7a5fb0" />
<text x="683" y="165" text-anchor="middle" font-size="10" fill="#ffffff">Pre+SMD-C0</text>
<text x="683" y="178" text-anchor="middle" font-size="10" fill="#ffffff">+FRAG_COUNT</text>
<rect x="728" y="148" width="150" height="40" fill="#4a7fd4" />
<text x="803" y="172" text-anchor="middle" fill="#ffffff">Fragment 2 + FCS</text>
<line x1="280" y1="78" x2="280" y2="196" stroke="#999999" stroke-dasharray="4 3" />
<line x1="638" y1="78" x2="638" y2="196" stroke="#999999" stroke-dasharray="4 3" />
<text x="280" y="212" text-anchor="middle" fill="#222222">Cut: mCRC ends fragment 1</text>
<text x="700" y="212" text-anchor="middle" fill="#222222">Resume: SMD-C0 and FRAG_COUNT</text>
<text x="450" y="238" text-anchor="middle" font-size="11" fill="#555555">Not to scale. Payload octets are unchanged; only per-fragment overhead is added.</text>
</svg>

---

### Fragmentation Rules

The rules below follow the commonly cited IEEE 802.3 Clause 99 behavior. Confirm the exact boundary conditions against the standard revision in use.

- **Minimum non-final fragment.** A non-final fragment carries at least 60 octets of data, so 64 octets with the 4-octet mCRC. The `aMACMergeAddFragSize` attribute (0 to 3) raises this to $64\cdot(1+a)$ octets including the mCRC.
- **Minimum remainder.** A frame is only preempted if at least 64 octets (including the FCS) remain to be sent.
- **Smallest preemptable frame.** For $a=0$ this is 124 octets. Shorter frames are sent whole.
- **Per-preemption cost.** Each additional fragment adds 24 octets: 12 inter-packet gap, 8 preamble/SMD (and FRAG_COUNT), and 4 mCRC.
- **No nesting.** Express frames are never fragmented, and only one preemptable frame can be in progress at a time. It must complete before the next preemptable frame starts.
- **Multiple preemptions.** One preemptable frame may be preempted several times, once per express frame, subject to the size rules.

#### Worst-Case Blocking with Preemption

The express frame is delayed longest in one of two situations:

- A non-preemptable frame of up to 123 octets (for $a=0$) has just started. The express frame waits for that frame plus its preamble and gap.
- A preemptable frame is at the earliest point where a cut is allowed. The express frame waits for the rest of the minimum fragment, the mCRC, and the gap, about 76 octets.

The first case dominates, which gives:

$$B_{pre}(a)=(123+64a+8+12)\ \text{octets}=143+64a\ \text{octets}\qquad T_{block}^{pre}=\frac{B_{pre}(a)\cdot 8}{R}$$

[Inference] This bound follows from the rules above and ignores PHY and bridge internal delays, which are device specific.

**Example**

```python
IPG = 12            # inter-packet gap, octets
PREAMBLE_SMD = 8    # preamble plus SFD/SMD, octets
MCRC = 4
MIN_FINAL = 64      # minimum remainder incl. FCS, octets
FRAG_OVERHEAD = IPG + PREAMBLE_SMD + MCRC   # 24 octets per extra fragment

def min_nonfinal_mdata(add_frag_size=0):
    return 64 * (1 + add_frag_size) - MCRC

def min_preemptable_frame(add_frag_size=0):
    return min_nonfinal_mdata(add_frag_size) + MIN_FINAL

def worst_case_blocking_octets(add_frag_size=0):
    # largest non-preemptable frame, plus its preamble and gap
    return (min_preemptable_frame(add_frag_size) - 1) + PREAMBLE_SMD + IPG

def to_us(octets, rate_bps):
    return octets * 8 / rate_bps * 1e6

def fragment_plan(frame_len, sent_when_ready, add_frag_size=0):
    """frame_len: octets from DA through FCS.
    sent_when_ready: octets already sent when the express frame is ready."""
    cut = max(sent_when_ready, min_nonfinal_mdata(add_frag_size))
    if frame_len - cut < MIN_FINAL:
        return None          # remainder too small, frame completes unpreempted
    return [cut, frame_len - cut]

print("addFrag minFrag minFrame blockOct us@100M us@1G")
for a in range(4):
    wc = worst_case_blocking_octets(a)
    print(a, min_nonfinal_mdata(a), min_preemptable_frame(a), wc,
          round(to_us(wc, 100e6), 2), round(to_us(wc, 1e9), 3))
print("none", "-", "-", 1542, round(to_us(1542, 100e6), 2), round(to_us(1542, 1e9), 3))

print(fragment_plan(1518, 700))
print(fragment_plan(1518, 30))
print(fragment_plan(1518, 1500))
```

**Output**



```
addFrag minFrag minFrame blockOct us@100M us@1G
0 60 124 143 11.44 1.144
1 124 188 207 16.56 1.656
2 188 252 271 21.68 2.168
3 252 316 335 26.8 2.68
none - - 1542 123.36 12.336
[700, 818]
[60, 1458]
None
```

With $a=0$, worst-case blocking drops by a factor of about 10.8 (1542 to 143 octets). For a 5-hop 1 Gbit/s path, the accumulated blocking falls from 61.68 µs to 5.72 µs, assuming every hop supports preemption.

#### Bandwidth Cost

For a frame of length $L$ octets preempted $n_p$ times, the link efficiency is:

$$\eta=\frac{L}{L+20+24\,n_p}$$

A 1518-octet frame has $\eta\approx98.70\%$ without preemption and $\approx97.18\%$ with one preemption. Each preemption costs 0.192 µs of link time at 1 Gbit/s.

---

### Receive-Side Reassembly

The receiving MAC Merge sublayer performs these steps:

1. It classifies each mPacket by its SMD. SMD-E mPackets go straight to the eMAC.
2. An SMD-Sx mPacket starts a new preemptable frame. If the previous frame is incomplete, it is discarded and counted as an error.
3. An SMD-Cx mPacket must match the current frame number and carry the next expected FRAG_COUNT. Otherwise the frame is discarded.
4. The sublayer checks the mCRC of non-final fragments and the FCS of the final fragment.
5. A complete frame is passed to the pMAC as an ordinary Ethernet frame.

Errors increment counters such as `aMACMergeFrameAssErrorCount` and `aMACMergeFrameSmdErrorCount`. Lost fragments therefore show up as lost frames, as they would on any Ethernet link.

---

### Verification Handshake

Because a non-supporting partner cannot decode mPackets, 802.3br defines a verification exchange before the transmitter activates preemption.

```mermaid
sequenceDiagram
    participant A as Port A (verify enabled)
    participant B as Port B (pMAC enabled)
    A->>B: Verify mPacket (SMD-V, minimum size)
    alt B supports MAC Merge
        B-->>A: Response mPacket (SMD-R)
        Note over A: Status SUCCEEDED, transmit preemption may activate
    else No response within verify time (up to 3 attempts)
        Note over A: Status FAILED, preemption stays off
    end
```

| Verification status | Meaning |
| --- | --- |
| UNKNOWN / INITIAL | Verification has not started, for example because the link is down |
| VERIFYING | A verify mPacket has been sent and the port is waiting for a response |
| SUCCEEDED | The partner responded and transmit preemption can be activated |
| FAILED | No valid response after the allowed attempts |
| DISABLED | Verification is switched off, so the operator asserts that the partner supports preemption |

The default wait per attempt (`aMACMergeVerifyTime`) is 10 ms, and the configurable range is 1 to 128 ms. Verification restarts whenever the link comes up. Disabling verification is safe only when both ends are known to support MAC Merge.

---

### Management Objects

**IEEE 802.3 (MAC Merge)**

| Attribute | Purpose |
| --- | --- |
| `aMACMergeSupport` | Capability: the port implements MAC Merge |
| `aMACMergeEnableTx` | Enables transmission of preemptable traffic via fragmentation |
| `aMACMergeVerifyDisableTx` | Disables the verification handshake |
| `aMACMergeStatusVerify` | Verification state (see table above) |
| `aMACMergeStatusTx` | Whether transmit preemption is currently active |
| `aMACMergeVerifyTime` | Wait per verification attempt, in ms |
| `aMACMergeAddFragSize` | Minimum non-final fragment size selector (0 to 3) |
| Counters | `aMACMergeFrameAssErrorCount`, `aMACMergeFrameSmdErrorCount`, `aMACMergeFrameAssOkCount`, `aMACMergeFragCountRx`, `aMACMergeFragCountTx`, `aMACMergeHoldCount` |

Capabilities and the fragment-size setting can be advertised to the link partner through the LLDP Additional Ethernet Capabilities TLV.

**IEEE 802.1Q (bridge level)**

| Object | Purpose |
| --- | --- |
| `framePreemptionStatusTable` | Per-priority assignment: express or preemptable |
| `holdAdvance` | Hardware-reported timing parameter that lets gate control issue the Hold request early enough |
| `releaseAdvance` | Timing parameter for issuing the Release request so preemptable traffic resumes promptly |
| `preemptionActive` | True when preemption is operational on the port |
| `holdRequest` | Current Hold/Release request state |

The `ieee802-dot1q-preemption` YANG module exposes these objects over NETCONF/RESTCONF. Node names and nesting vary by revision and vendor.

```json
{
  "ietf-interfaces:interfaces": {
    "interface": [{
      "name": "swp1",
      "ieee802-dot1q-preemption:frame-preemption-parameters": {
        "frame-preemption-status-table": [
          { "priority": 7, "frame-preemption-status": "express" },
          { "priority": 6, "frame-preemption-status": "express" },
          { "priority": 0, "frame-preemption-status": "preemptable" }
        ]
      }
    }]
  }
}
```

This snippet is illustrative. Check the target device's YANG models for exact names.

---

### Traffic Class Assignment

A typical industrial assignment keeps the express set small and bounded:

| PCP / TC | Traffic | MAC |
| --- | --- | --- |
| 7 | Isochronous motion control, cyclic I/O | Express |
| 6 | Safety, alarms, network control (including time-sync messages) | Express |
| 3 to 5 | Streaming, vision, bulk diagnostics | Preemptable |
| 0 to 2 | Best effort, engineering, IT traffic | Preemptable |

Express frames can still delay each other, and a large volume of express traffic can starve the preemptable classes. Preemption bounds interference from preemptable traffic only. Express traffic still needs shaping, scheduling, or policing.

---

### Combining Preemption with the Time-Aware Shaper

IEEE 802.1Qbv defines the **Time-Aware Shaper**, which opens and closes per-queue transmission gates according to a repeating **Gate Control List (GCL)**. Without preemption, a **guard band** is required before every protected window so that a frame already in transmission does not spill into it:

$$T_{gb}^{no\text{-}pre}=\frac{(L_{max}+20)\cdot 8}{R}\qquad T_{gb}^{pre}\approx\frac{(143+64a)\cdot 8}{R}$$

In the GCL, two operations connect the shaper to the MAC Merge sublayer: `SetAndHoldMAC` pauses the pMAC and `SetAndReleaseMAC` lets it resume. The bridge issues the Hold request early enough, by the `holdAdvance` amount, that the express window starts on an idle MAC. The exact internal timing is implementation specific.

| # | Operation | Gate states | Interval | Purpose |
| --- | --- | --- | --- | --- |
| 0 | `SetAndHoldMAC` | `0x80` | 100 µs | Express window for TC7, pMAC held |
| 1 | `SetAndReleaseMAC` | `0x7F` | 400 µs | Preemptable and best-effort traffic |

**Example**

Consider a 500 µs cycle on a 1 Gbit/s port with four protected windows per cycle:

- Without preemption, guard bands cost $4\cdot12.336=49.344$ µs, or 9.87% of the cycle.
- With preemption ($a=0$), they cost about $4\cdot1.144=4.576$ µs, or 0.92%.

The saving is about 8.95% of link capacity.

---

### Configuration on Linux

Linux exposes MAC Merge through `ethtool` (kernel and `ethtool` 6.7 or later) and per-class assignment through the `fp` option of the `taprio` qdisc. Hardware support and exact syntax depend on the NIC driver and the `iproute2` version.

```bash
# Show MAC Merge capabilities and state
ethtool --show-mm eth0

# Enable the pMAC, verification, and preemptable transmission
ethtool --set-mm eth0 pmac-enabled on tx-enabled on verify-enabled on \
    verify-time 10 tx-min-frag-size 60
```

Assign traffic classes and a schedule. Here TC2 is express and TC0 and TC1 are preemptable:

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 3 \
    map 0 0 0 0 0 0 1 2 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 \
    base-time 1000000000000 \
    sched-entry S 04 100000 \
    sched-entry S 03 400000 \
    flags 0x2 \
    fp P P E \
    clockid CLOCK_TAI
```

The `taprio` schedule syntax also provides `H` (set-and-hold) and `R` (set-and-release) entry commands that correspond to the Qbv operations above, where the driver supports them.

**Output** (illustrative; field names and values vary by version and hardware)



```
MAC Merge layer state for eth0:
pMAC enabled: on
TX enabled: on
TX active: on
TX minimum fragment size: 60
RX minimum fragment size: 60
Verify enabled: on
Verify time: 10
Max verify time: 128
Verification status: SUCCEEDED
```

---

### Interaction with Other TSN Mechanisms

| Mechanism | Relationship |
| --- | --- |
| IEEE 802.1Qbv (Time-Aware Shaper) | Uses Hold/Release to shrink guard bands and protect express windows |
| IEEE 802.1AS (gPTP) | Supplies the common time base that Qbv needs. Preemption itself is local to a link and does not need synchronized time |
| IEEE 802.1Qci (Per-Stream Filtering and Policing) | Prevents misbehaving express streams from overloading the express class |
| IEEE 802.1CB (Frame Replication and Elimination) | Replicated streams can use express classes on each path |
| IEEE 802.1Qav (Credit-Based Shaper) | Can shape classes that remain preemptable |
| IEEE 802.1Qcc | Configuration architecture where a central controller may assign classes and schedules |

Whether preemption is mandatory or optional in a given industrial TSN profile is profile specific, so check the current profile text.

---

### Verification and Troubleshooting

1. **Check verification status.** A status of FAILED or INITIAL usually means the partner lacks support, the link is half duplex, or verification is disabled on one side only.
2. **Check class assignment.** If every class is express, nothing is preemptable and no benefit results. If critical traffic is mapped to a preemptable class, it gains nothing.
3. **Check fragment size settings.** A larger `addFragSize` on the receiver than the transmitter honors can cause fragments to be rejected. Confirm both ends agree.
4. **Use counters.** Rising assembly or SMD error counters indicate lost fragments, link errors, or a mismatched partner.
5. **Capture correctly.** Standard host captures show reassembled frames, because fragmentation is hidden by the MAC Merge sublayer. Observing mPackets needs a TSN-aware analyzer or tap.
6. **Re-verify after link events.** Verification restarts on link-up, so a flapping link repeatedly interrupts preemption.
7. **Mixed networks.** A hop without preemption support falls back to full-frame blocking, so worst-case analysis must use $T_{block}$ for that hop.

---

### Limitations and Trade-offs

- Only two classes exist, and express frames cannot be preempted by anything.
- Frames shorter than 124 octets (for $a=0$) cannot be preempted, and a remainder under 64 octets prevents a cut.
- Each preemption adds 24 octets of overhead, which matters if preemption is frequent.
- Both link partners and their PHY/MAC combination must support MAC Merge, and support varies between devices.
- The blocking bound improves but does not reach zero. Deterministic windows still need scheduling.
- Debugging is harder because fragments are invisible to ordinary host tools.

**Conclusion**

IEEE 802.3br and IEEE 802.1Qbu together allow a link to interleave express frames into preemptable frames at fragment boundaries. This cuts per-hop blocking from a full maximum-size frame time to roughly a small fixed number of octet times, and it shrinks the guard bands required by the Time-Aware Shaper. The price is 24 octets of overhead per extra fragment, a verification step, and the requirement that both ends of every link support the feature. Used with express-class shaping and a Qbv schedule, it gives industrial networks low, bounded latency without dedicating separate links to critical traffic.

**Related Topics**

- IEEE 802.1Qbv Time-Aware Shaper and Gate Control Lists
- IEEE 802.1AS (gPTP) time synchronization
- IEEE 802.1Qci Per-Stream Filtering and Policing
- IEEE 802.1CB Frame Replication and Elimination for Reliability
- IEEE 802.1Qcc centralized configuration, CUC and CNC
- Credit-Based Shaper (802.1Qav) and Asynchronous Traffic Shaping (802.1Qcr)
- Worst-case latency analysis with network calculus for TSN
- Hardware testing of MAC Merge with TSN analyzers
- IEC/IEEE 60802 TSN profile for industrial automation
- Linux `ethtool` MAC Merge and `taprio` offload