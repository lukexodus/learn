## Network Topologies, Cabling, and Installation


### Overview

Industrial communication performance is limited as much by the physical network as by the protocol. A correctly specified protocol still fails if the topology exceeds segment limits, a shield is bonded incorrectly, or a cable is routed beside a variable-frequency drive (VFD). In Cyber-Physical Systems (CPS) and Industry 4.0 plants, the physical network must also support convergence of operational technology (OT) and information technology (IT), brownfield reuse of installed cabling, high availability, and growing data volumes from edge devices.

This topic covers four connected areas:

1. **Topology**: how nodes are logically and physically arranged (bus, trunk-and-spur, star, line, ring, tree, mesh) and how that choice drives fault tolerance, diagnosability, latency, and cost.
2. **Cabling**: the media (RS-485 twisted pair, Manchester Bus Powered pair, CAN pair, industrial Ethernet copper, fiber optic) with their length, speed, and construction constraints.
3. **Installation**: connectors, termination, grounding and shielding, segregation from interference sources, hazardous-area practice, and mechanical handling.
4. **Verification**: certification testing, commissioning, documentation, and troubleshooting.

**Key Points**

- Topology determines failure behavior. A bus or line fails by splitting, a star fails at its center, and a ring tolerates a single fault only if a redundancy protocol manages it.
- Every copper fieldbus has a trade-off between data rate and reach. Higher rates mean shorter segments and stricter stub and termination rules.
- Most intermittent field problems come from three causes: wrong or missing termination, poor shield or ground practice, and insufficient segregation from noise sources.
- Installation standards (IEC 61918, the IEC 61784-5 series, ISO/IEC 11801-3, EN 50174-2) and the installation guidelines of each fieldbus organization are the authoritative references. Values in this document are typical and must be confirmed against them.

---

### Topology Fundamentals

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, sans-serif" font-size="12">
<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="15">Industrial Network Topologies (svg_diagram)</text>
<rect x="10" y="40" width="280" height="220" rx="8" fill="#f5f5f5" stroke="#9e9e9e" />
<rect x="310" y="40" width="280" height="220" rx="8" fill="#f5f5f5" stroke="#9e9e9e" />
<rect x="610" y="40" width="280" height="220" rx="8" fill="#f5f5f5" stroke="#9e9e9e" />
<rect x="10" y="280" width="280" height="230" rx="8" fill="#f5f5f5" stroke="#9e9e9e" />
<rect x="310" y="280" width="280" height="230" rx="8" fill="#f5f5f5" stroke="#9e9e9e" />
<rect x="610" y="280" width="280" height="230" rx="8" fill="#fffde7" stroke="#9e9e9e" />
<text x="150" y="60" text-anchor="middle" font-weight="bold">Bus / trunk-and-spur</text>
<rect x="120" y="80" width="60" height="24" rx="3" fill="#bbdefb" stroke="#0d47a1" />
<text x="150" y="96" text-anchor="middle">Master</text>
<line x1="150" y1="104" x2="150" y2="140" stroke="#333" stroke-width="2" />
<line x1="30" y1="140" x2="270" y2="140" stroke="#0d47a1" stroke-width="4" />
<rect x="24" y="132" width="8" height="16" fill="#000" />
<rect x="268" y="132" width="8" height="16" fill="#000" />
<line x1="60" y1="140" x2="60" y2="185" stroke="#333" stroke-width="2" />
<line x1="110" y1="140" x2="110" y2="185" stroke="#333" stroke-width="2" />
<line x1="190" y1="140" x2="190" y2="185" stroke="#333" stroke-width="2" />
<line x1="240" y1="140" x2="240" y2="185" stroke="#333" stroke-width="2" />
<rect x="42" y="185" width="36" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="92" y="185" width="36" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="172" y="185" width="36" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="222" y="185" width="36" height="22" rx="3" fill="#fff" stroke="#333" />
<text x="150" y="235" text-anchor="middle" fill="#555">Black squares = terminators</text>
<text x="450" y="60" text-anchor="middle" font-weight="bold">Star</text>
<line x1="450" y1="150" x2="370" y2="95" stroke="#333" stroke-width="2" />
<line x1="450" y1="150" x2="450" y2="85" stroke="#333" stroke-width="2" />
<line x1="450" y1="150" x2="530" y2="95" stroke="#333" stroke-width="2" />
<line x1="450" y1="150" x2="370" y2="215" stroke="#333" stroke-width="2" />
<line x1="450" y1="150" x2="450" y2="225" stroke="#333" stroke-width="2" />
<line x1="450" y1="150" x2="530" y2="215" stroke="#333" stroke-width="2" />
<rect x="350" y="84" width="40" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="430" y="74" width="40" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="510" y="84" width="40" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="350" y="204" width="40" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="430" y="214" width="40" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="510" y="204" width="40" height="22" rx="3" fill="#fff" stroke="#333" />
<rect x="418" y="135" width="64" height="30" rx="4" fill="#c8e6c9" stroke="#1b5e20" />
<text x="450" y="154" text-anchor="middle">Switch</text>
<text x="750" y="60" text-anchor="middle" font-weight="bold">Ring (single-fault tolerant)</text>
<rect x="680" y="95" width="140" height="115" rx="22" fill="none" stroke="#e65100" stroke-width="3" />
<circle cx="680" cy="95" r="13" fill="#ffe0b2" stroke="#e65100" />
<circle cx="750" cy="95" r="13" fill="#ffe0b2" stroke="#e65100" />
<circle cx="820" cy="95" r="13" fill="#ffe0b2" stroke="#e65100" />
<circle cx="680" cy="210" r="13" fill="#ffe0b2" stroke="#e65100" />
<circle cx="750" cy="210" r="13" fill="#ffe0b2" stroke="#e65100" />
<circle cx="820" cy="210" r="13" fill="#ffe0b2" stroke="#e65100" />
<text x="750" y="156" text-anchor="middle" fill="#555">Ring manager</text>
<text x="750" y="172" text-anchor="middle" fill="#555">blocks one port</text>
<text x="150" y="300" text-anchor="middle" font-weight="bold">Tree</text>
<line x1="150" y1="335" x2="80" y2="395" stroke="#333" stroke-width="2" />
<line x1="150" y1="335" x2="220" y2="395" stroke="#333" stroke-width="2" />
<line x1="80" y1="400" x2="40" y2="465" stroke="#333" stroke-width="2" />
<line x1="80" y1="400" x2="80" y2="465" stroke="#333" stroke-width="2" />
<line x1="80" y1="400" x2="120" y2="465" stroke="#333" stroke-width="2" />
<line x1="220" y1="400" x2="180" y2="465" stroke="#333" stroke-width="2" />
<line x1="220" y1="400" x2="220" y2="465" stroke="#333" stroke-width="2" />
<line x1="220" y1="400" x2="260" y2="465" stroke="#333" stroke-width="2" />
<rect x="120" y="320" width="60" height="26" rx="4" fill="#c8e6c9" stroke="#1b5e20" />
<rect x="50" y="386" width="60" height="26" rx="4" fill="#c8e6c9" stroke="#1b5e20" />
<rect x="190" y="386" width="60" height="26" rx="4" fill="#c8e6c9" stroke="#1b5e20" />
<rect x="26" y="462" width="28" height="20" rx="3" fill="#fff" stroke="#333" />
<rect x="66" y="462" width="28" height="20" rx="3" fill="#fff" stroke="#333" />
<rect x="106" y="462" width="28" height="20" rx="3" fill="#fff" stroke="#333" />
<rect x="166" y="462" width="28" height="20" rx="3" fill="#fff" stroke="#333" />
<rect x="206" y="462" width="28" height="20" rx="3" fill="#fff" stroke="#333" />
<rect x="246" y="462" width="28" height="20" rx="3" fill="#fff" stroke="#333" />
<text x="450" y="300" text-anchor="middle" font-weight="bold">Line / daisy chain</text>
<line x1="338" y1="400" x2="570" y2="400" stroke="#333" stroke-width="3" />
<rect x="321" y="388" width="34" height="24" rx="3" fill="#bbdefb" stroke="#0d47a1" />
<rect x="379" y="388" width="34" height="24" rx="3" fill="#fff" stroke="#333" />
<rect x="437" y="388" width="34" height="24" rx="3" fill="#fff" stroke="#333" />
<rect x="495" y="388" width="34" height="24" rx="3" fill="#fff" stroke="#333" />
<rect x="553" y="388" width="34" height="24" rx="3" fill="#fff" stroke="#333" />
<text x="450" y="450" text-anchor="middle" fill="#555">Each device has an embedded 2-port switch</text>
<text x="450" y="468" text-anchor="middle" fill="#555">Latency grows with hop count</text>
<text x="750" y="300" text-anchor="middle" font-weight="bold">Typical technology mapping</text>
<text x="625" y="330">Bus: PROFIBUS DP, Modbus RTU, CAN</text>
<text x="625" y="354">Trunk-spur: PROFIBUS PA, FF H1, DeviceNet</text>
<text x="625" y="378">Star: switched Ethernet, IO-Link</text>
<text x="625" y="402">Line: PROFINET, EtherCAT, EtherNet/IP</text>
<text x="625" y="426">Ring: MRP, DLR, HSR, EtherCAT ring</text>
<text x="625" y="450">Tree: plant LAN, Ethernet-APL</text>
<text x="625" y="474">Mesh: WirelessHART, ISA100.11a</text>
</svg>

#### Topology Comparison

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Bus (multidrop) | All nodes tap one shared medium | Minimal cable; simple | Shared medium; termination and stub limits; one break can split the network; hard to isolate faults |
| Trunk-and-spur | Main trunk with short branch spurs to devices | Structured; devices can be added or removed at couplers | Spur length limits; trunk is a single point of failure |
| Star | Every node connects to a central switch or hub | Fault isolation per port; easy diagnostics; scalable | More cable; central device is a single point of failure |
| Line (daisy chain) | Devices with embedded 2-port switches in series | Very low cabling cost; natural for machines | A failure or power loss splits the chain downstream; latency accumulates |
| Ring | Line closed on itself | Tolerates a single link or node failure | Needs a redundancy protocol; recovery time is non-zero; ring size limits |
| Tree | Hierarchy of stars | Maps to plant structure; segments traffic | Upper-layer switches are critical |
| Mesh | Multiple paths between nodes | High resilience | Loop prevention or routing needed; complex to engineer |

#### Protocol-to-Topology Mapping

| Technology | Medium | Supported topologies | Notes |
| --- | --- | --- | --- |
| PROFIBUS DP | RS-485 (TIA/EIA-485) twisted pair | Bus (line) with repeaters | 9.6 kb/s to 12 Mb/s; 32 stations per segment |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | IEC 61158-2 Manchester Bus Powered (MBP), 31.25 kb/s | Trunk-and-spur, bus, tree | Bus-powered; intrinsic safety capable |
| Modbus RTU | RS-485 or RS-232 | Bus (daisy chain) | Up to 247 slave addresses |
| CANopen / DeviceNet | CAN (ISO 11898-2) differential pair | Bus, trunk-and-drop | 120 Ω termination at both ends; DeviceNet carries 24 V power in the cable |
| AS-Interface | Unshielded 2-wire flat cable (data + power) | Line, star, tree (free topology) | Piercing connectors; typically 100 m per segment, extendable with repeaters |
| IO-Link | 3- or 5-wire unshielded cable | Point-to-point only | Maximum 20 m between master port and device |
| PROFINET | Ethernet copper or fiber | Star, line, tree, ring (MRP) | Devices often integrate 2-port switches |
| EtherNet/IP | Ethernet copper or fiber | Star, line, ring (DLR) | DLR = Device Level Ring |
| EtherCAT | Ethernet (100BASE-TX/FX), E-bus | Line, tree, branch, ring (cable redundancy) | Frames are processed on the fly |
| Modbus TCP, OPC UA | Ethernet | Any switched topology | Runs over IP |
| Ethernet-APL | 10BASE-T1L single pair, Type A cable | Trunk-and-spur (switched) | Up to 1000 m trunk, 200 m spurs |

---

### Plant Network Architecture

Large plants use a **hierarchical (tiered) architecture**. The enterprise and cloud layer connects through an industrial demilitarized zone (DMZ) to a plant core. The core feeds area distribution switches, which feed cell or machine networks that terminate in fieldbus segments. ISO/IEC 11801-3 (generic cabling for industrial premises) and IEC 61918 (installation of communication networks in industrial premises) describe this structure as backbone, distribution, and machine- or cell-level cabling. The IEC 62443 zones-and-conduits model is typically overlaid on the same hierarchy.

```mermaid
flowchart TD
    ENT["Enterprise IT / Cloud"] --> DMZ["Industrial DMZ (firewalls, historian replica)"]
    DMZ --> CORE["Plant Core (redundant L3 switches, fiber backbone)"]
    CORE --> DIST1["Area Distributor A (managed switch pair)"]
    CORE --> DIST2["Area Distributor B (managed switch pair)"]
    DIST1 --> RING1["Cell Ring 1 (MRP / DLR)"]
    DIST2 --> LINE2["Machine Line (EtherCAT / PROFINET)"]
    RING1 --> PLC1["PLC / Drives / Remote I/O"]
    LINE2 --> PLC2["Controller / Servo Drives"]
    PLC1 --> FB1["Fieldbus: PROFIBUS DP / IO-Link / AS-Interface"]
    PLC2 --> FB2["Sensors / Actuators"]
```

Design principles:

- **Fiber for backbone and inter-building links.** Fiber gives distance, galvanic isolation, and immunity to electromagnetic interference (EMI) and ground potential differences.
- **Copper for cell and machine level.** Copper is cheaper to terminate and can carry power on some media (Ethernet-APL, AS-Interface, DeviceNet, MBP).
- **Keep fault domains small.** Segment cells so that a cable fault or broadcast storm in one cell does not propagate plant-wide.
- **Plan for growth.** Reserve spare switch ports, conduit capacity, and cabinet space (a common guideline is 20–30% spare, [Unverified] varies by owner standard).

---

### Redundancy Topologies

| Mechanism | Standard / owner | Principle | Recovery behavior |
| --- | --- | --- | --- |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | A Media Redundancy Manager (MRM) blocks one ring port in normal operation and unblocks it on failure | Configurable profiles, commonly 500, 200, 30, and 10 ms; achievable time depends on ring size and device support |
| DLR (Device Level Ring) | ODVA (EtherNet/IP) | A ring supervisor sends beacon frames and blocks one port; nodes detect faults by lost beacons | Typically a few milliseconds to tens of milliseconds [Unverified] |
| RSTP (Rapid Spanning Tree Protocol) | IEEE 802.1D / 802.1Q | Spanning tree computed over a meshed topology | From tens of milliseconds to seconds, depending on topology and configuration |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Two independent LANs; each frame is duplicated and the duplicate is discarded at the receiver | Zero recovery time |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Ring in which each frame is sent in both directions and duplicates are discarded | Zero recovery time |
| EtherCAT cable redundancy | EtherCAT Technology Group | Master with two ports closes a line into a ring | Fast switchover without frame loss in the process data cycle [Unverified] for specific configurations |

Choosing a mechanism:

- Use MRP or DLR when devices contain embedded switches and the recovery time must be below the control application's watchdog time.
- Use PRP or HSR when zero-loss switchover is required (for example, protection and drive-synchronous applications). PRP needs duplicated infrastructure; HSR needs HSR-capable nodes.
- Use RSTP for meshed backbone links where seconds of reconfiguration are acceptable.

#### Availability Modeling

For independent components, the availability of a series path is the product of the component availabilities:

$$A_{series} = \prod_{i} A_i$$

When two disjoint paths exist (ideal ring, ignoring switchover time), the system is available if at least one path is available:

$$A_{redundant} = 1 - \prod_{j}\left(1 - A_{path,j}\right)$$

**Example**

The script compares a line and a ring of 5 switches, each with one device. The controller attaches at one end of the line, or at both ends of the ring. Each hop consists of one link and one switch. This is a simplified model: failures are independent, recovery time is ignored, and the values are illustrative.

```python
A_LINK, A_SW, N = 0.999, 0.9999, 5
f = A_LINK * A_SW  # availability of one hop (link + switch)

print("k  line      ring")
for k in range(1, N + 1):
    a_line = f**k
    a_ring = 1 - (1 - f**k) * (1 - f**(N + 1 - k))
    print(f"{k}  {a_line:.6f}  {a_ring:.6f}")
```

**Output**



```
k  line      ring
1  0.998900  0.999994
2  0.997801  0.999990
3  0.996704  0.999989
4  0.995608  0.999990
5  0.994513  0.999994
```

**Conclusion**

With these illustrative values, the last device in the line is unavailable about $(1 - 0.994513) \times 8760 \approx 48$ hours per year, while the worst device in the ring is unavailable about $(1 - 0.999989) \times 8760 \approx 0.1$ hours (roughly 6 minutes) per year. The model assumes instantaneous switchover, so real ring recovery time and any application watchdog trips add to the downtime.

---

### Copper Fieldbus Cabling by Technology

#### RS-485 and PROFIBUS DP

PROFIBUS DP (a master-slave fieldbus using RS-485 signaling) specifies Type A cable (IEC 61158-2 Type 3):

| Parameter | Typical value |
| --- | --- |
| Construction | Shielded twisted pair, 0.64 mm conductor (about 22 AWG) |
| Characteristic impedance | 135–165 Ω |
| Capacitance | Below 30 pF/m |
| Loop resistance | Below 110 Ω/km |
| Conductor colors | Green = A (RxD/TxD-N), red = B (RxD/TxD-P) |

Maximum segment length depends on the data rate:

| Data rate | Maximum segment length (Type A) |
| --- | --- |
| 9.6 – 93.75 kb/s | 1200 m |
| 187.5 kb/s | 1000 m |
| 500 kb/s | 400 m |
| 1.5 Mb/s | 200 m |
| 3 – 12 Mb/s | 100 m |

Additional rules:

- Maximum 32 stations per segment (repeaters count as stations). Repeaters extend the network up to 126 addresses; the permitted number of repeaters in series depends on the repeater specifications [Unverified: commonly cited as up to 9, but vendor limits can be lower].
- **Termination** is required at both ends of each segment, using an active network of 390 Ω pull-up (to VP, +5 V), 220 Ω between A and B, and 390 Ω pull-down (to ground). The termination network must be powered, which is why the end devices must stay powered or use a repeater or terminator with its own supply.
- **Stubs (spur lines)**: at 12 Mb/s and 6 Mb/s no stubs are allowed. At 1.5 Mb/s the total stub length per segment is limited to a few meters (about 6.6 m in PI guidance) [Unverified, confirm against the PROFIBUS installation guideline].
- Use special bus connectors with a termination switch or active terminators, not ad hoc T-splices.

Generic RS-485 (for example, Modbus RTU) follows the same principles: two-wire half-duplex, 120 Ω nominal line impedance for common twisted pair, termination at both ends, daisy-chain wiring with minimal stubs, and typical reach of 1200 m at 9.6 kb/s decreasing with speed. The classical load limit is 32 unit loads per driver, which can be increased with 1/2-, 1/4-, or 1/8-unit-load receivers.

#### CAN, CANopen, and DeviceNet

CAN (ISO 11898-2) uses a differential pair with 120 Ω termination at both ends of a linear bus. The usable length is bounded by the bit time and the propagation and node delays. Typical guideline values (CANopen CiA 301 style) are:

| Bit rate | Typical maximum bus length |
| --- | --- |
| 1 Mb/s | 25 m |
| 500 kb/s | 100 m |
| 250 kb/s | 250 m |
| 125 kb/s | 500 m |
| 50 kb/s | 1000 m |

These are guideline values; actual limits depend on cable, node delay, and sample-point settings. DeviceNet (CIP over CAN) uses a trunk-and-drop layout with a five-wire cable (CAN pair, 24 V power pair, shield). Typical trunk lengths are 500 m at 125 kb/s with thick cable, 250 m at 250 kb/s, and 100 m at 500 kb/s, with up to 64 nodes.

#### IEC 61158-2 MBP (PROFIBUS PA and FOUNDATION Fieldbus H1)

MBP (Manchester Bus Powered) carries 31.25 kb/s data and DC power on one pair. Transmitting devices modulate about ±9 mA on the supply current.

| Parameter | Typical value |
| --- | --- |
| Cable | Type A: shielded twisted pair, 18 AWG (0.8 mm²), about 44 Ω/km loop resistance, 100 Ω ±20% impedance at 31.25 kHz |
| Maximum segment length (including spurs) | 1900 m (non-Ex, Type A) |
| Termination | 100 Ω + 1 µF in series, at both trunk ends |
| Supply range (non-Ex) | 9–32 V DC at the device |
| Device current draw | Typically 10–20 mA |
| Device count | Up to 32 per segment (non-Ex); fewer in Ex segments because of current limits |
| Spur length | Up to about 120 m for few spurs, decreasing as the number of spurs increases (see FF and PA guidelines) |

Intrinsically safe segments are typically designed with the FISCO model (IEC 60079-27), which defines permitted cable parameters and a power supply characteristic so that no per-device entity calculation is needed.

#### AS-Interface and IO-Link

- **AS-Interface**: yellow flat cable carrying data and 24–30 V DC power on the same two conductors; a black cable carries auxiliary 24 V power. Piercing contacts allow free branching (line, star, tree). Typical segment length is 100 m, extendable with repeaters or extension plugs.
- **IO-Link**: point-to-point 3-wire (or 5-wire) unshielded cable up to 20 m. Standard rates are 4.8 kb/s (COM1), 38.4 kb/s (COM2), and 230.4 kb/s (COM3). Because it is strictly point-to-point, IO-Link has no termination or stub rules.

#### Industrial Ethernet Copper

| Item | 100BASE-TX | 1000BASE-T |
| --- | --- | --- |
| Pairs used | 2 (pins 1,2 and 3,6) | 4 |
| Cable category | Cat 5e or better | Cat 5e/6 or better |
| Channel length | 100 m (90 m permanent link + 10 m of patch cords) | 100 m |
| Typical industrial connector | M12 D-coded (4-pin) or RJ45 | M12 X-coded (8-pin) or RJ45 |

PROFINET cable types:

- **Type A**: fixed installation, no movement after installation.
- **Type B**: flexible, occasional movement (for example, during installation or maintenance).
- **Type C**: special applications with continuous movement (drag chains, torsion).

Stranded flexible conductors have higher attenuation than solid conductors, so the maximum segment length is often derated (a factor of about 1.2 on attenuation is commonly applied for stranded patch cable; confirm in ISO/IEC 11801 and the cable datasheet). Ethernet-APL, which extends Ethernet to two-wire process field devices over Type A cable with trunk lengths up to 1000 m, is a separate physical layer and is not covered by the 100 m limit.

---

### Cable Construction and Selection

| Feature | Options | Selection guidance |
| --- | --- | --- |
| Conductor | Solid, stranded (class 5/6 flexible) | Solid for fixed runs (lower attenuation, better contact in IDC); stranded for moving or patching |
| Shielding | Unshielded (U/UTP), foil (F/UTP), braid (SF/UTP), foil per pair plus braid (S/FTP) | Industrial areas with VFDs and welders: braid plus foil (S/FTP or SF/UTP); braid gives low-frequency shield current capacity, foil gives high-frequency coverage |
| Jacket | PVC, PUR, PE, TPE, FRNC/LSZH | PUR for oil, abrasion, and drag chains; LSZH for enclosed or public areas; PE for outdoor/UV or buried duct; check chemical exposure |
| Temperature range | Fixed vs. flexing ranges differ | Use the datasheet's flexing temperature for moving applications |
| Mechanical class | Fixed, flexible, continuous flex, torsion | Match to PROFINET Type A/B/C or manufacturer's cycle ratings |
| Flame / fire rating | IEC 60332 series, local codes | Follow site regulation and cable-tray classification |
| Approvals | UL/CSA, ATEX/IECEx (for IS cables), marine | Required for hazardous or marine locations |

**Copper temperature effect.** Conductor resistance rises with temperature:

$$R(T) = R_{20}\left[1 + 0.00393\,(T - 20)\right]$$

For Type A cable at 44 Ω/km (20 °C) in a hot cable tray at 60 °C, the resistance becomes $44 \times (1 + 0.00393 \times 40) \approx 50.9$ Ω/km, which matters for bus-powered voltage budgets.

---

### Signal Integrity: Termination, Reflections, and Stubs

A cable behaves as a transmission line when its electrical length is a significant fraction of the signal rise time. A mismatched termination reflects part of the incident wave. The reflection coefficient at a load is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

- Open end ($Z_L \to \infty$): $\Gamma = +1$ (full reflection, same polarity).
- Short circuit ($Z_L = 0$): $\Gamma = -1$ (full reflection, inverted).
- Matched ($Z_L = Z_0$): $\Gamma = 0$.

**Example**

A 150 Ω PROFIBUS cable terminated with 220 Ω:

$$\Gamma = \frac{220 - 150}{220 + 150} = \frac{70}{370} \approx 0.19$$

About 19% of the incident amplitude reflects, which is tolerable. A missing terminator gives $\Gamma \approx 1$ and typically produces intermittent errors at high data rates.

**Rule of thumb for stubs.** Treat a stub as a transmission line (and avoid it) when its one-way propagation delay exceeds about one sixth of the signal rise time. [Inference] This is a general design heuristic, not a standard requirement. With a propagation delay of about 5 ns/m (velocity factor around 0.66), a driver with a 10 ns rise time gives a limit of roughly $\frac{10\ \text{ns}}{6 \times 5\ \text{ns/m}} \approx 0.33$ m, which illustrates why stubs are prohibited at 12 Mb/s.

**Key Points**

- Terminate only at the two physical ends of the bus, never in the middle.
- Prefer daisy-chain wiring (cable enters and leaves each device connector) to T-stubs.
- Bias (fail-safe) resistors define the idle state on RS-485 and are usually integrated in the PROFIBUS active termination.
- A quick offline check on a PROFIBUS segment with both terminators unpowered is a resistance of about 110 Ω between A and B (two 220 Ω in parallel). Values far from this suggest a missing terminator, a short, or an extra terminator.

---

### Fiber Optic Cabling

Fiber is preferred where distance, galvanic isolation, lightning exposure, or EMI immunity are required.

| Fiber type | Typical use | Typical reach examples |
| --- | --- | --- |
| Multimode OM1 (62.5/125 µm) | Legacy installations | 100BASE-FX up to 2 km; 1000BASE-SX about 220–275 m |
| Multimode OM2/OM3/OM4 (50/125 µm) | Plant backbone, cell links | 100BASE-FX up to 2 km; 1000BASE-SX about 550 m; 10GBASE-SR about 300–400 m on OM3/OM4 |
| Single-mode OS1/OS2 (9/125 µm) | Long-haul, campus | 100BASE-LX10 up to 10 km; 1000BASE-LX about 5 km (longer with extended optics) |

Common connectors are LC (small form factor), SC, ST (legacy), and ruggedized or hybrid variants for IP67 equipment. Reach values depend on transceiver class and fiber grade; confirm with the transceiver datasheet.

The link power budget margin is:

$$M = P_{tx} - S_{rx} - \alpha_f L - n_c \alpha_c - n_s \alpha_s$$

where $P_{tx}$ is transmit power (dBm), $S_{rx}$ is receiver sensitivity (dBm), $\alpha_f$ is fiber attenuation (dB/km), $L$ is length (km), $n_c$ and $\alpha_c$ are the connector count and loss per connector, and $n_s$ and $\alpha_s$ are the splice count and loss per splice. A margin of at least 3 dB is commonly kept for aging and repairs.

**Example**

```python
p_tx, s_rx = -15.0, -31.0        # dBm, illustrative 100BASE-FX class values
length_km, a_fiber = 2.0, 1.0    # km, dB/km (illustrative multimode at 1300 nm)
n_conn, a_conn = 4, 0.5
n_splice, a_splice = 2, 0.1

budget = p_tx - s_rx
loss = length_km * a_fiber + n_conn * a_conn + n_splice * a_splice
margin = budget - loss

print(f"Available budget : {budget:.1f} dB")
print(f"Total link loss  : {loss:.2f} dB")
print(f"Remaining margin : {margin:.2f} dB")
```

**Output**



```
Available budget : 16.0 dB
Total link loss  : 4.20 dB
Remaining margin : 11.80 dB
```

**Conclusion**

The link passes with a comfortable margin. Real designs must use the transceiver and cable datasheet values, and measured end-to-end loss from an optical loss test set (OLTS) or optical time-domain reflectometer (OTDR).

Installation notes for fiber: respect minimum bend radius (commonly 10 times cable diameter during installation and 15–20 times under pull tension [Unverified], check datasheet), keep end faces clean (contamination is a leading cause of high loss), and never look into a live fiber or transmitter.

---

### Connectors and Pinouts

| Connector | Standard / use | Notes |
| --- | --- | --- |
| D-sub 9 | PROFIBUS DP (IP20) | Pin 3 = B (RxD/TxD-P), pin 8 = A (RxD/TxD-N), pin 5 = DGND, pin 6 = VP (+5 V) |
| M12 A-coded | Sensors, CANopen, DeviceNet, IO-Link | 4- or 5-pin |
| M12 B-coded | PROFIBUS DP (IP65/67) | Pin 1 = VP, pin 2 = A, pin 3 = DGND, pin 4 = B, pin 5 = shield |
| M12 D-coded (IEC 61076-2-101) | 100 Mbit/s Ethernet (IP65/67) | 4-pin: pin 1 = TD+, pin 2 = RD+, pin 3 = TD−, pin 4 = RD− |
| M12 X-coded | 1 Gbit/s and 10 Gbit/s Ethernet | 8-pin, shielded |
| RJ45 (IEC 60603-7) | Ethernet in cabinets (IP20) | Pins 1,2 = TX, pins 3,6 = RX for 100BASE-TX |
| RJ45 push-pull (IEC 61076-3-117) | Ethernet in harsher locations | Rugged housing, protection up to IP67 |
| M8 / M12 power coding | Power (L-, T-, K-coded) | Do not mix with data-coded connectors |
| IEC 63171 family | Single Pair Ethernet connectors | Includes industrial SPE variants |

Practical rules:

- Use field-attachable connectors only with the cable type and wire gauge they were designed for, and follow the manufacturer's stripping and shield-clamping instructions.
- Preassembled and factory-tested cables reduce termination errors, particularly for M12 Ethernet.
- Protect unused ports with caps to maintain the ingress protection (IP) rating and to prevent unauthorized access.
- Each additional mated pair adds insertion loss and return loss; count connectors against the channel budget.

---

### Grounding, Shielding, EMC, and Segregation

#### Equipotential Bonding

All cabinets, machines, and cable trays in an installation should be connected into a meshed equipotential bonding network (see IEC 60364-5-54, EN 50310). Potential differences between two ends of a shielded cable drive equalizing current through the shield, which couples noise into the data pair and can overheat the shield. A TN-S power system (separate neutral and protective earth) is preferred over TN-C, because neutral currents in a combined PEN conductor can flow over bonding paths and shields.

Options when potential differences cannot be eliminated:

1. Add a parallel bonding conductor (large cross-section, often 16 mm² copper or more) alongside the data cable; metallic cable trays also act as bonding conductors.
2. Use fiber optic links, which break the galvanic path.
3. Use a capacitively coupled shield at one end (see below).

#### Shield Termination

| Method | Description | Typical use |
| --- | --- | --- |
| Both ends, 360° | Shield bonded to ground through a low-impedance circumferential clamp at each cabinet entry | Default for fieldbus and Ethernet in industrial plants; best high-frequency shielding |
| One end only | Shield bonded at one end, floating at the other | Low-frequency analog; avoids ground loops; poor HF protection |
| One end direct, other end capacitive | Small capacitor (for example, with high-voltage rating) at the floating end | Hazardous-area MBP segments and areas with potential differences; HF coupled, DC blocked |

Rules:

- Terminate the shield with a metallic clamp over the full circumference at the cabinet entry (the "pigtail" practice of twisting the shield into a wire and bonding it to a terminal has high inductance and loses shielding at high frequency).
- Do not use the shield as a signal return or power conductor.
- Avoid breaking the shield at intermediate connectors; use connectors with 360° shield contact.
- In hazardous areas, follow the intrinsic safety certificate for shield grounding requirements.

#### Segregation from Interference Sources

Data cables should be separated from power, VFD output, and switching cables, and should cross them at 90°. Cable trays with metal dividers, or separate closed metal ducts, reduce the required distance. The governing documents are EN 50174-2, IEC 61918, and the installation guidelines of each fieldbus organization.

| Interference source | Indicative minimum separation without metallic divider | Notes |
| --- | --- | --- |
| 24 V DC signal / control cables | About 100 mm | [Unverified, confirm per guideline] |
| AC power up to 400 V | About 200 mm | [Unverified, confirm per guideline] |
| VFD output (motor) cables, high-current, welders | About 300 mm or more, with shielded motor cable | [Unverified, confirm per guideline] |
| Lightning protection down-conductors | Per IEC 62305 separation distances | Fiber is advisable |

Other EMC measures: use shielded motor cables with 360° termination at both ends, add line filters on drives, keep cable loops small, avoid routing data cables parallel to power cables for long distances, and install surge protective devices (SPD) on data lines entering from outdoors or between buildings.

---

### Power and Voltage Drop in Bus-Powered Segments

For a trunk carrying total current $I_{tot}$ to devices at the far end, the worst-case voltage at the farthest device is:

$$V_{far} = V_s - I_{tot}\, r'\, L$$

where $r'$ is the loop resistance per unit length and $L$ is the trunk length.

**Example**

An MBP segment with a 24 V supply, 800 m trunk, ten devices drawing 15 mA each (150 mA total, worst case assumed at the far end), and Type A cable:

- At 20 °C ($r' = 44$ Ω/km): $V_{far} = 24 - 0.150 \times 44 \times 0.8 = 18.72$ V.
- At 60 °C ($r' \approx 50.9$ Ω/km): $V_{far} = 24 - 0.150 \times 50.92 \times 0.8 \approx 17.89$ V.

Both exceed the 9 V minimum for non-Ex devices. In intrinsically safe segments the supply voltage and available current are much lower, so this calculation often becomes the limiting design constraint and may reduce the number of devices per segment.

**Key Points**

- The distributed load is less severe than the worst case above, but design with the worst case unless a verified calculation shows otherwise.
- Include the voltage drop of spurs and the minimum device input voltage from each device datasheet.
- Reserve current for future devices, and check short-circuit protection (spur short-circuit protectors/field barriers) so that one faulty spur does not collapse the segment.

---

### Hazardous Area Installation

In explosive atmospheres (gas Zones 0/1/2, dust Zones 20/21/22, or Class/Division areas in North America) the installation must comply with the applicable explosion protection rules (IEC 60079 series, ATEX/IECEx, NEC/CEC). Typical concepts used for communication networks:

- **Intrinsic safety (Ex i)**: energy limitation. Fieldbus segments use FISCO (IEC 60079-27) or the entity concept; Ethernet-APL uses the 2-WISE concept (IEC 60079-47).
- **Increased safety (Ex e)** and **non-sparking (Ex nA/ec)** for less demanding zones.
- **Flameproof enclosures (Ex d)** for housings and some equipment.

Practical guidelines:

- Keep intrinsically safe circuits separate from non-IS circuits (separation, marking, light blue conduit or cable jacket color is common practice).
- Document the segment with the certificates, cable parameters (capacitance and inductance per length), and the maximum length and device count allowed by the certification.
- Install field barriers or segment couplers at the boundary between safe and hazardous areas according to the certificates.
- Hazardous-area work needs qualified personnel and a work permit process.

---

### Installation Practices

#### Planning and Documentation

- Perform a site survey: area classification, ambient temperature, chemical exposure, vibration, EMI sources, and available routes.
- Create a cable schedule with unique IDs, cable type, length, route, connector types, and termination points, then label both ends and the intermediate pull points (consider ISO/IEC 81346 or the plant's labeling standard).
- Use a topology and IP/address plan: PROFIBUS station addresses, CAN node IDs, IP/VLAN assignments, switch port maps.

#### Mechanical Handling

| Aspect | Typical practice | Notes |
| --- | --- | --- |
| Bend radius (fixed installation) | At least 4× outer diameter for twisted-pair data cable | Datasheet values govern |
| Bend radius (flexible / drag chain) | 8–15× outer diameter | Match to chain manufacturer and cable rating |
| Maximum pulling tension | About 110 N for 4-pair twisted pair data cable (per TIA-568.2) | Use cable-specific limits for other cable types |
| Support and strain relief | Avoid hanging by connector; clamp near entry | Prevents shield and conductor damage |
| Cable ties | Moderate tension; avoid crushing | Over-tightened ties degrade pair geometry |
| Slack and service loops | Leave service loop at devices and cabinets | Needed for re-termination |

For moving applications (robots, drag chains, torsion): use cables specified for the actual motion (cycles, bend radius, travel, torsion angle), keep the cable free to move in the chain without tension, and keep shields and conductors continuous without splices in the flexing section.

#### Cabinet and Termination

- Enter cables through shielded glands or entry plates that bond the shield over 360°.
- Separate power wiring and data wiring within cabinets and keep data wiring away from contactors, drives, and transformers.
- Keep untwisted length at terminations as short as possible (for Ethernet copper, typically no more than about 13 mm for Cat 5e/6 category compliance [Unverified], per connector instructions).
- Maintain consistent wiring standards (T568A or T568B) for RJ45 terminations at both ends of the same link.

---

### Testing, Certification, and Commissioning

```mermaid
flowchart LR
    A["Site survey and area classification"] --> B["Topology and cable design"]
    B --> C["Power and segregation plan"]
    C --> D["Cable pulling and routing"]
    D --> E["Termination and shield bonding"]
    E --> F["Cable certification tests"]
    F --> G{"Pass?"}
    G -- "No" --> E
    G -- "Yes" --> H["Device commissioning and diagnostics"]
    H --> I["Acceptance test and as-built documentation"]
```

#### Cable-Level Tests

| Test | Applies to | What it verifies |
| --- | --- | --- |
| Visual inspection | All | Routing, bend radius, labeling, shield clamps, connector seating |
| Continuity / wire map | Copper | Opens, shorts, miswires, split pairs, shield continuity |
| Loop resistance | Fieldbus pairs | Cable length and quality against the voltage budget |
| Insulation resistance | Fieldbus pairs, power-carrying data cables | Insulation damage or moisture; use the test voltage allowed by the cable datasheet and disconnect electronics first |
| Length and propagation delay | Copper (TDR) | Length, location of impedance discontinuities, opens |
| Certification (ISO/IEC 11801 Class D/E/EA permanent link) | Ethernet copper | Insertion loss, NEXT, return loss, delay skew against category limits |
| OLTS / OTDR | Fiber | End-to-end loss, location of splice and connector events |

#### Network-Level Tests and Commissioning

- **PROFIBUS**: use a physical-layer tester or diagnostic repeater to check signal amplitude, reflections, and per-station signal quality; verify termination at both segment ends and that no extra terminators are active.
- **MBP**: measure segment supply voltage, per-device voltage, and signal level; confirm terminators at both trunk ends and spur lengths within limits.
- **Industrial Ethernet**: check link speed and duplex on every port, switch counters (CRC/FCS errors, discards, link flaps), LLDP neighbor data against the as-built topology, and ring redundancy by deliberately disconnecting a link while observing recovery time.
- **Wireless** (WirelessHART, ISA100.11a, Wi-Fi, 5G): survey coverage and signal quality, and verify coexistence with other radios in the same band.

Commissioning records should contain test results, firmware versions, configuration backups, final topology and IP maps, and shield-bonding photographs or checklists. Provide as-built drawings to maintenance.

---

### Latency and Topology Impact

In a store-and-forward line topology, each hop adds a frame transmission time, internal switch latency, and cable propagation delay:

$$t_{one\text{-}way} = n\,(t_{tx} + t_{sw} + t_{prop}), \qquad t_{tx} = \frac{8\,L_{frame}}{R_b}$$

**Example**

The script uses a 100-byte frame at 100 Mb/s, 2 µs internal latency per switch, and 50 m between devices at about 5 ns/m. The hop count $n$ is the number of store-and-forward link traversals. This is a simplified illustrative model; real devices differ (cut-through and on-the-fly processing devices such as EtherCAT slaves have much lower per-node delay).

```python
R_B = 100e6              # bit/s
FRAME_BYTES = 100        # bytes on the wire, excluding inter-frame gap
T_SW = 2.0e-6            # s, internal latency per switch (illustrative)
CABLE_M = 50             # m per segment
T_PROP = CABLE_M * 5e-9  # s, about 5 ns/m

t_tx = FRAME_BYTES * 8 / R_B
for n in (1, 5, 10, 20, 30):
    t = n * (t_tx + T_SW + T_PROP)
    print(f"{n:2d} hops: one-way {t*1e6:7.2f} us, round trip {2*t*1e6:7.2f} us")
```

**Output**



```
 1 hops: one-way   10.25 us, round trip   20.50 us
 5 hops: one-way   51.25 us, round trip  102.50 us
10 hops: one-way  102.50 us, round trip  205.00 us
20 hops: one-way  205.00 us, round trip  410.00 us
30 hops: one-way  307.50 us, round trip  615.00 us
```

**Conclusion**

Latency grows linearly with hop count, and each hop is dominated by frame transmission time at 100 Mb/s. For motion-control cycle times in the hundreds of microseconds, long store-and-forward lines are a design risk, so deep lines should be avoided or replaced by stars, by synchronous (IRT/TSN) mechanisms, or by on-the-fly processing protocols. Ring redundancy also changes the worst-case path length after a failure: the device farthest from the controller in the intact ring may become the longest path in the reconfigured line.

---

### Troubleshooting

| Symptom | Likely causes | Approach |
| --- | --- | --- |
| Intermittent errors correlated with drive operation | Poor shield termination, insufficient segregation, ground potential differences | Inspect 360° shield clamps, reroute away from VFD cables, check equipotential bonding, consider fiber |
| PROFIBUS station missing or retries high | Missing or double termination, A/B swapped, stub too long, too many stations | Measure resistance with power off (about 110 Ω between A and B), check A/B colors, remove stubs, add repeater |
| Entire bus fails when one device is unplugged | Termination integrated in the unplugged connector or device | Use a connector with bypassed termination, or a dedicated active terminator |
| Ethernet link negotiates 100 Mb/s instead of 1 Gb/s | Damaged pair (1000BASE-T needs 4 pairs), poor termination, wrong cable category | Wire-map test, re-terminate, replace cable |
| High CRC / FCS errors | EMI, damaged cable, excessive length, poor termination | Cable certifier, TDR, shield check, replace patch cords |
| Late collisions / duplex mismatch | One side forced to fixed speed/duplex, the other autonegotiating | Configure both ends consistently |
| Ring does not recover or recovers slowly | Multiple ring managers, unsupported device in ring, wrong profile | Verify manager role, ring ports, and recovery profile on every node |
| Device resets under load on bus-powered segment | Voltage drop below device minimum | Recalculate budget with temperature effect, shorten trunk, split segment |
| Broadcast storm | Unintended loop, missing loop protection | Enable RSTP or ring protocol, check cabling against the as-built topology, enable storm control |

Always change one thing at a time, compare against the as-built documentation, and keep a baseline of healthy diagnostic values (signal quality, error counters, supply voltage) for comparison.

---

### Security and Physical Protection

Physical access is a network access path. Recommendations in line with the IEC 62443 zones-and-conduits model:

- Lock cabinets and junction boxes; use tamper detection where appropriate.
- Disable or physically block unused switch ports; use port security or IEEE 802.1X where supported.
- Place firewalls or industrial DMZ components between IT and OT zones, and route inter-zone traffic through defined conduits.
- Separate safety, control, and enterprise traffic with VLANs or physical separation, and document the allowed flows.
- Treat fieldbus tap points (open connectors, spare spurs) as potential attack surfaces.

---

### Design Checklist

1. Classify every location (hazardous area, temperature, ingress, chemical, mechanical stress).
2. Select the technology and topology for each layer (backbone, cell, machine, field) and define the redundancy requirement per layer.
3. Verify length, device-count, and stub limits for the selected data rate against the relevant fieldbus specification.
4. Calculate the voltage budget for any bus-powered segment (worst case, including temperature).
5. Select cable type for each route (fixed, flexible, outdoor, chemical, flame rating, shield construction).
6. Plan routes with segregation from power and VFD cables, and 90° crossings.
7. Define grounding: equipotential bonding, shield termination method, and hazardous-area requirements.
8. Define connectors, protection ratings, and labeling.
9. Define test and acceptance procedures and the documentation package.
10. Reserve spare capacity (ports, conduit, cabinet space, power) and plan firmware and configuration management.

### Common Pitfalls

- Extending a segment beyond the length limit for its data rate, or adding T-stubs at high rates.
- Missing, doubled, or unpowered termination.
- Mixing cable types (for example, PROFIBUS cable with different impedance) within one segment.
- Bonding shields through pigtails or only at one end without a deliberate reason.
- Running fieldbus cables in the same tray as VFD motor cables.
- Ignoring temperature and aging in voltage-drop and attenuation calculations.
- Building long store-and-forward lines for latency-critical control without calculating cumulative delay.
- Skipping documentation and baseline measurements, which makes later troubleshooting guesswork.
- Treating redundancy as plug-and-play: ring managers, profiles, and uplinks must be explicitly engineered and tested.

**Conclusion**

Network topology, cabling, and installation quality set the ceiling for the reliability and determinism of every industrial communication system. The topology determines fault behavior and latency, the cable and its limits determine achievable speed and reach, and the installation practices (termination, bonding, segregation, hazardous-area compliance) determine whether the system works in the presence of real-world noise and faults. A disciplined approach, covering design calculations, standards-based installation, certification testing, and complete documentation, produces networks that are robust at commissioning and maintainable over decades of plant life.

**Related Topics**

- IEC 61918 and the IEC 61784-5 installation profile series
- ISO/IEC 11801-3 industrial premises cabling and EN 50174-2 installation practice
- PROFIBUS and PROFINET installation guidelines (PI)
- EtherNet/IP and DeviceNet planning and installation guidance (ODVA)
- FISCO, entity concept, and Ethernet-APL 2-WISE intrinsic safety design
- MRP (IEC 62439-2), DLR, PRP/HSR (IEC 62439-3), and RSTP configuration
- Time-Sensitive Networking (TSN) and deterministic traffic engineering
- EMC design, surge protection, and lightning protection (IEC 62305)
- Fiber optic link design, OLTS and OTDR testing
- Industrial wireless: WirelessHART, ISA100.11a, Wi-Fi, private 5G
- IEC 62443 zones-and-conduits and industrial DMZ design
- Cable management, labeling, and as-built documentation systems