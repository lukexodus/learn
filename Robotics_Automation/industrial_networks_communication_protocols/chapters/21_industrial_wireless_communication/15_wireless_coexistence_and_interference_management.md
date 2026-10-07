## Wireless Coexistence and Interference Management


### Overview and Scope

**Wireless coexistence** is the ability of multiple radio systems to share space, spectrum and time while each still meets its performance requirements. **Interference management** is the set of engineering measures (planning, protocol mechanisms, hardware design, monitoring) that keeps unwanted signals from degrading a link below its required reliability and latency.

Industrial environments make this harder than office or home settings:

- Many unrelated systems are deployed densely in the same hall: Wi-Fi, Bluetooth, IEEE 802.15.4 sensor networks, RFID, sub-GHz telemetry, private cellular.
- The environment is metallic and reflective. It also contains strong broadband noise sources such as variable-frequency drives, welders and induction heaters.
- Application requirements are strict: deterministic latency, high availability, and safety-related communication in some cases.
- Systems are procured and commissioned by different teams (automation, IT, logistics, facilities, vendors), often with no shared spectrum plan.

The consequence of unmanaged interference is usually not outright failure. It shows up as retries, rising latency and jitter, intermittent packet loss and unexplained timeouts, which are the hardest symptoms to diagnose.

### Industrial Wireless Spectrum Landscape

| Band | Typical industrial use | Access model | Typical interference sources |
| --- | --- | --- | --- |
| 125 kHz / 13.56 MHz | LF/HF RFID, NFC (inductive near field) | License-exempt | Variable-frequency drives, switched-mode power supplies, nearby readers |
| Sub-GHz (433, 868, 915 MHz) | LoRaWAN, Wi-SUN, proprietary telemetry, UHF RFID | License-exempt, duty-cycle or listen-before-talk rules | Other sub-GHz devices, UHF RFID readers, cellular uplink in adjacent bands |
| 2.4 GHz ISM (2400–2483.5 MHz) | Wi-Fi, Bluetooth, IEEE 802.15.4 (WirelessHART, ISA100.11a, Zigbee, Thread), proprietary | License-exempt | Microwave ovens, RF heating and drying equipment, adjacent LTE bands |
| 5 GHz U-NII | Wi-Fi, 5G NR-U | License-exempt, dynamic frequency selection and transmit power control in parts | Weather and other radars, dense Wi-Fi |
| 6 GHz (5925–7125 MHz US; 5945–6425 MHz EU) | Wi-Fi 6E/7 | License-exempt with power classes, automated frequency coordination for standard power | Fixed links and incumbents (managed by regulation) |
| 60 GHz | Short-range, high-rate links | License-exempt | Blockage, rarely radio interference |
| Licensed or local-licensed (for example 3.5 GHz band, n77/n78, mmWave) | Private LTE/5G | Licensed, shared (CBRS) or local licenses | Adjacent-operator networks, TDD cross-link interference |

Band plans, power limits and access rules differ by country. Verify the current national regulation for the installation site [Unverified for any specific jurisdiction].

(svg_diagram) The figure below shows how the three common non-overlapping Wi-Fi channels, the 16 IEEE 802.15.4 channels and the Bluetooth LE advertising channels map onto the 2.4 GHz band.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 330" width="100%" role="img" aria-label="2.4 GHz ISM band occupancy (svg_diagram)">
<title>2.4 GHz ISM Band Occupancy (svg_diagram)</title>
<rect x="0" y="0" width="840" height="330" fill="#ffffff" stroke="#b0bec5" />
<text x="420" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">2.4 GHz ISM Band Occupancy (svg_diagram)</text>
<text x="40" y="48" font-family="sans-serif" font-size="12" fill="#1a1a1a">Wi-Fi, 20 MHz channels 1, 6, 11</text>
<rect x="49" y="54" width="198" height="62" rx="4" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="274" y="54" width="198" height="62" rx="4" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<rect x="499" y="54" width="198" height="62" rx="4" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="148" y="82" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Ch 1</text>
<text x="373" y="82" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Ch 6</text>
<text x="598" y="82" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Ch 11</text>
<text x="148" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">2401–2423 MHz</text>
<text x="373" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">2426–2448 MHz</text>
<text x="598" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">2451–2473 MHz</text>
<text x="40" y="146" font-family="sans-serif" font-size="12" fill="#1a1a1a">IEEE 802.15.4 channels 11–26 (2 MHz wide, 5 MHz spacing); green = gaps beside Wi-Fi 1/6/11</text>
<rect x="76" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="121" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="166" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="211" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="256" y="154" width="18" height="30" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<rect x="301" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="346" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="391" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="436" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="481" y="154" width="18" height="30" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<rect x="526" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="571" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="616" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="661" y="154" width="18" height="30" fill="#eceff1" stroke="#78909c" />
<rect x="706" y="154" width="18" height="30" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<rect x="751" y="154" width="18" height="30" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<g font-family="sans-serif" font-size="10" text-anchor="middle" fill="#1a1a1a">
<text x="85" y="174">11</text><text x="130" y="174">12</text><text x="175" y="174">13</text><text x="220" y="174">14</text>
<text x="265" y="174">15</text><text x="310" y="174">16</text><text x="355" y="174">17</text><text x="400" y="174">18</text>
<text x="445" y="174">19</text><text x="490" y="174">20</text><text x="535" y="174">21</text><text x="580" y="174">22</text>
<text x="625" y="174">23</text><text x="670" y="174">24</text><text x="715" y="174">25</text><text x="760" y="174">26</text>
</g>
<text x="40" y="212" font-family="sans-serif" font-size="12" fill="#1a1a1a">Bluetooth LE advertising channels 37, 38, 39</text>
<rect x="49" y="220" width="18" height="24" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<rect x="265" y="220" width="18" height="24" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<rect x="751" y="220" width="18" height="24" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<g font-family="sans-serif" font-size="10" text-anchor="middle" fill="#1a1a1a">
<text x="58" y="236">37</text><text x="274" y="236">38</text><text x="760" y="236">39</text>
</g>
<line x1="40" y1="272" x2="805" y2="272" stroke="#37474f" stroke-width="2" />
<g stroke="#37474f" stroke-width="1.5">
<line x1="40" y1="266" x2="40" y2="278" /><line x1="130" y1="266" x2="130" y2="278" /><line x1="220" y1="266" x2="220" y2="278" />
<line x1="310" y1="266" x2="310" y2="278" /><line x1="400" y1="266" x2="400" y2="278" /><line x1="490" y1="266" x2="490" y2="278" />
<line x1="580" y1="266" x2="580" y2="278" /><line x1="670" y1="266" x2="670" y2="278" /><line x1="760" y1="266" x2="760" y2="278" />
</g>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">
<text x="40" y="294">2400</text><text x="130" y="294">2410</text><text x="220" y="294">2420</text>
<text x="310" y="294">2430</text><text x="400" y="294">2440</text><text x="490" y="294">2450</text>
<text x="580" y="294">2460</text><text x="670" y="294">2470</text><text x="760" y="294">2480</text>
</g>
<text x="812" y="276" font-family="sans-serif" font-size="11" fill="#1a1a1a">MHz</text>
<text x="420" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">With Wi-Fi on channels 1, 6 and 11, only 802.15.4 channels 15, 20, 25 and 26 avoid the Wi-Fi occupied bandwidth</text>
</svg>

### Interference Taxonomy

| Type | Mechanism | Industrial example | Primary countermeasures |
| --- | --- | --- | --- |
| Co-channel | Interferer and victim share the same frequency | Two Wi-Fi cells on one channel; LoRa gateways on the same sub-band | Channel planning, power reduction, spatial separation, cell sizing |
| Adjacent-channel | Energy leaks from neighboring channels through transmitter spectral skirts or receiver selectivity limits | Strong Wi-Fi next to a narrowband 802.15.4 receiver | Frequency guard bands, filtering, distance, lower transmit power |
| Out-of-band and spurious emissions | Harmonics or spurs outside the intended band | Sub-GHz transmitter harmonics landing in a victim band | Compliant hardware, filtering, certified modules |
| Blocking and desensitization | A strong off-channel signal reduces receiver gain or saturates the front end | LTE band adjacent to 2.4 GHz overloading a Bluetooth radio | Front-end band-pass filters, antenna separation |
| Intermodulation | Nonlinear mixing creates products such as $2f_1-f_2$ inside the victim channel | Co-located transmitters sharing a mast or antenna farm | Isolation, linear amplifiers, filtering, frequency planning |
| Cross-technology | Different protocols with different MAC rules and bandwidths collide | Wi-Fi bursts against 802.15.4 packets | Time/frequency separation, adaptive hopping, coexistence managers |
| Hidden node | Two stations cannot hear each other but both reach a common receiver | Mobile clients at opposite ends of a hall | RTS/CTS, cell design, directional antennas |
| Near-far | A nearby transmitter overwhelms a weak distant signal | Handheld next to a sensor receiver | Power control, receiver dynamic range, spacing |
| Self-interference | Multipath and simultaneous transmit/receive within one device or site | Reflections in metal-rich halls; co-located radios | Antenna diversity, careful placement, coexistence signaling between radios |
| Broadband EMI | Impulsive or wideband noise from non-communication equipment | Variable-frequency drives, welders, induction heaters | EMC design, shielded cabling, grounding, distance, frequency selection |
| Intentional | Jamming or deauthentication attacks | Denial-of-service on a production network | Spectrum monitoring, protected management frames, physical security |

### Fundamental Metrics and Models

#### Noise Floor and Signal-to-Interference-plus-Noise Ratio

The thermal noise power in a receiver of bandwidth $B$ with noise figure $NF$ is:

$$N_{dBm} = -174 + 10\log_{10}(B) + NF$$

The quantity that determines whether a packet is decoded is the signal-to-interference-plus-noise ratio:

$$SINR = \frac{S}{I + N}$$

where $I$ is the sum of all interferer powers that fall inside the receiver passband (summed in linear units, not in dB). Each modulation and coding scheme has a minimum SINR threshold. The **link margin** is the difference between the actual SINR and that threshold. Reserving a **fade margin** for multipath and interference is standard industrial practice, and 10–20 dB is a common planning range [Inference: depends on required reliability and environment].

**Example**

An IEEE 802.15.4 receiver (2 MHz bandwidth, 8 dB noise figure) has a noise floor of $-174 + 63.0 + 8 = -103.0\,\text{dBm}$. A 20 MHz Wi-Fi signal places only about $10\log_{10}(2/20) = -10\,\text{dB}$ of its power inside that 2 MHz passband (assuming a flat spectrum).

#### Free-Space Path Loss

$$FSPL_{dB} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

At 2440 MHz and 1 m this is about 40.2 dB. Real industrial paths often show a higher path-loss exponent and large deviations because of metal structures, so treat free-space values as best-case [Inference].

#### Adjacent-Channel Interference Ratio

Adjacent-channel leakage comes from two sides. The **Adjacent Channel Leakage Ratio (ACLR)** describes the interferer's transmit skirt. The **Adjacent Channel Selectivity (ACS)** describes the victim receiver's filtering. They combine as:

$$ACIR = \frac{1}{\frac{1}{ACLR}+\frac{1}{ACS}}$$

Both ratios are in linear units here. Whichever of ACLR or ACS is worse dominates the result.

**Example**

With $ACLR = 40\,\text{dB}$ and $ACS = 33\,\text{dB}$: $10^{-4} + 5.01\times10^{-4} = 6.01\times10^{-4}$, so $ACIR \approx 32.2\,\text{dB}$.

#### Blocking, Co-Site Isolation and Intermodulation

When two transmitters are near each other, the required antenna-to-antenna isolation is:

$$Iso_{req} = P_{tx} - P_{block}$$

where $P_{block}$ is the strongest off-channel level the victim receiver tolerates (from its datasheet or test report). Free-space distance for a given isolation follows from the FSPL formula.

**Example**

A 20 dBm transmitter and a victim receiver that tolerates $-30\,\text{dBm}$ blocking (illustrative value) require 50 dB isolation. At 2.44 GHz, $d = 10^{(50-40.2)/20} \approx 3.1\,\text{m}$ in free space. Directional antennas, polarization offset or shielding reduce this distance.

Two strong interferers at $f_1$ and $f_2$ create third-order products at $2f_1-f_2$ and $2f_2-f_1$. The input-referred product level is:

$$P_{IM3} = 3P_{in} - 2\,IIP3 \quad (\text{dBm, per-tone input power})$$

**Example**

With $IIP3 = -10,\text{dBm}$ and two interferers at $-40\,\text{dBm}$ each: $P_{IM3} = 3(-40) - 2(-10) = -100\,\text{dBm}$. This is well above the $-103\,\text{dBm}$ noise floor of the earlier example, so it would raise the effective noise floor.

#### Time-Domain Collision Probability

For a victim packet of duration $T_v$ and interfering bursts arriving as a Poisson process of rate $\lambda$ with duration $T_b$, the probability that at least one burst overlaps the packet is:

$$P_{overlap} = 1 - e^{-\lambda\,(T_v + T_b)}$$

For pure ALOHA-style random access at offered load $G$ the collision probability is $1-e^{-2G}$, and for slotted access $1-e^{-G}$. Overlap does not always mean loss, because a sufficiently strong victim signal can be captured despite interference (the **capture effect**). Therefore $P_{overlap}$ is an upper bound for packet loss [Inference: capture thresholds depend on modulation and receiver design].

#### Frequency-Hopping Loss Model

For a hopping network with $N_c$ usable channels of which $N_b$ are affected by interferers, a simplified per-attempt failure probability is:

$$P_f \approx \frac{N_b}{N_c}\,\beta\,\gamma$$

where $\beta$ is the fraction of time the interferer is active and $\gamma$ is the probability that an overlapped packet is lost. With $k$ retransmissions on independently chosen channels, delivery probability is approximately $1 - P_f^{k}$ [Inference: independence between attempts is an idealization, and real interferers are bursty and correlated].

**Example**

WirelessHART-style hopping uses 15 channels (11–25). One Wi-Fi 20 MHz channel blocks about 4 of them. With the Wi-Fi active 30% of the time and $\gamma = 1$: $P_f = (4/15)(0.3) = 0.08$. Three retries then give $1 - 0.08^3 \approx 99.95\%$ delivery. If Wi-Fi occupies channels 1, 6 and 11 simultaneously, 12 of the 15 channels are affected and $P_f = (12/15)(0.3) = 0.24$.

**Key Points**

- SINR, not raw received power, determines link success. Always sum interferers in linear units.
- Adjacent-channel problems are limited by the worse of transmitter leakage and receiver selectivity.
- Frequency diversity (hopping) reduces the impact of narrowband or channel-specific interference but cannot fix wideband interference covering most of the band.

### Cross-Technology Interactions

#### Wi-Fi and IEEE 802.15.4

- IEEE 802.15.4 (2.4 GHz) uses O-QPSK with direct-sequence spreading, a 2 Mchip/s chip rate and 250 kb/s data rate. The spreading gives about 9 dB of processing gain. Channels are about 2 MHz wide with 5 MHz spacing, and a maximum PHY frame is 133 bytes (about 4.3 ms on air).
- Wi-Fi OFDM transmissions are wideband and bursty. A Wi-Fi sender decides the channel is busy through preamble detection (about $-82\,\text{dBm}$ for a 20 MHz channel) or energy detection (about $-62\,\text{dBm}$). A low-power narrowband 802.15.4 signal often falls below these thresholds. The Wi-Fi side may therefore not defer to it, so 802.15.4 devices bear most of the burden.
- Mitigation is therefore mostly on the 802.15.4 side: choose channels in the gaps beside Wi-Fi, use hopping with blacklisting, give links adequate fade margin, and where possible place Wi-Fi access points away from sensor receivers.

#### Wi-Fi and Bluetooth

Classic Bluetooth and Bluetooth LE hop across the 2.4 GHz band. **Adaptive Frequency Hopping (AFH)** lets a master mark bad channels and avoid them, down to a minimum of 20 channels for classic Bluetooth. Where a Wi-Fi and a Bluetooth radio share one device or board, a **packet traffic arbitration** scheme (wired signals or a firmware interface between the two radios) schedules transmissions to avoid self-interference. IEEE 802.15.2 is a recommended practice describing coexistence of personal-area networks with other devices in unlicensed bands.

#### Sub-GHz Systems

Systems in 863–870 MHz (EU) and 902–928 MHz (US) include LoRaWAN, Wi-SUN, proprietary telemetry and UHF RFID readers. UHF RFID is a reader-and-passive-tag identification technology: the reader emits a strong continuous carrier in the same region where weak LoRa or telemetry signals operate. Reader carriers are a well-known source of desensitization for nearby sub-GHz receivers, and channelization (for example the 865–868 MHz EU RFID channels versus the LoRa sub-bands) plus antenna separation are the first measures [Inference: severity depends on reader power and receiver filtering].

LoRa (chirp spread spectrum) tolerates some co-channel interference through spreading, and different spreading factors are quasi-orthogonal. Strong same-SF collisions still destroy packets, and the stronger packet is often captured.

#### Licensed and Private Cellular Networks

- Licensed spectrum removes unmanaged third-party interference, but not interference from other licensees in adjacent frequencies or from a neighbor's network on the same band.
- In TDD bands, networks of different operators or sites need **aligned frame structure and time synchronization** (GNSS- or PTP-based, with accuracy on the order of microseconds [Unverified for specific bands and regulators]). Otherwise one network's downlink burst hits another's uplink reception (**cross-link interference**).
- Guard bands, filters and coordinated downlink/uplink slot patterns reduce adjacent-operator interference.
- In shared-spectrum frameworks such as CBRS (US 3.5 GHz, with a Spectrum Access System coordinating incumbent, priority-licensed and general-access users), a central database assigns channels and power limits.

#### Non-Communication EMI

- Variable-frequency drives produce switching edges with high dv/dt. Their PWM harmonics extend into the MHz range and can couple into cables, affecting LF and HF RFID readers and low-level analog signals.
- Arc welding creates broadband impulsive noise. Induction heaters and RF dryers operate in ISM bands and can radiate near 13.56 MHz, 27 MHz or 2.45 GHz [Inference: emission levels depend on shielding and equipment class].
- Relevant EMC standards include IEC 61000-6-2 (industrial immunity), IEC 61000-6-4 (industrial emissions), IEC 61000-4-3 (radiated RF immunity), IEC 61000-4-6 (conducted RF immunity) and CISPR 11 (industrial, scientific and medical equipment emissions).
- Wireless devices should be selected with immunity levels appropriate to the zone (for example a 10 V/m test level for many industrial environments) and installed away from drive cabinets and unshielded power cabling.

### Coexistence Mechanisms by Layer

| Layer | Mechanism | How it helps |
| --- | --- | --- |
| Spectrum planning | Channel assignment, band separation (for example sensors at 2.4 GHz, mobile clients at 5/6 GHz), guard bands | Prevents co-channel and adjacent-channel overlap by design |
| PHY | Transmit power control, spreading and coding, directional/sector antennas, receiver filtering | Reduces interference footprint; improves tolerance |
| PHY/MAC | **Clear Channel Assessment (CCA)** and **Listen-Before-Talk (LBT)** | Transmitter defers if the channel is busy |
| MAC (Wi-Fi) | RTS/CTS, EDCA priorities, BSS coloring and spatial reuse (802.11ax), OFDMA scheduling, airtime fairness | Handles hidden nodes, shares airtime, allows safe reuse |
| MAC (Wi-Fi 5 GHz) | Dynamic Frequency Selection (DFS) with radar detection | Protects radar; forces channel changes |
| MAC (802.15.4) | CSMA/CA, **Time-Slotted Channel Hopping (TSCH)**, channel blacklisting | Frequency diversity and deterministic scheduling |
| MAC (Bluetooth) | Adaptive Frequency Hopping | Avoids occupied channels |
| Network/management | Central coexistence manager, shared channel database, cell-size tuning | Coordinates multiple systems under common rules |
| Operations | Continuous spectrum monitoring, KPI alarms | Detects new interferers before they cause outages |

**TSCH refresher:** Time-Slotted Channel Hopping is a MAC mode of IEEE 802.15.4 (used in WirelessHART and 6TiSCH) in which every link has a scheduled time slot and a channel offset. The frequency used in each slot is:

$$ch = F\big[(ASN + o_{ch}) \bmod N_{ch}\big]$$

where $ASN$ is the absolute slot number (counted since network start), $o_{ch}$ the channel offset assigned to the link, $N_{ch}$ the number of channels in the hopping list and $F$ the hopping-sequence table. Consecutive transmissions of one link therefore land on different channels, and blacklisting removes poor channels from $F$.

#### Hidden Node and RTS/CTS

```mermaid
sequenceDiagram
    participant A as Station A
    participant AP as Access Point
    participant C as Station C
    Note over A,C: A and C cannot hear each other but both reach the AP
    A->>AP: RTS (carries duration)
    AP-->>A: CTS (carries duration)
    AP-->>C: CTS overheard
    Note over C: Sets NAV and defers transmission
    A->>AP: DATA
    AP-->>A: ACK
    Note over C: NAV expires, C may contend again
```

RTS/CTS adds overhead and is most beneficial with long frames and a real hidden-node population. Behavior depends on vendor configuration thresholds.

#### Listen-Before-Talk Logic

```mermaid
flowchart TD
    A["Frame ready to send"] --> B["Perform CCA on channel"]
    B --> C{"Energy or carrier above threshold?"}
    C -- No --> D["Transmit frame"]
    C -- Yes --> E["Back off random interval"]
    E --> F{"Retry limit reached?"}
    F -- No --> B
    F -- Yes --> G["Drop frame or switch channel and report failure"]
    D --> H["Wait for acknowledgment"]
    H --> I{"ACK received?"}
    I -- Yes --> J["Success"]
    I -- No --> E
```

Thresholds, backoff window sizes and retry limits are protocol- and regulation-specific. For example, ETSI EN 300 328 classifies 2.4 GHz equipment as adaptive (LBT or detect-and-avoid) or non-adaptive, with different duty-cycle and power conditions.

### Technology-Specific Guidance

#### Wi-Fi in Industrial Halls

- **Channel plan:** use 20 MHz channels in dense deployments. In 2.4 GHz use only channels 1, 6 and 11 (or 1, 5, 9, 13 where regional rules and 20 MHz OFDM permit, accepting that spacing is tight). Prefer 5 and 6 GHz for client traffic and keep 2.4 GHz for legacy or specific devices.
- **Cell design:** use more access points at lower transmit power rather than few at high power. Lower power reduces co-channel overlap and improves SINR. Set minimum data rates (disable legacy 802.11b rates) so low-rate frames do not consume airtime.
- **Beacon overhead:** limit the number of SSIDs, because each SSID adds management frames on air.
- **DFS channels:** radar events force a channel move and a channel availability check (60 s typical, longer on some weather-radar channels), which disrupts mobile clients. For AGVs and other roaming clients, consider non-DFS channels or well-tested DFS handling.
- **Roaming:** fast-roaming features (802.11r/k/v) shorten handoffs, but background scanning of many channels adds airtime and latency.
- **Wi-Fi 6/6E/7:** BSS coloring, OFDMA, target wake time and the cleaner 6 GHz band reduce contention. Wi-Fi 7 adds multi-link operation. Benefits depend on client support and need to be validated in the target environment [Unverified].

#### IEEE 802.15.4 Process-Automation Networks (WirelessHART, ISA100.11a)

- Both use the 802.15.4 2.4 GHz PHY with channel hopping and blacklisting (standardized as IEC 62591 for WirelessHART and IEC 62734 for ISA100.11a). WirelessHART uses 15 channels (11–25) with 10 ms time slots.
- Keep Wi-Fi channels 1, 6, 11 from all being active in the same area, or accept reduced hopping diversity.
- Mesh routing provides path diversity: if one link is degraded, retries and alternate routes carry the traffic.

#### Bluetooth and BLE

- Enable AFH. Keep advertising and scanning duty cycles within necessary limits, because advertising on the three fixed advertising channels is not hopped.
- For BLE asset-tracking infrastructure, plan gateway density with the expected tag advertising rate in mind.

#### LoRaWAN and Sub-GHz

- Respect regional duty-cycle or LBT rules (EU sub-bands commonly limit duty cycle to 0.1%, 1% or 10% depending on frequency [Unverified for exact bands]).
- Use adaptive data rate and gateway diversity, and avoid deploying transmitters or readers that sit close to gateway receivers without filtering.

#### Private LTE/5G

- Obtain spectrum (local license, CBRS or operator-provided slice) and coordinate TDD frame configuration with neighbors. Plan guard bands and antenna down-tilt.
- Check adjacent-band blocking of other wireless systems and install filters where needed. For example, LTE bands near 2.3 GHz and 2.5–2.7 GHz are adjacent to the 2.4 GHz ISM band, and nearby high-power cellular equipment can desensitize unfiltered 2.4 GHz receivers.

#### RFID and NFC

- UHF RFID readers use channel plans and dense-reader modes to avoid reader-to-reader interference. HF/LF readers are inductive and most affected by conducted and magnetic-field noise from drives and power electronics.
- Keep reader antennas away from drive cabling, use shielded and properly grounded cables, and give neighboring readers separate time slots or frequencies.

### Regulatory and Standards Framework

| Domain | Reference | Relevance |
| --- | --- | --- |
| 2.4 GHz wideband data | ETSI EN 300 328 | Adaptivity (LBT/DAA), power and duty-cycle rules in Europe |
| 5 GHz RLAN | ETSI EN 301 893 | DFS, transmit power control |
| Short-range devices (25 MHz–1 GHz) | ETSI EN 300 220 | Sub-GHz duty cycle, LBT |
| UHF RFID | ETSI EN 302 208 | Channel plan and power for 865–868 MHz |
| US unlicensed | FCC Part 15 (for example 15.247, 15.407) | 2.4/5 GHz rules, hopping and power limits |
| US shared 3.5 GHz | FCC Part 96 (CBRS) | Three-tier sharing, Spectrum Access System |
| Personal-area coexistence | IEEE 802.15.2 | Recommended practice for coexistence |
| Industrial coexistence | IEC 62657 series | Coexistence management and spectrum considerations for industrial wireless [Unverified: part numbers and editions] |
| Process automation wireless | IEC 62591 (WirelessHART), IEC 62734 (ISA100.11a), IEC 62601 (WIA-PA) | Hopping, blacklisting and network management profiles |
| Industrial cybersecurity | IEC 62443 | Zone/conduit security for wireless infrastructure |
| EMC | IEC 61000-6-2, IEC 61000-6-4, CISPR 11 | Immunity and emission requirements |
| Cellular radio | 3GPP TS 38.104 and related | Base-station radio requirements, including adjacent-channel limits |

### Coexistence Engineering Process

```mermaid
flowchart TD
    A["Inventory radios, bands, powers, duty cycles, locations"] --> B["Classify applications by criticality and latency needs"]
    B --> C["Survey: spectrum scan, noise floor, site RF map"]
    C --> D["Assign bands and channels, set power and cell size"]
    D --> E["Select protocol mechanisms: hopping, LBT, DFS, scheduling"]
    E --> F["Add physical measures: antenna placement, filters, shielding"]
    F --> G["Commission and validate with test traffic"]
    G --> H{"KPIs within targets?"}
    H -- No --> D
    H -- Yes --> I["Document plan in a wireless asset register"]
    I --> J["Operate: continuous monitoring and change control"]
    J --> K{"New system or alarm?"}
    K -- Yes --> C
    K -- No --> J
```

**Steps in detail**

1. **Inventory:** list every radio (including vendor-supplied machine radios, handhelds, RFID readers, building systems), its frequency, power, antenna, duty cycle and location. Unknown radios are the main source of surprises.
2. **Criticality classification:** separate safety-related or deterministic traffic from best-effort traffic. Put the former on the most protected resource (licensed spectrum, wired fallback, dedicated channel plan).
3. **Survey:** capture spectrum occupancy over representative production periods, because interference often follows shifts, machine cycles or maintenance activity.
4. **Plan:** assign channels, power and cell layout. Decide which technologies share a band and what separation (frequency, distance, time) they need.
5. **Mechanisms:** enable the protocol-level features appropriate to each technology, and configure blacklist policies deliberately.
6. **Physical measures:** place antennas for isolation, add band-pass filters, use directional antennas and fix EMC issues at the source.
7. **Validation:** test with realistic load and mobility, including worst-case positions and equipment states.
8. **Documentation and change control:** record the plan. Require a coexistence check before any new radio is installed.

### Measurement and Site Survey

- **Spectrum analysis:** a spectrum analyzer or software-defined radio with swept and real-time views shows occupancy, persistence and waterfall plots. This is the only way to see non-protocol noise sources and non-Wi-Fi interferers.
- **Protocol analysis:** packet capture and radio telemetry (RSSI, link quality, retry counters, channel utilization, PER) show how a specific protocol experiences the environment.
- **Passive vs active survey:** a passive survey measures what is already on air. An active survey associates to or tests the actual network to measure throughput, retries and roaming behavior.
- **Time dimension:** capture over hours or days, and mark machine cycles, shift changes and maintenance windows.
- **Reference measurements:** record the noise floor per channel in a quiet state and under load, so later deviations are clear.
- **Acceptance criteria:** define target values (for example minimum SNR, maximum retry rate, packet-delivery ratio and latency percentiles) before commissioning.

**Example**

Python helper that finds IEEE 802.15.4 channels that avoid given Wi-Fi 2.4 GHz channels (using a conservative ±11 MHz Wi-Fi span and a ±1 MHz 802.15.4 span):

```python
def wifi_span_24(ch, half_width=11):          # Wi-Fi channels 1-13, 5 MHz spacing
    fc = 2407 + 5 * ch
    return fc - half_width, fc + half_width

def ieee802154_span(k, half_width=1):         # 802.15.4 channels 11-26
    fc = 2405 + 5 * (k - 11)
    return fc - half_width, fc + half_width

def free_channels(wifi_channels):
    spans = [wifi_span_24(c) for c in wifi_channels]
    free = []
    for k in range(11, 27):
        lo, hi = ieee802154_span(k)
        if not any(lo < w_hi and hi > w_lo for w_lo, w_hi in spans):
            free.append(k)
    return free

for label, plan in [("Wi-Fi 1/6/11", (1, 6, 11)),
                    ("Wi-Fi 1/5/9/13", (1, 5, 9, 13)),
                    ("Wi-Fi 1/11", (1, 11))]:
    print(f"{label:<16}-> {free_channels(plan)}")
```

**Output**

```plaintext
Wi-Fi 1/6/11    -> [15, 20, 25, 26]
Wi-Fi 1/5/9/13  -> []
Wi-Fi 1/11      -> [15, 16, 17, 18, 19, 20, 25, 26]
```

The four-channel Wi-Fi plan leaves no clear 802.15.4 channel, which illustrates why the Wi-Fi channel plan and the sensor-network channel plan must be designed together.

**Example**

Python calculator for noise floor, SINR, adjacent-channel interference ratio and collision probability, using the scenarios from the Fundamental Metrics section (victim signal $-65\,\text{dBm}$, a 20 dBm Wi-Fi access point, an 802.15.4 receiver of 2 MHz bandwidth, 133-byte frames at 250 kb/s, and 100 Wi-Fi bursts per second of 0.3 ms each):

```python
import math

def noise_dbm(bw_hz, nf_db):
    return -174.0 + 10 * math.log10(bw_hz) + nf_db

def fspl_db(d_m, f_mhz):
    return 20 * math.log10(d_m / 1000) + 20 * math.log10(f_mhz) + 32.44

def to_mw(dbm):
    return 10 ** (dbm / 10)

def to_dbm(mw):
    return 10 * math.log10(mw)

def sinr_db(s_dbm, interferers_dbm, n_dbm):
    total_mw = sum(to_mw(i) for i in interferers_dbm) + to_mw(n_dbm)
    return s_dbm - to_dbm(total_mw)

def acir_db(aclr_db, acs_db):
    return -10 * math.log10(10 ** (-aclr_db / 10) + 10 ** (-acs_db / 10))

def p_overlap(rate_hz, t_victim_s, t_burst_s):
    return 1 - math.exp(-rate_hz * (t_victim_s + t_burst_s))

N = noise_dbm(2e6, 8)
S = -65.0
BAND_FRACTION_DB = 10 * math.log10(2 / 20)    # 2 MHz receiver inside a 20 MHz Wi-Fi signal

def interferer_dbm(d_m, wall_db=0.0, tx_dbm=20.0):
    return tx_dbm - fspl_db(d_m, 2440) - wall_db + BAND_FRACTION_DB

far = interferer_dbm(60, wall_db=20)
near = interferer_dbm(6)
print(f"noise floor (2 MHz, NF 8 dB): {N:.1f} dBm")
print(f"far Wi-Fi AP : I = {far:.1f} dBm, SINR = {sinr_db(S, [far], N):.1f} dB")
print(f"near Wi-Fi AP: I = {near:.1f} dBm, SINR = {sinr_db(S, [near], N):.1f} dB")
print(f"ACIR(ACLR 40 dB, ACS 33 dB) = {acir_db(40, 33):.1f} dB")

t_pkt = 133 * 8 / 250_000
p = p_overlap(100, t_pkt, 0.0003)
print(f"packet time = {t_pkt * 1e3:.3f} ms, P(overlap) = {p:.3f}, "
      f"delivery with 3 independent attempts = {1 - p ** 3:.3f}")
```

**Output**

```plaintext
noise floor (2 MHz, NF 8 dB): -103.0 dBm
far Wi-Fi AP : I = -85.8 dBm, SINR = 20.7 dB
near Wi-Fi AP: I = -45.8 dBm, SINR = -19.2 dB
ACIR(ACLR 40 dB, ACS 33 dB) = 32.2 dB
packet time = 4.256 ms, P(overlap) = 0.366, delivery with 3 independent attempts = 0.951
```

The same sensor link has a healthy 20.7 dB SINR with a distant, wall-attenuated access point and falls to $-19.2$ dB when an access point is 6 m away. The overlap probability and the three-attempt figure are idealized (independent attempts, no capture effect), so measured results will differ.

### Monitoring and Operational KPIs

| KPI | Meaning | Typical action when degraded |
| --- | --- | --- |
| Noise floor per channel | Rise indicates a new interferer or EMI source | Locate the source; re-plan channel; fix EMC |
| SNR / SINR at the receiver | Margin against modulation threshold | Adjust power, antenna position, channel |
| Retry rate / PER | Fraction of frames needing repetition | Inspect for co-channel or hidden-node problems |
| Channel utilization (airtime) | Share of time the channel is busy | Redistribute clients, add channels, lower rates of legacy devices |
| Packet delivery ratio | End-to-end success including retries | Check hopping list, mesh paths, blacklist |
| Latency and jitter percentiles | Impact on control traffic | Prioritize traffic; move critical traffic to cleaner spectrum |
| Roaming time (mobile clients) | Handoff delay | Tune roaming parameters, reduce scanning load |
| Radar/DFS event count (5 GHz) | Forced channel changes | Move to non-DFS channels where mobility requires |
| Reader error and collision counts (RFID) | Reader-to-reader or EMI effects | Reassign channels, adjust power, add time slots |

Set alarms on **change relative to baseline** as well as absolute thresholds, because many interference events begin with small but sudden shifts.

### Troubleshooting Guide

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| Sensor network packet loss rises when the Wi-Fi network is busy | Channel overlap between 802.15.4 and Wi-Fi | Compare channel plans; shift sensor channels to the gaps or blacklist overlapped channels |
| Wi-Fi throughput drops and retries rise at a specific spot | Co-channel overlap, hidden node, nearby EMI | Spectrum scan at that position; reduce power; check RTS/CTS; inspect nearby drives or welders |
| Bluetooth audio or sensor dropouts near Wi-Fi access points | Overlapping hopping and Wi-Fi traffic | Verify AFH; reposition access points; move Wi-Fi to 5/6 GHz |
| UHF reader desensitizes a nearby sub-GHz receiver | Strong reader carrier near the victim | Increase separation; add filtering; reduce reader power; use channel offset |
| Private 5G uplink degraded at certain times | Neighbor network with misaligned TDD pattern | Align frame structure and synchronization; check guard bands |
| Intermittent failures only when a machine runs | Broadband EMI from the machine | Spectrum capture while running; improve shielding and grounding; relocate antennas |
| Mobile clients lose connectivity after radar events | DFS channel switch | Use non-DFS channels in mobile areas |
| Frequent failures only in one frequency region | Narrowband interferer | Blacklist affected channels; locate and remove the source |
| All radios degrade near a high-power transmitter | Receiver blocking or intermodulation | Increase isolation; install band-pass filters; separate antennas |

### Security Considerations

Jamming and deauthentication are intentional forms of interference. Defenses include continuous spectrum monitoring with alerts for unexplained noise-floor rises, protected management frames for Wi-Fi (802.11w), authenticated and encrypted links, physical control of the site perimeter and a fallback path (wired or alternate band) for critical functions. Under IEC 62443, treat wireless access points and gateways as network assets within defined zones, with controlled conduits to the rest of the plant network.

### Conclusion

Coexistence is an engineering discipline rather than a configuration option: it requires knowing what radios exist, how they share spectrum, and how each protocol reacts to the others. The most reliable industrial deployments combine four elements: a documented spectrum and channel plan, protocol mechanisms suited to each technology (hopping, listen-before-talk, scheduling, power control), physical measures (antenna placement, filtering, EMC), and continuous monitoring with change control. Most field problems are traced not to a faulty radio but to an unmanaged addition or an unplanned overlap.

**Related Topics**

- IEEE 802.15.4 TSCH scheduling and 6TiSCH architecture
- IEC 62591 (WirelessHART) and IEC 62734 (ISA100.11a) network management and channel blacklisting
- Wi-Fi 6/6E/7 for industrial use: OFDMA, BSS coloring, multi-link operation, roaming
- Private 5G TDD synchronization, spectrum licensing and CBRS Spectrum Access System
- Time-Sensitive Networking and wireless deterministic networking
- RF site survey methodology and spectrum analyzer interpretation
- EMC design for drives, welding and power electronics (IEC 61000 series, CISPR 11)
- Antenna design, isolation and filter selection for co-located radios
- Jamming detection and wireless intrusion prevention
- IEC 62657 coexistence management and wireless asset registers