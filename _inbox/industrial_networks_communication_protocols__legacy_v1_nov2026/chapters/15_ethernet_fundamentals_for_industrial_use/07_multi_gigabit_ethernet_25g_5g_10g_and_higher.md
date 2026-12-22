## Multi Gigabit Ethernet: 2.5G, 5G, 10G, and Higher


### Overview

**Multi-Gigabit Ethernet** refers to the family of IEEE 802.3 Physical Layer (PHY) specifications that operate above 1 Gb/s. The term is used in two overlapping senses:

- **Multigigabit (mGig) BASE-T:** the intermediate-speed copper PHYs `2.5GBASE-T` and `5GBASE-T` (IEEE 802.3bz-2016), designed to run over existing Cat5e and Cat6 cabling. The same silicon commonly also supports `10GBASE-T`, so an "mGig port" typically negotiates 100 Mb/s, 1G, 2.5G, 5G, or 10G.
- **High-speed Ethernet generally:** 10 Gb/s and above (10G, 25G, 40G, 50G, 100G, 200G, 400G, 800G), over copper twinax, backplane, and fiber media.

The Media Access Control (MAC) sublayer and frame format remain unchanged across all rates, so a frame can traverse a 1G, 2.5G, and 10G link without modification. Only the PHY, the line coding, the medium, and the transceiver form factor change.

In industrial networks, higher speeds are driven by:

- **Machine vision and high-resolution cameras:** many industrial cameras (GigE Vision, with 5G and 10G variants) exceed 1 Gb/s per stream.
- **Aggregation and backbones:** a ring or star of access switches carrying many 100 Mb/s and 1 Gb/s field segments needs uplinks faster than the sum of its members.
- **Wireless access points:** Wi-Fi 6 and Wi-Fi 6E access points can exceed 1 Gb/s aggregate throughput, and they often use mGig uplinks over existing Cat5e or Cat6 cabling.
- **Edge computing, historians, and digital twins:** servers collecting high-volume time-series and video data.
- **Time-Sensitive Networking (TSN) convergence:** a TSN backbone carries control, video, and IT traffic together on shared links.
- **Brownfield upgrades:** mGig allows speed increases without recabling.

Field-level control traffic (PROFINET, EtherNet/IP, EtherCAT) typically stays at 100 Mb/s because cycle-time determinism depends on latency and scheduling, not raw bandwidth. Higher speeds are mostly applied at the aggregation, backbone, and data-center edge layers.

### Standards Landscape

| Rate | Common Name | IEEE Amendment | Medium (Representative) | Reach (Representative) |
| --- | --- | --- | --- | --- |
| 2.5 Gb/s | 2.5GBASE-T | 802.3bz-2016 (Clause 126) | Cat5e or better, 4 pairs | 100 m |
| 5 Gb/s | 5GBASE-T | 802.3bz-2016 (Clause 126) | Cat6 or better (Cat5e conditionally), 4 pairs | 100 m |
| 10 Gb/s | 10GBASE-T | 802.3an-2006 (Clause 55) | Cat6A (Cat6 to about 55 m), 4 pairs | 100 m |
| 10 Gb/s | 10GBASE-SR | 802.3ae-2002 (Clause 52) | OM3/OM4 multimode, 850 nm | 300 m (OM3), 400 m (OM4) |
| 10 Gb/s | 10GBASE-LR | 802.3ae-2002 | Single-mode, 1310 nm | 10 km |
| 10 Gb/s | 10GBASE-ER | 802.3ae-2002 | Single-mode, 1550 nm | 40 km |
| 10 Gb/s | 10GBASE-CR (SFP+ DAC) | 802.3ak/802.3ap derived, SFF-8431 | Twinax copper | Up to about 7 m passive |
| 2.5 Gb/s and 5 Gb/s | 2.5GBASE-X (1000BASE-X at 2.5x) | 802.3cb-2018 | Backplane, fiber, twinax | Implementation dependent |
| 25 Gb/s | 25GBASE-SR, -CR | 802.3by-2016 | OM3/OM4, twinax | 70 m (OM3) / 100 m (OM4), 3 to 5 m twinax |
| 40 Gb/s | 40GBASE-SR4, -LR4 | 802.3ba-2010 | MMF 4 lanes, SMF | 100 to 150 m, 10 km |
| 100 Gb/s | 100GBASE-SR4, -LR4 | 802.3bm and 802.3ba | MMF 4 lanes, SMF | 100 m, 10 km |
| 400 Gb/s | 400GBASE-SR8, -DR4, -FR4 | 802.3bs-2017, 802.3cm, 802.3cu | MMF and SMF | 100 m to 2 km (varies) |
| 800 Gb/s | 800GBASE-... | 802.3df-2024 | MMF and SMF | Varies |

The table is a representative subset, since IEEE 802.3 defines many more PHYs. [Unverified] Exact clause numbers and reach figures should be confirmed against the current edition of IEEE 802.3 for any design or purchase decision.

**Key Points**

- Ethernet speed grades historically follow multiples of 10 (10, 100, 1000, 10000), but 2.5G and 5G were added specifically to reuse installed Cat5e and Cat6 cabling, and 25G, 50G, and 200G were added because they align with single-lane and four-lane SerDes rates used in data centers.
- 2.5GBASE-T and 5GBASE-T are not simply "slow 10GBASE-T." They use the same 10GBASE-T PHY architecture at proportionally lower symbol rates, which relaxes the cable requirements.
- The NBASE-T Alliance and the MGBASE-T Alliance promoted the technology before IEEE standardization, and their specifications were merged into 802.3bz.

### Multigigabit BASE-T Technology

#### The Common PHY Architecture

2.5GBASE-T, 5GBASE-T, and 10GBASE-T share one architecture:

- **Four-pair, bidirectional transmission.** As in 1000BASE-T, all four pairs carry data in both directions simultaneously, using hybrid circuits and echo cancellation.
- **PAM-16 modulation** (16-level pulse amplitude modulation), with a **DSQ128** constellation obtained by double-square-128 mapping across two consecutive PAM-16 symbols.
- **LDPC forward error correction.** A Low-Density Parity-Check code (an (2048, 1723) code in the 10GBASE-T family) corrects errors and lets the receiver operate at a low signal-to-noise ratio.
- **Tomlinson-Harashima Precoding (THP)** at the transmitter to reduce intersymbol interference.
- **Echo, NEXT, and FEXT cancellation** in the digital signal processor. Alien crosstalk (noise from adjacent cables) cannot be cancelled by the receiver, so it is controlled through cable quality and installation practice.

The rates differ only in the symbol rate on each pair.

| Variant | Symbol Rate per Pair | Occupied Bandwidth (Approximate) | Minimum Cable (Channel) |
| --- | --- | --- | --- |
| 1000BASE-T | 125 MBd | 80 MHz range | Cat5e |
| 2.5GBASE-T | 200 MBd | 100 MHz | Cat5e |
| 5GBASE-T | 400 MBd | 200 MHz | Cat6 (Cat5e with conditions) |
| 10GBASE-T | 800 MBd | 400 MHz | Cat6A (Cat6 up to about 55 m) |

The scaling is easy to verify. For the 10GBASE-T family, the bit rate is the product of the pair count, symbol rate, and the information bits per symbol after coding overhead:

$$R = N_{\text{pairs}} \times f_{\text{sym}} \times b_{\text{sym}}$$

For 10GBASE-T, 4 pairs at 800 MBd gives 3200 Msymbols/s in total, so each symbol carries on average 3.125 information bits after FEC overhead. Since 5GBASE-T halves the symbol rate to 400 MBd and 2.5GBASE-T quarters it to 200 MBd, the same per-symbol coding delivers 5 Gb/s and 2.5 Gb/s respectively:

$$R_{5G} = \frac{R_{10G}}{2} = 5\ \text{Gb/s}, \qquad R_{2.5G} = \frac{R_{10G}}{4} = 2.5\ \text{Gb/s}$$

Lower symbol rates mean lower frequency content, hence lower cable attenuation and reduced sensitivity to crosstalk. That is why 2.5GBASE-T works over Cat5e at 100 m, whereas 10GBASE-T needs Cat6A for 100 m.

#### Cabling Requirements

| Cable Category | Rated Frequency | 2.5GBASE-T | 5GBASE-T | 10GBASE-T |
| --- | --- | --- | --- | --- |
| Cat5e | 100 MHz | 100 m (typically) | Up to 100 m, subject to channel qualification | Not supported |
| Cat6 | 250 MHz | 100 m | 100 m | About 37 to 55 m, subject to alien crosstalk |
| Cat6A | 500 MHz | 100 m | 100 m | 100 m |
| Cat7 / Cat7A | 600 / 1000 MHz | 100 m | 100 m | 100 m |

The main risk for 2.5G, 5G, and 10GBASE-T on installed cable is **alien crosstalk (AXT)**, which is interference between adjacent cables in a bundle. Cat5e and Cat6 cables were not specified for alien crosstalk, so TIA TSB-5021 and ISO/IEC TR 11801-9902 provide guidance and field test procedures to qualify existing installations for 2.5G and 5G.

Practical mitigation options for installed cable that fails or is marginal:

- Unbundle or loosen cable bundles, and increase spacing between cables.
- Replace the patch cords, which often contribute the worst crosstalk, with Cat6A-rated cords.
- Move the affected port to a lower-speed mode. Automatic downshift is described below.
- Use shielded cabling (F/UTP or S/FTP), which greatly reduces alien crosstalk.
- Reduce the channel length, or shorten the bundle length.

**Key Points**

- The 100 m channel model for 2.5G/5G is identical to Gigabit: up to 90 m permanent link plus 10 m of patch cords. Industrial runs with long patch cords should be derated.
- Cat5e at 5G typically needs qualification testing and is not guaranteed, whereas 2.5G on Cat5e is the intended use case.
- A cable that passes gigabit certification may still fail multigigabit field testing, since the earlier categories had no alien crosstalk limits.

#### Auto-Negotiation and Downshift

mGig ports use IEEE 802.3 Clause 28 auto-negotiation. Auto-negotiation is the procedure in which two link partners exchange their supported speeds, duplex, and flow-control abilities using Fast Link Pulses and select the highest common operating mode. The speeds above 1 Gb/s are advertised in **Next Pages** (message and unformatted pages), because the base page has no room for them.

Typical behavior:

- Both partners advertise all supported speeds (100M, 1G, 2.5G, 5G, 10G), and the highest common speed that the cable supports wins.
- Some PHYs implement **automatic downshift**: if the link at the highest speed has poor quality (for example, because of crosstalk), the PHY retrains at the next lower supported speed. [Inference] Downshift behavior and the thresholds that trigger it are vendor-specific.
- Pre-standard "NBASE-T" and "MGBASE-T" devices may require firmware or specific settings to interoperate with 802.3bz devices, which is mostly a concern with older equipment.

Training time for BASE-T at multigigabit rates is longer than for 100BASE-TX, and it can take several seconds. [Unverified] Typical figures differ by PHY, and datasheets give the specific values.

```mermaid
flowchart TD
    A["Cable connected"] --> B["Clause 28 auto-negotiation: exchange abilities including Next Pages"]
    B --> C{"Highest common speed"}
    C -->|"10G"| D["Train 10GBASE-T PHY"]
    C -->|"5G"| E["Train 5GBASE-T PHY"]
    C -->|"2.5G"| F["Train 2.5GBASE-T PHY"]
    C -->|"1G or less"| G["Train 1000BASE-T or 100BASE-TX"]
    D --> H{"Link quality acceptable?"}
    E --> H
    F --> H
    H -->|Yes| I["Link up at negotiated speed"]
    H -->|"No, downshift supported"| J["Retry at next lower speed"]
    J --> C
    H -->|"No, no downshift"| K["Link fails or flaps"]
```

#### Power and Thermal Considerations

Higher-speed BASE-T PHYs dissipate more power because of the heavy digital signal processing.

| PHY | Typical Power per Port (Order of Magnitude) |
| --- | --- |
| 1000BASE-T | About 0.5 to 1 W |
| 2.5GBASE-T / 5GBASE-T | About 1 to 3 W |
| 10GBASE-T | About 2 to 5 W (older silicon higher) |

These are rough ranges, and current silicon is generally more efficient than first-generation parts. [Inference] The consequence for industrial products is that mGig and 10GBASE-T ports need more careful thermal design in fanless, wide-temperature enclosures, and some industrial switches limit the number of copper 10G ports for this reason. Optical and twinax 10G ports (SFP+) typically consume less power per port.

**Key Points**

- 10GBASE-T also has higher latency than other 10G media because of LDPC decoding and precoding. The BASE-T PHY adds on the order of a microsecond or more per hop, compared with a few hundred nanoseconds for SFP+ direct-attach copper or fiber. [Unverified] Exact figures differ by device.
- For latency-sensitive aggregation (for example, between TSN switches), fiber or direct-attach copper is generally preferred over 10GBASE-T.

### Power over Ethernet at Multigigabit Speeds

Wi-Fi access points and PoE cameras are common mGig endpoints, so PoE compatibility matters.

| Standard | Common Name | Maximum Power at PSE Output | Pairs Used |
| --- | --- | --- | --- |
| IEEE 802.3af | PoE (Type 1) | 15.4 W | 2 pairs |
| IEEE 802.3at | PoE+ (Type 2) | 30 W | 2 pairs |
| IEEE 802.3bt | PoE++ (Type 3) | 60 W | 4 pairs |
| IEEE 802.3bt | PoE++ (Type 4) | 90 to 100 W | 4 pairs |

The 802.3bt standard (2018) was designed to work alongside 2.5GBASE-T, 5GBASE-T, and 10GBASE-T. Power is injected as phantom (common-mode) power through the transformer center taps. Higher power increases cable heating in bundles, which can raise attenuation and reduce the achievable reach, so bundled high-power runs should follow the guidance in TIA TSB-184-A and ISO/IEC TR 29125 for current-carrying cable bundles.

### 2.5G and 5G Fiber and Backplane Variants

IEEE 802.3cb-2018 defines `2.5GBASE-KX` and `5GBASE-KR` for electrical backplanes. Optical modules rated at 2.5G are widely available as SFP modules (for example 2.5GBASE-X using 1000BASE-X coding at 2.5 times the rate), but they are typically not IEEE PHYs with the same standing as 1000BASE-SX or LX. [Unverified] Optical 2.5G and 5G SFP modules are vendor or MSA specified in many cases, so interoperability must be confirmed between module vendors and host equipment.

### 10 Gigabit Ethernet

#### Physical Layer Structure

10G Ethernet is defined only for **full-duplex** operation, which removes CSMA/CD entirely. The PHY comprises:

- **PCS (Physical Coding Sublayer):** `64B/66B` block coding for 10GBASE-R PHYs (Clause 49), with scrambling.
- **PMA (Physical Medium Attachment):** serialization and clock/data recovery.
- **PMD (Physical Medium Dependent):** the optical or electrical interface.
- **Interface to the MAC:** historically XGMII (a 32-bit-wide parallel interface at 156.25 MHz DDR), later `XAUI` (four lanes at 3.125 GBd, 8B/10B), and today usually a single-lane serial interface called `SFI` (SFP+ host interface) at 10.3125 GBd.

The line rate arithmetic for 64B/66B shows the lower overhead relative to 8B/10B:

$$f_{\text{baud}} = 10 \times \frac{66}{64} = 10.3125\ \text{GBd}$$

With 8B/10B at the same data rate the line rate would be 12.5 GBd, so 64B/66B reduces overhead from 25 percent to about 3.1 percent.

#### Common 10G Media

| PHY | Wavelength / Medium | Fiber or Cable | Typical Reach | Form Factor |
| --- | --- | --- | --- | --- |
| 10GBASE-SR | 850 nm VCSEL | OM3 (300 m), OM4 (400 m), OM2 (82 m), OM1 (33 m) | Up to 400 m | SFP+ |
| 10GBASE-LR | 1310 nm | Single-mode | 10 km | SFP+ |
| 10GBASE-ER | 1550 nm | Single-mode | 40 km | SFP+ |
| 10GBASE-ZR | 1550 nm | Single-mode (vendor-defined, not an IEEE PHY) | About 80 km | SFP+ |
| 10GBASE-LRM | 1310 nm | Legacy multimode (OM1/OM2/OM3) | 220 m | SFP+ |
| 10GBASE-CR | Twinax copper (SFP+ DAC) | Passive twinax | 1 to 7 m (passive), up to about 10 to 15 m (active) | SFP+ |
| 10GBASE-T | Twisted pair | Cat6A, Cat7 | 100 m | RJ45 |
| 10GBASE-KR | Backplane | PCB traces | About 1 m | Backplane |
| 10G-BASE-LR/ER over WAN PHY | SONET/SDH framing | Single-mode | 10 to 40 km | Telecom |

#### Form Factors

| Form Factor | Rate | Lanes | Connector | Notes |
| --- | --- | --- | --- | --- |
| SFP | Up to 1G (and 2.5G for some modules) | 1 | LC duplex | Used for 100BASE-FX and 1000BASE-X modules |
| SFP+ | 10G | 1 | LC duplex, or direct-attach twinax | Mechanically identical to SFP, with faster electrical interface |
| SFP28 | 25G | 1 | LC duplex, or twinax | Same mechanical design as SFP+ |
| QSFP+ | 40G | 4 | MPO or LC |  |
| QSFP28 | 100G (4 x 25G) | 4 | MPO or LC |  |
| QSFP-DD / OSFP | 200G, 400G, 800G | 8 | MPO or LC |  |
| XFP (legacy) | 10G | 1 | LC duplex | Larger than SFP+, mostly obsolete |
| M12 X-coded | Up to 10G | 4 pairs | M12 | Industrial IP67 for 10GBASE-T field use |

**Key Points**

- SFP+ cages accept SFP modules in most designs (and some SFP cages cannot run SFP+ modules, because of the faster electrical interface). Whether a cage supports both depends on the device.
- Many switches only enable the downshifted speed (1G) on an SFP+ port when the module is a 1000BASE-X or compatible type. Confirm the platform's behavior.
- An SFP+ port connected through a **10G-to-1G media converter module** (copper SFP+ at 1G) depends on module and platform support.

#### Direct Attach Copper vs. Fiber

| Aspect | Direct Attach Copper (DAC) | Fiber with Optical Modules |
| --- | --- | --- |
| Reach | Up to about 7 m passive | Up to kilometers |
| Cost | Lowest (integrated cable) | Higher (two modules plus fiber) |
| Power | Very low (passive) | Moderate |
| Latency | Lowest | Low |
| EMI | Susceptible as a copper cable, though shielded | Immune |
| Industrial use | Inside the same cabinet or adjacent cabinets | Between cabinets, buildings, and areas needing isolation |

### 25G and Beyond

#### Why 25G Exists

Data-center operators built 25G to match **single 25 Gb/s SerDes lanes** and so provide a cost-efficient upgrade path from 10G. 25G uses `64B/66B` coding with RS-FEC (Reed-Solomon) on most variants, giving a line rate of 25.78125 GBd. The progression then continues through lane aggregation:

| Rate | Typical Construction | Lane Rate |
| --- | --- | --- |
| 25G | 1 x 25G lane | 25.78125 GBd NRZ |
| 40G | 4 x 10G lanes | 10.3125 GBd NRZ |
| 50G | 1 x 50G lane | 26.5625 GBd PAM4 |
| 100G | 4 x 25G lanes, or 2 x 50G, or 1 x 100G | 25.78125 GBd NRZ, or PAM4 |
| 200G | 4 x 50G lanes | 26.5625 GBd PAM4 |
| 400G | 8 x 50G lanes, or 4 x 100G | PAM4 |
| 800G | 8 x 100G lanes | PAM4 |

**PAM4** (four-level pulse amplitude modulation) transmits 2 bits per symbol, doubling the bit rate of a given symbol rate, at the cost of lower signal-to-noise ratio and the need for stronger forward error correction. Rates built on PAM4 rely on RS-FEC (for example RS(544,514), commonly called "KP4 FEC"), which adds latency on the order of 100 to 300 ns or more. [Unverified] Latency values depend on the implementation.

The raw data-rate relationship for a multi-lane PHY is

$$R_{\text{total}} = N_{\text{lanes}} \times f_{\text{baud}} \times b_{\text{sym}} \times \eta_{\text{code}}$$

where $b_{\text{sym}}$ is the number of bits per symbol (1 for NRZ, 2 for PAM4) and $\eta_{\text{code}}$ is the coding efficiency (for example $\frac{64}{66}$ for 64B/66B, further reduced by FEC overhead).

**Example**

For 100GBASE-SR4, four lanes each at 25.78125 GBd NRZ with 64B/66B coding give

$$R = 4 \times 25.78125 \times 1 \times \frac{64}{66} = 100\ \text{Gb/s}$$

For 400GBASE-DR4, four lanes each at 53.125 GBd PAM4 give a raw symbol-based capacity of $4 \times 53.125 \times 2 = 425$ Gb/s, of which 400 Gb/s is payload after FEC and coding overhead. [Unverified] Treat the specific baud rate as representative, and confirm it against the standard.

#### Relevance to Industrial Networks

Rates of 25G and above are rare in plant-floor equipment. They appear in:

- Data-center-style compute and storage clusters in manufacturing execution and analytics environments.
- Core aggregation for very large sites.
- 5G/telecom, utility, and rail backbone systems that interface with industrial networks.

Industrial Ethernet switches that offer 10G uplinks (SFP+) are common, while 25G uplinks are emerging. [Inference] Most industrial deployments will stay in the 1G to 10G range for the foreseeable future.

### Interfaces Between the MAC and the PHY

At higher speeds the chip-to-chip interfaces become important for hardware designers and when selecting devices.

| Interface | Speed | Width | Typical Use |
| --- | --- | --- | --- |
| MII | 10/100 Mb/s | 4-bit | Legacy 10/100 PHY attachment |
| RMII | 10/100 Mb/s | 2-bit | Reduced pin count industrial devices |
| GMII | 1 Gb/s | 8-bit | Legacy 1G |
| RGMII | 1 Gb/s | 4-bit DDR | Common 1G PHY attachment |
| SGMII | 1 Gb/s (1.25 GBd serial) | 1 lane | SFP modules and PHYs |
| 2500BASE-X / HS-SGMII | 2.5 Gb/s | 1 lane at 3.125 GBd | 2.5G PHYs and modules |
| USXGMII | 10M to 10G | 1 lane at 10.3125 GBd | mGig PHYs, rate adaptation |
| XGMII | 10 Gb/s | 32-bit | Internal MAC-PCS interface |
| XAUI | 10 Gb/s | 4 lanes at 3.125 GBd | Legacy 10G |
| SFI | 10 Gb/s | 1 lane at 10.3125 GBd | SFP+ |
| 10GBASE-R / 10GBASE-KR | 10 Gb/s | 1 lane | Backplane and modern PHY |

The main design implication is that a multigigabit copper PHY connects to the MAC through a **serial interface** such as USXGMII, 2500BASE-X, or 5GBASE-R, which can change the interface mode as the negotiated speed changes. The system software or firmware must handle this dynamic reconfiguration, so driver support is a factor in product selection.

### Impact on Industrial Determinism and TSN

Higher link speed reduces serialization delay, which is the time to place a frame on the wire:

$$t_{\text{ser}} = \frac{L_{\text{frame}}}{R}$$

where $L_{\text{frame}}$ is the frame length in bits (including preamble and interframe gap, if the full wire time is being calculated) and $R$ is the link rate.

**Example**

| Frame | 100 Mb/s | 1 Gb/s | 10 Gb/s |
| --- | --- | --- | --- |
| 64-byte frame (672 bits on the wire, with preamble and IPG) | 6.72 µs | 0.672 µs | 0.0672 µs |
| 1518-byte frame (12,304 bits on the wire) | 123.04 µs | 12.30 µs | 1.23 µs |

The maximum-size frame blocks an output port for about 123 µs at 100 Mb/s, and this is the source of the interference that TSN mechanisms such as frame preemption (IEEE 802.1Qbu/802.3br) and time-aware shaping (IEEE 802.1Qbv) address. At 10 Gb/s, the same frame occupies the port for only about 1.2 µs, so many bounded-latency requirements are satisfied simply by the faster link.

Nevertheless, speed does not remove the need for deterministic scheduling:

- **Store-and-forward latency** per hop still adds up, although it shrinks at higher rates.
- **Oversubscription and microbursts:** many 1G or 100M ports sending into a single uplink can exceed the uplink rate momentarily, causing queuing delay or loss.
- **Speed mismatch and rate adaptation:** when a frame goes from a 10G to a 100M link, buffering and queuing at the slower port dominate latency.
- **PHY latency:** BASE-T PHYs at 2.5G and above add more latency than fiber or DAC, as noted earlier.

For TSN-based converged networks, IEEE 802.1Qbv schedules and 802.1AS time synchronization work at all rates, and the TSN profile for industrial automation (IEC/IEEE 60802) addresses link-speed combinations. [Unverified] The current status of IEC/IEEE 60802 should be checked, as it has been under development.

### Rate Adaptation and Flow Control

Frames traveling between ports of different speeds are buffered in the switch. Two mechanisms matter for multigigabit design:

- **Buffering and QoS queues:** when a 10G uplink feeds a 1G or 100M access link, the egress queue must absorb bursts. Industrial switches often have small shared buffers, so mismatched speeds with bursty traffic (such as camera streams) can cause drops.
- **IEEE 802.3x PAUSE:** a receiving port can ask its link partner to stop transmitting for a short time. At higher rates, the pause quanta (512 bit times) become shorter in absolute time, so the maximum pause duration shrinks. PAUSE halts all traffic on the link, including high-priority frames, so it is generally avoided for deterministic traffic. IEEE 802.1Qbb Priority-based Flow Control (PFC) pauses individual priority classes.

The maximum single PAUSE duration is

$$T_{\text{pause,max}} = 65535 \times \frac{512}{R}$$

which is about 3.36 ms at 10 Gb/s, compared with 33.6 ms at 1 Gb/s.

**Key Points**

- Always check the egress buffer size and QoS capabilities of the aggregation switch when connecting many lower-speed ports to a fast uplink.
- Rate adaptation inside PHYs (for example USXGMII) sometimes uses PAUSE-based or replication-based schemes, and this is transparent to the user when done inside a single PHY and MAC pair.

### Jumbo Frames and Higher-Speed Considerations

Standard Ethernet frames carry up to 1500 bytes of payload. At multigigabit rates, per-packet processing in hosts (interrupts, protocol stack) becomes a bottleneck, so **jumbo frames** (typically 9000 bytes of payload, though not standardized by IEEE 802.3) reduce the packet rate.

$$\text{pps}_{\text{max}} = \frac{R}{8 \times (L_{\text{frame}} + 20)}$$

where $L_{\text{frame}}$ is the frame length in bytes (excluding preamble and IPG) and the 20 bytes represent the 8-byte preamble/SFD and 12-byte interframe gap.

**Example**

At 10 Gb/s with minimum-size 64-byte frames, the maximum rate is

$$\frac{10 \times 10^{9}}{8 \times (64 + 20)} \approx 14.88\ \text{Mpps}$$

With 1518-byte frames it is about 812,744 packets per second, and with 9018-byte frames it drops to roughly 138,000 packets per second.

Use jumbo frames only when every device on the Layer 2 path supports the same MTU, because mixing sizes causes drops or fragmentation. Most industrial control protocols use small frames and do not benefit. Camera streaming and bulk data transfer can.

### Industrial Use Cases and Design Patterns

#### Machine Vision

| Standard / Camera Interface | Typical Link | Notes |
| --- | --- | --- |
| GigE Vision (1G) | 1000BASE-T | Up to roughly 115 MB/s effective payload |
| GigE Vision over 2.5G / 5G | 2.5GBASE-T, 5GBASE-T | Increasingly common, reuses Cat5e/Cat6 |
| GigE Vision over 10G | 10GBASE-T, SFP+ | High-resolution and multi-camera systems |

Cameras can generate sustained high throughput with large packets, and the receiving NIC, drivers, and PCIe lanes become the bottleneck. Common practices include enabling jumbo frames, tuning interrupt moderation, and isolating camera traffic in a dedicated VLAN or physical network.

#### Aggregation Backbone

```mermaid
flowchart TD
    CORE["Core / aggregation switch with 10G SFP+ ports"]
    D1["Distribution switch A, 10G uplink over single-mode LR"]
    D2["Distribution switch B, 10G uplink over multimode SR"]
    S1["Server / historian, 10G DAC"]
    AP["Wireless access point, 2.5G mGig with PoE"]
    A1["Access switch, 1G ports to controllers and HMI"]
    A2["Access switch, 100 Mb/s ports to field devices"]
    CAM["Vision cameras, 5G"]
    CORE --- D1
    CORE --- D2
    CORE --- S1
    D1 --- AP
    D1 --- A1
    D2 --- A2
    D2 --- CAM
```

A common pattern is a layered design, in which 100 Mb/s field segments feed access switches with 1G ports, and distribution and core layers use 10G links. A ratio of access-to-uplink capacity (oversubscription) of 10:1 to 20:1 is often tolerable for control traffic, though video and bulk data may need lower ratios. [Inference] The correct ratio depends on the traffic profile and should be validated by measurement.

#### Link Aggregation

Link Aggregation Control Protocol (LACP, IEEE 802.1AX) combines multiple physical links into one logical link, which provides additional bandwidth and redundancy. Traffic is distributed per flow (using a hash of MAC, IP, or port information), so a single flow cannot exceed the speed of one member link. Aggregating four 1G links does not give a single 4G stream. 2.5G and 10G ports often give a more predictable result than bundling many slower links.

### Cabling and Connector Selection

| Scenario | Recommended Media | Reason |
| --- | --- | --- |
| Upgrading existing Cat5e plant to 2.5G for APs and cameras | 2.5GBASE-T | Reuses cable, and avoids a pull of new cable |
| New copper runs expected to carry 10G | Cat6A shielded | 10GBASE-T at 100 m with alien crosstalk margin |
| Rack-to-rack inside a cabinet row, up to a few meters | 10G DAC | Lowest cost, power, and latency |
| Between cabinets or buildings, up to about 400 m | 10GBASE-SR on OM3/OM4 | Isolation, low-cost optics |
| Plant backbone, more than 400 m | 10GBASE-LR on single-mode | Reach up to 10 km |
| Environments with strong EMI, ground potential differences, or lightning exposure | Fiber (SR or LR) | Galvanic isolation and immunity |
| IP67 field device at 5G or 10G | M12 X-coded with 10GBASE-T, or an industrial-hardened fiber connector | Environmental sealing |

**Key Points**

- Multimode fiber for 10G should be OM3 or OM4 for new installations. OM1 and OM2 limit 10GBASE-SR to short distances.
- Single-mode fiber (OS2) future-proofs the cable plant, since the same fiber can support 10G, 25G, 100G, and higher by changing transceivers.
- The M12 X-coded connector is specified for up to 500 MHz in its higher-category variants, and Cat6A-class performance, though the actual suitability of an IP67 connector and cable combination for 10GBASE-T must be confirmed with the manufacturer.

### Configuration and Diagnostics

#### Linux

```bash
# Show negotiated speed, duplex, supported and advertised modes (including 2500 and 10000)
ethtool eth0

# Advertise only up to 2.5 Gb/s (restrict negotiation instead of forcing)
sudo ethtool -s eth0 advertise 0x1800000000a   # example bitmask, depends on kernel and ethtool version

# Prefer the readable form on recent ethtool versions
sudo ethtool -s eth0 autoneg on advertise 2500baseT/Full

# Read SFP+ module identification and optical diagnostics
sudo ethtool -m eth0

# Show detailed NIC statistics, filtered for errors
ethtool -S eth0 | grep -i -E "crc|err|drop|pause"

# Check and raise the MTU for jumbo frames (all devices in the path must match)
ip link show eth0
sudo ip link set dev eth0 mtu 9000
```

Representative `ethtool` output for a 2.5G link (the fields depend on the driver and ethtool version):

```plaintext
Settings for eth0:
        Supported link modes:   100baseT/Full
                                1000baseT/Full
                                2500baseT/Full
                                5000baseT/Full
                                10000baseT/Full
        Supports auto-negotiation: Yes
        Advertised link modes:  100baseT/Full
                                1000baseT/Full
                                2500baseT/Full
        Speed: 2500Mb/s
        Duplex: Full
        Auto-negotiation: on
        Link detected: yes
```

The bitmask in the first `advertise` command is shown only to illustrate the older syntax. The named-mode form is clearer and less error-prone where supported.

#### Cisco IOS

Syntax and output vary by platform and software release.

```plaintext
! Show negotiated speed and duplex, with "a-" meaning auto-negotiated
show interfaces status

! mGig port: restrict to 2.5 Gb/s or lower
interface TenGigabitEthernet1/0/1
 speed auto 100 1000 2500

! mGig port: allow all supported speeds
interface TenGigabitEthernet1/0/2
 speed auto

! Optical diagnostics (DOM) for an SFP+ port
show interfaces TenGigabitEthernet1/0/24 transceiver detail

! Jumbo frames (applies globally on many platforms and may need a reload)
system mtu jumbo 9000
```

The `speed auto <list>` form that limits the advertised speeds exists on many Catalyst mGig platforms. [Unverified] Confirm exact syntax and supported lists in the platform documentation.

#### Python: Serialization Time and Throughput Calculator

**Example**

```python
PREAMBLE_SFD = 8   # bytes
IFG = 12           # bytes (96 bit times)

def wire_bits(frame_bytes: int) -> int:
    """Bits occupied on the wire by one frame, incl. preamble and gap."""
    return (frame_bytes + PREAMBLE_SFD + IFG) * 8

def serialization_us(frame_bytes: int, rate_bps: float) -> float:
    return wire_bits(frame_bytes) / rate_bps * 1e6

def max_pps(frame_bytes: int, rate_bps: float) -> float:
    return rate_bps / wire_bits(frame_bytes)

def payload_throughput_mbps(frame_bytes: int, payload_bytes: int, rate_bps: float) -> float:
    return max_pps(frame_bytes, rate_bps) * payload_bytes * 8 / 1e6

rates = {"100M": 100e6, "1G": 1e9, "2.5G": 2.5e9, "5G": 5e9, "10G": 10e9, "25G": 25e9}

print(f"{'Rate':>5} {'64B us':>9} {'1518B us':>10} {'9018B us':>10} {'64B Mpps':>9} {'1518B kpps':>11}")
for name, r in rates.items():
    print(f"{name:>5} {serialization_us(64, r):>9.4f} {serialization_us(1518, r):>10.3f} "
          f"{serialization_us(9018, r):>10.3f} {max_pps(64, r)/1e6:>9.3f} {max_pps(1518, r)/1e3:>11.1f}")

# Effective UDP payload efficiency for a 1472-byte payload (1500-byte MTU) vs 8972 (9000-byte MTU)
for mtu_payload, frame in ((1472, 1518), (8972, 9018)):
    eff = mtu_payload * 8 / wire_bits(frame)
    print(f"UDP payload {mtu_payload} B in {frame} B frame: efficiency {eff*100:.2f}% of line rate")
```

**Output**

```plaintext
 Rate    64B us   1518B us   9018B us  64B Mpps  1518B kpps
 100M    6.7200    123.040    722.400     0.149         8.1
   1G    0.6720     12.304     72.240     1.488        81.3
 2.5G    0.2688      4.922     28.896     3.720       203.2
   5G    0.1344      2.461     14.448     7.440       406.4
  10G    0.0672      1.230      7.224    14.881       812.7
  25G    0.0269      0.492      2.890    37.202      2031.9
UDP payload 1472 B in 1518 B frame: efficiency 95.62% of line rate
UDP payload 8972 B in 9018 B frame: efficiency 99.30% of line rate
```

The efficiency calculation counts only the UDP payload against line rate. It excludes the IP and UDP headers' contribution to the payload, and it accounts for preamble, interframe gap, Ethernet header and FCS as overhead.

### Security and Reliability Considerations

- **Visibility at higher speeds:** passive taps, SPAN (mirror) ports, and inline IDS sensors must handle the full line rate. A 10G link can exceed the capacity of a 1G monitoring port, and mirroring several ports into one mirror port can drop packets. Use a TAP with an aggregation function, or a packet broker, for monitoring high-speed links.
- **Optical module authenticity and lock-in:** switch vendors may reject third-party SFP+ modules. Counterfeit or poor-quality modules are a reliability risk, so purchase from reputable sources and verify compatibility.
- **Port configuration discipline:** hard-coding speeds on mGig PHYs can break auto-negotiation-dependent features, so prefer limiting advertised speeds.
- **Link flap sensitivity:** multigigabit BASE-T links retrain on cable disturbance, and retraining takes longer than for 100BASE-TX. In redundancy protocols with very fast reconvergence requirements, the retraining time and negotiation time must be checked against the protocol timers.
- **Redundancy:** use ring or mesh topologies with the appropriate protocol (RSTP, MRP, PRP, HSR) and verify that the protocol supports the link speeds in use. [Unverified] Some industrial ring protocols are specified for 100 Mb/s and 1 Gb/s links and may have different behavior at higher speeds, so consult the specification and the switch vendor.

### Troubleshooting

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| mGig port negotiates 1 Gb/s instead of 2.5G or 5G | Cable category or quality insufficient, partner does not support the higher speed, or speed advertisement is restricted | Check both ends' advertised speeds, test the cable for the target category, replace patch cords |
| Link negotiates up and then repeatedly flaps | Marginal alien crosstalk or noise, or downshift loop | Unbundle cables, use shielded cable, lock the advertised speed to a lower value |
| 10GBASE-T port works only on short cables | Cat6 or Cat5e used where Cat6A is required | Replace cable with Cat6A or limit to 2.5G or 5G |
| Throughput lower than line rate | Host CPU or PCIe bottleneck, small frames, no jumbo frames, driver limits, TCP window sizing | Check NIC offload settings, interrupt moderation, MTU, and host performance counters |
| CRC or FCS errors increase | Bad cable or connector, EMI, failing PHY | Re-terminate, test with a cable analyzer, inspect shields and grounding |
| SFP+ module not recognized | Vendor lock-in, wrong module type, SFP cage that supports only 1G | Use a supported module, check the cage speed capability |
| No link on fiber | Swapped transmit and receive fibers, dirty connectors, SR module on single-mode fiber, mismatched LR and SR | Swap polarity, clean and inspect, verify optics and fiber type |
| Receive power too high on short single-mode link | Optics with high launch power on a very short link | Add an optical attenuator, or choose a lower-power module |
| DAC cable not working | Passive cable too long, host does not support active cable, or vendor coding | Use a shorter or active cable, check platform compatibility |
| Frames dropped at the aggregation switch under bursts | Speed mismatch and small egress buffers, oversubscription | Check queue drops, increase buffering, apply QoS, reduce oversubscription |
| PoE device resets under load | Cable heating in a bundle, PoE budget exhaustion, or insufficient PoE class | Check the power budget and cable bundle heating, and use the correct PoE type |

### Best Practices for Industrial Networks

- Reserve multigigabit and 10G speeds for aggregation, backbone, wireless, vision, and server links. Keep deterministic field-level control segments at 100 Mb/s or 1 Gb/s according to the protocol requirements.
- Test installed cable to the target category, including alien crosstalk where applicable, before committing to 2.5G, 5G, or 10GBASE-T on existing copper.
- For new copper installations that may carry 10G, specify Cat6A (shielded in noisy environments), and for new backbone runs use OS2 single-mode or OM4 multimode fiber.
- Prefer fiber or DAC over 10GBASE-T where latency, power, or EMI matter.
- Restrict advertised speeds on mGig ports where predictable behavior is needed, and avoid forcing speed when auto-negotiation is available.
- Check industrial temperature ratings of SFP+ modules and mGig PHY-based equipment, since thermal derating is common at higher speeds.
- Size oversubscription and egress buffers for the actual traffic profile, and apply QoS to keep control traffic ahead of bulk and video traffic.
- Keep the MTU consistent across every device on a Layer 2 domain when jumbo frames are used, and document the setting.
- Plan monitoring: provide mirroring or TAP capacity that matches link speeds, and use DOM readings for optical links.
- Document cable category, length, channel test results, module part numbers, and fiber polarity for each link.
- Validate redundancy and time synchronization behavior (RSTP, MRP, PRP/HSR, PTP, IEEE 802.1AS) on the higher-speed links before commissioning.
- Verify that vendor firmware supports the combination of mGig, PoE, and TSN features required, since feature support differs across product lines.

**Conclusion**

Multi-Gigabit Ethernet extends the IEEE 802.3 framework above 1 Gb/s through two complementary paths. The BASE-T path (2.5GBASE-T, 5GBASE-T, 10GBASE-T) uses PAM-16 modulation with LDPC coding and heavy digital signal processing to deliver 2.5, 5, and 10 Gb/s over four twisted pairs, with 2.5G and 5G designed to reuse installed Cat5e and Cat6 cabling and to pair with 802.3bt PoE for access points and cameras. The fiber and twinax path (10GBASE-SR/LR/ER, DAC, and then 25G, 40G, 100G, 400G, and 800G through lane aggregation and PAM4) provides lower latency, lower power, longer reach, and galvanic isolation. In industrial plants the higher speeds belong mainly at the aggregation, backbone, vision, wireless, and server layers, where they reduce serialization delay and absorb traffic from many lower-speed segments. Successful deployment depends on matching the media to the cable plant, testing for alien crosstalk, managing negotiation and downshift behavior, planning buffers and oversubscription, and checking that redundancy, TSN, and monitoring mechanisms operate correctly at the chosen speeds.

**Related Topics**

- IEEE 802.3bz (2.5G/5GBASE-T) and 10GBASE-T PHY details (PAM-16, LDPC, THP)
- Alien crosstalk testing and cable certification (TIA TSB-5021, ISO/IEC TR 11801-9902)
- SFP, SFP+, SFP28, QSFP28, and QSFP-DD transceivers and Digital Diagnostic Monitoring
- Direct attach copper and active optical cables
- PAM4 signaling and Reed-Solomon forward error correction
- Power over Ethernet (IEEE 802.3bt) and cable bundle heating
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.3br, 802.1AS) at higher speeds
- Link aggregation (IEEE 802.1AX, LACP) and load-balancing hash behavior
- Priority-based Flow Control (IEEE 802.1Qbb) and IEEE 802.3x PAUSE
- GigE Vision, machine vision networking, and jumbo frame tuning
- Industrial 10G connectors and cabling (M12 X-coded, optical field connectors)
- Single Pair Ethernet and Automotive/Industrial multigigabit PHYs (IEEE 802.3ch)