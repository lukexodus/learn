## IEEE 802.15.4, Zigbee, and 6LoWPAN


### Introduction and Scope

**IEEE 802.15.4** defines the physical (PHY) and medium access control (MAC) layers for low-rate, low-power, low-cost wireless personal area networks (LR-WPANs). It does not define networking, routing, or application behavior. Other standards build on it:

- **Zigbee** adds a mesh network layer, application framework, and security architecture.
- **6LoWPAN** (IPv6 over Low-Power Wireless Personal Area Networks) adapts IPv6 to the small frames of 802.15.4, so constrained nodes can join IP networks.
- **TSCH-based industrial stacks** (WirelessHART, ISA100.11a, 6TiSCH) use the 802.15.4 PHY with a time-slotted, channel-hopping MAC for deterministic, high-reliability delivery.
- **Thread, Wi-SUN FAN, and Zigbee IP (historical)** are IP-based stacks that also build on 802.15.4.

In Cyber-Physical Systems (CPS) and Industry 4.0, these technologies cover battery-powered sensing, condition monitoring, building and plant utilities, asset tracking, and non-time-critical actuation. They are not suited to high-throughput or hard-real-time motion control.

**Key Points**

- 802.15.4 gives a 250 kbps, 127-byte-frame radio at 2.4 GHz, with sub-GHz variants (868/915 MHz and the 802.15.4g SUN PHYs).
- The MAC offers CSMA-CA (beacon-enabled or not), guaranteed time slots (GTS), AES-128 CCM* link-layer security, and (via 802.15.4e/2015) TSCH.
- Zigbee is a self-contained application-aware mesh stack. 6LoWPAN is an adaptation layer that gives native IPv6 end-to-end connectivity. They solve different problems on the same radio.
- Small frames are the central design constraint. Header compression and fragmentation exist because IPv6 requires a 1280-byte minimum MTU, while 802.15.4 frames carry at most 127 bytes.
- Reliability in industrial use comes mainly from channel diversity (TSCH hopping, Zigbee frequency agility), link-layer retransmission, and mesh redundancy, not from the PHY alone.

```mermaid
flowchart TB
    subgraph ZB["Zigbee stack"]
        Z1["Application: ZCL clusters and device profiles"]
        Z2["APS and ZDO: endpoints, binding, security"]
        Z3["Zigbee NWK: mesh routing, addressing"]
    end
    subgraph IP["6LoWPAN stack"]
        I1["Application: CoAP, MQTT-SN, OSCORE or DTLS"]
        I2["UDP or TCP"]
        I3["IPv6 with RPL routing and ND optimizations"]
        I4["6LoWPAN adaptation: IPHC, fragmentation, mesh header"]
    end
    M["IEEE 802.15.4 MAC: CSMA-CA, beacons, GTS, TSCH, AES-CCM*"]
    P["IEEE 802.15.4 PHY: 868/915 MHz, 2.4 GHz O-QPSK, SUN, UWB"]
    Z1 --> Z2 --> Z3 --> M
    I1 --> I2 --> I3 --> I4 --> M
    M --> P
```

### Standard Family and Revisions

| Item | Scope |
| --- | --- |
| IEEE 802.15.4-2003 / 2006 | Original PHY/MAC (868/915 MHz and 2.4 GHz), CSMA-CA, GTS, AES-CCM* security |
| 802.15.4a | Chirp spread spectrum (CSS) and ultra-wideband (UWB) PHYs with ranging |
| 802.15.4e-2012 | MAC amendment adding TSCH, DSME, LLDN, and other behaviors |
| 802.15.4g-2012 | Smart Utility Networks (SUN) PHYs: FSK, OFDM, O-QPSK; larger frames (up to 2047 bytes) |
| 802.15.4-2015 | Consolidated revision that folds in several earlier amendments (including 4e and 4g) |
| 802.15.4z-2020 | Enhanced UWB PHYs with secure ranging |
| 802.15.4-2020 | Later consolidated revision (check IEEE for the current text and amendment status) |

[Unverified] The exact set of amendments consolidated into each revision varies by edition. Confirm against the published standard before citing clause numbers.

### PHY Layer

#### Bands and Channels

| Band | Modulation | Chip rate | Data rate | Channels |
| --- | --- | --- | --- | --- |
| 868 MHz (Europe) | BPSK (base PHY) | 300 kchip/s | 20 kbps | 1 (channel 0) |
| 915 MHz (Americas, Australia) | BPSK (base PHY) | 600 kchip/s | 40 kbps | 10 (channels 1 to 10) |
| 2.4 GHz (global ISM) | O-QPSK with DSSS | 2 Mchip/s | 250 kbps | 16 (channels 11 to 26) |

Optional higher-rate sub-GHz PHYs (O-QPSK, ASK, and the 802.15.4g SUN PHYs) are defined, and their availability varies by revision and region.

Channel center frequencies:

$$F_c = 2405 + 5(k-11)\ \text{MHz}, \quad k = 11,\ldots,26$$



$$F_c = 906 + 2(k-1)\ \text{MHz}, \quad k = 1,\ldots,10$$

Channel 0 is centered at 868.3 MHz.

#### 2.4 GHz O-QPSK PHY Details

- Each 4-bit symbol maps to one of 16 quasi-orthogonal 32-chip pseudo-noise sequences, transmitted with half-sine pulse shaping.
- The symbol rate is 62.5 ksymbol/s, so one symbol lasts 16 µs and one byte (2 symbols) lasts 32 µs.
- The spreading gain is $10\log_{10}(32/4) = 9$ dB, which helps in noisy ISM environments.
- The standard requires a receiver sensitivity of at least -85 dBm at 2.4 GHz. Commercial radios typically do better (often around -95 dBm) [Unverified, vendor-dependent].

#### PPDU Format

| Field | Size | Notes |
| --- | --- | --- |
| Preamble | 4 bytes | All zero symbols |
| Start-of-frame delimiter (SFD) | 1 byte | Fixed pattern |
| PHY header (frame length) | 1 byte | 7-bit length; PSDU up to 127 bytes |
| PSDU (MAC frame) | up to 127 bytes | MAC header + payload + FCS |

The maximum over-the-air frame is 133 bytes, which takes $133 \times 32\ \mu\text{s} = 4.256$ ms at 250 kbps.

#### PHY Services

- **Energy detection (ED):** measures received energy in a channel, used for channel selection.
- **Link quality indication (LQI):** a per-frame quality estimate (implementation-defined mapping), commonly used as a routing input.
- **Clear channel assessment (CCA):** energy above threshold, carrier sense, or a combination, used by CSMA-CA.

#### Coexistence with Wi-Fi at 2.4 GHz

A 22 MHz Wi-Fi channel overlaps four 802.15.4 channels (5 MHz spacing).

| Wi-Fi channel | Wi-Fi span | Overlapped 802.15.4 channels |
| --- | --- | --- |
| 1 (2412 MHz) | 2401 to 2423 MHz | 11, 12, 13, 14 |
| 6 (2437 MHz) | 2426 to 2448 MHz | 16, 17, 18, 19 |
| 11 (2462 MHz) | 2451 to 2473 MHz | 21, 22, 23, 24 |

Channels **15, 20, 25, and 26** fall in the gaps between the common non-overlapping Wi-Fi channels (1, 6, 11) and are the usual choices for single-channel networks. Wi-Fi deployments using other channel plans, or wider bonded channels, change this picture, so a site survey is still required.

#### Range Estimation

A link budget for a single hop with transmit power $P_t = 0$ dBm, receiver sensitivity -95 dBm, and 0 dBi antennas gives a maximum allowable path loss of 95 dB. Reserving a 20 dB fade margin leaves 75 dB.

Free-space loss at 1 m and 2.45 GHz is $PL(d_0) = 20\log_{10}(2.45\times10^{9}) - 147.55 \approx 40.2$ dB. With a log-distance model and path loss exponent $n$:

$$d = d_0\cdot 10^{\frac{75 - 40.2}{10\,n}}$$

For $n = 3$ (obstructed indoor or factory-like conditions), $d \approx 10^{1.16} \approx 14.5$ m. For $n = 2$ (open LOS), $d \approx 55$ m. [Inference] Real ranges depend heavily on antenna, enclosure, and multipath, so treat these as planning starting points to be verified with a site survey.

### MAC Layer

#### Device Roles and Topologies

- **Full-function device (FFD):** can act as PAN coordinator, coordinator (router), or end device.
- **Reduced-function device (RFD):** end device only, talks to one FFD, minimal resources.
- **PAN coordinator:** the FFD that forms the PAN and selects the PAN ID.
- **Topologies:** star (all devices talk to the PAN coordinator), peer-to-peer (FFDs communicate directly, enabling mesh and cluster-tree), and TSCH-based multi-hop schedules.

**Addressing:** a 16-bit PAN ID, plus either a 64-bit extended address (EUI-64) or a 16-bit short address assigned by the coordinator at association.

#### MAC Frame Format

| Field | Size | Notes |
| --- | --- | --- |
| Frame control | 2 bytes | Type, security, pending, ack request, PAN ID compression, addressing modes, version |
| Sequence number | 1 byte | Matches acknowledgments |
| Addressing fields | 0 to 20 bytes | Destination/source PAN ID and address, 2 or 8 bytes per address |
| Auxiliary security header | 0 to 14 bytes | Only when security is enabled |
| Payload | variable |  |
| FCS | 2 bytes | CRC-16 with generator polynomial $x^{16}+x^{12}+x^{5}+1$ |

Frame types: beacon, data, acknowledgment, and MAC command (the 2015 revision adds multipurpose, fragment, and extended types).

**Example**

With 16-bit addresses within one PAN (PAN ID compression), the MAC header is 2 + 1 + 2 + 2 + 2 = 9 bytes, plus the 2-byte FCS, leaving $127 - 11 = 116$ bytes for payload. With 64-bit addresses for both source and destination, the header is 2 + 1 + 2 + 8 + 8 = 21 bytes plus the FCS, leaving $127 - 23 = 104$ bytes. Enabling security removes more (for example, a 5-byte auxiliary header and a 4-byte MIC for level ENC-MIC-32 costs 9 more bytes).

#### Channel Access

**Unslotted CSMA-CA** (non-beacon-enabled networks):

1. Set $NB = 0$ and $BE = macMinBE$ (default 3).
2. Wait a random number of unit backoff periods in $[0, 2^{BE}-1]$.
3. Perform CCA. If the channel is idle, transmit.
4. If busy, increment $NB$ and $BE$ (capped at $macMaxBE$, default 5). If $NB > macMaxCSMABackoffs$ (default 4), report channel access failure; otherwise repeat from step 2.

One unit backoff period is 20 symbols (320 µs at 2.4 GHz). The mean backoff at $BE = 3$ is $(2^3-1)/2 = 3.5$ periods, or 1.12 ms.

**Slotted CSMA-CA** (beacon-enabled networks) aligns backoff boundaries to the superframe slot grid and requires two consecutive idle CCAs ($CW = 2$) before transmitting.

**Retransmission:** if an acknowledgment is requested and not received within the acknowledgment wait duration (54 symbols at 2.4 GHz), the sender retries up to $macMaxFrameRetries$ times (default 3).

#### Beacon-Enabled Mode and Superframes

The PAN coordinator broadcasts periodic beacons that delimit a **superframe**:

$$BI = aBaseSuperframeDuration \cdot 2^{BO}, \qquad SD = aBaseSuperframeDuration \cdot 2^{SO}$$

with $0 \le SO \le BO \le 14$ and $aBaseSuperframeDuration = 960$ symbols (15.36 ms at 2.4 GHz). The duty cycle is $SD/BI = 2^{SO-BO}$.

The active period holds 16 equal slots. The first part is the **contention access period (CAP)**, using slotted CSMA-CA. The remainder is the **contention-free period (CFP)**, which can hold up to 7 **guaranteed time slots (GTS)** allocated to individual devices for low-latency traffic.

**Example**

With $BO = 6$ and $SO = 2$: $BI = 15.36\ \text{ms} \times 64 = 983.04$ ms, $SD = 15.36 \times 4 = 61.44$ ms, and the duty cycle is $2^{-4} = 6.25\%$. Each slot lasts $0.96 \times 4 = 3.84$ ms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" width="640" height="290" role="img">
<title>Beacon-Enabled Superframe Structure (svg_diagram)</title>
<rect x="0" y="0" width="640" height="290" fill="#ffffff" />
<g font-family="sans-serif" font-size="11" fill="#333333">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Beacon-Enabled Superframe Structure (svg_diagram)</text>
<text x="32" y="46">Beacon interval BI = aBaseSuperframeDuration x 2^BO (example: SO = BO - 2, duty cycle 25%)</text>
<rect x="32" y="56" width="144" height="26" fill="#cfe3f7" stroke="#1f4e9c" />
<text x="104" y="73" text-anchor="middle">Active period (SD)</text>
<rect x="176" y="56" width="432" height="26" fill="#eeeeee" stroke="#888888" />
<text x="392" y="73" text-anchor="middle">Inactive period (coordinator and devices may sleep)</text>
<text x="32" y="98" text-anchor="start">Beacon</text>
<text x="608" y="98" text-anchor="end">Next beacon</text>
<line x1="32" y1="82" x2="32" y2="132" stroke="#888888" stroke-dasharray="4,3" />
<line x1="176" y1="82" x2="608" y2="132" stroke="#888888" stroke-dasharray="4,3" />
<text x="32" y="124">Active period zoomed: 16 equal slots</text>
<rect x="32" y="134" width="396" height="40" fill="#cfe3f7" stroke="#1f4e9c" />
<rect x="428" y="134" width="180" height="40" fill="#fbe1c3" stroke="#b36b00" />
<rect x="32" y="134" width="14" height="40" fill="#1f4e9c" />
<text x="39" y="158" text-anchor="middle" fill="#ffffff" font-weight="bold">B</text>
<text x="240" y="158" text-anchor="middle">Contention access period (slotted CSMA-CA)</text>
<text x="518" y="158" text-anchor="middle">CFP: guaranteed time slots</text>
<line x1="68" y1="134" x2="68" y2="174" stroke="#7aa6d6" />
<line x1="104" y1="134" x2="104" y2="174" stroke="#7aa6d6" />
<line x1="140" y1="134" x2="140" y2="174" stroke="#7aa6d6" />
<line x1="176" y1="134" x2="176" y2="174" stroke="#7aa6d6" />
<line x1="212" y1="134" x2="212" y2="174" stroke="#7aa6d6" />
<line x1="248" y1="134" x2="248" y2="174" stroke="#7aa6d6" />
<line x1="284" y1="134" x2="284" y2="174" stroke="#7aa6d6" />
<line x1="320" y1="134" x2="320" y2="174" stroke="#7aa6d6" />
<line x1="356" y1="134" x2="356" y2="174" stroke="#7aa6d6" />
<line x1="392" y1="134" x2="392" y2="174" stroke="#7aa6d6" />
<line x1="464" y1="134" x2="464" y2="174" stroke="#d9a35c" />
<line x1="500" y1="134" x2="500" y2="174" stroke="#d9a35c" />
<line x1="536" y1="134" x2="536" y2="174" stroke="#d9a35c" />
<line x1="572" y1="134" x2="572" y2="174" stroke="#d9a35c" />
<text x="50" y="190" text-anchor="middle">0</text>
<text x="86" y="190" text-anchor="middle">1</text>
<text x="122" y="190" text-anchor="middle">2</text>
<text x="158" y="190" text-anchor="middle">3</text>
<text x="194" y="190" text-anchor="middle">4</text>
<text x="230" y="190" text-anchor="middle">5</text>
<text x="266" y="190" text-anchor="middle">6</text>
<text x="302" y="190" text-anchor="middle">7</text>
<text x="338" y="190" text-anchor="middle">8</text>
<text x="374" y="190" text-anchor="middle">9</text>
<text x="410" y="190" text-anchor="middle">10</text>
<text x="446" y="190" text-anchor="middle">11</text>
<text x="482" y="190" text-anchor="middle">12</text>
<text x="518" y="190" text-anchor="middle">13</text>
<text x="554" y="190" text-anchor="middle">14</text>
<text x="590" y="190" text-anchor="middle">15</text>
<text x="32" y="212">Slot index</text>
<rect x="32" y="226" width="12" height="12" fill="#cfe3f7" stroke="#1f4e9c" />
<text x="50" y="236">CAP (slots 0 to 10 here)</text>
<rect x="210" y="226" width="12" height="12" fill="#fbe1c3" stroke="#b36b00" />
<text x="228" y="236">CFP (slots 11 to 15 here, up to 7 GTSs allowed)</text>
<rect x="470" y="226" width="12" height="12" fill="#1f4e9c" />
<text x="488" y="236">Beacon transmission</text>
<text x="32" y="266">With SO = 0 at 2.4 GHz each slot lasts 0.96 ms and the active period lasts 15.36 ms.</text>
</g>
</svg>

#### Indirect Transmission and Sleepy Devices

A coordinator cannot push frames to a sleeping end device. Instead it holds the frame in a pending queue and indicates a pending frame in a beacon or in the acknowledgment to a **Data Request** command. The device wakes periodically, polls its parent with a Data Request, and receives the frame if one is pending. This is the mechanism behind battery-powered Zigbee end devices and 6LoWPAN hosts.

**Example**

A device reports once per minute, with 50 ms of radio-active time per cycle at 20 mA and about 2 µA of sleep current. The average current is $20\ \text{mA}\times 0.05/60 + 0.002\ \text{mA} \approx 18.7\ \mu\text{A}$. On a 2500 mAh cell this gives about 134,000 h (about 15 years) of ideal life. [Inference] Battery self-discharge, temperature, and peak-current limits typically cap practical life well below this ideal figure.

#### Link-Layer Security

802.15.4 specifies AES-128 in **CCM*** mode (a variant of CCM that also permits encryption-only and integrity-only operation).

| Level | Meaning |
| --- | --- |
| 0 | No security |
| 1, 2, 3 | Integrity only, MIC of 32, 64, or 128 bits |
| 4 | Encryption only |
| 5, 6, 7 | Encryption plus MIC of 32, 64, or 128 bits |

The CCM* nonce is 13 bytes: 8-byte source address, 4-byte frame counter, and 1-byte security level. The frame counter provides replay protection and must never repeat for a given key. 802.15.4 defines the frame protection but **not key management**. Key establishment and distribution are the responsibility of the upper layers (Zigbee's Trust Center, or a provisioning protocol in IP-based stacks).

### TSCH Mode (802.15.4e and 802.15.4-2015)

**Time-Slotted Channel Hopping (TSCH)** combines time-division scheduling with per-slot channel hopping. It addresses the main weaknesses of CSMA-CA in industrial settings: unbounded contention delay, no protection from narrowband interference or multipath fading, and idle listening.

#### Core Concepts

- **Timeslot:** a fixed interval (default 10 ms) that fits one maximum-size frame and its acknowledgment.
- **Slotframe:** a repeating group of timeslots. A **cell** is the pair (timeslot, channel offset).
- **Absolute Slot Number (ASN):** a counter of slots since network start, shared by all nodes.
- **Channel hopping:** the physical channel for a cell is

$$ch = \text{HoppingSequence}\left[(ASN + \text{channelOffset}) \bmod N_{ch}\right]$$

- **Time synchronization:** nodes keep synchronized to a time source neighbor by measuring frame arrival times and correcting from acknowledgments. Enhanced beacons advertise the network and provide join timing.
- **Shared and dedicated cells:** dedicated cells give collision-free links. Shared cells use a slotted backoff for broadcast, enhanced beacons, and join traffic.

**Example**

Assume an identity hopping sequence over channels 11 to 26 ($N_{ch} = 16$) and a slotframe of 5 slots. A cell at slot 2 with channel offset 1 first occurs at $ASN = 37$ (since $37 \bmod 5 = 2$):

- $ASN = 37$: channel $= 11 + ((37+1) \bmod 16) = 11 + 6 = 17$.
- $ASN = 42$: channel $= 11 + ((42+1) \bmod 16) = 11 + 11 = 22$.

Because the slotframe length 5 and hop-sequence length 16 are coprime, the same cell visits all 16 channels over successive slotframes. Using a slotframe length that shares a factor with the number of hopping channels would restrict the cell to a subset of channels.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>TSCH Slotframe Schedule (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<g font-family="sans-serif" font-size="11" fill="#333333">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">TSCH Slotframe Schedule (svg_diagram)</text>
<text x="350" y="46" text-anchor="middle">Timeslot within slotframe (5 slots of 10 ms)</text>
<text x="204" y="62" text-anchor="middle">Slot 0</text>
<text x="254" y="62" text-anchor="middle">Slot 1</text>
<text x="350" y="62" text-anchor="middle">Slot 2</text>
<text x="446" y="62" text-anchor="middle">Slot 3</text>
<text x="542" y="62" text-anchor="middle">Slot 4</text>
<text x="158" y="62" text-anchor="middle" />
<text x="100" y="96" text-anchor="end">Offset 0</text>
<text x="100" y="140" text-anchor="end">Offset 1</text>
<text x="100" y="184" text-anchor="end">Offset 2</text>
<text x="100" y="228" text-anchor="end">Offset 3</text>
<rect x="110" y="158" width="96" height="44" fill="#cfe3f7" stroke="#1f4e9c" />
<text x="158" y="184" text-anchor="middle">A to R</text>
<rect x="206" y="70" width="96" height="44" fill="#d7f0dc" stroke="#2a7a3f" />
<text x="254" y="96" text-anchor="middle">B to R</text>
<rect x="302" y="114" width="96" height="44" fill="#fbe1c3" stroke="#b36b00" />
<text x="350" y="140" text-anchor="middle">R to GW</text>
<rect x="398" y="202" width="96" height="44" fill="#eeeeee" stroke="#666666" />
<text x="446" y="228" text-anchor="middle">EB / shared</text>
<text x="542" y="162" text-anchor="middle" fill="#888888">unscheduled</text>
<line x1="110" y1="70" x2="590" y2="70" stroke="#999999" />
<line x1="110" y1="114" x2="590" y2="114" stroke="#999999" />
<line x1="110" y1="158" x2="590" y2="158" stroke="#999999" />
<line x1="110" y1="202" x2="590" y2="202" stroke="#999999" />
<line x1="110" y1="246" x2="590" y2="246" stroke="#999999" />
<line x1="110" y1="70" x2="110" y2="246" stroke="#999999" />
<line x1="206" y1="70" x2="206" y2="246" stroke="#999999" />
<line x1="302" y1="70" x2="302" y2="246" stroke="#999999" />
<line x1="398" y1="70" x2="398" y2="246" stroke="#999999" />
<line x1="494" y1="70" x2="494" y2="246" stroke="#999999" />
<line x1="590" y1="70" x2="590" y2="246" stroke="#999999" />
<text x="350" y="268" text-anchor="middle">Cell (slot 2, offset 1): ASN 37 on channel 17, ASN 42 on channel 22 (identity sequence 11 to 26)</text>
<text x="350" y="286" text-anchor="middle">A, B: leaf nodes. R: router. GW: gateway. EB: enhanced beacon. One slotframe lasts 50 ms.</text>
</g>
</svg>

#### Timeslot Timing

A default TSCH timeslot (10 ms) contains an offset before transmission, the frame (up to 4.256 ms for a 133-byte PPDU), a turnaround gap, and the acknowledgment window. Typical template values include a transmit offset of about 2120 µs and a maximum frame time of 4256 µs. [Unverified] The exact default timeslot template values come from the 802.15.4-2015 macTimeslotTemplate, so verify them against the standard edition in use.

#### Synchronization and Guard Time

Two crystals of $\pm 20$ ppm each can drift relative to each other by up to 40 ppm. The accumulated error is:

$$\Delta t = 2\cdot \epsilon_{ppm}\cdot 10^{-6}\cdot T_{sync}$$

If the receiver wake window tolerates about $\pm 1100\ \mu\text{s}$ (half of a 2200 µs receive-wait), the maximum interval between resynchronizations is $1100\ \mu\text{s} / 40\times10^{-6} = 27.5$ s. Real networks resynchronize more often with keep-alive frames, because clock drift also varies with temperature.

#### Capacity and Latency

A slotframe of 101 slots at 10 ms lasts 1.01 s and, with 16 channel offsets, provides $101 \times 16 = 1616$ cells. A single dedicated cell carries one frame per slotframe. If each hop has one cell per slotframe, the worst-case wait per hop approaches one slotframe length, so scheduling cells in order along the path (a "pipelined" schedule) is the main technique for low end-to-end latency.

#### Industrial Adoption

WirelessHART (IEC 62591) and ISA100.11a (IEC 62734) use 802.15.4 2.4 GHz radios with TDMA scheduling and channel hopping (WirelessHART uses 15 channels and 10 ms slots). 6TiSCH carries IPv6 over TSCH, with 6top (RFC 8480) negotiating cells between neighbors. [Inference] Vendor deployments report very high delivery ratios on TSCH networks, but figures depend on site and configuration and should be confirmed per project.

### Zigbee

#### Layers and Roles

| Layer | Role |
| --- | --- |
| Application framework / ZCL | Endpoints, device types, clusters, attributes, commands |
| APS (application support sublayer) | Endpoint addressing, binding, groups, APS retries, APS-level security |
| ZDO (Zigbee Device Object) | Device and service discovery, network management, security management |
| NWK | Network formation, joining, addressing, routing |
| IEEE 802.15.4 | PHY and MAC |

**Device types:** Coordinator (forms the network, usually acts as Trust Center), Router (routes and extends the network), End Device (leaf, may be a sleepy device polling its parent).

The specification is maintained by the Connectivity Standards Alliance (formerly the Zigbee Alliance). Zigbee PRO (2007) is the dominant stack profile, and Zigbee 3.0 (announced 2016) unified the application profiles and commissioning behavior. [Unverified] Later releases (such as R23) add features like dynamic link keys and BLE-based commissioning (Zigbee Direct). Check the current CSA specification for what a given release includes.

#### Application Model

- **Endpoints:** 8-bit identifiers, with endpoint 0 reserved for ZDO, 1 to 240 for applications, and 255 for broadcast.
- **Profile ID, cluster ID:** a cluster groups related attributes and commands. Examples include Basic (0x0000), On/Off (0x0006), Level Control (0x0008), Temperature Measurement (0x0402), Electrical Measurement (0x0B04), and Simple Metering (0x0702).
- **Binding:** a table on a source device maps (endpoint, cluster) to destination addresses or groups, so applications send without handling addresses.
- **Groups:** 16-bit identifiers for multicast delivery.

#### Network Formation and Joining

1. The coordinator performs an energy scan and an active scan, then picks a channel and PAN ID.
2. It starts the network, selects the network key, and acts as the Trust Center.
3. A joining device scans channels with beacon requests and picks a parent that has permit-joining enabled.
4. The device associates at the MAC layer and receives a 16-bit network address.
5. The Trust Center sends the network key, protected by a link key (default, install-code-derived, or other).
6. The device announces itself with a broadcast Device Announce.

```mermaid
sequenceDiagram
    participant ZC as Coordinator (Trust Center)
    participant ZR as Parent Router
    participant ED as Joining Device
    ZC->>ZC: Energy scan, active scan, pick channel and PAN ID
    ZC->>ZC: Form network, select network key
    ED->>ZR: Beacon request (channel scan)
    ZR-->>ED: Beacon (PAN ID, permit-joining flag, stack profile)
    ED->>ZR: MAC association request
    ZR-->>ED: Association response (16-bit NWK address)
    ZR->>ZC: Update device (APS)
    ZC-->>ED: Transport key (network key, protected by link key, via parent)
    ED->>ZC: Device announce (broadcast)
```

#### Addressing

Zigbee PRO uses **stochastic address assignment**: a joining device or parent picks a random 16-bit address and the network resolves conflicts. The earlier Zigbee 2006 stack used **distributed address assignment**, a deterministic cluster-tree scheme. With maximum children $C_m$, maximum router children $R_m$, and maximum depth $L_m$, the address block size per router child at depth $d$ is:

$$C_{skip}(d) = \begin{cases} 1 + C_m (L_m - d - 1), & R_m = 1 \\[4pt] \dfrac{1 + C_m - R_m - C_m R_m^{\,L_m - d - 1}}{1 - R_m}, & R_m > 1 \end{cases}$$

**Example**

With $C_m = 4$, $R_m = 4$, $L_m = 3$: $C_{skip}(0) = 21$, $C_{skip}(1) = 5$, $C_{skip}(2) = 1$. The coordinator assigns its four router children the addresses 0x0001, 0x0016, 0x002B, and 0x0040 (spaced by 21). The network can hold $1 + 4\times 21 = 85$ addresses. Deterministic assignment makes routing table-free in a tree but wastes address space, which is why stochastic assignment replaced it. [Unverified] Treat the distributed scheme as legacy.

#### Routing

- **Mesh routing:** an AODV-derived on-demand scheme. A route request floods the network, accumulating a path cost, and the destination (or an intermediate router with a route) replies along the lowest-cost path.
- **Link cost:** the specification's reference cost is $C = \min\left(7, \text{round}\left(1/p^{4}\right)\right)$, where $p$ is the estimated delivery probability. Implementations often derive $p$ from LQI instead. [Unverified] Cost derivation details are implementation-dependent.
- **Many-to-one routing and source routing:** a concentrator (typically a gateway) periodically floods a many-to-one route request, so every router learns a path toward it, and routers send route records so the concentrator can source-route replies. This scales much better for sensor-to-gateway data than per-node route discovery.
- **Link status messages:** routers exchange neighbor information periodically (a 15 s default period is commonly cited [Unverified]).

**Example**

Delivery probabilities of 0.9, 0.7, and 0.5 give costs of $\text{round}(1/0.6561) = 2$, $\text{round}(1/0.2401) = 4$, and $\min(7, 16) = 7$. A two-hop path over links with $p = 0.9$ costs 4, while a one-hop path with $p = 0.7$ costs 4 as well, so the path-cost comparison can tie despite very different hop counts.

#### Frame Overhead

| Header | Size |
| --- | --- |
| PHY (preamble, SFD, length) | 6 bytes |
| MAC (short addresses, intra-PAN) + FCS | 11 bytes |
| NWK (minimum) | 8 bytes |
| NWK auxiliary security header + MIC (typical level 5) | about 18 bytes |
| APS (data frame) | 8 bytes |

The application payload is therefore approximately $127 - 11 - 8 - 18 - 8 = 82$ bytes in the best case. [Unverified] Source routing subframes, multicast fields, and APS security consume more, so stack-reported maximum payloads are usually lower and vary by implementation.

#### Zigbee Security

- **Network key:** a shared AES-128 key protects NWK frames (CCM*, level 5, i.e., encryption plus 32-bit MIC).
- **Trust Center:** authenticates joining devices and distributes keys. In centralized networks it is the coordinator.
- **Link keys:** unique or global keys that protect key transport and application-level traffic between two devices.
- **Install codes:** a per-device secret printed on the device (plus CRC-16), hashed to a 128-bit link key, so each device has a unique pre-shared join credential.
- **Known weakness:** older deployments that rely on the well-known default global Trust Center link key permit an eavesdropper to capture the network key during joining. Disable permit-joining when not commissioning and prefer install codes.

#### Frequency Agility

Zigbee PRO networks can move to a cleaner channel at runtime. A network manager collects energy-scan reports, then broadcasts a channel-change command (via the Mgmt_NWK_Update_req service). Devices that miss the update must rejoin by scanning, so a conservative channel-change policy is advisable for battery-powered networks.

### 6LoWPAN

#### Motivation

The IPv6 specification requires links to support an MTU of at least 1280 bytes. An 802.15.4 frame carries at most 127 bytes, of which RFC 4944 assumes 102 bytes remain after worst-case MAC overhead (81 bytes with link-layer security). A raw IPv6 header is 40 bytes and a UDP header adds 8, so uncompressed IP would consume most of a frame. 6LoWPAN solves this with three mechanisms: **header compression**, **fragmentation and reassembly**, and **link-layer mesh forwarding** (optional).

#### Key Specifications

| RFC | Topic |
| --- | --- |
| RFC 4919 | Overview, assumptions, goals |
| RFC 4944 | IPv6 over 802.15.4: dispatch, fragmentation, mesh header |
| RFC 6282 | IPHC header compression and NHC (UDP compression) |
| RFC 6775, RFC 8505 | Neighbor Discovery optimizations and address registration |
| RFC 7400 | Generic header compression (6LoWPAN-GHC) for IPv6 extension headers |
| RFC 6550, 6551, 6552, 6719 | RPL routing, metrics, Objective Function Zero, MRHOF |
| RFC 6206 | Trickle timer algorithm |
| RFC 8138 | Compression of RPL routing headers (6LoRH) |
| RFC 8180, 8480, 9030 | 6TiSCH minimal configuration, 6top protocol, and architecture |

#### Dispatch and Frame Layout

Every 6LoWPAN frame begins with a dispatch byte that identifies the header type:

| Dispatch pattern | Meaning |
| --- | --- |
| 00 xxxxxx | Not a LoWPAN frame (ignored) |
| 01 000001 | Uncompressed IPv6 |
| 01 1xxxxx | LOWPAN_IPHC (compressed IPv6) |
| 10 xxxxxx | Mesh header |
| 11 000xxx | First fragment (FRAG1) |
| 11 100xxx | Subsequent fragment (FRAGN) |

#### Header Compression (IPHC and NHC)

The IPHC base encoding uses two bytes: `011 TF NH HLIM` in the first byte and `CID SAC SAM M DAC DAM` in the second. Fields control compression of traffic class and flow label (TF), next header (NH), hop limit (HLIM), context identifier extension (CID), and the source and destination address modes (SAC/SAM, DAC/DAM, with M for multicast).

Compression works in two ways:

- **Elision from context:** fields that can be derived from the link layer (for example, link-local addresses from the 802.15.4 source and destination addresses) are omitted entirely.
- **Context-based prefix compression:** a shared context table maps a 128-bit prefix to a 4-bit context identifier, so global addresses compress to the context ID plus an interface identifier.

For UDP, the NHC encoding can compress ports (down to 4 bits each in the 0xF0B0 to 0xF0BF range) and the length field.

**Example**

For a link-local UDP packet between two neighbors, the 48 bytes of IPv6 and UDP headers can compress to as little as 6 bytes: 2 bytes of IPHC, 1 byte of UDP NHC, 1 byte of compressed ports, and 2 bytes of checksum (the checksum is usually kept inline). Globally routable addresses need more bytes, since part of the address must be carried or derived from context.

#### Interface Identifier (IID) Construction

For a 64-bit extended address, the IID is the EUI-64 with the universal/local bit inverted. For a 16-bit short address, RFC 4944 forms the IID from the PAN ID and short address:

$$\text{IID} = [\text{PAN ID}] : 00ff : fe00 : [\text{short address}]$$

IPHC can elide the IID entirely when it matches the link-layer address.

#### Fragmentation

When a packet does not fit in one frame, 6LoWPAN fragments it with two headers:

| Fragment | Header size | Fields |
| --- | --- | --- |
| FRAG1 (first) | 4 bytes | 5-bit dispatch, 11-bit datagram size, 16-bit datagram tag |
| FRAGN (subsequent) | 5 bytes | Same fields plus 8-bit datagram offset (in units of 8 bytes) |

Fragment payloads (except the last) must be multiples of 8 bytes because of the offset granularity, and the datagram size refers to the **uncompressed** IPv6 packet.

**Example**

Fragmenting a 1280-byte IPv6 datagram with 102 bytes of MAC payload per frame (ignoring header compression to keep the arithmetic simple): the first fragment carries $\lfloor 98/8 \rfloor \times 8 = 96$ bytes, and each following fragment carries $\lfloor 97/8 \rfloor \times 8 = 96$ bytes. The remaining 1184 bytes take $\lceil 1184/96 \rceil = 13$ more fragments, for 14 frames in total. With 81 bytes per frame (link-layer security enabled), 18 frames are needed.

Fragmentation amplifies loss: if each frame is lost independently with probability $p$, the datagram survives with probability $(1-p)^{N}$. For $p = 0.05$: $0.95^{14} \approx 48.8\%$ and $0.95^{18} \approx 39.7\%$. With up to 3 MAC retries, the per-frame residual loss falls to $p^{4} = 6.25\times10^{-6}$, so the datagram survives with probability about 99.99%. [Inference] This assumes independent attempts. Bursty interference violates that assumption and makes retries far less effective, so keep application messages small enough to avoid fragmentation where possible.

Known risks include reassembly buffer exhaustion and fragment-injection denial-of-service. Limit concurrent reassemblies, apply timeouts, and prefer link-layer security.

#### Mesh-Under and Route-Over

- **Mesh-under:** the 6LoWPAN mesh header (originator and final addresses, hops left) forwards frames at the adaptation layer, so the whole PAN looks like one IP link. It is rarely deployed today.
- **Route-over:** each node is an IP router, and a routing protocol such as RPL builds paths at the IP layer. This is the dominant approach.

#### Neighbor Discovery for Low-Power Networks

Standard IPv6 Neighbor Discovery assumes multicast-capable, always-on links. RFC 6775 and RFC 8505 replace multicast address resolution with explicit **address registration**: a host registers its address with its router using the (Extended) Address Registration Option, and the router (6LR) forwards the registration to the border router (6LBR). Roles are 6LN (host), 6LR (router), and 6LBR (border router). The 6LBR also distributes compression contexts (6CO option) and prefix information.

#### RPL Routing

**RPL** (IPv6 Routing Protocol for Low-Power and Lossy Networks, RFC 6550) builds a **destination-oriented directed acyclic graph (DODAG)** rooted at a border router.

- **Control messages** (ICMPv6 type 155): DIO (advertises the DODAG), DAO (advertises reachability toward the root), DIS (solicits DIOs).
- **Rank:** a node's position relative to the root. Rank increases away from the root, which prevents loops.
- **Objective function:** OF0 (hop-count-based) or MRHOF (minimum rank with hysteresis, using a metric such as ETX).
- **Modes:** storing (routers keep downward routes) or non-storing (the root keeps routes and uses source routing, with compressed headers via RFC 8138).

The expected transmission count of a link is:

$$ETX = \frac{1}{d_f \cdot d_r}$$

where $d_f$ and $d_r$ are the forward and reverse delivery ratios. A link with $d_f = 0.9$ and $d_r = 0.8$ has $ETX = 1/0.72 \approx 1.39$. Path ETX is the sum along the path.

**Trickle timer:** DIO transmission uses the Trickle algorithm (RFC 6206). The interval starts at $I_{min}$ and doubles up to $I_{min}\cdot 2^{I_{doublings}}$. The RFC 6550 defaults are $I_{min} = 2^{3}$ ms = 8 ms, 20 doublings, and redundancy constant $k = 10$, so the maximum interval is $8\ \text{ms}\times 2^{20} \approx 8389$ s (about 2.3 hours). A stable network sends few control messages, and an inconsistency resets the timer for fast repair.

Known RPL attack classes include rank spoofing, sinkhole, version-number manipulation, and DIO flooding. [Inference] Secured RPL modes exist but are rarely deployed, so network-layer and link-layer protection are typically relied on instead.

#### Transport and Application

- **UDP** is the usual transport. TCP is possible but poorly matched to lossy low-power links.
- **CoAP** (RFC 7252): REST-style protocol with a 4-byte base header, designed for constrained nodes.
- **Security:** DTLS for CoAP, or **OSCORE** (RFC 8613) for object-level protection that survives proxies. Lightweight key exchange options include EDHOC.
- **MQTT-SN:** a UDP-oriented variant of MQTT for sensor networks.

### Comparing Stacks

| Technology | PHY/MAC | Network | Typical use |
| --- | --- | --- | --- |
| Zigbee PRO / 3.0 | 802.15.4, CSMA-CA | Zigbee NWK (AODV-like mesh, many-to-one) | Lighting, building automation, metering |
| Thread | 802.15.4, CSMA-CA | IPv6/6LoWPAN with Thread's own mesh routing (not RPL) | Smart home, Matter transport |
| WirelessHART | 802.15.4 2.4 GHz, TDMA with hopping | Own network layer (graph and source routing) | Process instrumentation |
| ISA100.11a | 802.15.4 2.4 GHz, TDMA with hopping | IPv6/6LoWPAN-based network layer | Process automation |
| Wi-SUN FAN | 802.15.4g sub-GHz, frequency hopping | IPv6/6LoWPAN with RPL | Smart metering, utility grids |
| 6TiSCH | 802.15.4 TSCH | IPv6/6LoWPAN with RPL, 6top | Industrial IoT research and deployments |

[Unverified] Protocol details differ between versions and vendors, so verify against the relevant specification for any design decision.

### Throughput and Latency Budgeting

#### Single-Hop Exchange Time

For a 2.4 GHz unicast data frame with acknowledgment, the time consists of the mean backoff, CCA, turnaround, frame airtime, turnaround, acknowledgment airtime, and the inter-frame spacing (LIFS applies to frames longer than 18 bytes).

**Example**

For an 80-byte MAC payload with short addressing (11 bytes of MAC overhead), the PPDU is $6 + 11 + 80 = 97$ bytes:

| Component | Time |
| --- | --- |
| Mean backoff (3.5 periods) | 1120 µs |
| CCA (8 symbols) | 128 µs |
| Turnaround (12 symbols) | 192 µs |
| Data frame (97 bytes) | 3104 µs |
| Turnaround before acknowledgment | 192 µs |
| Acknowledgment PPDU (11 bytes) | 352 µs |
| LIFS (40 symbols) | 640 µs |
| **Total** | **5728 µs** |

The resulting application-payload rate is $640\ \text{bits}/5.728\ \text{ms} \approx 111.7$ kbps for a lone sender on a clear channel. [Inference] In a linear multi-hop chain on a single channel, neighboring hops contend with each other, so end-to-end throughput can fall to about one third of the single-hop rate (roughly 37 kbps here). Add queuing, retransmissions, and duty-cycle constraints to estimate real figures.

#### Python Calculator

The following script reproduces the exchange-time calculation, the 6LoWPAN fragment count, and the distributed-address block sizes.

```python
import math

SYMBOL_US = 16                    # 2.4 GHz O-QPSK: 62.5 ksym/s
BYTE_US = 2 * SYMBOL_US           # 2 symbols per byte -> 32 us
PHY_OVERHEAD = 6                  # preamble(4) + SFD(1) + PHR(1)
UNIT_BACKOFF_US = 20 * SYMBOL_US  # 320 us
CCA_US = 8 * SYMBOL_US            # 128 us
TURNAROUND_US = 12 * SYMBOL_US    # 192 us
LIFS_US = 40 * SYMBOL_US          # 640 us
SIFS_US = 12 * SYMBOL_US          # 192 us
ACK_MPDU = 5                      # FC(2) + SEQ(1) + FCS(2)

def ppdu_us(mpdu_bytes):
    return (PHY_OVERHEAD + mpdu_bytes) * BYTE_US

def unicast_exchange_us(mac_payload, mac_hdr=9, fcs=2, mean_backoff_periods=3.5):
    mpdu = mac_hdr + mac_payload + fcs
    ifs = SIFS_US if mpdu <= 18 else LIFS_US
    return (mean_backoff_periods * UNIT_BACKOFF_US + CCA_US + TURNAROUND_US
            + ppdu_us(mpdu) + TURNAROUND_US + ppdu_us(ACK_MPDU) + ifs)

def sixlowpan_fragments(datagram_size, mac_payload=102, frag1_hdr=4, fragn_hdr=5):
    # Simplified: no header compression; non-final fragments are multiples of 8 bytes
    first = (mac_payload - frag1_hdr) // 8 * 8
    other = (mac_payload - fragn_hdr) // 8 * 8
    remaining = datagram_size - first
    if remaining <= 0:
        return 1
    return 1 + math.ceil(remaining / other)

def cskip(d, Cm, Rm, Lm):
    if Rm == 1:
        return 1 + Cm * (Lm - d - 1)
    return (1 + Cm - Rm - Cm * Rm ** (Lm - d - 1)) // (1 - Rm)

t = unicast_exchange_us(80)
print(f"exchange = {t:.0f} us, goodput = {80 * 8 / t * 1000:.1f} kbps")

for label, mp in (("no security", 102), ("with security", 81)):
    n = sixlowpan_fragments(1280, mac_payload=mp)
    print(f"{label}: {n} fragments, delivery @ p=0.05 -> {(1 - 0.05) ** n * 100:.1f}%")

print("Cskip =", [cskip(d, 4, 4, 3) for d in range(3)])
```

**Output**

```text
exchange = 5728 us, goodput = 111.7 kbps
no security: 14 fragments, delivery @ p=0.05 -> 48.8%
with security: 18 fragments, delivery @ p=0.05 -> 39.7%
Cskip = [21, 5, 1]
```

### Design Guidance for Industrial Deployments

| Requirement | Recommendation |
| --- | --- |
| Deterministic latency and high delivery ratio | TSCH-based stack (WirelessHART, ISA100.11a, 6TiSCH) with pipelined schedules and channel hopping |
| Coexistence with Wi-Fi | Select channels 15, 20, 25, or 26 for single-channel networks, or use hopping. Survey the actual Wi-Fi channel plan |
| Battery life | Use sleepy end devices with long poll intervals, keep reports small, avoid fragmentation |
| IP interoperability | 6LoWPAN with RPL (or TSCH with 6top), a border router, CoAP with OSCORE or DTLS |
| Building-style device ecosystems | Zigbee 3.0 with install-code-based joining |
| Large deployments | Limit broadcast traffic, cap hop depth, place routers or border routers for redundant paths |
| Firmware updates | Budget airtime. A 128 KiB image in 64-byte blocks needs 2048 block transfers, about 61 s at 30 ms per ideal single-hop round trip [Inference], and much longer over multiple hops |

### Common Pitfalls

- Assuming 250 kbps is usable throughput. Headers, backoff, acknowledgments, and multi-hop contention reduce it substantially.
- Choosing channels without surveying Wi-Fi, since overlap depends on the actual access-point channel plan.
- Leaving permit-joining enabled, or relying on the default Trust Center link key.
- Sending messages that need fragmentation over lossy links without sizing the retry policy.
- Treating retransmissions as independent when interference is bursty.
- Using many-to-one routes without a concentrator that refreshes them, which leaves stale routes after topology changes.
- Choosing a TSCH slotframe length that shares a factor with the hopping-sequence length, which restricts the channels each cell visits.
- Ignoring clock drift when setting TSCH keep-alive intervals.

**Conclusion**

IEEE 802.15.4 provides a compact, low-power radio and MAC foundation, and the stack above it determines the system's character. Zigbee offers a mature, application-aware mesh well suited to building and utility networks. 6LoWPAN brings IPv6 end-to-end to constrained devices, with RPL or TSCH-based scheduling for routing and determinism. For industrial CPS, delivery ratio and latency come from TSCH channel hopping, link-layer retransmission, and mesh redundancy rather than raw PHY rates. Behavior varies by implementation, standard revision, and RF environment, so validate parameters and defaults against the relevant specification and an on-site survey.

**Related Topics**

- TSCH scheduling algorithms (centralized, distributed, autonomous such as Orchestra)
- 6TiSCH architecture and the 6top protocol
- Thread and Matter over Thread
- Wi-SUN FAN and 802.15.4g SUN PHYs
- WirelessHART and ISA100.11a network management
- RPL objective functions, security, and attack mitigation
- CoAP, OSCORE, and EDHOC for constrained devices
- Zigbee Green Power and Zigbee Direct
- UWB ranging with IEEE 802.15.4z
- Coexistence of 802.15.4, Wi-Fi, and Bluetooth in the 2.4 GHz band