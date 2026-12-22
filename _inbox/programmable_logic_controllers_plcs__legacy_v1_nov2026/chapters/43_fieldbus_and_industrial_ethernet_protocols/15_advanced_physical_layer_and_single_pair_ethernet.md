## Advanced Physical Layer and Single Pair Ethernet


### Introduction and Scope

Industrial communication has relied on specialized physical layers for decades: 4-20 mA loops with HART, PROFIBUS PA and FOUNDATION Fieldbus H1 on two-wire segments, RS-485 for PROFIBUS DP and Modbus RTU, and CAN-based buses. They are robust, but they are slow, protocol-specific, and need gateways to reach Ethernet-based controllers.

**Single Pair Ethernet (SPE)** carries full Ethernet frames over one twisted pair of copper conductors. It is defined by IEEE 802.3 "T1" Physical Layer (PHY) specifications. **Ethernet-APL (Advanced Physical Layer)** builds on the 10BASE-T1L PHY by adding power delivery and intrinsic-safety rules, so Ethernet can reach field instruments in hazardous (explosive-atmosphere) areas.

This reference covers:

- How a single pair carries bidirectional Ethernet.
- The SPE standards family and what each member is for.
- The 10BASE-T1S multidrop mode and its Physical Layer Collision Avoidance (PLCA) scheduling.
- Power over Data Lines (PoDL).
- Ethernet-APL architecture.
- Cabling, connectors, and electrical channel parameters.
- Integration with Programmable Logic Controller (PLC) networks.
- Diagnostics, commissioning, and troubleshooting.

Standards, product profiles, and amendment status evolve, so verify clause numbers, limits, and profile details against current documents before design or procurement.

**Key Points**

- SPE removes the second and third pairs of conventional Ethernet, saving cable weight, space, and connector size.
- 10BASE-T1L reaches up to 1000 m at 10 Mb/s full duplex and is the basis of Ethernet-APL.
- 10BASE-T1S is a short multidrop bus (a shared line with several nodes) at 10 Mb/s that uses PLCA for deterministic access.
- 100BASE-T1 and 1000BASE-T1 give higher speeds over short distances.
- Ethernet-APL combines 10BASE-T1L, power on the same pair, and intrinsic safety (IEC TS 60079-47, 2-WISE) for hazardous areas.
- Real systems are limited as much by power budget, channel quality, and certification as by the nominal link rate.

---

### Motivation: Limits of Legacy Field Physical Layers

| Technology | Medium | Typical Speed | Typical Reach | Power | Main Limitation |
| --- | --- | --- | --- | --- | --- |
| 4-20 mA with HART | Two-wire loop | Analog plus about 1200 b/s digital overlay | Up to roughly kilometers, loop dependent | Loop powered | One variable per loop, very low digital bandwidth |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | Two-wire, Manchester bus powered (MBP) | 31.25 kb/s | Up to about 1900 m per segment | Bus powered, intrinsically safe options | Slow, needs gateways to the control network |
| PROFIBUS DP / Modbus RTU (RS-485) | Shielded pair | Up to 12 Mb/s (PROFIBUS DP) | About 1200 m at low speed, about 100 m at 12 Mb/s | Separate | Speed falls with distance, no native Internet Protocol (IP) |
| IO-Link | 3 to 5 wire M12 | 4.8, 38.4, 230.4 kb/s | 20 m | 24 V | Point-to-point master-device only |
| CAN / CANopen | Differential pair | Up to 1 Mb/s | About 40 m at 1 Mb/s | Separate | Small frames, separate stack |
| Standard 100BASE-TX | Two pairs | 100 Mb/s | 100 m | Separate (or PoE) | Larger cable and connectors, no 1000 m reach |
| 10BASE-T1L / Ethernet-APL | One pair | 10 Mb/s | 1000 m | Power on the same pair | Lower speed than 100BASE-TX |

The 10 Mb/s of 10BASE-T1L is 320 times the 31.25 kb/s of PROFIBUS PA / FOUNDATION Fieldbus H1 ($10{,}000{,}000 / 31{,}250 = 320$), on a comparable two-wire cable run.

---

### Single Pair Ethernet Fundamentals

#### Bidirectional Transmission on One Pair

Conventional 10BASE-T and 100BASE-TX use one pair per direction. SPE uses a single pair for both directions at the same time (full-duplex). Each PHY contains:

- A **hybrid** circuit that separates the transmitted and received signals at the line interface.
- An **echo canceller** (adaptive filter) that subtracts the PHY's own transmitted signal from the received signal.
- An **equalizer** that compensates for frequency-dependent cable loss.
- A **scrambler** and descrambler that whiten the data to flatten the spectrum and aid clock recovery.

Because the echo canceller cannot remove reflections it has not modeled, **return loss** (impedance mismatch) of the link segment directly limits SNR.

#### PAM3 Line Coding

Most SPE PHYs use three-level pulse amplitude modulation (PAM3), with symbol levels $-1$, $0$, $+1$. One PAM3 symbol can carry at most $\log_2 3 \approx 1.585$ bits.

The data rate is:

$$R_b = R_s \times b_{eff}$$

where $R_s$ is the symbol rate (baud) and $b_{eff}$ is the effective payload bits per symbol after coding and overhead.

| PHY | Symbol Rate $R_s$ | Effective bits per symbol | Resulting Rate |
| --- | --- | --- | --- |
| 10BASE-T1L | 7.5 MBd | about 1.33 | 10 Mb/s |
| 100BASE-T1 | 66.67 MBd | 1.5 | 100 Mb/s |
| 1000BASE-T1 | 750 MBd | 1.5 raw, reduced by forward error correction (FEC) overhead | 1000 Mb/s |
| 10BASE-T1S | 25 MBd (differential Manchester) | 0.4 | 10 Mb/s |

**Example**

For 10BASE-T1L, $7.5 \times 1.3333 = 10$ Mb/s. The coding efficiency relative to the PAM3 limit is $1.3333 / 1.585 \approx 84\%$.

For 10BASE-T1S, a 4B5B code expands 10 Mb/s to 12.5 Mb/s. Differential Manchester (DME) then uses two line transitions per bit, so $12.5 \times 2 = 25$ MBd.

#### Master and Slave Roles

In T1 PHYs, one end of a link is the **master** and the other the **slave**. The master sets the transmit clock, and the slave recovers timing from the received signal. Roles are set by configuration (strapping or software), or negotiated with Autonegotiation (Clause 98) on PHYs that support it. If both ends are forced to the same role, the link will not come up.

#### MAC Interfaces and Management

The PHY connects to a Media Access Control (MAC) or switch ASIC through standard interfaces: MII or RMII for 10/100 Mb/s, and RGMII or SGMII for 1 Gb/s. Management uses MDIO (Clause 22 or Clause 45 registers). PHY registers also expose link status, master/slave state, and diagnostics such as a Signal Quality Indicator (SQI) and cable fault detection, whose exact format is vendor-specific.

---

### The SPE Standards Family

| Standard | Rate | Duplex / Topology | Typical Reach | Typical Industrial Use |
| --- | --- | --- | --- | --- |
| 10BASE-T1L (IEEE 802.3cg, Clause 146) | 10 Mb/s | Full duplex, point-to-point | Up to 1000 m | Field instrumentation, long-reach remote I/O, Ethernet-APL |
| 10BASE-T1S (IEEE 802.3cg, Clause 147) | 10 Mb/s | Half-duplex multidrop with PLCA (Clause 148), or full-duplex point-to-point | About 25 m multidrop mixing segment with at least 8 nodes, about 15 m point-to-point | Sensor/actuator buses in machines, in-cabinet wiring |
| 100BASE-T1 (IEEE 802.3bw, Clause 96) | 100 Mb/s | Full duplex, point-to-point | About 15 m defined link segment | Machine vision, motion, compact devices |
| 1000BASE-T1 (IEEE 802.3bp, Clause 97) | 1 Gb/s | Full duplex, point-to-point | About 15 m defined link segment | High-bandwidth sensors and cameras |
| 2.5G/5G/10GBASE-T1 (IEEE 802.3ch) | Multi-gigabit | Full duplex, point-to-point | About 15 m | Automotive-origin, limited industrial use |
| 100BASE-T1L (IEEE 802.3dg) | 100 Mb/s | Full duplex, point-to-point | Hundreds of meters | Longer-reach 100 Mb/s links [Unverified: publication status and exact reach] |
| 10BASE-T1S enhancements (IEEE 802.3da) | 10 Mb/s | Extended multidrop | Longer reach and larger node counts | [Unverified: publication status and details] |

Related building blocks:

- **Clause 104:** Power over Data Lines (PoDL).
- **Clause 98:** Autonegotiation for single-pair PHYs.
- **IEC TS 60079-47:** 2-Wire Intrinsically Safe Ethernet (2-WISE), the intrinsic-safety concept used by Ethernet-APL.
- **ISO/IEC 11801 and IEC 61156 series:** generic cabling and cable specifications.
- **IEC 63171 series:** connector interfaces for single balanced pair data.

Multi-gigabit and automotive-oriented amendments are listed only for orientation. Most industrial SPE deployments use 10BASE-T1L, 10BASE-T1S, and 100BASE-T1.

---

### 10BASE-T1L

#### Characteristics

- **Rate and symbol rate:** 10 Mb/s full duplex, PAM3 at 7.5 MBd.
- **Reach:** up to 1000 m over suitable cable, with a limited number of inline connectors assumed by the reference channel.
- **Transmit amplitude options:** about 1.0 Vpp (lower amplitude, used where energy must be limited, such as in hazardous areas) and about 2.4 Vpp (higher amplitude, needed for the full long-reach channel).
- **Link setup:** Autonegotiation (Clause 98) can advertise capabilities, including the transmit levels and master/slave preference.
- **Power:** may be combined with PoDL on the same pair.

The lower amplitude trades reach for reduced signal energy. A device or port that supports only the lower level may not close a very long link.

#### Frame Timing at Different Rates

The time to serialize one frame onto the wire is:

$$t_{frame} = \frac{8 \times (L_{payload\_frame} + L_{preamble} + L_{IFG})}{R_b}$$

A minimum Ethernet frame is 64 bytes, plus 8 bytes of preamble/SFD and a 12-byte inter-frame gap, so 84 bytes (672 bits) of wire time.

| Rate | 84 B (minimum frame) | 1538 B (maximum standard frame with preamble and gap) |
| --- | --- | --- |
| 10 Mb/s | 67.2 µs | 1230.4 µs |
| 100 Mb/s | 6.72 µs | 123.04 µs |
| 1 Gb/s | 0.672 µs | 12.30 µs |

Propagation delay is $t_p = L / (c \cdot VF)$. With a velocity factor $VF \approx 0.66$ and $L = 1000$ m:

$$t_p = \frac{1000}{3 \times 10^{8} \times 0.66} \approx 5.05\ \mu s$$

At 10 Mb/s the propagation delay of a 1000 m run (about 5 µs) is small compared with the serialization of even a minimum frame (67.2 µs). Latency in a loaded 10 Mb/s network is dominated by queuing and serialization, not cable length.

#### Link Budget Method

For a long-reach channel, check that insertion loss stays within the PHY's budget:

$$IL_{total} = L \times \alpha + n_c \times IL_{conn}$$



$$Margin = IL_{limit} - IL_{total}$$

**Example** (illustrative values only, not specification limits): $L = 800$ m, $\alpha = 1.2$ dB per 100 m, $n_c = 4$ connectors at 0.2 dB each, $IL_{limit} = 18$ dB.

$$IL_{total} = 8 \times 1.2 + 4 \times 0.2 = 10.4\ \text{dB}, \qquad Margin = 18 - 10.4 = 7.6\ \text{dB}$$

Use the cable and connector datasheets and the standard's channel limits for real designs. Return loss, noise, and coupling effects must also be checked, not only insertion loss.

---

### 10BASE-T1S and PLCA

#### Multidrop Operation

10BASE-T1S can run as a shared **mixing segment**, a single pair to which several nodes attach in parallel (up to a typical design target of 8 nodes over about 25 m in the standard). It also supports full-duplex point-to-point links of about 15 m.

Design rules for the mixing segment:

- Terminate both ends with the specified differential impedance (around 100 Ω).
- Keep drop (stub) lengths short, because stubs cause reflections that reduce signal quality.
- Use the connector and cable types the PHY vendor specifies, and avoid star or tree topologies unless the vendor supports them.
- Treat node count and length limits as set by the standard and the PHY datasheet, since larger numbers need verified signal-integrity results.

#### Physical Layer Collision Avoidance

In half-duplex shared media, nodes could collide. PLCA (Clause 148, a reconciliation sublayer) removes collisions by assigning each node a transmit opportunity (TO) in a repeating cycle:

1. The **coordinator** (node ID 0) opens each cycle with a **BEACON** signal.
2. Each node gets one TO per cycle in ascending node-ID order.
3. A node with a queued frame transmits in its TO. A node with nothing queued stays silent, and its TO expires after the `to_timer` period so the next node may start.
4. Optionally, a node may send a **burst** of several frames in its TO (`burst_cnt`, `burst_tmr`).
5. After the last TO, the coordinator sends the next BEACON.

```mermaid
sequenceDiagram
    participant N0 as Node 0 Coordinator
    participant N1 as Node 1
    participant N2 as Node 2
    participant Bus as Shared mixing segment
    N0->>Bus: BEACON starts the cycle
    Note over N0: TO 0, sends a frame if queued
    N0->>Bus: Frame from node 0
    Note over N1: TO 1, nothing queued
    Note over N1,N2: to_timer expires and the opportunity passes
    N2->>Bus: Frame from node 2 in TO 2
    N0->>Bus: Next BEACON starts a new cycle
```

The node count is configured on the coordinator and determines how many TOs follow each BEACON. Default and allowed values for the `to_timer` are given in the standard (commonly 32 bit times, where 1 bit time is 100 ns at 10 Mb/s), and PHYs expose these as registers.

#### Cycle Time and Determinism

A simple model of one PLCA cycle:

$$T_{cycle} = T_{beacon} + \sum_{i=0}^{N-1}\left(T_{TO} + T_{tx,i}\right)$$

where $T_{TO}$ is the transmit-opportunity timer, and $T_{tx,i}$ is the transmission time of node $i$ in that cycle (zero if it is idle). Because every node waits at most one cycle for its next opportunity, the worst-case access latency is bounded by $T_{cycle}$ for the load considered. This is the basis of PLCA's deterministic behavior.

**Example**

```python
BT_US = 0.1            # one bit time at 10 Mb/s, in microseconds
T_BEACON_US = 20 * BT_US   # assumed beacon length of about 20 bit times
T_TO_US = 32 * BT_US       # to_timer of 32 bit times

def frame_time_us(frame_bytes):
    """Wire time for a frame: 8 B preamble/SFD + frame + 12 B inter-frame gap."""
    return (8 + frame_bytes + 12) * 8 * BT_US

def cycle_time_us(frames):
    """frames: list with one entry per node; None means idle, int means frame size in bytes."""
    total = T_BEACON_US
    for f in frames:
        total += T_TO_US
        if f is not None:
            total += frame_time_us(f)
    return total

N = 8
print(f"All idle           : {cycle_time_us([None]*N):8.1f} us")
print(f"One 1518 B frame   : {cycle_time_us([1518] + [None]*(N-1)):8.1f} us")
print(f"8 x 64 B frames    : {cycle_time_us([64]*N):8.1f} us")
print(f"8 x 1518 B frames  : {cycle_time_us([1518]*N):8.1f} us")
```

**Output**



```
All idle           :     27.6 us
One 1518 B frame   :   1258.0 us
8 x 64 B frames    :    565.2 us
8 x 1518 B frames  :   9870.8 us
```

The beacon length is an assumption [Inference]. Check the exact value in the standard and the PHY datasheet. Note that this model ignores any extra gaps the PHY inserts.

For cyclic I/O with small frames, eight nodes can complete a cycle in roughly 0.6 ms, but a single node sending maximum-size frames can lengthen every other node's wait to over a millisecond. Use small frames and a burst limit on time-critical nodes.

#### Linux Example for PLCA Configuration

Modern Linux kernels expose PLCA through `ethtool` for PHYs whose driver supports it. Availability depends on the kernel version, driver, and `ethtool` version.

```bash
# Coordinator (node ID 0) on an 8-node segment
sudo ethtool --set-plca-cfg eth1 enable on node-id 0 node-cnt 8 to-tmr 32 burst-cnt 0 burst-tmr 128

# A non-coordinator node (node ID 3)
sudo ethtool --set-plca-cfg eth1 enable on node-id 3

# Read back the configuration
ethtool --get-plca-cfg eth1

# Force master/slave on a T1 PHY (point-to-point links)
sudo ethtool -s eth1 master-slave forced-master
```

**Output** (illustrative)



```
PLCA settings for eth1:
	Enabled: yes
	local node ID: 0
	Node count: 8
	TO timer: 32 BT
	Burst count: 0 (disabled)
	Burst timer: 128 BT
```

---

### 100BASE-T1 and 1000BASE-T1 in Industrial Use

These PHYs, derived from automotive requirements, provide higher speeds on compact cable:

- **100BASE-T1:** PAM3 at 66.67 MBd, full duplex. Common for cameras, drives, and compact controllers where a conventional RJ45 connector is too large.
- **1000BASE-T1:** PAM3 at 750 MBd with FEC, full duplex. Used for high-resolution imaging and aggregated sensor data.

Industrial design considerations:

- The defined link segments are short (about 15 m), so they suit in-machine and short-run wiring and not plant-wide trunks.
- Automotive-grade PHYs may have EMC and isolation assumptions that differ from industrial needs, so confirm isolation, surge, and temperature ratings.
- Higher symbol rates make return loss and connector quality more critical, so use the specified cable and connectors only.
- Both ends need compatible master/slave configuration.

---

### Power over Data Lines

#### Concept

Power over Data Lines (PoDL, IEEE 802.3 Clause 104) delivers DC power on the same single pair that carries data. The **Power Sourcing Equipment (PSE)** feeds the **Powered Device (PD)**. A coupling network at each end (inductors for DC, capacitors for data) keeps the DC and data paths from interfering.

Key features:

- **Detection and classification:** the PSE tests for a valid PD signature before applying power, and classification negotiates the power level.
- **Power classes:** defined for several nominal voltages and power levels. Higher classes need heavier conductors or shorter runs.
- **Protection:** the PSE limits current and detects faults, much like Power over Ethernet (PoE) on four-pair Ethernet.

```mermaid
flowchart TD
    A["Cable connected"] --> B["PSE checks for valid PD signature"]
    B -- No valid PD --> B0["No power applied, PSE retries"]
    B -- Valid PD --> C["Optional classification of power level"]
    C --> D["PSE applies power, PD powers up"]
    D --> E["PHY starts autonegotiation Clause 98"]
    E --> F["Master/slave and transmit level resolved"]
    F --> G["PHY training and link monitoring"]
    G --> H["Link up, MAC traffic flows"]
    H --> I["Continuous SQI and diagnostics"]
```

The detailed bring-up order varies by PHY and system profile, so confirm it in the vendor documentation.

#### Voltage Drop and Power Budget

With a loop resistance $R_{loop}$ (go and return conductors), a PSE voltage $V_{pse}$, and a required PD power $P_{pd}$, the current satisfies:

$$P_{pd} = (V_{pse} - I R_{loop})\, I$$



$$I = \frac{V_{pse} - \sqrt{V_{pse}^{2} - 4 R_{loop} P_{pd}}}{2 R_{loop}}$$

The maximum power the cable can deliver (at 50 percent efficiency) is:

$$P_{max} = \frac{V_{pse}^{2}}{4 R_{loop}}$$

If $V_{pse}^2 < 4 R_{loop} P_{pd}$, the requested power cannot be delivered at that length.

**Example**

```python
import math

def podl_budget(v_pse, p_pd, length_m, ohm_per_km=20.95):
    """Loop resistance uses two conductors. 20.95 ohm/km approximates 18 AWG copper per conductor."""
    r_loop = 2 * length_m / 1000 * ohm_per_km
    disc = v_pse ** 2 - 4 * r_loop * p_pd
    if disc < 0:
        raise ValueError("Requested PD power exceeds the maximum transferable power")
    i = (v_pse - math.sqrt(disc)) / (2 * r_loop)
    v_drop = i * r_loop
    p_cable = i ** 2 * r_loop
    eff = p_pd / (p_pd + p_cable)
    p_max = v_pse ** 2 / (4 * r_loop)
    return r_loop, i, v_drop, v_pse - v_drop, p_cable, eff, p_max

r, i, vd, vpd, pc, eff, pmax = podl_budget(24.0, 0.5, 1000)
print(f"R_loop          = {r:.1f} ohm")
print(f"I               = {i*1000:.2f} mA")
print(f"V_drop          = {vd:.3f} V")
print(f"V_pd            = {vpd:.3f} V")
print(f"Cable loss      = {pc*1000:.1f} mW")
print(f"Efficiency      = {eff*100:.1f} %")
print(f"Max power       = {pmax:.2f} W")
```

**Output**



```
R_loop          = 41.9 ohm
I               = 21.65 mA
V_drop          = 0.907 V
V_pd            = 23.093 V
Cable loss      = 19.6 mW
Efficiency      = 96.2 %
Max power       = 3.44 W
```

At 1000 m of 18 AWG-class cable, a 24 V source can supply a few watts in theory, which is why long-reach field devices are designed for low power (sub-watt to a few watts). Real limits are set by the PSE voltage, the PD's minimum operating voltage, intrinsic-safety energy limits, and the power class, so the standard's classes and the product profile govern the design.

---

### Ethernet-APL

#### Definition and Goals

Ethernet-APL (Advanced Physical Layer) is an industry profile for process automation. It specifies:

- **10BASE-T1L** as the communication PHY.
- **Power delivery** on the same pair, using APL-specific port profiles.
- **Intrinsic safety** through the 2-WISE concept (IEC TS 60079-47), enabling operation in hazardous areas (for example Zones 0, 1, and 2) when certified components are used.
- **Reuse of existing cabling** that meets the specification, such as IEC 61158-2 Type A fieldbus cable (18 AWG shielded twisted pair).
- **Protocol openness:** Ethernet-APL is a physical layer, so application protocols such as PROFINET, EtherNet/IP, HART-IP, OPC UA, and Modbus TCP run unchanged on top.

#### Trunk-and-Spur Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" role="img" aria-label="Ethernet-APL trunk-and-spur topology">
<title>Ethernet-APL Trunk-and-Spur Topology (svg_diagram)</title>
<rect width="900" height="500" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Ethernet-APL Trunk-and-Spur Topology (svg_diagram)</text>
<rect x="20" y="50" width="410" height="370" rx="8" fill="#f2f5f8" stroke="#4a5568" stroke-width="2" />
<text x="35" y="72" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#2d3748">Safe area (control room or cabinet)</text>
<rect x="450" y="50" width="430" height="370" rx="8" fill="#fff4e5" stroke="#c05621" stroke-width="2" stroke-dasharray="8,5" />
<text x="465" y="72" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7b341e">Hazardous area (field)</text>
<rect x="40" y="100" width="150" height="50" rx="6" fill="#ffffff" stroke="#2f855a" stroke-width="2" />
<text x="115" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">PLC / Controller</text>
<rect x="250" y="100" width="150" height="50" rx="6" fill="#ffffff" stroke="#2f855a" stroke-width="2" />
<text x="325" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Plant Ethernet</text>
<text x="325" y="139" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Switch</text>
<line x1="190" y1="125" x2="250" y2="125" stroke="#444444" stroke-width="2.5" />
<text x="220" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">Ethernet</text>
<line x1="325" y1="150" x2="325" y2="210" stroke="#444444" stroke-width="2.5" />
<rect x="250" y="210" width="150" height="70" rx="6" fill="#ffffff" stroke="#2b6cb0" stroke-width="2" />
<text x="325" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">APL Power Switch</text>
<text x="325" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(trunk source)</text>
<line x1="400" y1="245" x2="520" y2="245" stroke="#2b6cb0" stroke-width="5" />
<text x="460" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a365d">Trunk</text>
<text x="460" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a365d">up to 1000 m</text>
<rect x="520" y="210" width="150" height="70" rx="6" fill="#ffffff" stroke="#c05621" stroke-width="2" />
<text x="595" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">APL Field Switch</text>
<text x="595" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">(spur ports)</text>
<line x1="670" y1="245" x2="740" y2="125" stroke="#dd6b20" stroke-width="3" />
<line x1="670" y1="245" x2="740" y2="245" stroke="#dd6b20" stroke-width="3" />
<line x1="670" y1="245" x2="740" y2="365" stroke="#dd6b20" stroke-width="3" />
<text x="705" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7b341e">Spur</text>
<text x="705" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7b341e">up to 200 m</text>
<rect x="740" y="100" width="130" height="50" rx="6" fill="#ffffff" stroke="#744210" stroke-width="2" />
<text x="805" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Pressure</text>
<text x="805" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Transmitter</text>
<rect x="740" y="220" width="130" height="50" rx="6" fill="#ffffff" stroke="#744210" stroke-width="2" />
<text x="805" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Coriolis</text>
<text x="805" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Flow Meter</text>
<rect x="740" y="340" width="130" height="50" rx="6" fill="#ffffff" stroke="#744210" stroke-width="2" />
<text x="805" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Valve</text>
<text x="805" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Positioner</text>
<text x="450" y="448" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Blue: trunk. Orange: spurs. Both carry 10BASE-T1L data and power on one shielded twisted pair.</text>
<text x="450" y="468" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Spur ports are energy limited for intrinsic safety (2-WISE). Use certified components only.</text>
<text x="450" y="488" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Limits shown are typical profile values. Confirm against the current APL specification.</text>
</svg>

| Element | Role |
| --- | --- |
| APL power switch | Converts conventional Ethernet to the 10BASE-T1L trunk and supplies trunk power |
| Trunk | Backbone run of up to about 1000 m connecting power switch to field switches |
| APL field switch | Sits near the instruments, distributes data and power to spur ports, and enforces the energy limits for intrinsically safe spurs |
| Spur | Short drop of up to about 200 m from a field switch port to a field device |
| Field device | Instrument or actuator with an integrated 10BASE-T1L PHY and APL-compliant power interface |

#### Intrinsic Safety and Hazardous Area Notes

Intrinsic safety (IS) prevents ignition of an explosive atmosphere by limiting the electrical energy (voltage, current, and stored energy) available in the hazardous area. Under the 2-WISE concept:

- Spur ports are designed to stay within defined energy limits, so devices on them can be used in the hazardous area when properly certified.
- The cable's capacitance and inductance are part of the safety calculation.
- Each component (switch, device, cable type, connector) needs the correct certification and must be used within its documented entity or system parameters.
- Do not self-design or modify safety circuits. Use certified components, follow manufacturer documentation, and have installations reviewed by qualified personnel as local codes and standards require.

#### Cabling and Connectors for APL

- **Cable:** typically IEC 61158-2 Type A style (shielded twisted pair, 18 AWG) or cables meeting the Ethernet-APL cable requirements. Trunk and spur may use the same type.
- **Connectors:** the IEC 63171 family defines the SPE connector interfaces, with industrial IP65/IP67 variants for field use and IP20 variants for cabinets. Which part number applies to which variant should be checked in the standard [Unverified: variant-to-part mapping].
- **Reuse of existing PROFIBUS PA or FOUNDATION Fieldbus cabling:** possible when the cable meets the APL cable requirements and the installed length, joints, and shielding are verified. Perform a cable test before reuse.

#### Application Protocols over APL

| Protocol | Notes for Use on APL |
| --- | --- |
| PROFINET | Runs as ordinary PROFINET over 10 Mb/s links. Plan cycle times and device counts for 10 Mb/s. |
| EtherNet/IP | Common Industrial Protocol over standard Ethernet frames. |
| HART-IP | Brings HART device data over IP, easing migration from HART-based instruments. |
| OPC UA | Provides vendor-neutral information models and secure transport to supervisory systems. |
| Modbus TCP | Simple register access over TCP. |

#### Migration from Legacy Fieldbus

- Replace or overlay PROFIBUS PA / FOUNDATION Fieldbus H1 segments with APL spurs and trunks, reusing cable where it passes testing.
- Use gateways during phased migration, since APL devices and legacy devices cannot share a segment.
- Device descriptions (for example, GSDML for PROFINET) and device integration packages must be available for each APL device.

---

### Cabling, Connectors, and Channel Parameters

#### Key Electrical Parameters

| Parameter | Meaning | Why It Matters on a Single Pair |
| --- | --- | --- |
| Insertion loss | Signal attenuation versus frequency (grows roughly with $\sqrt{f}$ from the skin effect, plus a dielectric term) | Sets reach and required equalization |
| Return loss | Reflection from impedance discontinuities | Directly limits echo cancellation and SNR |
| Characteristic impedance | Nominally about 100 Ω differential for most SPE cabling | Mismatch at connectors, stubs, and cable changes causes reflections |
| Longitudinal conversion loss (LCL) / mode conversion | Conversion between common-mode and differential-mode noise | Affects immunity to EMC and ground noise |
| Coupling attenuation / screening | Shield effectiveness | Important in industrial EMC environments |
| Alien crosstalk | Interference from neighboring cables | Remains relevant in bundles even though no pair-to-pair NEXT exists inside one cable |
| DC resistance | Conductor loop resistance | Sets PoDL voltage drop |

**Example** of the skin-effect idea: if only the skin-effect term mattered, doubling the frequency would raise conductor loss by a factor of $\sqrt{2} \approx 1.41$, because $\alpha \propto \sqrt{f}$.

#### Installation Practices

- Use the cable category and connectors specified for the PHY and keep the number of inline connectors within the standard's reference limit.
- Maintain consistent twist up to the connector, and keep untwisted lengths at terminations as short as the connector instructions require.
- Terminate the shield with 360-degree contact at connectors and glands where required. Follow the plant grounding concept, because shield treatment affects both EMC and safety.
- Observe the cable's minimum bend radius and avoid tight kinks, crushing, and tension.
- Keep SPE cables separated from power and variable-frequency-drive cables according to EMC segregation guidance.
- Document cable type, length, and connector count for each link so the link budget can be re-checked.
- Label each segment and keep as-built records, since SPE connectors and cables can look alike.

---

### Network Design and PLC Integration

#### Bandwidth Planning at 10 Mb/s

With full duplex, each direction has its own 10 Mb/s. For cyclic traffic in one direction, utilization is:

$$U = \frac{N \times 8 \times L_{wire}}{T_{cycle} \times R_b}$$

**Example**

Twenty devices each send one minimum-size frame (84 bytes of wire time) every 4 ms toward the controller over a shared trunk:

$$U = \frac{20 \times 672}{0.004 \times 10{,}000{,}000} = \frac{13{,}440}{40{,}000} = 0.336$$

That is about 33.6 percent of the 10 Mb/s direction. The same load at 100 Mb/s would be 3.36 percent. Add acyclic traffic (diagnostics, parameterization, HART-IP, alarms) and keep a safety margin, because queuing delay rises sharply near saturation.

#### Design Guidelines

- Limit the number of devices per trunk using the bandwidth calculation, and prefer segmenting by process area.
- Use industrial managed switches with Virtual LANs (VLANs), Quality of Service (QoS), and link-layer topology discovery (IEEE 802.1AB LLDP) so the PLC can verify neighbor relationships.
- Set a fixed IP addressing plan and name convention for devices before commissioning.
- Check that the PLC engineering tool has the device description file for every APL device.
- Plan redundancy at the controller, switch, and power-source levels. Trunk redundancy options are vendor-specific [Unverified], so confirm what the chosen APL power and field switches support.
- Where deterministic timing is required, use Time-Sensitive Networking (TSN) mechanisms (IEEE 802.1AS time synchronization, 802.1Qbv scheduling, 802.3br frame preemption) only where all devices and switches support them. TSN support on 10 Mb/s field links is limited, so check each product.
- Treat the SPE segment as a security zone. Use network segmentation (IEC 62443 zones and conduits), restrict management access, and secure application protocols such as OPC UA with encryption and authentication.

#### 10BASE-T1S in Machine Networks

- Replace several parallel cables to I/O modules or sensors with one short mixing segment.
- Keep the node count, stub lengths, and total length within the PHY's verified limits.
- Prefer small, regular frames and set the PLCA parameters so critical nodes get early transmit opportunities and bounded burst lengths.
- Bridge the segment to the controller network through a switch or a controller with a T1S port.

---

### Diagnostics and Commissioning

#### Diagnostic Features

- **Link status and master/slave state** from PHY registers.
- **SQI (Signal Quality Indicator)** to show remaining noise margin. The scale and mapping vary by PHY vendor.
- **Cable diagnostics** (time-domain reflectometry in some PHYs) to locate opens, shorts, and impedance faults.
- **Counters:** CRC errors, symbol errors, and link-loss counts.
- **Power status** for PoDL: voltage, current, class, and fault state.
- **PHY test modes** defined in the standard for transmitter compliance testing.

Trending SQI and error counters can reveal gradual degradation (water ingress, connector wear, shield damage) before a link fails.

#### Commissioning Checklist

| Step | Check | Pass Criteria |
| --- | --- | --- |
| 1 | Cable type, length, and connector count against the design | Within channel limits |
| 2 | Continuity, shield continuity, and insulation test | No opens, shorts, or shield breaks |
| 3 | SPE/APL cable test (impedance, loss, return loss where the tester supports it) | Meets the channel limits for the PHY |
| 4 | Power-on and PoDL detection | Correct class, voltage within the PD's window |
| 5 | Link bring-up | Link up at the expected speed with correct master/slave |
| 6 | SQI and error counters under traffic | Healthy margin, no errors |
| 7 | Device identification and parameterization | Device name, IP, and description file match |
| 8 | Protocol verification (cyclic exchange, alarms, diagnostics) | Cycle times and update rates as designed |
| 9 | Fault injection (unplug, power cycle, spur short in a safe test) | Device and network recover as expected |
| 10 | Documentation | As-built records, test results, and safety documentation stored |

Run tests in hazardous areas only with approved test equipment and in line with site work permits.

---

### Selecting an SPE Variant

```mermaid
flowchart TD
    A["Define the link requirement"] --> B{"Over 100 m or hazardous area?"}
    B -- Yes --> C["10BASE-T1L or Ethernet-APL with Ex rated components"]
    B -- No --> D{"Several nodes on one short bus?"}
    D -- Yes --> E["10BASE-T1S multidrop with PLCA, about 25 m"]
    D -- No --> F{"Need more than 10 Mb/s?"}
    F -- No --> G["10BASE-T1L point-to-point or 10BASE-T1S full duplex"]
    F -- Yes --> H{"Need more than 100 Mb/s?"}
    H -- No --> I["100BASE-T1"]
    H -- Yes --> J["1000BASE-T1 or multi-gigabit T1"]
```

---

### Troubleshooting

| Symptom | Likely Cause | Suggested Action |
| --- | --- | --- |
| Link does not come up | Both ends forced to master or both to slave, wrong PHY type, damaged cable | Check master/slave settings, confirm both ends use the same PHY standard, test the cable |
| Link up but frequent drops | Poor connector termination, shield fault, EMC noise, marginal return loss | Re-terminate connectors, verify shield grounding, check SQI and cable test results |
| Device does not power up | PoDL class mismatch, excessive voltage drop, wrong polarity, PSE fault | Check class and power budget, measure voltage at the PD, check the PSE port status |
| Works at short length, fails at long length | Using the lower transmit level, high loss, too many connectors | Verify 10BASE-T1L transmit level support and link budget |
| CRC or symbol errors under load | Noise, reflections, or damaged cable | Inspect cable, reduce stubs and splices, check shielding |
| Multidrop segment unstable | Stubs too long, missing termination, too many nodes, PLCA misconfigured | Check termination and drop lengths, verify node IDs and node count |
| One node starves on a multidrop bus | Another node sends large frames or bursts | Limit frame size and burst count, review PLCA configuration |
| Intermittent device loss in a hazardous area spur | Incorrect cable parameters or connector issue | Verify cable and device certification parameters, inspect the connectors |
| PLC cannot find the device | Missing device description, IP or name mismatch | Load the description file, correct the IP and device name, verify the VLAN |
| High latency or jitter | Network near saturation, queuing in switches | Recompute utilization, apply QoS, reduce traffic |

---

### Best Practices and Common Pitfalls

**Best Practices**

- Select the SPE variant from reach, speed, topology, and hazardous-area needs before choosing devices.
- Use only components certified or specified for the target profile (for example Ethernet-APL), and keep their documentation with the project.
- Calculate the PoDL power budget at the minimum supply voltage and maximum length, with margin.
- Compute bandwidth utilization for the worst case, including acyclic traffic.
- Record cable type, length, and connector count for every link, and re-run the link budget when anything changes.
- Trend SQI and error counters as part of predictive maintenance.
- Keep firmware and device descriptions under change control.

**Common Pitfalls**

- Treating SPE like standard Ethernet and ignoring the channel limits and master/slave roles.
- Mixing connector or cable types that look similar but have different electrical specifications.
- Exceeding the connector count or inserting untested splices in a long-reach link.
- Assuming a 10 Mb/s link can carry unlimited devices.
- Forgetting that the lower transmit level reduces reach.
- Overlooking PoDL voltage drop at long distance.
- Putting too many nodes or long stubs on a 10BASE-T1S mixing segment.
- Modifying intrinsically safe installations without re-checking the safety documentation.
- Reusing old fieldbus cable without testing it.

**Conclusion**

Single Pair Ethernet turns one twisted pair into a full Ethernet link, with variants for long reach (10BASE-T1L), multidrop machine buses (10BASE-T1S with PLCA), and higher speeds over short distances (100BASE-T1, 1000BASE-T1). Ethernet-APL adds power and intrinsic safety to 10BASE-T1L, giving process plants a path from slow two-wire fieldbuses to IP-based communication with PROFINET, EtherNet/IP, HART-IP, OPC UA, and Modbus TCP. Successful designs depend on channel quality (insertion loss, return loss, shielding), a correct power budget, realistic bandwidth planning, certified components for hazardous areas, and commissioning tests that use SQI and cable diagnostics. Standards and profiles keep evolving, so check current documents for limits and product support.

**Related Topics**

- IEEE 802.3cg clauses (Autonegotiation Clause 98, PoDL Clause 104, PLCA Clause 148) in detail
- Ethernet-APL port profiles and power classes
- Intrinsic safety fundamentals and 2-WISE system certification
- IEC 63171 connector variants and M8/M12 SPE interfaces
- PROFINET, EtherNet/IP, and HART-IP behavior over low-speed links
- Time-Sensitive Networking on constrained links
- Migration from PROFIBUS PA and FOUNDATION Fieldbus H1 to Ethernet-APL
- OPC UA information models for field devices
- EMC, shielding, and grounding for industrial Ethernet cabling
- Predictive maintenance using PHY diagnostics (SQI, TDR)
- IEC 62443 zones and conduits for field networks
- In-cabinet and backplane uses of 10BASE-T1S