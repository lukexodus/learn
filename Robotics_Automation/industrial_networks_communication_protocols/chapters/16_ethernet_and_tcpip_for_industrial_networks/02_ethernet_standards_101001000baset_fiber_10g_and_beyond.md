## Ethernet Standards (10/100/1000BASE-T, Fiber, 10G and Beyond)


### Overview

Ethernet is specified by the IEEE 802.3 working group as a family of physical layer (PHY) and MAC amendments that share one frame format but differ in data rate, medium, encoding, reach, and power options. For industrial networks, the choice of Ethernet standard determines cable type, maximum segment length, noise immunity, electrical isolation, hazardous-area suitability, backbone capacity, and migration path. The same frame (destination MAC, source MAC, optional 802.1Q tag, EtherType, payload, FCS) is carried on every variant, so industrial protocols such as PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, and OPC UA run unchanged across speeds.

A naming convention encodes the main parameters, for example **1000BASE-T**: `1000` is the rate in Mbit/s, `BASE` means baseband signaling, and the suffix identifies the medium (`T` = twisted pair, `S`/`L` = short/long wavelength fiber, `C` = twinax copper, `K` = backplane, `R` = 64b/66b-encoded serial LAN PHY, `X` = 8b/10b or 4B/5B block coding, `1` in `T1` = single pair).

**Key Points**

- Copper twisted-pair Ethernet (10/100/1000BASE-T) reaches 100 m per channel; multi-gigabit copper (2.5/5/10GBASE-T) reaches 100 m on suitable cable categories.
- Fiber variants cover distances from tens of meters (multimode) to tens of kilometers (single-mode), and provide galvanic isolation and immunity to electromagnetic interference.
- Modern switched full-duplex links do not use CSMA/CD; it remains in the standard for legacy half-duplex operation.
- Industrial backbones commonly use 1 Gbit/s and 10 Gbit/s links, while device ports remain mostly 10/100 Mbit/s or 1 Gbit/s.
- Figures in this document (reach, cable category, latency) are specification-level or typical; verify against the current IEEE 802.3 edition, TIA/ISO cabling standards, and product datasheets.

### Standards Landscape

| Standard | Amendment | Rate | Medium | Typical reach |
| --- | --- | --- | --- | --- |
| 10BASE-T | 802.3i | 10 Mbit/s | 2 pairs, Cat 3 or better | 100 m |
| 100BASE-TX | 802.3u | 100 Mbit/s | 2 pairs, Cat 5 or better | 100 m |
| 100BASE-FX | 802.3u | 100 Mbit/s | Multimode fiber, 1310 nm | About 2 km (full duplex) |
| 100BASE-LX10 | 802.3ah | 100 Mbit/s | Single-mode fiber | About 10 km |
| 1000BASE-T | 802.3ab | 1 Gbit/s | 4 pairs, Cat 5e or better | 100 m |
| 1000BASE-SX | 802.3z | 1 Gbit/s | Multimode fiber, 850 nm | About 220 to 550 m (fiber grade dependent) |
| 1000BASE-LX | 802.3z | 1 Gbit/s | Single-mode or multimode, 1310 nm | About 5 km (SMF), 550 m (MMF) |
| 1000BASE-LX10 | 802.3ah | 1 Gbit/s | Single-mode fiber | About 10 km |
| 1000BASE-CX | 802.3z | 1 Gbit/s | Shielded twinax | About 25 m (rarely used) |
| 2.5GBASE-T / 5GBASE-T | 802.3bz | 2.5 / 5 Gbit/s | 4 pairs, Cat 5e / Cat 6 | 100 m |
| 10GBASE-T | 802.3an | 10 Gbit/s | 4 pairs, Cat 6A (Cat 6 shorter) | 100 m (Cat 6A) |
| 10GBASE-SR | 802.3ae | 10 Gbit/s | Multimode fiber, 850 nm | About 300 to 400 m (OM3/OM4) |
| 10GBASE-LR | 802.3ae | 10 Gbit/s | Single-mode fiber, 1310 nm | 10 km |
| 10GBASE-ER | 802.3ae | 10 Gbit/s | Single-mode fiber, 1550 nm | 40 km |
| 10GBASE-CR (SFP+ DAC) | 802.3ae / SFF | 10 Gbit/s | Twinax copper cable | About 3 to 7 m |
| 25GBASE-SR / 25GBASE-T | 802.3by / 802.3bq | 25 Gbit/s | MMF / Cat 8 | About 70 to 100 m (MMF), 30 m (Cat 8) |
| 40GBASE-SR4 / LR4 | 802.3ba | 40 Gbit/s | MMF (4 lanes) / SMF | About 100 to 150 m / 10 km |
| 100GBASE-SR4 / LR4 | 802.3bm / 802.3ba | 100 Gbit/s | MMF / SMF | About 70 to 100 m / 10 km |
| 200G / 400GBASE | 802.3bs | 200 / 400 Gbit/s | MMF / SMF | Data-center and carrier scale |
| 800GBASE | 802.3df | 800 Gbit/s | MMF / SMF | Data-center scale [Unverified: confirm current edition and supported PMDs] |

[Inference: reach values depend on fiber grade, connector loss, and transceiver class; always check the optical power budget of the actual transceivers.]

### Layered Model of an Ethernet PHY

```mermaid
flowchart TD
    MAC["MAC (frame, FCS, flow control)"] --> RS["Reconciliation Sublayer"]
    RS --> MII["MII / RMII / GMII / RGMII / SGMII / XGMII"]
    MII --> PCS["PCS (encoding: 4B5B, 8B10B, 64B66B)"]
    PCS --> PMA["PMA (serialization, clock recovery)"]
    PMA --> PMD["PMD (line driver / optics)"]
    PMD --> MDI["MDI (connector) and Medium"]
    PCS -. "Auto-negotiation (copper) " .-> PMA
```

- **MAC**: frame assembly and FCS.
- **MII family**: the interface between MAC and PHY; MII (4-bit, 25 MHz for 100 Mbit/s), RMII (2-bit, 50 MHz, common in microcontrollers), GMII/RGMII (gigabit, 8-bit or reduced 4-bit double data rate), SGMII (serial gigabit), XGMII and its derivatives (10 Gbit/s).
- **PCS**: line encoding and block synchronization.
- **PMA**: serializer/deserializer and clock recovery.
- **PMD**: the electrical or optical driver and receiver.

### 10BASE-T

- Manchester line coding, 10 Mbaud, signal transitions in every bit period.
- Two pairs, one transmit and one receive; hubs (repeaters) with half-duplex CSMA/CD in the original form, full duplex with switches.
- Link integrity is signaled by **Normal Link Pulses (NLP)** sent during idle periods.
- Largely legacy, but relevant because 10 Mbit/s remains present in some older field devices and as the rate of Single Pair Ethernet variants.

### 100BASE-TX (Fast Ethernet)

- **4B/5B block coding**: each 4-bit nibble is mapped to a 5-bit code group to guarantee transitions, giving a 125 Mbaud line rate for 100 Mbit/s of data.
- **MLT-3** (three-level) signaling on copper reduces the fundamental frequency to about 31.25 MHz.
- Uses pairs 1-2 (transmit) and 3-6 (receive) of an RJ45 connector in the standard wiring.
- Scrambling reduces electromagnetic emissions.
- **Industrial relevance**: the dominant rate for PLCs, drives, I/O modules, and I/O-level PROFINET, EtherNet/IP, and EtherCAT devices, which all commonly use 100 Mbit/s full duplex.

$$R_{\text{line}} = R_{\text{data}} \cdot \frac{5}{4} = 100 \cdot 1.25 = 125\ \text{Mbaud}$$

**100BASE-FX**

- Multimode fiber at 1310 nm with 4B/5B and NRZI coding, typically using SC or LC connectors (LC most common today).
- Half-duplex reach is limited to about 412 m by collision-domain rules, full duplex to about 2 km.
- Commonly used for electrically hostile or long-distance links between industrial switches and in EMI-intensive environments.

### 1000BASE-T (Gigabit over Copper)

- Uses **all four pairs** simultaneously and in both directions (bidirectional hybrid with echo cancellation).
- **PAM-5** signaling (five amplitude levels) at 125 Mbaud per pair, with 2 bits per symbol carrying data and the remainder used for forward error correction (trellis coding, 4D-PAM5).
- Full duplex is standard; half-duplex with carrier extension and frame bursting is defined but essentially unused.
- Requires Cat 5e or better cabling; auto-negotiation is mandatory, and **Auto MDI/MDI-X** is effectively universal.
- **Master/slave timing** role negotiation is part of auto-negotiation so that one end sources the clock.

$$R_{\text{data}} = 4\ \text{pairs} \times 125\ \text{Mbaud} \times 2\ \text{bit/symbol} = 1000\ \text{Mbit/s}$$

**Fiber gigabit (1000BASE-X)**

- Uses **8B/10B** encoding at 1.25 Gbaud.
- **1000BASE-SX**: 850 nm multimode, reach about 220 m on 62.5/125 µm OM1 and about 550 m on 50/125 µm OM2 or better.
- **1000BASE-LX**: 1310 nm, single-mode to about 5 km (LX10 to 10 km).
- Typically deployed using SFP (Small Form-factor Pluggable) transceivers, which allow the same switch to serve multimode, single-mode, or copper SFP modules.

### Multi-Gigabit Copper (2.5G, 5G, 10GBASE-T)

- **2.5GBASE-T and 5GBASE-T (802.3bz)** re-use installed Cat 5e or Cat 6 cabling, allowing gigabit-plus rates for Wi-Fi access points, cameras, and compact industrial PCs without recabling.
- **10GBASE-T (802.3an)** uses PAM-16 with LDPC forward error correction; 100 m requires Cat 6A (or better), while Cat 6 reaches roughly 55 m depending on alien crosstalk [Inference: exact limits depend on cable quality and installation].
- Power consumption and latency of 10GBASE-T PHYs are higher than those of fiber or DAC links, because of the complex DSP and FEC.
- **Industrial relevance**: growing in machine vision, edge servers, and aggregated uplinks; industrial-grade switches with 2.5G/10G copper ports are available but less common than SFP+ ports.

### Fiber Optic Ethernet

**Fiber types**

| Type | Core/cladding | Wavelength | Typical use |
| --- | --- | --- | --- |
| Multimode OM1 | 62.5/125 µm | 850 / 1300 nm | Legacy, short links |
| Multimode OM2 | 50/125 µm | 850 / 1300 nm | Legacy building cabling |
| Multimode OM3 | 50/125 µm, laser-optimized | 850 nm | 10G up to about 300 m |
| Multimode OM4 | 50/125 µm, laser-optimized | 850 nm | 10G up to about 400 m |
| Multimode OM5 | 50/125 µm, wideband | 850 to 953 nm | Short-wavelength multiplexing (data center) |
| Single-mode OS1 / OS2 | About 9/125 µm | 1310 / 1550 nm | Long-distance and backbone |

**Transceiver form factors**

| Form factor | Rates | Notes |
| --- | --- | --- |
| SFP | Up to 1 Gbit/s (also 100 Mbit/s with compatible modules) | Most common in industrial switches |
| SFP+ | 10 Gbit/s | Same size as SFP |
| SFP28 | 25 Gbit/s | Same size |
| QSFP+ / QSFP28 | 40 / 100 Gbit/s | Four lanes |
| QSFP-DD / OSFP | 200 to 800 Gbit/s | Eight lanes, data-center focus |

Industrial-grade transceivers are specified for extended temperature ranges (for example −40 °C to +85 °C), which commercial modules may not support [Inference: verify per product].

**Optical power budget**

$$P_{\text{margin}} = P_{\text{Tx}} - P_{\text{Rx,sens}} - \left( \alpha_{\text{fiber}} \cdot L + N_{\text{conn}} \cdot \alpha_{\text{conn}} + N_{\text{splice}} \cdot \alpha_{\text{splice}} \right)$$

where $P_{\text{Tx}}$ is the minimum transmit power (dBm), $P_{\text{Rx,sens}}$ is the receiver sensitivity (dBm), $\alpha_{\text{fiber}}$ is the attenuation per km (dB/km), $L$ is the length, and $\alpha_{\text{conn}}$ and $\alpha_{\text{splice}}$ are per-connector and per-splice losses. A margin of about 3 dB or more is common practice for aging and repair allowance.

**Example: power budget for a 10GBASE-LR link over single-mode fiber**

```plaintext
Given (illustrative datasheet values):
  Tx minimum power          : -8.2 dBm
  Rx sensitivity            : -14.4 dBm
  Fiber attenuation (1310nm): 0.4 dB/km, length 8 km  -> 3.2 dB
  Connectors                : 4 x 0.5 dB              -> 2.0 dB
  Splices                   : 2 x 0.1 dB              -> 0.2 dB

Channel loss  = 3.2 + 2.0 + 0.2 = 5.4 dB
Available     = -8.2 - (-14.4) = 6.2 dB
Margin        = 6.2 - 5.4 = 0.8 dB   -> below a 3 dB design margin: re-design
                                        (fewer connectors, lower-loss components, or higher-power optics)
```

The values are illustrative and must be replaced with the real transceiver and cable data.

**Fiber advantages and considerations in industrial settings**

- Galvanic isolation eliminates ground loops and prevents lightning and surge coupling between buildings.
- Immune to electromagnetic interference from drives, welders, and high-voltage equipment.
- Requires care with connector cleanliness, bend radius, and mechanical protection; contaminated end faces are a leading cause of link faults.
- Single-mode transceivers can be damaged or cause link issues with excessive receive power on short runs; attenuators may be required.
- Laser safety: transceivers are typically Class 1 (IEC 60825-1), but do not look into open connectors or fibers.

### 10 Gigabit and Beyond

- **10GBASE-R family** uses 64B/66B encoding at 10.3125 Gbaud; the 66-bit block has a 2-bit sync header and 64 payload bits, giving an overhead of about 3%.

$$R_{\text{line}} = 10 \cdot \frac{66}{64} = 10.3125\ \text{Gbaud}$$

- **25G/40G/100G** use multiple lanes (for example 4 × 25.78125 Gbaud for 100GBASE-SR4/LR4), with RS-FEC (Reed-Solomon forward error correction) in many variants.
- **200G/400G/800G** use PAM-4 signaling and stronger FEC; they are primarily deployed in data centers and carrier networks.
- **Direct Attach Copper (DAC)** and **Active Optical Cables (AOC)** provide low-cost short-range links within cabinets and racks.
- **Breakout cables** split a higher-rate port (for example 40G) into several lower-rate ports (for example 4 × 10G).

**Relevance to industrial networks**

- Aggregation and core layers of plant networks, high-performance edge compute, historian and MES servers, and video or vision systems may use 10G and above.
- Field-level and cell-level devices rarely need more than 1 Gbit/s; oversizing the device-level speed raises cost and power without benefit [Inference].
- Most industrial TSN and real-time profiles are specified for 100 Mbit/s and 1 Gbit/s; behavior on faster links depends on silicon and stack support.

### Auto-Negotiation and Link Establishment

- **Copper (clause 28 / 40)**: link partners exchange Fast Link Pulses (FLP) encoding their capabilities (speed, duplex, flow control, master/slave preference), and select the highest common mode.
- **Fiber 1000BASE-X (clause 37)**: auto-negotiation exchanges duplex and pause capabilities only, since speed is fixed by the optics.
- **Fiber 100BASE-FX and 10G optics** generally use fixed configuration; no auto-negotiation for speed.
- **Mismatch hazards**: forcing speed or duplex on one side only makes the other side fall back to half duplex in some legacy cases, causing late collisions and CRC errors (duplex mismatch). For gigabit copper, forcing is discouraged because the master/slave role is resolved by auto-negotiation.
- **Industrial practice**: many PROFINET and EtherNet/IP devices require or recommend specific settings (for example, fixed 100 Mbit/s full duplex for some IRT or ring-redundancy ports); follow vendor guidance.

### Cabling and Connectors

| Category | Bandwidth | Supported rates (100 m) | Notes |
| --- | --- | --- | --- |
| Cat 5 | 100 MHz | 10/100 Mbit/s | Legacy |
| Cat 5e | 100 MHz | Up to 1 Gbit/s, 2.5G | Minimum for new installations |
| Cat 6 | 250 MHz | Up to 1 Gbit/s, 5G, 10G (short) | 10G limited to about 55 m |
| Cat 6A | 500 MHz | 10 Gbit/s | Common for new industrial backbones |
| Cat 7 / 7A | 600 / 1000 MHz | 10 Gbit/s | Uses non-RJ45 connectors in some regions |
| Cat 8 | 2000 MHz | 25/40 Gbit/s (30 m) | Data-center use |

- **Industrial connectors**: M12 D-coded (100 Mbit/s, 4 pins) and M12 X-coded (up to 10 Gbit/s, 8 pins), RJ45 in IP20 cabinets, and push-pull variants with IP65/IP67 sealing for field installation.
- **Shielding**: industrial cables commonly use S/FTP or SF/UTP construction with 360° shield termination; shielding strategy (single-ended versus both ends) follows the installation standard (for example ISO/IEC 11801 and IEC 61918, ANSI/TIA-1005 for industrial premises).
- **Cable flexing**: drag-chain and robot applications need cable rated for continuous flexing; standard solid-conductor cables fail under repeated movement.
- **Polarity and crossover**: Auto MDI/MDI-X makes crossover cables unnecessary on modern devices.

### Timing, Latency, and Throughput

**Serialization delay** (time to transmit a frame of $L$ bytes at rate $R$):

$$T_{\text{ser}} = \frac{8 \cdot L}{R}$$

| Frame size (bytes on wire) | 10 Mbit/s | 100 Mbit/s | 1 Gbit/s | 10 Gbit/s |
| --- | --- | --- | --- | --- |
| 84 (minimum incl. preamble, IFG) | 67.2 µs | 6.72 µs | 0.672 µs | 0.0672 µs |
| 1538 (maximum incl. preamble, IFG) | 1230 µs | 123 µs | 12.3 µs | 1.23 µs |

**Throughput efficiency**: the maximum payload throughput for full-size frames is about 97.5% of the line rate, and lower for small frames because of the fixed 38-byte overhead per frame.

$$\text{Max frames/s (minimum size)} = \frac{R}{8 \cdot 84} \quad \Rightarrow \quad 148{,}810\ \text{fps at 100 Mbit/s}$$

**Latency contributors per hop**: PHY latency (encoding, FEC, and DSP, from sub-microsecond for fiber to a few microseconds for 10GBASE-T [Inference: device-dependent]), switching latency (store-and-forward versus cut-through), queuing delay, and propagation delay.

**Propagation delay**: about 5 ns/m in copper and about 5 ns/m in fiber (velocity factor around 0.65 to 0.7) [Inference: typical values].

### Power and Energy Features

- **Power over Ethernet (PoE)**: IEEE 802.3af (up to about 15.4 W at the PSE), 802.3at (PoE+, about 30 W), and 802.3bt (Type 3 about 60 W, Type 4 about 90 W). Used for IP cameras, access points, and some compact industrial devices; availability over four pairs depends on the PHY.
- **Energy-Efficient Ethernet (EEE, 802.3az)**: Low Power Idle mode reduces power during idle periods; it can introduce wake-up latency that is undesirable in deterministic real-time networks, so it is commonly disabled on industrial real-time ports [Inference: verify per vendor guidance].
- **Single Pair PoDL** (802.3bu) provides power over one pair for the T1 family.

### Industrial Variants and Related Standards

| Variant | Standard | Note |
| --- | --- | --- |
| Single Pair Ethernet 10BASE-T1L / T1S | IEEE 802.3cg | Field-level, long reach or multidrop |
| 100BASE-T1 / 1000BASE-T1 | IEEE 802.3bw / bp | Short reach, single pair, automotive origin |
| Industrial Ethernet real-time | IEC 61784-2 | CP profiles for PROFINET, EtherNet/IP, EtherCAT, POWERLINK, and others |
| Time-Sensitive Networking | IEEE 802.1 TSN | Deterministic services over standard Ethernet |
| Ring redundancy | IEC 62439 (MRP, HSR, PRP) | Fast recovery on Ethernet rings |

### Example

**Example: Selecting links for a plant network**

Requirements:

```plaintext
- 60 I/O and drive nodes at cell level (100 Mbit/s devices)
- 6 cell switches in a production hall, uplinks to a hall distribution switch
- Hall distribution switch to control-room core: 450 m, through an EMI-heavy area
- Vision servers with 4 cameras each need about 2 Gbit/s sustained
- Some devices on robot arms with continuous flexing
```

Proposed design:

```plaintext
Device level   : 100BASE-TX over M12 D-coded, S/FTP flex cable for robots
Cell uplinks   : 1000BASE-T or 1000BASE-SX (SFP) from cell switches to hall switch
Hall to core   : 10GBASE-LR or 10GBASE-SR on OM4 (450 m exceeds the OM4 10GBASE-SR reach
                 of about 400 m), so single-mode 10GBASE-LR is chosen; fiber provides isolation
Vision servers : 10GBASE-T (short cabinet runs, Cat 6A) or SFP+ DAC
Redundancy     : ring topology with MRP (or RSTP) between the hall switches
```

Oversubscription check for one hall switch:

$$\text{Oversubscription} = \frac{\sum R_{\text{access}}}{R_{\text{uplink}}} = \frac{6 \times 1\ \text{Gbit/s}}{10\ \text{Gbit/s}} = 0.6 \ (\text{non-blocking in aggregate})$$

**Output**

```plaintext
Verification summary (illustrative)
  Device links        : 100 Mbit/s full duplex, 100 m max                     -> PASS
  Hall to core        : 450 m single-mode, optical margin > 3 dB after budget -> verify with real optics
  Aggregate uplink    : 6 Gbit/s potential vs 10 Gbit/s uplink                -> PASS
  EMI exposure        : fiber backbone, shielded copper in cells              -> PASS
```

### Configuration and Diagnostics Example

The following sketch reads link status and counters of an interface on a Linux-based industrial gateway using standard tools.

```plaintext
$ ethtool eth0
Settings for eth0:
    Supported link modes:   10baseT/Full 100baseT/Full 1000baseT/Full
    Speed: 1000Mb/s
    Duplex: Full
    Auto-negotiation: on
    Link detected: yes

$ ethtool -S eth0 | grep -E "crc|collision|rx_errors"
    rx_crc_errors: 0
    collisions: 0
    rx_errors: 0

$ ethtool -m eth1          # SFP module diagnostics (DOM)
    Laser output power      : 0.5 mW / -3.0 dBm
    Receiver signal power   : 0.2 mW / -7.0 dBm
    Module temperature      : 41.2 degrees C
```

Digital Optical Monitoring (DOM/DDM) in SFP modules exposes transmit and receive power, temperature, and supply voltage, which allows trending of degrading optical links before failure; support depends on the module and switch.

**Typical diagnostic counters**

| Indicator | Interpretation |
| --- | --- |
| CRC / FCS errors rising | Cable, connector, EMC, or duplex problems |
| Link flaps | Loose connector, failing transceiver, or negotiation instability |
| Receive power near sensitivity limit | Dirty connector, excessive loss, or aging optics |
| Speed lower than expected | Cable category, pair damage, or forced negotiation mismatch |
| Symbol or alignment errors | Physical layer degradation |

### Design Guidelines

- Use **Cat 5e minimum, Cat 6A preferred** for new copper backbones; install to the highest category justified by lifetime and cost.
- Use **fiber** for links between buildings, across EMI-heavy zones, and for distances above 100 m; prefer single-mode for new backbones because it supports any future rate.
- Match the **transceiver type and wavelength** at both ends; check connector type (LC, SC) and polarity.
- Verify **optical power budgets** and keep at least 3 dB margin; clean connectors before insertion.
- Keep **device-level ports at 100 Mbit/s or 1 Gbit/s** unless the application needs more; use higher speeds for aggregation.
- Follow vendor guidance on **auto-negotiation versus fixed settings**, and keep both ends consistent.
- Disable **Energy-Efficient Ethernet** on real-time ports unless validated.
- Specify **industrial-grade switches and transceivers** (temperature, vibration, conformal coating) for harsh environments.
- Plan **ring redundancy** and oversubscription ratios for uplinks; reserve 20% capacity for expansion.
- Document **cable lengths, test results** (certification reports), and fiber loss measurements at commissioning.
- Use **DOM/DDM** and link counters for predictive maintenance.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Exceeding 100 m copper channel length | Errors, link drops, reduced speed | Count patch cords, use fiber or an intermediate switch |
| Using Cat 5 or damaged cable for gigabit | Fallback to 100 Mbit/s or errors | Test and certify cabling |
| Mismatched fiber type (MMF/SMF) | No link or high loss | Match fiber and transceiver types |
| Dirty fiber connectors | Intermittent errors | Inspect and clean end faces |
| Excess optical power on short single-mode runs | Receiver saturation | Use attenuators |
| Duplex mismatch | Late collisions and CRC errors | Consistent negotiation settings |
| Standard cable on moving parts | Conductor breaks | Use flex-rated cable |
| Ignoring PoE power budget on switches | Device brownouts | Sum PD loads against the switch budget |
| Assuming 10GBASE-T works on any Cat 6 at 100 m | Alien crosstalk failures | Use Cat 6A or verify with testing |

### Limitations and Caveats

- Reach, cable category requirements, and optical specifications are taken from typical IEEE 802.3 clauses and vendor data; editions and amendments evolve, and product implementations differ.
- Latency, power consumption, and PHY behavior (including EEE wake time and FEC delay) vary by silicon and firmware.
- Industrial real-time profiles and TSN features may be validated only for specific speeds; check device and switch documentation before using faster links in deterministic applications.
- Environmental ratings (temperature, vibration, IP class) and hazardous-area certifications are product-specific and independent of the Ethernet standard itself.

**Key Points (Summary)**

- IEEE 802.3 defines a family of PHYs sharing the same MAC and frame; the suffix encodes the medium and encoding.
- 100BASE-TX (4B/5B, MLT-3) and 1000BASE-T (PAM-5, four pairs) dominate copper at the device and cell level; multi-gigabit copper reuses existing cabling.
- Fiber variants (SX, LX, SR, LR and others) provide long reach, isolation, and EMI immunity, and depend on optical power budgets and clean connections.
- 10G and above use 64B/66B, multi-lane, and FEC technologies, and are mostly used for aggregation and compute in industrial networks.
- Auto-negotiation, cabling category, connector type, and industrial-grade components are as important as the nominal standard.
- Diagnostics such as CRC counters and SFP DOM enable proactive maintenance.

**Conclusion**

Choosing an Ethernet standard for an industrial network means matching data rate, medium, reach, environmental robustness, and real-time requirements to each network layer. Copper 100 Mbit/s and 1 Gbit/s links serve devices and cells, fiber and 10 Gbit/s links serve backbones and harsh or long-distance connections, and higher rates serve compute and aggregation. Verifying channel qualification, optical budgets, negotiation settings, and industrial-grade components at design and commissioning time produces reliable, maintainable networks.

**Related Topics**

- IEEE 802.3 PHY architecture and MII interfaces
- Structured cabling standards (ISO/IEC 11801, TIA-568, IEC 61918)
- Fiber optic testing and OTDR measurements
- Power over Ethernet (802.3af/at/bt) in industrial applications
- Single Pair Ethernet (10BASE-T1L, 10BASE-T1S)
- Time-Sensitive Networking and deterministic Ethernet
- Ring redundancy protocols (MRP, RSTP, HSR, PRP)
- Industrial switch selection and network topology design