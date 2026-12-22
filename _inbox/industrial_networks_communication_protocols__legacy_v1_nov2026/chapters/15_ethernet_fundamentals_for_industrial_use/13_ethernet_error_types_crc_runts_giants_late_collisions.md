## Ethernet Error Types: CRC, Runts, Giants, Late Collisions


### Overview

Ethernet error counters are the most direct diagnostic evidence of physical-layer and link-layer health. Four error classes appear on nearly every managed switch, NIC, and industrial device: **CRC errors** (frame check sequence failures), **runts** (frames shorter than the minimum), **giants** (frames longer than the maximum), and **late collisions** (collisions detected after the collision window has passed). Each class points to a different set of root causes, from electromagnetic interference and damaged cables to duplex mismatches and misconfigured frame sizes.

In industrial networks, these counters matter more than in office environments. Cyclic real-time traffic such as PROFINET RT, EtherNet/IP implicit I/O, and EtherCAT tolerates very few lost frames before a watchdog expires. Plants also combine electrically noisy equipment (variable frequency drives, welders, contactors), long cable runs, field-assembled connectors, and a mix of legacy and modern devices. A counter that increments slowly may be the earliest warning of a failing connector or a shield grounding fault, long before a production stop.

**Key Points**

- Every error type is counted at the **receiver**. The device reporting the error is usually not the device causing it, so the fault lies on the link, the cable, or the far-end transmitter.
- CRC errors indicate frames that arrived corrupted. Runts and giants are frames with an invalid length. Late collisions occur only on half-duplex links.
- On a modern full-duplex switched network, collisions should not exist at all. Any collision or late-collision counter that increments indicates a duplex mismatch or a legacy half-duplex segment.
- Error counters are cumulative since the last reset, so a nonzero value is meaningful only as a **rate** over time or as a delta between two readings.
- Errors have to be correlated with link events (speed changes, flaps), traffic load, and environmental events (drive start-up, welding cycles).
- Counter names and behavior vary by vendor, driver, and chipset, so verify against the specific device documentation.

### Ethernet Frame Validity Rules

A received frame is accepted by the MAC layer only if it satisfies several structural rules defined in IEEE 802.3.

| Rule | Value | Notes |
| --- | --- | --- |
| Minimum frame size (destination MAC through FCS) | 64 bytes | Shorter payloads are padded to 46 bytes (42 bytes when a VLAN tag is present) |
| Maximum frame size, untagged | 1518 bytes | 1500-byte payload |
| Maximum frame size, with one 802.1Q tag | 1522 bytes | 1500-byte payload plus 4-byte tag |
| Frame size must be a whole number of octets | Multiple of 8 bits | Violations are counted as alignment errors |
| FCS | 32-bit CRC over destination MAC through payload | Mismatch means the frame is discarded |
| Preamble and SFD | 8 bytes (not part of frame size) | Not included in the 64 to 1518 byte count |
| Inter-frame gap | 96 bit times (12 bytes) | Not part of the frame |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-labelledby="ft_t ft_d">
<title id="ft_t">Ethernet Frame Size Classification (svg_diagram)</title>
<desc id="ft_d">A horizontal scale of frame sizes showing runt frames below 64 bytes, valid frames from 64 to 1518 bytes, baby giants up to 1522 bytes with VLAN tag, and giants above the maximum.</desc>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Ethernet Frame Size Classification (svg_diagram)</text>
<rect x="40" y="60" width="140" height="50" fill="#f4b6b6" stroke="#555555" />
<text x="110" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Runt / fragment</text>
<text x="110" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">below 64 B</text>
<rect x="180" y="60" width="360" height="50" fill="#cfe8cf" stroke="#555555" />
<text x="360" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Valid frame (if FCS is good)</text>
<text x="360" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">64 to 1518 B untagged</text>
<rect x="540" y="60" width="50" height="50" fill="#f6d7a7" stroke="#555555" />
<text x="565" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Tag</text>
<text x="565" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">1522 B</text>
<rect x="590" y="60" width="150" height="50" fill="#f4b6b6" stroke="#555555" />
<text x="665" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Giant / oversize</text>
<text x="665" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">above port maximum</text>
<line x1="180" y1="120" x2="180" y2="136" stroke="#555555" />
<text x="180" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">64 B</text>
<line x1="540" y1="120" x2="540" y2="136" stroke="#555555" />
<text x="540" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">1518 B</text>
<line x1="590" y1="120" x2="590" y2="136" stroke="#555555" />
<text x="590" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">1522 B</text>
<text x="40" y="190" font-family="Arial, sans-serif" font-size="12" fill="#111111">Classification by receiver:</text>
<text x="40" y="212" font-family="Arial, sans-serif" font-size="11" fill="#333333">Short + good FCS = undersize (a well-formed but short frame)</text>
<text x="40" y="230" font-family="Arial, sans-serif" font-size="11" fill="#333333">Short + bad FCS = fragment (usually a collision remnant on half duplex, or a truncated frame)</text>
<text x="40" y="248" font-family="Arial, sans-serif" font-size="11" fill="#333333">Long + good FCS = oversize or giant (often jumbo frames or tags exceeding the port limit)</text>
<text x="40" y="266" font-family="Arial, sans-serif" font-size="11" fill="#333333">Long + bad FCS = jabber (a transmitter sending continuously beyond the allowed time)</text>
<text x="40" y="294" font-family="Arial, sans-serif" font-size="11" fill="#333333">Exact counter names differ by vendor: check the device MIB or data sheet.</text>
</svg>

#### Terminology Differences

Different vendors and standards use overlapping names. The following mapping is typical but not universal. [Unverified] Some switches count only one of these as "runts" or "giants".

| Term | Typical Meaning |
| --- | --- |
| Runt | Frame shorter than 64 bytes with a valid or invalid FCS (vendor-dependent) |
| Undersize (RMON etherStatsUndersizePkts) | Frame shorter than 64 bytes with a good FCS |
| Fragment (RMON etherStatsFragments) | Frame shorter than 64 bytes with a bad FCS or alignment error |
| Giant / oversize (RMON etherStatsOversizePkts) | Frame longer than the maximum with a good FCS |
| Jabber (RMON etherStatsJabbers) | Frame longer than the maximum with a bad FCS, or a transmission exceeding the jabber timer |
| CRC / FCS error | Frame with an FCS that does not match the received data |
| Alignment error | FCS error on a frame that also has a non-integral number of octets |
| Late collision | Collision detected after the 512th bit time (after 64 bytes transmitted) |

### CRC (FCS) Errors

#### How the Frame Check Sequence Works

The sender computes a 32-bit cyclic redundancy check over the destination address, source address, VLAN tag (if present), type/length field, and payload, then appends it as the FCS. The receiver recomputes the same value and compares it. A mismatch means one or more bits changed in transit.

Ethernet uses the CRC-32 generator polynomial:

$$G(x) = x^{32} + x^{26} + x^{23} + x^{22} + x^{16} + x^{12} + x^{11} + x^{10} + x^{8} + x^{7} + x^{5} + x^{4} + x^{2} + x + 1$$

The sender treats the frame bits as a polynomial $M(x)$, appends 32 zero bits, divides by $G(x)$, and transmits the remainder as the FCS. The receiver divides the whole received frame (data plus FCS) by $G(x)$, and a correct frame yields a fixed remainder, so any other value means an error.

A CRC-32 detects all burst errors up to 32 bits long, all odd-numbered bit errors (the polynomial has the factor $x+1$ [Inference: this is a property of the standard CRC-32 polynomial used for Ethernet]), and detects random error patterns with probability of about $1 - 2^{-32}$. The remaining probability that a corrupted frame passes the CRC is roughly:

$$P_{undetected} \approx 2^{-32} \approx 2.3 \times 10^{-10}$$

The CRC is not a security mechanism. It detects accidental corruption, not tampering.

#### Behavior of a Switch

| Switching Mode | Handling of a Frame with a Bad FCS |
| --- | --- |
| Store-and-forward | The switch buffers the whole frame, verifies the FCS, and discards a bad frame. The error is counted on the ingress port, and the corruption is contained |
| Cut-through | Forwarding starts before the FCS arrives, so the bad frame may already be partly transmitted. Many implementations then abort or corrupt the egress frame's FCS to cause the next receiver to drop it [Unverified: implementation-specific]. The error appears on the ingress port and possibly on downstream ports |
| Fragment-free | Checks the first 64 bytes only, so a bad FCS later in the frame can propagate |

In cut-through networks, a single faulty link can generate CRC counters on several downstream ports, so locate the **first** (upstream) port where the counter began, which is the one nearest to the actual fault.

#### Causes of CRC Errors

| Cause | Typical Pattern | Notes |
| --- | --- | --- |
| Electromagnetic interference (EMI) | Bursts correlated with drive start/stop, welding, or contactor switching | Unshielded cable near power conductors, poor shield termination |
| Damaged or substandard cable | Constant slow increments | Kinked, crushed, or rodent-damaged cable. Category rating below the link speed. Over-length runs (above 100 m on twisted pair) |
| Poor connector termination | Intermittent, worse with vibration | Field-assembled RJ45 or M12 with poorly crimped, untwisted, or badly seated conductors |
| Crosstalk and return loss | Higher at gigabit speeds | Split pairs, excessive untwist at the connector, wrong pin assignment |
| Ground loops and shield problems | Noise on the shield or common-mode currents | Shield grounded at both ends with a large potential difference, or not grounded at all |
| Faulty NIC, PHY, or SFP | Constant or load-dependent | A failing transceiver or a marginal power supply to the PHY |
| Dirty or damaged fiber | Low optical power, rising errors | Contaminated connector end-face, excessive bend radius, aged transceiver |
| Duplex mismatch | CRC and runt errors on the half-duplex side, late collisions | See the late collision section |
| Auto-negotiation failure | Link comes up at a wrong speed or duplex | Forced setting on one side only |
| Speed/media mismatch | Garbage or high error counts | Incompatible link partners or bad media converters |
| Software or driver faults | Rare, device-specific | Check firmware, offload settings, and driver versions |

#### Link Quality and Bit Error Rate

For a bit error probability $p_b$ (assuming independent errors), the probability that a frame of $L$ bytes arrives with at least one bit error is:

$$P_f = 1 - (1 - p_b)^{8L} \approx 8\,L\,p_b$$

The expected CRC error rate on a link carrying $F$ frames per second is:

$$\text{errors per second} \approx F \cdot P_f$$

**Example**

A PROFINET RT cycle of 1 ms sends 1000 frames per second in each direction per device. Take 128-byte frames and a bit error rate $p_b = 10^{-9}$ (a poor but not failed link).

- $P_f \approx 8 \times 128 \times 10^{-9} \approx 1.0 \times 10^{-6}$
- Errors per second $\approx 1000 \times 1.0 \times 10^{-6} = 1.0 \times 10^{-3}$, about one lost frame every 1000 s (roughly 17 minutes)

If the device's watchdog tolerates three consecutive lost cycles, random independent errors at this rate are survivable. Burst errors from EMI, where many consecutive frames are corrupted together, are not, and cause connection loss. This is why error **patterns** (bursts versus steady trickle) matter as much as the total count.

A healthy copper link is expected to have a bit error rate far below $10^{-12}$ [Inference]. The IEEE 802.3 PHY specifications target a BER no worse than $10^{-12}$ for most twisted-pair PHY types. In practice, a healthy link should show **zero** CRC errors over days.

**Python verification**

```python
def frame_error_probability(ber: float, frame_bytes: int) -> float:
    return 1.0 - (1.0 - ber) ** (8 * frame_bytes)

for ber in (1e-12, 1e-10, 1e-9, 1e-7):
    for size in (64, 128, 1518):
        pf = frame_error_probability(ber, size)
        per_sec = 1000 * pf                 # 1000 frames/s cyclic traffic
        print(f"BER {ber:.0e}  frame {size:>4} B  P_f {pf:.2e}  "
              f"errors/s @1000 fps {per_sec:.2e}  one error every {1/per_sec:,.0f} s")
```

**Output**

```text
BER 1e-12  frame   64 B  P_f 5.12e-10  errors/s @1000 fps 5.12e-07  one error every 1,953,125 s
BER 1e-12  frame  128 B  P_f 1.02e-09  errors/s @1000 fps 1.02e-06  one error every 976,563 s
BER 1e-12  frame 1518 B  P_f 1.21e-08  errors/s @1000 fps 1.21e-05  one error every 82,345 s
BER 1e-10  frame   64 B  P_f 5.12e-08  errors/s @1000 fps 5.12e-05  one error every 19,531 s
BER 1e-10  frame  128 B  P_f 1.02e-07  errors/s @1000 fps 1.02e-04  one error every 9,766 s
BER 1e-10  frame 1518 B  P_f 1.21e-06  errors/s @1000 fps 1.21e-03  one error every 823 s
BER 1e-09  frame   64 B  P_f 5.12e-07  errors/s @1000 fps 5.12e-04  one error every 1,953 s
BER 1e-09  frame  128 B  P_f 1.02e-06  errors/s @1000 fps 1.02e-03  one error every 977 s
BER 1e-09  frame 1518 B  P_f 1.21e-05  errors/s @1000 fps 1.21e-02  one error every 82 s
BER 1e-07  frame   64 B  P_f 5.12e-05  errors/s @1000 fps 5.12e-02  one error every 20 s
BER 1e-07  frame  128 B  P_f 1.02e-04  errors/s @1000 fps 1.02e-03  one error every 10 s
```

Note: the last printed row above uses the formula for the stated parameters, and values are rounded. Re-run the script to obtain exact figures.

#### Diagnosing CRC Errors

1. Read the counter twice, a known interval apart, and compute the rate. Reset or snapshot counters before testing.
2. Identify which end of the link reports the errors. Errors on the receiver of port A mean frames **from** port B's transmitter (or the medium) were corrupted.
3. Check whether errors occur in both directions. Errors in one direction only suggest a pair-specific or transmitter-specific fault. Errors in both directions suggest the cable or a shared noise source.
4. Correlate with events: machine cycle, drive operation, lighting or HVAC switching, and temperature.
5. Check link speed and duplex on both ends.
6. Inspect and re-terminate connectors. Replace the patch cord with a known-good cable.
7. Use a cable tester or certifier (wire map, length, attenuation, NEXT, return loss) and check shield continuity.
8. Review routing: separate data cables from power cables, cross them at right angles, and observe the segregation distances from the installation guideline (for example PROFINET and ISO/IEC 11801 or EN 50174 recommendations).
9. For fiber, measure optical power and clean the connectors. Many SFPs expose digital optical monitoring (DOM/DDM) values for transmit and receive power.
10. If a given port or device consistently produces errors with a good cable, swap the device or port to isolate the fault.

### Runts and Undersize Frames

#### Definition

A **runt** is a frame shorter than the 64-byte minimum. The minimum exists so that, on half-duplex Ethernet, the sender is still transmitting when a collision from the farthest station returns. A valid sender always pads short payloads to reach 64 bytes.

The minimum frame length is tied to the slot time and the maximum collision domain diameter:

$$L_{min} \ge R \cdot t_{slot}, \qquad t_{slot} = 512\ \text{bit times (10 and 100 Mb/s)}$$



$$L_{min} = 512\ \text{bits} = 64\ \text{bytes}$$

A collision is always detected by the sending station, **within** its first 64 bytes of transmission, so the resulting aborted transmission is short. The aborted remnant is a runt (fragment).

#### Runt Categories

| Category | Characteristics | Typical Cause |
| --- | --- | --- |
| Collision fragment | Short, bad FCS, usually below 64 bytes, preceded by a jam pattern | Normal on half-duplex hubs and shared segments. A **normal** event, not a fault, when the rate is low |
| Truncated frame | Short because the signal was cut | Cable fault, intermittent connector, power problem at the transmitter, link flap during transmission |
| Undersize frame with valid FCS | Short but internally consistent | A faulty or non-compliant NIC that does not pad, or a software or driver bug |
| Runt created by a switch | Short frame with a good or bad FCS | Failing switch silicon or a cut-through abort [Unverified: vendor-specific] |
| VLAN tag stripping error | A tagged frame that is padded incorrectly after tag removal | Some old bridges or drivers [Inference] |

#### Causes in Industrial Networks

- **Duplex mismatch:** the half-duplex side of a mismatched link detects collisions as the full-duplex side transmits at will, generating runt fragments and late collisions on the half-duplex end.
- **Residual hubs or repeaters:** shared-medium segments create collision fragments by design.
- **Failing PHY, connector, or cable** that cuts frames short.
- **Non-compliant embedded devices** (custom or prototype network stacks) that send frames without padding.
- **Packet corruption** that shortens the frame during decoding, for example loss of the end-of-stream delimiter on 100BASE-TX.
- **Link flaps:** a link that drops in the middle of a frame leaves a truncated fragment.

#### Switch Behavior

A switch always discards runts and does not forward them. Corrupted fragments are counted on the ingress port. The counter name varies: runts, undersize, fragments, or short frames.

**Example**

A drive's embedded switch port shows 4,200 runt frames and 13 late collisions over one day, with no CRC errors elsewhere. The upstream switch port is forced to 100 Mb/s full duplex while the drive's port is set to auto-negotiate. This pattern (runts and late collisions on one end, and CRC or FCS errors on the full-duplex end) is the signature of a duplex mismatch, which is discussed below.

### Giants, Oversize Frames, and Jabber

#### Definition

A **giant** (also oversize) frame exceeds the maximum frame size accepted by the receiving port. The default limit is 1518 bytes untagged, or 1522 bytes with a VLAN tag. A port configured for jumbo frames accepts larger frames, such as 9216 bytes.

The behavior of the receiver depends on the configuration: a port without jumbo support drops any frame above its limit and increments a giant, oversize, or too-long counter.

A **jabber** event is a distinct fault: a transmitter sending an excessively long frame or continuous data beyond the jabber timer (a time window of about 20 to 150 ms in IEEE 802.3, where a MAC must detect and cut off transmission). It typically results from a failing NIC or PHY, and is far more serious than a one-off oversize frame.

#### Causes

| Cause | Mechanism | Typical Evidence |
| --- | --- | --- |
| Jumbo frame sent to a standard-MTU port | A host with MTU 9000 sends frames above the switch maximum | Giants increment under bulk transfers only. Ping works, large transfers hang |
| Added tags or trailers | 802.1Q (4 bytes), QinQ (8), MACsec (up to about 32), PRP trailer (6), HSR tag (6) enlarge a full-size frame | Giants appear only when full-size frames are sent on redundant or tagged paths |
| MTU inconsistency across devices | Some hops allow larger frames than others | Failures depend on the path or VLAN |
| Tunnel or VPN overhead | Encapsulation adds bytes to an MTU-sized inner frame | Large payloads fail while small ones work |
| Faulty transmitter or jabbering node | Continuous or oversized transmission | Giants or jabber with CRC errors and often total link failure. Often affects a whole segment |
| Corrupted length field | A damaged EtherType/length value misinterpreted by the receiver | Rare, sporadic, usually with a bad FCS |
| Missing end-of-frame detection | A PHY fails to detect the end of the frame | Frames appear to merge or run on, producing over-long frames with bad FCS |
| Misconfigured software | Applications or drivers setting wrong sizes | Reproducible with a specific application |

#### Industrial Relevance

- Redundancy mechanisms such as PRP and HSR (IEC 62439-3) add a 6-byte tag or trailer, so a maximum-size standard frame can exceed 1518 bytes. Devices and switches in these networks must accept slightly larger frames, or the payload must be limited. [Inference] Check the device data sheets for the supported maximum frame size in redundancy mode.
- Embedded MACs in low-cost field devices sometimes accept only 1518 bytes even when a VLAN tag is added, resulting in silent drops of tagged full-size frames. [Inference]
- Machine-vision and storage VLANs often use jumbo frames, so one mismatched uplink can cause difficult-to-diagnose stalls.

**Example**

A vision camera streams with 9000-byte packets to a server through two switches. Switch A is configured with a maximum frame size of 9216 bytes. Switch B is left at 1522 bytes. The camera works at startup (small control packets) and then freezes during streaming. Switch B's ingress port counts one giant per frame.

- Observed: ping succeeds, `ping -M do -s 8972` fails, and the giant counter on Switch B rises at the stream rate.
- Fix: raise Switch B's system MTU or maximum frame size to at least 9216 bytes, and verify all paths, including backup links.

### Late Collisions

#### Collision Mechanics (Half Duplex)

In half-duplex CSMA/CD, a station transmits only when the medium is idle and monitors for collisions while sending. If it detects a collision, it stops, sends a jam signal, and retries after a random backoff. A collision is expected to be detected **within the slot time** of 512 bit times (51.2 µs at 10 Mb/s, 5.12 µs at 100 Mb/s), measured from the start of transmission.

A **late collision** is a collision detected **after** the first 512 bits (64 bytes, including the preamble, depending on the counting convention) of a frame have already been sent. By then, the sender considers the frame successfully transmitted and the MAC does **not** retry it, so the frame is lost at the MAC layer and recovery depends on higher layers (TCP retransmission, application timeouts, or a lost cyclic frame).

$$t_{detect,max} = 2\,t_{prop} + t_{repeaters} \le t_{slot}$$

The collision domain size therefore has to keep the round-trip time within the slot time. A late collision means this condition is violated or that the other station was not following CSMA/CD at all.

```mermaid
sequenceDiagram
    participant A as Station A (half duplex, CSMA/CD)
    participant L as Link
    participant B as Station B (full duplex, ignores carrier)
    A->>L: Starts transmitting (frame at time 0)
    Note over A: Within slot time (512 bit times): a collision would be normal and retried
    A->>L: Continues transmitting beyond 64 bytes
    B->>L: Transmits at will (full duplex does not wait for the medium)
    L-->>A: Collision detected after 64 bytes
    Note over A: Late collision: MAC does not retry the frame
    Note over A: Counters: late collision, runt or fragment, collision
    Note over B: Sees a frame truncated by A's jam: CRC or alignment error
```

#### Normal Collisions Versus Late Collisions

| Type | Detected | MAC Action | Interpretation |
| --- | --- | --- | --- |
| Early (normal) collision | Within the first 512 bits | Jam, backoff, retry up to 16 attempts | Normal on shared half-duplex segments. Counted as collisions |
| Excessive collisions | After 16 failed attempts | Frame dropped | Heavy contention or a faulty node |
| **Late collision** | After 512 bits | No retry, frame lost | Always a fault: duplex mismatch, excess cable length, too many repeaters, faulty NIC |
| Multiple or single collision (counters) | Within the slot time | Retried | Normal on half duplex, none expected on full duplex |

The backoff algorithm after a normal collision chooses a random delay from $0 \ldots 2^{k}-1$ slot times, where $k = \min(n, 10)$ and $n$ is the number of attempts so far. The frame is discarded after 16 attempts.

#### Causes

| Cause | Mechanism | Notes |
| --- | --- | --- |
| **Duplex mismatch** (the most common cause) | One end is half duplex and the other full duplex. The full-duplex side transmits without checking for traffic | See next section |
| Cable length beyond the limit | Round-trip delay exceeds the slot time | Over 100 m of twisted pair, or too many cascaded repeaters in a collision domain |
| Too many repeaters or hubs | Added repeater delay breaks the timing budget | 10 Mb/s: more than four repeaters. 100 Mb/s: more than two Class II repeaters |
| Mixed media timing violation | Fiber and copper segments exceeding the diameter limit | Check the collision domain diameter rules |
| Faulty NIC or PHY | Collision detection or carrier sense failure | Device transmits regardless of carrier |
| Non-compliant device | Does not defer or listen properly | Embedded stacks, prototypes |
| Misconfigured auto-negotiation | Forced settings on one side | Parallel detection defaults to half duplex |

Late collisions cannot occur on a correctly operating full-duplex link, because full duplex disables carrier sense and collision detection. A counter that increments on a link believed to be full duplex indicates that the link is not actually operating in full duplex.

#### Duplex Mismatch

Auto-negotiation (IEEE 802.3 Clause 28) exchanges the capabilities of both link partners, so a link with auto-negotiation enabled at both ends selects the highest common speed and duplex. If one side is **forced** to a speed and duplex (auto-negotiation disabled), it stops sending negotiation pulses. The other side, still auto-negotiating, can detect the speed by parallel detection (from the link pulses or signal), but it **cannot detect duplex**, and by specification falls back to **half duplex** at 10 and 100 Mb/s.

| Port A Setting | Port B Setting | Result |
| --- | --- | --- |
| Auto | Auto | Highest common speed and duplex (normal) |
| Forced 100 full | Forced 100 full | 100 full duplex (acceptable, though it prevents Auto MDI/MDI-X on many devices) |
| Forced 100 full | Auto | A: 100 full. B: 100 **half**. **Duplex mismatch** |
| Forced 100 half | Auto | Both 100 half. Consistent, but inefficient |
| Forced 10 | Auto | B detects 10 Mb/s and falls back to half. Mismatch if A is forced full |
| Auto | Forced 1000 | Gigabit Ethernet requires auto-negotiation (1000BASE-T). Forced 1000 is non-standard. [Unverified] Behavior is vendor-specific |

In a duplex mismatch, the half-duplex side follows CSMA/CD and the full-duplex side does not:

- The **full-duplex** side sees normal traffic but receives frames cut short by the other side's collision handling, so it reports **CRC/FCS errors, runts, and alignment errors**.
- The **half-duplex** side sees the full-duplex side's transmissions as collisions, and, because the other side transmits mid-frame, reports **collisions and late collisions**.

The symptom is characteristically **traffic-dependent**: light traffic (such as a ping) works normally, and the link degrades sharply at moderate to high load, with throughput collapsing and high retransmission rates. This is why it is easily mistaken for a congestion or software problem.

```mermaid
flowchart TD
    A["Errors seen on a link"] --> B{"Which counters increment?"}
    B -->|"Late collisions and collisions on one end, CRC/FCS and runts on the other"| C["Duplex mismatch likely"]
    B -->|"CRC/FCS errors only, both directions, correlated with machine events"| D["EMI, shield or grounding problem"]
    B -->|"CRC/FCS errors only, steady, one direction"| E["Faulty cable, connector or transmitter on the far end"]
    B -->|"Giants or oversize only, during large transfers"| F["MTU or frame-size mismatch, tags or trailers"]
    B -->|"Runts or fragments with collisions on a shared segment"| G["Normal if the rate is low; check for hubs or repeaters"]
    B -->|"Jabber, long frames with bad FCS, link loss"| H["Failing NIC or PHY: isolate and replace"]
    C --> I["Set both ends to auto-negotiation, or force both ends identically; recheck counters"]
    D --> J["Inspect shielding and routing, re-terminate, test with a certifier"]
    E --> K["Replace patch cord, re-terminate, swap port or device"]
    F --> L["Align maximum frame size across all devices in all paths"]
```

### Related Error Counters

| Counter | Meaning | Typical Cause |
| --- | --- | --- |
| Alignment error | Bad FCS and a non-integral number of octets | Duplex mismatch, bad cable, noise |
| Symbol / code error | Invalid 4B/5B or 8B/10B (and similar) line coding symbol | Physical-layer noise, marginal signal. Increments before CRC errors in some PHYs |
| Excessive collisions | 16 consecutive collisions, frame dropped | Overloaded half-duplex segment, faulty node |
| Carrier sense error | Carrier lost or not present during a transmission | Link instability, faulty cable |
| Deferred transmissions | Frames delayed because the medium was busy | Normal on half duplex |
| Jabber | Transmission longer than the jabber timer | Failing NIC or PHY |
| Dropped / discard (input) | Frames discarded for lack of buffer or by policy | Congestion, queue overflow. A drop is **not** a line error |
| Pause frames | IEEE 802.3x flow control | Congestion at the receiver. [Inference] Frequent PAUSE frames on a cyclic network are a warning sign |
| Link flap count | Link status changes up and down | Cable, connector, power, or PHY problems |

Distinguish **line errors** (CRC, runt, giant, collision, symbol) from **congestion drops** (buffer overruns, queue drops). Line errors indicate a physical-layer or configuration fault. Drops indicate a capacity or traffic-management problem.

### Reading Counters

#### Linux

**Example**

```bash
# Per-interface error statistics (kernel counters)
ip -s -s link show dev eth0

# Driver and hardware counters (names vary by NIC)
ethtool -S eth0 | grep -Ei 'crc|err|drop|collision|runt|short|long|oversize|undersize|align|symbol'

# Link speed and duplex
ethtool eth0 | grep -E 'Speed|Duplex|Auto-negotiation|Link detected'

# Watch the rate of change every 5 seconds
watch -d -n 5 "ethtool -S eth0 | grep -Ei 'crc|collision|short|long'"
```

**Output**

Illustrative only; counter names and formats vary by driver and kernel version.

```text
Speed: 100Mb/s
Duplex: Half
Auto-negotiation: on
Link detected: yes

     rx_crc_errors: 1842
     rx_length_errors: 37
     rx_short_length_errors: 12
     rx_long_length_errors: 25
     tx_late_collision: 9
     tx_collisions: 311
```

A link detected as **Half** duplex on a port expected to be full duplex is a strong indicator of a duplex mismatch.

#### Rate Calculation Script

```python
import re
import subprocess
import time

def read_counter(iface, name):
    out = subprocess.run(["ethtool", "-S", iface], capture_output=True, text=True).stdout
    m = re.search(rf"^\s*{re.escape(name)}:\s+(\d+)", out, re.M)
    return int(m.group(1)) if m else None

def error_rate(iface, name, interval=10):
    first = read_counter(iface, name)
    time.sleep(interval)
    second = read_counter(iface, name)
    if first is None or second is None:
        return None
    return (second - first) / interval

# Example usage (counter names depend on the NIC driver):
# print(error_rate("eth0", "rx_crc_errors", 30), "errors/s")
```

#### Managed Switch (Cisco IOS-style)

Command syntax and counter names are vendor- and platform-specific.

```text
show interfaces GigabitEthernet1/0/10
show interfaces GigabitEthernet1/0/10 counters errors
clear counters GigabitEthernet1/0/10
```

Illustrative output:

```text
Port         Align-Err    FCS-Err   Xmit-Err    Rcv-Err UnderSize  OutDiscards
Gi1/0/10             0       1842          0       1842        37            0

Port        Single-Col  Multi-Col   Late-Col  Excess-Col  Carri-Sen      Runts
Gi1/0/10            45        266          9           0          0         37
```

Interpretation: FCS errors and runts on the ingress side with late collisions at the same port suggest duplex mismatch. Compare with the link partner's counters for confirmation.

#### SNMP Sources

| Source | Examples |
| --- | --- |
| IF-MIB (RFC 2863) | `ifInErrors`, `ifOutErrors`, `ifInDiscards`, `ifOutDiscards` |
| EtherLike-MIB (RFC 3635) | `dot3StatsFCSErrors`, `dot3StatsAlignmentErrors`, `dot3StatsLateCollisions`, `dot3StatsExcessiveCollisions`, `dot3StatsFrameTooLongs`, `dot3StatsCarrierSenseErrors`, `dot3StatsDuplexStatus` |
| RMON-MIB (RFC 2819) | `etherStatsCRCAlignErrors`, `etherStatsUndersizePkts`, `etherStatsOversizePkts`, `etherStatsFragments`, `etherStatsJabbers`, `etherStatsCollisions` |

Poll counters at a fixed interval, compute the **delta** per interval, and alert on rate thresholds, not on absolute counter values. Account for counter wrap (use 64-bit counters from the high-capacity extensions in IF-MIB where available).

### Interpreting Error Rates

| Observation | Interpretation |
| --- | --- |
| All error counters are zero over days | Healthy link |
| A small number of CRC errors accumulated, no recent growth | Historic event (a cable move, power cycle, or one-off interference). Clear the counters and watch |
| Slow steady CRC growth | Marginal cable, connector, or transmitter. Plan corrective action |
| CRC bursts coinciding with machine events | EMI coupling. Review shielding, grounding, and cable routing |
| CRC growth with rising traffic | Marginal physical layer or duplex mismatch (traffic-dependent) |
| Any late collision on a link expected to be full duplex | Fault. Check duplex on both ends |
| Collisions on a modern switched port with a device capable of full duplex | Link is not running full duplex |
| Giants increasing only during bulk transfers | Frame-size mismatch |
| Fast-growing counters on several ports | A common cause: shared power, a noisy line, or an upstream fault in a cut-through network |

[Inference] A practical operating target for a healthy industrial link is zero FCS errors, zero runts, zero giants, and zero late collisions over a long window, because even a few per day on a nominally good link merit investigation. Actual alarm thresholds should follow the plant's policy and the criticality of the traffic.

### Industrial Protocol Impact

| Protocol | Effect of Frame Loss from Errors |
| --- | --- |
| PROFINET RT / IRT | Cyclic frames are not retransmitted. After a configured number of missed cycles (watchdog factor), the device reports a failure and the IO controller drops the connection |
| EtherCAT | A corrupted frame is lost for that cycle. The slaves' working counters do not increment, and a CRC error on a port is recorded by the slave's error counters (RX error counters on each port) [Unverified: register naming varies by ESC] |
| EtherNet/IP implicit I/O | UDP, no retransmission. The connection times out after the configured number of missed packets (typically RPI multiplied by the timeout multiplier) |
| Modbus TCP, OPC UA, other TCP-based protocols | TCP retransmits lost segments, causing latency spikes and throughput loss. Timeouts occur when retransmissions persist |
| IEC 61850 GOOSE | Retransmission scheme with increasing intervals partly compensates for loss. Sampled Values frames lost produce gaps in measurement streams |
| PTP (IEEE 1588) | Lost Sync or Follow_Up messages degrade offset estimation, and corrupted timestamps or increased jitter impair accuracy |
| Redundancy protocols (MRP, RSTP) | Bursts of errors on ring links can trigger spurious ring reconfigurations. Link flaps cause topology change events |

EtherCAT slaves and many PROFINET devices expose per-port error counters (invalid frame, RX error, lost link) in their diagnostic data, which makes them valuable for locating a faulty cable segment in a line topology. The first port with a nonzero counter, counting from the controller outward, is typically nearest to the defect.

### Prevention and Best Practices

#### Installation

1. Use cable and connectors with the category and environmental rating needed for the link speed and the installation conditions (for example, industrial Cat 5e or Cat 6A, M12 D-coded or X-coded for field devices).
2. Keep copper channel length within 100 m, and account for all patch cords and connectors in the channel.
3. Terminate and ground shields according to the vendor's installation guideline. For multi-device installations, use equipotential bonding to limit shield and ground loop currents.
4. Keep data cables away from power cables and VFD output cables. Maintain the segregation distances recommended by installation standards, and cross at right angles.
5. Use certified, factory-assembled cables where possible, and certify field-terminated links with a cable analyzer.
6. Use strain relief and appropriate bend radii, especially for moving or robot-mounted cables, and use flexible cable types rated for continuous flexing.
7. Protect connectors from moisture, vibration, and dust (IP-rated connectors, locking mechanisms).
8. For fiber, clean connectors before every mating and observe the minimum bend radius.

#### Configuration

1. Use **auto-negotiation on both ends** of every link whenever the devices support it. If one end must be forced (some legacy or protocol-mandated devices), force **both** ends to the same speed and duplex, and document it.
2. Verify the negotiated speed and duplex after commissioning and after any device replacement.
3. Configure consistent maximum frame sizes across all switches and hosts in a VLAN, with headroom for tags and redundancy trailers.
4. Eliminate hubs and repeaters from control networks.
5. Enable error-disable or link-flap protection features only after validating them, because overly aggressive settings can shut down production links.

#### Monitoring

1. Poll per-port error counters via SNMP (or the controller's diagnostic functions) and record **rates**, not just totals.
2. Alert on any nonzero late collisions and on a sustained nonzero CRC rate.
3. Keep a baseline per link after commissioning for later comparison.
4. Integrate switch and device diagnostics into the control system (for example, PROFINET diagnostic alarms or EtherNet/IP device diagnostics) so that maintenance staff are notified.
5. Review counters before and after maintenance work, cable moves, and firmware updates.

### Troubleshooting Procedure

1. **Define the symptom:** which device, which link, and when it occurs (continuously, during specific machine states, or under load).
2. **Capture the counters:** record all error counters on **both ends** of the link and note the time. Clear them, wait a defined interval (for example, 10 to 60 minutes of representative operation), and read again.
3. **Check negotiation:** confirm speed and duplex at both ends, and whether they were auto-negotiated or forced.
4. **Classify the pattern** using the decision flow above:
   - FCS errors on one end and late collisions on the other: duplex mismatch.
   - FCS errors alone, in bursts: interference.
   - FCS errors alone, steady: cable, connector, or transmitter.
   - Giants alone: frame-size mismatch.
   - Jabber or long frames with FCS errors: failing transmitter.
5. **Isolate:** replace the patch cable with a known-good one, then the connector, then the port, then the device. Change one element at a time and observe the counters after each change.
6. **Test the physical layer:** use a cable certifier, a time-domain reflectometer (TDR, built into many switches as "cable diagnostics"), or optical power measurements for fiber.
7. **Inspect the environment:** check the cable routing, shield terminations, ground potential differences, and whether the errors align with the operation of drives, relays, or welding equipment.
8. **Verify the fix** by clearing the counters and confirming zero growth over an extended period that covers all machine states.
9. **Document** the root cause, the corrective action, and the new baseline.

### Troubleshooting Quick Reference

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| FCS errors on one end, late collisions on the other | Duplex mismatch | Set auto on both ends, or the same fixed speed and duplex on both |
| Slow steady FCS error growth | Bad cable or connector, or a marginal PHY | Replace the cable, re-terminate, and test with a certifier |
| FCS errors in bursts during drive or welder operation | EMI coupling | Check shield termination, bonding, and cable separation. Use shielded cable |
| FCS errors only at higher speeds (1000 Mb/s) | Cable category, crosstalk, or split pairs | Check the wiring, use Cat 5e or better, or run the link at 100 Mb/s as a test |
| Runts with collisions on a shared segment | Normal collision fragments | Confirm that a hub or repeater is present and replace it with a switch |
| Runts without collisions on a switched link | Truncated frames or a faulty device | Inspect the cable, check link flaps, and test with another device |
| Giants during bulk transfers only | Jumbo frames sent to a standard-MTU port | Align the maximum frame size throughout the path |
| Giants on a redundant (PRP/HSR) or tagged path | Added tag or trailer pushes frames over the limit | Raise the port frame-size limit or reduce the payload |
| Jabber or continuous oversize with link loss | Failing NIC or PHY | Disconnect the suspect device and replace it |
| Late collisions on a link believed to be full duplex | Link is operating in half duplex | Check negotiated duplex and fix the configuration |
| Late collisions on a long half-duplex segment | Cable or repeater limit exceeded | Shorten the link, remove repeaters, or convert to full duplex |
| Several ports show CRC errors at the same time | Common cause (power, noise) or upstream cut-through propagation | Find the first affected port and check the shared environment |
| Ping works but large transfers are slow or stall | Duplex mismatch or bit errors at load | Check duplex, error counters, and cable quality under load |

### Design Guidelines

1. Make **zero** line errors the commissioning acceptance criterion, and test each link under representative load before handover.
2. Use full duplex and auto-negotiation throughout. Treat any collision counter on a switched network as a defect.
3. Retire hubs and repeaters from control networks, and migrate legacy half-duplex devices behind managed switches.
4. Specify cabling, connectors, shielding, and bonding to the environment (EMI, vibration, flexing, temperature, ingress), and verify with certification tests.
5. Standardize the maximum frame size per VLAN, with headroom for VLAN tags, PRP/HSR overhead, and encapsulation.
6. Collect error counters centrally with timestamps, and alert on rates and trends.
7. Prefer devices that expose per-port diagnostic counters, and make them visible in the control system.
8. Keep spare certified patch cords and connectors, and train maintenance staff to terminate and test links correctly.
9. Re-baseline counters after changes, and add error-counter review to preventive maintenance routines.
10. Always verify counter semantics on the actual hardware, because names, thresholds, and treatment of cut-through forwarding vary by vendor and firmware.

**Conclusion**

CRC errors, runts, giants, and late collisions are different symptoms of different failure classes. CRC errors point to corruption in transit: noise, damaged cabling, bad connectors, or a failing transmitter. Runts and fragments indicate truncated frames, either normal collision remnants on shared media or evidence of cable and device faults. Giants reveal frame-size inconsistencies caused by jumbo configuration, tags, trailers, or encapsulation, or in worse cases a jabbering transmitter. Late collisions are never normal. They expose a duplex mismatch or a half-duplex timing violation. In industrial networks, where cyclic traffic cannot be retransmitted and a few missed cycles can stop a machine, reading counters as rates, comparing both ends of a link, and matching patterns to the root-cause categories allows faults to be found and fixed before they cause production downtime. Behavior and counter names vary by vendor, driver, and firmware, so confirm interpretations against the documentation of the devices in use.

**Related Topics**

- CSMA/CD operation, slot time, and collision domain diameter rules
- Auto-negotiation (IEEE 802.3 Clause 28), parallel detection, and duplex mismatch behavior
- Cyclic redundancy check theory and CRC-32 properties
- Cable certification: NEXT, return loss, attenuation, and TDR diagnostics
- EMC, shielding, grounding, and equipotential bonding in industrial installations
- Fiber optics: DOM/DDM monitoring, connector cleaning, and link budget
- RMON, EtherLike-MIB, and SNMP-based interface monitoring
- MTU, jumbo frames, and maximum frame size planning
- Store-and-forward versus cut-through switching and error propagation
- Per-port diagnostics in PROFINET, EtherCAT, and EtherNet/IP devices
- Link flap detection, error-disable, and loop protection features
- Packet capture and analysis for physical-layer and link-layer faults