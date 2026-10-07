## Single Pair Ethernet and APL (Advanced Physical Layer)


**Single Pair Ethernet (SPE)** is the family of IEEE 802.3 "T1" physical layers that carry full Ethernet frames over one twisted pair of conductors. **Ethernet-APL (Advanced Physical Layer)** is an application profile of one SPE variant, 10BASE-T1L, built for process automation. It adds trunk-and-spur topology, standardized power classes, and an intrinsic-safety concept so that Ethernet can reach field instruments in explosive atmospheres. APL is a physical layer only. It is independent of the protocol above it, so PROFINET, EtherNet/IP, HART-IP, and OPC UA can run on it unchanged.

> Standards editions, power-class values, and product capabilities change over time. Behavior described here may vary by specification edition, PHY vendor, and certification body. Verify against the current IEEE 802.3, IEC, and Ethernet-APL documents before designing or procuring.

---

### Scope and Definitions

| Term | Meaning |
| --- | --- |
| SPE | Ethernet over a single balanced twisted pair, standardized in the IEEE 802.3 "T1" clauses |
| 10BASE-T1L | 10 Mbit/s, full-duplex, point-to-point, long-reach SPE (IEEE 802.3cg, Clause 146), reach up to about 1000 m |
| 10BASE-T1S | 10 Mbit/s, short-reach SPE for multidrop mixing segments, with PLCA arbitration (IEEE 802.3cg, Clauses 147 and 148) |
| PLCA | Physical Layer Collision Avoidance: a round-robin transmit-opportunity scheme that gives 10BASE-T1S bounded access latency without CSMA/CD collisions |
| PoDL | Power over Data Lines (IEEE 802.3bu): DC power delivered over the same pair that carries data |
| Ethernet-APL | Port profile for 10BASE-T1L in process automation, adding power classes, trunk/spur topology, and intrinsic-safety support |
| 2-WISE | 2-Wire Intrinsically Safe Ethernet (IEC TS 60079-47): the explosion-protection concept used by Ethernet-APL |
| Trunk / Spur | Trunk: long backbone segment from a power switch to a field switch. Spur: short branch from a field switch to a field device. |
| Field switch | Switch installed near the field that converts trunk power and data into per-port spur power and data |

**Key Points**

- SPE is a family of several PHYs with very different reach, speed, and topology. "SPE" alone does not specify a device capability.
- APL is not a separate Ethernet. An APL device is a 10BASE-T1L device with additional electrical, power, and safety constraints. A generic 10BASE-T1L device is not automatically APL compliant.
- Everything above the MAC is ordinary Ethernet, so IP stacks, switches, and protocol stacks apply without modification.

---

### Motivation and Positioning

Process plants still use 4-20 mA with HART, PROFIBUS PA, and FOUNDATION Fieldbus H1. These are slow, and they integrate with IT systems only through gateways. SPE and APL aim to remove the gateway layer and give every instrument an IP address on a native Ethernet network.

| Property | 4-20 mA + HART | PROFIBUS PA / FF H1 | Ethernet-APL |
| --- | --- | --- | --- |
| Data rate | 1.2 kbit/s (HART FSK, superimposed on the analog loop) | 31.25 kbit/s | 10 Mbit/s |
| Duplex | Half | Half | Full |
| Topology | Point-to-point loop (HART multidrop is rare) | Bus with trunk and spurs | Trunk and spur with active field switches |
| Addressing | Loop or HART address | Bus address | MAC and IP address |
| Intrinsic safety concept | Entity parameters | FISCO / FNICO | 2-WISE with port profiles |
| Power via the pair | Yes (loop-powered) | Yes | Yes (engineered power per port) |
| Native IT/OT convergence | No, needs gateways | No, needs gateways | Yes |

Speed-up ratios follow directly from the line rates:

$$\frac{10\times10^{6}}{31.25\times10^{3}} = 320, \qquad \frac{10\times10^{6}}{1200} \approx 8333$$

The wire time of one minimum Ethernet frame ($N_{frame}$ bytes including the 4-byte FCS, plus 8 bytes of preamble and 12 bytes of inter-frame gap) at rate $R$ is:

$$t_{wire} = \frac{8\,(N_{frame}+8+12)}{R}$$

For a 64-byte frame at 10 Mbit/s this gives $8 \times 84 / 10^{7} = 67.2\ \mu s$. A 25-byte HART frame at 1200 bit/s with 11-bit characters occupies about $25 \times 11 / 1200 \approx 229\ ms$ on the wire.

**Key Points**

- The gain is not only speed. Rich diagnostics, asset data, firmware update, and web or OPC UA access become routine on a network that is natively IP.
- Existing control loops usually need only a few values per second, so the motivation is mostly integration and diagnostics rather than raw throughput.

---

### Single Pair Ethernet Standards Family

| Variant | IEEE project | Speed | Typical reach | Topology | Origin and use |
| --- | --- | --- | --- | --- | --- |
| 10BASE-T1L | 802.3cg-2019 | 10 Mbit/s, full duplex | Up to about 1000 m | Point-to-point | Process automation, building automation |
| 10BASE-T1S | 802.3cg-2019 | 10 Mbit/s, half duplex with PLCA (point-to-point full duplex also defined) | About 25 m multidrop | Multidrop mixing segment | Automotive zone buses, machine sensor buses |
| 100BASE-T1 | 802.3bw-2015 | 100 Mbit/s, full duplex | About 15 m (UTP link segment) | Point-to-point | Automotive, machine automation |
| 1000BASE-T1 | 802.3bp-2016 | 1 Gbit/s, full duplex | About 15 m (type A UTP), up to about 40 m (type B, shielded) | Point-to-point | Automotive, machine automation, uplinks |
| 2.5/5/10GBASE-T1 | 802.3ch | 2.5 to 10 Gbit/s | About 15 m | Point-to-point | Automotive backbones |
| PoDL | 802.3bu-2016 (with amendments) | Not applicable | Depends on the PHY | Combined with data pair | DC power over the data pair |

Reach values are nominal link-segment targets and depend on cable category, shielding, and connector count.

```mermaid
flowchart TD
    A[Single-pair link needed] --> B{Reach beyond roughly 40 m or hazardous area}
    B -- yes --> C[10BASE-T1L or Ethernet-APL]
    B -- no --> D{Multidrop bus with several nodes acceptable}
    D -- yes --> E[10BASE-T1S with PLCA]
    D -- no --> F{More than 100 Mbit/s needed}
    F -- no --> G[100BASE-T1]
    F -- yes --> H[1000BASE-T1 or multi-gigabit T1]
```

**Key Points**

- 10BASE-T1L is the only variant that combines kilometer-class reach with intrinsic-safety support, which is why APL builds on it.
- 10BASE-T1S replaces fieldbus-style multidrop wiring in machines, but its bandwidth is shared among all nodes on the segment.
- 100BASE-T1 and 1000BASE-T1 originated in automotive. They are attractive for compact machine wiring and weight-sensitive installations.

---

### 10BASE-T1L Physical Layer

| Parameter | Value |
| --- | --- |
| Clause | IEEE 802.3 Clause 146 |
| Line coding | PAM-3 with 4B3T block coding at 7.5 MBd, which carries 10 Mbit/s |
| Duplex | Full duplex using echo cancellation on a single pair |
| Transmit amplitude | 1.0 V peak-to-peak (mandatory), 2.4 V peak-to-peak (optional) |
| Reach | Up to about 1000 m on suitable cable |
| Auto-negotiation | Defined in Clause 98 and used to select modes such as amplitude |
| Power | Optional PoDL, with power classes added by 802.3cg |

The 4B3T relationship follows from the symbol rate. Four data bits map to three ternary symbols:

$$R_{bit} = 7.5\ \text{MBd} \times \frac{4\ \text{bits}}{3\ \text{symbols}} = 10\ \text{Mbit/s}$$

**Key Points**

- The 2.4 V amplitude is for non-intrinsically-safe links that need maximum reach. Which amplitude each APL port class uses is set by the port profile [Unverified, check the current profile text].
- A 10BASE-T1L PHY is a low-power part. A widely used device is quoted at tens of milliwatts for the PHY alone [Unverified, check the datasheet of the device you select].
- A MAC-PHY with an SPI host interface (for example the ADIN1110 family) lets a small MCU without an Ethernet MAC attach to 10BASE-T1L. Verify availability and interfaces for the exact part.

---

### 10BASE-T1S and PLCA

10BASE-T1S uses a different signaling approach (4B5B coding with differential Manchester encoding at 12.5 MBd) and is designed for a mixing segment where several nodes share one pair. The standard supports at least eight nodes on a segment of about 25 m. Because classic CSMA/CD collision handling is inefficient at this speed, 802.3cg adds **PLCA**. 10BASE-T1S includes a PHY-level collision avoidance scheme called PLCA. [epfl](https://graphsearch.epfl.ch/fr/concept/35203)

**How PLCA works**

1. One node is the coordinator (node ID 0). It starts each cycle by sending a short BEACON.
2. After the BEACON, each node has one transmit opportunity (TO) in order of node ID.
3. A node with a frame to send transmits during its TO. A node with nothing to send lets its TO expire, which costs a short idle slot.
4. After the last TO, the coordinator sends the next BEACON.

```mermaid
flowchart LR
    B[Coordinator sends BEACON] --> T0[TO 0 node 0 sends or yields]
    T0 --> T1[TO 1 node 1 sends or yields]
    T1 --> TN[TO N-1 last node sends or yields]
    TN --> B
```

**Cycle-time estimate** (approximate, excluding commit and gap overhead) [Inference]:

$$T_{cycle} \approx T_{beacon} + \sum_{i=0}^{N-1} t_i$$

where $t_i$ is the frame time if node $i$ transmits, or the short idle TO if it does not. At 10 Mbit/s one bit time is 100 ns, a BEACON is about 20 bit times (about 2 µs), the default TO timer is 32 bit times (about 3.2 µs), and a minimum-size frame with preamble is 576 bits (about 57.6 µs).

- Eight nodes, all sending minimum frames: $2 + 8 \times 57.6 \approx 463\ \mu s$.
- Eight nodes, one sender: $2 + 57.6 + 7 \times 3.2 \approx 82\ \mu s$.

The worst-case access latency of a node is bounded by the cycle with every node transmitting, which is what makes PLCA usable for cyclic data. Verify the exact timer defaults in the PHY datasheet.

**Example: Linux PLCA configuration**

```bash
# Requires a kernel with PLCA support and a PHY driver that implements it
ethtool --get-plca-cfg eth1
ethtool --set-plca-cfg eth1 enable on node-id 0 node-cnt 8      # coordinator
ethtool --set-plca-cfg eth1 enable on node-id 3                 # a non-coordinator node
ethtool --get-plca-status eth1
```

**Output** (illustrative, formatting varies by ethtool version)



```
PLCA settings for eth1:
        Enabled: Yes
        local node ID: 0
        Node count: 8
        TO timer: 32 BT
        Burst count: 0 (disabled)
        Burst timer: 128 BT
```

**Key Points**

- Exactly one node must be the coordinator, and node IDs must be unique. Misconfigured IDs are a common commissioning fault.
- The coordinator's node count must match the real node population, or idle slots waste bandwidth.
- Burst mode lets a node send several frames in one opportunity at the cost of higher latency for others.

---

### Power over Data Lines

**Power over Data Lines (PoDL), IEEE 802.3bu**, delivers DC power from a power sourcing equipment (PSE) to a powered device (PD) over the same pair as data. The data path is coupled through inductors or similar networks that block DC from the PHY while passing the signal. PoDL defines classes by nominal supply voltage (12 V, 24 V, and 48 V families) and by delivered power, and 802.3cg extended the class tables for 10BASE-T1L [Unverified, check class numbers and limits in the current IEEE 802.3 edition].

- PoDL is the generic mechanism for non-hazardous SPE installations.
- APL uses a purpose-built "engineered power" scheme with port profiles that guarantee intrinsic-safety parameters. This is stricter than generic PoDL in hazardous areas.
- The cable's loop resistance sets the voltage drop and therefore the power that is actually delivered. A longer cable is not just a signal-integrity matter, it is also a power budget matter.

---

### Ethernet-APL

#### What APL Adds

| Addition | Purpose |
| --- | --- |
| Trunk and spur topology | Long backbone with short branches so many devices share one long cable |
| Power classes | Predefined voltage and power limits per port so that planners do not recompute intrinsic-safety entity values per device pair |
| Intrinsic-safety port profiles (2-WISE) | Standardized explosion-protection parameters for ports and cables |
| Connector and cable requirements | Defined industrial connectors and cable categories for process environments |
| Test specifications | Conformance tests for data, power, and EMC |

FieldComm Group, the OPC Foundation, ODVA, and PROFIBUS & PROFINET International co-own the Ethernet-APL specifications, which include a port profile, EMC, data, and power test specifications, and an engineering guideline. IEC TS 63444 is the IEC publication of the Ethernet-APL port profile, and its 2026 edition adds a new Ethernet-APL power class, adds Ethernet-SPE for PoDL-based non-hazardous installations, and clarifies use of APL in non-hazardous locations. [fieldcommgroup](https://www.fieldcommgroup.org/technologies/ethernet-apl/apl-specifications)[scc-ccn](https://scc-ccn.ca/standardsdb/standards/2058737)

#### Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 400" width="840" height="400" role="img">
<title>Ethernet-APL Trunk and Spur Topology (svg_diagram)</title>
<rect x="0" y="0" width="840" height="400" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Ethernet-APL Trunk and Spur Topology (svg_diagram)</text>
<rect x="20" y="110" width="130" height="80" rx="6" fill="#f2d68a" stroke="#333333" />
<text x="85" y="142" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Controller / DCS</text>
<text x="85" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Standard Ethernet</text>
<line x1="150" y1="150" x2="188" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#ap1)" />
<rect x="190" y="105" width="150" height="90" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="265" y="138" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">APL power switch</text>
<text x="265" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Feeds trunk power</text>
<text x="265" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Non-intrinsically safe</text>
<line x1="340" y1="150" x2="468" y2="150" stroke="#333333" stroke-width="4" />
<text x="404" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Trunk: up to 1000 m</text>
<text x="404" y="172" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">power and 10 Mbit/s data</text>
<rect x="470" y="105" width="140" height="90" rx="6" fill="#a8d5a2" stroke="#333333" />
<text x="540" y="138" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">APL field switch</text>
<text x="540" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Per-port spur power</text>
<text x="540" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Intrinsic safety limits</text>
<rect x="650" y="50" width="170" height="300" rx="8" fill="none" stroke="#b0413e" stroke-width="2" stroke-dasharray="6 4" />
<text x="735" y="70" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b0413e">Hazardous area (Ex ia spurs)</text>
<rect x="680" y="90" width="120" height="50" rx="6" fill="#e8e8e8" stroke="#333333" />
<text x="740" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Transmitter</text>
<rect x="680" y="170" width="120" height="50" rx="6" fill="#e8e8e8" stroke="#333333" />
<text x="740" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Valve positioner</text>
<rect x="680" y="250" width="120" height="50" rx="6" fill="#e8e8e8" stroke="#333333" />
<text x="740" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Analyzer</text>
<line x1="610" y1="140" x2="678" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#ap1)" />
<line x1="610" y1="150" x2="678" y2="195" stroke="#333333" stroke-width="2" marker-end="url(#ap1)" />
<line x1="610" y1="160" x2="678" y2="275" stroke="#333333" stroke-width="2" marker-end="url(#ap1)" />
<text x="540" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Spurs: up to 200 m each</text>
<text x="20" y="385" font-family="sans-serif" font-size="10" fill="#555555">Conceptual layout. Area boundaries and class limits come from the port profile and the plant's hazardous-area documentation.</text>
</svg>

The maximum reach is 1000 m on the trunk, and spurs can be up to 200 m. Trunk segments are usually installed outside the most hazardous areas, and the field switch sits at the boundary and feeds intrinsically safe spurs [Unverified, area limits per port class are set in the port profile]. [phoenixcontact](https://www.phoenixcontact.com/en-ie/ethernet-apl-switch)

#### Power Classes

Power class values presented for Ethernet-APL list spur classes A and C with a maximum source voltage of 15 V and minimum source power of 0.54 W and 1.1 W, and trunk classes 3 and 4 at 50 V with minimum source power of 57.5 W and 92 W. Vendor documentation describes classes A and B as intrinsically safe (Ex ia) for devices in zones 0 and 1, and class C as supporting Ex ic for zone 2. [ieee802](https://www.ieee802.org/3/ad_hoc/PDCC/public/2023/graber_PDCC_01_03292023.pdf)[phoenixcontact](https://www.phoenixcontact.com/en-ie/ethernet-apl-switch)

| Class | Role | Max source voltage | Min source power | Explosion protection |
| --- | --- | --- | --- | --- |
| A | Spur | 15 V | 0.54 W | Ex ia (field device power limited to about 0.5 W) |
| B | Spur | Not verified | Not verified | Ex ia per vendor documentation [Unverified values] |
| C | Spur | 15 V | 1.1 W | Ex ic (field device power limited to about 1 W) |
| 3 | Trunk | 50 V | 57.5 W | Non-intrinsically safe |
| 4 | Trunk | 50 V | 92 W | Non-intrinsically safe |

The 2026 edition of IEC TS 63444 adds a further power class, and sources differ in which classes they list. Confirm the current class table in the edition your products are certified against.

**Key Points**

- Intrinsic safety limits the energy available at the field device to well under a watt for class A. Device design is therefore a low-power design problem.
- A single class A or C spur port supplies far less power than generic PoDL classes, so APL devices cannot assume PoDL-style budgets.
- Classes must match across the link. A class A field device is designed for a class A port, and plant documentation records which class each port provides.

#### Power Budget Calculation

Cable loop resistance (two conductors, each with resistance per unit length $r'$) and the best-case power at the far end of a resistive cable are:

$$R_{loop} = 2\,r'\,L$$



$$I_{opt} = \min\left(I_{lim},\ \frac{V_{src}}{2R_{loop}}\right), \qquad P_{load} = I_{opt}\left(V_{src} - I_{opt}R_{loop}\right)$$

When the current limit does not bind, this reduces to $P_{max} = V_{src}^{2} / (4R_{loop})$. The script below applies this to a trunk-class source of 46 V with a 1.25 A limit (the figures behind the 57.5 W class 3 minimum) over 18 AWG copper. This is an illustrative upper bound [Inference]. It ignores connector resistance, source tolerance, and worst-case temperature, and the actual cable type for a given APL installation must come from the design documents.

**Example**

```python
#!/usr/bin/env python3
"""Illustrative trunk power-budget estimate for a long single-pair cable."""
R_PER_KM_20C = {"AWG18": 20.95, "AWG22": 52.96, "AWG24": 84.2}  # ohm per km, per conductor
COPPER_TEMPCO = 0.00393                                          # per degree C

def loop_resistance(length_m, awg, temp_c=20.0):
    per_conductor = R_PER_KM_20C[awg] * length_m / 1000.0
    per_conductor *= 1.0 + COPPER_TEMPCO * (temp_c - 20.0)
    return 2.0 * per_conductor

def best_load_power(v_src, i_limit, r_loop):
    i_opt = min(i_limit, v_src / (2.0 * r_loop))
    return i_opt, i_opt * (v_src - i_opt * r_loop)

if __name__ == "__main__":
    V_SRC, I_LIM = 46.0, 1.25
    print(f"{'length_m':>8} {'R_loop_ohm':>10} {'I_A':>6} {'P_load_W':>8}")
    for length in (100, 200, 500, 1000):
        r = loop_resistance(length, "AWG18")
        i, p = best_load_power(V_SRC, I_LIM, r)
        print(f"{length:>8} {r:>10.2f} {i:>6.3f} {p:>8.2f}")
```

**Output**



```
length_m R_loop_ohm    I_A P_load_W
     100       4.19  1.250    50.95
     200       8.38  1.250    44.41
     500      20.95  1.098    25.25
    1000      41.90  0.549    12.63
```

The result shows why a field switch feeding many spurs from a 1000 m trunk has a limited power budget. At full length the cable, not the source class, limits delivered power to roughly 13 W under these assumptions.

#### Intrinsic Safety Concept

Classical fieldbus intrinsic safety (FISCO and FNICO) checks cable and device parameters against a segment limit. Ethernet-APL uses the 2-WISE concept from IEC TS 60079-47. The port profiles predefine voltage, current, power, capacitance, inductance, and cable-length limits, so a planner checks that port class and device class match rather than recomputing the loop for every pair. [phoenixcontact](https://www.phoenixcontact.com/en-ie/ethernet-apl-switch)

- A device certificate (ATEX, IECEx, or regional equivalents) still records the Ex protection method and the port class it is approved for.
- The plant's hazardous-area documentation remains the authority. The port profile simplifies verification but does not replace certification or an authorized assessment.

---

### Cabling and Connectors

#### Cables

| Standard | Purpose |
| --- | --- |
| IEC 61156-11 and -12 | SPE data cables for higher bandwidth (up to 600 MHz), fixed and flexible installation, for 100BASE-T1 and 1000BASE-T1 and similar |
| IEC 61156-13 | SPE data cable for long-reach 10BASE-T1L, fixed installation |
| IEC 61156-14 | Flexible-installation counterpart of the long-reach family [Unverified, check the current part scope] |

Shielded APL cable built to IEC 61156-13 is offered for distances up to 1000 m, with the trunk limited to 1000 m and the spur limited to 200 m. Shielded constructions (such as foil plus braid) are typical in process plants for EMC robustness. [lappgroup](https://products.lappgroup.com/online-catalogue/data-communication-systems-for-ethernet-technology/industrial-ethernet/industrial-ethernet-for-special-applications/etherline-t1l.html)

#### Connectors

| Standard | Description |
| --- | --- |
| IEC 63171-1 | LC-style SPE connector, aimed at building and general cabling |
| IEC 63171-2 | Compact IP20 SPE connector family |
| IEC 63171-5 | M8 SPE connector for IP65/67 environments |
| IEC 63171-6 | Industrial SPE connector with IP20 and IP65/67 variants |

The APL port profile lists the industrial connectors acceptable in process environments, together with a multi-length cable category scheme that keeps communication integrity while allowing cable constructions optimized for different environments. Mixed-vendor installations should confirm connector mating faces and cable compatibility against the port profile.

**Key Points**

- Connector and cable choice is part of the conformance picture. Using a generic SPE cable on a 1000 m APL trunk can fail where a cable built to the long-reach standard succeeds.
- Existing fieldbus cabling may be reusable in some brownfield cases, but length, insertion loss, shielding, and conductor size must be checked against APL requirements [Inference].

---

### Protocols and Device Integration over APL

Because APL is a physical layer, existing industrial Ethernet protocols run on it. Their cyclic and acyclic services must fit within 10 Mbit/s and the field-switch topology.

| Protocol | Role on APL | Notes |
| --- | --- | --- |
| PROFINET | Cyclic I/O and acyclic parameter access | Device description is GSDML. Process automation device profiles carry over the PA-style device models [Unverified, confirm the profile version for your device class]. |
| EtherNet/IP (CIP) | Implicit I/O and explicit messaging | Device description is EDS. |
| HART-IP | Brings HART device data and commands onto IP | Preserves the large installed base of HART device descriptions. |
| OPC UA | Information-model-based access and publishing | Fits the plant's data-integration goals. OPC UA Field eXchange (FX) addresses controller-to-controller and device communication. |
| FDI | Device integration packages for configuration and diagnostics | Independent of the physical layer. |

**Key Points**

- A protocol choice is independent of APL. Select it based on the control system, not on the cable.
- Bandwidth is generous compared with legacy fieldbuses but small compared with machine-automation Ethernet. Budget cyclic update times per field switch, including diagnostics and background traffic.
- Device descriptions (GSDML, EDS, FDI packages) must declare the correct port and power characteristics where the format supports it.

---

### Embedded Design Considerations

#### Hardware Architecture of an APL Field Device

| Block | Notes |
| --- | --- |
| 10BASE-T1L PHY or MAC-PHY | PHY connects to an MCU MAC over MII or RMII. A MAC-PHY connects over SPI and suits MCUs without an Ethernet MAC. |
| Line coupling and protection | Coupling magnetics or inductors, common-mode filtering, and surge protection designed within the intrinsic-safety energy limits |
| Power input stage | Current limiting and a low-power DC-DC converter. Capacitance and inductance are bounded by the port profile. |
| MCU or SoC | Low-power core with enough memory for the protocol stack |
| Sensor and analog front end | Typically the dominant share of a sub-watt power budget |
| Galvanic isolation | Often required by the application and the Ex certification |

#### Power Budget Example

An example class A device with about 0.5 W available at the port input (illustrative values) [Inference]:

| Consumer | Budget |
| --- | --- |
| Available at device terminals | 500 mW |
| DC-DC losses (about 85 percent efficiency) | About 75 mW |
| 10BASE-T1L PHY | About 40 mW |
| MCU and memory | About 80 mW |
| Sensor and analog front end | About 150 mW |
| Remaining margin | About 155 mW |

Every milliwatt matters in this budget, so inrush, wake-up currents, and capacitor sizes must be controlled. Firmware cannot assume the full budget is always available. Voltage and current at the device terminals vary with cable length.

#### Software Stack

- A lightweight IP stack (for example lwIP) with small connection counts is sufficient for most field devices. Protocol stacks such as PROFINET or EtherNet/IP device stacks and OPC UA servers are the dominant flash and RAM consumers.
- Cyclic traffic is small, but acyclic features (web server, diagnostics, firmware update, OPC UA subscriptions) can overwhelm a 10 Mbit/s trunk shared by many devices if not rate-limited.
- Use hardware features: MAC address filtering, checksum offload, and DMA reduce CPU load and therefore power.
- Link-state events (link up and down, cable fault, power loss) should map to diagnostic alarms in the protocol above.

#### Security

Every APL device is an IP node, so the field becomes part of the attack surface. Apply defense in depth: network segmentation at the field switch or trunk boundary, authenticated and signed firmware updates, disabled unused services, and secure defaults. IEC 62443 provides the framework for component and system requirements in industrial control systems.

---

### Testing, Certification, and Commissioning

| Activity | Purpose |
| --- | --- |
| PHY and data conformance | Verifies that the 10BASE-T1L implementation conforms to IEEE 802.3cg |
| Power tests | Verify port profile power behavior, noise, and electrical characteristics |
| EMC tests | Verify immunity and emissions as specified for APL ports |
| Interoperability testing | Confirms behavior with field switches and power switches from other vendors |
| Cable certification | Confirms installed length and loss on the trunk and spurs |
| Hazardous-area documentation review | Confirms that port classes, certificates, and cable data are consistent |
| Network commissioning | Verifies addressing, PLCA settings where used, and protocol connections |

**Key Points**

- Product certification covers the device. The installation still requires a documented check that each device class matches its port class.
- Use PHY diagnostics available on the part, such as signal quality and cable-fault indicators, to catch marginal links early [Unverified, availability varies by PHY].

---

### Migration Strategy for Existing Plants

| Step | Consideration |
| --- | --- |
| Survey | Inventory existing cable type, lengths, junction boxes, and hazardous-area classifications |
| Reuse versus replace | Check whether existing cable meets the loss and shielding needs for trunks and spurs [Inference] |
| Field-switch placement | Place switches near device clusters so spurs stay within their length limit |
| Power planning | Total the device power per field switch and compare it with the trunk class and cable loss |
| Hybrid operation | Run HART-IP, gateways, or I/O remote stations alongside APL during transition |
| Documentation | Update loop diagrams, hazardous-area records, and asset registers to record port classes |

---

### Emerging Directions

| Direction | Status |
| --- | --- |
| IEC TS 63444:2026 adding Ethernet-SPE for non-hazardous installations | Published (see the edition notes above) |
| Extended-reach 10BASE-T1S (IEEE 802.3da) | In development or recently completed [Unverified, check IEEE 802.3 project status] |
| Long-reach 100 Mbit/s SPE | Under development [Unverified, check IEEE 802.3 project status] |
| OPC UA FX with time-sensitive networking over 100BASE-T1 and 1000BASE-T1 | Evolving in machine and factory automation |
| Wider SPE adoption in building automation and machine sensor buses | Ongoing as connector and cable standards mature [Speculation about adoption rate] |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating a generic 10BASE-T1L device as APL compliant | Device may violate Ex limits or port profile power rules | Require APL port profile certification |
| Mismatching power classes between device and port | Insufficient power or safety non-compliance | Record and verify class per port |
| Ignoring cable loop resistance on long trunks | Brownouts at the far end | Calculate delivered power per segment length |
| Using a non-long-reach cable on a long trunk | Link errors beyond a few hundred meters | Specify cable built to the long-reach standard |
| Misconfigured PLCA node IDs or node count | Lost bandwidth or collisions on 10BASE-T1S | Plan IDs centrally and verify coordinator settings |
| Underbudgeting device power | Resets and startup failures under Ex limits | Budget worst-case inrush and peak load |
| Unbounded background traffic on a shared 10 Mbit/s trunk | Cyclic data delayed | Rate-limit acyclic services and size trunks |
| Assuming protocol choice depends on the physical layer | Wrong platform decisions | Choose the protocol for the control system, not the cable |
| Leaving default credentials and open services | IP-level attack exposure | Apply IEC 62443-aligned hardening |

---

### Pre-Deployment Checklist

- Variant selection justified by reach, speed, topology, and hazardous-area need.
- Cable and connectors meet the port profile and length limits.
- Power class of every port matches the device class, with delivered power checked against cable loss.
- Ex documentation, device certificates, and port classes are consistent.
- PLCA configuration planned for any 10BASE-T1S segments.
- Protocol bandwidth and update times budgeted per trunk and field switch.
- Device descriptions and firmware update procedures are in place.
- Security zones, firmware signing, and service hardening are defined.

**Conclusion**

Single Pair Ethernet brings Ethernet to places that previously needed a dedicated fieldbus, with variants that span 10 Mbit/s at long reach to gigabit speeds over short links. Ethernet-APL specializes 10BASE-T1L for process automation by combining a 10 Mbit/s full-duplex link, trunk-and-spur topology, standardized power classes, and the 2-WISE intrinsic-safety concept. For embedded developers, the hard parts are the sub-watt power budget, correct port-class matching, and bounded bandwidth on shared trunks, not the Ethernet stack itself. Protocol choice stays independent of the physical layer, so existing PROFINET, EtherNet/IP, HART-IP, and OPC UA knowledge carries over. Standards editions and power-class tables continue to evolve, so verify the current IEEE and IEC documents before design and certification.

**Related Topics**

- IEEE 802.3cg PHY Internals: 4B3T Coding, Echo Cancellation, and Auto-Negotiation
- PLCA Configuration and Latency Analysis for 10BASE-T1S Networks
- Power over Data Lines Classes and Cable Loss Calculation
- Intrinsic Safety Fundamentals: Ex ia, Ex ic, FISCO, and 2-WISE
- Ethernet-APL Field Switch and Power Switch Architecture
- HART-IP and OPC UA Integration for Process Instruments
- SPE Cabling and Connector Standards (IEC 61156 and IEC 63171 Series)
- Time-Sensitive Networking over Single Pair Ethernet
- Low-Power Embedded Design for Intrinsically Safe Field Devices
- Industrial Cybersecurity for IP-Based Field Devices (IEC 62443)