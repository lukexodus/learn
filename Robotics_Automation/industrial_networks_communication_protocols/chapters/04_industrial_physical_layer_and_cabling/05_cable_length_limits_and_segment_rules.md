## Cable Length Limits and Segment Rules


### Overview

Every industrial network medium has a maximum reach set by signal attenuation, dispersion, propagation delay, and timing rules. A **segment** is a single electrically or optically continuous section of cable between repeaters, switches, bridges, or terminations. The **cable length limit** is the longest segment that still meets the receiver's requirements for signal level, timing, and error rate. Exceeding the limits causes CRC errors, link flapping, collisions (on shared media), or complete communication loss. Limits also depend on data rate, cable category, connector count, and the protocol's timing model.

**Key Points**

- Copper Ethernet (10/100/1000BASE-T) has a **100 m channel limit**, which includes patch cords. The permanent link is 90 m, with up to 10 m of patch cords in total.
- Fiber reach depends on fiber type (multimode or single-mode), wavelength, transceiver power budget, and modal or chromatic dispersion.
- Serial fieldbuses (RS-485, PROFIBUS DP, Modbus RTU, CAN) have limits that fall as the baud rate rises, and they also limit the number of nodes per segment and require termination at both ends.
- A **repeater** regenerates the signal and starts a new segment, but adds delay. Switches and bridges also start new segments and, with full-duplex operation, remove collision-domain restrictions.
- Real-time industrial protocols (PROFINET IRT, EtherCAT, Sercos III, POWERLINK) impose additional limits from per-hop latency and cycle-time budgets.
- Figures in this reference are typical or standard-defined values. Vendor datasheets and the installation guideline for each protocol take precedence.

### Key Concepts

| Term | Definition |
| --- | --- |
| **Segment** | Continuous medium section between active devices or terminations |
| **Channel** | End-to-end transmission path, including patch cords and all connectors (ISO/IEC 11801 term) |
| **Permanent link** | Fixed cabling between the two connection points, excluding equipment and work-area cords |
| **Collision domain** | Set of devices sharing a medium where simultaneous transmissions collide (relevant to half-duplex only) |
| **Repeater / hub** | Physical-layer regenerator; extends length but counts against timing rules |
| **Node** | Any device attached to a segment |
| **Drop / stub / spur** | Short branch from a trunk to a device |
| **Trunk** | Main run of a bus topology |
| **Termination** | Resistor network at the bus ends that matches line impedance and prevents reflections |
| **Attenuation** | Signal power loss with distance, in dB |
| **Propagation delay** | Time for a signal to travel the medium, tied to velocity factor |

### What Determines a Length Limit

Four physical effects set the limit, and the tightest one wins:

1. **Attenuation.** Signal amplitude falls with length and with frequency. The received level must stay above the receiver sensitivity.
2. **Dispersion and bandwidth.** Pulses spread in time (modal dispersion in multimode fiber, chromatic dispersion in single-mode fiber, frequency-dependent loss in copper), causing inter-symbol interference.
3. **Crosstalk and noise.** Longer copper runs collect more coupled noise. The signal-to-noise ratio drops below the level needed for the target error rate.
4. **Propagation delay and timing.** Shared-medium protocols (CSMA/CD, CAN arbitration, token passing) and cyclic real-time protocols require a bounded round-trip time.

Propagation delay for a medium with velocity factor $v_f$ (fraction of the speed of light $c$) is:

$$t_{prop} = \frac{L}{v_f \cdot c}$$

For example, with $v_f = 0.65$ (typical for twisted-pair Cat5e), $c \approx 3 \times 10^8$ m/s and $L = 100$ m:

$$t_{prop} = \frac{100}{0.65 \times 3\times10^8} \approx 513\ \text{ns}$$

Optical fiber has a group index near 1.47, so propagation delay is about **4.9 µs per km** (roughly 5 µs/km).

For a shared medium with a minimum frame size and bit rate, the round-trip time must not exceed the slot time. Classic Ethernet's slot time of 512 bit times constrains the collision-domain diameter:

$$L_{max} \lesssim \frac{v \cdot t_{slot}}{2} - \text{(device delays)}$$

This is why half-duplex 10 Mb/s and 100 Mb/s Ethernet collision domains had strict repeater-count rules, and why full-duplex switched links (which do not use CSMA/CD) are limited only by the physical medium.

### Copper Ethernet (Twisted Pair)

#### Structured-Cabling Limits

| Parameter | Limit |
| --- | --- |
| Channel length (10/100/1000BASE-T and 2.5G/5G/10GBASE-T at Cat6A) | 100 m |
| Permanent link (fixed cable) | 90 m |
| Patch cords, both ends combined (typical) | 10 m |
| Maximum connections in a channel (office structured cabling) | Up to 4 connectors (varies by class; fewer in industrial guidelines) |
| Cable categories | Cat5e (Class D, 100 MHz), Cat6 (Class E, 250 MHz), Cat6A (Class EA, 500 MHz) |

The channel length can be reduced by use of stranded flexible cable, which has higher attenuation than solid-conductor cable. Stranded cable typically requires a **derating** of the fixed-cable length. A common rule of thumb multiplies the stranded portion by about 1.2 to 1.5 for attenuation equivalence [Inference: exact factor depends on cable grade and temperature; use the cable datasheet].

The permanent-link and patch-cord split for a channel with a flexible cord is often expressed as:

$$L_{channel} = L_{fixed} + K \cdot L_{cords} \le 100\ \text{m}$$

where $K$ is the attenuation ratio of stranded cord to solid cable (commonly 1.2 to 1.5 at 20 °C), and higher ambient temperatures raise it further.

**Temperature derating** matters in industrial cabinets and outdoor runs. Copper attenuation rises with temperature (roughly 0.4% per °C for unscreened cable and about 0.2% per °C for screened cable above 20 °C, per ISO/IEC 11801 and TIA-568 guidance). At elevated temperatures the maximum length shrinks.

#### Industrial Ethernet Copper Limits (Protocol-Specific)

| Protocol / Profile | Typical Maximum Copper Segment | Notes |
| --- | --- | --- |
| PROFINET (Type A fixed, Type B flexible, Type C trailing) | 100 m between devices | Cable types differ in flexibility; the 100 m limit assumes at most 2 connectors (device-to-device) unless the installation guide allows more |
| EtherNet/IP | 100 m | Per IEEE 802.3 and ODVA guidelines |
| EtherCAT | 100 m between nodes | Each node regenerates the signal, so the total line length is not limited by copper reach |
| Modbus TCP | 100 m | Standard Ethernet rules |
| POWERLINK | 100 m | Uses standard 100BASE-TX |
| Sercos III | 100 m | Copper or fiber options |
| CC-Link IE Field | 100 m | Standard Ethernet twisted pair |
| Single Pair Ethernet (10BASE-T1L) | Up to 1000 m | Long-reach variant, IEEE 802.3cg; 1.0 Vpp option needed for full range |
| Single Pair Ethernet (100BASE-T1) | About 15 m (Link segment type A) | Automotive-origin standard, IEEE 802.3bw |
| Single Pair Ethernet (1000BASE-T1) | About 15 m (Type A) or 40 m (Type B) | IEEE 802.3bp; range depends on link segment class |
| Single Pair Ethernet (10BASE-T1S) | 15 m (point-to-point); 25 m (mixing segment) | IEEE 802.3cg; multidrop up to 8 nodes for typical mixing segments |

The 10BASE-T1S multidrop bus deserves note. It is a shared segment with a limited number of nodes and short reach, and it uses a physical-layer collision avoidance (PLCA) scheme instead of classic CSMA/CD [Inference: node counts beyond eight are possible but depend on the cable and the topology; check the specification and vendor guidance].

### Legacy Half-Duplex Ethernet Segment Rules

Older shared-medium installations (hubs, repeaters, coax) still occur in brownfield plants. Their rules come from the collision-domain timing model.

| Standard | Medium | Max Segment | Notes |
| --- | --- | --- | --- |
| 10BASE5 (thick coax) | 50 Ω coax | 500 m | Up to 100 stations per segment, 2.5 m tap spacing |
| 10BASE2 (thin coax) | 50 Ω coax | 185 m | Up to 30 stations per segment, 0.5 m minimum spacing |
| 10BASE-T | Cat3 or better UTP | 100 m | Star topology with hubs |
| 10BASE-FL | Multimode fiber | 2 km | 850 nm |
| 100BASE-TX | Cat5 UTP | 100 m | Half- or full-duplex |
| 100BASE-FX | Multimode fiber | 412 m (half-duplex) or 2 km (full-duplex) | Half-duplex is limited by collision-domain timing |

**The 5-4-3 rule** applied to 10 Mb/s shared Ethernet: at most 5 segments in series, joined by 4 repeaters, with no more than 3 of the segments populated with stations. **Fast Ethernet (100 Mb/s)** used Class I and Class II repeater rules instead: one Class I repeater or up to two Class II repeaters in a collision domain, with a total diameter of about 200–205 m for copper. Modern switched, full-duplex networks make these rules irrelevant, but they remain relevant when an old hub is present.

### Fiber Optic Segment Limits

Fiber links are limited by the **optical power budget** and by dispersion. See the budget relation below.

$$L_{link,dB} = \alpha L + N_c \ell_c + N_s \ell_s + M \le P_{Tx,min} - P_{Rx,sens}$$

where $\alpha$ is fiber attenuation in dB/km, $N_c \ell_c$ is connector loss, $N_s \ell_s$ is splice loss, and $M$ is the design margin.

| Ethernet PHY | Fiber | Typical Max Reach |
| --- | --- | --- |
| 100BASE-FX | MMF 1300 nm | 2 km (full-duplex) |
| 100BASE-LX10 | SMF 1310 nm | 10 km |
| 1000BASE-SX | MMF 850 nm | 275 m (62.5/125), 550 m (50/125) |
| 1000BASE-LX | SMF 1310 nm | 5 km |
| 1000BASE-LX10 | SMF 1310 nm | 10 km |
| 10GBASE-SR | OM3 / OM4 MMF | 300 m / 400 m |
| 10GBASE-LR | SMF 1310 nm | 10 km |
| 10GBASE-ER | SMF 1550 nm | 40 km |
| Polymer optical fiber (POF, 100 Mb/s) | 980/1000 µm PMMA | About 50 m |
| PCF/HCS (100 Mb/s) | 200/230 µm | About 100 m |

Vendor-specific long-reach modules (for example 40, 80, or 120 km) exist, but the achievable distance depends on the optical budget and on installed fiber quality. Always calculate with actual link loss.

### Serial Fieldbus Segment Rules

Multi-drop serial buses are governed by the electrical standard (RS-485, CAN, RS-232), the baud rate, and the protocol's node and stub rules.

#### RS-485 (TIA/EIA-485)

| Rule | Value |
| --- | --- |
| Maximum cable length | About 1200 m (4000 ft) at low baud rates (100 kbit/s or less) |
| Maximum data rate | About 10 Mbit/s at short distances (around 12 m) |
| Nodes per segment | 32 unit loads (standard transceivers); up to 256 with 1/8-unit-load transceivers |
| Topology | Daisy-chain (linear bus) preferred; keep stubs very short |
| Termination | About 120 Ω at each of the two physical ends only |
| Biasing | Fail-safe bias resistors at one point (or in the master) to hold a defined idle state |
| Cable | Shielded twisted pair, about 120 Ω characteristic impedance |

The classic trade-off is often quoted as **the product of length and bit rate stays roughly constant**. A commonly used rule of thumb is:

$$L \cdot R_{bit} \lesssim 10^{8}\ \text{m·bit/s}$$

For example, 10 Mbit/s corresponds to about 10 m, and 100 kbit/s to about 1000 m. This is an approximation for planning and should be confirmed by the transceiver datasheet [Inference: the exact relationship depends on cable quality and acceptable jitter].

#### Modbus RTU (over RS-485)

- Baud rates commonly 9600 to 115200 bit/s.
- Up to **32 devices** per segment without a repeater (addresses 1 to 247 are possible with repeaters or low-load transceivers).
- Total trunk length up to about 1000 m at low baud rates, shorter at high baud rates.
- Keep drop cables well below 20 m at 19.2 kbit/s and above, and avoid star topologies unless a hub or repeater is used.

#### PROFIBUS DP (RS-485)

| Baud Rate | Maximum Segment Length (Cable Type A) |
| --- | --- |
| 9.6 / 19.2 / 45.45 / 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 / 6 / 12 Mbit/s | 100 m |

Other PROFIBUS DP rules:

- **32 devices per segment** (including repeaters).
- **Up to 126 addresses** on a network (addresses 0 to 125), using repeaters to expand.
- **Up to 9 repeaters** may be placed in series [Unverified: some vendors state up to 9 repeaters for the full network, others state fewer for high baud rates; confirm with the vendor's guideline].
- Spur (stub) lines are not permitted above 1.5 Mbit/s and should be avoided even at lower rates.
- Terminate both segment ends with active bus termination (typically 390 Ω pull-up, 220 Ω line resistor, 390 Ω pull-down), and power the termination via the device's +5 V pin.

#### PROFIBUS PA (MBP, IEC 61158-2)

| Parameter | Value |
| --- | --- |
| Data rate | 31.25 kbit/s |
| Maximum trunk length | 1900 m (without repeaters) |
| Devices per segment | Up to 32 (fewer in hazardous areas with intrinsic safety) |
| Stub length | Up to 120 m (with restrictions on the number of devices at the end) |
| Topology | Trunk with spurs, tree, or line |

Typical limits depend on the power budget in Ex-rated segments, and the number of field devices falls when intrinsic safety barriers are used.

#### Foundation Fieldbus H1

Uses the same physical layer (IEC 61158-2, 31.25 kbit/s) as PROFIBUS PA. The maximum segment length is 1900 m, extendable to about 9.5 km with up to 4 repeaters (5 segments total). Device counts and spur lengths depend on the number of devices per segment:

| Devices per Segment | Recommended Max Spur Length |
| --- | --- |
| 1 | 120 m |
| 2–12 (roughly) | 120 m down to 30 m |
| 13–14 | 30 m or less |
| 15–16 | 1 m or less |

Exact spur tables are in the fieldbus installation guide. Use them for design [Unverified: the intermediate ranges above are approximate].

#### CAN and CANopen

CAN bit timing requires that the signal complete a round trip within a bit time (for arbitration), so **maximum bus length falls as the bit rate increases**:

| Bit Rate | Typical Maximum Bus Length |
| --- | --- |
| 1 Mbit/s | 25 m (some sources: 40 m) |
| 800 kbit/s | 50 m |
| 500 kbit/s | 100 m |
| 250 kbit/s | 250 m |
| 125 kbit/s | 500 m |
| 50 kbit/s | 1000 m |
| 20 kbit/s | 2500 m |
| 10 kbit/s | 5000 m |

Additional CAN and CANopen rules:

- Backbone is a **linear bus** terminated with **120 Ω** at each end.
- Stubs (drops) are kept short: typically under 0.3 m at 1 Mbit/s, and up to a few meters at low bit rates.
- Up to 110 nodes on a physical segment for CANopen (transceiver-dependent, 127 node IDs).
- **CAN FD** raises the data-phase bit rate (up to 5–8 Mbit/s), which shortens the usable bus length further in the data phase.

For the CAN arbitration constraint, the round-trip time must be less than a fraction of the bit time. Approximately:

$$2\,(t_{prop} + t_{transceiver}) < t_{bit} \cdot f_{sample}$$

so at higher bit rates the bus length must fall, since $t_{prop}$ is proportional to length [Inference: sample-point position and transceiver loop delays set the practical limit].

#### DeviceNet

| Data Rate | Thick Cable Trunk | Thin Cable Trunk | Maximum Drop |
| --- | --- | --- | --- |
| 125 kbit/s | 500 m | 100 m | 6 m |
| 250 kbit/s | 250 m | 100 m | 6 m |
| 500 kbit/s | 100 m | 100 m | 6 m |

The cumulative drop length is also limited (for example 156 m at 125 kbit/s, 78 m at 250 kbit/s, and 39 m at 500 kbit/s), and up to 64 nodes are allowed.

#### RS-232

Designed for point-to-point links, with a rule-of-thumb maximum of about 15 m at 19.2 kbit/s, based on the specified 2500 pF load capacitance. Cable capacitance per unit length sets the practical distance, so low-capacitance cable extends reach at low baud rates. Longer links (around 50 m or more at 9600 bit/s with suitable cable) work in practice but are outside the formal specification.

#### Serial Segment Comparison

| Bus | Max Nodes / Segment | Longest Trunk | Speed at Longest Trunk | Termination |
| --- | --- | --- | --- | --- |
| RS-232 | 2 | About 15 m | 19.2 kbit/s | None |
| RS-485 | 32 (standard load) | About 1200 m | 100 kbit/s or less | 120 Ω at both ends |
| Modbus RTU | 32 (247 with repeaters) | About 1000 m | 9.6–19.2 kbit/s | 120 Ω at both ends |
| PROFIBUS DP | 32 | 1200 m | 9.6–93.75 kbit/s | Active, both ends |
| PROFIBUS PA / FF H1 | 32 | 1900 m | 31.25 kbit/s | Terminator at each end |
| CAN | About 110 | 5000 m | 10 kbit/s | 120 Ω at both ends |
| DeviceNet | 64 | 500 m | 125 kbit/s | 121 Ω at both ends |

### Real-Time Ethernet Topology and Timing Rules

Real-time industrial Ethernet protocols add rules beyond physical reach because each hop adds latency, and the cycle time budget must account for all hops.

#### EtherCAT

- Physical reach per hop is **100 m** on copper and much longer on fiber (2 km MMF, up to about 20 km SMF depending on modules).
- Up to **65535 nodes** are addressable in one segment (the protocol limit), while practical networks rely on cycle-time needs.
- Each slave adds a forwarding delay, typically around 0.5 to 1 µs depending on PHY and ASIC.
- Long lines add propagation delay of about 5 ns per meter of cable.

The total round-trip latency of a line of $n$ devices can be estimated as:

$$T_{RT} \approx n \cdot t_{fwd} + 2 \cdot \frac{L_{total}}{v} + t_{frame}$$

where $t_{fwd}$ is the per-node forwarding delay, $L_{total}$ is the total cable length, $v$ the signal velocity, and $t_{frame}$ the frame serialization time. This must fit within the chosen cycle time.

#### PROFINET

- 100 m copper per hop, with the installation guideline limiting the number of connectors per link.
- **PROFINET IRT (Isochronous Real-Time)** uses a synchronized cycle down to 31.25 µs. The number of hops, cable lengths, and delays are calculated during engineering, and the configuration tool checks the topology.
- Practical **line depth** (number of cascaded switches) is limited in RT/IRT designs to keep the update time bounded. Commonly quoted design recommendations are up to about 10 to 20 devices in a line for RT class 1 [Inference: numbers depend on update time, frame size, and device latency; use the vendor's engineering tool].

#### EtherNet/IP and Modbus TCP

Use standard switched Ethernet with 100 m copper hops. Determinism is affected by switch store-and-forward delay, queuing, and the number of hops. Each switch hop adds typically 5 to 20 µs for a store-and-forward switch at 100 Mb/s for small frames, and more for large frames (a 1500-byte frame takes about 120 µs to serialize at 100 Mb/s).

The serialization delay of a frame of $B$ bytes at link rate $R$ is:

$$t_{ser} = \frac{8B}{R}$$

For a 1500-byte frame at 100 Mb/s, $t_{ser} = 8 \times 1500 / 10^8 = 120\ \mu s$, and at 1 Gb/s it is 12 µs.

#### Ring Redundancy and Length Effects

In ring topologies (MRP, RSTP, DLR, HSR, PRP), the worst-case recovery time depends on the number of switches in the ring and the link lengths. For MRP, a typical design guide supports up to about 50 devices in a ring for a 200 ms recovery class, and fewer for faster recovery [Inference: check the profile and vendor documentation]. For RSTP, the standard diameter assumption is 7 bridges, and larger networks raise convergence time [Inference: vendor implementations vary].

### Repeaters, Switches, and Extending Reach

| Method | Effect on Reach | Considerations |
| --- | --- | --- |
| **Switch** (managed or unmanaged) | Starts a new 100 m copper segment; isolates collision domains | Adds store-and-forward latency; counts against line depth in real-time networks |
| **Media converter (copper to fiber)** | Extends reach to fiber limits | Adds PHY delay; use link-fault pass-through |
| **PoE extender / Ethernet extender** | Extends beyond 100 m, sometimes to about 250 m at reduced rate (10 Mb/s) | Reduced speed; not part of the IEEE 802.3 base standard [Unverified: vendor-specific behavior] |
| **RS-485 repeater** | Adds another 32-node segment and extends length | Adds bit delay; counts toward repeater limits |
| **CAN repeater/bridge** | Extends physical segment count | Adds propagation delay, reducing usable bit rate |
| **Fieldbus repeater (PROFIBUS)** | Regenerates the signal and resets the 32-node limit | Up to a bounded number in series |
| **Fiber link** | Long reach and galvanic isolation | Budget by optical loss |

**Ethernet extenders** and similar vendor tools can reach beyond the 100 m limit, but they move outside the standard and may not satisfy protocol installation rules. Use them only where the protocol allows.

### Segment Length Reference (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img" aria-labelledby="seg">
<title id="seg">Maximum Segment Length by Medium, Log Scale (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Typical Maximum Segment Length, Log Scale (svg_diagram)</text>

<g stroke="#ccc" stroke-width="1">
<line x1="200" y1="50" x2="200" y2="330" />
<line x1="308" y1="50" x2="308" y2="330" />
<line x1="416" y1="50" x2="416" y2="330" />
<line x1="524" y1="50" x2="524" y2="330" />
<line x1="632" y1="50" x2="632" y2="330" />
<line x1="740" y1="50" x2="740" y2="330" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#333" text-anchor="middle">
<text x="200" y="348">1 m</text>
<text x="308" y="348">10 m</text>
<text x="416" y="348">100 m</text>
<text x="524" y="348">1 km</text>
<text x="632" y="348">10 km</text>
<text x="740" y="348">100 km</text>
</g>

<g font-family="Arial, sans-serif" font-size="12" fill="#222">
<text x="190" y="72" text-anchor="end">RS-232 (about 15 m)</text>
<rect x="200" y="58" width="127" height="20" fill="#9ecae1" />



```
<text x="190" y="104" text-anchor="end">CAN 1 Mbit/s (25 m)</text>
<rect x="200" y="90" width="151" height="20" fill="#9ecae1" />

<text x="190" y="136" text-anchor="end">PROFIBUS DP 12 Mbit/s (100 m)</text>
<rect x="200" y="122" width="216" height="20" fill="#9ecae1" />

<text x="190" y="168" text-anchor="end">Copper Ethernet (100 m)</text>
<rect x="200" y="154" width="216" height="20" fill="#a1d99b" />

<text x="190" y="200" text-anchor="end">POF (about 50 m)</text>
<rect x="200" y="186" width="184" height="20" fill="#fdae6b" />

<text x="190" y="232" text-anchor="end">1000BASE-SX, OM3 (550 m)</text>
<rect x="200" y="218" width="296" height="20" fill="#fdae6b" />

<text x="190" y="264" text-anchor="end">RS-485 / PROFIBUS DP low speed (1200 m)</text>
<rect x="200" y="250" width="333" height="20" fill="#9ecae1" />

<text x="190" y="296" text-anchor="end">100BASE-FX MMF (2 km)</text>
<rect x="200" y="282" width="356" height="20" fill="#fdae6b" />

<text x="190" y="328" text-anchor="end">10GBASE-LR SMF (10 km)</text>
<rect x="200" y="314" width="432" height="16" fill="#fdae6b" />
```

</g>
<text x="390" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Blue = serial fieldbus, green = copper Ethernet, orange = fiber / POF. Bar length is proportional to log10(length in meters).</text>
</svg>

### Worked Example: Verifying Copper and Fiber Links

**Example**

The following Python script checks whether a proposed link stays within the length limit for a chosen medium, applies a stranded-cable derating for copper, and estimates propagation delay. All limits are illustrative and must be replaced with values from the applicable standard or vendor guideline.

```python
LIGHT = 3.0e8  # m/s

LIMITS = {
    "copper_ethernet_channel": 100.0,
    "profibus_dp_1.5M":        200.0,
    "profibus_dp_500k":        400.0,
    "rs485_100k":              1200.0,
    "can_500k":                100.0,
    "fiber_100base_fx_mmf":    2000.0,
}

def propagation_delay_us(length_m, velocity_factor):
    return length_m / (velocity_factor * LIGHT) * 1e6

def check_copper_channel(fixed_m, cord_m, k_stranded=1.4, limit=100.0):
    """Equivalent length = fixed + K * stranded cord length."""
    equiv = fixed_m + k_stranded * cord_m
    ok = equiv <= limit
    return equiv, ok

def check_medium(name, length_m):
    limit = LIMITS[name]
    return length_m <= limit, limit

# Case 1: copper Ethernet, 85 m fixed cable plus 12 m of stranded patch cords
equiv, ok = check_copper_channel(fixed_m=85, cord_m=12)
print(f"Case 1 equivalent length: {equiv:.1f} m -> {'PASS' if ok else 'FAIL'}")
print(f"  Propagation delay (vf 0.65): {propagation_delay_us(97, 0.65):.3f} us")

# Case 2: PROFIBUS DP at 1.5 Mbit/s with 230 m trunk
ok, limit = check_medium("profibus_dp_1.5M", 230)
print(f"Case 2 PROFIBUS 230 m vs {limit:.0f} m -> {'PASS' if ok else 'FAIL (add repeater)'}")

# Case 3: 100BASE-FX over 1.8 km MMF
ok, limit = check_medium("fiber_100base_fx_mmf", 1800)
print(f"Case 3 fiber 1800 m vs {limit:.0f} m -> {'PASS' if ok else 'FAIL'}")
print(f"  Propagation delay (n 1.47): {1800 / (3.0e8 / 1.47) * 1e6:.2f} us")
```

**Output**



```
Case 1 equivalent length: 101.8 m -> FAIL
  Propagation delay (vf 0.65): 0.497 us
Case 2 PROFIBUS 230 m vs 200 m -> FAIL (add repeater)
Case 3 fiber 1800 m vs 2000 m -> PASS
  Propagation delay (n 1.47): 8.82 us
```

Case 1 fails only after the stranded-cord derating is applied, even though the physical length (97 m) looks acceptable. Shortening the cords or the fixed run restores compliance. Case 2 needs a repeater or a lower baud rate. Case 3 passes on length, but the optical loss budget still has to be checked separately.

### Segment Planning Workflow

```mermaid
flowchart TD
    A["Start: identify protocol and medium"] --> B{"Medium type?"}
    B -- "Copper Ethernet" --> C["Check 100 m channel,<br/>90 m permanent link,<br/>connector count"]
    B -- "Fiber" --> D["Compute optical loss budget<br/>and dispersion limit"]
    B -- "Serial bus (RS-485 / CAN / PROFIBUS)" --> E["Pick baud rate,<br/>look up max trunk length"]
    C --> F{"Stranded cable or<br/>high temperature?"}
    F -- "Yes" --> G["Apply derating factor<br/>to fixed length"]
    F -- "No" --> H["Use nominal limit"]
    E --> I{"Node count and<br/>stub lengths within limit?"}
    I -- "No" --> J["Add repeater or<br/>lower baud rate or split segment"]
    I -- "Yes" --> K["Confirm termination<br/>at both bus ends"]
    G --> L{"Real-time protocol?"}
    H --> L
    D --> L
    J --> L
    K --> L
    L -- "Yes" --> M["Add per-hop latency and<br/>propagation delay to cycle budget"]
    L -- "No" --> N["Document and test"]
    M --> N
    N --> O["Certify copper or measure optical loss;<br/>record results as baseline"]
```

### Installation and Design Best Practices

**Key Points**

1. **Design to less than the limit.** Keep at least 10% margin on length, especially for stranded cable, elevated temperature, or extra connectors.
2. **Count every connector and patch panel.** Each mated pair adds attenuation, return-loss impairment, and crosstalk. Industrial installation guidelines often allow fewer connections than office cabling.
3. **Choose the baud rate to fit the trunk.** For serial buses, a lower baud rate is the simplest fix for a long run.
4. **Keep stubs short.** Use daisy-chain trunk wiring for RS-485, CAN, and PROFIBUS, and follow the stub-length table of the fieldbus.
5. **Terminate exactly twice.** Extra or missing terminations are among the most frequent causes of intermittent serial-bus faults.
6. **Use the right cable type.** Fixed installation cable, flexible cable for moving parts, and cable with the correct characteristic impedance (about 100 Ω for Ethernet, 120 Ω for RS-485 and CAN, 150 Ω for PROFIBUS Type A) all affect achievable length.
7. **Account for temperature and bundling.** Hot cabinets and tightly bundled cables raise attenuation and, for PoE, add heating.
8. **Plan for timing.** For real-time Ethernet, run the vendor's engineering tool to verify line depth, cycle time, and hop counts.
9. **Isolate and bond.** Long copper runs between buildings risk ground-potential differences, so use fiber or isolated interfaces.
10. **Document and test.** Certify copper links against the target class, measure optical loss for fiber, and record segment lengths, node counts, and termination status.

### Troubleshooting

| Symptom | Likely Cause | Actions |
| --- | --- | --- |
| Ethernet link negotiates at 10/100 Mb/s instead of 1 Gb/s on a long run | Excess length, poor cable, damaged pairs, too many connectors | Measure length with a certifier, re-terminate, replace segment |
| CRC errors that grow with cable length | Attenuation and crosstalk near the limit, stranded cable in the permanent link | Shorten the run, use solid cable, add a switch or media converter |
| RS-485 or PROFIBUS works with few nodes but fails when all are attached | Too many nodes, cumulative stub length, missing repeater | Count unit loads, remove stubs, add a repeater |
| Fieldbus is fine at low baud rate but fails at high baud rate | Trunk longer than the limit for that rate, reflections from stubs or poor termination | Lower the rate or shorten the trunk; verify termination resistance |
| CAN bus errors increase with length | Exceeding the bit-rate/length limit, stubs too long, wrong termination | Reduce the bit rate, shorten stubs, measure about 60 Ω between CAN_H and CAN_L with power off |
| Fiber link intermittent or high error rate | Loss budget exceeded, dirty connector, receiver overload on a short link | Measure optical power, clean and inspect, add an attenuator if overloaded |
| Real-time cycle overruns after adding devices | Line depth or cumulative latency exceeds the cycle budget | Re-run timing calculation, shorten lines, move to ring or star with fewer hops |
| PoE device resets on a long run | Voltage drop and cable heating at high PoE class | Use larger conductors, shorten the run, choose a lower PoE class |

Behavior at the limit varies by device, PHY quality, and environment, so treat the numbers as starting points for validation with test equipment.

### Relevant Standards and References

| Standard | Relevance |
| --- | --- |
| IEEE 802.3 | Ethernet PHY link segment lengths and timing (copper, fiber, single pair) |
| ISO/IEC 11801 series | Generic cabling, channel and permanent-link definitions, industrial premises (11801-3) |
| ANSI/TIA-568 series | Commercial cabling performance and length rules |
| IEC 61918 | Installation of communication networks in industrial premises |
| IEC 61784-5 series | Installation profiles for fieldbus and real-time Ethernet |
| TIA/EIA-485 | RS-485 electrical characteristics |
| TIA/EIA-232 | RS-232 electrical characteristics |
| ISO 11898 | CAN physical layer and bit timing |
| IEC 61158-2 | Fieldbus physical layer (PROFIBUS PA, FF H1) |
| PROFIBUS/PROFINET International cabling and installation guidelines | Protocol-specific limits |
| ODVA EtherNet/IP and DeviceNet planning and installation guides | Protocol-specific limits |
| EtherCAT Technology Group installation guidelines | EtherCAT topology and reach |

Editions and profile details change, so confirm limits against the current version of each document.

**Conclusion**

Cable length limits and segment rules arise from the physics of attenuation, dispersion, noise, and propagation delay, then get formalized by each standard. Copper Ethernet sits at a 100 m channel limit, fiber extends reach from hundreds of meters to tens of kilometers depending on the optics and fiber, and serial fieldbuses trade speed against distance. Real-time protocols add cycle-time and hop-count rules on top. Reliable designs leave margin, count connectors and stubs, terminate correctly, derate for stranded cable and temperature, and verify the result with certification or loss measurements. Always use the protocol installation guide and component datasheets as the authoritative source for the final design.

**Related Topics**

- Copper Ethernet channel testing and certification (Cat5e, Cat6A, permanent link versus channel)
- Optical power budget calculation and OTDR verification
- RS-485 termination, biasing, and fail-safe design
- PROFIBUS DP and PA installation guideline details (repeaters, spurs, Ex segments)
- CAN bit timing and sample-point configuration
- Real-time Ethernet timing analysis (EtherCAT, PROFINET IRT, Sercos III, TSN)
- Ring redundancy protocols (MRP, RSTP, DLR, HSR, PRP) and recovery-time limits
- Power over Ethernet voltage drop and heating on long runs
- Single Pair Ethernet reach classes and link segment types
- Grounding, shielding, and equipotential bonding on long runs