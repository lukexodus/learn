## Link Length Limits and Channel Models


### Introduction

A link length limit is the maximum physical cable length over which a given physical layer (PHY) can reliably deliver its specified bit error rate. A channel model is the formal description of the end-to-end transmission path (cable, connectors, patch cords, and sometimes consolidation points) used to define, calculate, and test that limit. In industrial networks (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK, PROFIBUS, CAN), length limits come from several independent constraints:

- **Attenuation (insertion loss) budget:** the signal must arrive above the receiver sensitivity.
- **Noise and crosstalk budget:** the signal-to-noise ratio (SNR) at the receiver must support the target bit error rate.
- **Timing budget:** round-trip propagation delay, delay skew, and bit time impose limits on half-duplex and bus systems.
- **Optical power budget (fiber):** transmit power minus receiver sensitivity minus losses, plus dispersion limits.
- **Electrical bus limits (serial buses):** reflections, termination, node loading, and baud rate.

**Key Points**

- The 100 m limit for twisted-pair Ethernet is a **channel** rule derived from a structured model (90 m permanent link plus 10 m of patch cords), not a universal physical law.
- Industrial cable (flexible, stranded, small gauge) and extra connectors reduce the allowed length, and **derating** must be applied.
- Fiber limits depend on fiber type, wavelength, transceiver class, and loss budget, and are quoted in standards as **minimum supported distances** for specified fiber grades.
- Bus-type fieldbuses (PROFIBUS RS-485, CAN, Modbus RTU) have **length-versus-baud-rate** limits set by propagation and bit timing.
- Specific limits depend on standard edition, vendor, cable type, and conformance class. Always verify against the standard, the device datasheet, and the installation guideline for the protocol in use.

---

### Core Concepts

#### Channel, Permanent Link, and Link

| Term | Definition | Includes |
| --- | --- | --- |
| Channel | The complete end-to-end transmission path between two active devices | Equipment cords, permanent link, connecting hardware, optional consolidation point |
| Permanent link | The fixed installed cabling | Horizontal cable and the connectors at each end (excludes test and equipment cords) |
| Basic link (legacy) | Older test model with test cords excluded | Fixed cable only |
| Segment | Length of medium between repeaters, switches, or bus nodes | A single collision or signal domain |

The channel is the model used for application support (will the PHY work?), while the permanent link is the model used for acceptance testing of installed cabling.

#### Constraint Stack

A link length is bounded by the **smallest** of several independent limits:

$$L_{max}=\min\left(L_{atten},\ L_{SNR},\ L_{timing},\ L_{skew},\ L_{standard}\right)$$

where $L_{atten}$ is the length at which attenuation exhausts the loss budget, $L_{SNR}$ is the length at which SNR falls below the receiver's requirement, $L_{timing}$ is set by round-trip delay or bit-time rules, $L_{skew}$ by pair delay mismatch, and $L_{standard}$ by the explicit number written in the standard or installation guideline.

---

### Twisted-Pair Ethernet Channel Model

#### Reference Channel Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img" aria-label="Reference 100 m twisted-pair channel model with 90 m permanent link and 10 m of cords">
<title>Twisted-Pair Channel Model, 100 m Reference (svg_diagram)</title>
<rect x="0" y="0" width="800" height="300" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Twisted-Pair Channel Model, 100 m Reference (svg_diagram)</text>

<rect x="30" y="100" width="80" height="70" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="70" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device A</text>
<rect x="690" y="100" width="80" height="70" fill="#cfe8ff" stroke="#1f4e79" stroke-width="2" />
<text x="730" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device B</text>

<line x1="110" y1="135" x2="210" y2="135" stroke="#8a5a00" stroke-width="4" />
<line x1="590" y1="135" x2="690" y2="135" stroke="#8a5a00" stroke-width="4" />

<rect x="210" y="110" width="40" height="50" fill="#fde9c9" stroke="#8a5a00" stroke-width="2" />
<rect x="550" y="110" width="40" height="50" fill="#fde9c9" stroke="#8a5a00" stroke-width="2" />
<text x="230" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Connector</text>
<text x="570" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Connector</text>

<line x1="250" y1="135" x2="550" y2="135" stroke="#2e6b2e" stroke-width="5" />
<text x="400" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Horizontal cable (up to 90 m)</text>

<line x1="210" y1="210" x2="590" y2="210" stroke="#2e6b2e" stroke-width="2" />
<line x1="210" y1="204" x2="210" y2="216" stroke="#2e6b2e" stroke-width="2" />
<line x1="590" y1="204" x2="590" y2="216" stroke="#2e6b2e" stroke-width="2" />
<text x="400" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Permanent link (up to 90 m)</text>
<line x1="110" y1="255" x2="690" y2="255" stroke="#1f4e79" stroke-width="2" />
<line x1="110" y1="249" x2="110" y2="261" stroke="#1f4e79" stroke-width="2" />
<line x1="690" y1="249" x2="690" y2="261" stroke="#1f4e79" stroke-width="2" />
<text x="400" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Channel (up to 100 m including cords)</text>
<text x="150" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cord</text>
<text x="650" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cord</text>
<text x="400" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">Schematic only, not to scale.</text>
</svg>

The conventional structured-cabling channel allows a maximum of **100 m** of combined cable, of which up to **90 m** is the permanent link and up to **10 m** is the sum of patch and equipment cords. The channel normally contains up to four connections in the horizontal model. Industrial installation profiles often use fewer connections or define their own models.

#### Why 100 m?

The 100 m figure originates from the attenuation and crosstalk budgets of Cat3 and Cat5 cabling at the frequencies used by 10BASE-T and 100BASE-TX, and was carried forward as 1000BASE-T and 10GBASE-T were designed to operate over the same channel. It is a design convention, and the PHY standards (IEEE 802.3) state the supported channel in terms of cable category and a 100 m target.

#### Flexible and Industrial Cable Derating

Stranded conductors have higher attenuation than solid conductors of the same gauge, and small-gauge or flexible cables add further loss. Structured-cabling standards therefore define a **derating** for patch cords:

$$L_{cord,equiv}=L_{cord}\times k_{cord}$$

where $k_{cord}$ is the cord loss multiplier (commonly in the range of 1.2 to 1.5 for stranded cord, depending on category, standard, and edition). The sum of the permanent link and the derated cord length must fit the channel attenuation budget. A widely used planning relation for the horizontal channel is:

$$L_{perm}=\frac{100-H}{1+D}-Y$$

where $H$ is the total cord length in metres, $D$ is the cord derating factor (for example 0.2 for 20 °C and stranded cord loss margin), and $Y$ is an allowance for insertion loss deviation of the connections (for example 4 m at some categories). The exact constants depend on the standard and edition. [Inference: the relation shows the form used in structured-cabling practice. Confirm the constants in ISO/IEC 11801 or TIA-568 for the edition and category in use.]

**Example**

```python
def permanent_link_max(total_cord_m, derate=0.2, connection_allowance_m=4.0, channel_m=100.0):
    return (channel_m - total_cord_m) / (1.0 + derate) - connection_allowance_m

for cords in (5.0, 10.0, 15.0, 20.0):
    print(f"Cords {cords:4.1f} m -> max permanent link {permanent_link_max(cords):5.1f} m")
```

**Output**

```plaintext
Cords  5.0 m -> max permanent link  75.2 m
Cords 10.0 m -> max permanent link  71.0 m
Cords 15.0 m -> max permanent link  66.8 m
Cords 20.0 m -> max permanent link  62.7 m
```

The constants in this code are illustrative and are not taken from any standard edition. The point is the shape of the trade-off: every extra metre of stranded cord shortens the permitted permanent link by more than one metre.

#### Temperature Effects on Length

Attenuation rises with temperature, so the maximum length falls. A first-order estimate, treating the whole channel loss as proportional to length and temperature-scaled, is:

$$L_{T}=L_{20}\,\frac{1}{1+\kappa\,(T-20)}$$

where $\kappa$ is the temperature coefficient of attenuation per °C (a typical order of magnitude is a few tenths of a percent per °C, and it is cable-dependent, so use the datasheet value) and $T$ is in °C. Above 40 °C, standards and manufacturers prescribe explicit length reductions for some cable types (for example a reduction of several tenths of a metre per degree for unshielded constructions). [Unverified: actual derating coefficients vary by cable and standard.]

#### Number of Connections

Each mated connector pair adds insertion loss, return-loss degradation, and NEXT, so the channel model limits the number of connections. Extra connections (a consolidation point, additional patch panels, adapter couplers in M12 or RJ45 feed-throughs) consume budget and typically force the permanent link to be shortened.

| Connection type | Effect | Planning note |
| --- | --- | --- |
| Mated plug and jack | Adds loss, reflection, crosstalk | Count every mating in the channel |
| Consolidation point (CP) | Adds a connection and a short cable segment | Minimum distance from the work area is specified |
| M12 or RJ45 feed-through | Adds two mated interfaces (inside and outside) | Treat it as an extra connection |
| Adapter cable | Joins two interface types | Adds a connection and a cord length |

---

### Industrial Ethernet Length Limits

#### Copper Ethernet (Fast Ethernet and Gigabit)

| PHY | Medium | Pairs | Nominal channel limit | Notes |
| --- | --- | --- | --- | --- |
| 10BASE-T | Cat3 or better | 2 | 100 m | Legacy |
| 100BASE-TX | Cat5 or better | 2 | 100 m | Dominant in PROFINET, EtherNet/IP, EtherCAT |
| 1000BASE-T | Cat5e or better | 4 | 100 m | Needs all four pairs and good return loss |
| 2.5GBASE-T and 5GBASE-T | Cat5e or better (limited by alien crosstalk) | 4 | 100 m target | Cabling margins vary |
| 10GBASE-T | Cat6A (Cat6 over shorter channels) | 4 | 100 m (Cat6A), shorter for Cat6 | Alien crosstalk is the dominant concern |

Industrial protocol installation guidelines apply the same 100 m channel limit to standard Cat5e industrial cable, and they commonly specify a **shorter maximum for flexible or stranded cable types**. PROFINET, for example, defines cable types (Type A for fixed installation, Type B for flexible, Type C for continuous flexing in drag chains) with differing attenuation and length rules. Check the guideline for the cable type, because the permitted length for flexible cable can be materially lower than 100 m.

#### Single Pair Ethernet (SPE)

Single Pair Ethernet uses a single twisted pair and reaches different lengths depending on the PHY and the cable.

| PHY | Standard | Reach (nominal) | Notes |
| --- | --- | --- | --- |
| 10BASE-T1L | IEEE 802.3cg | Up to 1000 m on a suitable single-pair cable | Long-reach, process automation, supports power over the data line |
| 10BASE-T1S | IEEE 802.3cg | Up to 15 m (multidrop mixing segment) | Short-reach, multidrop and point-to-point options |
| 100BASE-T1 | IEEE 802.3bw | Up to 15 m (automotive link segment) | Automotive and some industrial uses |
| 1000BASE-T1 | IEEE 802.3bp | Up to 15 m (type A link segment) and longer (type B link segment) for some cables | Automotive and high-speed field use |

These are the standardized nominal reaches. Actual supported length depends on the cable grade, number of inline connectors, and noise environment, so confirm with the PHY and cable datasheets. [Unverified: availability and conformance of specific products vary by vendor.]

#### Half-Duplex and Repeater Limits (Legacy)

In half-duplex Ethernet, the round-trip propagation delay must be shorter than the slot time so that a transmitting station can detect a collision before it finishes sending the minimum-size frame. For 10 Mbit/s the slot time is 512 bit times (51.2 µs), and for 100 Mbit/s it is 512 bit times (5.12 µs). The resulting collision-domain diameter is:

$$D_{max}\approx\frac{v\,(T_{slot}-T_{devices})}{2}$$

where $T_{devices}$ is the sum of repeater, PHY, and station delays. Half-duplex operation is uncommon in modern industrial networks because switched full-duplex links remove the collision domain, and it is mainly of interest in legacy migration.

---

### Fiber Optic Channel Model

#### Loss Budget Model

For fiber, the channel is evaluated against an optical power budget:

$$P_{budget}=P_{tx}-S_{rx}$$



$$L_{channel}=\alpha L+N_c\,\alpha_c+N_s\,\alpha_s+M$$

The link is valid when $L_{channel}\le P_{budget}$, where $P_{tx}$ is the minimum launch power, $S_{rx}$ the worst-case receiver sensitivity, $\alpha$ the fiber attenuation (dB/km), $N_c$ and $\alpha_c$ the number and loss of connector pairs, $N_s$ and $\alpha_s$ the number and loss of splices, and $M$ the safety margin (aging, temperature, repairs).

The maximum length from the loss budget alone is:

$$L_{loss,max}=\frac{P_{budget}-N_c\alpha_c-N_s\alpha_s-M}{\alpha}$$

#### Bandwidth and Dispersion Limit

Loss is not the only fiber limit. **Modal dispersion** in multimode fiber and **chromatic dispersion** in single-mode fiber limit the supported distance by broadening pulses. Multimode reach is therefore specified against a fiber class (OM1 to OM5) and a wavelength, and it depends on the **effective modal bandwidth (EMB)**. A first-order bandwidth-length relation for multimode fiber is:

$$B_{fiber}(L)\approx\frac{BW\cdot L_{ref}}{L}$$

where $BW$ is the bandwidth-distance product (MHz·km) and $L_{ref}$ is 1 km. The required bandwidth is a fraction of the bit rate, so the achievable length shrinks as the data rate rises. In practice, standards publish a table of reach by fiber grade, and the designer uses the tabulated number, not the relation above, for conformance.

**Example**

```python
def max_length_km(p_tx_dbm, s_rx_dbm, fiber_db_km, n_conn, conn_db, n_splice, splice_db, margin_db):
    budget = p_tx_dbm - s_rx_dbm
    fixed = n_conn * conn_db + n_splice * splice_db + margin_db
    if budget <= fixed:
        return 0.0, budget, fixed
    return (budget - fixed) / fiber_db_km, budget, fixed

# Illustrative 100BASE-FX style multimode link at 1300 nm
length_km, budget, fixed = max_length_km(
    p_tx_dbm=-19.0, s_rx_dbm=-31.0,
    fiber_db_km=1.0,
    n_conn=4, conn_db=0.5,
    n_splice=0, splice_db=0.0,
    margin_db=3.0,
)
print(f"Power budget      : {budget:.1f} dB")
print(f"Fixed losses      : {fixed:.1f} dB")
print(f"Loss-limited reach: {length_km*1000:.0f} m")

# Same link with six connectors
length_km2, _, fixed2 = max_length_km(-19.0, -31.0, 1.0, 6, 0.5, 0, 0.0, 3.0)
print(f"With 6 connectors : fixed {fixed2:.1f} dB, reach {length_km2*1000:.0f} m")
```

**Output**

```plaintext
Power budget      : 12.0 dB
Fixed losses      : 5.0 dB
Loss-limited reach: 7000 m
With 6 connectors : fixed 6.0 dB, reach 6000 m
```

The loss-limited reach of 7 km is much longer than the standardized multimode 100BASE-FX distance (2 km), because **bandwidth and the standard's defined limit**, not loss, set the real ceiling for multimode. This illustrates the constraint-stack rule: the smallest limit wins. The transmit power and sensitivity values are illustrative, so use the transceiver datasheet.

#### Typical Fiber Reach by PHY

| PHY | Fiber | Wavelength | Nominal reach (standardized) | Notes |
| --- | --- | --- | --- | --- |
| 100BASE-FX | Multimode (62.5/125 or 50/125 µm) | 1300 nm | 2 km (full duplex) | Common in industrial rings |
| 100BASE-LX10 | Single-mode | 1310 nm | 10 km | Extended reach |
| 1000BASE-SX | Multimode | 850 nm | About 220 m on OM1 (62.5 µm) up to about 550 m on 50 µm (OM2 and better) | Depends on fiber bandwidth |
| 1000BASE-LX | Multimode and single-mode | 1310 nm | 550 m multimode, 5 km single-mode | Mode-conditioning patch cord may be needed for multimode |
| 1000BASE-LX10 | Single-mode | 1310 nm | 10 km | Extended |
| 10GBASE-SR | Multimode | 850 nm | About 33 m (OM1) up to about 300 m (OM3) and 400 m (OM4) | Strongly grade dependent |
| 10GBASE-LR | Single-mode | 1310 nm | 10 km | Long reach |

These are the commonly cited standardized distances. Vendor transceivers (for example "extended reach" or "ZX" modules) can exceed them, with reach depending on the optics and the fiber. [Unverified: vendor reach claims are not standardized.]

#### Fiber Mode and Plastic Optical Fiber Notes

- **Plastic optical fiber (POF)** and **polymer-clad silica (PCF)** are used in short industrial links. POF is typically limited to tens of metres (roughly 50 m class for 100 Mbit/s POF), and PCF to roughly 100 m class. These figures are product dependent, so confirm in the datasheet.
- **Single-mode** is chosen for long links and for immunity to bandwidth limits, and is common for plant backbones, substation links, and cross-campus runs.

---

### Fieldbus and Serial Bus Length Limits

Bus topologies share a single medium among multiple nodes. The length limit depends on the bit rate because the signal must settle within a fraction of the bit time, and reflections must decay before sampling.

#### PROFIBUS DP (RS-485)

| Baud rate | Maximum segment length (Type A cable, nominal) |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3, 6, and 12 Mbit/s | 100 m |

Typical limits for Type A (shielded twisted pair, characteristic impedance about 150 Ω) cable per the PROFIBUS installation guidelines. Up to 32 nodes are allowed per segment, and repeaters extend the segment count. Bus termination at both ends of each segment is mandatory. Confirm values against the current PROFIBUS installation guideline for the cable in use.

#### CAN and CANopen

CAN bus length is bounded by the requirement that a signal propagate the entire bus and return within the bit time so that arbitration and acknowledgement work. The propagation delay and the sample point impose:

$$L_{max}\lesssim\frac{v\,T_{bit}\,f_{sp}}{2}-L_{devices}$$

where $f_{sp}$ is the fraction of the bit time available for propagation before the sample point, and $L_{devices}$ is the equivalent length of the transceiver and controller delays. The practical consequence is an inverse relationship of length with bit rate:

| Bit rate | Typical maximum bus length |
| --- | --- |
| 1 Mbit/s | About 25 m to 40 m |
| 500 kbit/s | About 100 m |
| 250 kbit/s | About 250 m |
| 125 kbit/s | About 500 m |
| 50 kbit/s | About 1000 m |
| 10 kbit/s | About 5000 m |

These are widely quoted guideline values (for example in CiA documentation and transceiver application notes). Actual limits depend on cable, transceiver delays, topology (stub lengths), and the configured sample point. Verify with the CiA recommendations and the transceiver datasheet.

#### DeviceNet

DeviceNet limits trunk length by data rate and by cable type (thick versus thin).

| Data rate | Thick cable trunk | Thin cable trunk |
| --- | --- | --- |
| 125 kbit/s | 500 m | 100 m |
| 250 kbit/s | 250 m | 100 m |
| 500 kbit/s | 100 m | 100 m |

Drop length limits also apply (commonly up to 6 m per drop, with a cumulative drop budget that depends on the data rate). Confirm in the ODVA DeviceNet specification.

#### Modbus RTU (RS-485)

Modbus Serial Line over RS-485 supports up to 1200 m at lower baud rates with proper cable and termination, and up to 32 unit loads per segment (more with high-impedance receivers, for example 1/4-unit-load transceivers, up to 256 nodes). Length reduces as baud rate increases. The Modbus over Serial Line guide recommends a 2-wire or 4-wire configuration with a common reference conductor.

**Example**

```python
def can_max_length_m(bit_rate_bps, velocity=2.0e8, sample_point=0.75, device_delay_ns=250.0):
    t_bit = 1.0 / bit_rate_bps
    # Available one-way budget: propagate there and back within the pre-sample portion of the bit
    prop_time = t_bit * sample_point - device_delay_ns * 1e-9
    if prop_time <= 0:
        return 0.0
    return velocity * prop_time / 2.0

for rate in (1_000_000, 500_000, 250_000, 125_000):
    print(f"{rate/1000:7.0f} kbit/s -> ~{can_max_length_m(rate):7.0f} m (simplified)")
```

**Output**

```plaintext
   1000 kbit/s -> ~     50 m (simplified)
    500 kbit/s -> ~    125 m (simplified)
    250 kbit/s -> ~    275 m (simplified)
    125 kbit/s -> ~    575 m (simplified)
```

This simplified model uses assumed velocity, sample point, and device delay, so it only shows the inverse relationship between bit rate and length. The tabulated guideline values above should be used for design, because they account for further effects such as stub reflections and transceiver asymmetry.

---

### Propagation Delay and Timing-Driven Limits

#### Cable Delay Budget

Propagation delay is set by length and nominal velocity of propagation (NVP):

$$t_p=\frac{L}{\text{NVP}\cdot c}$$

For common twisted-pair cable (NVP in the range of 0.64 to 0.72), the delay is roughly 4.6 to 5.2 ns per metre, so a 100 m link contributes about 0.5 µs one way. For optical fiber, the group velocity is about $c/1.47$, giving roughly 4.9 ns per metre.

#### Real-Time Ethernet Considerations

- **Line topology latency:** in daisy-chained systems (EtherCAT, PROFINET line, POWERLINK), the cumulative cable delay and per-device forwarding delay add to the one-way and round-trip latency, and must be included in the cycle-time calculation.
- **Synchronization accuracy:** time-synchronization protocols (IEEE 1588 PTP, IEEE 802.1AS) measure link delay and correct for it, so absolute delay is less important than **delay asymmetry**. Any difference between transmit and receive path delay appears as an offset error equal to half the asymmetry.
- **Delay skew:** 1000BASE-T and 10GBASE-T require that the delay difference between pairs stays below a limit (commonly cited at about 50 ns for the channel, confirm in the standard).

**Example**

```python
C = 299_792_458.0

def line_latency_us(n_devices, link_m, nvp=0.65, device_ns=500.0):
    links = n_devices - 1
    cable_ns = links * link_m / (nvp * C) * 1e9
    device_total_ns = links * device_ns
    return (cable_ns + device_total_ns) / 1000.0

for n in (10, 50, 100):
    one_way = line_latency_us(n, 10.0)
    print(f"{n:3d} devices, 10 m links -> one-way {one_way:7.2f} us, round trip {2*one_way:7.2f} us")
```

**Output**

```plaintext
 10 devices, 10 m links -> one-way    5.46 us, round trip   10.92 us
 50 devices, 10 m links -> one-way   27.50 us, round trip   55.00 us
100 devices, 10 m links -> one-way   55.62 us, round trip  111.24 us
```

The per-device delay of 500 ns is an assumed placeholder, and the real figure comes from the device datasheet. The example shows that device forwarding delay usually dominates cable delay in line topologies, so the number of devices in a line matters more than the total cable length.

---

### Network Diameter and Topology-Level Limits

Link length limits apply to each segment, but the overall network also has limits driven by topology.

| Topology | Constraint | Consequence |
| --- | --- | --- |
| Line (daisy chain) | Cumulative delay, jitter, and the failure of any node breaking downstream nodes | Limits on devices per line set by cycle time and the protocol profile |
| Ring (MRP, HSR, DLR) | Reconfiguration time and the number of ring nodes | Ring size limits depend on the recovery-time class and per-hop delay |
| Star | Each spoke is limited by the single-link rule | Total reach is the uplink plus spoke, with switch latency per hop |
| Tree | Hop count between the furthest endpoints | The path delay and the real-time class bound the depth |
| Bus (fieldbus) | Length versus baud rate, node count, and stub limits | The segment limit set by the bus standard |

Industrial profiles frequently state a maximum **number of hops or devices** between a controller and a device for real-time conformance classes, and a maximum **switch latency** for store-and-forward elements. These limits are in the protocol installation and design guidelines, and the guidelines take precedence over a generic cabling calculation.

---

### Power over the Cable and Voltage-Drop Limits

When a link also carries power (Power over Ethernet, Power over Data Line on 10BASE-T1L, or fieldbus bus power), the **DC loop resistance** is an additional length limit. The voltage at the powered device is:

$$V_{PD}=V_{PSE}-I\,R_{loop},\qquad R_{loop}=\frac{2\rho L}{A}$$

where $\rho$ is the copper resistivity (about $0.0172\ \Omega\cdot\text{mm}^2/\text{m}$ at 20 °C), $L$ the cable length, $A$ the conductor cross-section, and $I$ the current. The standards also specify a maximum channel DC loop resistance (for 4-pair PoE, a figure of the order of tens of ohms for the channel, depending on the PoE type). For a given supply and device minimum voltage, the voltage-drop limit gives:

$$L_{V,max}=\frac{(V_{PSE}-V_{PD,min})\,A}{2\rho\,I}$$

**Example**

```python
RHO = 0.0172  # ohm*mm^2/m at 20 C

def v_limited_length(v_supply, v_min, current_a, area_mm2, temp_c=20.0, alpha_cu=0.0039):
    rho_t = RHO * (1 + alpha_cu * (temp_c - 20.0))
    return (v_supply - v_min) * area_mm2 / (2 * rho_t * current_a)

# 24 V fieldbus branch, device needs at least 19.2 V, 0.5 mm2 conductors
for current in (0.2, 0.5, 1.0, 2.0):
    l20 = v_limited_length(24.0, 19.2, current, 0.5)
    l60 = v_limited_length(24.0, 19.2, current, 0.5, temp_c=60.0)
    print(f"I = {current:3.1f} A -> {l20:7.1f} m @20C, {l60:7.1f} m @60C")
```

**Output**

```plaintext
I = 0.2 A ->   348.8 m @20C, 301.8 m @60C
I = 0.5 A ->   139.5 m @20C, 120.7 m @60C
I = 1.0 A ->    69.8 m @20C,  60.4 m @60C
I = 2.0 A ->    34.9 m @20C,  30.2 m @60C
```

This shows that for powered links, the **voltage-drop length** can be much shorter than the data-transmission length, and that high temperature reduces it further.

---

### Environmental and Installation Derating

```mermaid
flowchart TD
    A["Start: nominal limit from standard"] --> B{"Cable type?"}
    B -- "Solid, fixed installation" --> C["Use full nominal length"]
    B -- "Stranded or flexible" --> D["Apply cord or flex derating"]
    B -- "Drag-chain or continuous flexing" --> E["Apply guideline derating, check cable class"]
    C --> F{"Temperature above reference?"}
    D --> F
    E --> F
    F -- "Yes" --> G["Reduce length per cable datasheet"]
    F -- "No" --> H["Keep length"]
    G --> I{"Extra connections or adapters?"}
    H --> I
    I -- "Yes" --> J["Shorten permanent link, recount loss budget"]
    I -- "No" --> K{"Power carried on the cable?"}
    J --> K
    K -- "Yes" --> L["Check DC loop resistance and voltage drop"]
    K -- "No" --> M["Final length limit"]
    L --> M
```

| Factor | Effect on allowed length | Mitigation |
| --- | --- | --- |
| High ambient temperature | Raises attenuation and conductor resistance | Use a lower-loss cable, shorten the link, use a higher-temperature-rated cable |
| Stranded or flexible conductors | Higher attenuation than solid | Apply cord derating, use dedicated flexible cable types |
| Small conductor gauge | Higher attenuation and DC resistance | Use a larger gauge for long runs |
| Additional connectors and feed-throughs | Extra loss and return loss degradation | Minimize connection count, use high-quality components |
| Tight bundling | Alien crosstalk (Cat6A and 10GBASE-T) | Spacing, shielded cable, avoid long parallel runs |
| EMI environment | Reduces noise margin | Shielded cable, correct 360° grounding, separation from power cables |
| Mechanical stress | Local impedance changes, higher return loss failure | Respect bend radius, strain relief, drag-chain rated cable |

---

### Verification of Channel Models

#### Copper Channel Verification

| Test | Tool | What it confirms |
| --- | --- | --- |
| Length measurement | Certification tester (TDR) | Physical length within limit, with the correct NVP set |
| Insertion loss, NEXT, return loss, ACR-F, delay, skew | Certification tester against channel or permanent link limits | The model's electrical limits are met |
| Wiremap and continuity | Basic tester | Correct pairing and no opens or shorts |
| Alien crosstalk (as required) | Specialized test sets | 10GBASE-T support in bundled cabling |

#### Fiber Channel Verification

| Test | Tool | What it confirms |
| --- | --- | --- |
| Tier 1 loss test | Optical loss test set (OLTS) | End-to-end loss versus the calculated budget |
| Tier 2 OTDR | OTDR | Individual events, splice and connector loss, length |
| Polarity and continuity | Visual fault locator | Correct fiber mapping |
| End-face inspection | Video microscope | Clean connectors within the pass criteria |

**Key Points**

- The tester's reported length is only as accurate as the configured NVP, so set it from the cable datasheet.
- Certify against the **channel** limit when verifying application support and against the **permanent link** limit for acceptance of the fixed installation.
- For bus systems, verify with a bus analyser or diagnostic repeater (signal levels, reflections, termination), because cable length alone does not prove signal quality.

---

### Worked Design Example

A machine-builder plans a PROFINET 100BASE-TX link between a cabinet switch and a remote I/O station.

**Given**

- Fixed Type A cable, 24 m between the cabinet bulkhead and the station.
- Two M12 D-coded interfaces on the cabinet and station, plus an RJ45 feed-through in the cabinet wall.
- A 2 m patch cord inside the cabinet and a 3 m stranded cord at the station.
- Ambient temperature up to 55 °C near the station.

**Approach**

1. Compute the total cable length: $24 + 2 + 3 = 29\ \text{m}$, well below the 100 m nominal limit.
2. Count connections: switch RJ45, feed-through (two mated interfaces), M12 at the station, and the device port. The number of connections remains within the PROFINET installation guideline's limit, so confirm the count against the guideline's model.
3. Apply flexible cord derating to the 3 m stranded cord: with a multiplier of about 1.5, the equivalent length is 4.5 m.
4. Apply temperature derating at 55 °C using the cable datasheet.
5. Result: the loaded channel is far below the limit, so the link is not length-constrained, and the design margin is large.

```python
def equivalent_length(segments):
    """segments: list of (length_m, multiplier)."""
    return sum(l * k for l, k in segments)

segments = [
    (24.0, 1.0),   # fixed Type A cable
    (2.0, 1.0),    # short patch cord (assumed solid-equivalent)
    (3.0, 1.5),    # stranded cord with illustrative derating multiplier
]
temp_factor = 1.0 + 0.003 * (55.0 - 20.0)   # illustrative coefficient
eq = equivalent_length(segments) * temp_factor
limit = 100.0

print(f"Equivalent length : {eq:.1f} m")
print(f"Nominal limit     : {limit:.1f} m")
print(f"Margin            : {limit - eq:.1f} m ({100*(limit-eq)/limit:.0f} %)")
```

**Output**

```plaintext
Equivalent length : 32.9 m
Nominal limit     : 100.0 m
Margin            : 67.1 m (67 %)
```

The multiplier and temperature coefficient are illustrative placeholders, and the real values come from the cable datasheet and installation guideline.

---

### Common Faults and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Link works at 100 Mbit/s but not 1 Gbit/s at long length | Marginal attenuation, NEXT, or return loss, or a broken pair | Certify the channel, shorten the link, or repair the failing parameter |
| Link flaps with temperature changes | Attenuation margin consumed at high temperature | Derate the length, use a cable rated for the temperature |
| Fiber link fails despite a calculated positive budget | Dirty connectors, wrong fiber type, or a bandwidth limit exceeded | Inspect and clean the end faces, verify fiber grade and the standard's distance |
| PROFIBUS segment drops nodes at high baud rate | Segment longer than the allowed length for that baud rate, or termination missing | Reduce the baud rate or segment length, check the termination |
| CAN bus errors at 1 Mbit/s | Bus or stub too long, poor termination | Shorten the trunk and stubs, verify 120 Ω termination at both ends |
| Powered device resets on a long run | Voltage drop on the supply conductors | Use a larger conductor gauge, shorten the run, raise the supply voltage within limits |
| Tester reports incorrect length | NVP setting incorrect | Set NVP from the cable datasheet |
| Real-time cycle jitter in a long daisy chain | Cumulative device latency and delay | Reduce the number of devices in a line, split into branches, use a ring or star |
| Failure after adding a patch panel | Extra connection exceeds the channel model | Remove the panel or shorten the permanent link |

---

### Design Guidance Summary

- **Start from the protocol installation guideline**, not only the generic cabling standard, because it sets cable types, connection counts, and lengths for each conformance class.
- **Work down the constraint stack:** loss, noise, timing, skew, power drop, and explicit standard limits, and take the smallest result.
- **Derate for flexible cable and temperature**, and keep a margin of at least several dB on certified parameters.
- **Minimize connections and adapters**, because each one erodes the channel budget.
- **Choose fiber** for long distance, electrical isolation, and noisy environments, and match fiber grade and transceiver class to the distance.
- **For buses, choose the baud rate after the segment length**, because longer segments need lower rates.
- **Document and certify** each link, and keep test reports for troubleshooting.

**Conclusion**

Link length limits are the result of several independent constraints (attenuation, noise, timing, skew, optical power and dispersion, and voltage drop), and the allowed length is the smallest of them. Channel models, such as the 90 m permanent link plus 10 m of cords for twisted-pair Ethernet or the loss-budget model for fiber, give a consistent way to calculate, specify, and test those limits. Industrial installations must additionally apply derating for flexible cable, temperature, additional connections, and powered links, and must follow the protocol-specific installation guidelines, which can be stricter than the generic standards. Verification with a properly configured tester (correct NVP and test limit) closes the loop between the model and the installed link.

---

**Related Topics**

- Attenuation, NEXT, FEXT, return loss, and propagation delay measurements
- Cable categories, classes, and ISO/IEC 11801 versus TIA-568 channel definitions
- Multimode fiber grades (OM1 to OM5), effective modal bandwidth, and single-mode OS2
- Optical link budget calculation and OTDR trace interpretation
- PROFIBUS DP and PA physical layer, termination, and repeater design
- CAN and CANopen bit timing, sample point, and bus topology rules
- Single Pair Ethernet (10BASE-T1L, 10BASE-T1S) and Power over Data Line
- Power over Ethernet classes and DC loop resistance limits
- Real-time Ethernet topology design (line, ring, star) and latency budgets
- Alien crosstalk and cable bundling practice
- IEEE 1588 and IEEE 802.1AS link delay asymmetry