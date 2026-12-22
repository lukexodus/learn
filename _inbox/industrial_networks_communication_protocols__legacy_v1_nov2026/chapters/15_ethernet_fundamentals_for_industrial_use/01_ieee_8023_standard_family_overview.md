## IEEE 802.3 Standard Family Overview


### Introduction and Scope

**IEEE 802.3** is the family of standards that defines **Ethernet**: the frame format and medium access control (MAC) behavior, plus a large catalog of physical layer (PHY) specifications. The standard is maintained by the IEEE 802.3 Working Group, part of the IEEE 802 LAN/MAN Standards Committee. It covers data rates from 1 Mb/s to well beyond 400 Gb/s, over coaxial cable, twisted pair, single-pair cable, optical fiber, plastic optical fiber, and electrical backplanes.

Industrial networks rely on 802.3 because almost every industrial Ethernet protocol (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK, SERCOS III) is built on its framing and PHY layers. Newer 802.3 amendments, such as single-pair Ethernet, frame preemption, and time-synchronization support, are aimed at field-level and real-time requirements.

This reference covers:

- Organization, numbering, and revision history of the standard
- The layered architecture (MAC, reconciliation sublayer, PCS, PMA, PMD, MDI)
- MAC framing, CSMA/CD, flow control, and frame-size rules
- The PHY naming convention and every major speed generation
- Single-pair Ethernet (T1 family) and its industrial role
- Power over Ethernet and Power over Data Lines
- Auto-negotiation, link management, and MDIO
- Time-sensitive amendments and how industrial protocols consume 802.3
- PHY selection, performance calculations, and troubleshooting

Clause numbers, dates, and reach values are quoted from the author's knowledge of the standard and its amendments. Items that vary by edition or that are less certain are marked **[Unverified]**, and design-level choices that are engineering judgment are marked **[Inference]**. Always confirm against the current edition of IEEE 802.3 and the datasheet of the device in use. Behavior may vary between implementations.

### Standard Organization and Numbering

#### Where 802.3 Sits

IEEE 802 defines a set of LAN/MAN standards that cover the lower two layers of the OSI model. The responsibilities are divided like this:

| Standard | Role |
| --- | --- |
| IEEE 802 (overview and architecture) | Reference model and common terminology |
| IEEE 802.1 | Bridging, VLANs, link aggregation, time-sensitive networking, security |
| IEEE 802.2 | Logical Link Control (LLC) |
| **IEEE 802.3** | **Ethernet MAC and PHYs (wired)** |
| IEEE 802.11 | Wireless LAN |

Bridging, VLAN tagging, and time-sensitive traffic scheduling are defined in 802.1, not 802.3. A common source of confusion is that Ethernet switches combine 802.3 interfaces with 802.1 bridging functions.

#### Amendments and Revisions

- New capabilities are published as **amendments**, named with a lowercase letter suffix: 802.3a, 802.3u, 802.3z, then double letters such as 802.3ab, 802.3ae, 802.3ba, 802.3bt, 802.3cg, and so on.
- Periodically, the base standard is republished as a **consolidated revision** that folds earlier amendments in (for example IEEE 802.3-2018 and IEEE 802.3-2022). Once consolidated, an amendment is normally cited by clause within the base document.
- Stand-alone letter suffixes in uppercase (for example 802.3Y) are used for separate documents rather than amendments.
- IEEE offers a program that makes IEEE 802 standards available at no charge some months after publication. Current terms should be verified on the IEEE site **[Unverified]**.

#### Key Amendments Relevant to Industrial Work

| Amendment | Year (approx.) | Topic |
| --- | --- | --- |
| 802.3 (original) | 1983 | 10BASE5 thick coax, 10 Mb/s |
| 802.3a | 1985 | 10BASE2 thin coax |
| 802.3i | 1990 | 10BASE-T on twisted pair |
| 802.3j | 1993 | 10BASE-F fiber |
| 802.3u | 1995 | 100BASE-T Fast Ethernet and auto-negotiation |
| 802.3x | 1997 | Full-duplex operation and PAUSE flow control |
| 802.3z | 1998 | Gigabit Ethernet over fiber |
| 802.3ab | 1999 | 1000BASE-T over twisted pair |
| 802.3ac | 1998 | Frame size extension for VLAN tagging |
| 802.3ae | 2002 | 10 Gigabit Ethernet |
| 802.3af | 2003 | Power over Ethernet (Type 1) |
| 802.3an | 2006 | 10GBASE-T |
| 802.3at | 2009 | PoE Type 2 |
| 802.3az | 2010 | Energy-Efficient Ethernet |
| 802.3bf | 2011 | Support for time-synchronization protocols |
| 802.3ba | 2010 | 40 Gb/s and 100 Gb/s |
| 802.3bw | 2015 | 100BASE-T1 (single pair) |
| 802.3bp | 2016 | 1000BASE-T1 (single pair) |
| 802.3bz | 2016 | 2.5GBASE-T and 5GBASE-T |
| 802.3br | 2016 | Interspersing express traffic (frame preemption) |
| 802.3bu | 2016 | Power over Data Lines (single-pair power) |
| 802.3bt | 2018 | PoE Types 3 and 4 (4-pair, up to 90 W at the PSE) |
| 802.3cg | 2019 | 10BASE-T1L and 10BASE-T1S |
| 802.3df | 2024 | 800 Gb/s **[Unverified year]** |

Link aggregation was originally specified in 802.3ad and later moved to IEEE 802.1AX. Frame preemption relies on a companion mechanism in IEEE 802.1Qbu.

### Architecture: Layering and Sublayers

#### Mapping to the OSI Model

802.3 specifies the **lower portion of the Data Link layer** (the MAC sublayer and its optional MAC Control sublayer) and the entire **Physical layer**. The LLC sublayer (802.2) and bridging (802.1) sit above it.

```mermaid
flowchart TB
    CLIENT["MAC client: LLC, bridge relay, IP stack"]
    MACC["MAC Control (optional): PAUSE"]
    MAC["MAC: framing, addressing, FCS, CSMA/CD in half duplex"]
    RS["Reconciliation Sublayer (RS)"]
    MII["MII / GMII / XGMII / ... (interface)"]
    PCS["PCS: line coding, scrambling, framing of code groups"]
    PMA["PMA: serialization, clock recovery, equalization"]
    PMD["PMD: line driver, optics, connector interface"]
    AN["Auto-Negotiation (optional)"]
    MDI["MDI: connector and medium interface"]
    MED["Medium: twisted pair, fiber, backplane, coax"]
    CLIENT --> MACC --> MAC --> RS --> MII --> PCS --> PMA --> PMD --> MDI --> MED
    AN -.-> PCS
    AN -.-> PMD
```

(svg_diagram) The stack is drawn below with the layer boundaries and the standard interfaces.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" aria-label="IEEE 802.3 sublayer stack (svg_diagram)">
<title>IEEE 802.3 Sublayer Stack (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">IEEE 802.3 Sublayer Stack (svg_diagram)</text>
<rect x="210" y="44" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.06" stroke="currentColor" />
<text x="390" y="67" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">MAC client (LLC, bridge relay, IP)</text>
<rect x="210" y="88" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="390" y="111" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">MAC Control (optional, PAUSE)</text>
<rect x="210" y="132" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="390" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">MAC (framing, FCS, CSMA/CD)</text>
<rect x="210" y="176" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.12" stroke="currentColor" />
<text x="390" y="199" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Reconciliation Sublayer (RS)</text>
<line x1="190" y1="226" x2="590" y2="226" stroke="currentColor" stroke-dasharray="6 4" />
<text x="600" y="230" font-family="sans-serif" font-size="11" fill="currentColor">MII / GMII / XGMII</text>
<rect x="210" y="240" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="390" y="263" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PCS (4B5B, 8B/10B, 64B/66B, PAM coding)</text>
<rect x="210" y="284" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="390" y="307" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PMA (serialize, clock recovery)</text>
<rect x="210" y="328" width="360" height="36" rx="4" fill="currentColor" fill-opacity="0.2" stroke="currentColor" />
<text x="390" y="351" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PMD (line driver, optics)</text>
<rect x="600" y="240" width="160" height="124" rx="4" fill="currentColor" fill-opacity="0.06" stroke="currentColor" stroke-dasharray="4 3" />
<text x="680" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Auto-Negotiation</text>
<text x="680" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">(optional)</text>
<line x1="190" y1="378" x2="590" y2="378" stroke="currentColor" stroke-dasharray="6 4" />
<text x="600" y="382" font-family="sans-serif" font-size="11" fill="currentColor">MDI</text>
<rect x="210" y="392" width="360" height="30" rx="4" fill="currentColor" fill-opacity="0.3" stroke="currentColor" />
<text x="390" y="412" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Medium (copper, fiber, backplane)</text>
<line x1="30" y1="88" x2="30" y2="212" stroke="currentColor" stroke-width="2" />
<text x="42" y="146" font-family="sans-serif" font-size="12" fill="currentColor">Data Link layer</text>
<text x="42" y="162" font-family="sans-serif" font-size="11" fill="currentColor">(802.3 MAC portion)</text>
<line x1="30" y1="240" x2="30" y2="364" stroke="currentColor" stroke-width="2" />
<text x="42" y="298" font-family="sans-serif" font-size="12" fill="currentColor">Physical layer</text>
<text x="42" y="314" font-family="sans-serif" font-size="11" fill="currentColor">(PCS, PMA, PMD)</text>
<text x="390" y="450" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">MAC behavior is largely common across speeds; the PHY below the MII changes per medium and rate</text>
</svg>

#### Sublayer Responsibilities

| Sublayer | Function |
| --- | --- |
| MAC client | Upper layer that hands frames to the MAC (LLC, a bridge, or a protocol stack). |
| MAC Control | Optional; carries control frames such as PAUSE for flow control. |
| MAC | Frame assembly and disassembly, address handling, FCS generation and check, deferral, and collision handling in half duplex. |
| Reconciliation Sublayer (RS) | Maps the MAC's signals to the media-independent interface signals. |
| MII family | Standardized interface between MAC/RS and PHY (see below). |
| PCS | Physical Coding Sublayer: coding (for example 4B/5B, 8B/10B, 64B/66B, PAM symbol mapping), scrambling, alignment. |
| PMA | Physical Medium Attachment: serialization, clock and data recovery, and equalization. |
| PMD | Physical Medium Dependent: transmitters, receivers, and optics or line drivers. |
| Auto-Negotiation | Optional link-parameter exchange for speed, duplex, and features. |
| MDI | Medium Dependent Interface: the physical connector and its pin assignments. |

#### Media-Independent Interfaces

These interfaces let one MAC work with different PHYs. They are important for industrial device designers who connect an MCU or FPGA MAC to an external PHY chip.

| Interface | Width and Clock | Defined By | Typical Use |
| --- | --- | --- | --- |
| MII | 4-bit, 25 MHz (100 Mb/s), 2.5 MHz (10 Mb/s) | IEEE 802.3 (Clause 22) | 10/100 Mb/s MAC-to-PHY |
| RMII | 2-bit, 50 MHz reference | Industry specification (not IEEE 802.3) | Pin-saving 10/100 Mb/s links |
| GMII | 8-bit, 125 MHz | IEEE 802.3 (Clause 35) | 1 Gb/s MAC-to-PHY |
| RGMII | 4-bit double data rate, 125 MHz | Industry specification | Pin-saving 1 Gb/s links |
| SGMII | Serial, SERDES-based | Industry specification | Compact 10/100/1000 interface to PHY or SFP |
| XGMII | 32-bit, DDR, 156.25 MHz | IEEE 802.3 (Clause 46) | 10 Gb/s |

RMII, RGMII, and SGMII are widely used but are not IEEE 802.3 interfaces, so conformance details are in vendor or consortium documents **[Unverified: current owner and version of each specification]**.

### MAC Layer Essentials

#### Frame Format

The basic (untagged) Ethernet frame has the following layout:

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble | 7 | Alternating `10101010` pattern (`0x55`) for receiver clock synchronization |
| Start Frame Delimiter (SFD) | 1 | `0xD5`, marks the start of the frame |
| Destination address | 6 | Unicast, multicast, or broadcast MAC address |
| Source address | 6 | Sender's MAC address |
| Length/Type | 2 | Length if 1500 or less, EtherType if 1536 (`0x0600`) or more |
| Payload | 46 to 1500 | Data; padded if shorter than 46 bytes |
| Frame Check Sequence (FCS) | 4 | CRC-32 over destination address through payload |
| Inter-Frame Gap (IFG) | 12 byte times | Idle time between frames (not part of the frame) |

- The **minimum frame** is 64 bytes (destination address through FCS) and the **maximum untagged frame** is 1518 bytes.
- A **VLAN tag** (IEEE 802.1Q, EtherType `0x8100`) adds 4 bytes, so the maximum tagged frame is 1522 bytes. The 802.3ac amendment extended the frame-size limit to allow this. A later amendment extended the allowed envelope to 2000 bytes for protocol-added headers **[Unverified: amendment number]**.
- **Jumbo frames** (typically up to about 9000 bytes) are not part of the 802.3 standard, but many devices support them. Industrial devices typically do not, so verify before enabling them.
- The 3-bit priority code point in the 802.1Q tag (IEEE 802.1p) is the basis for classifying traffic into queues in industrial switches.

Common EtherType values seen in industrial networks:

| EtherType | Protocol |
| --- | --- |
| `0x0800` | IPv4 |
| `0x0806` | ARP |
| `0x86DD` | IPv6 |
| `0x8100` | IEEE 802.1Q VLAN tag |
| `0x88F7` | IEEE 1588 / PTP over Ethernet |
| `0x8892` | PROFINET real-time |
| `0x88A4` | EtherCAT |
| `0x88AB` | Ethernet POWERLINK |
| `0x88CD` | SERCOS III |
| `0x8808` | MAC Control (PAUSE) |

#### CSMA/CD in Half Duplex

In half-duplex operation (hubs, shared coax, and early twisted-pair networks), Carrier Sense Multiple Access with Collision Detection governs access:

1. **Carrier sense:** a station defers while the medium is busy.
2. **Transmit:** when idle (and after the inter-frame gap), it sends the frame while monitoring for collisions.
3. **Collision:** the station sends a jam signal (32 bits) and stops.
4. **Backoff:** after the $n$-th collision on a frame, the station waits $K \cdot T_{slot}$, where $K$ is chosen uniformly from:

$$K \in \{0, 1, \dots, 2^{\min(n,10)} - 1\}$$

5. **Abort:** after 16 attempts, the frame is dropped and an error is reported.

The slot time is 512 bit times for 10 and 100 Mb/s (4096 bit times for 1 Gb/s half duplex):

$$T_{slot} = \frac{512}{R}$$

This gives 51.2 µs at 10 Mb/s and 5.12 µs at 100 Mb/s. A collision must be detected before the sender finishes transmitting the shortest legal frame, which bounds the physical size of a half-duplex collision domain:

$$2\,t_{prop,max} + t_{devices} \le T_{slot}$$

This is why a 10 Mb/s network can span a far larger diameter (on the order of 2500 m in the base specification) than a 100 Mb/s network (about 200 m with repeaters) **[Unverified: exact figures depend on repeater class and configuration]**.

Half-duplex operation is not defined for 10 Gb/s and above. Virtually all modern switched industrial networks run **full duplex**, where no collisions occur and CSMA/CD is not used. Full duplex also removes the nondeterministic backoff delay that made shared Ethernet unsuitable for hard real-time control.

#### Flow Control and MAC Control

IEEE 802.3x defines PAUSE frames: a MAC Control frame (EtherType `0x8808`, opcode `0x0001`, destination `01-80-C2-00-00-01`) tells the link partner to stop sending for a specified time. Priority-based flow control is defined separately in IEEE 802.1Qbb. In industrial networks, PAUSE can cause head-of-line blocking that delays unrelated traffic, so many designs disable it on control-network ports **[Inference]**.

### PHY Naming Convention

Physical layer names follow a structured pattern:

```mermaid
flowchart LR
    N["Name, e.g. 10GBASE-SR4"] --> S["Speed: 10G = 10 Gb/s"]
    N --> B["BASE = baseband signaling"]
    N --> M["Medium or reach: S = short wavelength, L = long, T = twisted pair"]
    N --> E["Encoding family: R = 64B/66B, X = block code, T1 = single pair"]
    N --> L["Lane count: 4 = four lanes"]
```

| Element | Examples | Meaning |
| --- | --- | --- |
| Speed | 10, 100, 1000, 2.5G, 10G, 25G | Nominal data rate |
| `BASE` | 100BASE-TX | Baseband signaling |
| Medium letter | `T` twisted pair, `S` short-wave optics, `L` long-wave optics, `C` copper twinax, `K` backplane | Medium or reach class |
| Encoding letter | `X` (4B/5B or 8B/10B block coding), `R` (64B/66B) | Encoding family |
| Pair or lane count | `T1` single pair, `SR4` four lanes | Number of pairs or lanes |
| Reach suffix | `L` long-reach (10BASE-T1**L**), `S` short-reach (10BASE-T1**S**) | Reach/topology class within a family |

The names are conventions, so the standard's clause is the authoritative definition for any given PHY.

### Speed Generations

#### 10 Mb/s Generation

| PHY | Clause | Medium | Reach (typical) | Notes |
| --- | --- | --- | --- | --- |
| 10BASE5 | 8 | Thick coax | 500 m | Obsolete bus topology |
| 10BASE2 | 10 | Thin coax | 185 m | Obsolete bus topology |
| 10BASE-T | 14 | 2 pairs UTP, Manchester coding | 100 m | Star topology with hubs or switches |
| 10BASE-FL | 18 | Multimode fiber | 2 km | Fiber link |

#### 100 Mb/s (Fast Ethernet) Generation

| PHY | Clause | Medium | Reach | Coding |
| --- | --- | --- | --- | --- |
| 100BASE-TX | 25 | 2 pairs Cat5 or better | 100 m | 4B/5B with MLT-3 |
| 100BASE-FX | 26 | Multimode fiber (1300 nm) | 2 km (full duplex) | 4B/5B with NRZI |
| 100BASE-T4 | 23 | 4 pairs Cat3 | 100 m | Obsolete |
| 100BASE-T2 | 32 | 2 pairs Cat3 | 100 m | Never widely deployed |

100BASE-TX is by far the most common industrial real-time Ethernet PHY. Line rate for 4B/5B coding follows from the code overhead:

$$R_{line} = R_{data}\cdot\frac{5}{4} = 100\cdot 1.25 = 125\ \text{MBd}$$

#### 1 Gb/s Generation

| PHY | Clause | Medium | Reach | Notes |
| --- | --- | --- | --- | --- |
| 1000BASE-T | 40 | 4 pairs Cat5e or better | 100 m | PAM-5, all four pairs bidirectional, full duplex or half duplex |
| 1000BASE-SX | 38 | Multimode fiber (850 nm) | Up to about 550 m depending on fiber grade | 8B/10B coding, 1.25 GBd |
| 1000BASE-LX | 38 | Single or multimode (1310 nm) | 5 km on single-mode | 8B/10B coding |
| 1000BASE-CX | 39 | Shielded twinax | 25 m | Obsolete |
| 1000BASE-LX10, BX10 | 59 | Single-mode fiber (BX10 is single-strand) | 10 km | Added by 802.3ah |
| 1000BASE-KX | 70 | Backplane | Board-level | Used in chassis and modular equipment |

1000BASE-T uses four pairs simultaneously in both directions, with echo cancellation. The per-pair rate and symbol rate satisfy:

$$4\ \text{pairs}\times 125\ \text{MBd}\times 2\ \text{bits/symbol} = 1\ \text{Gb/s}$$

The standard requires **auto-negotiation** for 1000BASE-T, since it is also used to resolve the master/slave clock roles.

#### Multigigabit and 10 Gb/s Generation

| PHY | Medium | Reach | Notes |
| --- | --- | --- | --- |
| 2.5GBASE-T, 5GBASE-T (802.3bz) | Cat5e (2.5G), Cat6 (5G) | 100 m | Reuse installed cable for faster access points and cameras |
| 10GBASE-T | Cat6a | 100 m (Cat6 shorter, typically about 55 m **[Unverified]**) | PAM-16 coding, higher power and latency than fiber |
| 10GBASE-SR | Multimode fiber (850 nm) | About 300 m on OM3 and 400 m on OM4 | 64B/66B coding |
| 10GBASE-LR, ER | Single-mode fiber | 10 km and 40 km | Long-haul backbone links |
| 10GBASE-KR | Backplane | Board-level | Modular equipment |

The 64B/66B overhead sets the 10GBASE-R line rate:

$$R_{line} = 10\ \text{Gb/s}\cdot\frac{66}{64} = 10.3125\ \text{GBd}$$

#### 25 Gb/s and Beyond

| Rate | Representative PHYs | Industrial Relevance |
| --- | --- | --- |
| 25 Gb/s | 25GBASE-SR, 25GBASE-CR, 25GBASE-KR (802.3by); 25GBASE-T (802.3bq, short reach Cat8) | Data center and plant-level aggregation |
| 40 Gb/s | 40GBASE-SR4, LR4, CR4 | Aggregation, rarely field-level |
| 50, 100, 200, 400 Gb/s | Multi-lane electrical and optical PHYs (802.3cd, bs, cu, ck) | Data center, service provider, large campus cores |
| 800 Gb/s and above | 802.3df and later projects | Data center scale **[Unverified: status of projects beyond 800 Gb/s]** |

In industrial practice, field devices use 10 or 100 Mb/s (and increasingly 1 Gb/s), controllers and servers use 1 Gb/s or 10 Gb/s, and 25 Gb/s and above appear only in plant data centers **[Inference]**.

#### Plastic Optical Fiber

IEEE 802.3bv defines 1 Gb/s operation over step-index plastic optical fiber (the 1000BASE-RH family), aimed at automotive and industrial environments where electrical isolation and noise immunity matter. Reach and deployment are limited compared to glass fiber **[Unverified: reach values]**.

### Single-Pair Ethernet (T1 Family)

Single-pair Ethernet (SPE) runs Ethernet over one twisted pair. It reduces cable weight, copper cost, and connector size, and it enables Ethernet at the sensor and actuator level.

| PHY | Amendment | Clause | Rate | Reach | Coding | Topology |
| --- | --- | --- | --- | --- | --- | --- |
| 100BASE-T1 | 802.3bw | 96 | 100 Mb/s | 15 m (UTP) | PAM-3, about 66.67 MBd | Point-to-point, full duplex |
| 1000BASE-T1 | 802.3bp | 97 | 1 Gb/s | 15 m (Type A), up to about 40 m (Type B) | PAM-3, 750 MBd | Point-to-point, full duplex |
| 10BASE-T1L | 802.3cg | 146 | 10 Mb/s | Up to 1000 m | PAM-3 with 4B3T, 7.5 MBd | Point-to-point, full duplex |
| 10BASE-T1S | 802.3cg | 147 | 10 Mb/s | 15 m (mixing segment) | 4B/5B with differential Manchester | Multidrop (shared) or point-to-point |
| 2.5G/5G/10GBASE-T1 | 802.3ch | 149 | 2.5, 5, 10 Gb/s | 15 m **[Unverified]** | PAM-4 | Point-to-point, mainly automotive |

The T1 family was driven initially by automotive requirements. Parts of it (10BASE-T1L and 10BASE-T1S) map well to process and factory automation.

#### 10BASE-T1L and Field-Level Process Automation

- 10BASE-T1L provides full-duplex 10 Mb/s over up to 1000 m of single-pair cable. This matches the reach of installed 4-20 mA / fieldbus cabling in process plants.
- It supports Power over Data Lines (single-pair power, see below), so a device can be both powered and communicate on the same pair.
- The **Ethernet-APL** (Advanced Physical Layer) initiative builds on 10BASE-T1L by adding a profile for powered, intrinsically safe operation in hazardous areas, using a standard industrial connector and cable specification. The relevant IEC technical specifications are referenced by the APL project group, and the exact document numbers should be verified **[Unverified]**.
- Higher layers (PROFINET, EtherNet/IP, HART-IP, OPC UA, and others) run unchanged on the 802.3 MAC.

#### 10BASE-T1S and Multidrop

10BASE-T1S supports a **multidrop mixing segment** with up to about eight nodes on a short bus (up to 25 m is the figure commonly cited **[Unverified]**). Because several stations share one medium, the standard adds an optional collision-avoidance scheme called **PLCA** (Physical Layer Collision Avoidance, specified in the Reconciliation Sublayer in Clause 148):

- PLCA assigns every node an ID from 0 to $N-1$, with node 0 acting as coordinator.
- A transmit opportunity (TO) rotates among the nodes in ID order, so each node knows when it may send, and no collisions occur.
- Worst-case latency becomes bounded by the number of nodes and the maximum burst size, which suits cyclic sensor/actuator traffic.

A simple worst-case access-delay estimate for PLCA with $N$ nodes, if every node sends one maximum-length burst per cycle, is **[Inference: simplified model]**:

$$T_{cycle} \approx N\cdot\left(T_{TO} + T_{frame}\right)$$

where $T_{TO}$ is the transmit-opportunity slot duration for an idle node and $T_{frame}$ is the frame time of a sending node.

#### Connectors for SPE

Single-pair Ethernet uses small connector families defined in the IEC 63171 series. The IEC 63171-6 variant is aimed at industrial environments **[Unverified: exact part and variant numbering]**. Because SPE connectors, cable categories, and power classes are specified outside IEEE 802.3, a complete design must also follow the cabling and connector standards for the target environment.

### Power over Ethernet

PoE sends DC power over the same cable that carries data. It is widely used for IP cameras, wireless access points, sensors, and small industrial devices.

| Standard | Common Name | Pairs | Power at PSE | Power at PD | Notes |
| --- | --- | --- | --- | --- | --- |
| 802.3af (Clause 33) | Type 1 | 2 | 15.4 W | 12.95 W | Original PoE |
| 802.3at | Type 2 (PoE+) | 2 | 30 W | 25.5 W | Requires Cat5 or better |
| 802.3bt (Clause 145) | Type 3 | 4 | 60 W | 51 W | Four-pair powering |
| 802.3bt | Type 4 | 4 | 90 W | 71.3 W | High-power devices |
| 802.3bu (Clause 104) | PoDL | 1 | Class-dependent | Class-dependent | Single-pair power for T1 PHYs, nominal supply voltages around 12, 24, and 48 V **[Unverified: class table]** |

PSE is Power Sourcing Equipment (the switch or injector) and PD is Powered Device. Power at the PD is lower than at the PSE because of cable resistance. The relationship is:

$$P_{PD} = P_{PSE} - I^2 R_{cable}$$

where $I$ is the loop current and $R_{cable}$ is the total conductor resistance. Cables with higher resistance (long runs, thin conductors, bundled cables that heat up) reduce deliverable power.

Industrial notes:

- Industrial installations commonly use 24 V DC supplies, so devices that need PoE usually obtain it through dedicated PoE switches or injectors, and PoDL is the single-pair analogue.
- Detection and classification are performed by the PSE before power is applied, which reduces the risk of damaging non-PoE devices **[Unverified: edge cases with legacy non-standard devices]**.

### Auto-Negotiation and Link Establishment

Auto-negotiation allows two link partners to agree on the best common mode without manual setup.

#### Mechanisms

| Clause | Used By | Mechanism |
| --- | --- | --- |
| 28 | 10/100/1000BASE-T and multigigabit BASE-T | Fast Link Pulses (FLPs) carry a base page and optional next pages |
| 37 | 1000BASE-X fiber | Exchange of configuration code words |
| 73 | Backplane and some copper PHYs | Link codeword exchange before training |
| 98 | Single-pair PHYs such as 10BASE-T1L | Auto-negotiation for single-pair links |

#### Resolution

The partners compare advertised abilities and pick the highest common one in a fixed priority order (broadly, a higher speed beats a lower speed, and full duplex beats half duplex at the same speed). Features such as flow-control abilities and, for gigabit copper, master/slave roles are also resolved.

```mermaid
sequenceDiagram
    participant A as Port A
    participant B as Port B
    A->>B: FLP burst advertising abilities
    B->>A: FLP burst advertising abilities
    A->>A: Resolve highest common mode
    B->>B: Resolve highest common mode
    Note over A,B: Both select the same speed and duplex
    A->>B: Link established, normal data
```

#### The Duplex Mismatch Problem

If one end is manually forced to 100 Mb/s full duplex while the other end uses auto-negotiation, the auto-negotiating end cannot see the forced end's abilities. Through parallel detection it can sense the **speed** but typically defaults to **half duplex**. The result is a duplex mismatch: the full-duplex side transmits without deferring while the half-duplex side detects collisions. Symptoms are late collisions, FCS errors, and very poor throughput that worsens under load. For this reason, many industrial practices either use auto-negotiation on both ends or force **both** ends identically **[Inference]**.

#### Auto-MDI/MDI-X

Twisted-pair PHYs historically needed a crossover cable between like devices (for example, switch to switch). Many modern PHYs implement automatic MDI/MDI-X crossover so that cable type no longer matters. Some industrial protocols that require fixed port roles, or devices that disable auto-crossover for deterministic link-up time, are exceptions **[Unverified: per device]**.

### Management: MDIO and Clause 30

Two management mechanisms appear in the standard:

- **Clause 30:** a managed-object definition used by network management (counters, attributes, and actions at the MAC and PHY level).
- **MDIO/MDC (Clause 22 and Clause 45):** a two-wire serial management interface by which a MAC or processor reads and writes registers in the PHY.

Clause 22 provides 32 PHY addresses with 32 registers each. Clause 45 extends this with multiple device (MMD) address spaces for the register sets of faster PHYs. The first registers are standardized:

| Register | Name | Purpose |
| --- | --- | --- |
| 0 | Basic Mode Control (BMCR) | Reset, loopback, speed, auto-negotiation enable, power-down, duplex |
| 1 | Basic Mode Status (BMSR) | Link status, auto-negotiation complete, capabilities |
| 2, 3 | PHY Identifier | Organizationally unique identifier and model number |
| 4 | Auto-Negotiation Advertisement | Abilities that the local PHY advertises |
| 5 | Link Partner Ability | Abilities received from the partner |

The following Python code decodes BMCR and BMSR values read from a PHY, a common task when debugging link problems on embedded industrial devices.

```python
BMCR_FLAGS = {
    15: "reset", 14: "loopback", 12: "autoneg_enable", 11: "power_down",
    10: "isolate", 9: "restart_autoneg", 8: "full_duplex", 7: "collision_test",
}

BMSR_CAPS = {
    15: "100BASE-T4", 14: "100BASE-X FD", 13: "100BASE-X HD",
    12: "10BASE-T FD", 11: "10BASE-T HD", 10: "100BASE-T2 FD",
    9: "100BASE-T2 HD", 8: "extended status",
}

def bit(v, n):
    return (v >> n) & 1

def decode_bmcr(v):
    speed = {(0, 0): "10", (1, 0): "100", (0, 1): "1000"}.get(
        (bit(v, 13), bit(v, 6)), "reserved")
    flags = [name for n, name in BMCR_FLAGS.items() if bit(v, n)]
    return f"BMCR 0x{v:04X}: speed={speed} Mb/s, flags=[{', '.join(flags)}]"

def decode_bmsr(v):
    caps = [name for n, name in BMSR_CAPS.items() if bit(v, n)]
    link = "up" if bit(v, 2) else "down"
    an_done = "yes" if bit(v, 5) else "no"
    return (f"BMSR 0x{v:04X}: link={link}, autoneg_complete={an_done}, "
            f"caps=[{', '.join(caps)}]")

print(decode_bmcr(0x1140))
print(decode_bmsr(0x796D))
```

**Output**



```
BMCR 0x1140: speed=1000 Mb/s, flags=[autoneg_enable, full_duplex]
BMSR 0x796D: link=up, autoneg_complete=yes, caps=[100BASE-X FD, 100BASE-X HD, 10BASE-T FD, 10BASE-T HD, extended status]
```

The status bits for link are latching in the standard (a link-down event is held until read), so read BMSR twice to get the current state **[Unverified: behavior of a specific PHY]**.

### Time-Sensitive and Real-Time Related Amendments

Several 802.3 amendments directly address determinism and timing, usually in combination with IEEE 802.1 time-sensitive networking (TSN) standards.

| Amendment | Feature | Industrial Relevance |
| --- | --- | --- |
| 802.3bf | Defines timestamp reference points and the timestamping interface for time-synchronization protocols such as IEEE 1588 and 802.1AS | Allows accurate, known PHY-level delays for clock synchronization |
| 802.3br | **Interspersing Express Traffic (IET):** a MAC Merge sublayer lets a high-priority "express" frame preempt a low-priority "preemptable" frame in progress | Limits worst-case blocking by a maximum-size frame; companion to IEEE 802.1Qbu |
| 802.3az | **Energy-Efficient Ethernet:** Low Power Idle (LPI) lets a link sleep between bursts | Wake-up adds latency and jitter, so it is often disabled on deterministic control networks **[Inference]** |
| 802.3bt, bu | Power over Ethernet and single-pair power | Simplified cabling of powered field devices |

The benefit of preemption can be seen from the blocking time that a maximum-size frame imposes on a high-priority frame. Without preemption, the worst-case blocking is one maximum frame time:

$$t_{block} = \frac{8\,(1518 + 20)}{R}$$

At $R = 100$ Mb/s this is about 123 µs. With preemption, the block is bounded by the minimum fragment size instead, and it is much shorter (on the order of a few microseconds at 100 Mb/s) **[Unverified: exact fragment sizes and added overhead]**.

### How Industrial Protocols Use 802.3

| Protocol | Layer 2 / 3 / 4 Use | Notes |
| --- | --- | --- |
| Modbus TCP | TCP port 502 over IP over Ethernet | Any 802.3 PHY; no special MAC behavior |
| EtherNet/IP | TCP 44818 (explicit) and UDP 2222 (implicit I/O) over IP | Standard 802.3 with multicast for implicit I/O |
| PROFINET RT | EtherType `0x8892` | Standard frames with 802.1Q priority; devices typically require 100 Mb/s full duplex or faster |
| PROFINET IRT | Reserved time slots in specialized switch hardware | Relies on synchronized timing beyond plain 802.3 |
| EtherCAT | EtherType `0x88A4`, "processing on the fly" in slave hardware | Standard PHY and frames, but specialized slave controllers modify frames in flight |
| Ethernet POWERLINK | EtherType `0x88AB`, master-controlled polling | Avoids collisions through a master schedule |
| SERCOS III | EtherType `0x88CD`, cyclic telegrams on ring or line | Standard PHY, specialized timing |
| TSN (IEEE 802.1) | Scheduled traffic, preemption (802.3br), time sync | Converges multiple traffic types on standard Ethernet |

Key point: **real-time industrial Ethernet variants differ mainly above the PHY and in how they schedule traffic or process frames, but they all use the 802.3 PHY layer** and, with few exceptions, the standard frame format. This is why PHY selection, cable quality, and port settings remain relevant to any industrial Ethernet network.

### Selecting a PHY for Industrial Use

```mermaid
flowchart TD
    A["Define link requirements"] --> B{"Reach over 100 m or electrical isolation needed?"}
    B -- "Yes" --> C{"Single pair legacy cable, power on same pair?"}
    C -- "Yes, up to 1000 m" --> D["10BASE-T1L (Ethernet-APL for hazardous areas)"]
    C -- "No" --> E["Fiber: 100BASE-FX or 1000BASE-SX/LX"]
    B -- "No" --> F{"Bandwidth need?"}
    F -- "Low, short, multidrop sensors" --> G["10BASE-T1S"]
    F -- "Typical controller and I/O" --> H["100BASE-TX"]
    F -- "High, cameras, servers" --> I["1000BASE-T, or 2.5/5/10GBASE-T"]
    F -- "Compact, weight-sensitive" --> J["100BASE-T1 or 1000BASE-T1"]
```

| Criterion | Considerations |
| --- | --- |
| Reach and cable | 100 m copper is typical; fiber for longer runs, EMC-hostile sites, or isolation between ground potentials; 10BASE-T1L for up to 1000 m on a single pair. |
| EMC environment | Shielded cable and proper shield termination near drives and welders; fiber for the worst cases. |
| Temperature and vibration | Industrial PHYs and switches are specified for extended temperature ranges (commonly -40 to 85 °C or higher **[Unverified: per product]**). Connector locking matters under vibration. |
| Connectors | RJ45 (often with latching or push-pull housings) in cabinets; M12 D-coded (4-pin) and X-coded (8-pin) for machine-mounted devices; M8 and SPE connectors for compact devices. |
| Power | PoE (802.3af/at/bt) for 2- and 4-pair copper; PoDL and APL power for single pair. |
| Determinism | Use full duplex, avoid shared half-duplex, and disable features that add variable latency (such as EEE) unless validated. |
| Installed base | Check that existing cable meets the category required for the higher speed (Cat5e for 1000BASE-T and 2.5GBASE-T, Cat6 for 5GBASE-T, Cat6a for 10GBASE-T). |
| Standards | Cabling for industrial premises follows ISO/IEC 11801-3 and related guides **[Unverified: edition applicable to the project]**. |

### Performance Calculations

The efficiency and rate of an Ethernet link depend on the fixed per-frame overhead. For an untagged frame, the on-wire cost of each frame is the frame (header, payload, and FCS, with a minimum of 64 bytes) plus the preamble, SFD, and inter-frame gap (20 bytes in total).

$$L_{wire} = \max(P + 18,\ 64) + 20$$



$$\eta = \frac{P}{L_{wire}}$$



$$t_{frame} = \frac{8\,L_{wire}}{R}$$



$$f_{max} = \frac{R}{8\,L_{wire}}$$

where $P$ is the payload in bytes and $R$ is the line rate in bit/s.

```python
def frame_stats(payload, rate_bps, vlan=False):
    header = 14 + (4 if vlan else 0)
    frame = max(payload + header + 4, 64)      # header + payload + FCS, min 64 B
    wire = frame + 20                           # + preamble/SFD (8) + IFG (12)
    eff = payload / wire
    fps = rate_bps / (8 * wire)
    mbps = fps * payload * 8 / 1e6
    t_us = 8 * wire / rate_bps * 1e6
    return wire, eff, fps, mbps, t_us

print("payload  wire_B   eff_%    frames/s   Mb/s_pay   frame_us")
for p in (46, 100, 512, 1500):
    wire, eff, fps, mbps, t_us = frame_stats(p, 100e6)
    print(f"{p:7d} {wire:7d} {eff*100:6.1f} {fps:10.1f} {mbps:8.1f} {t_us:10.2f}")
```

**Output**



```
payload  wire_B   eff_%    frames/s   Mb/s_pay   frame_us
     46      84   54.8   148809.5     54.8       6.72
    100     138   72.5    90579.7     72.5      11.04
    512     550   93.1    22727.3     93.1      44.00
   1500    1538   97.5     8127.4     97.5     123.04
```

The maximum frame rate at 100 Mb/s for minimum-size frames is about 148,810 frames per second (about 14,881 at 10 Mb/s and about 1,488,095 at 1 Gb/s). Many industrial protocols send small cyclic frames, so efficiency is far below the headline link rate. Small-frame traffic is often limited by the **frame rate** that switches and device stacks can process rather than by bandwidth **[Inference]**.

**Example**

A controller exchanges cyclic I/O with 50 devices every 1 ms. Each exchange is a 60-byte payload frame in each direction on a 100 Mb/s full-duplex link, with the controller sending and receiving 50 frames per millisecond.

- Per-frame wire size: 60 + 18 + 20 = 98 bytes, so the frame time is $8\times 98/100\text{e}6 = 7.84\ \mu s$.
- Controller transmit load: $50\times 7.84\ \mu s = 392\ \mu s$ per 1000 µs cycle.

**Output**

$$U_{tx} = \frac{392}{1000} = 39.2\%$$

The link is 39 % loaded by cyclic traffic alone, which leaves limited headroom for acyclic and diagnostic traffic. Moving the controller port to 1 Gb/s reduces this to about 3.9 %.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Link does not come up | Wrong cable category, break in a pair, unsupported speed, or incompatible PHY types | Check cable continuity and category, link LEDs, and the PHY status registers. |
| Link comes up at a lower speed than expected | Damaged or poorly terminated pair, long run, or cable category too low | Run a cable test; a 1000BASE-T link needs all four pairs. |
| Slow throughput and increasing FCS or late-collision counters | Duplex mismatch | Compare duplex settings on both ends; use auto-negotiation on both or force both identically. |
| Intermittent link drops (flapping) | Connector fault, EMI, marginal cable, or power problem | Inspect connectors, check shield bonding, and look at the error counters. |
| High FCS or alignment errors with correct duplex | Electrical noise or damaged cable | Reroute from power cables, check shielding, test with another cable. |
| Real-time cycle jitter | EEE or flow control enabled, oversubscribed uplink, or non-prioritized traffic sharing the link | Disable EEE, review QoS priority settings, and check port utilization. |
| PoE device does not power on | Insufficient budget, wrong PoE type, or excessive cable resistance | Check the PSE budget and the device's required class. |
| Single-pair link fails at long distance | Cable or connector not meeting the PHY's channel requirements | Verify the channel against the 10BASE-T1L (or relevant PHY) channel specification. |

A representative Linux view of a negotiated link (values are illustrative):



```
$ ethtool eth0
Settings for eth0:
    Supported link modes:   10baseT/Half 10baseT/Full
                            100baseT/Half 100baseT/Full
                            1000baseT/Full
    Supports auto-negotiation: Yes
    Advertised link modes:  10baseT/Half 10baseT/Full
                            100baseT/Half 100baseT/Full
                            1000baseT/Full
    Speed: 1000Mb/s
    Duplex: Full
    Auto-negotiation: on
    Port: Twisted Pair
    MDI-X: on (auto)
    Link detected: yes
```

Options and output format differ between `ethtool` versions and drivers.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Forcing speed and duplex on only one end | Duplex mismatch with high error rates | Configure both ends consistently. |
| Assuming 1 Gb/s works on any installed copper | Errors or fallback to 100 Mb/s | Verify Cat5e or better, correct termination, and all four pairs. |
| Treating RMII, RGMII, and SGMII as IEEE interfaces | Mismatched timing or levels between MAC and PHY | Follow the vendor and consortium documents and the PHY datasheet. |
| Leaving EEE or PAUSE enabled on control networks | Unpredictable latency or head-of-line blocking | Disable and test; enable only where validated. |
| Assuming 802.3 provides deterministic timing | Real-time failures under load | Use full duplex, QoS, and TSN or a real-time protocol where determinism is required. |
| Exceeding PoE power budgets | Devices reset or fail to start | Calculate the total PD load against the PSE budget and cable losses. |
| Ignoring cable and connector ratings in harsh environments | Intermittent faults | Use industrial-grade shielded cable, M12 or locking connectors, and correct shield termination. |
| Mixing T1S multidrop nodes without PLCA configuration | Collisions or unbounded delay | Assign unique PLCA node IDs and a coordinator **[Unverified: product-specific procedures]**. |

**Key Points**

- IEEE 802.3 defines the Ethernet MAC and a large family of PHYs. Bridging, VLANs, and time-sensitive scheduling live in IEEE 802.1, and the two are used together in switches.
- The architecture is layered: MAC, optional MAC Control, reconciliation sublayer, a media-independent interface, then PCS, PMA, PMD, and MDI. The MAC is largely the same across speeds, while PHYs change with medium and rate.
- The standard frame is 64 to 1518 bytes (1522 with a VLAN tag), with a 12-byte inter-frame gap and 8 bytes of preamble and SFD, and CSMA/CD applies only to half duplex.
- 100BASE-TX, 1000BASE-T, and fiber PHYs form the core of industrial installations. Single-pair PHYs (10BASE-T1L, 10BASE-T1S, 100BASE-T1, 1000BASE-T1) extend Ethernet to the field level and support power on the same pair.
- Power over Ethernet (802.3af, at, bt) and Power over Data Lines (802.3bu) supply power with data, within budgets limited by cable resistance.
- Auto-negotiation resolves speed, duplex, and features. A duplex mismatch is a classic fault that produces collisions and FCS errors.
- Time-related amendments (802.3bf timestamping, 802.3br frame preemption) support deterministic and synchronized operation, while EEE can interfere with determinism.
- Industrial real-time protocols differ above the PHY but use 802.3 PHYs and framing, so cable, connector, and port configuration remain critical.
- Per-frame overhead makes small-frame efficiency low, so capacity planning must use frame rates and cycle loads rather than the nominal link rate alone.

**Conclusion**

The IEEE 802.3 family is the common foundation under essentially every Ethernet-based industrial network. Understanding its layered structure, MAC framing, PHY naming, speed generations, power options, and negotiation behavior makes it possible to select suitable media, size links, diagnose faults, and judge when additional mechanisms (QoS, TSN, preemption, or specialized real-time protocols) are needed. Newer additions such as single-pair Ethernet and frame preemption extend Ethernet toward field-level devices and tighter timing, while the core MAC and PHY principles remain stable across generations. Because clause details, reach limits, and product behavior vary by edition and by vendor, final designs should be checked against the current standard and the datasheets of the equipment being used.

**Related Topics**

- Ethernet frame structure, MAC addressing, and EtherTypes in depth
- Full-duplex switching, MAC address tables, and collision domains
- Cat5e, Cat6, Cat6a, and industrial cable and connector standards (M12, RJ45, SPE connectors)
- Auto-negotiation internals (Clause 28 FLP and Clause 73)
- Ethernet-APL and 10BASE-T1L for process automation
- 10BASE-T1S multidrop and PLCA
- Power over Ethernet and Power over Data Lines design
- Fiber optic Ethernet (SFP and SFP+, single-mode and multimode)
- Time-Sensitive Networking (IEEE 802.1AS, Qbv, Qbu) and frame preemption
- Energy-Efficient Ethernet and its impact on determinism
- IEEE 1588 PTP and hardware timestamping
- Industrial Ethernet protocol families (PROFINET, EtherNet/IP, EtherCAT, POWERLINK)
- Ring redundancy (MRP, RSTP, PRP, HSR)
- Industrial Ethernet EMC, grounding, and shielding practices