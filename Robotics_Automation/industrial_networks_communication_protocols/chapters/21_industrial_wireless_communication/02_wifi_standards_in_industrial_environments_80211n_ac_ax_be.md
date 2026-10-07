## Wi-Fi Standards in Industrial Environments (802.11n, ac, ax, be)


### Introduction

IEEE 802.11 wireless LAN (WLAN) technology is widely used on plant floors, in warehouses, ports, mines, and process facilities. It carries supervisory traffic (SCADA/HMI), mobile asset communication (AGVs/AMRs, handhelds), machine vision, condition-monitoring telemetry, and increasingly augmented-reality maintenance workloads. The four generations that dominate installed bases and new designs are:

| Wi-Fi Alliance Name | IEEE Amendment | Approx. Ratification | Primary Bands |
| --- | --- | --- | --- |
| Wi-Fi 4 | 802.11n (HT, High Throughput) | 2009 | 2.4 / 5 GHz |
| Wi-Fi 5 | 802.11ac (VHT, Very High Throughput) | 2013 (Wave 2 products ~2015) | 5 GHz |
| Wi-Fi 6 / 6E | 802.11ax (HE, High Efficiency) | 2021 | 2.4 / 5 GHz (6E adds 6 GHz) |
| Wi-Fi 7 | 802.11be (EHT, Extremely High Throughput) | Approved 2024, published 2025; Wi-Fi Alliance certification began in 2024 | 2.4 / 5 / 6 GHz |

Standard Wi-Fi is a contention-based (CSMA/CA, Carrier Sense Multiple Access with Collision Avoidance) shared-medium technology. It is not deterministic in the way wired industrial Ethernet with Time-Sensitive Networking (TSN) is. Each generation improves peak rate, spectral efficiency, and (from 802.11ax onward) scheduled access and latency control, but design in industrial environments is dominated by RF conditions, roaming, interference, and traffic profile rather than by headline data rates.

### Generational Feature Evolution

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 345" width="100%" role="img" aria-labelledby="wifiEvoTitle">
<title id="wifiEvoTitle">Wi-Fi Generation Feature Evolution (svg_diagram)</title>
<rect width="800" height="345" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Wi-Fi Generation Feature Evolution (svg_diagram)</text>
<rect x="20" y="45" width="175" height="250" rx="8" fill="#f3f6fb" stroke="#4a6fa5" />
<rect x="20" y="45" width="175" height="52" rx="8" fill="#4a6fa5" />
<text x="107" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">802.11n / Wi-Fi 4</text>
<text x="107" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2009</text>
<text x="32" y="125" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Bands: 2.4 + 5 GHz</text>
<text x="32" y="150" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Width: 20 / 40 MHz</text>
<text x="32" y="175" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Modulation: 64-QAM</text>
<text x="32" y="200" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">SU-MIMO up to 4x4</text>
<text x="32" y="225" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">A-MPDU aggregation</text>
<text x="32" y="270" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Peak PHY: 600 Mbps</text>
<rect x="215" y="45" width="175" height="250" rx="8" fill="#f2f9f4" stroke="#3f8f5a" />
<rect x="215" y="45" width="175" height="52" rx="8" fill="#3f8f5a" />
<text x="302" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">802.11ac / Wi-Fi 5</text>
<text x="302" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2013</text>
<text x="227" y="125" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Band: 5 GHz only</text>
<text x="227" y="150" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Width: 20-160 MHz</text>
<text x="227" y="175" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Modulation: 256-QAM</text>
<text x="227" y="200" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">DL MU-MIMO (Wave 2)</text>
<text x="227" y="225" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Up to 8 spatial streams</text>
<text x="227" y="270" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Peak PHY: 6.93 Gbps</text>
<rect x="410" y="45" width="175" height="250" rx="8" fill="#fdf6ec" stroke="#c9822b" />
<rect x="410" y="45" width="175" height="52" rx="8" fill="#c9822b" />
<text x="497" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">802.11ax / Wi-Fi 6, 6E</text>
<text x="497" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2021</text>
<text x="422" y="125" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Bands: 2.4 / 5 / 6 GHz</text>
<text x="422" y="150" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Width: 20-160 MHz</text>
<text x="422" y="175" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Modulation: 1024-QAM</text>
<text x="422" y="200" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">OFDMA, UL MU-MIMO</text>
<text x="422" y="225" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">TWT, BSS Coloring</text>
<text x="422" y="270" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Peak PHY: 9.6 Gbps</text>
<rect x="605" y="45" width="175" height="250" rx="8" fill="#f7f1fb" stroke="#7b4fa3" />
<rect x="605" y="45" width="175" height="52" rx="8" fill="#7b4fa3" />
<text x="692" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">802.11be / Wi-Fi 7</text>
<text x="692" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">2024</text>
<text x="617" y="125" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Bands: 2.4 / 5 / 6 GHz</text>
<text x="617" y="150" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Width: up to 320 MHz</text>
<text x="617" y="175" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Modulation: 4096-QAM</text>
<text x="617" y="200" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">MLO, Multi-RU</text>
<text x="617" y="225" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">R-TWT, preamble puncturing</text>
<text x="617" y="270" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Peak PHY: ~46 Gbps</text>
<text x="400" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Industrial focus: n = legacy base | ac = 5 GHz capacity | ax = scheduled access, IIoT power save | be = latency and reliability via MLO</text>
</svg>

### PHY Rate Fundamentals

All four generations use OFDM (Orthogonal Frequency-Division Multiplexing). The PHY data rate for a given configuration is:

$$R = \frac{N_{SD} \cdot N_{BPSCS} \cdot R_c \cdot N_{SS}}{T_{SYM}}$$

Where:

- $N_{SD}$ is the number of data subcarriers for the channel width.
- $N_{BPSCS}$ is the number of coded bits per subcarrier per stream (6 for 64-QAM, 8 for 256-QAM, 10 for 1024-QAM, 12 for 4096-QAM).
- $R_c$ is the coding rate (for example 5/6).
- $N_{SS}$ is the number of spatial streams.
- $T_{SYM}$ is the OFDM symbol duration including the guard interval (GI).

**Symbol timing differs between generations.** 802.11n/ac use a 3.2 µs data symbol with 0.8 µs (long) or 0.4 µs (short) GI, so $T_{SYM}$ is 4.0 or 3.6 µs. 802.11ax and 802.11be use a 12.8 µs data symbol (four times longer, with subcarrier spacing 78.125 kHz instead of 312.5 kHz) with 0.8, 1.6, or 3.2 µs GI, so $T_{SYM}$ is 13.6, 14.4, or 16.0 µs.

**Worked peak-rate verification (5/6 coding, highest standard MCS):**

- 802.11n, 40 MHz ($N_{SD}=108$), 64-QAM, 4 SS, 3.6 µs: $R = \frac{108 \cdot 6 \cdot \frac{5}{6} \cdot 4}{3.6\,\mu s} = 600$ Mbps
- 802.11ac, 160 MHz ($N_{SD}=468$), 256-QAM, 8 SS, 3.6 µs: $R \approx 6933$ Mbps
- 802.11ax, 160 MHz ($N_{SD}=1960$), 1024-QAM, 8 SS, 13.6 µs: $R \approx 9608$ Mbps
- 802.11be, 320 MHz ($N_{SD}=3920$), 4096-QAM, 16 SS, 13.6 µs: $R \approx 46118$ Mbps (320 MHz channels exist only in the 6 GHz band)

**Industrial reality check.** Industrial client radios (AGV controllers, sensors, handhelds, PLC gateways) are typically 1x1 or 2x2 devices on 20 or 40 MHz channels. The practical PHY rates are far lower than the headline numbers:

| Standard | Configuration (1 SS, 20 MHz) | Highest MCS | PHY Rate (Mbps) |
| --- | --- | --- | --- |
| 802.11n | 64-QAM 5/6, 400 ns GI | MCS 7 | 72.2 |
| 802.11ac | 256-QAM 3/4, 400 ns GI | MCS 8 | 86.7 |
| 802.11ax | 1024-QAM 5/6, 0.8 µs GI | MCS 11 | 143.4 |
| 802.11be | 4096-QAM 5/6, 0.8 µs GI | MCS 13 | 172.1 |

Higher-order modulation requires high SNR and low transmitter error vector magnitude (EVM). The standard requires roughly −35 dB EVM for 1024-QAM 5/6 and roughly −38 dB for 4096-QAM 5/6. Metal-rich, multipath-heavy industrial spaces rarely sustain these modulations at the cell edge. In industrial deployments, the benefits of newer generations come mostly from **efficiency, scheduling, and robustness features**, not from peak rate.

### Industrial Environment Constraints

**RF characteristics**

- **Multipath and delay spread.** Metal machinery, racking, and structures create dense reflections. Long delay spread can exceed short guard intervals. 802.11ax/be add 1.6 and 3.2 µs GI options that improve resilience in high-delay-spread spaces.
- **Interference.** The 2.4 GHz band is shared with Bluetooth, 802.15.4-based protocols, microwave ovens, cordless devices, and neighbor networks. The 5 GHz band has fewer collisions but includes DFS (Dynamic Frequency Selection) channels. The 6 GHz band is the cleanest where available.
- **Dynamic obstructions.** Moving cranes, forklifts, and AGVs change the RF environment continuously.
- **Mobility.** Roaming clients on AGVs and handhelds cross cell boundaries repeatedly.

**Operational characteristics**

- Wi-Fi uses a shared channel with randomized backoff, so worst-case latency is statistical rather than bounded.
- Many industrial clients are legacy devices, which may force protection modes, low basic rates, or 2.4 GHz operation.
- Environmental ruggedization (temperature, ingress protection, vibration, hazardous-area certification) constrains hardware choices.

**Indicative application requirements** (actual requirements are application-specific):

| Application | Typical Latency Target | Throughput | Wi-Fi Suitability |
| --- | --- | --- | --- |
| Process telemetry, condition monitoring | 100 ms to seconds | kbps | Good, any generation |
| HMI, SCADA polling, tablets | 50–500 ms | 1–10 Mbps | Good |
| AGV/AMR fleet communication | 10–100 ms | 1–5 Mbps | Good with a roaming-optimized design |
| Handheld scanners, voice | <150 ms one-way (voice) | <1–2 Mbps | Good with QoS |
| Machine vision, video analytics | 10–100 ms | 5–100+ Mbps | Good on 5/6 GHz with ac/ax/be |
| AR/VR maintenance assistance | <20 ms motion-to-photon | 50–500 Mbps | Borderline; 6 GHz ax/be preferred |
| Cyclic I/O (for example PROFINET RT, EtherNet/IP) | Tens of ms practical | Low | Limited; vendor-specific, use with caution |
| Motion control, hard real-time, ≤1 ms cycles | ≤1 ms | Low | Not suitable for standard Wi-Fi |

**Safety over wireless.** Functional-safety protocols (such as PROFIsafe, CIP Safety, and FSoE) use a "black channel" principle: integrity is guaranteed by the safety layer, while the wireless medium affects only availability. Safety watchdog times must be tuned to tolerate wireless jitter and retries. Behavior varies by implementation and certification.

### 802.11n (Wi-Fi 4)

**Key technical features**

- **MIMO (Multiple-Input Multiple-Output):** Up to 4 spatial streams (SU-MIMO, single-user), using spatial multiplexing for throughput and diversity for robustness.
- **Channel bonding:** 40 MHz channels by combining two 20 MHz channels.
- **Frame aggregation:** A-MSDU and A-MPDU, plus Block Acknowledgment, which reduce per-frame overhead.
- **Short GI:** 400 ns option for a roughly 11% rate increase.
- **Operating bands:** 2.4 GHz and 5 GHz.
- **Optional features:** Explicit transmit beamforming, STBC (space-time block coding), and greenfield (HT-only) preamble.

**Industrial relevance**

- 802.11n is common on legacy industrial clients (scanners, older HMIs, serial/Ethernet-to-Wi-Fi bridges) and is the "lowest common denominator" for many brownfield plants.
- It is the first generation with enough throughput for video and bulk telemetry on 5 GHz.

**Limitations**

- 40 MHz channels in 2.4 GHz leave essentially one non-overlapping channel, which is generally a poor design choice in dense environments.
- Mixed 802.11b/g/n cells trigger protection mechanisms (RTS/CTS or CTS-to-self) that cost substantial airtime.
- Beamforming and MIMO feature sets are inconsistent across vendors.
- There is no scheduled access, so efficiency drops sharply as the number of small-packet clients rises.

### 802.11ac (Wi-Fi 5)

**Key technical features**

- **5 GHz only:** The 2.4 GHz band is not part of the VHT PHY. Dual-band "ac" products use 802.11n for 2.4 GHz.
- **Wider channels:** 20/40/80 MHz (mandatory) and 160 / 80+80 MHz (optional).
- **256-QAM:** 33% more bits per symbol than 64-QAM.
- **MU-MIMO (downlink, Wave 2):** An AP serves up to 4 clients simultaneously on separate spatial streams using explicit channel sounding (NDP, null data packet).
- **Standardized explicit beamforming:** Sounding is standardized, so interoperability is better than in 802.11n.
- **Up to 8 spatial streams** (rarely implemented in clients).

**Industrial relevance**

- Moving client traffic to 5 GHz avoids the congested 2.4 GHz band and is often the first step in modernizing a plant WLAN.
- It suits video, vision, and bulk transfer workloads.

**Limitations and design cautions**

- Wide channels reduce the number of non-overlapping channels, so 20 or 40 MHz is often preferable in dense multi-AP deployments (see the noise-floor discussion below).
- DL MU-MIMO gains depend on client support and on relatively stationary, spatially separable clients, so it provides limited benefit for mobile AGVs.
- There is no uplink multi-user capability, so uplink-heavy IIoT cells remain contention-limited.

### 802.11ax (Wi-Fi 6 / 6E)

802.11ax (HE, High Efficiency) targets **efficiency in dense deployments** rather than peak rate alone, which makes it the first generation designed explicitly for many small-packet devices.

**Core mechanisms**

- **OFDMA (Orthogonal Frequency-Division Multiple Access):** The channel is divided into Resource Units (RUs) assigned to different stations within a single transmission. RU sizes are 26, 52, 106, 242, 484, 996, and 2×996 tones. A 20 MHz channel can carry up to nine 26-tone RUs (each roughly 2 MHz wide). This allows many small packets (sensor readings, AGV status) to be sent concurrently instead of one contention cycle per frame.
- **Trigger-based uplink:** The AP sends a Trigger frame that schedules uplink transmissions from multiple stations, reducing uplink contention (Trigger-Based PPDU, TB PPDU).
- **UL and DL MU-MIMO:** Multi-user MIMO in both directions.
- **1024-QAM:** 25% more bits per symbol than 256-QAM, achievable at high SNR only.
- **Longer OFDM symbol (12.8 µs) and GI options (0.8, 1.6, 3.2 µs):** Improves robustness to delay spread, including outdoor and large-hall use.
- **BSS Coloring and spatial reuse:** A 6-bit BSS Color in the HE preamble lets a station quickly identify frames from an overlapping BSS (OBSS). It can then apply a less conservative clear-channel threshold (OBSS_PD-based spatial reuse) to transmit concurrently when interference is acceptable.
- **Target Wake Time (TWT):** Individual or broadcast agreements negotiate when a station wakes. This reduces contention and saves battery in IIoT sensors. The wake interval is



  $$T_{wake} = M \cdot 2^{E}\ \mu s$$

  where $M$ is the mantissa and $E$ is the exponent. For example, $M=15625$ and $E=6$ give exactly 1 s.
- **Extended-range features:** HE ER SU PPDU and dual-carrier modulation (DCM) improve range and robustness for low-rate links.
- **Two NAVs and MU-RTS/CTS:** Improved virtual carrier sensing for multi-user exchanges.

**Wi-Fi 6E and the 6 GHz band**

- Wi-Fi 6E is 802.11ax operating in the 6 GHz band. In the United States this is 5.925–7.125 GHz (1200 MHz, up to 59 × 20 MHz or 7 × 160 MHz channels). Parts of Europe and other regions use a smaller allocation (for example 5.945–6.425 GHz). Availability and power rules vary by country, so verify local regulations.
- Only HE (and later EHT) devices operate in 6 GHz. There are **no legacy 802.11a/n/ac devices**, which eliminates legacy protection overhead.
- **WPA3 is mandatory** (with SAE or OWE, and Protected Management Frames). WEP/TKIP-era security is not permitted.
- 6 GHz power classes in regulatory frameworks such as the US: Low Power Indoor (LPI), Standard Power (using AFC, Automated Frequency Coordination), and Very Low Power (VLP). Indoor industrial deployments typically use LPI; outdoor industrial sites may use standard power where AFC is available.
- Discovery uses Preferred Scanning Channels (PSC), FILS (Fast Initial Link Setup) discovery frames, and Reduced Neighbor Reports (RNR) from 2.4/5 GHz APs, to avoid slow passive scanning of many 20 MHz channels.

**Industrial relevance**

- OFDMA and TWT address the "many small devices" profile of IIoT.
- 6 GHz provides clean spectrum for roaming-critical fleets such as AGVs/AMRs, when client radios support it.
- Uplink scheduling improves behavior under load, but latency is still not strictly bounded.

**Limitations**

- Many OFDMA/TWT/UL-MU benefits require both AP and client implementation of optional features. Interoperability and scheduler quality vary by vendor and firmware.
- Industrial client chipsets lag consumer silicon, so verify client capability (including 6 GHz and TWT support) before design.

### 802.11be (Wi-Fi 7)

802.11be (EHT, Extremely High Throughput) extends 802.11ax with higher peak rates and, importantly for industry, mechanisms aimed at **lower latency and higher reliability**.

**Core mechanisms**

- **320 MHz channels** (6 GHz only), with 160 MHz channels in 5 GHz and 6 GHz.
- **4096-QAM** (EHT MCS 12 and 13).
- **Multi-Link Operation (MLO):** A Multi-Link Device (MLD) maintains a single association with multiple affiliated stations (links) across 2.4, 5, and 6 GHz. Frames can be transmitted or received over multiple links. Operating modes include:
  - **STR (Simultaneous Transmit and Receive) MLO:** Independent operation on links with sufficient frequency separation.
  - **NSTR (Non-STR):** Links are close in frequency, so simultaneous transmit/receive is constrained by in-device interference.
  - **EMLSR (Enhanced Multi-Link Single Radio):** The device listens on multiple links, and upon receiving an initial frame it switches its radio chains to that link.
  - **EMLMR (Enhanced Multi-Link Multi-Radio):** Spatial streams can be aggregated across links.
- **TID-to-Link Mapping (T2LM):** Traffic identifiers (priorities) can be mapped to specific links. For example, time-critical control traffic can be pinned to an uncongested 6 GHz link while bulk traffic uses 5 GHz.
- **Multi-RU:** A station can be assigned multiple RUs, which improves spectrum utilization when parts of a channel are unavailable.
- **Preamble puncturing:** Interfered 20 MHz subchannels within a wide channel can be punctured rather than abandoning the whole wide channel. 802.11ax defined limited puncturing; 802.11be extends the patterns.
- **Restricted TWT (R-TWT):** The AP defines protected service periods for latency-sensitive traffic, in which participating stations get prioritized access and non-participating stations are required to defer.
- **Enhanced QoS signaling (such as Stream Classification Service):** Better traffic characterization for latency-sensitive flows.
- **Up to 16 spatial streams** in the specification (practical devices implement far fewer).

**Industrial relevance**

- MLO and T2LM enable path diversity and traffic isolation. [Inference] These should reduce worst-case latency and improve resilience to localized interference, but the benefit depends heavily on implementation quality, client radio architecture, and RF conditions.
- R-TWT is a step toward more predictable latency, though it provides statistical rather than hard real-time guarantees. [Inference] It is a likely building block for time-sensitive industrial use cases, but practical industrial validation remains device-specific.
- Preamble puncturing and Multi-RU improve spectrum use in noisy plants.

**Limitations**

- Industrial-grade Wi-Fi 7 client and AP hardware (ruggedized, hazardous-area certified, M12 connectors) is newer and less broadly available than Wi-Fi 6 equivalents.
- 320 MHz and high-order QAM benefits need high SNR and open spaces. They are rarely the right plant-floor design target.
- MLO feature subsets differ across vendors (for example EMLSR vs. STR support).

### Side-by-Side Industrial Comparison

| Attribute | 802.11n | 802.11ac | 802.11ax | 802.11be |
| --- | --- | --- | --- | --- |
| Bands | 2.4 / 5 GHz | 5 GHz | 2.4 / 5 / 6 GHz | 2.4 / 5 / 6 GHz |
| Max width | 40 MHz | 160 MHz | 160 MHz | 320 MHz (6 GHz) |
| Max modulation | 64-QAM | 256-QAM | 1024-QAM | 4096-QAM |
| Multi-user | None | DL MU-MIMO | DL/UL OFDMA, DL/UL MU-MIMO | Same, plus Multi-RU |
| Scheduled access | No | No | Trigger-based UL, TWT | TWT, R-TWT |
| Multi-band single link | No | No | No | MLO |
| Interference handling | Basic | Basic | BSS Color, spatial reuse | Puncturing, MLO |
| Mandatory security (cert.) | WPA2 | WPA2 | WPA3 required for 6 GHz (and Wi-Fi CERTIFIED 6) | WPA3 |
| Best industrial fit | Legacy clients, simple telemetry | 5 GHz capacity, video | IIoT density, AGV fleets, 6E clean spectrum | Latency/reliability-sensitive, new builds |
| Main risk | 2.4 GHz crowding, airtime waste | Limited uplink efficiency | Optional-feature interoperability | Hardware maturity, feature subset variance |

### Spectrum and Channel Planning

**2.4 GHz.** Use 20 MHz channels only. Non-overlapping channels are 1, 6, and 11 (in regions allowing channels 1–11), or a 1/5/9/13 plan in some regulatory domains, which has more adjacent-channel overlap. Disable 802.11b data rates where legacy clients allow.

**5 GHz sub-bands (US example, verify local rules):**

| Sub-band | Channels (20 MHz) | DFS Required |
| --- | --- | --- |
| U-NII-1 | 36, 40, 44, 48 | No |
| U-NII-2A | 52, 56, 60, 64 | Yes |
| U-NII-2C | 100–144 | Yes |
| U-NII-3 | 149, 153, 157, 161, 165 | No |

DFS requires APs to detect radar and vacate the channel. Typical parameters include a 60-second channel availability check before use and a 30-minute non-occupancy period after detection, though details vary by regulatory domain. In industrial plants near airports, ports, or weather radar, spurious radar detection can cause outages. Use non-DFS channels for roaming-critical or safety-adjacent traffic, and consider DFS channels for capacity only where DFS events are verified to be rare.

**6 GHz.** There is no DFS in most regimes, wide channel availability, and no legacy devices. Use PSC channels where client discovery speed matters.

**Noise floor and channel width.** The thermal noise power is

$$N = -174 + 10\log_{10}(B) + NF\ \text{(dBm)}$$

where $B$ is the bandwidth in Hz and $NF$ is the receiver noise figure. For $NF = 6$ dB:

| Width | Noise Floor (dBm) |
| --- | --- |
| 20 MHz | ≈ −95 |
| 40 MHz | ≈ −92 |
| 80 MHz | ≈ −89 |
| 160 MHz | ≈ −86 |
| 320 MHz | ≈ −83 |

Each doubling of channel width raises the noise floor by about 3 dB and reduces the number of reusable channels. **In dense industrial deployments, 20 or 40 MHz channels with careful reuse often outperform wide channels.**

**Free-space path loss** (distance $d$ in meters, frequency $f$ in MHz):

$$FSPL = 20\log_{10}(d) + 20\log_{10}(f) - 27.55\ \text{(dB)}$$

For $d = 50$ m: at 2437 MHz, $FSPL \approx 74.2$ dB. At 6175 MHz, $FSPL \approx 82.2$ dB. Higher frequencies lose about 8 dB more over the same distance (before wall and obstruction losses), so 6 GHz generally needs denser AP placement than 2.4 GHz for equal coverage.

**Link budget:**

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path} - L_{misc}$$

Include a fade margin (commonly 10–15 dB or more in industrial environments) for obstruction and multipath variations.

### MAC Behavior, QoS, and Latency

**Distributed Coordination Function and EDCA.** Stations sense the medium (CSMA/CA), wait an Arbitration Inter-Frame Space (AIFS), and then count down a random backoff. EDCA (Enhanced Distributed Channel Access) provides four Access Categories (default parameters for OFDM PHYs):

| Access Category | Typical Use | AIFSN | CWmin | CWmax |
| --- | --- | --- | --- | --- |
| AC_VO | Voice, highest priority | 2 | 3 | 7 |
| AC_VI | Video | 2 | 7 | 15 |
| AC_BE | Best effort | 3 | 15 | 1023 |
| AC_BK | Background | 7 | 15 | 1023 |

Map time-sensitive control traffic (for example DSCP EF or CS5/CS6 mapping) to AC_VI or AC_VO, and keep bulk traffic in AC_BE/AC_BK. Verify end-to-end DSCP-to-UP (User Priority) mapping on APs and controllers.

**Collision behavior.** The Bianchi saturation model approximates contention for $n$ stations:

$$\tau = \frac{2(1-2p)}{(1-2p)(W+1) + pW\left(1-(2p)^{m}\right)}, \qquad p = 1-(1-\tau)^{n-1}$$

Here $\tau$ is the per-slot transmission probability, $p$ is the collision probability, $W$ is the minimum contention window size, and $m$ is the maximum backoff stage. As $n$ grows, $p$ rises and efficiency falls. The model assumes saturation and ideal conditions, so real behavior differs.

**Timing constants (5/6 GHz OFDM):** slot time 9 µs, SIFS 16 µs, DIFS = SIFS + 2 × slot = 34 µs. In 2.4 GHz OFDM operation SIFS is 10 µs.

**Example: airtime budget for small-packet AGV telemetry**

**Example**

Assume 40 AGVs each send a 200-byte application payload every 20 ms (50 packets/s per AGV, 2000 packets/s total) over 802.11n, 5 GHz, 20 MHz, MCS 7 (65 Mbps, 800 ns GI), AC_BE. The MAC/LLC/IP/UDP overhead brings the MPDU to roughly 270 bytes (2160 bits).

| Component | Calculation | Time (µs) |
| --- | --- | --- |
| AIFS (AIFSN = 3) | 16 + 3 × 9 | 43 |
| Mean backoff | 7.5 slots × 9 µs | 67.5 |
| HT mixed preamble (1 SS) | 20 + 8 + 4 + 4 | 36 |
| Data symbols | (2160 + 22) bits / 260 bits per symbol → 9 symbols × 4 µs | 36 |
| SIFS |  | 16 |
| ACK at 24 Mbps | 20 µs preamble + 2 symbols × 4 µs | 28 |
| **Total per packet** |  | **≈ 226.5** |

Airtime utilization: $2000 \times 226.5\ \mu s \approx 0.453$ s per second, or about **45% of the channel**, even before collisions, retries, beacons, management traffic, and other clients. This shows that **per-packet overhead (preamble, backoff, ACK), not payload rate, dominates small-packet industrial traffic.** That is the core motivation for OFDMA-based scheduling (802.11ax/be), frame aggregation where latency permits, and careful cell sizing. The calculation is simplified and actual values vary with rate adaptation, retries, and aggregation.

**Management and basic-rate tuning.** Disable low legacy rates (1, 2, 5.5, and 11 Mbps, and often 6/9 Mbps) where client compatibility allows. Beacons and multicast sent at low rates consume large amounts of airtime. Reduce SSID count (each additional SSID adds beacon overhead), and limit broadcast/multicast traffic.

### Roaming and Mobility

Mobile industrial clients depend on fast, predictable handoffs. The relevant amendments are:

- **802.11k (Radio Resource Measurement):** The AP provides a neighbor report listing candidate APs and channels, reducing scanning time.
- **802.11v (BSS Transition Management):** The AP can suggest or request that the client move to a better AP.
- **802.11r (Fast BSS Transition):** Pre-derives keys so reassociation avoids a full 802.1X/EAP exchange. FT can run over-the-air or over-the-distribution-system.
- **Opportunistic Key Caching (OKC) and PMK caching:** Vendor/common alternatives for 802.1X deployments.

```mermaid
sequenceDiagram
    participant C as Client (AGV)
    participant A1 as AP1 (current)
    participant A2 as AP2 (target)
    C->>A1: Neighbor Report Request (802.11k)
    A1-->>C: Neighbor Report (candidate APs and channels)
    A1->>C: BSS Transition Management Request (802.11v)
    C->>A2: FT Authentication (802.11r)
    A2-->>C: FT Authentication Response
    C->>A2: FT Reassociation Request
    A2-->>C: FT Reassociation Response
    Note over C,A2: Data transfer resumes on AP2
```

**Roaming time budget example.** An AGV moves at 2 m/s through a 10 m overlap region, spending $10 / 2 = 5$ s in overlap. A 50 ms FT roam consumes 1% of that window, while a full 802.1X re-authentication of several hundred milliseconds consumes a much larger fraction and may violate application timeouts. Actual roam times vary by client driver, scanning behavior, and AP implementation. Test with the actual client hardware.

**Design guidance for mobile cells**

- Target cell-edge signal around −67 dBm (a common guideline for latency-sensitive traffic) with roughly 15–20% cell overlap. Treat these as starting points, then validate by survey.
- Prefer a limited, fixed channel set along AGV routes to reduce scanning. Lock the client to a short channel list where supported.
- Avoid DFS channels along critical roaming routes where possible.
- Use directional antennas along aisles or tracks, with the pattern oriented along the path of travel.
- In 802.11be, an MLD can keep a link up while another link is re-associating. [Inference] This can reduce perceived roaming interruption, but behavior depends on the client and AP implementation.

### Security Considerations

- Use **WPA3-Enterprise** (802.1X with EAP-TLS and certificate-based client identity) where clients support it, or **WPA2-Enterprise** otherwise. Avoid WEP and TKIP, which are broken or deprecated.
- **WPA3-Personal (SAE)** protects against offline dictionary attacks but uses a shared password. For headless IIoT devices, consider per-device or per-group credentials (such as identity PSK or Private PSK, depending on vendor support) rather than one shared key.
- **Protected Management Frames (PMF, 802.11w)** protect deauthentication/disassociation frames against spoofing. They are required with WPA3 and in the 6 GHz band.
- **Wi-Fi Easy Connect (DPP, Device Provisioning Protocol)** and similar mechanisms can simplify onboarding of devices without a display or keyboard.
- Segment wireless traffic with VLANs and firewall policies aligned with an IEC 62443 zones-and-conduits model. Treat the WLAN as an untrusted or semi-trusted access network relative to control zones.
- Protect against rogue APs with wireless intrusion detection/prevention (WIDS/WIPS) and regular RF audits.

### Industrial Hardware Considerations

| Concern | Typical Industrial Requirement |
| --- | --- |
| Ingress protection | IP65/IP67 enclosures |
| Temperature | Extended ranges (for example −40 °C to +70 °C) on industrial models |
| Connectors | M12 (D/X-coded Ethernet), N-type for antennas |
| Power | PoE (802.3at/bt) or 24 V DC, with redundant inputs on some models |
| Mounting | DIN rail, pole, wall, vehicle |
| Hazardous areas | ATEX / IECEx / Class I Div 2 certified models where required |
| Rail/vehicle | Vibration and shock standards (for example EN 50155 for rolling stock) |
| Antennas | Omni, sector, patch, and cross-polarized MIMO antennas; leaky coax for tunnels |
| Management | Controller or cloud management, firmware lifecycle, and spectrum analytics |

Verify client radio capability, not just AP capability. Many industrial clients support only 1x1 or 2x2, 20/40 MHz, and a subset of optional features, which determines what actually benefits from OFDMA, TWT, or MLO.

### Coexistence and Alternatives

- **Bluetooth and 802.15.4-based protocols** (for example WirelessHART, ISA100.11a, Zigbee) share 2.4 GHz. Move Wi-Fi clients to 5/6 GHz and keep 2.4 GHz Wi-Fi to the minimum necessary.
- **Private cellular (4G/5G)** offers licensed or dedicated spectrum, scheduled access, and mobility management designed for wide-area coverage. It is often considered when stricter latency/reliability or very wide-area mobility is needed. Wi-Fi typically offers lower cost, a broader device ecosystem, and simpler deployment.
- **Wired Ethernet with TSN** remains the choice for hard real-time motion and safety-critical control loops.

A common hybrid pattern is wired TSN for control, Wi-Fi for mobile and supervisory traffic, and private 5G or Wi-Fi 6/7 for mobile robotics, selected per use case.

### Deployment Design Workflow

```mermaid
flowchart TD
    A["Define applications and latency/throughput needs"] --> B["Inventory client radios: bands, standards, antennas"]
    B --> C{"Do critical clients support 6 GHz?"}
    C -- Yes --> D["Plan 6 GHz primary cells, 5 GHz fallback"]
    C -- No --> E{"Do clients support 5 GHz?"}
    E -- Yes --> F["Plan 5 GHz cells, prefer non-DFS on roaming paths"]
    E -- No --> G["Plan 2.4 GHz 20 MHz cells, migrate clients over time"]
    D --> H["Predictive RF design and channel plan"]
    F --> H
    G --> H
    H --> I["On-site validation survey: RSSI, SNR, retries, channel utilization"]
    I --> J["Tune power, rates, roaming, QoS"]
    J --> K["Monitor and audit continuously"]
```

**Step-by-step process**

1. **Characterize traffic:** packet sizes, rates, number of devices per cell, mobility speeds, tolerance for loss and delay.
2. **Inventory clients:** supported standards, bands, MIMO, security (WPA3/802.1X), roaming support (k/v/r).
3. **Select the standard per tier:** Wi-Fi 6/6E for dense IIoT and AGV fleets, Wi-Fi 7 where latency-reliability features and client availability justify it, Wi-Fi 5 for 5 GHz capacity-oriented work, and Wi-Fi 4 only for legacy or low-demand telemetry.
4. **Predictive design:** model materials, racking, and machinery. Choose channel widths (usually 20/40 MHz in dense plants) and AP density.
5. **Validate on site:** passive surveys for coverage and interference, active surveys with the real client hardware for throughput, roaming, and retry rates.
6. **Tune:** transmit power (match AP power to the weakest client's uplink power), minimum data rates, band steering, DFS policy, QoS mapping.
7. **Operate:** monitor retry rate, channel utilization, client SNR, roaming events, DFS events, and rogue devices.

### Hands-On: Configuration and Measurement

**Example**

An illustrative `hostapd` configuration for a Linux-based 5 GHz AP running 802.11ax with roaming assistance. Options, defaults, and driver support vary by hostapd version, driver, and hardware, so verify against the documentation for the specific platform.

```ini
# hostapd-5g-ax.conf (illustrative example only)
interface=wlan0
driver=nl80211
ssid=PLANT-OT-AGV
country_code=US
ieee80211d=1
ieee80211h=1                 # DFS/TPC support (needed on DFS channels)
hw_mode=a
channel=36                   # non-DFS U-NII-1 channel
ieee80211n=1
ieee80211ac=1
ieee80211ax=1
ht_capab=[HT40+][SHORT-GI-20][SHORT-GI-40]
vht_oper_chwidth=1           # 80 MHz
vht_oper_centr_freq_seg0_idx=42
he_oper_chwidth=1
he_oper_centr_freq_seg0_idx=42
he_bss_color=12
wmm_enabled=1

# Security: WPA3-Personal with PMF (enterprise 802.1X preferred for OT)
wpa=2
wpa_key_mgmt=SAE FT-SAE
ieee80211w=2
sae_password=ChangeMe-Example

# Fast roaming (802.11r) - key distribution values below are placeholders
ieee80211r=1
mobility_domain=4f57
ft_over_ds=0
nas_identifier=ap1.plant.example
r0kh=ff:ff:ff:ff:ff:ff * 000102030405060708090a0b0c0d0e0f
r1kh=00:00:00:00:00:00 00:00:00:00:00:00 000102030405060708090a0b0c0d0e0f

# Roaming assistance (802.11k / 802.11v)
rrm_neighbor_report=1
rrm_beacon_report=1
bss_transition=1
```

**Measurement commands on a Linux client**

```bash
iw dev wlan0 link                       # current AP, signal, bitrates
iw dev wlan0 station dump               # per-station counters (retries, failures)
iw dev wlan0 survey dump                # channel busy/active time and noise
iw phy phy0 info | grep -E "HE|EHT"     # advertised HE/EHT capabilities
```

**Output**

Illustrative (not measured) `iw dev wlan0 link` output for a 2x2 Wi-Fi 6 client:

```text
Connected to 00:11:22:33:44:55 (on wlan0)
        SSID: PLANT-OT-AGV
        freq: 5180
        signal: -62 dBm
        rx bitrate: 1201.0 MBit/s 80MHz HE-MCS 11 HE-NSS 2 HE-GI 0 HE-DCM 0
        tx bitrate: 960.8 MBit/s 80MHz HE-MCS 9 HE-NSS 2 HE-GI 0 HE-DCM 0
```

| Metric | What to Check |
| --- | --- |
| Signal / SNR | Adequate margin at cell edge (for example ≥ 25 dB SNR for robust high-rate operation, as a guideline) |
| TX retries / failures | High retry ratios indicate interference or poor link quality |
| Channel busy time | Sustained high utilization indicates congestion |
| Bitrate / MCS | A persistently low MCS in a mobile cell indicates coverage or multipath issues |

**PHY rate calculator (Python)**

```python
# PHY data rate calculator for HT/VHT/HE/EHT (single-user, no multi-RU)
N_SD = {
    "HT":  {20: 52, 40: 108},
    "VHT": {20: 52, 40: 108, 80: 234, 160: 468},
    "HE":  {20: 234, 40: 468, 80: 980, 160: 1960},
    "EHT": {20: 234, 40: 468, 80: 980, 160: 1960, 320: 3920},
}
# T_SYM in microseconds, keyed by guard interval in ns
T_SYM = {
    "HT":  {800: 4.0, 400: 3.6},
    "VHT": {800: 4.0, 400: 3.6},
    "HE":  {800: 13.6, 1600: 14.4, 3200: 16.0},
    "EHT": {800: 13.6, 1600: 14.4, 3200: 16.0},
}

def phy_rate_mbps(std, bw_mhz, bits_per_sc, coding, nss, gi_ns):
    return N_SD[std][bw_mhz] * bits_per_sc * coding * nss / T_SYM[std][gi_ns]

cases = [
    ("HT",  20, 6,  5/6, 1, 400),
    ("VHT", 80, 8,  5/6, 2, 400),
    ("HE",  20, 10, 5/6, 1, 800),
    ("HE",  80, 10, 5/6, 2, 800),
    ("EHT", 20, 12, 5/6, 1, 800),
    ("EHT", 160, 12, 5/6, 2, 800),
    ("EHT", 320, 12, 5/6, 2, 800),
]
for c in cases:
    print(f"{c[0]:<3} {c[1]:>3} MHz {c[4]}SS  {phy_rate_mbps(*c):8.1f} Mbps")
```

**Output**

```text
HT   20 MHz 1SS      72.2 Mbps
VHT  80 MHz 2SS     866.7 Mbps
HE   20 MHz 1SS     143.4 Mbps
HE   80 MHz 2SS    1201.0 Mbps
EHT  20 MHz 1SS     172.1 Mbps
EHT 160 MHz 2SS    2882.4 Mbps
EHT 320 MHz 2SS    5764.7 Mbps
```

These are PHY rates. Application-layer throughput is typically substantially lower because of MAC overhead, contention, retries, and rate adaptation.

### Common Pitfalls

- **Designing for peak rate.** Industrial performance is limited by airtime overhead, interference, and roaming, not by peak PHY rates.
- **Using wide channels in dense deployments.** Wide channels lower the noise-floor margin and exhaust channel reuse.
- **Ignoring client capability.** Features such as OFDMA, TWT, MLO, and 6 GHz benefit only clients that support them.
- **Leaving legacy rates and mixed-mode enabled.** Low basic rates and protection modes waste airtime.
- **Relying on DFS channels for roaming-critical paths.** Radar events can trigger channel changes and outages.
- **Skipping on-site validation.** Predictive models cannot capture all industrial RF behavior.
- **Assuming Wi-Fi is deterministic.** Without hard guarantees, keep hard real-time and safety-critical loops on wired or dedicated deterministic links, and use safety black-channel protocols.
- **Overlooking power asymmetry.** AP transmit power much higher than client power creates links that are heard in one direction only. Match AP power to client capability.

**Key Points**

- 802.11n is the legacy baseline, 802.11ac adds 5 GHz capacity, 802.11ax adds efficiency (OFDMA, TWT, BSS Color, 6 GHz), and 802.11be adds MLO, Multi-RU, R-TWT, puncturing, and 320 MHz channels.
- Peak PHY rates follow $R = \frac{N_{SD} \cdot N_{BPSCS} \cdot R_c \cdot N_{SS}}{T_{SYM}}$. Industrial 1x1/2x2 clients on 20/40 MHz operate at a small fraction of headline numbers.
- Small-packet industrial traffic is dominated by per-frame overhead, which motivates OFDMA scheduling and careful airtime budgeting.
- 6 GHz (Wi-Fi 6E/7) provides clean, legacy-free spectrum with mandatory WPA3, subject to regional regulation and client support.
- Roaming quality (802.11k/v/r, channel plan, and cell overlap) is a primary design factor for AGVs and handhelds.
- Standard Wi-Fi provides statistical, not bounded, latency, so use it accordingly alongside wired TSN for hard real-time control.
- Always validate designs with on-site surveys using the actual client hardware.

**Conclusion**

Choosing among 802.11n, ac, ax, and be for an industrial environment is mainly a matter of matching spectrum, client capability, and traffic profile to each generation's strengths. 802.11n persists for legacy support, 802.11ac relieves congestion via 5 GHz, 802.11ax brings scheduled access and efficiency suited to dense IIoT and mobile fleets (with 6E adding clean spectrum), and 802.11be extends this with multi-link and latency-oriented mechanisms as hardware matures. Successful deployments rest on disciplined RF design, security, roaming tuning, and validation more than on the generation label.

**Related Topics**

- Wi-Fi 8 (802.11bn, Ultra High Reliability) goals and timeline [Unverified: standardization schedule may change]
- IEEE 802.11 and TSN integration (time synchronization, traffic scheduling)
- Wireless site survey methodologies (predictive, passive, active) and tools
- Antenna selection and RF propagation modeling for industrial sites
- Roaming optimization for AGV/AMR fleets (802.11k/v/r, client tuning)
- WPA3-Enterprise, EAP-TLS, and certificate lifecycle management for OT
- Private 4G/5G and Wi-Fi comparison for industrial campuses
- Wi-Fi HaLow (802.11ah) for long-range low-power IoT
- Wireless mesh and point-to-point backhaul for outdoor industrial sites
- Industrial protocol behavior over WLAN (PROFINET, EtherNet/IP, OPC UA, MQTT)
- IEC 62443 zone and conduit design for wireless networks