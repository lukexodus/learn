## Wireless Physical Layer Basics


The wireless physical layer converts digital data into radio-frequency (RF) signals, transmits them through free space, and recovers the data at the receiver. In industrial networks, wireless links connect mobile machinery (AGVs, cranes), rotating or hard-to-cable equipment, temporary installations, and battery-powered sensors. Unlike a cable, the radio channel is shared, time-varying, and affected by reflections, obstructions, and interference, so physical-layer choices (frequency band, modulation, coding, antenna, power) determine reliability, latency, and range.

### Terminology

- **Carrier frequency ($f_c$):** The center frequency of the radio signal that carries the modulated data.
- **Bandwidth ($B$):** The width of spectrum occupied by a channel, in Hz.
- **Modulation:** Varying amplitude, frequency, or phase of the carrier to encode bits.
- **Symbol rate:** Number of modulation symbols transmitted per second (baud).
- **Forward Error Correction (FEC):** Redundant coding that lets the receiver correct a limited number of bit errors without retransmission.
- **SNR (Signal-to-Noise Ratio):** Ratio of received signal power to noise power.
- **SINR:** Signal-to-interference-plus-noise ratio, the relevant metric when other transmitters share the band.
- **RSSI:** Received Signal Strength Indicator, a vendor-defined measure of received power.
- **dBm:** Power in decibels relative to 1 mW.
- **EIRP:** Effective Isotropic Radiated Power, transmit power plus antenna gain minus cable losses, the quantity most regulations limit.
- **MIMO:** Multiple-Input Multiple-Output, use of multiple antennas to increase capacity or robustness.
- **PHY vs. MAC:** The PHY handles signal generation and reception. The MAC (medium access control) arbitrates who transmits when.

### Radio Spectrum and Bands Used in Industry

| Band | Typical Technologies | Characteristics |
| --- | --- | --- |
| Sub-GHz ISM (for example, 433, 868, 915 MHz) | LoRa/LoRaWAN, Wireless HART variants, proprietary sensor links, Sigfox | Long range, low data rate, good penetration, region-specific rules |
| 2.4 GHz ISM (2.400 to 2.4835 GHz) | IEEE 802.11b/g/n/ax (Wi-Fi), IEEE 802.15.4 (Zigbee, WirelessHART, ISA100.11a), Bluetooth | Globally available, crowded, moderate range |
| 5 GHz (U-NII and regional equivalents) | IEEE 802.11a/n/ac/ax | More channels, higher throughput, shorter range, some channels subject to radar avoidance (DFS) |
| 6 GHz (where permitted) | IEEE 802.11ax (Wi-Fi 6E), 802.11be (Wi-Fi 7) | Wide clean channels, availability depends on region |
| Licensed cellular bands and private 5G spectrum | 4G LTE, 5G NR | Managed spectrum, scheduled access, wide-area or campus coverage |
| 60 GHz (mmWave) | IEEE 802.11ad/ay, some point-to-point links | Very high throughput, line-of-sight, very short range |

Availability, channel plans, power limits, and duty-cycle rules vary by country and regulator, so local regulations must be checked before deployment. [Inference] Industrial private 5G spectrum allocation also differs by jurisdiction.

**Key Points**

- Lower frequencies propagate farther and penetrate obstacles better, while higher frequencies allow wider channels and higher data rates.
- License-exempt bands are shared with other users, so coexistence and interference planning are part of the design.
- Wavelength relates to frequency by $\lambda = c / f$, where $c \approx 3 \times 10^8$ m/s. At 2.4 GHz, $\lambda \approx 12.5$ cm. At 5 GHz, $\lambda \approx 6$ cm.

### Radio Link Fundamentals

#### Decibel Arithmetic

Radio link budgets use logarithmic units so gains and losses add.

$$P_{dBm} = 10\log_{10}\left(\frac{P_{mW}}{1\ \text{mW}}\right)$$

Common reference points: 0 dBm = 1 mW, 20 dBm = 100 mW, 30 dBm = 1 W. A change of 3 dB is roughly a factor of 2 in power, and 10 dB is a factor of 10.

#### Free-Space Path Loss

In an unobstructed line-of-sight path, signal power falls with the square of distance and frequency:

$$FSPL_{dB} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

Doubling the distance adds about 6 dB of loss, and doubling the frequency also adds about 6 dB. Real industrial environments experience additional loss from walls, machinery, and metal structures, so a **path loss exponent** greater than 2 is commonly used for indoor estimates. [Inference] Typical exponents of 2.5 to 4 are cited for indoor industrial spaces, but site measurement is more reliable.

#### Link Budget

The received power is:

$$P_{rx} = P_{tx} + G_{tx} - L_{tx} - PL + G_{rx} - L_{rx}$$

where $P_{tx}$ is transmit power (dBm), $G$ are antenna gains (dBi), $L$ are cable/connector losses (dB), and $PL$ is path loss (dB). The **link margin** is the difference between $P_{rx}$ and the receiver's sensitivity for the chosen data rate:

$$M = P_{rx} - P_{sens}$$

A positive margin (often 10 to 20 dB or more in industrial designs, to absorb fading) indicates the link should work.

**Example**

A 2.4 GHz link over 100 m in free space.

- $f = 2400$ MHz, $d = 0.1$ km
- $FSPL = 20\log_{10}(0.1) + 20\log_{10}(2400) + 32.44 = -20 + 67.6 + 32.44 \approx 80.0$ dB
- $P_{tx} = 15$ dBm, $G_{tx} = G_{rx} = 3$ dBi, cable losses 1 dB each
- $P_{rx} = 15 + 3 - 1 - 80.0 + 3 - 1 = -61$ dBm
- Receiver sensitivity at the chosen rate: $-82$ dBm
- $M = -61 - (-82) = 21$ dB

**Output**

A 21 dB margin is comfortable in free space, but obstructions, multipath, and interference in a real plant can consume much of it. Sensitivity values are illustrative, and datasheets govern actual figures.

#### Noise and Sensitivity

Thermal noise power in a bandwidth $B$ at temperature $T$:

$$N = kTB$$

At room temperature (about 290 K), this is:

$$N_{dBm} = -174 + 10\log_{10}(B_{Hz})$$

For a 20 MHz channel, $N \approx -174 + 73 = -101$ dBm. Receiver sensitivity is approximately:

$$P_{sens} = N_{dBm} + NF + SNR_{req}$$

where $NF$ is the receiver noise figure and $SNR_{req}$ is the SNR needed for the chosen modulation and coding.

### Modulation and Coding

Modulation packs more bits into each symbol as the constellation grows, but higher-order schemes need higher SNR.

| Modulation | Bits per Symbol | Relative Robustness | Used In (Examples) |
| --- | --- | --- | --- |
| BPSK | 1 | Very robust | Wi-Fi lowest rates, 802.15.4 sub-GHz variants |
| QPSK | 2 | Robust | Wi-Fi, LTE/5G, 802.15.4 (O-QPSK) |
| 16-QAM | 4 | Moderate | Wi-Fi, LTE/5G |
| 64-QAM | 6 | Needs good SNR | Wi-Fi, LTE/5G |
| 256-QAM | 8 | Needs high SNR | Wi-Fi 5 and later, 5G |
| 1024-QAM, 4096-QAM | 10, 12 | Needs very high SNR | Wi-Fi 6 and Wi-Fi 7 |
| GFSK / FSK | 1 | Robust, simple | Bluetooth, some sub-GHz sensors |
| CSS / LoRa chirp spread spectrum | Spreading-factor dependent | Very long range, low rate | LoRa |

The number of bits per symbol is:

$$b = \log_2 M$$

where $M$ is the constellation size.

**Coding rate:** FEC adds redundancy. A rate $R_c = k/n$ code sends $n$ coded bits for $k$ information bits. Lower coding rates (for example, 1/2) are more robust but reduce throughput.

The resulting PHY data rate is approximately:

$$R = B \times \eta_{sym} \times b \times R_c \times N_{ss}$$

where $\eta_{sym}$ is an implementation-dependent symbol-rate-per-Hz efficiency, and $N_{ss}$ is the number of MIMO spatial streams. Standards define exact **Modulation and Coding Scheme (MCS)** tables, and actual throughput is lower than the PHY rate because of MAC overhead, retransmissions, and contention.

The theoretical upper bound on error-free capacity is given by the Shannon-Hartley theorem:

$$C = B\log_2(1 + SNR)$$

**Key Points**

- **Rate adaptation** algorithms shift among MCS values as SNR changes. In industrial deployments, fixing a robust lower rate can reduce retransmissions and improve determinism, at the cost of peak throughput.
- Robust low-order modulation and low coding rate improve range and reliability, while higher-order modulation improves throughput but needs strong, clean signals.

### Multiple Access and Channel Structure

#### Spread Spectrum and Multicarrier Techniques

- **DSSS (Direct Sequence Spread Spectrum):** Multiplies data by a fast chip sequence, spreading energy across a wide band and improving resistance to narrowband interference. Used in IEEE 802.15.4 (2.4 GHz) and early 802.11b.
- **FHSS (Frequency Hopping Spread Spectrum):** Rapidly hops among channels in a pseudorandom sequence, improving coexistence and resilience against fixed-frequency interferers. Bluetooth uses adaptive frequency hopping, and some proprietary industrial radios use FHSS.
- **OFDM (Orthogonal Frequency Division Multiplexing):** Splits the channel into many narrowband subcarriers, each carrying part of the data. It tolerates multipath well because each subcarrier's symbol duration is long relative to delay spread. Used in 802.11a/g/n/ac/ax/be, LTE, and 5G NR.
- **OFDMA:** Assigns subsets of subcarriers (resource units) to different users within the same transmission, used in Wi-Fi 6 and later, LTE downlink, and 5G NR. It supports more efficient scheduling of many small transmissions, which is helpful for many small sensor payloads.
- **Chirp spread spectrum (LoRa):** Uses frequency-swept chirps, giving long range and low data rates.

The OFDM subcarrier spacing is:

$$\Delta f = \frac{B}{N_{FFT}}$$

and the useful symbol duration is $T_u = 1/\Delta f$. A **cyclic prefix** (guard interval) longer than the channel delay spread prevents inter-symbol interference.

#### Duplexing

- **TDD (Time Division Duplex):** Uplink and downlink share one frequency, separated in time (Wi-Fi is effectively TDD/CSMA-based, and 5G NR often uses TDD).
- **FDD (Frequency Division Duplex):** Separate frequencies for uplink and downlink (common in licensed cellular bands).

### Propagation Phenomena in Industrial Environments

```mermaid
flowchart LR
    TX[Transmitter] -->|Direct path| RX[Receiver]
    TX -->|Reflection off metal wall| RX
    TX -->|Diffraction around obstacle| RX
    TX -->|Scattering from machinery| RX
    RX --> COMB[Multipath combination: constructive and destructive]
```

- **Reflection:** Metal surfaces (machinery, racks, tanks, vehicles, containers) reflect radio waves strongly, creating multiple signal copies.
- **Multipath fading:** Copies arriving with different delays sum constructively or destructively. In narrowband systems this produces deep fades over distances of a fraction of a wavelength. OFDM and diversity antennas mitigate this.
- **Delay spread:** The time spread between the earliest and latest significant multipath components. Industrial halls with large metal structures often have long delay spreads, which is relevant to the OFDM guard interval choice.
- **Shadowing:** Large obstacles (cranes, walls, stacked goods) block or attenuate the signal, and moving obstacles cause time-varying shadowing.
- **Diffraction and scattering:** Waves bend around edges and scatter from rough surfaces, giving some coverage behind obstacles.
- **Absorption:** Water, concrete, and some materials absorb energy. [Inference] Attenuation by common materials varies widely with frequency and thickness, so surveys are preferred over rule-of-thumb figures.
- **Doppler shift:** Movement of the transmitter, receiver, or reflectors shifts frequency, and the maximum shift is $f_D = v f_c / c$. For fast-moving vehicles, high Doppler can degrade OFDM subcarrier orthogonality.
- **Fresnel zone:** The ellipsoidal region around the line-of-sight path in which obstruction reduces signal strength. Keeping at least about 60 percent of the first Fresnel zone clear is a common design target for point-to-point links. The first Fresnel zone radius at the midpoint is approximately $r = \frac{1}{2}\sqrt{\lambda d}$.

### Antennas

| Antenna Type | Pattern | Typical Use |
| --- | --- | --- |
| Omnidirectional (dipole, whip) | 360° horizontal, narrow vertical beam | Access points covering an area |
| Sector | Wide horizontal (for example, 60 to 120°), directional | Outdoor coverage, corridors |
| Directional (Yagi, patch, panel) | Narrow beam, higher gain | Point-to-point links, targeted coverage |
| Parabolic dish | Very narrow, high gain | Long-range point-to-point |
| Leaky feeder (radiating cable) | Continuous coverage along the cable | Tunnels, mines, long corridors, rail |
| Distributed antenna system (DAS) | Multiple remote antennas from a shared source | Large facilities, cellular coverage |

**Key Points**

- **Gain** (dBi) is achieved by focusing energy, not by creating power. Higher gain narrows the beam, so alignment matters.
- **Polarization** (vertical, horizontal, circular) must match between transmit and receive antennas, and mismatch causes loss.
- **Diversity and MIMO:** Multiple antennas provide diversity gain against fading and, with spatial multiplexing, higher throughput. Antenna spacing of at least about half a wavelength helps decorrelate paths.
- **VSWR and cabling:** Poor impedance match or long lossy coax reduces effective radiated power. Keep RF cable runs short and use low-loss cable and correct connectors (N-type, SMA, RP-SMA).
- **Beamforming:** Phased antenna arrays steer energy toward a receiver, improving SNR. Used in Wi-Fi (explicit/implicit beamforming) and 5G NR, including massive MIMO.
- Regulatory limits on EIRP mean that increasing antenna gain may require reducing transmit power.

### Major Industrial Wireless PHY Families

| Technology | Standard | Band(s) | Typical PHY Rate | Range (indicative) | Typical Industrial Use |
| --- | --- | --- | --- | --- | --- |
| Wi-Fi | IEEE 802.11n/ac/ax/be | 2.4, 5, 6 GHz | Tens of Mb/s up to multiple Gb/s | Tens of meters indoors | Mobile HMIs, AGVs, video, general plant network |
| WirelessHART | IEC 62591, based on IEEE 802.15.4 | 2.4 GHz | 250 kb/s | Tens of meters, mesh extends | Process instrumentation |
| ISA100.11a | IEC 62734, based on IEEE 802.15.4 | 2.4 GHz | 250 kb/s | Tens of meters, mesh extends | Process instrumentation |
| Zigbee and Thread | IEEE 802.15.4 with upper layers | 2.4 GHz, sub-GHz | Up to 250 kb/s | Tens of meters | Building and sensor networks |
| Bluetooth / Bluetooth Low Energy | Bluetooth SIG | 2.4 GHz | 125 kb/s to 2 Mb/s (LE PHYs) | Meters to hundreds of meters (long-range PHY) | Short-range sensors, provisioning, tags |
| LoRa / LoRaWAN | LoRa Alliance | Sub-GHz ISM | Roughly 0.3 to 50 kb/s | Kilometers | Low-rate remote sensing |
| 4G LTE / 5G NR | 3GPP | Licensed and private spectrum | Up to Gb/s class | Cell-based | Campus networks, mobile machinery, URLLC |
| Proprietary industrial radios | Vendor-specific | Sub-GHz, 2.4, 5 GHz | Varies | Varies | Long-distance telemetry, cranes, remote I/O |

Indicative values are typical and vary with configuration, environment, and regulation. [Inference]

#### IEEE 802.15.4 Physical Layer (Low-Power Sensor Networks)

- Defines low-rate, low-power PHYs, including 2.4 GHz O-QPSK with DSSS at 250 kb/s and several sub-GHz PHYs.
- Channels are 5 MHz wide in the 2.4 GHz band (16 channels, numbered 11 to 26), and 2 MHz-scale in the 868/915 MHz bands, depending on PHY. [Inference] Exact channel plans depend on the PHY and standard edition.
- WirelessHART and ISA100.11a build **time-synchronized channel hopping (TSCH)** on this PHY for deterministic, interference-resilient communication.

#### IEEE 802.11 (Wi-Fi) Physical Layer

- **802.11n (Wi-Fi 4):** OFDM with MIMO, 20/40 MHz channels, up to 64-QAM.
- **802.11ac (Wi-Fi 5):** 5 GHz only, up to 160 MHz channels, 256-QAM, downlink MU-MIMO.
- **802.11ax (Wi-Fi 6/6E):** OFDMA, uplink and downlink MU-MIMO, 1024-QAM, Target Wake Time (TWT) for power saving, 6 GHz extension.
- **802.11be (Wi-Fi 7):** Wider 320 MHz channels, 4096-QAM, multi-link operation (MLO), which can improve latency and reliability. [Inference] Practical benefit depends on client and infrastructure support.
- Access is CSMA/CA-based (contention) in baseline operation, which yields variable latency. OFDMA and scheduled access features reduce, but do not eliminate, this variability.

#### 5G NR for Industry

- Uses OFDM with scalable subcarrier spacing (15, 30, 60, 120 kHz and others), and flexible slot structures for low latency.
- **URLLC (Ultra-Reliable Low-Latency Communication)** targets high reliability and low latency through short transmission time intervals and robust coding.
- **Private 5G (non-public networks)** gives operators control over coverage, spectrum use (where locally permitted), and quality-of-service.
- Scheduled, centrally coordinated access provides more deterministic behavior than contention-based access. [Inference] Actual latency and reliability depend on configuration, load, and radio conditions.

### Interference and Coexistence

- **Co-channel interference:** Other transmitters on the same channel reduce SINR.
- **Adjacent-channel interference:** Strong signals leak into neighboring channels, so channel planning and filtering matter.
- **Non-Wi-Fi interference:** Microwave ovens, cordless devices, video senders, welding equipment, and variable-frequency drives can emit in the 2.4 GHz band or broadband noise. [Inference] Specific emission characteristics vary by device.
- **Hidden node problem:** Two stations that cannot hear each other transmit to a common receiver and collide. RTS/CTS handshaking can mitigate this in CSMA/CA systems.
- **Mitigation:**
  - Use less congested bands (5 GHz or 6 GHz) for high-rate traffic and reserve 2.4 GHz for low-rate or legacy needs.
  - Assign non-overlapping channels (in 2.4 GHz Wi-Fi, channels 1, 6, 11 in the common plan for 20 MHz channels).
  - Apply channel hopping or TSCH for sensor networks.
  - Reduce transmit power and cell size to reuse channels spatially.
  - Perform a **spectrum analysis** during site survey.

The channel-reuse relationship for cellular-like planning depends on the required SINR:

$$SINR = \frac{P_{signal}}{P_{noise} + \sum P_{interferers}}$$

### Reliability Techniques at the Physical Layer

| Technique | Function |
| --- | --- |
| Forward Error Correction (convolutional, LDPC, polar, Reed-Solomon) | Corrects bit errors without retransmission |
| Interleaving | Spreads burst errors so FEC can correct them |
| Space, frequency, and time diversity | Reduces impact of fading |
| Adaptive modulation and coding | Matches data rate to channel quality |
| Frequency hopping and channel blacklisting | Avoids interfered channels |
| Redundant links or multi-link operation | Duplicates transmission over independent paths |
| Higher link margin | Absorbs fading and interference |
| Time synchronization (TSCH, scheduled access) | Provides bounded access delay |

**Key Points**

- Wireless is inherently probabilistic. Deterministic real-time control over wireless requires scheduled access, redundancy, and conservative margins, and even then guarantees are statistical rather than absolute.
- Safety-critical functions over wireless commonly use a **black channel** approach, with safety protocols (for example, PROFIsafe, CIP Safety) that detect corruption and loss at the application layer, so the radio link does not need to be certified as safe itself.

### Site Survey and Deployment Planning

```mermaid
flowchart TD
    A[Define requirements: coverage, throughput, latency, device count, mobility] --> B[Select band and technology]
    B --> C[Predictive design: floor plans, materials, AP placement]
    C --> D[On-site RF survey: spectrum analysis, signal and noise measurement]
    D --> E[Deploy infrastructure and set channels, power, data rates]
    E --> F[Validate: coverage, roaming, throughput, packet loss, latency]
    F --> G{Requirements met?}
    G -->|No| C
    G -->|Yes| H[Document and monitor]
```

**Recommended practices**

- Perform a **passive survey** (measure signal and interference), an **active survey** (test association, throughput, and roaming with the target client), and, where possible, a **spectrum analysis** for non-standard interferers.
- Design for **minimum signal level and SNR at the cell edge** (for example, targeting an RSSI and SNR appropriate to the required data rate), and include margin for moving obstacles.
- For mobile clients (AGVs, handhelds), design **overlap between cells** and tune roaming thresholds, and use fast-roaming features (for example, 802.11r) where supported.
- Mount antennas to maintain line of sight where possible, avoiding placement directly against large metal surfaces.
- Use industrial-rated hardware where required (temperature, vibration, ingress protection, hazardous-area certifications such as ATEX/IECEx).
- Monitor RSSI, SNR, retry rates, and channel utilization after commissioning, and revisit the design when the plant layout changes.

### Regulatory and Safety Considerations

- **Spectrum regulation:** Regulators (for example, FCC in the United States, ETSI-defined rules in Europe, and national bodies elsewhere) set permitted bands, power limits, duty cycles, and DFS requirements. Devices are typically certified for specific regions.
- **Radar detection (DFS):** Certain 5 GHz channels require detection of and avoidance of radar, and access points may vacate a channel, causing a brief service interruption. [Inference] Specific channels affected vary by regulatory domain.
- **RF exposure:** Installations must comply with human RF exposure limits, which may drive minimum separation distances from high-gain antennas.
- **Hazardous areas:** RF emitters in explosive atmospheres require certified equipment and antennas, with limits on radiated power. [Inference] Requirements depend on the zone classification and applicable standard.
- **Security:** Wireless extends the attack surface beyond the physical perimeter, so encryption and authentication (for example, WPA3 for Wi-Fi, and equivalent mechanisms for other technologies) are needed, and the physical layer itself is vulnerable to jamming.

### Wired vs. Wireless Physical Layer

| Attribute | Wired (Copper or Fiber) | Wireless |
| --- | --- | --- |
| Medium | Dedicated, shielded by construction | Shared, open air |
| Determinism | High | Statistical, improved by scheduling |
| Interference | Low (EMC design) | Significant, environment-dependent |
| Mobility | Limited (flexing cables, slip rings) | Native |
| Installation cost in hard-to-reach areas | High | Low |
| Latency and jitter | Low and stable | Higher and more variable |
| Power | Can carry power (PoE, PoDL) | Requires local power or battery |
| Typical role | Backbone, control-critical links | Mobile, temporary, and supplemental links |

### Troubleshooting

| Symptom | Possible Cause | Investigation |
| --- | --- | --- |
| Low throughput despite strong RSSI | High interference or noise floor, low SNR, co-channel contention | Measure SNR and channel utilization, run spectrum analysis, change channel |
| Intermittent dropouts | Multipath fading, moving obstruction, interferer, DFS event | Log retries and events, survey at the problem location, check for DFS channel changes |
| Poor range | Antenna misalignment or mismatch, cable loss, transmit power limits, obstructions | Verify antenna type, polarization, connector and cable condition, Fresnel clearance |
| Roaming delays for mobile devices | Insufficient cell overlap, aggressive or conservative roaming thresholds | Adjust cell overlap and thresholds, enable fast roaming |
| High retransmission rate | Hidden nodes, interference, too-high data rate for the SNR | Lower the minimum data rate set, enable RTS/CTS, adjust channel plan |
| Sensor network packet loss | Channel congestion, mesh path instability, weak link margins | Blacklist bad channels, add routers, verify TSCH synchronization |
| Interference correlates with machine operation | Emissions from drives, welders, or motors | Locate with a spectrum analyzer, relocate antennas, move channel or band |

**Conclusion**

The wireless physical layer is defined by a chain of choices: frequency band, modulation and coding, multiple-access scheme, antenna system, and transmit power, all evaluated against a link budget and a propagation environment full of reflections, obstructions, and interference. Higher-order modulation and wider channels increase throughput but need more SNR, while robust modulation, FEC, diversity, and frequency agility improve reliability. Industrial deployments favor careful site surveys, conservative margins, appropriate band selection, and scheduled or coordinated access where timing matters, with safety functions protected by application-layer mechanisms. Achievable range, throughput, and latency vary with the standard edition, hardware, regulatory domain, and site conditions, so measurements and datasheets should govern final design.

**Related Topics**

- Wi-Fi in industrial environments: roaming, QoS (WMM), and OFDMA scheduling
- WirelessHART and ISA100.11a: TSCH and mesh networking
- Private 5G, URLLC, and time-sensitive networking over wireless
- LoRaWAN link budget, spreading factors, and duty-cycle rules
- Antenna theory: gain, polarization, VSWR, and radiation patterns
- RF site survey tools and spectrum analysis
- Propagation models (log-distance, ITU indoor, ray tracing)
- MIMO, beamforming, and diversity techniques
- Wireless coexistence and interference mitigation
- Wireless security: WPA3, 802.1X, and jamming resilience