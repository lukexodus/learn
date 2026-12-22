## Interference, Coexistence and Spectrum Regulation


### Overview

Robots, automated guided vehicles (AGVs), autonomous mobile robots (AMRs), cobots and fixed automation cells depend on radio links for fleet orchestration, teleoperation, sensor offload, localization, wireless I/O, and sometimes safety signalling. Radio spectrum is a shared, finite and legally governed resource, and the energy a receiver sees is never only the energy it wants. Three related disciplines govern this:

- **Interference** is unwanted energy inside a receiver's passband or front end that lowers the signal-to-interference-plus-noise ratio (SINR) and raises packet error rate, retransmissions, latency and jitter.
- **Coexistence** is the engineering of multiple radio systems, with different protocols, owners and priorities, so that each meets its performance target in the same place and time. It uses frequency, time, space, power and protocol-level mechanisms.
- **Spectrum regulation** is the legal and administrative framework (international allocations, national rules, equipment certification) that decides who may transmit where, at what power, and with what obligations toward other users.

In robotics the consequences are physical. A degraded link shows up as stuttering teleoperation, AMR fleet stalls, missed handshakes with a safety controller, or robots that halt mid-aisle. A non-compliant product can be barred from a market.

**Key Points**

- Licence-exempt bands (2.4 GHz, 5 GHz, 6 GHz, sub-GHz ISM) give no protection from interference. Devices must accept it and must not cause harmful interference.
- Most real-world "Wi-Fi problems" are interference-limited (SINR is low because of co-channel or adjacent-channel energy), not noise-limited (RSSI is low).
- Coexistence is solved at several layers: spectrum choice, channel/power/antenna planning, protocol features, application-level resilience, and monitoring.
- Regulatory domain, certification and duty-cycle constraints are architecture inputs, not afterthoughts, especially for robots shipped to multiple countries.
- Always measure on site. Models give starting points, not guarantees, and behavior varies by chipset, driver, firmware and regulatory domain.

---

### Fundamentals of RF Interference

#### Noise Floor, SNR and SINR

The thermal noise floor of a receiver with bandwidth $B$ (Hz) and noise figure $NF$ (dB) is:

$$N_{dBm} = -174 + 10\log_{10}(B) + NF$$

For a 20 MHz Wi-Fi channel and $NF = 6$ dB, $N \approx -95$ dBm.

The quantity that determines achievable modulation and coding is SINR:

$$\text{SINR} = \frac{P_S}{N + \sum_{k} P_{I,k}}$$

A system is **noise-limited** when $\sum P_{I,k} \ll N$ (a coverage problem) and **interference-limited** when $\sum P_{I,k} \gg N$ (a capacity and planning problem). Adding transmit power does not fix interference-limited links when the interferer scales with it.

The Shannon bound $C = B\log_2(1+\text{SINR})$ is an upper limit. Real modems need several dB more SINR for a given spectral efficiency, and the gap depends on implementation.

**Protection criterion.** Spectrum-sharing studies commonly use an interference-to-noise ratio of $I/N = -6$ dB. This raises the effective noise floor by about

$$10\log_{10}(1 + 10^{-0.6}) \approx 0.97 \text{ dB}$$

so the victim receiver loses roughly 1 dB of sensitivity.

#### Interference Taxonomy

| Category | Mechanism | Typical Example | Primary Mitigation |
| --- | --- | --- | --- |
| Co-channel, same technology | Contention for airtime, collisions, hidden nodes | Two APs on channel 36 within mutual range | Channel planning, BSS Coloring, power reduction |
| Co-channel, cross-technology | Different MACs cannot decode each other's preambles | BLE or 802.15.4 packets overlapping Wi-Fi | Adaptive frequency hopping, scheduling, listen-before-talk |
| Adjacent-channel | Transmitter spectral leakage plus limited receiver selectivity | AP on channel 40 close to a robot linked on channel 44 | Guard channels, spacing, filtering |
| Out-of-band / blocking | A strong signal outside the band saturates the LNA | High-power transmitter near a sensitive receiver | Band-pass filtering, isolation, band separation |
| Intermodulation | Receiver or transmitter nonlinearity mixes two or more signals | Two strong signals producing a third-order product in-band | Linearity, filtering, power control |
| Harmonic / spurious | Emissions at multiples or unrelated frequencies | Clock or DC-DC harmonics landing in a receive band | Layout, shielding, filtering |
| Broadband EMI | Impulsive or wideband noise from switching and arcing | Servo drives, welding, LED drivers | Shielding, grounding, cable practice, distance |
| Self-interference (co-site) | Multiple radios or digital noise on one platform | Wi-Fi + BLE + cellular modem on one robot | Antenna isolation, coexistence interfaces, shielding |
| Intentional | Jamming or deauthentication | Reactive jammer, GNSS jamming | Detection, protected management frames, fallback modes |

Multipath fading is not interference, but it also degrades SINR, and its effects add to interference in mobile robots.

#### Receiver Non-Idealities

- **Adjacent-channel selectivity (ACS)** and transmitter **adjacent-channel leakage ratio (ACLR)** combine into the effective adjacent-channel interference ratio (ACIR), with all ratios in linear units:

$$\text{ACIR} = \left(\frac{1}{\text{ACLR}} + \frac{1}{\text{ACS}}\right)^{-1}$$

The worse of the two dominates.

- **Third-order intermodulation (IM3).** For two equal tones at input power $P_{in}$ (dBm) and a receiver with input-referred third-order intercept point $IIP3$ (dBm), the in-band product appears at:

$$P_{IM3} = 3P_{in} - 2\,IIP3$$

**Example:** two interferers at −40 dBm and $IIP3 = -10$ dBm give $P_{IM3} = -100$ dBm. Against a −95 dBm noise floor this raises the noise by about 1.2 dB, which is a mild desensitization. At −30 dBm each, the product rises to −70 dBm and becomes disruptive.

- **Desensitization (desense).** A strong off-channel signal compresses the LNA or raises reciprocal-mixing noise, reducing sensitivity even without any in-band energy.
- **Near-far problem.** A nearby transmitter on an adjacent channel can overwhelm a distant desired signal. This is common when a robot passes close to an AP on a neighboring channel.

#### Hidden Nodes, Exposed Nodes and Capture

- **Hidden node:** stations A and C can both hear B but not each other, so carrier sensing cannot prevent simultaneous transmissions that collide at B. RTS/CTS (request-to-send / clear-to-send) reservations mitigate this at an airtime cost.
- **Exposed node:** a node defers unnecessarily because it hears a transmission that would not actually interfere with its own receiver.
- **Capture effect:** when two frames collide, the stronger one may still be decoded if its SIR exceeds a threshold. This makes link behavior non-linear and strongly position dependent.

---

### Interference Sources in Robotic Environments

| Source | Spectral Signature | Typical Impact | Mitigation |
| --- | --- | --- | --- |
| Microwave ovens and RF heaters (2.45 GHz) | Wideband, pulsed at mains half-cycle rate, centred around 2.45 GHz | Severe loss on upper 2.4 GHz Wi-Fi channels, BLE and 802.15.4 | Relocate, shield, move to 5/6 GHz |
| Variable-frequency drives and servo drives | PWM-edge broadband noise and harmonics, from kHz up to hundreds of MHz | Raises noise floor on sub-GHz and VHF/UHF links, disturbs sensors | Shielded motor cables with 360° terminations, common-mode chokes, line/sine filters, separation |
| Arc welding and plasma cutting | Impulsive broadband up to GHz | Burst errors on all bands nearby | Distance, frequency separation, retransmission margin |
| Switching power supplies and DC-DC converters | Narrowband comb of spurs and harmonics | Receive-band spurs, GNSS degradation | Filtering, layout, shielding, spread-spectrum clocking |
| USB 3.x ports, cables and devices | Broadband noise around 2.4–2.5 GHz | Reduces 2.4 GHz Wi-Fi/BLE sensitivity on the same robot | Shielded cables and connectors, antenna separation, use 5/6 GHz |
| Other Wi-Fi networks and BLE devices | OFDM or hopping bursts | Contention and collisions | Channel planning, band steering |
| Weather and other radar near 5 GHz | Short, high-power pulses | Triggers DFS channel evacuation | Non-DFS channels, site survey of radar events |
| UHF RFID readers | High-power carriers, hopping or fixed channels | Blocking and interference to sub-GHz radios | Frequency separation, filtering, dense-reader channel plans |
| Cellular networks | LTE bands 40 (2300–2400 MHz) and 41 (2496–2690 MHz) bracket the 2.4 GHz ISM band | Out-of-band blocking and co-site issues on devices with both radios | Filters, isolation, coexistence interfaces |
| GNSS jammers (privacy devices) | Swept or continuous noise around L1 (1575.42 MHz) | Loss of GNSS-based outdoor navigation | Multi-band/multi-constellation receivers, antenna nulling, inertial and LiDAR fallback |
| Other robots' radars (24, 60, 77–81 GHz) | FMCW chirps | Mutual radar interference, raised noise floor | Chirp randomization, scheduling, band selection |

#### On-Robot Co-Site Design Practices

- Place antennas high and clear of metal masts and motor cabling. Keep them away from USB 3.x ports and DC-DC converters, and verify with a spectrum analyzer.
- Use at least $\lambda/2$ antenna spacing for diversity or MIMO, which is about 6 cm at 2.4 GHz and 2.7 cm at 5.5 GHz. More spacing and orthogonal polarization improve isolation.
- Route RF cables away from power and motor cables. Terminate cable shields at 360° and add ferrites or common-mode chokes on USB, display and motor-drive cables.
- Estimate required isolation between an aggressor transmitter and a victim receiver:

$$\text{Isolation}_{dB} \ge P_{Tx} - L_{filter} - P_{I,max}$$

**Example (hypothetical numbers):** aggressor transmits 20 dBm, filter rejection at the victim is 30 dB, and the victim tolerates −40 dBm at its front end. The required antenna-to-antenna isolation is $20 - 30 + 40 = 30$ dB.

---

### Spectrum Landscape

| Band | Range (varies by region) | Typical Robotics Use | Key Constraints |
| --- | --- | --- | --- |
| Sub-GHz ISM | 433 MHz, 868 MHz (EU), 902–928 MHz (US) | Telemetry, LoRa, remote controls, long-range low-rate links | Duty cycle (EU), power and hopping rules (US) |
| 2.4 GHz ISM | 2400–2483.5 MHz | Wi-Fi, Bluetooth, 802.15.4, proprietary radios | Heavily congested, only three non-overlapping 20 MHz Wi-Fi channels |
| 5 GHz | About 5150–5895 MHz, subdivided into U-NII sub-bands | Wi-Fi, LTE-LAA, NR-U | DFS on parts of the band, indoor/outdoor and power limits |
| 6 GHz | 5925–7125 MHz (US), 5945–6425 MHz (EU lower 6 GHz) | Wi-Fi 6E/7, NR-U | Power classes, AFC for standard power, indoor restrictions |
| 60 GHz | About 57–71 GHz | 802.11ad/ay, short-range high-throughput links | Line of sight, about 15 dB/km oxygen absorption |
| CBRS | 3550–3700 MHz (US) | Private LTE/5G | Three-tier sharing governed by a spectrum access system |
| Local licensed 5G | 3.7–3.8 GHz (Germany), 3.8–4.2 GHz (UK), 4.6–4.9 GHz (Japan) | Private 5G | National licensing, TDD synchronization |
| UWB | 3.1–10.6 GHz (US), narrower elsewhere | Centimeter-level localization and ranging | Very low power spectral density limits |
| GNSS | L1 about 1559–1610 MHz, L2 about 1215–1240 MHz, L5 about 1164–1215 MHz | Outdoor localization and timing | Protected radionavigation bands, signals far below the noise floor |

#### 2.4 GHz Channel Structure

Wi-Fi channel $n$ has centre frequency $2407 + 5n$ MHz and, for 20 MHz OFDM, occupies about ±10 MHz. Channels 1, 6 and 11 are the non-overlapping set. Bluetooth Classic uses 79 channels of 1 MHz. Bluetooth Low Energy (BLE) uses 40 channels of 2 MHz, with advertising on channels 37, 38 and 39 at 2402, 2426 and 2480 MHz. IEEE 802.15.4 (Zigbee, Thread, WirelessHART) uses channels 11–26 at $2405 + 5(k-11)$ MHz. Channels 15, 20, 25 and 26 fall in the gaps between Wi-Fi channels 1, 6 and 11.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 350" width="100%" role="img" aria-label="2.4 GHz ISM band occupancy (svg_diagram)">
<title>2.4 GHz ISM Band Occupancy (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">2.4 GHz ISM Band Occupancy (svg_diagram)</text>
<polygon points="54.4,250 66,110 186.8,110 198.4,250" fill="#4a90d9" fill-opacity="0.25" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="234.4,250 246,110 366.8,110 378.4,250" fill="#4a90d9" fill-opacity="0.25" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="414.4,250 426,110 546.8,110 558.4,250" fill="#4a90d9" fill-opacity="0.25" stroke="#4a90d9" stroke-width="1.5" />
<text x="126.4" y="140" text-anchor="middle" font-size="12" fill="currentColor">Wi-Fi Ch 1</text>
<text x="306.4" y="140" text-anchor="middle" font-size="12" fill="currentColor">Wi-Fi Ch 6</text>
<text x="486.4" y="140" text-anchor="middle" font-size="12" fill="currentColor">Wi-Fi Ch 11</text>
<g stroke="#d9534f" stroke-width="2" stroke-dasharray="5,3">
<line x1="54.4" y1="64" x2="54.4" y2="250" />
<line x1="227.2" y1="64" x2="227.2" y2="250" />
<line x1="616" y1="64" x2="616" y2="250" />
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="54.4" y="56">BLE adv 37</text>
<text x="227.2" y="56">BLE adv 38</text>
<text x="616" y="56">BLE adv 39</text>
</g>
<line x1="641.2" y1="100" x2="641.2" y2="250" stroke="#888888" stroke-width="1.5" stroke-dasharray="2,3" />
<text x="646" y="118" font-size="11" fill="currentColor">2483.5 MHz</text>
<text x="646" y="132" font-size="11" fill="currentColor">band edge</text>
<line x1="40" y1="250" x2="760" y2="250" stroke="currentColor" stroke-width="1.5" />
<g stroke="currentColor" stroke-width="1">
<line x1="40" y1="250" x2="40" y2="256" />
<line x1="112" y1="250" x2="112" y2="256" />
<line x1="184" y1="250" x2="184" y2="256" />
<line x1="256" y1="250" x2="256" y2="256" />
<line x1="328" y1="250" x2="328" y2="256" />
<line x1="400" y1="250" x2="400" y2="256" />
<line x1="472" y1="250" x2="472" y2="256" />
<line x1="544" y1="250" x2="544" y2="256" />
<line x1="616" y1="250" x2="616" y2="256" />
<line x1="688" y1="250" x2="688" y2="256" />
<line x1="760" y1="250" x2="760" y2="256" />
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="40" y="272">2400</text>
<text x="112" y="272">2410</text>
<text x="184" y="272">2420</text>
<text x="256" y="272">2430</text>
<text x="328" y="272">2440</text>
<text x="400" y="272">2450</text>
<text x="472" y="272">2460</text>
<text x="544" y="272">2470</text>
<text x="616" y="272">2480</text>
<text x="688" y="272">2490</text>
<text x="760" y="272">2500</text>
</g>
<text x="400" y="292" text-anchor="middle" font-size="12" fill="currentColor">Frequency (MHz)</text>
<text x="40" y="318" font-size="11" fill="currentColor">802.15.4 low-overlap channels</text>
<g fill="#5cb85c" stroke="currentColor" stroke-width="1">
<circle cx="220" cy="314" r="5" />
<circle cx="400" cy="314" r="5" />
<circle cx="580" cy="314" r="5" />
<circle cx="616" cy="314" r="5" />
</g>
<g font-size="11" fill="currentColor" text-anchor="middle">
<text x="220" y="336">15</text>
<text x="400" y="336">20</text>
<text x="580" y="336">25</text>
<text x="616" y="336">26</text>
</g>
</svg>

BLE advertising channel 38 sits in the gap between Wi-Fi channels 1 and 6 by design, while channels 37 and 39 sit at the band edges.

#### 5 GHz and Dynamic Frequency Selection

Wi-Fi 5 GHz channel $n$ has centre frequency $5000 + 5n$ MHz. In the US, there are 25 twenty-megahertz channels. Nine are non-DFS (36, 40, 44, 48, 149, 153, 157, 161, 165) and sixteen require DFS (52–64 and 100–144). Rules differ by country.

Dynamic Frequency Selection (DFS) protects radar systems:

- Before using a DFS channel, a device performs a **channel availability check (CAC)**, typically 60 s. A 10-minute CAC is required in some jurisdictions for channels overlapping weather radar (around 5600–5650 MHz).
- On radar detection, the device must vacate the channel within a **channel move time** (about 10 s), with only a short aggregate closing transmission.
- The channel is then barred for a **non-occupancy period** of 30 minutes.

For robots, a DFS event can disconnect the whole fleet from an AP for a minute or more.

```mermaid
sequenceDiagram
    participant R as Radar source
    participant AP as Access point (DFS master)
    participant C as Robot client
    R->>AP: Radar pulses detected on DFS channel
    AP->>C: Beacon with Channel Switch Announcement
    AP->>AP: Stop transmitting within the channel move time
    AP->>AP: Mark old channel unavailable for 30 min
    AP->>AP: Move to non-DFS channel or run a 60 s availability check
    C->>AP: Reassociate on the new channel
    Note over AP,C: Robot link may be interrupted during switch and availability check
```

#### 6 GHz

- The US allocates 5925–7125 MHz to unlicensed use. The channel counts are 59, 29, 14, 7 and 3 for 20, 40, 80, 160 and 320 MHz widths.
- **Low-power indoor (LPI)** devices need no database. **Standard-power** devices need an **automated frequency coordination (AFC)** system, which uses a geolocation database to protect incumbent microwave links. **Very-low-power (VLP)** classes also exist.
- LPI rules include restrictions on vehicle-mounted and some battery-powered access points. Mobile-platform deployments need a check against the current rule text.
- Europe has opened the lower 6 GHz band (about 5945–6425 MHz) for licence-exempt use. The WRC-23 outcome for the upper part (6425–7125 MHz) favored mobile (IMT) identification in some regions, so verify the current status for your target market.
- Because 6 GHz is new, legacy interferers are scarce and clients are scheduled and secured with WPA3. The tradeoff is shorter range and the need for 6 GHz-capable client radios.

#### Sub-GHz and Duty-Cycle Regulation

In the EU 868 MHz short-range device (SRD) bands, regulators typically limit the fraction of time a device may transmit rather than its channel use.

| Sub-band (approximate) | Typical Duty Cycle | Notes |
| --- | --- | --- |
| 868.0–868.6 MHz | 1% | Common LoRaWAN default channels |
| 868.7–869.2 MHz | 0.1% |  |
| 869.4–869.65 MHz | 10% | Lower permitted power |

Verify current values against national rules and the applicable ETSI standard, because they change.

$$\text{DC} = \frac{\sum t_{on}}{T_{window}}, \qquad t_{off} = t_{on}\left(\frac{1}{\text{DC}} - 1\right)$$

**Example:** a 1% limit allows 36 s of airtime per hour. A transmission of 0.4 s requires $0.4 \times 99 = 39.6$ s of silence. Sub-GHz telemetry therefore cannot carry fast control loops.

In the US 902–928 MHz band, FCC Part 15.247 permits up to 1 W conducted power for frequency-hopping systems with at least 50 hop channels, and for digitally modulated systems subject to a power-spectral-density limit (8 dBm per 3 kHz).

#### Licensed and Shared Spectrum for Private Cellular

- **CBRS (US, 3550–3700 MHz):** a three-tier model. **Incumbents** (federal radar, fixed satellite earth stations) have top priority. **Priority Access Licences (PAL)** cover 3550–3650 MHz in 10 MHz units issued by county. **General Authorized Access (GAA)** is licence-by-rule. A **Spectrum Access System (SAS)** assigns channels and power, supported by an environmental sensing capability (ESC) that detects naval radar. A Category A CBSD is limited to 30 dBm/10 MHz EIRP and Category B to 47 dBm/10 MHz.
- **Local licences:** countries such as Germany (3.7–3.8 GHz and 24.25–25.1 GHz), the UK (shared access licences), and Japan (local 5G at 4.6–4.9 GHz and 28.2–29.1 GHz) license spectrum to enterprises. Terms vary.
- **3GPP bands:** n48 (CBRS), n77/n78 (3.3–4.2/3.3–3.8 GHz), n79 (4.4–5.0 GHz), and n46 (5 GHz unlicensed NR-U).
- Licensed spectrum is not interference-free. Adjacent-channel leakage, unsynchronized TDD neighbors, and harmonics of strong carriers can still disrupt nearby services.

#### Other Systems

- **UWB:** very low power spectral density (FCC indoor limit −41.3 dBm/MHz EIRP). IEEE 802.15.4z high-rate channels 5 (about 6.5 GHz) and 9 (about 8 GHz) are widely used for robot ranging. The low density makes UWB tolerant of narrowband interference but limits its range.
- **GNSS:** received power is about −128.5 dBm for GPS L1 C/A, roughly 15–20 dB below the thermal noise floor before despreading. Even weak out-of-band or harmonic energy can degrade or deny positioning.
- **Radar and mmWave sensors:** 24 GHz ISM, 60 GHz and 77–81 GHz FMCW sensors on robots can interfere with each other. Chirp randomization and staggered schedules help.
- **UHF RFID:** US readers hop across 902–928 MHz while European readers use a few fixed channels in 865–868 MHz. Dense-reader channel plans reduce reader-to-reader interference.

---

### Spectrum Regulation

#### Governance Hierarchy

1. **ITU Radio Regulations** set global and regional (Regions 1, 2, 3) frequency allocations. They are revised at the World Radiocommunication Conferences (WRC), typically every three to four years.
2. **Regional bodies** (for example CEPT and the European Commission in Europe) harmonize band plans and technical conditions.
3. **National regulators** (FCC and NTIA in the US, ISED in Canada, Ofcom in the UK, MIC in Japan, MIIT in China, and others) license spectrum, set technical rules and approve equipment.
4. **Standards bodies** (ETSI, IEEE, 3GPP, IEC, CISPR) supply the test methods and technical specifications that regulations cite.

#### Spectrum Access Models

| Model | Interference Protection | Cost and Lead Time | Robotics Relevance |
| --- | --- | --- | --- |
| Exclusive licensed | Strong, legally enforced | High cost, long lead time | Operator-managed cellular, mission-critical links |
| Licence-exempt (Part 15, SRD) | None, accept interference | Low | Wi-Fi, BLE, Zigbee, LoRa |
| Light-licensed / registered | Partial | Low to moderate | Point-to-point links, registered private links |
| Dynamically shared (CBRS, AFC, TV white space) | Tiered, database-driven | Moderate | Private LTE/5G, standard-power 6 GHz Wi-Fi |
| Local enterprise licence | Strong within the licensed area | Moderate | Private 5G in factories and ports |

#### Key Frameworks

| Jurisdiction | Regulator / Instrument | Representative Rules | Marking |
| --- | --- | --- | --- |
| United States | FCC | 47 CFR Part 15 (unlicensed, including 15.247 for 2.4 GHz and 15.407 for U-NII), Part 18 (ISM equipment), Part 90 (private land mobile), Part 96 (CBRS) | FCC ID |
| Canada | ISED | RSS-Gen, RSS-247, RSS-210 | IC number |
| EU | RED 2014/53/EU, ETSI harmonized standards | EN 300 328 (2.4 GHz), EN 301 893 (5 GHz), EN 300 220 (SRD below 1 GHz), EN 301 489 (EMC for radio equipment) | CE |
| UK | Ofcom, UK Radio Equipment Regulations | Arrangements for CE/UKCA recognition have changed over time, so verify | UKCA/CE |
| Japan | MIC, Radio Act | ARIB STD-T66 (2.4 GHz), STD-T71 (5 GHz) | Technical conformity mark |
| China | MIIT | SRRC type approval | SRRC |
| Others | South Korea (KC), India (WPC), Brazil (Anatel), Australia (ACMA) | Local approvals and in-country testing | Varies |

The EU Radio Equipment Directive ties requirements to health and safety, EMC, and efficient use of spectrum (Article 3.2). Additional cybersecurity delegated-act requirements for certain radio equipment have been applicable since August 2025.

#### Regulated Technical Parameters

| Parameter | What It Limits | Typical Mechanism |
| --- | --- | --- |
| EIRP / conducted power | Total radiated or conducted power | Maximum dBm limits per band and device class |
| Power spectral density | Energy concentration per MHz | dBm/MHz or dBm/3 kHz limits |
| Antenna gain | Directional gain beyond approved levels | Power reduction when gain exceeds a threshold (with point-to-point exceptions) |
| Occupied bandwidth / channel plan | Which channels may be used | Channel lists per country |
| Unwanted emissions | Spurious and out-of-band emissions | Spectral masks and radiated-emission limits |
| Duty cycle | Fraction of time on air | Percent of an observation window |
| Listen-before-talk / adaptivity | Requires sensing before transmitting | Energy-detect thresholds, backoff |
| DFS / TPC | Radar protection, power control | CAC, in-service monitoring, 3 dB reduction rules |
| Indoor/outdoor and location | Restricts where devices may operate | LPI classes, AFC, geolocation |
| Frequency stability | Prevents drift out of band | ppm tolerances |

Based on current EN 300 328, 2.4 GHz wideband equipment in the EU is limited to 20 dBm EIRP, while under FCC 15.247 conducted power can reach 30 dBm with up to 6 dBi antenna gain (36 dBm EIRP). In the 5 GHz band, ETSI limits are about 23 dBm EIRP for 5150–5350 MHz and 30 dBm for 5470–5725 MHz, with TPC. Limits change, so confirm them against current rules.

#### Equipment Authorization Workflow

1. Define target markets and the radio technologies and bands to be used.
2. Choose pre-certified radio modules where possible (modular approval), and respect the approved antenna list and gain limits.
3. Test the final product: conducted power, PSD, occupied bandwidth, unwanted emissions, adaptivity and DFS (where applicable), receiver blocking, and EMC.
4. Handle labelling and documentation (FCC ID, CE declaration of conformity, user-manual statements).
5. Assess RF exposure compliance (see below).
6. Lock the regulatory configuration in firmware so end users cannot select non-compliant channels or power.
7. Manage changes under change control, because new antennas, power settings or firmware that alter RF behavior may require re-certification.

#### EMC Versus Radio Spectrum Compliance

Electromagnetic compatibility (EMC) standards control unintentional emissions and immunity, which is separate from intentional radio-spectrum rules:

- **CISPR 11** covers emissions from industrial, scientific and medical equipment.
- **IEC 61000-6-2 and 61000-6-4** cover industrial immunity and emissions.
- **IEC 61800-3** covers adjustable-speed electric drives.
- **EN 60204-1** covers the electrical safety of machinery.

A robot can pass its radio tests and still fail EMC, or the reverse. Drive-system noise is a common source of failures.

#### RF Exposure

Power density at distance $R$ from an antenna with gain $G$ (linear) transmitting power $P$ is:

$$S = \frac{PG}{4\pi R^2}$$

Regulators and ICNIRP set limits that depend on frequency and on whether the population is general or occupational. For example, the FCC general-population limit is 1 mW/cm² at 2.4 GHz. Robots that work near people, such as cobots with high-gain antennas or private-5G radios, need an exposure assessment.

#### Regulatory Domain Handling on Linux

```bash
iw reg get                # show current regulatory domain and per-band rules
sudo iw reg set DE        # hint a country code (drivers and firmware may override or restrict this)
iw list | grep -A 20 Frequencies   # show channels, including "no IR" (no initiating radiation) or radar-detection flags
```

Behavior varies by kernel, regulatory database, driver and firmware. Some drivers manage their own regulatory domain and ignore user-space hints, and country information received from access points (IEEE 802.11d) can change the active domain. Fleet management should therefore treat regulatory profiles as a per-site, per-robot configuration item with audit logging.

---

### Coexistence Mechanisms

#### Wi-Fi

- **CSMA/CA and clear channel assessment (CCA):** a Wi-Fi radio defers when it detects a decodable 802.11 preamble above about −82 dBm (20 MHz), or any energy above about −62 dBm (20 MHz). The energy-detect rule is what lets Wi-Fi respect non-Wi-Fi interferers, at the cost of lost airtime.
- **Virtual carrier sensing (NAV) and RTS/CTS:** reserve the medium and mitigate hidden nodes.
- **Rate adaptation:** lowers modulation order as SINR drops, which increases airtime per frame and amplifies contention.
- **802.11ax features:** BSS Coloring and OBSS_PD-based spatial reuse allow concurrent transmissions between overlapping cells when interference is tolerable. OFDMA schedules multiple clients within one transmission opportunity. Target Wake Time (TWT) schedules client wake-ups.
- **802.11be (Wi-Fi 7):** Multi-Link Operation (MLO) lets a client use several bands in parallel for redundancy and lower latency. Preamble puncturing avoids narrow interfered or incumbent sub-channels inside wide channels. Restricted TWT (R-TWT) protects latency-sensitive flows.
- **DFS and TPC:** described in the 5 GHz section above.
- **Roaming aids (802.11k/v/r):** neighbor reports, BSS transition management and fast transition reduce handoff time for mobile robots.

#### Bluetooth

Bluetooth Classic **adaptive frequency hopping (AFH)** maintains a channel map and avoids channels with persistent interference, using at least 20 of the 79 channels. BLE uses a channel map across its 37 data channels, with Channel Selection Algorithm #2 introduced in Bluetooth 5.0 to improve hopping behavior.

#### IEEE 802.15.4, TSCH and Industrial Wireless

**Time-Slotted Channel Hopping (TSCH)** combines a slotframe schedule with per-slot channel hopping:

$$\text{channel} = F\left[(\text{ASN} + \text{chOffset}) \bmod N_{ch}\right]$$

where $F$ is the hopping sequence, ASN the absolute slot number, chOffset the cell's channel offset, and $N_{ch}$ the number of channels in use. Persistent interference on one channel affects only a fraction of slots, and blacklisting removes bad channels. WirelessHART builds on this approach using channels 11–25 with 10 ms slots, and ISA100.11a also supports hopping.

#### LoRa and Sub-GHz

LoRa's chirp spread spectrum offers high link budget and tolerance of narrowband interference, and different spreading factors are quasi-orthogonal. Medium access is ALOHA-like, so regulatory duty cycles or listen-before-talk with adaptive frequency agility are used, and capacity falls quickly with node count.

#### Cellular in Unlicensed Bands

LTE Licensed-Assisted Access (LAA) and NR-U use **Category 4 listen-before-talk** with random backoff, designed to share with Wi-Fi fairly. Mixed Wi-Fi/NR-U deployments need checks that both sides keep acceptable airtime.

#### Private 5G Specifics

- **TDD synchronization:** neighboring TDD networks on the same or adjacent channels must share the same uplink/downlink frame pattern (for example, a DDDSU pattern) and phase reference. Otherwise, one network's downlink transmissions block the other's uplink reception (base-station-to-base-station interference), and device-to-device cross-link interference also occurs. Synchronization typically uses GNSS or IEEE 1588 PTP, with phase tolerance on the order of ±1.5 µs for TDD cells (verify against current 3GPP and operator requirements).
- **Adjacent-channel planning:** use guard bands and check ACLR (3GPP base-station ACLR is typically about 45 dBc) and neighbor blocking. Strong n79 (4.4–5.0 GHz) emissions can affect nearby 5 GHz Wi-Fi equipment.
- **Inter-operator coordination:** in shared bands such as CBRS, GAA users coordinate through the SAS.

#### On-Device Multi-Radio Coexistence

Co-located Wi-Fi, Bluetooth and cellular radios coordinate through wired coexistence interfaces such as packet-traffic arbitration (PTA, with 1-, 2- or 3-wire signalling) that grant time slots to one radio at a time. Time division, filtering, and antenna isolation are used together. IEEE 802.15.2 describes recommended practices for coexistence between wireless personal area networks and other unlicensed devices.

#### Standards for Coexistence Management

- **IEEE 802.15.2:** recommended practice for WPAN coexistence with other unlicensed devices.
- **IEEE 802.19.1:** coexistence methods for TV white space.
- **IEC 62657 series:** industrial wireless communication requirements and coexistence management.
- **IEC 61784-3 and 61508:** functional-safety communication profiles and the black-channel principle. For wireless safety signals (for example, wireless e-stop), the safety layer detects lost, delayed or corrupted messages. Interference then affects availability (spurious stops), not the integrity of the safety function.

---

### Design Methodology for Interference-Resilient Architectures

```mermaid
flowchart LR
    R["Requirements: latency, reliability, density, mobility"] --> S["Survey: spectrum scan, site walk, EMI audit"]
    S --> B["Band and technology selection"]
    B --> P["Plan: channels, power, antennas, TDD sync"]
    P --> V["Validate: lab, pilot, stress with interferers"]
    V --> O["Operate: monitoring, alarms, change control"]
    O -->|"Drift, new interferers"| S
```

#### Step 1: Requirements

Quantify per data flow: latency budget (including tail latency, not just the average), reliability target, throughput, number of devices, mobility profile, coverage area, safety classification, and required fallback behavior. Separate flows into classes, for example safety heartbeat, motion commands, telemetry, perception streams, and bulk map/log transfer.

#### Step 2: Survey and Baseline

- Run a **spectrum survey** with a real-time spectrum analyzer or SDR, covering all shifts, including welding, charging and shipping peaks. Look at waterfall and persistence displays, and capture duty cycle per frequency.
- Conduct an **RF site survey** (passive and active) with RSSI, SNR and retry-rate maps at robot antenna height.
- Perform an **EMI audit** near drives, chargers, conveyors and docks.
- Check **regulatory facts** for the site: radar sources, local licence availability, and country rules.

#### Step 3: Band and Technology Selection

| Technology | Medium Access | Determinism | Interference Exposure | Typical Robotic Use |
| --- | --- | --- | --- | --- |
| Wi-Fi 6/6E/7 | CSMA/CA with optional scheduled access | Statistical, improved by OFDMA, R-TWT, MLO | High in 2.4/5 GHz, lower in 6 GHz | Fleet communications, teleoperation, perception offload |
| Private 5G (NR) | Scheduled TDD/FDD | High | Low to moderate, controlled | Large sites, mobility, high reliability |
| BLE | Hopping | Low rate | Moderate | Commissioning, tags, beacons |
| 802.15.4 / TSCH / WirelessHART | TDMA with hopping | High at low rate | Moderate to low | Sensors and actuators with low data rate |
| LoRa / sub-GHz | ALOHA-like | None | Duty-cycle limited | Telemetry and asset tracking |
| UWB | Ranging exchanges | Time-of-flight | Low (low PSD) | Localization |
| 60 GHz | Beamformed | High where LOS holds | Very low external, but LOS dependent | Docking, point-to-point |
| Wired Ethernet / TSN | Scheduled | Highest | EMC only | Safety-critical and fixed segments |

Common guidance: put latency-critical, high-density traffic on cleaner spectrum (6 GHz, licensed or shared private 5G), keep 2.4 GHz for low-rate IoT or disable it for robot traffic, and keep wired paths for anything where wireless variability is unacceptable.

#### Step 4: Link Budget and Interference Budget

Free-space path loss and a log-distance model for indoor environments:

$$\text{FSPL}_{dB} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$



$$PL(d) = PL(d_0) + 10n\log_{10}\left(\frac{d}{d_0}\right) + X_\sigma$$

Industrial path-loss exponents $n$ are often between about 2 and 4, depending on obstruction [Inference]. Measure rather than assume.

For equal transmit powers, SIR depends on the distance ratio:

$$\text{SIR}_{dB} \approx 10n\log_{10}\left(\frac{d_I}{d_S}\right), \qquad \frac{d_I}{d_S} = 10^{\text{SIR}/(10n)}$$

Raising both transmit powers equally does not improve SIR.

**Example:** with $n = 2.8$ and a target SIR of 25 dB, the interferer must be about $10^{25/28} \approx 7.8$ times farther away than the serving AP. A robot 10 m from its AP needs co-channel cells at least about 78 m away.

```python
import math

def fspl_db(d_m, f_mhz):
    return 20 * math.log10(d_m / 1000) + 20 * math.log10(f_mhz) + 32.44

def log_distance_db(d_m, f_mhz, n=2.8, d0=1.0):
    return fspl_db(d0, f_mhz) + 10 * n * math.log10(d_m / d0)

eirp_dbm, rx_gain_dbi, f = 20, 3, 5500
for d in (10, 30, 60):
    pl_fs = fspl_db(d, f)
    pl_ind = log_distance_db(d, f)
    print(f"{d:>3} m  FSPL={pl_fs:5.1f} dB  RSSI_fs={eirp_dbm - pl_fs + rx_gain_dbi:6.1f} dBm   "
          f"PL(n=2.8)={pl_ind:5.1f} dB  RSSI={eirp_dbm - pl_ind + rx_gain_dbi:6.1f} dBm")
```

**Output** (computed by hand for the stated inputs)



```
 10 m  FSPL= 67.2 dB  RSSI_fs= -44.2 dBm   PL(n=2.8)= 75.2 dB  RSSI= -52.2 dBm
 30 m  FSPL= 76.8 dB  RSSI_fs= -53.8 dBm   PL(n=2.8)= 88.6 dB  RSSI= -65.6 dBm
 60 m  FSPL= 82.8 dB  RSSI_fs= -59.8 dBm   PL(n=2.8)= 97.0 dB  RSSI= -74.0 dBm
```

A robot 30 m from its AP sees −65.6 dBm. If a co-channel AP with the same EIRP sits 60 m away, it arrives at −74.0 dBm, giving SIR of about 8.4 dB. That supports only low-order modulation and drives up retries.

SINR calculation with several interferers:

```python
import math

def dbm_to_mw(dbm): return 10 ** (dbm / 10)
def mw_to_dbm(mw): return 10 * math.log10(mw)

def thermal_noise_dbm(bw_hz, nf_db=6.0):
    return -174 + 10 * math.log10(bw_hz) + nf_db

def sinr_db(signal_dbm, interferers_dbm, noise_dbm):
    i_mw = sum(dbm_to_mw(i) for i in interferers_dbm)
    return signal_dbm - mw_to_dbm(i_mw + dbm_to_mw(noise_dbm))

noise = thermal_noise_dbm(20e6, 6.0)
print(f"Noise floor: {noise:.1f} dBm")
print(f"SNR : {-55 - noise:.1f} dB")
print(f"SINR (1 interferer) : {sinr_db(-55, [-75], noise):.1f} dB")
print(f"SINR (2 interferers): {sinr_db(-55, [-75, -78], noise):.1f} dB")
```

**Output**



```
Noise floor: -95.0 dBm
SNR : 40.0 dB
SINR (1 interferer) : 20.0 dB
SINR (2 interferers): 18.2 dB
```

An excellent −55 dBm signal with a 40 dB SNR yields only 20 dB SINR with a single −75 dBm co-channel neighbor, so the link is interference-limited. A SINR of about 20 dB typically supports mid-range modulation and coding rather than the top rates, though the exact mapping is implementation dependent [Inference].

#### Step 5: Channel, Power and Antenna Planning

Channel assignment is a graph-coloring problem: access points are nodes, edges represent mutual interference above a threshold, and channels are colors. A greedy heuristic is a useful baseline, and commercial and open-source planners add optimization and measured data.

```python
import math
from collections import defaultdict

RSSI = {
    ("AP1", "AP2"): -60, ("AP1", "AP3"): -70, ("AP1", "AP5"): -90,
    ("AP2", "AP3"): -65, ("AP2", "AP4"): -72,
    ("AP3", "AP4"): -62, ("AP3", "AP5"): -75,
    ("AP4", "AP5"): -68,
}
THRESHOLD_DBM = -85
CHANNELS = [36, 40, 44, 48]

def mw(dbm): return 10 ** (dbm / 10)

graph = defaultdict(dict)
for (a, b), r in RSSI.items():
    if r >= THRESHOLD_DBM:
        graph[a][b] = mw(r)
        graph[b][a] = mw(r)

order = sorted(graph, key=lambda n: (-len(graph[n]), n))
assignment = {}
for ap in order:
    cost = {ch: sum(w for nb, w in graph[ap].items() if assignment.get(nb) == ch)
            for ch in CHANNELS}
    assignment[ap] = min(CHANNELS, key=lambda ch: (cost[ch], ch))
    print(f"{ap} -> {assignment[ap]}")

residual = sum(w for a in graph for b, w in graph[a].items()
               if a < b and assignment[a] == assignment[b])
print(f"Residual co-channel interference: {residual:.3e} mW")
```

**Output**



```
AP3 -> 36
AP2 -> 40
AP4 -> 44
AP1 -> 44
AP5 -> 40
Residual co-channel interference: 0.000e+00 mW
```

Practical rules for the plan:

- Prefer 20 MHz channels in dense deployments. Wider channels reduce reuse options and raise exposure to interference.
- Reduce transmit power and set minimum RSSI thresholds so cells are small and neighbors do not overlap more than necessary.
- Use directional or sectorized antennas and lower mounting heights to shape cells.
- Disable low legacy data rates, which stretches multicast and management frames over time and enlarges cells.
- Keep a static, tested channel plan during operating hours instead of letting automatic radio-resource management (RRM) re-channel mid-shift, which can cause disconnections.
- Keep headroom in airtime. A common rule of thumb is to keep channel utilization below about 50% for latency-sensitive traffic [Inference].

#### Step 6: Reliability Engineering

With independent per-attempt failure probability $p$ and $k$ attempts within the deadline, delivery reliability is:

$$R = 1 - p^{k}$$

**Example:** $p = 0.1$ and $k = 3$ gives $R = 0.999$. Interference is bursty, so errors are correlated (Gilbert–Elliott style behavior) and real reliability is lower. Design for burst length, not only average loss. Use diversity in several dimensions:

- **Time:** retransmissions or forward error correction within the deadline.
- **Frequency:** hopping, dual-band operation, MLO.
- **Space:** multiple antennas or access points, and overlapping coverage for roaming.
- **Path:** redundant radios on separate technologies, or wireless plus wired.

#### Step 7: Application-Layer Resilience

Treat the radio link as an unreliable resource and make the robot degrade gracefully.

```python
from dataclasses import dataclass

@dataclass
class LinkThresholds:
    snr_ok_db: float = 25.0
    snr_min_db: float = 15.0
    heartbeat_timeout_s: float = 0.5

def link_state(snr_db: float, since_heartbeat_s: float, th: LinkThresholds) -> str:
    if since_heartbeat_s > th.heartbeat_timeout_s:
        return "HOLD"           # controlled stop into a defined safe state
    if snr_db < th.snr_min_db:
        return "DEGRADED_MIN"   # crawl speed, local autonomy only
    if snr_db < th.snr_ok_db:
        return "DEGRADED"       # reduced speed, drop non-critical streams
    return "NORMAL"
```

Add hysteresis so the state does not oscillate, and tie speed limits to stopping distance. Keep safety functions on safety-rated protocols or wired paths and use wireless for availability-tolerant functions where possible.

**ROS 2 over wireless links.** DDS discovery uses multicast by default. On Wi-Fi, multicast is sent at low basic rates without per-frame acknowledgment, so it consumes airtime and is unreliable. Options:

```bash
# Fast DDS discovery server: unicast discovery, no multicast flooding
fastdds discovery --server-id 0 &
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export ROS_DISCOVERY_SERVER=192.168.10.10:11811

# Newer ROS 2 distributions: restrict discovery scope and use static peers
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
export ROS_STATIC_PEERS="192.168.10.10;192.168.10.21"
```

Variable names, RMW support and defaults vary by ROS 2 distribution and RMW implementation. Alternatively, bridge over a protocol designed for lossy links, such as Zenoh (`rmw_zenoh_cpp` in recent distributions). Use QoS that matches traffic:

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy

sensor_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    durability=DurabilityPolicy.VOLATILE,
)
```

Use best-effort with shallow queues for high-rate sensor streams, so stale data is dropped instead of retried. Use reliable QoS for low-rate commands. Reduce airtime by compressing images, pre-processing on the robot, and sending only events. Where supported, map control traffic to higher-priority Wi-Fi Multimedia categories using DSCP marking (RFC 8325 maps EF to the voice category), but over-using high-priority queues can starve other traffic.

#### Step 8: Roaming for Mobile Robots

- Enable 802.11k/v/r and verify client support.
- Limit the number of channels in the plan so that scans are short.
- Set minimum RSSI and sticky-client thresholds so robots leave weak cells early.
- Test roaming under motion. Measure gap time with high-rate pings and `wpa_supplicant` events (`CTRL-EVENT-CONNECTED` and `CTRL-EVENT-DISCONNECTED`).
- Some vendors offer single-channel architectures that remove channel roaming, with different tradeoffs. Availability varies.

---

### Measurement, Monitoring and Troubleshooting

#### Key Link Metrics

| Metric | Why It Matters | Common Starting Target |
| --- | --- | --- |
| RSSI | Coverage | About −67 dBm or better for latency-sensitive traffic |
| Noise floor | Detects raised noise from EMI | Near −95 dBm (20 MHz) |
| SNR / SINR | Determines achievable rate | 25 dB or better |
| Retry rate | Indicates collisions and poor SINR | Below about 10% |
| Channel busy time | Airtime contention | Below about 50% |
| Packet loss and p99/p99.9 latency | What applications experience | Application specific |
| Roam time | Mobility disruption | Tens of milliseconds |

These thresholds are common design starting points, not standards. Validate them on site, and measure percentiles, not averages.

#### Tooling

| Tool | Use |
| --- | --- |
| Spectrum analyzer or SDR (HackRF, USRP, dedicated Wi-Fi spectrum tools) | Identify interferer type, duty cycle and frequency |
| Wi-Fi survey and heatmap tools | RSSI, SNR, co-channel overlap, retry and utilization maps |
| Monitor-mode capture with Wireshark/Kismet | Retry flag analysis (filter `wlan.fc.retry == 1`), rate usage, management frame behavior |
| `iperf3 -u` | Throughput and loss under load |
| `ping -i 0.01` (needs root for intervals below 0.2 s) | Latency tails and roam gaps |
| `iw`, `wavemon` | On-robot link statistics |
| `ros2 topic hz / bw / delay` | Application-level effects |

#### Interference Signatures

| Observed Signature | Likely Cause | First Action |
| --- | --- | --- |
| Wideband bursts at mains-related rate near 2.45 GHz | Microwave oven or RF heater | Relocate or move band |
| Narrow, constant carrier | Spurious emission, harmonic or leaked CW source | Filter, ferrite, locate source |
| Short high-power pulses in a DFS channel, followed by channel moves | Radar | Use non-DFS channels |
| Frequency-hopping bursts | Bluetooth or proprietary FHSS | Adjust coexistence settings, AFH |
| Broadband noise correlated with motor start | Drive PWM or arcing | Filter, shield, separate cabling |

```mermaid
flowchart TD
    A["Symptom: latency spikes or packet loss on robot link"] --> B{"Link metrics available?"}
    B -- No --> B1["Enable logging: RSSI, noise, retries, busy time"]
    B1 --> B
    B -- Yes --> C{"SNR adequate? (above 25 dB)"}
    C -- No --> D{"RSSI low or noise floor high?"}
    D -- "RSSI low" --> E["Coverage problem: AP placement, antennas, power, obstruction"]
    D -- "Noise high" --> F["Capture spectrum with analyzer or SDR"]
    C -- Yes --> G{"Retry rate or channel busy time high?"}
    G -- Yes --> H{"Interferer is Wi-Fi?"}
    H -- Yes --> I["Co-channel contention: re-plan channels, reduce power, cut legacy rates"]
    H -- No --> F
    G -- No --> J{"Events correlate with roaming or DFS?"}
    J -- Yes --> K["Tune 802.11r/k/v roaming, avoid DFS channels, fix channel plan"]
    J -- No --> L["Investigate upper layers: DDS discovery, QoS, queueing, CPU"]
    F --> M{"Signature type"}
    M -- "Wideband burst" --> N["Microwave, welding, LED driver: relocate or shield"]
    M -- "Narrowband CW" --> O["Spurious or harmonic: filter, ferrite, relocate"]
    M -- "Pulsed" --> P["Radar or DFS event: use non-DFS channels"]
    M -- "Hopping" --> Q["Bluetooth or proprietary FHSS: coexistence settings, AFH"]
```

#### Scripts for On-Robot Telemetry

Counter names and output formats vary by kernel, driver and firmware. The examples below assume a typical `iw` output.

```python
#!/usr/bin/env python3
# Channel busy-time per frequency from `iw survey dump`
import re, subprocess, sys

iface = sys.argv[1] if len(sys.argv) > 1 else "wlan0"
out = subprocess.run(["iw", "dev", iface, "survey", "dump"],
                     capture_output=True, text=True, check=True).stdout

for block in out.split("Survey data from")[1:]:
    f = re.search(r"frequency:\s+(\d+) MHz", block)
    active = re.search(r"channel active time:\s+(\d+) ms", block)
    busy = re.search(r"channel busy time:\s+(\d+) ms", block)
    noise = re.search(r"noise:\s+(-?\d+) dBm", block)
    if f and active and busy and int(active.group(1)) > 0:
        util = int(busy.group(1)) / int(active.group(1))
        n = f"{noise.group(1)} dBm" if noise else "n/a"
        print(f"{f.group(1)} MHz  busy={util:5.1%}  noise={n}")
```

**Output** (illustrative)



```
5180 MHz  busy=25.9%  noise=-95 dBm
5200 MHz  busy= 6.2%  noise=-95 dBm
```

```python
#!/usr/bin/env python3
# Retry rate and signal level over a 5 s window from `iw ... station dump`
import re, subprocess, sys, time

IFACE = sys.argv[1] if len(sys.argv) > 1 else "wlan0"

def sample():
    out = subprocess.run(["iw", "dev", IFACE, "station", "dump"],
                         capture_output=True, text=True, check=True).stdout
    get = lambda key: int(re.search(rf"{key}:\s+(\d+)", out).group(1))
    sig = int(re.search(r"signal:\s+(-?\d+)", out).group(1))
    return get("tx packets"), get("tx retries"), get("tx failed"), sig

p0, r0, f0, _ = sample()
time.sleep(5)
p1, r1, f1, sig = sample()
dp, dr, df = p1 - p0, r1 - r0, f1 - f0
print(f"signal={sig} dBm  tx_pkts={dp}  retry_rate={dr / max(dp, 1):.1%}  failed={df}")
```

**Output** (illustrative)



```
signal=-58 dBm  tx_pkts=842  retry_rate=7.4%  failed=1
```

Export these values to a time-series system and alert on sustained rises in retry rate or busy time, noise-floor shifts, and roam events. These are early indicators of new interferers or drifting configuration.

---

### Worked Example: AMR Fleet in a Warehouse

**Scenario:** 120 AMRs operate in a 10,000 m² warehouse with metal racking, forklifts with handheld scanners, a charging area with high-current chargers, and a nearby airport whose radar may trigger DFS events.

| Parameter | Decision | Rationale |
| --- | --- | --- |
| Band | 5 GHz primary, 6 GHz for clients that support it, 2.4 GHz disabled for robot SSID | Avoids the congested 2.4 GHz band and its USB 3.x and microwave noise |
| Channels | 20 MHz, non-DFS channels first (36–48, 149–161), DFS channels only after weeks of radar-event monitoring | Avoids DFS evacuations that disconnect the whole fleet |
| Plan type | Static channel plan during shifts, reviewed offline | Prevents mid-shift automatic changes |
| Power and cells | Low transmit power with minimum-RSSI thresholds, directional antennas along aisles | Keeps co-channel reuse distance large enough (the 8.4 dB SIR example above shows why equal powers at a 2:1 distance ratio are not enough) |
| Basic rates | Disable low legacy rates | Shortens management and multicast airtime |
| Roaming | 802.11k/v/r enabled and tested under motion | Short handoffs |
| Traffic isolation | Separate SSID/VLAN for robots, handhelds on a different band if feasible | Reduces cross-traffic |
| Middleware | Unicast or discovery-server ROS 2 discovery, best-effort sensor QoS | Removes multicast load |
| Security | WPA3 or enterprise authentication, protected management frames | Resists deauthentication attacks |
| On-robot EMC | Shielded motor and USB cables, antennas high and away from drives | Reduces self-interference |
| Charging area | Filtered chargers, antenna placement checked with an analyzer | Prevents localized noise holes |
| Monitoring | Busy time, retries, noise floor and roam time per access point and robot | Early detection of new interferers |
| Acceptance test | Drive-test the full fleet path with `iperf3` and high-rate pings, require p99 latency within budget | Validates tail behavior, not averages |

**Fallback behavior:** the robot enters DEGRADED or HOLD as defined by its link state machine, maintains local obstacle avoidance without cloud dependence, and re-establishes the link without human intervention.

---

### Security Dimension: Jamming, Spoofing and Deauthentication

Interference can be intentional. Typical threats are constant or reactive jamming, deauthentication or disassociation floods, and GNSS jamming or spoofing.

- **Detection:** compare packet delivery ratio against signal strength. High RSSI with high loss is a classic jamming indicator. Watch for unusual management-frame rates and sudden noise-floor jumps.
- **Protection:** use protected management frames (IEEE 802.11w, mandatory with WPA3 and on 6 GHz) to defeat spoofed deauthentication. Use multi-band, multi-constellation GNSS with anti-jam antennas and cross-check with inertial and perception-based localization.
- **Response:** pre-defined fallback modes, alerting to security operations, and physical investigation procedures.
- **Legal point:** operating a jammer is illegal in most jurisdictions, including inside private facilities. Mitigations are defensive and architectural.

---

### Emerging Trends

- **Wi-Fi 7 (IEEE 802.11be):** 320 MHz channels, multi-link operation, preamble puncturing and restricted TWT improve the odds of meeting latency targets under interference.
- **Next-generation Wi-Fi (IEEE 802.11bn, "Ultra High Reliability"):** focuses on reliability and multi-AP coordination. Timelines for products are not settled [Unverified].
- **6 GHz and AFC:** broader standard-power use with database-driven protection of incumbents.
- **5G Advanced and URLLC enhancements:** better scheduling, time-sensitive networking integration, and improved TDD flexibility. Sub-band full-duplex techniques are being studied to reduce latency, and the interference management they require is complex [Speculation on near-term deployment].
- **DECT-2020 NR+:** a non-cellular 5G technology operating in dedicated DECT spectrum, targeted at massive machine-type and industrial applications.
- **Additional IMT spectrum:** WRC-27 is studying more bands in the 4–15 GHz range. Outcomes are not final.
- **AI-assisted radio resource management and digital-twin RF planning:** ray-tracing and measurement-driven models for channel planning and predictive maintenance of the radio environment.

---

### Common Pitfalls

- Relying on RSSI alone and ignoring SINR, retry rate and busy time.
- Using wide channels (80/160 MHz) in dense deployments, which exposes more spectrum to interference and removes reuse.
- Leaving automatic channel or power optimization to change plans during shifts.
- Using DFS channels near radar sources without monitoring radar-event history.
- Letting robots keep 2.4 GHz radios enabled in the presence of USB 3.x ports, microwave ovens and other legacy noise.
- Ignoring multicast load from middleware discovery on Wi-Fi.
- Treating licensed spectrum as automatically interference-free, with unsynchronized TDD neighbors or unfiltered adjacent bands.
- Shipping one global firmware image without region-locked regulatory profiles.
- Testing only in the lab, not with live production interferers.
- Designing safety functions on average link quality rather than worst-case burst loss and a defined safe state.

---

**Conclusion**

Interference, coexistence and spectrum regulation are architectural constraints for wireless robotics. Interference determines achievable SINR, coexistence mechanisms govern how systems share airtime, frequency and space, and regulation fixes the legal envelope for bands, power, duty cycle and certification. A robust design starts from per-flow requirements, selects spectrum and technology to match them, plans channels, power and antennas against measured interference, builds application-level degradation into the robot, and monitors continuously. Documentation of regulatory profiles and change control keeps the system compliant as it scales across sites and countries.

**Related Topics**

- Wi-Fi 6/6E/7 deployment design for mobile robots (roaming, OFDMA, MLO)
- Private 5G network architecture and TDD synchronization
- Time-Sensitive Networking and deterministic wireless
- Industrial EMC design (grounding, shielding, filtering) for drives and robots
- Antenna design, placement and diversity on mobile platforms
- RF site survey methodology and predictive planning tools
- Spectrum sensing and cognitive radio techniques
- Wireless functional safety and black-channel protocols
- GNSS resilience and anti-jamming for outdoor robots
- Wireless security for industrial networks (WPA3, 802.11w, enterprise authentication)
- ROS 2 middleware tuning for lossy networks (DDS, Zenoh)
- Radio equipment certification workflows (FCC, CE/RED, MIC, SRRC)