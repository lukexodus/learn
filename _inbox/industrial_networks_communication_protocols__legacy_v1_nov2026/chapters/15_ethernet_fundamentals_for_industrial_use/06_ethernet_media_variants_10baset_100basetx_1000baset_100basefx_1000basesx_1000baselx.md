## Ethernet Media Variants: 10BASE-T, 100BASE-TX, 1000BASE-T, 100BASE-FX, 1000BASE-SX, 1000BASE-LX


### Overview

An **Ethernet media variant** is a specific combination of data rate, physical medium, line code, and transceiver technology defined by IEEE 802.3. Each variant is a *Physical Layer (PHY)* specification. The Media Access Control (MAC) sublayer and the frame format stay the same across all variants, which is why a frame can pass from a copper port to a fiber port without modification.

IEEE 802.3 names variants with a regular pattern:

| Name Part | Meaning | Example |
| --- | --- | --- |
| Leading number | Data rate in Mb/s (or Gb/s with a `G` suffix) | `100` = 100 Mb/s |
| `BASE` | Baseband signaling (no carrier modulation) | `100BASE-...` |
| `T` | Twisted-pair copper | `10BASE-T`, `1000BASE-T` |
| `TX` | Twisted pair using the 4B/5B block code (Fast Ethernet family `100BASE-X`) | `100BASE-TX` |
| `FX` | Fiber using the 4B/5B block code (Fast Ethernet family `100BASE-X`) | `100BASE-FX` |
| `SX` | Short-wavelength fiber (850 nm), Gigabit family `1000BASE-X` | `1000BASE-SX` |
| `LX` | Long-wavelength fiber (1310 nm), Gigabit family `1000BASE-X` | `1000BASE-LX` |

In industrial networks the choice of media variant determines the maximum cable distance, noise immunity, electrical isolation, connector type, installation cost, and which industrial protocols can run on the link. The six variants covered here span nearly every cable segment in a typical plant:

- Copper: `10BASE-T` (legacy), `100BASE-TX` (dominant for field devices), `1000BASE-T` (controllers, servers, backbone, vision systems).
- Fiber: `100BASE-FX` (legacy and field-level fiber links), `1000BASE-SX` (short-reach multimode), `1000BASE-LX` (long-reach single-mode).

### Comparison at a Glance

| Variant | IEEE Amendment and Clause | Medium | Pairs or Fibers | Line Code | Signaling Rate | Maximum Reach | Typical Connector |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 10BASE-T | 802.3i (1990), Clause 14 | Cat3 or better UTP, 100 Ω | 2 pairs | Manchester | 10 MBd | 100 m | RJ45 |
| 100BASE-TX | 802.3u (1995), Clauses 24 and 25 | Cat5 or better UTP, or 150 Ω STP | 2 pairs | 4B/5B, scrambled, MLT-3 | 125 MBd | 100 m | RJ45, M12 D-coded |
| 1000BASE-T | 802.3ab (1999), Clause 40 | Cat5e or better (Cat5 permitted) | 4 pairs | 4D-PAM5 with trellis coding | 125 MBd per pair | 100 m | RJ45, M12 X-coded |
| 100BASE-FX | 802.3u, Clauses 24 and 26 | Multimode fiber (62.5/125 or 50/125 µm), 1300 nm LED | 2 fibers | 4B/5B, NRZI | 125 MBd | 2 km full-duplex, 412 m half-duplex | SC, LC, ST, MT-RJ |
| 1000BASE-SX | 802.3z (1998), Clauses 36 and 38 | Multimode fiber, 850 nm | 2 fibers | 8B/10B, NRZ | 1.25 GBd | 220 to 550 m (fiber dependent) | LC (SFP), SC |
| 1000BASE-LX | 802.3z (1998), Clauses 36 and 38 | Single-mode fiber (or multimode), 1310 nm | 2 fibers | 8B/10B, NRZ | 1.25 GBd | 5 km single-mode, 550 m multimode | LC (SFP), SC |

**Key Points**

- All six variants use two-direction, point-to-point links in practice (each end has a dedicated transmit and receive path), so all are normally operated in **full-duplex** mode. Full-duplex operation disables the CSMA/CD contention method, because no shared medium exists.
- `10BASE-T`, `100BASE-TX`, and `1000BASE-T` share the same 100 m copper channel limit, so the same cabling plant can often be reused when upgrading from 10 Mb/s to 1 Gb/s, provided the cable meets Cat5e requirements.
- Fiber variants trade a higher component cost and more careful handling for greater distance, immunity to electromagnetic interference, and galvanic isolation.

### Signal Chain Summary

```mermaid
flowchart LR
    subgraph TX["100BASE-TX"]
        A1["MAC data via MII"] --> A2["4B/5B encode"] --> A3["Scramble"] --> A4["MLT-3 line code"] --> A5["Twisted pair"]
    end
    subgraph FX["100BASE-FX"]
        B1["MAC data via MII"] --> B2["4B/5B encode"] --> B3["NRZI"] --> B4["1300 nm LED"] --> B5["Multimode fiber"]
    end
    subgraph GX["1000BASE-X"]
        C1["MAC data via GMII"] --> C2["8B/10B encode"] --> C3["NRZ at 1.25 GBd"] --> C4["850 nm SX or 1310 nm LX laser"] --> C5["Fiber"]
    end
```

The 100 Mb/s copper and fiber variants share the same upper layers (the 100BASE-X Physical Coding Sublayer, Clause 24) and differ mainly in the Physical Medium Dependent (PMD) sublayer. The same applies to `1000BASE-SX` and `1000BASE-LX`, which share the 8B/10B PCS (Clause 36) and differ in laser wavelength and fiber type.

### Line Code and Data Rate Arithmetic

The signaling (baud) rate differs from the data rate because line codes add overhead or pack several bits per symbol.

For `100BASE-TX` and `100BASE-FX`, the 4B/5B code maps every 4 data bits to a 5-bit code group:

$$f_{\text{baud}} = 100 \times \frac{5}{4} = 125\ \text{MBd}$$

MLT-3 (Multi-Level Transmit with three levels: +1, 0, -1) advances through a four-state cycle, so the highest fundamental frequency on the wire is

$$f_{\text{max}} = \frac{125}{4} = 31.25\ \text{MHz}$$

which is much lower than the 125 MHz an NRZ signal would reach, and this reduces electromagnetic emissions and cable attenuation.

For `1000BASE-T`, four pairs each carry 2 information bits per symbol (PAM-5 has five levels, and the extra level provides redundancy for trellis-coded forward error correction):

$$R = 4\ \text{pairs} \times 2\ \tfrac{\text{bits}}{\text{symbol}} \times 125\ \text{MBd} = 1000\ \text{Mb/s}$$

For `1000BASE-SX` and `1000BASE-LX`, the 8B/10B code expands every byte into a 10-bit code group:

$$f_{\text{baud}} = 1000 \times \frac{10}{8} = 1250\ \text{MBd}$$

For `10BASE-T`, Manchester coding places a transition in the middle of every bit cell, so the clock is embedded in the data. The signaling rate equals the bit rate (10 MBd), and the signal occupies roughly 5 to 10 MHz of fundamental bandwidth.

### Copper Variants

#### Twisted-Pair Cabling Fundamentals

Copper Ethernet uses balanced twisted pairs. Each pair carries a differential signal, and the twisting cancels much of the induced noise.

| Category | Rated Bandwidth | Typical Use with These Variants |
| --- | --- | --- |
| Cat3 | 16 MHz | 10BASE-T only |
| Cat5 | 100 MHz | 10BASE-T, 100BASE-TX, 1000BASE-T (marginal) |
| Cat5e | 100 MHz (tighter crosstalk and return loss limits) | 1000BASE-T baseline |
| Cat6 | 250 MHz | 1000BASE-T with extra headroom |
| Cat6A | 500 MHz | 1000BASE-T and 10GBASE-T |

The standard channel model assumes up to 100 m between the two network devices, built from a **permanent link** (up to 90 m of solid-conductor horizontal cable) plus up to 10 m of patch cords in total. Stranded patch cords have higher attenuation than solid cable, so heavy use of long patch cords shortens the achievable reach. [Inference] In industrial installations with many patch cords, designers often keep a margin below 100 m.

Typical installation practices for copper channels:

- Use shielded cable (F/UTP, SF/UTP, S/FTP) in electrically noisy environments, and terminate the shield according to the plant's grounding concept. Shield termination at both ends can create ground loops when ground potential differences exist.
- Keep data cables separated from power and motor cables, following the separation distances in the applicable cabling standard (for example ISO/IEC 11801 and the industrial cabling standard IEC 61918 or ISO/IEC 24702).
- Use solid-conductor cable for permanent runs, and use stranded or high-flex cable only where movement requires it.

#### RJ45 Pin Usage

The 8P8C connector (commonly called RJ45) numbers its contacts 1 to 8. The pairs used depend on the variant.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" role="img" aria-label="RJ45 pin usage by Ethernet copper variant">
<rect width="800" height="270" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">RJ45 Pin Usage by Copper Variant (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle" font-weight="bold">
<rect x="170" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="248" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="326" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="404" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="482" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="560" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="638" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<rect x="716" y="38" width="76" height="30" fill="#dddddd" stroke="#666666" />
<text x="208" y="58">Pin 1</text>
<text x="286" y="58">Pin 2</text>
<text x="364" y="58">Pin 3</text>
<text x="442" y="58">Pin 4</text>
<text x="520" y="58">Pin 5</text>
<text x="598" y="58">Pin 6</text>
<text x="676" y="58">Pin 7</text>
<text x="754" y="58">Pin 8</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111">
<text x="8" y="94" font-weight="bold">10BASE-T / 100BASE-TX</text>
<text x="8" y="110">(MDI, end device)</text>
<text x="8" y="148" font-weight="bold">1000BASE-T</text>
<text x="8" y="164">(4 pairs, bidirectional)</text>
<text x="8" y="202" font-weight="bold">T568B wire colors</text>
<text x="8" y="218">(common practice)</text>
</g>
<g stroke-width="1.5" stroke="#666666">
<rect x="170" y="78" width="76" height="44" fill="#cfe3ff" />
<rect x="248" y="78" width="76" height="44" fill="#cfe3ff" />
<rect x="326" y="78" width="76" height="44" fill="#d6f0d6" />
<rect x="404" y="78" width="76" height="44" fill="#eeeeee" />
<rect x="482" y="78" width="76" height="44" fill="#eeeeee" />
<rect x="560" y="78" width="76" height="44" fill="#d6f0d6" />
<rect x="638" y="78" width="76" height="44" fill="#eeeeee" />
<rect x="716" y="78" width="76" height="44" fill="#eeeeee" />
<rect x="170" y="132" width="76" height="44" fill="#cfe3ff" />
<rect x="248" y="132" width="76" height="44" fill="#cfe3ff" />
<rect x="326" y="132" width="76" height="44" fill="#d6f0d6" />
<rect x="404" y="132" width="76" height="44" fill="#ffe0b2" />
<rect x="482" y="132" width="76" height="44" fill="#ffe0b2" />
<rect x="560" y="132" width="76" height="44" fill="#d6f0d6" />
<rect x="638" y="132" width="76" height="44" fill="#f8c9d4" />
<rect x="716" y="132" width="76" height="44" fill="#f8c9d4" />
<rect x="170" y="186" width="76" height="44" fill="#ffffff" />
<rect x="248" y="186" width="76" height="44" fill="#ffffff" />
<rect x="326" y="186" width="76" height="44" fill="#ffffff" />
<rect x="404" y="186" width="76" height="44" fill="#ffffff" />
<rect x="482" y="186" width="76" height="44" fill="#ffffff" />
<rect x="560" y="186" width="76" height="44" fill="#ffffff" />
<rect x="638" y="186" width="76" height="44" fill="#ffffff" />
<rect x="716" y="186" width="76" height="44" fill="#ffffff" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="208" y="105">TX+</text>
<text x="286" y="105">TX-</text>
<text x="364" y="105">RX+</text>
<text x="442" y="105">unused</text>
<text x="520" y="105">unused</text>
<text x="598" y="105">RX-</text>
<text x="676" y="105">unused</text>
<text x="754" y="105">unused</text>
<text x="208" y="159">BI_DA+</text>
<text x="286" y="159">BI_DA-</text>
<text x="364" y="159">BI_DB+</text>
<text x="442" y="159">BI_DC+</text>
<text x="520" y="159">BI_DC-</text>
<text x="598" y="159">BI_DB-</text>
<text x="676" y="159">BI_DD+</text>
<text x="754" y="159">BI_DD-</text>
<text x="208" y="213">wh/orange</text>
<text x="286" y="213">orange</text>
<text x="364" y="213">wh/green</text>
<text x="442" y="213">blue</text>
<text x="520" y="213">wh/blue</text>
<text x="598" y="213">green</text>
<text x="676" y="213">wh/brown</text>
<text x="754" y="213">brown</text>
</g>
<text x="400" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A switch port (MDI-X) swaps the transmit and receive roles on pins 1,2 and 3,6. Gigabit uses all four pairs in both directions.</text>
</svg>

#### MDI and MDI-X

- A network interface (end device) normally uses the **MDI** pinout, transmitting on pins 1 and 2 and receiving on pins 3 and 6.
- A switch or hub port normally uses **MDI-X**, the crossed assignment, so a straight-through cable connects an end device to a switch.
- Automatic MDI/MDI-X detection is implemented on most modern PHYs, which makes crossover cables unnecessary on those ports. Industrial devices with fixed 100BASE-TX ports may not implement it, so check the device manual before connecting two end devices or two switches directly.

#### Power over Ethernet Interaction

Power over Ethernet (IEEE 802.3af, at, bt) can deliver DC power over the same copper cable. On 10/100 links, power can be sent over the unused pairs (4,5 and 7,8) or as phantom power on the data pairs. On gigabit links, all pairs carry data, so power is delivered as phantom power on the data pairs through the transformer center taps. This matters for devices such as IP cameras and wireless access points in industrial sites, and PoE equipment must be rated for the cable and connector in use.

### 10BASE-T

#### Characteristics

| Property | Value |
| --- | --- |
| Standard | IEEE 802.3i-1990, Clause 14 |
| Data rate | 10 Mb/s |
| Line code | Manchester (self-clocking) |
| Medium | Two pairs of Cat3 or better UTP or STP, 100 Ω |
| Maximum segment length | 100 m |
| Duplex | Half-duplex (hub, CSMA/CD) or full-duplex (switch) |
| Connector | RJ45 (8P8C) |

#### Operation

- **Link integrity:** an idle 10BASE-T transmitter sends a **Normal Link Pulse (NLP)** approximately every 16 ms. A receiver that sees neither data nor NLPs for a defined interval declares link failure. This pulse is also the foundation of auto-negotiation, which extends it into Fast Link Pulses.
- **Signal:** differential Manchester-style transitions with a peak differential amplitude of a few volts, transformer-coupled at each end.
- **Topology:** originally a star around a hub (a multiport repeater). Switches later replaced hubs and enabled full-duplex operation.

#### Industrial Relevance

10BASE-T is mostly found on legacy devices such as older serial-to-Ethernet gateways, meters, barcode readers, and early controllers. Many of these devices have 10/100 auto-negotiating ports and operate at 100 Mb/s, but some run at a fixed 10 Mb/s. [Inference] For new designs, 10 Mb/s needs usually point to single-pair Ethernet (10BASE-T1L) rather than 10BASE-T.

**Key Points**

- Do not assume a link is full-duplex. A device hard-coded to 10 Mb/s half-duplex next to an auto-negotiating port is a classic source of duplex mismatch.
- 10BASE-T tolerates the widest range of cable quality of the three copper variants.

### 100BASE-TX

#### Characteristics

| Property | Value |
| --- | --- |
| Standard | IEEE 802.3u-1995, Clause 24 (PCS) and Clause 25 (PMD) |
| Data rate | 100 Mb/s |
| Line code | 4B/5B block code, scrambling, then MLT-3 |
| Signaling rate | 125 MBd |
| Medium | Two pairs of Cat5 or better UTP (100 Ω) or 150 Ω STP |
| Maximum segment length | 100 m |
| Duplex | Half-duplex (with a Class I or Class II repeater) or full-duplex |
| Connectors | RJ45; M12 D-coded (4-pin) for IP67 industrial use |

#### Operation

1. **4B/5B encoding** converts every 4-bit nibble into a 5-bit code group chosen to guarantee enough signal transitions for clock recovery. Additional code groups represent control symbols (idle, start-of-stream delimiters, end-of-stream delimiters, and error).
2. **Scrambling** randomizes the bit stream so that the transmitted energy is spread across the spectrum, which lowers radiated emissions.
3. **MLT-3 encoding** shapes the bit stream into a three-level waveform with a maximum fundamental frequency of 31.25 MHz.
4. **Continuous signaling:** unlike 10BASE-T, a 100BASE-TX transmitter sends idle symbols continuously whenever no frame is being sent, so link status is derived from the presence of a valid signal rather than from periodic pulses.

Two other Fast Ethernet copper PHYs existed. `100BASE-T4` (four pairs of Cat3) and `100BASE-T2` (two pairs of Cat3, never commercially significant) are obsolete.

#### M12 D-Coded Pin Assignment

The M12 D-coded connector (IEC 61076-2-101) is the widely used industrial 100 Mb/s connector for sensors, drives, and I/O blocks.

| M12 Pin | Signal |
| --- | --- |
| 1 | TD+ (transmit) |
| 2 | RD+ (receive) |
| 3 | TD- |
| 4 | RD- |

The shield is connected to the connector housing.

#### Industrial Relevance

100BASE-TX is the dominant field-level link for PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, and POWERLINK devices. Industrial cabling variants include fixed-installation cable, flexible cable, and continuous-motion (drag chain or robot) cable, usually with four conductors for 100 Mb/s. PROFINET cabling guidance, for example, classifies copper cable into types for fixed installation, flexible installation, and continuous movement.

**Key Points**

- Four-conductor cable is sufficient for 100BASE-TX, but eight-conductor cable is required if the same cable must later support 1000BASE-T.
- Because there is no gigabit-style echo cancellation, the 100BASE-TX receiver is more sensitive to the quality of terminations and connectors than the cable's category rating alone suggests.

### 1000BASE-T

#### Characteristics

| Property | Value |
| --- | --- |
| Standard | IEEE 802.3ab-1999, Clause 40 |
| Data rate | 1000 Mb/s |
| Line code | 4D-PAM5 (five-level pulse amplitude modulation across four pairs) with 8-state trellis coding |
| Signaling rate | 125 MBd per pair |
| Medium | Four pairs of Cat5e or better (Cat5 is permitted if it passes the additional channel tests) |
| Maximum segment length | 100 m |
| Duplex | Full-duplex in practice (a half-duplex mode with carrier extension exists in the standard but is essentially never implemented) |
| Connectors | RJ45; M12 X-coded (8-pin) for IP67 industrial use |

#### Operation

1. A 1000BASE-T PHY transmits on **all four pairs simultaneously in both directions**. Each pair carries 125 million symbols per second.
2. A hybrid circuit separates the local transmit signal from the received signal on each pair, and **echo cancellation** subtracts the residual local transmit signal.
3. **Near-end crosstalk (NEXT) cancellation** removes interference from the other three pairs, and **adaptive equalization** compensates for frequency-dependent attenuation.
4. A **Viterbi decoder** processes the trellis-coded symbols and corrects errors.
5. One PHY acts as the **master** (it sources the transmit clock) and the other as the **slave** (it recovers the clock from the received signal). Master and slave roles are resolved during auto-negotiation, so gigabit copper links effectively require auto-negotiation to be enabled.

Auto-negotiation is the IEEE 802.3 Clause 28 procedure in which two directly connected twisted-pair PHYs exchange capability information and select the highest common speed and duplex mode.

#### Channel Requirements

Because 1000BASE-T uses all four pairs and relies on signal processing, it places additional requirements on the cabling channel compared to 100BASE-TX: return loss, far-end crosstalk, and delay skew between pairs all matter. The Cat5e specification was introduced to guarantee those parameters. [Inference] A Cat5 cable that passes 100BASE-TX may fail or fall back to 100 Mb/s at gigabit speed if one pair is damaged or the channel has poor return loss.

#### Behavior with a Damaged Pair

If a gigabit link is connected with a cable in which one or more pairs are damaged, the link commonly negotiates down to 100 Mb/s, since 100BASE-TX only needs pairs 1,2 and 3,6. A link that unexpectedly reports 100 Mb/s on a gigabit-capable port is a standard indicator of a cable or connector fault.

#### Industrial Relevance

1000BASE-T is used for controller-to-switch uplinks, server and HMI connections, machine vision and camera systems, and inter-switch trunks. M12 X-coded connectors (IEC 61076-2-109) provide shielded eight-pin IP67 connections for gigabit field equipment.

### Fiber Optic Fundamentals

#### Fiber Types

| Property | Multimode Fiber (MMF) | Single-Mode Fiber (SMF) |
| --- | --- | --- |
| Core diameter | 50 µm or 62.5 µm | About 9 µm |
| Cladding diameter | 125 µm | 125 µm |
| Light source | LED or VCSEL (850 nm), LED or laser (1300 nm) | Laser (1310 nm or 1550 nm) |
| Dominant limitation | Modal dispersion (different light paths arrive at different times) | Attenuation and chromatic dispersion |
| Typical reach at 1 Gb/s | Up to 550 m | 5 km and beyond |
| Relative transceiver cost | Lower | Higher |

#### Multimode Fiber Grades

| Grade | Core | Effective Modal Bandwidth at 850 nm | Jacket Color (common) |
| --- | --- | --- | --- |
| OM1 | 62.5/125 µm | 200 MHz·km | Orange |
| OM2 | 50/125 µm | 500 MHz·km | Orange |
| OM3 | 50/125 µm, laser-optimized | 2000 MHz·km | Aqua |
| OM4 | 50/125 µm, laser-optimized | 4700 MHz·km | Aqua (or violet in some regions) |
| OM5 | 50/125 µm, wideband | 4700 MHz·km at 850 nm, extended to about 953 nm | Lime green |
| OS1 / OS2 (single-mode) | About 9/125 µm | Not applicable | Yellow |

#### Typical Attenuation Values

These are representative design values. The actual figures come from the cable datasheet.

| Fiber and Wavelength | Typical Attenuation |
| --- | --- |
| MMF at 850 nm | About 3.0 to 3.5 dB/km |
| MMF at 1300 nm | About 1.0 to 1.5 dB/km |
| SMF at 1310 nm | About 0.35 to 0.5 dB/km |

#### Connectors

| Connector | Ferrule | Typical Use |
| --- | --- | --- |
| LC | 1.25 mm | SFP transceivers, dense patch panels (most common for Gigabit) |
| SC | 2.5 mm | Older switches, media converters, patch panels |
| ST | 2.5 mm, bayonet | Legacy 100BASE-FX and industrial equipment |
| MT-RJ | Duplex small form factor | Some legacy 100BASE-FX switches |

Single-mode connections often use angled-polish (APC) connectors, which are typically green. They must not be mated with flat-polish (UPC, typically blue) connectors, since the mismatched end faces cause high loss and can damage the ferrules.

#### Duplex Fiber Polarity

Each fiber link uses two fibers: one carries transmit-to-receive in each direction. A transmit port must connect to the far end's receive port. Patch cords typically use a crossover (A-to-B) polarity, so a link with an odd number of crossovers works and one with an even number of crossovers fails. Swapping the two fibers at one connector is the usual fix when a freshly installed link shows no light on the receive side.

### 100BASE-FX

#### Characteristics

| Property | Value |
| --- | --- |
| Standard | IEEE 802.3u-1995, Clause 24 (PCS) and Clause 26 (PMD, derived from the FDDI PMD) |
| Data rate | 100 Mb/s |
| Line code | 4B/5B, then NRZI |
| Signaling rate | 125 MBd |
| Wavelength | 1300 nm, LED source |
| Medium | Two multimode fibers, 62.5/125 µm (also 50/125 µm) |
| Maximum length | 2 km full-duplex; 412 m for half-duplex DTE-to-DTE links |
| Typical link budget | About 11 dB |
| Connectors | SC, ST, LC, MT-RJ |

#### Distinct Features

- **No auto-negotiation.** The standard auto-negotiation procedure (Clause 28) is defined for twisted-pair PHYs and uses electrical Fast Link Pulses. A 100BASE-FX port therefore runs at a fixed 100 Mb/s, and duplex must be **configured identically at both ends**, normally to full-duplex. This is a frequent source of duplex mismatch when connecting fiber ports on different vendors' equipment.
- **Far-End Fault Indication (FEFI).** If a 100BASE-FX receiver loses its input signal, its transmitter sends a special pattern to tell the remote end that a fault exists in the receive path. This lets one end detect a unidirectional fiber break that would otherwise leave the link looking up on one side.
- **Continuous signaling.** As in 100BASE-TX, idle symbols are transmitted continuously, so receivers keep a valid signal even when no frames are being sent.

#### Related 100 Mb/s Fiber Variants

| Variant | Source | Medium | Reach |
| --- | --- | --- | --- |
| 100BASE-LX10 | IEEE 802.3ah (Clause 58) | Two single-mode fibers, 1310 nm | 10 km |
| 100BASE-BX10 | IEEE 802.3ah (Clause 58) | One single-mode fiber with wavelength-division duplexing | 10 km |
| 100BASE-SX | TIA-785-1 (not an IEEE 802.3 PHY) | Multimode fiber, 850 nm | About 300 m |

Optical variants using plastic optical fiber (POF) or polymer-clad silica (PCF) also exist in industrial automation. [Unverified] Their typical reach is on the order of 50 m for POF and 100 m for PCF, but the figure depends on the vendor and the protocol's cabling guideline.

#### Industrial Relevance

100BASE-FX is used where legacy field devices, media converters, or industrial switches offer a fiber port at 100 Mb/s. Examples are links between cabinets, between buildings with different ground potentials, or through high-EMI areas such as welding cells and variable-frequency drive rooms. Media converters between copper and fiber commonly need **link-loss pass-through** or equivalent configuration, so that a failure on one side propagates to the other, and this behavior varies by product.

### 1000BASE-X: SX and LX

`1000BASE-SX` and `1000BASE-LX` belong to the **1000BASE-X** family defined by IEEE 802.3z-1998. They share the same PCS (Clause 36, 8B/10B coding) and PMD framework (Clause 38) and differ in wavelength and fiber type.

#### Common Characteristics

| Property | Value |
| --- | --- |
| Data rate | 1000 Mb/s |
| Line code | 8B/10B, NRZ |
| Signaling rate | 1.25 GBd |
| Duplex | Full-duplex (a half-duplex mode exists in the standard but is rarely implemented) |
| Auto-negotiation | IEEE 802.3 Clause 37, which negotiates duplex, PAUSE capability, and remote fault. It does **not** negotiate speed, because speed is fixed by the transceiver type. |
| Form factor | Typically an SFP (Small Form-factor Pluggable) module with duplex LC connector |

Clause 37 auto-negotiation exchanges a 16-bit configuration word carried in special 8B/10B ordered sets (it does not use Fast Link Pulses). Both ends should have auto-negotiation either enabled or disabled consistently. A mismatch can prevent the link from coming up, and the exact behavior depends on the platform.

#### 1000BASE-SX

| Property | Value |
| --- | --- |
| Wavelength | 850 nm (nominal range about 770 to 860 nm), typically a VCSEL |
| Fiber | Multimode only |
| Minimum average launch power (representative) | About -9.5 dBm |
| Receiver sensitivity (representative) | About -17 dBm |

Maximum distances defined for the original standard:

| Fiber | Modal Bandwidth at 850 nm | Maximum Distance |
| --- | --- | --- |
| 62.5/125 µm | 160 MHz·km | 220 m |
| 62.5/125 µm | 200 MHz·km | 275 m |
| 50/125 µm | 400 MHz·km | 500 m |
| 50/125 µm | 500 MHz·km | 550 m |

Laser-optimized fiber (OM3 and OM4) is also used with 1000BASE-SX. Many transceiver datasheets quote distances above 550 m on OM3 or OM4, but those figures go beyond the IEEE 802.3 specification and depend on the vendor, so confirm them in the module's datasheet.

#### 1000BASE-LX

| Property | Value |
| --- | --- |
| Wavelength | 1310 nm (nominal range about 1270 to 1355 nm), laser source |
| Fiber | Single-mode (9/125 µm), or multimode (50/125 µm and 62.5/125 µm) |
| Minimum average launch power (representative) | About -11.5 dBm |
| Receiver sensitivity (representative) | About -19 dBm |

| Fiber | Maximum Distance |
| --- | --- |
| Single-mode 9/125 µm | 5 km |
| Multimode 50/125 µm or 62.5/125 µm | 550 m |

When 1000BASE-LX transmits into **multimode** fiber, the laser's narrow, centered launch can excite only a few modes and cause unpredictable differential mode delay. The standard therefore calls for a **mode-conditioning patch cord (offset launch)** in many multimode installations, particularly on legacy cabling. A single-mode transceiver should not be connected to multimode cabling without checking this requirement.

Longer-reach single-mode Gigabit variants exist:

| Variant | Source | Wavelength | Typical Reach |
| --- | --- | --- | --- |
| 1000BASE-LX10 | IEEE 802.3ah (Clause 59) | 1310 nm | 10 km over SMF |
| 1000BASE-BX10 | IEEE 802.3ah (Clause 59) | 1310 / 1490 nm, single fiber | 10 km |
| 1000BASE-ZX | Vendor/MSA (not an IEEE PHY) | 1550 nm | About 70 km |

#### Compatibility Rules for Gigabit Fiber

- Both ends must use the **same wavelength family**. An SX module should not be paired with an LX module, because the receiver sensitivity ranges and fiber assumptions differ.
- Both ends must use the same fiber type that the modules are specified for.
- Vendors sometimes lock their switch ports to modules they certify, so verify that a third-party module is accepted by the equipment.
- Industrial-grade SFP modules are specified for wider temperature ranges (for example -40 to +85 °C), whereas commercial modules typically cover 0 to 70 °C. Confirm the rating in the datasheet for outdoor or unconditioned cabinets.

### Fiber Link Power Budget

A fiber link works only if the received optical power lies between the receiver's sensitivity and its overload limit. The power budget calculation checks the low end.

$$M = P_{\text{tx,min}} - P_{\text{rx,sens}} - \left(\alpha L + N_c \ell_c + N_s \ell_s\right) - M_{\text{safety}}$$

where $P_{\text{tx,min}}$ is the minimum launch power (dBm), $P_{\text{rx,sens}}$ is the receiver sensitivity (dBm), $\alpha$ is the fiber attenuation (dB/km), $L$ is the length (km), $N_c$ and $\ell_c$ are the number and loss of connector pairs, $N_s$ and $\ell_s$ are the number and loss of splices, and $M_{\text{safety}}$ is an operating margin (commonly 2 to 3 dB for aging and repairs). A positive $M$ indicates a workable link.

Common planning values are about 0.5 dB per mated connector pair and 0.1 to 0.3 dB per fusion splice, but the actual figures depend on the components and the installation standard.

**Example**

```python
def link_margin(tx_min_dbm, rx_sens_dbm, length_km, fiber_db_per_km,
                connector_pairs=2, connector_db=0.5,
                splices=0, splice_db=0.1, safety_db=3.0):
    budget = tx_min_dbm - rx_sens_dbm
    loss = (length_km * fiber_db_per_km
            + connector_pairs * connector_db
            + splices * splice_db)
    return budget, loss, budget - loss - safety_db


# name, Tx min (dBm), Rx sensitivity (dBm), km, dB/km, connector pairs, splices
cases = [
    ("1000BASE-LX, SMF, 5 km",   -11.5, -19.0, 5.0,  0.4, 4, 2),
    ("1000BASE-LX, SMF, 10 km",  -11.5, -19.0, 10.0, 0.4, 4, 2),
    ("1000BASE-SX, OM2, 0.4 km",  -9.5, -17.0, 0.4,  3.5, 2, 0),
    ("100BASE-FX, MMF, 2 km",    -20.0, -31.0, 2.0,  1.0, 2, 0),
]

for name, tx, rx, km, att, conns, spl in cases:
    b, l, m = link_margin(tx, rx, km, att, connector_pairs=conns, splices=spl)
    verdict = "OK" if m >= 0 else "INSUFFICIENT"
    print(f"{name}: budget {b:.1f} dB, loss {l:.1f} dB, margin {m:.1f} dB ({verdict})")
```

**Output**

```plaintext
1000BASE-LX, SMF, 5 km: budget 7.5 dB, loss 4.2 dB, margin 0.3 dB (OK)
1000BASE-LX, SMF, 10 km: budget 7.5 dB, loss 6.2 dB, margin -1.7 dB (INSUFFICIENT)
1000BASE-SX, OM2, 0.4 km: budget 7.5 dB, loss 2.4 dB, margin 2.1 dB (OK)
100BASE-FX, MMF, 2 km: budget 11.0 dB, loss 3.0 dB, margin 5.0 dB (OK)
```

The second case shows why 10 km single-mode links use LX10 or similar extended-reach optics instead of standard 1000BASE-LX optics. This model checks only raw optical power. For multimode fiber, modal dispersion limits the usable distance independently, and the standard's channel insertion loss limits are stricter than the simple power budget. Representative launch and sensitivity values here are for illustration, and the actual transceiver datasheet figures should be used for design.

**Key Points**

- Too *little* received power causes errors or no link. Too *much* received power can overload the receiver. Short single-mode links with high-power optics may need an inline attenuator, so check the module's maximum receive power.
- Contaminated connector end faces are a leading cause of fiber problems, so clean and inspect connectors before every mating.
- Standard transceivers are laser Class 1 products under normal conditions, but avoid looking into a fiber end or an open port.

### Propagation Delay and Latency

Signal propagation time matters in deterministic industrial protocols with tight cycle times.

| Medium | Approximate Propagation Delay |
| --- | --- |
| Twisted pair (nominal velocity of propagation 0.64 to 0.70) | About 4.8 to 5.2 ns/m |
| Optical fiber (refractive index about 1.47) | About 4.9 µs/km (about 4.9 ns/m) |

The line code and PHY signal processing also add fixed latency. [Inference] A 1000BASE-T PHY typically adds more latency than a 100BASE-TX PHY because of its digital signal processing, while the fiber PHYs with simple 4B/5B or 8B/10B coding tend to have low latency. Protocols with tight synchronization requirements (such as PROFINET IRT or time-sensitive networking) account for per-hop PHY and cable delay, and device datasheets or vendor tools specify the exact values.

### Selecting a Media Variant

```mermaid
flowchart TD
    A["New link requirement"] --> B{"Distance over 100 m, or isolation or high EMI needed?"}
    B -->|No| C{"Bandwidth needed"}
    C -->|"100 Mb/s is enough"| D["100BASE-TX over Cat5e, RJ45 or M12 D-coded"]
    C -->|"1 Gb/s needed"| E["1000BASE-T over Cat5e or better, RJ45 or M12 X-coded"]
    B -->|Yes| F{"Required reach and installed fiber"}
    F -->|"Up to 2 km, 100 Mb/s device, multimode"| G["100BASE-FX"]
    F -->|"Up to about 550 m, multimode"| H["1000BASE-SX"]
    F -->|"Up to 5 km, single-mode"| I["1000BASE-LX"]
    F -->|"Beyond 5 km"| J["Extended-reach optics such as LX10 or ZX, verify the link budget"]
```

| Scenario | Suitable Variant | Reason |
| --- | --- | --- |
| Inside a control cabinet, short patch cords | 100BASE-TX or 1000BASE-T over RJ45 | Low cost and easy maintenance |
| Field device with IP67 requirement | 100BASE-TX with M12 D-coded, or 1000BASE-T with M12 X-coded | Sealed, vibration-resistant connector |
| Robot arm, drag chain, or continuous motion | 100BASE-TX with continuous-motion rated cable | Flexible cable classes designed for repeated bending |
| Link between cabinets with different ground potentials | 100BASE-FX or 1000BASE-SX | Fiber provides galvanic isolation and eliminates ground loops |
| Area with strong EMI (welding, large VFDs) or lightning exposure | Fiber (FX, SX, LX) | Immune to electromagnetic interference |
| Link between buildings up to a few hundred meters on multimode | 1000BASE-SX | Lower-cost optics than single-mode |
| Link between buildings over 550 m | 1000BASE-LX on single-mode | Reach up to 5 km |
| Hazardous (explosive) area | Fiber, assessed against the optical radiation requirements of IEC 60079-28 | No electrical energy in the cable; optical power still needs evaluation |
| Legacy 10 Mb/s device | 10BASE-T port on a 10/100 switch port | Compatibility |

### Industrial Protocol and Media Notes

| Protocol | Typical Media | Notes |
| --- | --- | --- |
| PROFINET | 100BASE-TX (copper), 100BASE-FX (fiber), POF/PCF options, 1000BASE-T and gigabit fiber for backbones | Real-time classes require full-duplex links, and IRT links usually use fixed port settings |
| EtherNet/IP | 10/100/1000BASE-T, 100BASE-FX, 1000BASE-SX/LX | Auto-negotiation is generally recommended; M12 D-coded and industrial RJ45 connectors are widely used |
| Modbus TCP | Any Ethernet variant | No media-specific restrictions beyond standard Ethernet |
| EtherCAT | 100BASE-TX, 100BASE-FX | Devices are daisy-chained, so each device-to-device segment has its own 100 m copper limit |
| Ethernet POWERLINK | 100BASE-TX | Original versions relied on hubs, while current designs use full-duplex links |
| CC-Link IE Field | 1000BASE-T | Gigabit full-duplex |

Requirements vary with protocol version and conformance class, so consult the current specification and the device manuals for exact media and cable requirements.

### Auto-Negotiation Behavior by Variant

| Variant | Auto-Negotiation | What Is Negotiated |
| --- | --- | --- |
| 10BASE-T | Optional (the original standard uses NLPs, and Clause 28 adds Fast Link Pulses) | Speed, duplex |
| 100BASE-TX | Clause 28 | Speed, duplex, PAUSE |
| 1000BASE-T | Clause 28 (effectively mandatory) | Speed, duplex, PAUSE, master/slave role |
| 100BASE-FX | Not defined | Nothing, so configure both ends manually |
| 1000BASE-SX / LX | Clause 37 | Duplex, PAUSE, remote fault (not speed) |

### Practical Diagnostics

#### Linux

```bash
# Link state, speed, duplex, and negotiation result
ethtool eth0

# Optical module data (type, wavelength, vendor, and digital diagnostics)
sudo ethtool -m eth0

# Interface error counters
ip -s link show eth0
ethtool -S eth0 | grep -i -E "crc|err|drop"
```

Not all NICs and drivers support `ethtool -m`, and the fields shown depend on the module and driver.

#### Cisco IOS

Syntax and output differ by platform and software release.

```plaintext
! Speed, duplex, and media type per port
show interfaces status

! Optical diagnostics for a fiber port
show interfaces GigabitEthernet1/0/24 transceiver detail

! Fixed 100 Mb/s full-duplex on a 100BASE-FX port (both ends must match)
interface FastEthernet0/1
 speed 100
 duplex full
```

Illustrative digital diagnostic monitoring (DDM/DOM) values, as reported by an SFP:

```plaintext
Temperature:  38.5 C
Tx Power:     -5.2 dBm
Rx Power:     -8.1 dBm
Bias Current: 6.4 mA
```

Compare reported Rx power against the module's sensitivity and its alarm thresholds. A steadily falling Rx power over weeks often indicates connector contamination or fiber damage developing.

### Troubleshooting

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| Gigabit port links at 100 Mb/s | Damaged pair, poor termination, Cat5-grade cable with excessive crosstalk, or a 4-conductor cable | Test all four pairs, re-terminate, replace the cable |
| Rising CRC/FCS errors on copper | Bad connector, EMI, kinked or overlong cable, or duplex mismatch | Cable test, check shield grounding and routing, verify duplex at both ends |
| No link on copper | Cable fault, wrong pinout, or two end devices without MDI/MDI-X auto-crossover connected directly | Wiremap test, check the pinout, use the proper cable type |
| No link on fiber | Transmit and receive fibers swapped, dirty connectors, wrong module pair (SX to LX), or SMF/MMF mismatch | Swap one fiber pair, clean and inspect, confirm matching optics and fiber |
| Fiber link up but with errors | Marginal power budget, dirty connector, bent fiber, or modal dispersion on long MMF | Read DDM values, measure with an optical power meter, replace or clean patch cords |
| Receive power very high | Short link with high-power optics | Add an optical attenuator, or use lower-power optics |
| 100BASE-FX duplex mismatch | Fiber port left on auto at one end and fixed at the other, since there is no auto-negotiation | Configure both ends to the same fixed speed and duplex |
| One-way fiber failure not noticed | Media converter without link-loss pass-through | Enable link-loss pass-through or FEFI support, and monitor both sides |
| Link flaps in a machine with moving parts | Cable fatigue, or standard (non-flex) cable used in motion | Use cable rated for continuous motion, and check bend radius |

### Installation Best Practices

- Select the variant based on distance, EMI environment, isolation needs, and the required bandwidth, and then choose the connector for the environmental rating (IP20 in cabinets, IP65 to IP67 in the field).
- Use Cat5e or better for any copper run that may be upgraded to gigabit, and use eight-conductor industrial cable where gigabit is planned.
- Count patch cords in the 100 m copper channel budget, and keep margin on long runs.
- Test and document every permanent link (copper certification tests for the relevant category, fiber insertion-loss and end-face inspection).
- Respect minimum bend radius and maximum pulling tension specified by the cable manufacturer. For fiber, bending too tightly raises attenuation and can cause breakage. Typical guidance for cables is on the order of 10 to 20 times the cable's outer diameter, but follow the datasheet.
- Clean fiber connectors with appropriate tools before each connection, and keep dust caps on unused ports and cords.
- Label both ends of each link, and document wavelengths, fiber type, and polarity.
- Configure speed and duplex identically on both ends wherever auto-negotiation is not available (for example, 100BASE-FX), and prefer auto-negotiation on copper links.
- Match transceiver pairs (same type and wavelength), and use industrial-temperature modules in unconditioned enclosures.
- Keep a spare set of tested patch cords and SFP modules for fast replacement, and check that replacement modules are accepted by the switch firmware.

**Conclusion**

The six media variants cover the practical range of Ethernet cabling in industrial plants. `10BASE-T`, `100BASE-TX`, and `1000BASE-T` provide low-cost twisted-pair connections up to 100 m, with `100BASE-TX` dominating field-level devices and `1000BASE-T` serving controllers, servers, and backbones through four-pair signal processing. `100BASE-FX`, `1000BASE-SX`, and `1000BASE-LX` provide the fiber options, offering EMI immunity, galvanic isolation, and distances from a few hundred meters (multimode) to 5 km (single-mode LX), with the caveat that 100BASE-FX has no auto-negotiation and requires identical manual configuration at both ends. Selecting the correct variant, and then verifying cable category, connector, optical power budget, and negotiated link parameters, prevents most physical-layer faults in automation networks.

**Related Topics**

- Full-duplex operation and auto-negotiation (Clause 28 and Clause 37)
- Ethernet cabling standards (ISO/IEC 11801, TIA-568, IEC 61918, ISO/IEC 24702)
- Industrial connectors: M12 D-coded, M12 X-coded, push-pull RJ45, and ix Industrial
- PROFINET, EtherCAT, and EtherNet/IP cable types and installation guidelines
- Fiber optic link design, OTDR testing, and optical power measurement
- SFP, SFP+ transceivers, and Digital Diagnostic Monitoring (SFF-8472)
- Media converters and link-loss pass-through
- Power over Ethernet (IEEE 802.3af, at, bt) in industrial installations
- Single Pair Ethernet (10BASE-T1L, 100BASE-T1, 1000BASE-T1)
- Multigigabit and 10 Gigabit Ethernet media (2.5G/5GBASE-T, 10GBASE-SR/LR)
- Grounding, shielding, and EMC practices for Industrial Ethernet