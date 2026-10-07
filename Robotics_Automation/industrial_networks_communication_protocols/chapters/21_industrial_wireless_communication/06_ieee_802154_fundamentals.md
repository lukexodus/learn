## IEEE 802.15.4 Fundamentals


### Scope and Industrial Positioning

IEEE 802.15.4 specifies the **physical layer (PHY)** and **medium access control (MAC) sublayer** for **Low-Rate Wireless Personal Area Networks (LR-WPANs)**. It targets low-cost, low-power devices that exchange small frames over short to medium distances. The standard does **not** define routing, application profiles, or key management. Those come from upper-layer specifications built on top of it.

**Key Points**

- Maximum PHY frame size is **127 bytes** (`aMaxPHYPacketSize`), and the dominant 2.4 GHz PHY runs at **250 kb/s**.
- Devices are designed for battery operation, with sleep currents in the microamp range and duty-cycled radios.
- Channel access is either contention-based (CSMA-CA, optionally beacon-synchronized) or time-scheduled (GTS, and Time-Slotted Channel Hopping from the 802.15.4e enhancements).
- 802.15.4 is the radio foundation of Zigbee, Thread, WirelessHART, ISA100.11a, Wi-SUN, MiWi, and 6LoWPAN/6TiSCH networks.

| Upper-layer technology | Relationship to 802.15.4 | Typical industrial role |
| --- | --- | --- |
| WirelessHART (IEC 62591) | 2.4 GHz PHY plus a TDMA/channel-hopping MAC (10 ms slots) | Process-industry sensor monitoring |
| ISA100.11a (IEC 62734) | 2.4 GHz PHY plus its own time-slotted hopping data link layer, with IPv6/6LoWPAN-based networking | Process automation |
| WIA-PA (IEC 62601) | 2.4 GHz PHY with a hybrid star/mesh topology | Process monitoring |
| Zigbee / Zigbee PRO | 2.4 GHz PHY and CSMA-CA MAC, with its own mesh network and application layers | Building automation, lighting, metering |
| Thread | 6LoWPAN/IPv6 mesh over 2.4 GHz 802.15.4 | IP-based building and device networks |
| 6TiSCH | IPv6 over the TSCH mode of 802.15.4 | Deterministic IP-enabled industrial networks |
| Wi-SUN FAN | Sub-GHz SUN PHYs from 802.15.4g | Utilities, smart metering, city infrastructure |

### Standard Evolution and Amendments

| Revision / amendment | Contribution |
| --- | --- |
| 802.15.4-2003 | First release: 868/915 MHz BPSK (20/40 kb/s), 2.4 GHz O-QPSK (250 kb/s), CSMA-CA, GTS, AES-based security suite |
| 802.15.4-2006 | Optional sub-GHz O-QPSK PHYs, refinements, CCM* security modes |
| 802.15.4a-2007 | UWB and Chirp Spread Spectrum (CSS) PHYs, with ranging |
| 802.15.4c / d (2009) | Regional bands: China (314–316, 430–434, 779–787 MHz) and Japan (950 MHz) |
| 802.15.4-2011 | Consolidated base standard |
| 802.15.4e-2012 | MAC enhancements: **TSCH**, DSME, LLDN, CSL/RIT, enhanced beacons, information elements |
| 802.15.4f / g / j / k (2012–2013) | Active RFID, **Smart Utility Networks (SUN)**, Medical Body Area Networks, Low Energy Critical Infrastructure Monitoring (LECIM) |
| 802.15.4m / n / p / q / u / v | TV white space, China Medical Band, rail control, ultra-low-power PHY, India 865–867 MHz, regional SUN extensions |
| 802.15.4-2015 | Consolidates the above, including TSCH and frame version 2 with information elements |
| 802.15.4w / z (2020) | Low-Power Wide-Area extension; Enhanced UWB with secure ranging |
| 802.15.4-2020 | Current consolidated revision at the time of writing; later revisions or amendments may exist [Unverified: confirm the latest published revision with IEEE] |

### Protocol Architecture

IEEE 802.15.4 occupies the two lowest layers of the OSI-style stack. Management and data services are exposed through **Service Access Points (SAPs)**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="13">
<title>IEEE 802.15.4 Layer Architecture (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">IEEE 802.15.4 Layer Architecture (svg_diagram)</text>
<rect x="10" y="40" width="110" height="112" rx="6" fill="#e5e7eb" stroke="#374151" />
<text x="65" y="92" text-anchor="middle" fill="#111111" font-weight="bold">Defined by</text>
<text x="65" y="110" text-anchor="middle" fill="#111111" font-weight="bold">other bodies</text>
<rect x="10" y="164" width="110" height="168" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="65" y="240" text-anchor="middle" fill="#111111" font-weight="bold">IEEE 802.15.4</text>
<text x="65" y="258" text-anchor="middle" fill="#111111" font-weight="bold">scope</text>
<rect x="130" y="40" width="570" height="50" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="415" y="62" text-anchor="middle" fill="#111111">Application: Zigbee APS, WirelessHART/ISA100 apps, CoAP, MQTT-SN</text>
<text x="415" y="80" text-anchor="middle" fill="#111111" font-size="11">Profiles, device models, data formats</text>
<rect x="130" y="102" width="570" height="50" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="415" y="124" text-anchor="middle" fill="#111111">Network / Transport: Zigbee NWK, 6LoWPAN + IPv6 + RPL, UDP</text>
<text x="415" y="142" text-anchor="middle" fill="#111111" font-size="11">Routing, addressing, fragmentation, key distribution</text>
<rect x="130" y="164" width="570" height="76" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="415" y="186" text-anchor="middle" fill="#111111" font-weight="bold">MAC sublayer (MLME-SAP / MCPS-SAP)</text>
<text x="415" y="206" text-anchor="middle" fill="#111111" font-size="12">CSMA-CA, beacons and superframes, GTS, TSCH, association, indirect transfer</text>
<text x="415" y="226" text-anchor="middle" fill="#111111" font-size="12">Frame validation (FCS), acknowledgments and retries, CCM* security</text>
<rect x="130" y="252" width="570" height="48" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="415" y="274" text-anchor="middle" fill="#111111" font-weight="bold">PHY (PD-SAP / PLME-SAP)</text>
<text x="415" y="291" text-anchor="middle" fill="#111111" font-size="12">Modulation, spreading, CCA, energy detection, LQI, channel selection</text>
<rect x="130" y="310" width="570" height="22" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="415" y="326" text-anchor="middle" fill="#111111" font-size="12">Radio bands: 868 MHz, 915 MHz, 2.4 GHz, SUN sub-GHz, UWB</text>
</svg>

### Physical Layer

#### Frequency Bands and Channels

The original 27-channel numbering for **channel page 0** is:

| Band | Region | Channels | Center frequency | Modulation | Data rate |
| --- | --- | --- | --- | --- | --- |
| 868–868.6 MHz | Europe | 0 (1 channel) | 868.3 MHz | BPSK, with differential encoding and 15-chip spreading | 20 kb/s |
| 902–928 MHz | Americas (ISM) | 1–10 (10 channels) | $906 + 2(k-1)$ MHz | BPSK | 40 kb/s |
| 2400–2483.5 MHz | Worldwide | 11–26 (16 channels) | $2405 + 5(k-11)$ MHz | O-QPSK with DSSS | 250 kb/s |

Optional sub-GHz O-QPSK PHYs (channel page 2) reach 100 kb/s at 868 MHz and 250 kb/s at 915 MHz. Other amendments define additional pages: UWB (page 4), China sub-GHz (page 5), and SUN PHYs (page 9). Channel page assignments should be verified against the revision in use.

Channel 26 (2480 MHz) sits at the 2.4 GHz band edge. Regulatory limits and band-edge filtering often reduce the allowed or achievable transmit power on that channel, so confirm per-region rules before using it.

#### 2.4 GHz O-QPSK DSSS PHY

- **Bit-to-symbol mapping:** each octet is split into two 4-bit symbols (16 possible values), with the least-significant nibble transmitted first.
- **Spreading:** each symbol maps to a 32-chip pseudo-noise sequence. Symbol 0 maps to `11011001110000110101001000101110`. Symbols 1–7 are cyclic right shifts of that sequence by 4 chips each, and symbols 8–15 invert the odd-indexed chips of symbols 0–7.
- **Modulation:** O-QPSK with half-sine pulse shaping, which is equivalent to MSK. This gives a constant-envelope waveform that suits low-cost power amplifiers.
- **Rates:** chip rate 2 Mchip/s, symbol rate 62.5 ksym/s (symbol period 16 µs), and bit rate 250 kb/s.

$$R_b = \frac{R_{chip}}{N_{chips/symbol}} \times N_{bits/symbol} = \frac{2\times10^{6}}{32}\times 4 = 250\ \text{kb/s}$$

The spreading gain is $10\log_{10}(32/4) \approx 9$ dB, which gives the 2.4 GHz PHY some tolerance to narrowband interference.

#### PPDU Format (2.4 GHz and Sub-GHz BPSK/O-QPSK)

| Field | Size | Content |
| --- | --- | --- |
| Preamble | 4 bytes (8 symbols at 2.4 GHz) | All zeros, for synchronization |
| SFD | 1 byte | `0xA7` (the two nibbles are sent as `7` then `A`) |
| PHR | 1 byte | 7-bit frame length (0–127), 1 reserved bit |
| PSDU | 0–127 bytes | The MAC frame (MPDU) |

Duration at 2.4 GHz (symbol = 16 µs, byte = 32 µs):

$$T_{PPDU} = \left(10 + 2 + 2L_{PSDU}\right) \times 16\ \mu s$$

For $L_{PSDU}=127$ this is 266 symbols = **4256 µs**. The synchronization header (preamble + SFD) is 10 symbols (160 µs).

#### Other PHY Families

| PHY family | Highlights |
| --- | --- |
| SUN (802.15.4g) | Sub-GHz and 2.4 GHz options using MR-FSK, MR-OFDM, and MR-O-QPSK. Frames up to 2047 bytes with an optional 32-bit FCS; data rates from tens of kb/s into the Mb/s range (MR-OFDM). Used by Wi-SUN FAN. |
| UWB (802.15.4a, 4z) | Impulse-radio ranging and communication across sub-GHz, low-band, and high-band UWB channels. Provides time-of-flight ranging and, in 4z, secure ranging. |
| CSS (802.15.4a) | Chirp spread spectrum at 2.4 GHz with robust interference behavior. Rarely deployed [Inference]. |
| LECIM (802.15.4k) | Long-range, low-rate DSSS and FSK for infrastructure monitoring. |
| TVWS, MBAN, CMB, PRES | Regulatory or application-specific PHYs. |

#### Receiver and Transmitter Requirements

- **Minimum receiver sensitivity:** −85 dBm (2.4 GHz O-QPSK) and −92 dBm (sub-GHz BPSK), measured at a packet error rate below 1% for a 20-byte PSDU. Commercial silicon commonly exceeds these figures by 5–15 dB [Inference: datasheet-dependent].
- **Transmit power:** devices must be capable of at least −3 dBm. Regional rules cap the maximum.
- **Energy Detection (ED):** an average RSSI measured over 8 symbol periods and mapped linearly to 0–255.
- **Link Quality Indication (LQI):** an integer from 0 to 255 characterizing received signal quality, with implementation-defined computation (energy, SNR estimate, or chip-correlation error).
- **Clear Channel Assessment (CCA) modes:**
  - Mode 1: energy above threshold.
  - Mode 2: carrier sense only.
  - Mode 3: carrier sense with energy above threshold (AND or OR).
  - The ED threshold is at most 10 dB above the receiver sensitivity (about −75 dBm at 2.4 GHz).

#### Link Budget

Free-space path loss:

$$FSPL(\text{dB}) = 20\log_{10}\left(\frac{4\pi d f}{c}\right)$$

At $d=1$ m this is about **31.2 dB at 868 MHz** and **40.2 dB at 2.44 GHz**. Sub-GHz bands therefore have about 9 dB less path loss, before considering environmental factors. Real environments use the log-distance model:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\left(\frac{d}{d_0}\right)$$

with $n=2$ in free space and roughly 2.5–4 in obstructed industrial sites [Inference: site-dependent].

**Example** [Inference: illustrative values]

- **2.4 GHz link:** Tx = 0 dBm, Rx sensitivity = −95 dBm, 0 dBi antennas, and 15 dB fade margin. The usable path loss is $95 - 15 = 80$ dB. For $n=3$: $30\log_{10}(d) = 80 - 40.2 = 39.8$, so $d \approx 21$ m. In free space ($n=2$): $d \approx 98$ m.
- **868 MHz link:** Tx = +10 dBm, Rx sensitivity = −100 dBm, and 15 dB margin. The usable path loss is 95 dB. For $n=3$: $30\log_{10}(d) = 95 - 31.2 = 63.8$, so $d \approx 134$ m.

### MAC Sublayer

#### Device Roles and Topologies

| Term | Meaning |
| --- | --- |
| **Full-Function Device (FFD)** | Can act as a coordinator, route frames, and talk to any device |
| **Reduced-Function Device (RFD)** | Simple end node that talks only to an FFD |
| **Coordinator** | An FFD that provides synchronization (beacons) and association services |
| **PAN Coordinator** | The principal coordinator of a PAN; chooses the PAN ID |

```mermaid
flowchart TB
    subgraph STAR["Star topology"]
        PC["PAN Coordinator"] --- D1["Device"]
        PC --- D2["Device"]
        PC --- D3["Device"]
    end
    subgraph P2P["Peer-to-peer (mesh or cluster tree)"]
        C0["PAN Coordinator"] --- C1["Coordinator FFD"]
        C0 --- C2["Coordinator FFD"]
        C1 --- C2
        C1 --- L1["RFD"]
        C2 --- L2["RFD"]
        C2 --- L3["RFD"]
    end
```

The standard supports star and peer-to-peer topologies. Multi-hop routing in peer-to-peer topologies is defined by upper layers.

#### Timing Constants (2.4 GHz PHY, symbol = 16 µs)

| Constant | Symbols | Time |
| --- | --- | --- |
| `aUnitBackoffPeriod` | 20 | 320 µs |
| `aCCATime` | 8 | 128 µs |
| `aTurnaroundTime` (RX↔TX) | 12 | 192 µs |
| `aBaseSlotDuration` | 60 | 960 µs |
| `aNumSuperframeSlots` | 16 slots | — |
| `aBaseSuperframeDuration` | 960 | 15.36 ms |
| `macAckWaitDuration` | 54 | 864 µs |
| `macSIFSPeriod` (frames up to 18 bytes) | 12 | 192 µs |
| `macLIFSPeriod` (longer frames) | 40 | 640 µs |
| `aMinCAPLength` | 440 | 7.04 ms |
| `macResponseWaitTime` | $32 \times 960$ | 491.52 ms |

Default CSMA-CA parameters: `macMinBE = 3`, `macMaxBE = 5`, `macMaxCSMABackoffs = 4`, `macMaxFrameRetries = 3`.

#### MAC Frame Format

| Field | Size | Notes |
| --- | --- | --- |
| Frame Control | 2 bytes | See bit layout below |
| Sequence Number | 0 or 1 byte | Omitted if sequence number suppression is set (frame version 2) |
| Destination PAN ID | 0 or 2 bytes |  |
| Destination Address | 0, 2, or 8 bytes | Short (16-bit) or extended (64-bit EUI-64) |
| Source PAN ID | 0 or 2 bytes | Omitted when PAN ID compression applies |
| Source Address | 0, 2, or 8 bytes |  |
| Auxiliary Security Header | 0, 5, 6, 10, or 14 bytes | Present when Security Enabled = 1 |
| Information Elements | Variable | Frame version 2 only |
| Payload | Variable |  |
| FCS | 2 bytes (4 bytes in some PHYs) | CRC-16-ITU-T, polynomial $x^{16}+x^{12}+x^{5}+1$ |

**Frame Control bit layout**

| Bits | Field | Meaning |
| --- | --- | --- |
| 0–2 | Frame Type | 0 Beacon, 1 Data, 2 Acknowledgment, 3 MAC Command, 5 Multipurpose, 6 Fragment, 7 Extended |
| 3 | Security Enabled | Auxiliary Security Header present |
| 4 | Frame Pending | Sender has more data for the recipient |
| 5 | Acknowledgment Request (AR) | Recipient must send an acknowledgment |
| 6 | PAN ID Compression | Source PAN ID omitted when it equals the destination PAN ID |
| 8 | Sequence Number Suppression |  |
| 9 | IE Present | Information Elements follow the header |
| 10–11 | Destination Addressing Mode | 00 none, 10 short, 11 extended |
| 12–13 | Frame Version | 00 = 2003, 01 = 2006, 10 = 2015 and later |
| 14–15 | Source Addressing Mode | 00 none, 10 short, 11 extended |

Special addresses: broadcast short address `0xFFFF`, broadcast PAN ID `0xFFFF`, and short address `0xFFFE`, which means the device has no short address and uses its extended address.

The maximum header is 23 bytes (extended addresses and both PAN IDs), plus the 2-byte FCS, giving the 25-byte `aMaxFrameOverhead` and a 102-byte unsecured payload ceiling.

**Example**

A data frame from short address `0x0001` to `0x0002` in PAN `0x1234`, with sequence number `0x2A`, acknowledgment requested, and PAN ID compression enabled:

- Frame Control: type = 1, AR = 1, compression = 1, destination mode = 10, source mode = 10 gives `0x8861`, which is transmitted little-endian as `61 88`.
- Bytes on the wire: `61 88 2A 34 12 02 00 01 00 DE AD BE EF <FCS low> <FCS high>`.

All multi-byte fields are transmitted least-significant byte first.

#### Frame Types and MAC Commands

| Frame type | Purpose |
| --- | --- |
| Beacon | Synchronization, superframe description, pending-address list, GTS allocations |
| Data | Upper-layer payload |
| Acknowledgment (immediate) | 5 bytes: Frame Control (2), Sequence Number (1), FCS (2). Not subject to CSMA-CA. |
| MAC Command | Network management |

| Command ID | Command |
| --- | --- |
| `0x01` | Association Request |
| `0x02` | Association Response |
| `0x03` | Disassociation Notification |
| `0x04` | Data Request (poll) |
| `0x05` | PAN ID Conflict Notification |
| `0x06` | Orphan Notification |
| `0x07` | Beacon Request |
| `0x08` | Coordinator Realignment |
| `0x09` | GTS Request |

#### Channel Access: CSMA-CA

Non-beacon-enabled networks use **unslotted CSMA-CA**, with a single CCA per attempt. Beacon-enabled networks use **slotted CSMA-CA**, where backoff boundaries align to the superframe slot grid and two consecutive idle CCAs (contention window `CW = 2`) are required.

```mermaid
flowchart TD
    A["Init: NB=0, BE=macMinBE, CW=2 if slotted"] --> B["Wait random 0 to 2^BE - 1 backoff periods"]
    B --> C["Perform CCA"]
    C -->|"Channel idle"| D{"Slotted mode?"}
    C -->|"Channel busy"| G["NB=NB+1, BE=min(BE+1, macMaxBE), CW=2"]
    D -->|"No"| H["Transmit frame"]
    D -->|"Yes"| E{"CW after decrement"}
    E -->|"CW is 0"| H
    E -->|"CW above 0"| C
    G --> I{"NB above macMaxCSMABackoffs?"}
    I -->|"Yes"| J["Report CHANNEL_ACCESS_FAILURE"]
    I -->|"No"| B
```

The backoff delay is uniformly distributed over $[0,\,2^{BE}-1]$ unit backoff periods.

#### Acknowledgment and Retransmission

- If AR = 1, the receiver sends an immediate acknowledgment `aTurnaroundTime` (192 µs at 2.4 GHz) after the end of the frame, with no CCA.
- The sender waits `macAckWaitDuration` (54 symbols, 864 µs at 2.4 GHz). If no acknowledgment arrives, it retries up to `macMaxFrameRetries` times, with each retry going through CSMA-CA again.
- If all retries fail, the MAC reports `NO_ACK`.
- Frames of 18 bytes or less are followed by a SIFS (12 symbols), and longer frames by a LIFS (40 symbols).

Reliability under independent per-attempt loss probability $p$ and $R$ retries:

$$P_{success} = 1 - p^{\,R+1}$$

**Example**

For $p=0.2$ and $R=3$: $P_{success} = 1 - 0.2^{4} = 0.9984$. Over 5 hops: $0.9984^{5} \approx 0.992$. Independence is a strong assumption, since burst interference (for example from Wi-Fi) correlates retries and lowers real success rates.

#### Beacon-Enabled Superframe

A PAN coordinator transmits periodic beacons that bound a **superframe** of 16 equal slots, optionally followed by an inactive period during which all devices may sleep.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" font-family="sans-serif" font-size="12">
<title>Beacon-Enabled Superframe (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">Beacon-Enabled Superframe (svg_diagram)</text>
<line x1="40" y1="62" x2="700" y2="62" stroke="#374151" stroke-width="2" />
<line x1="40" y1="55" x2="40" y2="69" stroke="#374151" stroke-width="2" />
<line x1="700" y1="55" x2="700" y2="69" stroke="#374151" stroke-width="2" />
<text x="370" y="50" text-anchor="middle" fill="#111111">Beacon Interval BI = 960 symbols x 2^BO</text>
<line x1="40" y1="102" x2="616" y2="102" stroke="#374151" stroke-width="2" />
<line x1="40" y1="95" x2="40" y2="109" stroke="#374151" stroke-width="2" />
<line x1="616" y1="95" x2="616" y2="109" stroke="#374151" stroke-width="2" />
<text x="328" y="90" text-anchor="middle" fill="#111111">Superframe Duration SD = 960 symbols x 2^SO (16 slots)</text>
<rect x="40" y="120" width="36" height="50" fill="#fee2e2" stroke="#b91c1c" />
<text x="58" y="150" text-anchor="middle" fill="#111111" font-weight="bold">B</text>
<rect x="76" y="120" width="324" height="50" fill="#dcfce7" stroke="#15803d" />
<text x="238" y="150" text-anchor="middle" fill="#111111" font-weight="bold">CAP (slotted CSMA-CA)</text>
<rect x="400" y="120" width="72" height="50" fill="#dbeafe" stroke="#1d4ed8" />
<text x="436" y="150" text-anchor="middle" fill="#111111">GTS 1</text>
<rect x="472" y="120" width="72" height="50" fill="#dbeafe" stroke="#1d4ed8" />
<text x="508" y="150" text-anchor="middle" fill="#111111">GTS 2</text>
<rect x="544" y="120" width="72" height="50" fill="#dbeafe" stroke="#1d4ed8" />
<text x="580" y="150" text-anchor="middle" fill="#111111">GTS 3</text>
<rect x="616" y="120" width="84" height="50" fill="#f3f4f6" stroke="#6b7280" stroke-dasharray="5 4" />
<text x="658" y="150" text-anchor="middle" fill="#111111">Inactive</text>
<text x="58" y="186" text-anchor="middle" fill="#111111" font-size="10">0</text>
<text x="94" y="186" text-anchor="middle" fill="#111111" font-size="10">1</text>
<text x="130" y="186" text-anchor="middle" fill="#111111" font-size="10">2</text>
<text x="166" y="186" text-anchor="middle" fill="#111111" font-size="10">3</text>
<text x="202" y="186" text-anchor="middle" fill="#111111" font-size="10">4</text>
<text x="238" y="186" text-anchor="middle" fill="#111111" font-size="10">5</text>
<text x="274" y="186" text-anchor="middle" fill="#111111" font-size="10">6</text>
<text x="310" y="186" text-anchor="middle" fill="#111111" font-size="10">7</text>
<text x="346" y="186" text-anchor="middle" fill="#111111" font-size="10">8</text>
<text x="382" y="186" text-anchor="middle" fill="#111111" font-size="10">9</text>
<text x="418" y="186" text-anchor="middle" fill="#111111" font-size="10">10</text>
<text x="454" y="186" text-anchor="middle" fill="#111111" font-size="10">11</text>
<text x="490" y="186" text-anchor="middle" fill="#111111" font-size="10">12</text>
<text x="526" y="186" text-anchor="middle" fill="#111111" font-size="10">13</text>
<text x="562" y="186" text-anchor="middle" fill="#111111" font-size="10">14</text>
<text x="598" y="186" text-anchor="middle" fill="#111111" font-size="10">15</text>
<line x1="400" y1="204" x2="616" y2="204" stroke="#1d4ed8" stroke-width="2" />
<text x="508" y="222" text-anchor="middle" fill="#111111">CFP (contention-free period)</text>
<text x="360" y="252" text-anchor="middle" fill="#111111" font-size="11">Slot 0 carries the beacon. GTS allocations (up to 7) are taken from the end of the active portion.</text>
</svg>

Timing relationships (with $0 \le SO \le BO \le 14$):

$$BI = aBaseSuperframeDuration \times 2^{BO}, \qquad SD = aBaseSuperframeDuration \times 2^{SO}$$



$$\text{Duty cycle} = \frac{SD}{BI} = 2^{SO-BO}$$

**Example** (2.4 GHz)

- $BO=6$, $SO=2$: $BI = 15.36\ \text{ms} \times 64 = 983.04$ ms and $SD = 15.36\ \text{ms} \times 4 = 61.44$ ms.
- The slot duration is $61.44/16 = 3.84$ ms and the active duty cycle is $2^{-4} = 6.25\%$.
- The maximum $BI$ ($BO=14$) is $15.36\ \text{ms} \times 16384 \approx 251.7$ s.

Beacon frame content: header, a 16-bit Superframe Specification (BO, SO, final CAP slot, battery-life-extension flag, PAN coordinator flag, association-permit flag), GTS fields, pending-address lists (so sleeping devices learn whether to poll), an optional beacon payload, and the FCS. Beacon-enabled mode is optional, and many commercial stacks implement only non-beacon operation [Inference].

#### Guaranteed Time Slots (GTS)

- The PAN coordinator can allocate up to **7 GTSs** in the contention-free period (CFP), each spanning one or more superframe slots and assigned to one device in a transmit or receive direction.
- The contention access period (CAP) must remain at least `aMinCAPLength` (440 symbols).
- GTS provides slot-level exclusivity within a single PAN, but it does not offer channel hopping, multi-hop scheduling, or interference immunity. These gaps motivated TSCH.

#### Network Formation and Association

Scan types: **energy detect** (channel survey), **active** (send Beacon Requests), **passive** (listen for beacons), and **orphan** (locate the previous coordinator). Scan time per channel is:

$$T_{scan} = aBaseSuperframeDuration \times (2^{n}+1)\ \text{symbols}$$

**Example**

For $n=4$ over all 16 channels at 2.4 GHz: each channel takes $960 \times 17 = 16320$ symbols = 261.12 ms, so the full scan takes about **4.18 s**.

```mermaid
sequenceDiagram
    participant D as Device
    participant C as Coordinator
    D->>C: Beacon Request (broadcast MAC command, active scan)
    C-->>D: Beacon (PAN ID, association permit, superframe spec)
    D->>C: Association Request (capability information)
    C-->>D: ACK (frame pending set)
    Note over D,C: Device waits macResponseWaitTime
    D->>C: Data Request (poll)
    C-->>D: ACK
    C->>D: Association Response (assigned short address, status)
    D-->>C: ACK
```

#### Indirect Transmission

Coordinators queue frames for sleeping devices. In beacon-enabled mode the beacon lists pending addresses. In non-beacon mode a device wakes periodically and sends a **Data Request**. The coordinator replies with an acknowledgment whose Frame Pending bit indicates whether data follows. Queued frames expire after `macTransactionPersistenceTime`. The poll interval and persistence time together bound latency and queue memory for sleepy devices.

#### Service Primitives

| SAP / primitive | Function |
| --- | --- |
| `MCPS-DATA.request/confirm/indication` | Transmit and receive MAC service data units |
| `MCPS-PURGE` | Remove a queued indirect transaction |
| `MLME-SCAN` | ED, active, passive, and orphan scans |
| `MLME-ASSOCIATE`, `MLME-DISASSOCIATE` | Join and leave a PAN |
| `MLME-START` | Start a PAN or begin sending beacons |
| `MLME-POLL`, `MLME-SYNC` | Retrieve pending data; track beacons |
| `MLME-GTS` | Request or release a GTS |
| `MLME-GET/SET`, `MLME-RESET` | Read and write PAN Information Base attributes |
| `PD-DATA`, `PLME-CCA`, `PLME-ED`, `PLME-SET-TRX-STATE` | PHY data and radio control |
| `MLME-SET-SLOTFRAME`, `MLME-SET-LINK`, `MLME-TSCH-MODE` | TSCH schedule and mode configuration |

Representative status codes include `SUCCESS (0x00)`, `CHANNEL_ACCESS_FAILURE (0xE1)`, `FRAME_TOO_LONG (0xE5)`, `NO_ACK (0xE9)`, `NO_BEACON (0xEA)`, and `TRANSACTION_EXPIRED (0xF0)`. Verify against the revision in use.

### MAC Security

The MAC provides frame-level security based on **AES-128 CCM*** (counter mode with CBC-MAC, extended to allow encryption-only and authentication-only operation).

| Security level | Encryption | Integrity (MIC length) |
| --- | --- | --- |
| 0 | No | None |
| 1 | No | MIC-32 |
| 2 | No | MIC-64 |
| 3 | No | MIC-128 |
| 4 | Yes | None (encryption only; no integrity) |
| 5 | Yes | MIC-32 |
| 6 | Yes | MIC-64 |
| 7 | Yes | MIC-128 |

- **Auxiliary Security Header:** Security Control (1 byte: level, key identifier mode, frame-counter suppression, ASN-in-nonce), Frame Counter (4 bytes), and an optional Key Identifier (0, 1, 5, or 9 bytes depending on key identifier mode 0–3).
- **Nonce (13 bytes):** source extended address (8) + frame counter (4) + security level (1). With TSCH, the 5-byte Absolute Slot Number can replace the frame counter in the nonce.
- **Replay protection:** receivers track the last-seen frame counter per source and key and reject non-increasing values.
- **Overhead:** at security level 7 with implicit key identification, the overhead is 5 + 16 = 21 bytes. The worst-case payload is therefore $127 - 25 - 21 = 81$ bytes.

**Key Points**

- The standard does **not** define key establishment, distribution, or rotation. Upper layers (Zigbee Trust Center, Thread commissioning, 6TiSCH join protocols) or IEEE 802.15.9 provide it.
- Immediate acknowledgment frames carry no authentication, so ACK spoofing is possible. Enhanced acknowledgments (frame version 2) can be secured.
- A reused (key, nonce) pair breaks CCM* confidentiality and integrity. Persist frame counters across reboots and re-key before the 32-bit counter wraps.
- Network-wide shared keys mean compromising one node exposes the whole network. Prefer per-link or per-group keys where the upper layer allows.
- Level 4 (encrypt-only) offers no integrity and is a poor choice for control traffic.
- Jamming and PHY-level attacks are outside the scope of MAC security. Use channel hopping and monitoring for resilience.

### MAC Enhancements (802.15.4e)

| Mode | Purpose |
| --- | --- |
| **TSCH** (Time-Slotted Channel Hopping) | Synchronized TDMA with per-slot channel hopping for deterministic, interference-resilient industrial networks |
| **DSME** (Deterministic and Synchronous Multi-channel Extension) | Multi-superframe structure with multi-channel GTS allocation |
| **LLDN** (Low-Latency Deterministic Network) | Star-topology, ultra-short-slot networks for factory automation |
| **CSL / RIT** | Coordinated Sampled Listening and Receiver-Initiated Transmission, low-energy asynchronous operation without beacons |
| **Enhanced Beacons, Information Elements** | Extensible headers and payload elements for advertising schedules and synchronization |
| **Fast Association (FastA), BLINK, AMCA** | Reduced-time association, active RFID blink frames, and multi-channel adaptation |

#### TSCH Operation

A **slotframe** is a repeating group of timeslots. A **link** (cell) is a (timeslot, channel offset) pair assigned a direction (transmit, receive, or both) and flags (shared, timekeeping). The channel used in a cell varies with time:

$$\text{channel} = \text{HoppingSequence}\left[(ASN + \text{channelOffset}) \bmod N_{seq}\right]$$

where $ASN$ (Absolute Slot Number) is a 5-byte counter of timeslots since network start and $N_{seq}$ is the hopping sequence length.

**Example**

Hopping sequence `[15, 25, 26, 20]` ($N_{seq}=4$), channel offset 1:

- At $ASN=10$: $(10+1) \bmod 4 = 3$, so channel 20.
- At $ASN=11$: $(11+1) \bmod 4 = 0$, so channel 15.

If the slotframe length and $N_{seq}$ are coprime (for example 5 and 4), a given cell visits every channel in the sequence over time.

**Default timeslot template (10 ms slot, key values)**

| Parameter | Value |
| --- | --- |
| `TsTxOffset` | 2120 µs |
| `TsRxOffset` | 1120 µs |
| `TsRxWait` | 2200 µs (receiver listens ±1100 µs around the expected arrival) |
| `TsRxAckDelay` / `TsTxAckDelay` | 800 µs / 1000 µs |
| `TsMaxTx` | 4256 µs (a 133-byte PPDU) |
| `TsMaxAck` | 2400 µs |
| `TsTimeslotLength` | 10 000 µs |

Template values should be confirmed against the revision in use.

**Time synchronization**

Nodes join by listening for **Enhanced Beacons (EBs)** that carry the ASN, slotframe, and hopping information. They then correct drift using the time-correction information in received acknowledgments, or by keep-alive frames. With relative crystal drift $\Delta$ (ppm) and a guard time $T_{guard}$:

$$t_{sync,max} = \frac{T_{guard}}{\Delta \times 10^{-6}}$$

**Example**

With ±20 ppm crystals on both sides (40 ppm relative) and the default ±1100 µs guard: $t_{sync,max} = 1100\ \mu s / (40\times10^{-6}) = 27.5$ s. Keep-alive or traffic intervals must stay well under this value.

**Example slotframe** (5 timeslots × 10 ms = 50 ms; each link is a dedicated cell except the shared one)

| Timeslot | Channel offset | Link | Type |
| --- | --- | --- | --- |
| 0 | 0 | EB / join / broadcast | Shared |
| 1 | 1 | Node A to Node B | Dedicated |
| 2 | 2 | Node C to Node B | Dedicated |
| 3 | 1 | Node B to Gateway | Dedicated |
| 4 | 2 | Node B to Gateway (retry) | Dedicated |

Worst-case per-hop latency is roughly one slotframe (50 ms here). Schedule management (which cells exist, and for whom) is **not** defined by the MAC. It is provided by a centralized network manager (WirelessHART, ISA100.11a), a distributed protocol (6TiSCH 6top), or static provisioning.

**Key Points**

- TSCH improves reliability by decorrelating consecutive retransmissions across channels, which counters narrowband and Wi-Fi interference.
- Deterministic cell allocation removes contention for dedicated links and supports bounded latency, subject to schedule design and link quality.
- Radio duty cycle is approximately the fraction of active cells, so low-rate sensors can achieve very low duty cycles.
- TSCH requires tight time synchronization, and clock-tree or time-source failures need explicit handling.

### Adaptation to IP and Upper Layers

**6LoWPAN** adapts IPv6 to 802.15.4. IPv6 requires a minimum link MTU of 1280 bytes, while an 802.15.4 frame carries at most 102 bytes of payload (81 with maximum security). 6LoWPAN therefore adds three mechanisms:

- **Header compression (IPHC, NHC):** compresses IPv6 and UDP headers to a few bytes using link-local context.
- **Fragmentation and reassembly:** splits datagrams across multiple frames.
- **Mesh addressing:** supports link-layer forwarding (mesh-under) as an option; route-over with RPL is more common.

| Stack | Typical composition |
| --- | --- |
| Thread | 802.15.4 (2.4 GHz) / 6LoWPAN / IPv6 / UDP / CoAP; MLE for mesh link establishment |
| 6TiSCH | 802.15.4 TSCH / 6top / 6LoWPAN / RPL / UDP / CoAP |
| Zigbee PRO | 802.15.4 / Zigbee NWK (mesh routing) / APS / device profiles |
| WirelessHART | 802.15.4 PHY / TDMA data link / graph routing / HART commands |
| Wi-SUN FAN | 802.15.4g/e SUN PHYs / 6LoWPAN / RPL / IPv6 |

### Performance Analysis

#### Single-Link Throughput (Unslotted CSMA-CA, Acknowledged, 2.4 GHz)

Per-frame cycle = mean initial backoff + CCA + RX→TX turnaround + frame time + acknowledgment exchange + IFS.

**Example** [Inference: idealized single link, no retries, no contention]

Full-length frame (PSDU = 127 bytes, 116-byte payload with 9-byte header and 2-byte FCS):

- Mean backoff: $\frac{2^{3}-1}{2}\times320 = 1120$ µs
- CCA: 128 µs, turnaround: 192 µs
- Data frame: $(6+127)\times32 = 4256$ µs
- Acknowledgment: 192 + 352 = 544 µs
- LIFS: 640 µs
- Cycle: $1120+128+192+4256+544+640 = 6880$ µs
- Throughput: $\frac{116\times8}{6880\ \mu s} \approx$ **135 kb/s**

Small frames (20-byte payload, PSDU = 31 bytes): the data frame takes 1184 µs, the cycle is 3808 µs, and throughput falls to $\frac{160}{3808\ \mu s} \approx$ **42 kb/s**. Fixed per-frame overhead dominates small payloads.

Multi-hop chains sharing one channel lose further throughput because of intra-path interference. A drop to roughly one-third of single-hop capacity beyond three hops is a common rule of thumb [Inference].

#### Energy Model

$$I_{avg} = I_{sleep} + \frac{\sum Q_{event}}{T_{period}}$$

**Example** [Inference: illustrative currents: Tx 25 mA, Rx 20 mA, sleep 1.5 µA]

Uplink of a 30-byte PSDU (PPDU = 36 bytes, 1152 µs) with CCA and acknowledgment reception:

- Tx: $25\ \text{mA}\times1.152\ \text{ms} = 28.8\ \mu C$
- CCA + turnaround (320 µs in Rx): $6.4\ \mu C$
- Acknowledgment reception (544 µs in Rx): $10.9\ \mu C$
- Total ≈ 46.1 µC per report. At one report per 60 s the average current is $1.5 + 0.77 \approx 2.3\ \mu A$.

If the same node also **polls its parent every 1 s** with a Data Request (PSDU 12 bytes, PPDU 18 bytes, 576 µs):

- Per poll: $14.4 + 6.4 + 10.9 \approx 31.7\ \mu C$, giving about 31.7 µA. The average current is then roughly **34 µA**, about 15 times higher than the uplink-only case.
- With 1000 mAh of usable capacity, lifetime is about $1000\ \text{mAh}/34\ \mu A \approx 29{,}400$ h (about 3.4 years), versus a lifetime limited by battery self-discharge in the uplink-only case.

Poll interval, not payload size, is typically the dominant energy lever for sleepy end devices. Real cells must also supply the Tx pulse current, which limits the choice of battery chemistry.

#### Determinism and Latency

- **CSMA-CA (non-beacon):** latency is bounded only statistically. Under load it grows with backoff, retries, and collisions.
- **Beacon-enabled with GTS:** bounded for GTS devices within a single PAN, but no channel diversity.
- **TSCH:** bounded by the schedule (per-hop latency ≤ slotframe length for a dedicated cell), subject to retransmission cells and synchronization.

### Coexistence and RF Design

- **Wi-Fi overlap (2.4 GHz):** each 20 MHz Wi-Fi channel covers about four 802.15.4 channels. Wi-Fi channels 1, 6, and 11 overlap 802.15.4 channels 11–14, 16–19, and 21–24 respectively. Channels **15, 20, 25, and 26** usually sit between the Wi-Fi channels most commonly used. Verify with an on-site spectrum survey.
- **Other 2.4 GHz users:** Bluetooth/BLE, microwave ovens, and wireless video links affect the band. 802.15.4 has no adaptive frequency hopping in non-TSCH modes, so single-channel networks are vulnerable to persistent interferers.
- **Mitigations:** channel survey before deployment, channel blacklisting, TSCH hopping, sub-GHz operation for obstructed or long links, and separation between Wi-Fi access points and 802.15.4 devices.
- **Metallic environments:** multipath fading, shadowing from machinery, and enclosure losses require antenna diversity or careful placement, and a fade margin of 10–20 dB.
- **Sub-GHz duty-cycle rules:** regional rules (for example duty-cycle and power limits in the European 868 MHz band, FCC Part 15 frequency-hopping or digital-modulation rules in the 902–928 MHz band) constrain network behavior. Confirm the current regulations for the deployment region.
- **Certification:** radio approval (FCC Part 15.247, ETSI EN 300 328 for 2.4 GHz, ETSI EN 300 220 for sub-GHz SRDs) plus any stack certification (Zigbee, Thread, WirelessHART registration).
- **Hazardous areas:** ATEX/IECEx rules limit RF and stored energy. Consult the applicable standard before deploying in classified zones.

**Comparison with other wireless technologies**

| Technology | Band | Peak PHY rate | Max frame / payload | Medium access | Typical topology |
| --- | --- | --- | --- | --- | --- |
| IEEE 802.15.4 | 868/915 MHz, 2.4 GHz | 20 kb/s–250 kb/s (SUN higher) | 127-byte PSDU (2047 for SUN) | CSMA-CA, GTS, TSCH | Star, mesh |
| Bluetooth Low Energy (short-range 2.4 GHz standard for low-power devices) | 2.4 GHz | 125 kb/s–2 Mb/s | Up to 251 bytes per link-layer packet | Connection events, advertising | Star, mesh |
| IEEE 802.11 (Wi-Fi) | 2.4 / 5 / 6 GHz | Hundreds of Mb/s and above | Large MPDUs (thousands of bytes) | Contention-based (EDCA) | Infrastructure (star) |
| LoRaWAN | Sub-GHz | 0.3–50 kb/s | Tens to ~250 bytes | ALOHA-like | Star-of-stars |

### Implementation Examples

#### Linux IEEE 802.15.4 Stack (wpan-tools and 6LoWPAN)

```bash
# Requires wpan-tools and a Linux ieee802154 driver (or the software-simulated mac802154_hwsim)
sudo modprobe mac802154_hwsim          # optional: creates simulated radios
iwpan dev                              # list wpan interfaces
sudo ip link set wpan0 down
sudo iwpan dev wpan0 set pan_id 0xbeef
sudo iwpan dev wpan0 set short_addr 0x0001
sudo iwpan phy phy0 set channel 0 26   # page 0, channel 26
sudo ip link add link wpan0 name lowpan0 type lowpan
sudo ip link set wpan0 up
sudo ip link set lowpan0 up
ip -6 addr show dev lowpan0
```

Interface and PHY names (`wpan0`, `phy0`) vary by system, and driver capabilities (for example, channel and power settings) differ by radio hardware and kernel version.

#### Python: Build a Data Frame with FCS

```python
import struct

def fcs16(data: bytes) -> int:
    """CRC-16/KERMIT (reflected polynomial 0x8408, init 0), used for the 802.15.4 16-bit FCS."""
    crc = 0x0000
    for byte in data:
        crc ^= byte
        for _ in range(8):
            crc = ((crc >> 1) ^ 0x8408) if (crc & 1) else (crc >> 1)
    return crc

assert fcs16(b"123456789") == 0x2189   # standard CRC-16/KERMIT check value

def data_frame(seq: int, pan: int, dst: int, src: int,
               payload: bytes, ack_req: bool = True) -> bytes:
    fc = 0x0001                  # frame type = Data
    if ack_req:
        fc |= 1 << 5             # acknowledgment request
    fc |= 1 << 6                 # PAN ID compression
    fc |= 0b10 << 10             # destination addressing mode: short
    fc |= 0b10 << 14             # source addressing mode: short
    mhr = struct.pack("<HBHHH", fc, seq & 0xFF, pan, dst, src)
    body = mhr + payload
    return body + struct.pack("<H", fcs16(body))

frame = data_frame(0x2A, 0x1234, 0x0002, 0x0001, bytes.fromhex("DEADBEEF"))
print(len(frame), frame.hex(" "))
```

**Output**

```text
15 61 88 2a 34 12 02 00 01 00 de ad be ef <fcs_lo> <fcs_hi>
```

The final two bytes are the computed FCS (transmitted low byte first). The frame is 15 bytes: a 9-byte header, 4 bytes of payload, and the 2-byte FCS.

#### Wireshark Capture and Analysis

- Capture with an 802.15.4 sniffer (for example, nRF52840-based or TI CC26xx/CC13xx-based sniffer firmware) on the PAN's channel. Wireshark decodes frames with its IEEE 802.15.4 dissector.
- Network-forwarded captures commonly use the ZigBee Encapsulation Protocol (ZEP) over UDP port 17754.
- Useful display filters: `wpan.frame_type == 1` (data frames), `wpan.fcs_ok == 0` (bad FCS), `wpan.src16 == 0x0001`. Field names can vary slightly across Wireshark versions.
- To decode secured frames, add the network key under Wireshark's IEEE 802.15.4 protocol preferences (decryption keys).

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Frequent `NO_ACK` | Weak link, hidden node, interference | Inspect LQI/RSSI, run an ED scan, change channel or add a router |
| `CHANNEL_ACCESS_FAILURE` | Busy channel (Wi-Fi), too much traffic | Move to a quieter channel, reduce traffic, check CCA threshold |
| Losses concentrated on channels 11–14, 16–19, 21–24 | Wi-Fi overlap | Use 15/20/25/26 or TSCH hopping |
| Oversized payload errors (`FRAME_TOO_LONG`) | Payload exceeds 127-byte PSDU | Use 6LoWPAN fragmentation or shrink the payload |
| Secured frames dropped (counter error) | Frame counter reset after reboot | Persist the counter in non-volatile memory |
| Sleepy devices miss data | Poll interval longer than transaction persistence time | Shorten the poll interval or lengthen persistence |
| TSCH node desynchronizes | Drift exceeds guard time, time-source loss | Reduce keep-alive period, verify the time parent |
| Join failures | Association permit off, channel mask or PAN ID mismatch | Check coordinator settings and scan parameters |

### Design Checklist

- Choose the band by range and regulation: sub-GHz for range and penetration, 2.4 GHz for global availability and higher rate.
- Plan channels with an on-site spectrum survey, and avoid persistent Wi-Fi overlap.
- Use TSCH or an equivalent hopping MAC for any traffic with latency or reliability targets, and avoid depending on single-channel CSMA-CA.
- Size payloads against the 127-byte frame and security overhead.
- Select poll intervals and report rates from the energy budget.
- Enable CCM* with MIC (levels 5–7) on all production traffic, and use per-device or per-group keys where possible.
- Persist security frame counters and use a robust key management scheme.
- Budget a 10–20 dB fade margin and verify antenna placement in the final enclosure.
- Keep safety-critical functions on certified safety protocols, because 802.15.4 provides no functional-safety layer on its own.
- Complete regional radio certification and the applicable stack certification.

**Conclusion**

IEEE 802.15.4 defines the PHY and MAC foundation for low-power, low-rate industrial wireless networks. Its 2.4 GHz O-QPSK PHY, small frames, CSMA-CA, and optional beacon-enabled mode cover simple sensor networks, while the TSCH enhancement adds the synchronization and channel diversity that process-industry networks require. Routing, addressing, key management, and application semantics come from the protocols built on top. A successful deployment combines careful RF planning, energy-aware polling or scheduling, and strong frame security.

**Related Topics**

- 6LoWPAN header compression, fragmentation, and RPL routing
- 6TiSCH architecture: 6top protocol, minimal configuration, and schedule management
- WirelessHART network manager, graph routing, and superframe design
- ISA100.11a data link layer and network architecture
- Zigbee PRO network layer, routing, and security model
- Thread networking: MLE, border routers, and commissioning
- Wi-SUN FAN and IEEE 802.15.4g SUN PHYs
- IEEE 802.15.9 key management protocol framework
- Enhanced UWB (802.15.4z) and secure ranging
- Industrial wireless site surveys and coexistence planning