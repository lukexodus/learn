## CAN Physical Layer: High Speed, Low Speed, and Fault Tolerant


### Overview

The Controller Area Network (CAN) data link defines *what* is sent: frames, arbitration, error handling, and bit timing. The **physical layer** defines *how* the bits are carried: voltage levels, transceivers, cable, termination, topology, and connectors. CAN has several physical layers, all compatible with the same data link:

| Physical layer | Standard | Bit rate | Defining property |
| --- | --- | --- | --- |
| High-speed (HS) | ISO 11898-2 | Up to 1 Mbit/s (classical CAN), higher in the CAN FD data phase | Differential bus, 120 Ω terminated at both ends |
| Low-speed fault-tolerant (LS-FT) | ISO 11898-3 | Up to 125 kbit/s | Distributed termination, keeps working through a single wiring fault |
| Earlier low-speed | ISO 11519-2 | Up to 125 kbit/s | Superseded by ISO 11898-3 |
| Single-wire CAN (SWC) | SAE J2411 | About 33.3 kbit/s (83.3 kbit/s high-speed mode) | One signal wire plus chassis return |
| Truck-trailer | ISO 11992-1 | 125 kbit/s | Fault-tolerant, 12 V/24 V systems |

**Key Points**

- A CAN physical layer must support the wired-AND bus behaviour that arbitration depends on. A dominant bit must override a recessive bit, and every transmitter must be able to read back the bus within the same bit time.
- High-speed CAN has no fault tolerance. An open or shorted wire usually stops communication on the affected segment. Its strengths are speed, simplicity, and low cost.
- Fault-tolerant low-speed CAN trades speed for availability. Each node carries its own termination, and the transceiver switches to single-wire operation when it detects a wiring fault.
- Bit rate, bus length, stub length, node count, and transceiver delay are coupled. Changing one affects the others.
- Voltage, timing, and length figures here are typical values from the standards and common industry guidance. Confirm them against the current edition of the standard and the transceiver datasheet. Standard editions and part structures change over time.

### Physical Layer in Context

#### Sublayers

The physical layer is partitioned into three functional blocks:

| Block | Abbreviation | Responsibility | Typical implementation |
| --- | --- | --- | --- |
| Physical Signalling | PLS | Bit encoding, bit timing, synchronization | CAN controller (part of the data link specification) |
| Physical Medium Attachment | PMA | Driver and receiver, bus failure management, wake-up | CAN transceiver IC |
| Medium Dependent Interface | MDI | Connector, cable, termination | Harness, connector, resistors |

The controller and the transceiver communicate through two logic pins, TXD (controller to transceiver) and RXD (transceiver to controller). The transceiver converts them to and from the differential bus signals.

```mermaid
flowchart LR
    A["CAN controller: PLS and data link"] -->|"TXD"| B["Transceiver: PMA"]
    B -->|"RXD"| A
    B --> C["MDI: connector, cable, termination"]
    C --> D["Bus: CAN_H and CAN_L"]
    E["Supply and wake-up control"] --> B
```

#### Refresher: Dominant, Recessive, and Arbitration

CAN has two logical bus states. **Dominant** (logical 0) overrides **recessive** (logical 1), so if any node drives dominant, the bus is dominant. During arbitration, each transmitter sends its identifier bit by bit while reading the bus. A node that sends recessive but reads dominant loses and becomes a receiver. This only works if every transmitter can compare its own bit with the bus level *before the bit is sampled*, which is the origin of the bit-rate versus bus-length limit.

#### The Propagation Delay Constraint

A signal from the transmitter must reach the farthest node and return, and the transmitting node must still see a valid level at its sample point. For a bus with one-way propagation delay $t_{bus}$ and total node delay $t_{nodes}$ (controller, transceiver, and isolation delays of the two most distant nodes combined):

$$SP\cdot t_{bit}\ \ge\ 2\,t_{bus}+t_{nodes}+t_{tol}$$

where $SP$ is the sample point as a fraction of the bit time and $t_{tol}$ covers oscillator tolerance and synchronization allowances. The theoretical maximum length is:

$$L_{max}=v_p\cdot\frac{SP\cdot t_{bit}-t_{nodes}}{2}$$

Typical twisted-pair cable has a propagation delay of about 5 ns/m, so $v_p\approx0.2$ m/ns. Because arbitration needs the round trip, doubling the bit rate roughly halves the usable bus length. Low-speed fault-tolerant CAN has the same relationship, but its much longer bit times make it a minor constraint.

### High-Speed Physical Layer (ISO 11898-2)

#### Signalling

ISO 11898-2 defines a two-wire differential bus. The wires are called CAN_H and CAN_L, and the bus is read as the differential voltage $V_{diff}=V_{CANH}-V_{CANL}$.

| Quantity | Recessive | Dominant |
| --- | --- | --- |
| CAN_H (nominal) | about 2.5 V | about 3.5 V |
| CAN_L (nominal) | about 2.5 V | about 1.5 V |
| $V_{diff}$ (nominal) | about 0 V | about 2.0 V |
| Receiver decision threshold | below about 0.5 V reads as recessive | above about 0.9 V reads as dominant |
| Driver state | Released; termination and bias hold the level | Actively driven |

The dominant differential output is specified into a test load of roughly 60 Ω (the two terminators in parallel), with a permitted range on the order of 1.5 V to 3.0 V [Inference: confirm the exact load and limits in the applicable edition]. The receiver common-mode input range was about −2 V to +7 V in the 2003 edition and was widened (to ±12 V) in the 2016 edition [Inference: confirm against the edition and datasheet]. The wide common-mode tolerance is what lets nodes with different local ground potentials communicate.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" role="img">
<title>High-Speed CAN Bus Topology (svg_diagram)</title>
<rect x="0" y="0" width="860" height="380" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">High-Speed CAN Bus Topology (svg_diagram)</text>
<line x1="80" y1="120" x2="780" y2="120" stroke="#c0392b" stroke-width="3" />
<line x1="80" y1="150" x2="780" y2="150" stroke="#2e6db4" stroke-width="3" />
<text x="800" y="125" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">CAN_H</text>
<text x="800" y="155" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e6db4">CAN_L</text>
<line x1="80" y1="120" x2="80" y2="128" stroke="#333333" stroke-width="2" />
<rect x="70" y="128" width="20" height="14" fill="#fff6cf" stroke="#b58a00" stroke-width="2" />
<line x1="80" y1="142" x2="80" y2="150" stroke="#333333" stroke-width="2" />
<text x="80" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">120 Ω</text>
<line x1="780" y1="120" x2="780" y2="128" stroke="#333333" stroke-width="2" />
<rect x="770" y="128" width="20" height="14" fill="#fff6cf" stroke="#b58a00" stroke-width="2" />
<line x1="780" y1="142" x2="780" y2="150" stroke="#333333" stroke-width="2" />
<text x="780" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">120 Ω</text>
<line x1="212" y1="120" x2="212" y2="235" stroke="#c0392b" stroke-width="2" />
<line x1="228" y1="150" x2="228" y2="235" stroke="#2e6db4" stroke-width="2" />
<rect x="175" y="235" width="90" height="50" rx="5" fill="#e8f2ff" stroke="#3a6ea5" stroke-width="2" />
<text x="220" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Node 1</text>
<text x="220" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Controller + transceiver</text>
<line x1="372" y1="120" x2="372" y2="235" stroke="#c0392b" stroke-width="2" />
<line x1="388" y1="150" x2="388" y2="235" stroke="#2e6db4" stroke-width="2" />
<rect x="335" y="235" width="90" height="50" rx="5" fill="#e8f2ff" stroke="#3a6ea5" stroke-width="2" />
<text x="380" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Node 2</text>
<text x="380" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Controller + transceiver</text>
<line x1="532" y1="120" x2="532" y2="235" stroke="#c0392b" stroke-width="2" />
<line x1="548" y1="150" x2="548" y2="235" stroke="#2e6db4" stroke-width="2" />
<rect x="495" y="235" width="90" height="50" rx="5" fill="#e8f2ff" stroke="#3a6ea5" stroke-width="2" />
<text x="540" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Node 3</text>
<text x="540" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Controller + transceiver</text>
<line x1="692" y1="120" x2="692" y2="235" stroke="#c0392b" stroke-width="2" />
<line x1="708" y1="150" x2="708" y2="235" stroke="#2e6db4" stroke-width="2" />
<rect x="655" y="235" width="90" height="50" rx="5" fill="#e8f2ff" stroke="#3a6ea5" stroke-width="2" />
<text x="700" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Node n</text>
<text x="700" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#444444">Controller + transceiver</text>
<text x="430" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Trunk: twisted pair, 120 Ω nominal</text>
<text x="430" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Stubs as short as possible. Exactly two terminators, one at each end of the trunk.</text>
<text x="430" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Unpowered bus resistance between CAN_H and CAN_L should read about 60 Ω.</text>
</svg>

#### Topology and Termination

- **Linear bus.** A single trunk with nodes tapped off through short stubs. Star and ring topologies cause reflections at high bit rates and are not recommended for ISO 11898-2 (active star couplers and repeaters are sometimes used to build tree structures).
- **Two 120 Ω terminators**, one at each physical end of the trunk, matching the nominal characteristic impedance of the cable. The terminators absorb the signal energy and prevent reflections.
- **Stub length.** Stubs should be short compared with the signal rise time. A frequently quoted limit is about 0.3 m at 1 Mbit/s, and longer stubs are tolerable at lower rates. Excess stub length causes reflections and ringing that can corrupt bits near the sample point.
- **Split termination** replaces each 120 Ω resistor with two 60 Ω resistors in series and connects their midpoint to ground through a capacitor (commonly about 4.7 nF). This provides a low-impedance path for common-mode noise and reduces emissions.
- **Node count.** The standard originally assumed up to about 30 nodes. Transceivers with high differential input resistance support far more, limited by loading and signal integrity.

#### Bus Loading Calculation

Each receiver loads the bus with a differential input resistance, often in the range of 10 kΩ to 100 kΩ.

**Example**

A bus has two 120 Ω terminators (60 Ω in parallel) and 30 nodes, each with 20 kΩ differential input resistance.

$$R_{nodes}=\frac{20\,\text{k}\Omega}{30}\approx667\ \Omega$$



$$R_{bus}=\frac{60\times667}{60+667}\approx55\ \Omega$$

The effective load is about 55 Ω instead of 60 Ω. A dominant bit driven at 2.0 V into 60 Ω corresponds to a driver current of about 33 mA, and into 55 Ω to about 36 mA. A transceiver must therefore be rated to meet its dominant output specification into the loaded bus, and designs with many nodes, low-resistance receivers, or extra terminators need to check this margin.

#### Cable and Connectors

| Parameter | Typical value | Notes |
| --- | --- | --- |
| Characteristic impedance | 120 Ω nominal | Shielded or unshielded twisted pair |
| Propagation delay | about 5 ns/m | Used in the length calculation |
| Conductor resistance | about 70 mΩ/m (about 0.25 mm² to 0.34 mm²) | Affects voltage drop of bus power, not the signal |
| Shield | Optional | Common in industrial installations |

Connectors are defined by higher-layer profiles, not by ISO 11898-2 itself. Common conventions:

| Connector | Pin assignment (typical) | Used by |
| --- | --- | --- |
| DB9 (CiA 303-1) | pin 2 CAN_L, pin 3 GND, pin 7 CAN_H, pin 5 optional shield, pin 9 optional V+ | CANopen, general CAN |
| M12 5-pin (CiA 303-1) | pin 1 shield, pin 2 V+, pin 3 GND, pin 4 CAN_H, pin 5 CAN_L | CANopen field devices |
| M12 5-pin (DeviceNet) | pin 1 drain, pin 2 V+, pin 3 V−, pin 4 CAN_H, pin 5 CAN_L | DeviceNet |
| OBD-II (SAE J1962) | pin 6 CAN_H, pin 14 CAN_L, pin 4 chassis ground, pin 5 signal ground, pin 16 battery | Vehicle diagnostics |

Pin assignments vary between profiles and revisions. Verify them against the specification for the network in use.

#### Bit Rate Versus Bus Length

The following lengths are the commonly cited recommendations for classical CAN on suitable cable (for example, in CiA 303-1 guidance). They include margin for stubs, tolerances, and node delays.

| Bit rate | Recommended maximum bus length |
| --- | --- |
| 1 Mbit/s | about 25 m (the ISO 11898-2 reference figure is about 40 m) |
| 800 kbit/s | about 50 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 20 kbit/s | about 2500 m |
| 10 kbit/s | about 5000 m |

A script comparing the theoretical limit from the propagation constraint with these practical figures:

```python
def theoretical_max_length(bitrate_bps, sample_point=0.80,
                           node_delay_ns=300.0, ns_per_m=5.0):
    """Upper bound on trunk length from the arbitration round-trip constraint.
    node_delay_ns is the combined controller + transceiver delay of the two
    most distant nodes. Tolerances, stubs and margins are ignored."""
    t_bit_ns = 1e9 / bitrate_bps
    t_sample_ns = sample_point * t_bit_ns
    t_bus_ns = max((t_sample_ns - node_delay_ns) / 2.0, 0.0)  # one-way delay
    return t_bit_ns, t_bus_ns / ns_per_m

for rate in (1_000_000, 500_000, 250_000, 125_000, 50_000):
    t_bit, length = theoretical_max_length(rate)
    print(f"{rate/1000:6.0f} kbit/s  t_bit={t_bit:8.0f} ns  L_max={length:7.1f} m")
```

**Output**



```
  1000 kbit/s  t_bit=    1000 ns  L_max=   50.0 m
   500 kbit/s  t_bit=    2000 ns  L_max=  130.0 m
   250 kbit/s  t_bit=    4000 ns  L_max=  290.0 m
   125 kbit/s  t_bit=    8000 ns  L_max=  610.0 m
    50 kbit/s  t_bit=   20000 ns  L_max= 1570.0 m
```

The theoretical bound is higher than the recommended lengths because it ignores oscillator tolerance, resynchronization margin, stub reflections, supply and ground offsets, and attenuation. It is useful for understanding the scaling (length falls roughly in proportion to bit rate), but it is not a design limit. Adding galvanic isolation commonly adds tens to over a hundred nanoseconds to $t_{nodes}$ and shortens the maximum length accordingly.

#### Transceiver Functions and Protection

A modern HS transceiver typically provides:

| Function | Purpose |
| --- | --- |
| Differential driver with slew-rate control | Meets dominant levels while limiting emissions |
| Differential receiver with wide common-mode range | Rejects ground offsets and noise |
| Operating modes: normal, receive-only/listen, standby, sleep | Power management and bus monitoring |
| TXD dominant time-out | Releases the bus if the controller holds TXD dominant too long, for example due to software or hardware faults (on the order of a few milliseconds) |
| Thermal shutdown and short-circuit current limiting | Protects against bus shorts |
| Bus-pin overvoltage and ESD protection | Typically tolerates tens of volts of bus-pin fault voltage, depending on the device |
| Low-power wake-up detection | Wakes the system from a bus pattern |

The TXD time-out is important for availability. Because dominant overrides recessive, one node stuck in dominant would otherwise block the entire network.

#### Low-Power Mode and Selective Wake-Up

ISO 11898-2:2016 integrates optional power-saving functions:

- **Low-power mode** with bus monitoring: the transceiver consumes minimal current while a low-power receiver watches for a wake-up pattern.
- **Wake-up pattern (WUP):** a defined sequence of dominant and recessive phases, each longer than a filter time (in the microsecond range), so short noise glitches do not wake the node.
- **Selective wake-up (partial networking):** the transceiver decodes the identifier and data of a wake-up frame (WUF) and wakes the node only if the frame matches its configuration. This lets groups of ECUs sleep while others communicate.

Specific timing values and register interfaces are device-specific.

#### CAN FD and Signal Integrity

CAN FD keeps the arbitration-phase bit rate but allows a faster data phase (commonly 2 to 5 Mbit/s, up to 8 Mbit/s in some implementations). Short bit times make several physical-layer properties critical:

- **Symmetry of dominant and recessive bit times** at the receiver. The ISO 11898-2:2016 edition specifies limits for transceiver bit-time distortion at higher rates.
- **Loop delay.** The delay from TXD to RXD must be small and predictable so that the data-phase sample point is reliable. CAN FD controllers use **Transmitter Delay Compensation (TDC)**, which measures the loop delay and shifts the transmitter's sample point accordingly.
- **Ringing.** Recessive-to-dominant ringing from stubs, connectors, and unmatched termination can cross the threshold and cause bit errors.
- **Signal Improvement Capability (SIC).** CAN SIC transceivers (specified by CiA 601-4) actively suppress ringing after a dominant-to-recessive transition, allowing longer stubs and more flexible topologies at high data-phase rates. Its incorporation into the ISO 11898-2 revision series is in progress or recently completed [Inference: confirm the current edition].

#### Grounding, Shielding, Isolation, and EMC

- **Reference ground.** The differential receiver tolerates common-mode offsets, but the offset must stay within the transceiver's input range. A signal ground (CAN_GND) or equipotential bonding keeps node grounds from drifting apart, especially in industrial installations with long runs.
- **Shield.** Grounding strategy varies by industry: a single-point ground avoids shield currents, while multi-point grounding with capacitive coupling suits high-frequency noise. Follow the grounding concept of the system.
- **Galvanic isolation** (digital isolator plus isolated supply) breaks ground loops and protects against high common-mode voltages. It increases loop delay, which reduces the permitted bus length or bit rate.
- **Common-mode choke** in series with the bus lines suppresses conducted emissions and improves immunity. For CAN FD, choose chokes specified for the target bit rate, because their parasitics can distort the signal.
- **ESD and transient protection.** Low-capacitance TVS diodes on CAN_H and CAN_L protect against electrostatic discharge and automotive or industrial transients. Excess capacitance distorts high-speed edges.
- **Immunity and emissions testing** follows automotive and industrial EMC test methods. Transceiver qualification for CAN is covered in published test specifications [Inference: standard numbers vary by industry and edition].

### Low-Speed Physical Layers

#### Why a Separate Low-Speed Layer

HS CAN needs matched termination and tight stub control. In vehicle body electronics (doors, seats, lighting, climate), wiring is irregular, bit rates are low, and a harness fault should not disable the function. The industry therefore developed a physical layer with relaxed topology rules, slow edges for low emissions, and survival of single faults.

#### ISO 11519-2 (Historical)

ISO 11519-2 was the first standardized low-speed CAN physical layer, supporting up to 125 kbit/s with a differential bus. It was later replaced by ISO 11898-3, which formalized the fault-tolerant behaviour. ISO 11519-2 is mainly of interest for legacy systems.

#### ISO 11898-3: Fault-Tolerant Low-Speed

**Signalling.** Unlike HS CAN, the recessive state is *not* around 2.5 V on both wires. Each wire has its own termination to a supply rail: CAN_H is terminated to ground and CAN_L to the supply (typically 5 V). The two wires therefore sit at opposite rails when recessive and move toward each other when dominant.

| Quantity | Recessive | Dominant |
| --- | --- | --- |
| CAN_H (typical) | close to 0 V | about 4 V (a volt or so below the supply) |
| CAN_L (typical) | close to 5 V (a fraction of a volt below the supply) | about 1 V |
| $V_{diff}=V_{CANH}-V_{CANL}$ | about −5 V | about +3 V |

The exact levels depend on the transceiver supply and the datasheet, so treat these as typical.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 390" width="800" height="390" role="img">
<title>Low-Speed Fault-Tolerant CAN Signalling Levels (svg_diagram)</title>
<rect x="0" y="0" width="800" height="390" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Low-Speed Fault-Tolerant CAN Signalling Levels (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="320" stroke="#333333" stroke-width="2" />
<line x1="70" y1="320" x2="740" y2="320" stroke="#333333" stroke-width="2" />
<text x="30" y="64" font-family="Arial, sans-serif" font-size="11" fill="#333333">5 V</text>
<text x="30" y="114" font-family="Arial, sans-serif" font-size="11" fill="#333333">4 V</text>
<text x="30" y="264" font-family="Arial, sans-serif" font-size="11" fill="#333333">1 V</text>
<text x="30" y="314" font-family="Arial, sans-serif" font-size="11" fill="#333333">0 V</text>
<line x1="65" y1="60" x2="740" y2="60" stroke="#dddddd" stroke-width="1" />
<line x1="65" y1="110" x2="740" y2="110" stroke="#dddddd" stroke-width="1" />
<line x1="65" y1="260" x2="740" y2="260" stroke="#dddddd" stroke-width="1" />
<line x1="65" y1="310" x2="740" y2="310" stroke="#dddddd" stroke-width="1" />
<polyline points="70,310 200,310 200,110 340,110 340,310 480,310 480,110 560,110 560,310 740,310" fill="none" stroke="#c0392b" stroke-width="3" />
<polyline points="70,60 200,60 200,260 340,260 340,60 480,60 480,260 560,260 560,60 740,60" fill="none" stroke="#2e6db4" stroke-width="3" />
<text x="660" y="300" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">CAN_H</text>
<text x="660" y="80" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e6db4">CAN_L</text>
<rect x="70" y="335" width="130" height="22" fill="#e6f4e6" stroke="#333333" />
<text x="135" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recessive (1)</text>
<rect x="200" y="335" width="140" height="22" fill="#fdecea" stroke="#333333" />
<text x="270" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dominant (0)</text>
<rect x="340" y="335" width="140" height="22" fill="#e6f4e6" stroke="#333333" />
<text x="410" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recessive (1)</text>
<rect x="480" y="335" width="80" height="22" fill="#fdecea" stroke="#333333" />
<text x="520" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dominant (0)</text>
<rect x="560" y="335" width="180" height="22" fill="#e6f4e6" stroke="#333333" />
<text x="650" y="351" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recessive (1)</text>
<text x="400" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Typical levels with a 5 V supply. Exact values depend on the transceiver datasheet.</text>
</svg>

**Distributed termination.** Each node contains its own termination resistors: $R_{TH}$ from CAN_H to ground and $R_{TL}$ from CAN_L to the supply. Because every node adds to the termination, the total line termination is the parallel combination:

$$R_{T,line}=\left(\sum_i\frac{1}{R_{T,i}}\right)^{-1}$$

**Example**

A network has one master node with 500 Ω termination resistors and 19 other nodes with 4.7 kΩ each (illustrative values):

$$\frac{1}{R_{T,line}}=\frac{1}{500}+\frac{19}{4700}=0.0020+0.0040\approx0.0060\ \text{S}$$



$$R_{T,line}\approx165\ \Omega$$

The designer checks that the total termination per wire remains within the range that the transceiver datasheet permits, because adding or removing nodes changes it. This is why LS-FT networks specify per-node resistor values and node-count limits rather than two fixed end terminators. [Inference: the exact allowed range of total termination is device-specific.]

**Other characteristics:**

| Property | Typical value or behaviour |
| --- | --- |
| Bit rate | Up to 125 kbit/s (33.3 kbit/s and 83.3 kbit/s are common) |
| Topology | Bus, star, or mixed, with relaxed stub rules |
| Cable | Twisted pair, often unshielded; wiring need not be impedance matched |
| Edge rates | Deliberately slow (slew-rate limited), which reduces emissions and makes termination non-critical |
| Single-fault tolerance | Continues operating through defined wiring faults |
| Wake-up | Dominant bus activity wakes sleeping nodes; the transceiver supports a low-current sleep state |

#### Fault Tolerance Mechanism

The transceiver continuously monitors the voltage on each wire. When it detects a fault, it switches the faulty wire out of the signal path and decodes the message from the remaining wire alone (single-wire mode). When the fault disappears, it returns to differential mode after a filter time.

| Fault | Typical outcome |
| --- | --- |
| CAN_H open or CAN_L open | Communication continues on the intact wire (nodes on the interrupted portion may be affected depending on the location) |
| CAN_H short to ground | Single-wire operation on CAN_L |
| CAN_L short to ground | Single-wire operation on CAN_H |
| CAN_H short to supply or battery | Single-wire operation on CAN_L |
| CAN_L short to supply or battery | Single-wire operation on CAN_H |
| CAN_H shorted to CAN_L | Supported by many LS-FT transceivers, with reduced capability |
| Loss of a node's ground or battery connection | Node may drop off, but the rest of the network continues |

Coverage varies by transceiver, so consult the datasheet and the OEM's fault-handling specification [Inference].

```mermaid
stateDiagram-v2
    [*] --> Differential
    Differential --> SingleWireH: CAN_L fault detected
    Differential --> SingleWireL: CAN_H fault detected
    SingleWireH --> Differential: Fault cleared after filter time
    SingleWireL --> Differential: Fault cleared after filter time
    Differential --> Sleep: Sleep command
    SingleWireH --> Sleep: Sleep command
    SingleWireL --> Sleep: Sleep command
    Sleep --> Differential: Bus wake-up
```

**Trade-offs of single-wire mode.** With one wire carrying the signal and the other absent, the common-mode rejection that made the differential receiver robust is lost. Noise immunity falls and emissions rise, so the system continues to function but with a smaller margin. Most transceivers expose an error output (an ERR pin or status register) so the application can log the fault and alert service personnel. The fault should be repaired rather than ignored, since a second fault can then disable the network.

### Other CAN Physical Layers

| Layer | Standard | Key characteristics |
| --- | --- | --- |
| Single-wire CAN | SAE J2411 | One signal wire referenced to chassis; about 33.3 kbit/s normally, with a higher-voltage, higher-speed mode (about 83.3 kbit/s) used for diagnostics and ECU programming; no differential noise rejection, so limited to short, low-noise installations |
| Truck-trailer | ISO 11992-1 | Fault-tolerant physical layer for 12 V and 24 V vehicle electrical systems, 125 kbit/s, designed for the harsh tractor-trailer interface |
| DeviceNet | ODVA specification | Uses the ISO 11898-2 signalling with trunk-and-drop topology, a 24 V power pair in the same cable, standardized thick and thin cable, 125/250/500 kbit/s, and fixed length limits per rate |
| CANopen | CiA 301, CiA 303-1 | Specifies recommended cables, connectors, and bit-rate versus length tables on top of ISO 11898-2 |
| CAN SIC | CiA 601-4 | HS CAN with signal-improvement capability for CAN FD data rates |

### Comparison and Selection

| Aspect | HS (ISO 11898-2) | LS fault-tolerant (ISO 11898-3) | Single-wire (SAE J2411) |
| --- | --- | --- | --- |
| Maximum bit rate | 1 Mbit/s (classical); higher with CAN FD | 125 kbit/s | about 33.3 kbit/s (83.3 kbit/s mode) |
| Signal wires | 2 (differential) | 2 (differential, with single-wire fallback) | 1 plus return |
| Termination | Two 120 Ω at the ends | Distributed, per node | Per specification |
| Topology | Linear with short stubs | Bus, star, or mixed | Bus or star |
| Wiring fault tolerance | None | Single fault | None |
| Noise immunity | High (differential) | High, lower in single-wire mode | Lower |
| Emissions | Controlled by slew-rate and termination | Low (slow edges) | Moderate |
| Typical domain | Powertrain, chassis, industrial, machines | Vehicle body and comfort | Some legacy vehicle networks |
| CAN FD support | Yes | No | No |

```mermaid
flowchart TD
    A["Select CAN physical layer"] --> B{"Bit rate above 125 kbit/s, or CAN FD needed?"}
    B -- "Yes" --> C["High-speed ISO 11898-2"]
    B -- "No" --> D{"Must survive a single wiring fault?"}
    D -- "Yes" --> E{"Irregular topology or star wiring?"}
    E -- "Yes" --> F["Low-speed fault-tolerant ISO 11898-3"]
    E -- "No" --> G["Consider HS with redundant bus or LS-FT"]
    D -- "No" --> H{"Need low emissions and relaxed wiring?"}
    H -- "Yes" --> F
    H -- "No" --> C
    C --> I{"Data-phase above 2 Mbit/s or long stubs?"}
    I -- "Yes" --> J["Use CAN FD or SIC transceivers, check loop delay and stubs"]
    I -- "No" --> K["Standard HS transceiver, two terminators, short stubs"]
```

### Measurement and Troubleshooting

#### Basic Electrical Checks (HS CAN)

| Check | Expected result | Diagnosis if different |
| --- | --- | --- |
| Resistance between CAN_H and CAN_L, bus unpowered | about 60 Ω | About 120 Ω: one terminator missing or a broken trunk; much lower than 60 Ω: extra terminator or short; open circuit: both terminators absent |
| Recessive voltage, CAN_H and CAN_L to ground, bus idle | about 2.5 V each | One wire at 0 V or at supply: short to ground or supply |
| Dominant voltage during traffic | CAN_H about 3.5 V, CAN_L about 1.5 V | Compressed levels: overloaded bus, extra terminators, weak driver |
| Differential voltage, dominant | about 2 V | Below about 1.5 V: excess loading or faulty transceiver |
| CAN_H and CAN_L mirror each other | Symmetric about 2.5 V | Asymmetry indicates a damaged wire, ground offset, or a faulty node |

Measure resistance only with the power off and all nodes in a known state, because transceiver and supply circuits can influence the reading.

#### Oscilloscope Observations

| Observation | Likely cause |
| --- | --- |
| Ringing or overshoot after edges | Long stubs, missing or mismatched termination, high-capacitance components |
| Rounded edges at high rate | Excess capacitance (cable, protection devices, filters) |
| Dominant level collapsing on some frames | One weak or failing node, or marginal supply |
| Noise bursts synchronized to machinery | EMI from drives or relays, poor shielding, or grounding problems |
| Constant dominant | Stuck transceiver, shorted bus, or controller holding TXD |

#### Common Faults

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Many error frames at high rate only | Propagation delay, reflections, or sample-point mismatch | Lower the rate, shorten stubs, review bit timing |
| Network unreliable when a particular node is connected | Faulty node or extra termination inside that node | Isolate the node and measure its input resistance |
| Network fails after a harness repair | Swapped CAN_H and CAN_L, or a broken twist | Verify wiring and polarity |
| LS-FT network works but with higher error rate | One wire in a fault state and single-wire mode active | Read the transceiver error flag, inspect harness |
| Random bus-off | Ground offset beyond common-mode range, noise, or EMC | Check bonding, shield grounding, and choke or isolation |
| CAN FD errors only in the data phase | Loop delay, ringing, or a transceiver not rated for the data rate | Check TDC configuration and use SIC or FD-rated transceivers |

### Design Checklist

1. Choose the physical layer from bit rate, availability, and topology requirements.
2. For HS CAN, use a linear bus with two terminators, short stubs, and verified cable impedance.
3. Calculate the maximum length from the actual bit timing, including transceiver and isolation delays, and add margin.
4. Select transceivers matching the data rate (classical, CAN FD capable, SIC) and the required low-power or wake-up features.
5. Define the grounding and shielding concept, and include common-mode choking and transient protection suitable for the data rate.
6. For LS-FT networks, calculate total termination resistance for the installed node count and keep it within the datasheet range.
7. Plan fault reporting. Expose transceiver error flags to the application so that degraded modes are logged.
8. Provide a way to measure the bus: test points, a documented 60 Ω check, and a recorded baseline waveform.

### Common Pitfalls

- Placing terminators at node locations in the middle of the bus instead of at the physical ends of the trunk.
- Adding a node with built-in termination without removing a separate terminator.
- Treating the recommended bit-rate versus length table as exact, when stubs, nodes, and delay budgets change it.
- Using a standard transceiver at CAN FD data rates without checking its loop delay and symmetry specifications.
- Ignoring the lost noise margin in single-wire mode, and so never repairing the original wiring fault.
- Mixing HS and LS-FT transceivers on one bus. They are electrically incompatible and need a gateway between the networks.
- Omitting a common-mode path (ground reference or bonding) in installations with distant nodes.

**Conclusion**

The CAN physical layer is a family rather than a single specification. High-speed CAN (ISO 11898-2) uses a terminated differential bus with a wide common-mode range and supports 1 Mbit/s and beyond with CAN FD, but it has no tolerance to wiring faults and demands disciplined topology. Low-speed fault-tolerant CAN (ISO 11898-3) uses distributed termination, slow edges, and single-wire fallback to keep body and comfort networks running through a harness fault. Other variants cover single-wire, truck-trailer, and industrial profiles. In every case the central design relationship is the same: the arbitration round trip must fit within the bit time up to the sample point, so bit rate, length, stubs, and transceiver delay must be engineered together. Voltage levels, timing limits, and edition-specific details here are typical values, so check the current standard and transceiver datasheet for any real design.

**Related Topics**

- CAN bit timing: time quanta, segment lengths, and sample-point tuning
- CAN FD transmitter delay compensation and data-phase timing
- CAN SIC transceivers and ringing suppression (CiA 601-4)
- CAN transceiver selection: low-power modes and selective wake-up
- CAN bus cabling, connectors, and shield grounding practice (CiA 303-1)
- Galvanic isolation for CAN in industrial equipment
- EMC testing and filtering for CAN networks
- DeviceNet physical layer and power distribution
- SAE J1939 and ISO 11992 physical interfaces
- CAN bus troubleshooting with oscilloscopes and protocol analyzers
- Bus load, latency, and schedulability analysis for CAN
- CAN gateways and bridging between HS and LS-FT networks