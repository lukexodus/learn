## Wireless Fundamentals (Frequency Bands, Propagation, Path Loss)


### Overview

Every industrial wireless system, from a battery-powered sensor on a mesh network to a private 5G cell serving automated guided vehicles, depends on the same physics. A radio link works only if the signal reaching the receiver is strong enough, relative to noise and interference, for the chosen modulation to be decoded with the required reliability. Three topics govern that outcome:

- **Frequency bands:** which part of the spectrum is used, who may use it, and under what power and access rules.
- **Propagation:** how electromagnetic waves travel, reflect, bend around obstacles, are absorbed, and combine through multiple paths.
- **Path loss:** how much signal power is lost between transmitter and receiver, and how to budget for it.

Industrial sites make these problems harder than homes or offices. They have large metal structures, moving machinery and vehicles, electrical noise from drives and welders, and strict reliability requirements.

Terms used throughout:

- **dB / dBm:** decibels express ratios on a logarithmic scale, and dBm expresses absolute power relative to 1 milliwatt.
- **EIRP:** effective isotropic radiated power, which is transmit power plus antenna gain minus cable losses, referenced to an ideal isotropic antenna.
- **Link budget:** an accounting of gains and losses from transmitter to receiver that predicts received power and margin.
- **SNR / SINR:** signal-to-noise ratio and signal-to-interference-plus-noise ratio at the receiver.

**Key Points**

- Wavelength $\lambda = c/f$ drives almost everything: antenna size, penetration, diffraction, and how fast path loss grows.
- Lower frequencies penetrate and diffract better and reach farther for the same power, but offer less bandwidth and often face tighter regional fragmentation.
- Free-space loss is a best case. Real industrial links need a path-loss exponent, shadowing, and **fade margin** on top of it.
- Reliability targets, not average conditions, determine how much margin a link needs.
- Regulatory rules (power limits, duty cycle, channel access) vary by region and often limit a design as much as physics does.

### Electromagnetic Basics

#### Wavelength and Frequency

Radio waves travel at the speed of light $c \approx 3 \times 10^{8}$ m/s:

$$\lambda = \frac{c}{f}$$

| Frequency | Wavelength $\lambda$ | Quarter-wave $\lambda/4$ |
| --- | --- | --- |
| 433.92 MHz | 69.1 cm | 17.3 cm |
| 868 MHz | 34.5 cm | 8.6 cm |
| 915 MHz | 32.8 cm | 8.2 cm |
| 2.45 GHz | 12.2 cm | 3.1 cm |
| 5.8 GHz | 5.17 cm | 1.29 cm |
| 28 GHz | 10.7 mm | 2.7 mm |
| 60 GHz | 5.0 mm | 1.25 mm |

Antenna element size scales with wavelength, which is why sub-GHz devices usually need larger antennas than 2.4 GHz or 5 GHz devices. Obstacles interact with waves most strongly when the obstacle is comparable to or larger than the wavelength.

#### Decibel Arithmetic

| Quantity | Definition | Example |
| --- | --- | --- |
| dB | $10\log_{10}(P_2/P_1)$ | +3 dB is about 2 times power, +10 dB is 10 times, +20 dB is 100 times |
| dBm | $10\log_{10}(P_{mW})$ | 1 mW = 0 dBm, 10 mW = 10 dBm, 100 mW = 20 dBm, 1 W = 30 dBm |
| dBi | Antenna gain relative to an isotropic antenna | A 2 dBi antenna radiates twice as much as isotropic in its peak direction |
| dBd | Gain relative to a half-wave dipole | $\text{dBi} = \text{dBd} + 2.15$ |
| EIRP (dBm) | $P_{tx} + G_{tx} - L_{tx}$ | 14 dBm transmitter with 3 dBi antenna and 1 dB cable loss gives 16 dBm EIRP |

Gains and losses add in dB, while powers in mW multiply. Never add dBm values to each other. Add a dB value to a dBm value, or subtract two dBm values to get dB.

#### Antenna Fundamentals

- **Gain and directivity:** gain concentrates energy in some directions at the expense of others. A high-gain antenna has a narrow beam, so aiming matters.
- **Radiation pattern:** an omnidirectional antenna in the horizontal plane has a doughnut-shaped pattern, so high gain means a flatter doughnut and weaker coverage directly above or below.
- **Effective aperture:** the receiving area of an antenna is:

$$A_e = \frac{G\,\lambda^{2}}{4\pi}$$

This explains why, for fixed antenna gain, received power drops as frequency rises, even though free space itself does not absorb energy.

- **Polarization:** linear (vertical or horizontal) or circular. Mismatched polarization costs signal. Cross-polarized linear antennas can lose 20 dB or more in ideal conditions, although reflections reduce this in cluttered environments.
- **Far field:** Friis-style formulas assume the receiver is in the far field, at distances greater than roughly $2D^2/\lambda$, where $D$ is the largest antenna dimension.
- **Matching and efficiency:** poor impedance matching (high VSWR), lossy cables and connectors, or mounting an antenna on or beside metal detunes it and wastes power.

#### Noise and Capacity

Thermal noise power in bandwidth $B$ at room temperature is:

$$N_{dBm} = -174 + 10\log_{10}(B_{Hz}) + NF_{dB}$$

where $NF$ is the receiver noise figure.

| Bandwidth | Typical Use | Noise Floor (NF = 6 dB) |
| --- | --- | --- |
| 125 kHz | Narrowband sub-GHz (long-range IoT) | -117 dBm |
| 2 MHz | 2.4 GHz low-power mesh channel | -105 dBm |
| 20 MHz | Wi-Fi channel | -95 dBm |
| 100 MHz | 5G NR FR1 carrier | -88 dBm |
| 400 MHz | 5G NR FR2 carrier | -82 dBm |

Required receiver sensitivity is the noise floor plus the minimum SNR the modulation and coding need:

$$S = N + SNR_{min}$$

The Shannon bound limits error-free throughput:

$$C = B \log_2(1 + SNR)$$

**Example**

A 20 MHz channel at 20 dB SNR ($SNR = 100$) has $C = 20 \times 10^{6} \times \log_2(101) \approx 133$ Mb/s. Real systems achieve a fraction of this. The key point is that **doubling the bit rate (and bandwidth) raises the noise floor by 3 dB**, so higher data rates require a stronger signal, which means shorter range at the same power.

### Frequency Bands

#### The Spectrum at a Glance

| Band | Range | Typical Industrial Uses |
| --- | --- | --- |
| HF | 3 to 30 MHz | RFID at 13.56 MHz, near-field communication, ISM process heating |
| VHF | 30 to 300 MHz | Legacy telemetry, some licensed radio systems |
| UHF | 300 MHz to 3 GHz | 433 MHz and sub-GHz IoT, cellular (LTE, 5G low and mid band), 2.4 GHz technologies, UHF RFID |
| SHF | 3 to 30 GHz | 5 GHz and 6 GHz Wi-Fi, 3.x GHz private 5G, 24 GHz radar |
| EHF | 30 to 300 GHz | 60 GHz links, 5G millimeter wave, 77 GHz radar |

(svg_diagram) Approximate positions of key bands on a logarithmic frequency axis:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>Frequency Landscape for Industrial Wireless (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111111">Frequency Landscape for Industrial Wireless (svg_diagram)</text>
<line x1="50" y1="190" x2="850" y2="190" stroke="#333333" stroke-width="2" />
<g stroke="#333333">
<line x1="50" y1="184" x2="50" y2="196" />
<line x1="316.7" y1="184" x2="316.7" y2="196" />
<line x1="583.3" y1="184" x2="583.3" y2="196" />
<line x1="850" y1="184" x2="850" y2="196" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="50" y="212">100 MHz</text>
<text x="316.7" y="212">1 GHz</text>
<text x="583.3" y="212">10 GHz</text>
<text x="850" y="212">100 GHz</text>
</g>
<g stroke="#333333">
<rect x="217" y="140" width="6" height="44" fill="#f4b183" />
<rect x="300" y="140" width="8" height="44" fill="#f4b183" />
<rect x="418" y="140" width="6" height="44" fill="#ffd966" />
<rect x="506" y="140" width="38" height="44" fill="#9dc3e6" />
<rect x="684" y="140" width="4" height="44" fill="#c5e0b4" />
<rect x="696" y="140" width="12" height="44" fill="#c5e0b4" />
<rect x="785" y="140" width="25" height="44" fill="#c5e0b4" />
<rect x="818" y="140" width="8" height="44" fill="#d9d9d9" />
</g>
<g font-family="sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="220" y="132">433 MHz</text>
<text x="304" y="118">868 / 915 MHz</text>
<text x="421" y="132">2.4 GHz</text>
<text x="525" y="118">5 to 7 GHz</text>
<text x="686" y="132">24 GHz</text>
<text x="702" y="118">28 GHz</text>
<text x="797" y="132">60 GHz</text>
<text x="822" y="118">77 GHz</text>
</g>
<rect x="213" y="224" width="331" height="18" fill="#e2f0d9" stroke="#333333" />
<text x="378" y="237" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">5G NR FR1: 410 MHz to 7.125 GHz</text>
<rect x="686" y="224" width="124" height="18" fill="#e2f0d9" stroke="#333333" />
<text x="748" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">5G NR FR2: 24.25 to 71 GHz</text>
<text x="450" y="286" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Log scale, positions approximate. Regional availability and rules vary.</text>
</svg>

#### Licensed, Unlicensed, and Shared Spectrum

| Regime | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Licensed | An operator or user holds exclusive rights (for example, public cellular, or local licenses for private networks in some countries) | Controlled interference, predictable performance, higher allowed power | Cost, licensing process, region-specific availability |
| Unlicensed | Anyone may transmit if devices meet technical rules (power, duty cycle, channel access) | No license fees, wide device availability | Shared with others, no interference protection, rules vary by region |
| Shared / coordinated | Dynamic or tiered access with registration or coordination (for example, database-coordinated systems in some regions) | Better predictability than unlicensed with lower barriers than exclusive licenses | Region-specific, can add system complexity [Verify local availability] |

Local-license and shared-access schemes for private industrial 5G exist in several countries, and their bands and conditions differ by regulator [Verify for the target country].

#### ISM Bands

ISM (industrial, scientific, and medical) applications are defined by the ITU as uses of locally generated radio-frequency energy for industrial, scientific, medical, domestic, or similar purposes, **excluding** telecommunications. Individual countries' use of these bands may differ.

The ITU Radio Regulations designate ISM bands in footnotes 5.138 and 5.150. Footnote 5.138 covers 6765 to 6795 kHz, 433.05 to 434.79 MHz in Region 1 (except in the countries named in footnote 5.280), 61 to 61.5 GHz, 122 to 123 GHz, and 244 to 246 GHz. Footnote 5.150 covers 13.553 to 13.567 MHz, 26.957 to 27.283 MHz, 40.66 to 40.70 MHz, 902 to 928 MHz in Region 2, 2400 to 2500 MHz, 5725 to 5875 MHz, and 24 to 24.25 GHz. [emc](https://emc.wiki/thread-3176-1-1.html)

| ISM Band | Centre | Availability | Notes |
| --- | --- | --- | --- |
| 6.765 to 6.795 MHz | 6.78 MHz | Subject to local acceptance | Inductive and process heating |
| 13.553 to 13.567 MHz | 13.56 MHz | Widely available | HF RFID, NFC |
| 433.05 to 434.79 MHz | 433.92 MHz | ITU Region 1 only, subject to local acceptance | Common for short-range devices in Europe. Not generally available in the Americas |
| 902 to 928 MHz | 915 MHz | ITU Region 2 only | Americas sub-GHz band |
| 2400 to 2500 MHz | 2.45 GHz | Worldwide | The most widely used shared band |
| 5725 to 5875 MHz | 5.8 GHz | Worldwide | Part of the 5 GHz Wi-Fi spectrum |
| 24 to 24.25 GHz | 24.125 GHz | Worldwide | Short-range radar and links |
| 61 to 61.5 GHz | 61.25 GHz | Subject to local acceptance | Within the 60 GHz region |

ISM designation means the band is available for ISM equipment that emits RF energy as a by-product or tool (microwave ovens, RF heaters, medical diathermy). Communication systems that share these bands generally must tolerate interference from such equipment [per ITU provisions; verify national rules]. The same sources note that low-power communications such as wireless sensor networks, WLANs, and cordless phones commonly share the 915 MHz, 2.45 GHz, and 5.8 GHz bands.

The European **868 MHz** band is not an ITU ISM band. It is a short-range-device band governed by ETSI rules and national regulations, and it is the European counterpart of the Americas 915 MHz band, with different rules [Verify current ETSI EN 300 220 conditions and national rules, including duty cycle and power limits]. Devices designed for 433 MHz may not be legally usable in the Americas or in much of Asia, where the band is typically allocated to other services.

#### Regional Differences

The ITU divides the world into three regions for spectrum management: Region 1 (Europe, Africa, and parts of the Middle East), Region 2 (the Americas), and Region 3 (most of Asia and the Pacific). Sub-GHz allocations differ across them, and Region 3 country rules vary widely, so a product certified for one region may not be legal in another. Always check the national regulator for the deployment country.

| Topic | Typical Pattern (verify locally) |
| --- | --- |
| Sub-GHz IoT | 863 to 870 MHz in Europe with duty-cycle or listen-before-talk limits, 902 to 928 MHz in the Americas with different power and hopping rules, country-specific segments in Asia-Pacific |
| 2.4 GHz | Broadly harmonized (2.4 to 2.4835 GHz in most regions) with power and spectrum-sharing rules that differ by region |
| 5 GHz | Sub-bands with different indoor/outdoor, power, and DFS rules |
| 6 GHz | Availability varies. Some regions open all or part of 5.925 to 7.125 GHz to unlicensed use, others do not [Verify] |
| Private cellular | Local-license bands (for example, mid-band 3.x GHz in some countries) versus operator-leased spectrum |

#### The 2.4 GHz Band in Detail

The 2.4 GHz band (2400 to 2483.5 MHz in most regions) hosts Wi-Fi, Bluetooth, IEEE 802.15.4-based networks (including WirelessHART and ISA100.11a), and proprietary links. It is the most crowded industrial band.

- **Wi-Fi channels:** centre frequencies $f = 2412 + 5(n-1)$ MHz for channels $n = 1$ to 13 (channel 14 at 2484 MHz is used only in some regions). Channels are 20 MHz wide (22 MHz for older DSSS), so only three do not overlap: channels 1, 6, and 11.
- **IEEE 802.15.4 channels:** 16 channels numbered 11 to 26, centre frequencies $f = 2405 + 5(k-11)$ MHz, each about 2 MHz wide.
- **Bluetooth:** Classic uses 79 channels of 1 MHz with frequency hopping, and Bluetooth Low Energy uses 40 channels of 2 MHz.

**Example**

With Wi-Fi on channels 1, 6, and 11 (occupying roughly 2401 to 2423, 2426 to 2448, and 2451 to 2473 MHz), the 802.15.4 channels that fall in the gaps or above the occupied range are:

| 802.15.4 Channel | Centre Frequency | Relation to Wi-Fi 1/6/11 |
| --- | --- | --- |
| 15 | 2425 MHz | Gap between Wi-Fi 1 and 6 |
| 20 | 2450 MHz | Gap between Wi-Fi 6 and 11 |
| 25 | 2475 MHz | Above Wi-Fi 11 |
| 26 | 2480 MHz | Above Wi-Fi 11 (may be restricted in some regions) |

Channel 26 power limits and availability differ by region, and Wi-Fi networks that use other channel plans change this picture, so a spectrum survey is needed.

#### The 5 GHz and 6 GHz Bands

The 5 GHz range is split into sub-bands with different rules, and details vary by region: UNII-1 (5.150 to 5.250 GHz) is typically indoor-only, UNII-2 and UNII-2 Extended (5.250 to 5.350 and 5.470 to 5.725 GHz) require **dynamic frequency selection (DFS)** to protect radar, and UNII-3 (5.725 to 5.850 GHz) permits outdoor use at higher power.

DFS matters for industrial networks. When an access point detects radar on a DFS channel, it must vacate that channel, which interrupts traffic for a period. Many industrial designs therefore prefer non-DFS channels for latency-sensitive traffic [Inference]. The 6 GHz band, where available, offers wide channels without legacy devices, but its availability, power limits, and indoor/outdoor rules are region-specific.

#### Cellular and 5G NR Frequency Ranges

3GPP defines two frequency ranges for 5G NR: FR1 spans 410 MHz to 7125 MHz, and FR2 is split into FR2-1 (24.25 to 52.6 GHz) and FR2-2 (52.6 to 71 GHz). FR1 was originally defined as 450 to 6000 MHz, and was later extended, which is why "sub-6 GHz" persists as informal shorthand. [itecspec](https://itecspec.com/3gpp/38.101-2/s/5.1)

| Range | Character | Industrial Relevance |
| --- | --- | --- |
| Low band (below 1 GHz) | Wide coverage, good penetration, limited bandwidth | Wide-area IoT (LTE-M, NB-IoT), outdoor sites |
| Mid band (about 1 to 7 GHz) | Balance of coverage and capacity | Private 5G in factories and ports |
| Millimeter wave (FR2) | Very wide bandwidth, short range, mostly line-of-sight | High-throughput, dense indoor or fixed-link scenarios |

#### Technologies and Bands in Industrial Use

Ranges below are rough, obstructed-industrial figures and depend heavily on the environment, power, antennas, and data rate [Inference; vendor datasheets and site surveys are the authority].

| Technology | Typical Bands | Approximate Rate | Approximate Range | Notes |
| --- | --- | --- | --- | --- |
| WirelessHART, ISA100.11a | 2.4 GHz (IEEE 802.15.4) | 250 kb/s | tens to low hundreds of metres per hop | Mesh, channel hopping, battery devices |
| Wi-Fi 4/5/6/6E | 2.4, 5, 6 GHz | up to Gb/s class | tens of metres indoors | Roaming, high throughput |
| Bluetooth Low Energy | 2.4 GHz | 125 kb/s to 2 Mb/s (PHY dependent) | 10 to 100 m | Tags, configuration, short-range sensors |
| Sub-GHz IoT (proprietary, 802.15.4g, Wi-SUN) | 433/868/915 MHz and regional variants | tens to hundreds of kb/s | hundreds of metres to km | Better penetration, lower rate |
| LoRa / LoRaWAN | Sub-GHz ISM or SRD bands | roughly 0.3 to 50 kb/s | km-class | Very low rate, duty-cycle limited in some regions |
| NB-IoT, LTE-M | Licensed cellular bands | tens of kb/s to about 1 Mb/s class | cell-sized (km) | Operator-managed, wide-area |
| Private 5G | Licensed or local-license FR1, some FR2 | Gb/s class (FR2 highest) | hundreds of metres per cell | Managed latency and mobility |
| UWB | Roughly 3 to 10 GHz (region-specific channels) | Mb/s class | 10 to 50 m | Precise ranging and localization |
| RFID | LF 125 to 134 kHz, HF 13.56 MHz, UHF 860 to 960 MHz | Tag-dependent | cm to about 10 m | Passive identification |

### Propagation Mechanisms

A wave leaving an antenna reaches the receiver by one or several paths. The main mechanisms are:

| Mechanism | What Happens | Industrial Example | Frequency Dependence |
| --- | --- | --- | --- |
| Line-of-sight (LOS) | Direct path | Open yard, high-bay with mast-mounted antennas | Baseline |
| Reflection | Waves bounce off large smooth surfaces (metal walls, floors, tanks) | Machine halls with metal cladding | Metal reflects strongly at all radio frequencies |
| Diffraction | Waves bend around edges | Behind a container stack or a corner | Lower frequencies diffract more effectively |
| Scattering | Waves radiate in many directions from rough surfaces or small objects | Piping, racks, foliage | Increases when objects approach wavelength size |
| Penetration and absorption | Signal passes through materials with loss | Walls, glass, enclosures, people | Loss generally rises with frequency |
| Refraction | Bending through gradual changes in the atmosphere | Long outdoor links | Matters for long links |
| Atmospheric absorption and rain fade | Oxygen, water vapor, and rain absorb energy | Outdoor millimeter-wave links | Significant above roughly 10 GHz, with an oxygen-absorption peak near 60 GHz |

#### Multipath and Fading

Signals traveling by different paths arrive at different times with different phases and combine constructively or destructively. This produces **fast (small-scale) fading**, with deep signal drops at some positions, frequencies, or moments in time.

- **Delay spread** $\sigma_\tau$ measures how spread out the arrivals are in time. Metal-rich industrial environments commonly show delay spreads from tens to a few hundred nanoseconds [Inference; measurements vary widely by site].
- **Coherence bandwidth** is the frequency span over which the channel is roughly flat:

$$B_c \approx \frac{1}{5\,\sigma_\tau}$$

With $\sigma_\tau = 100$ ns, $B_c \approx 2$ MHz. A 125 kHz LoRa channel sees nearly flat fading, a 2 MHz 802.15.4 channel is borderline, and a 20 MHz Wi-Fi channel is frequency-selective (parts of the channel fade while others do not). OFDM systems cope with this using a cyclic prefix longer than the delay spread.

- **Doppler spread** arises from motion:

$$f_D = \frac{v}{\lambda}$$

with the channel's coherence time roughly:

$$T_c \approx \frac{0.423}{f_D}$$

**Example**

An AGV moving at 3 m/s: at 5.8 GHz $f_D = 3/0.0517 \approx 58$ Hz and $T_c \approx 7.3$ ms. At 2.45 GHz, $f_D \approx 24.5$ Hz and $T_c \approx 17$ ms. Higher frequency means faster fading, so a protocol that needs a stable channel estimate must adapt faster at 5.8 GHz.

- **Rayleigh fading** models many scattered paths with no dominant one (typical non-line-of-sight). **Rician fading** models a dominant LOS path plus scatter, characterized by the K-factor (ratio of LOS to scattered power).

#### Shadowing

Large obstacles (machines, stacks, vehicles) produce slow variations around the mean path loss. These are commonly modeled as log-normal with a standard deviation $\sigma$ of roughly 4 to 12 dB, depending on the environment. Shadowing explains why two positions at the same distance can differ by 10 dB or more.

#### Fade Margin and Reliability

For Rayleigh fading, the probability that instantaneous SNR drops below the threshold is:

$$P_{out} = 1 - e^{-1/F}$$

where $F = \bar{\gamma}/\gamma_{th}$ is the linear fade margin (mean SNR over threshold SNR). Inverting:

$$F = \frac{-1}{\ln(1 - P_{out})}$$

| Target Link Availability | Outage $P_{out}$ | Required Fade Margin (Rayleigh) |
| --- | --- | --- |
| 99% | $10^{-2}$ | about 20 dB |
| 99.9% | $10^{-3}$ | about 30 dB |
| 99.99% | $10^{-4}$ | about 40 dB |

Each extra "nine" of single-link reliability costs roughly 10 dB of margin, which is why industrial systems use **diversity** (multiple antennas, channels, paths, or retransmissions) instead of brute-force power.

### Path Loss

**Path loss** is the ratio of transmitted to received power, expressed in dB. It excludes antenna gains in the usual definition and covers distance-dependent spreading and obstruction.

#### Free-Space Path Loss (Friis)

In free space with transmit and receive antenna gains $G_t$ and $G_r$:

$$P_r = P_t\,G_t\,G_r \left(\frac{\lambda}{4\pi d}\right)^{2}$$

The free-space path loss (FSPL, isotropic antennas) is:

$$L_{fs} = \left(\frac{4\pi d f}{c}\right)^{2}$$

In dB, with $d$ in metres and $f$ in MHz:

$$L_{fs}\,[\text{dB}] = 20\log_{10}(d) + 20\log_{10}(f) - 27.55$$

(With $d$ in km and $f$ in MHz the constant is $+32.44$.)

Properties:

- Doubling the distance adds about 6 dB, and a tenfold increase adds 20 dB.
- Doubling the frequency also adds about 6 dB for fixed (isotropic) antenna gains.
- Free space is a lower bound. Real environments lose more.

**Example**

FSPL at 100 m:

| Frequency | FSPL at 100 m | FSPL at 1 m (reference) |
| --- | --- | --- |
| 433.92 MHz | 65.2 dB | 25.2 dB |
| 868 MHz | 71.2 dB | 31.2 dB |
| 915 MHz | 71.7 dB | 31.7 dB |
| 2450 MHz | 80.2 dB | 40.2 dB |
| 5800 MHz | 87.7 dB | 47.7 dB |
| 28 GHz | 101.4 dB | 61.4 dB |
| 60 GHz | 108.0 dB | 68.0 dB |

A 2.45 GHz link loses about 15 dB more than a 433 MHz link at the same distance with isotropic antennas. With directional antennas of the same physical size, the extra gain at higher frequency can offset much of this, which is how millimeter-wave links work.

#### Log-Distance Model

Real environments are modeled with a path-loss exponent $n$:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

where $d_0$ is a reference distance (often 1 m), $PL(d_0)$ is the loss at $d_0$ (FSPL is a common choice), and $X_\sigma$ is a zero-mean Gaussian random variable (in dB) with standard deviation $\sigma$ that represents shadowing.

| Environment | Typical $n$ (literature values) |
| --- | --- |
| Free space | 2 |
| Urban cellular | 2.7 to 3.5 |
| Shadowed urban cellular | 3 to 5 |
| Indoor, line of sight (corridors) | 1.6 to 1.8 |
| Indoor, obstructed | 4 to 6 |
| Obstructed in factories | 2 to 3 |

These values come from general propagation literature and are only starting points. Metal-rich or dense-clutter factories can differ substantially, and the same building varies by area. Fit $n$ and $\sigma$ from measurements at the site.

**Example**

At 2.45 GHz with $d_0 = 1$ m ($PL(d_0) = 40.2$ dB), $n = 3$, and $d = 50$ m:

$$PL(50) = 40.2 + 30\log_{10}(50) \approx 40.2 + 51.0 = 91.2\ \text{dB}$$

With $\sigma = 8$ dB, about 16% of locations at that distance will be worse than $91.2 + 8 = 99.2$ dB.

#### Two-Ray Ground Reflection (Outdoor)

Outdoors, a ground-reflected ray interferes with the direct ray. Beyond a breakpoint distance:

$$d_{bp} \approx \frac{4\,h_t\,h_r}{\lambda}$$

the loss grows as the fourth power of distance:

$$PL \approx 40\log_{10}(d) - 20\log_{10}(h_t\,h_r)$$

(with $d$ and heights in metres, for isotropic antennas). With $h_t = 3$ m, $h_r = 1.5$ m, and $f = 2.45$ GHz ($\lambda = 0.1224$ m), $d_{bp} \approx 147$ m. Raising antenna heights moves the breakpoint outward and reduces loss in the far region.

#### Standardized Empirical Models

| Model | Domain | Notes |
| --- | --- | --- |
| Okumura-Hata | Outdoor macro cells, roughly 150 to 1500 MHz, distances 1 to 20 km | $L = 69.55 + 26.16\log_{10}f - 13.82\log_{10}h_b - a(h_m) + (44.9 - 6.55\log_{10}h_b)\log_{10}d$, $f$ in MHz, $d$ in km |
| COST 231 extensions | Roughly 1.5 to 2 GHz outdoor | Extends Hata-type models upward |
| ITU-R indoor models | Indoor, with a distance coefficient and floor-penetration term | Coefficients depend on environment and frequency [Verify in the recommendation] |
| 3GPP TR 38.901 indoor factory (InF) | Industrial 5G studies | Sub-scenarios for sparse and dense clutter and for antenna height [Verify coefficients in the current release] |

Use a validated model only inside its stated range of frequency, distance, and antenna heights.

#### Obstruction and Penetration Loss

Approximate extra loss at around 2.4 GHz [typical ranges; measure on site]:

| Obstruction | Approximate Loss |
| --- | --- |
| Drywall or light partition | 3 to 5 dB |
| Glass | 2 to 4 dB |
| Brick wall | 6 to 10 dB |
| Reinforced concrete wall or floor | 10 to 20 dB or more |
| Metal door or metal-clad wall | 15 to 30 dB or total blockage |
| Human body | 3 to 5 dB |
| Machinery, tanks, steel racks | Often total blockage, with reflections giving alternate paths |

Penetration loss generally rises with frequency, so sub-GHz signals usually pass through walls better than 5 GHz signals.

#### Knife-Edge Diffraction

When an obstacle intrudes into the path, diffraction loss depends on the Fresnel-Kirchhoff parameter:

$$\nu = h\sqrt{\frac{2(d_1 + d_2)}{\lambda\,d_1\,d_2}}$$

where $h$ is the obstacle height above the line of sight (negative if below it), and $d_1$, $d_2$ are the distances from the obstacle to each end. An approximation for $\nu > -0.78$ is:

$$J(\nu) \approx 6.9 + 20\log_{10}\!\left(\sqrt{(\nu - 0.1)^2 + 1} + \nu - 0.1\right)\ \text{dB}$$

At grazing incidence ($\nu = 0$) the loss is about 6 dB, and it grows as the obstacle rises into the path.

#### Fresnel Zones

The $n$-th Fresnel zone radius at a point between the antennas is:

$$r_n = \sqrt{\frac{n\,\lambda\,d_1\,d_2}{d_1 + d_2}}$$

At the midpoint of a link of length $d$, the first zone radius is $r_1 = \tfrac{1}{2}\sqrt{\lambda d}$. As a design rule, keep at least about 60% of the first Fresnel zone free of obstructions for near-free-space performance.

**Example**

For a 1 km link:

| Frequency | $\lambda$ | $r_1$ at midpoint | 60% of $r_1$ |
| --- | --- | --- | --- |
| 2.45 GHz | 12.2 cm | 5.5 m | 3.3 m |
| 5.8 GHz | 5.17 cm | 3.6 m | 2.2 m |

Antennas must be mounted high enough that the whole 60% clearance zone clears the ground, buildings, and vehicles. A link that is visually "line of sight" can still suffer loss if the Fresnel zone is obstructed. For links of many kilometres, also account for earth curvature.

### Link Budget

```mermaid
flowchart LR
    TX["Transmit power in dBm"] --> EI["Add Tx antenna gain, subtract cable loss, giving EIRP"]
    EI --> PL["Subtract path loss, obstruction loss and fading"]
    PL --> RX["Add Rx antenna gain, subtract cable loss, giving received power"]
    RX --> CMP{"Received power versus receiver sensitivity"}
    CMP -->|"Above by the fade margin or more"| OK["Link meets reliability target"]
    CMP -->|"Below"| FIX["Raise gain, move antennas, reduce rate, add diversity"]
```

The received power is:

$$P_{rx} = P_{tx} + G_{tx} - L_{tx} - PL + G_{rx} - L_{rx}$$

The **fade margin** is the amount by which the mean received power exceeds the receiver sensitivity:

$$M = P_{rx} - S_{rx}$$

The **maximum allowable path loss** is:

$$PL_{max} = P_{tx} + G_{tx} - L_{tx} + G_{rx} - L_{rx} - S_{rx} - M_{req}$$

**Example**

A 2.45 GHz sensor link with 10 dBm transmit power, 2 dBi antennas at both ends, 0.5 dB cable loss at each end, -95 dBm receiver sensitivity, and a required 20 dB fade margin:

$$PL_{max} = 10 + 2 - 0.5 + 2 - 0.5 + 95 - 20 = 88\ \text{dB}$$

Using the log-distance model with $PL(1\,\text{m}) = 40.2$ dB:

| Path-Loss Exponent $n$ | Environment | Maximum Range |
| --- | --- | --- |
| 2 | Open space | about 245 m |
| 3 | Moderately cluttered | about 39 m |
| 4 | Heavily obstructed | about 16 m |

The same radio and power give a more than tenfold range difference depending on the environment, which is why datasheet range figures (measured in free space) must not be used for plant design.

**Example**

A sub-GHz long-range link at 868 MHz with 14 dBm transmit power, 2 dBi antennas, and an assumed receiver sensitivity of -137 dBm at a very low data rate (approximate figure for a robust spread-spectrum mode; check the radio datasheet) and a 20 dB margin gives $PL_{max} \approx 14 + 2 + 2 + 137 - 20 = 135$ dB. With $PL(1\,\text{m}) = 31.2$ dB and $n = 3$, the range is $10^{(135 - 31.2)/30} \approx 2.9$ km, and with $n = 4$ it is about 0.4 km. The price is a very low data rate and regional limits on duty cycle.

#### Receiver Metrics

| Metric | Meaning | Use |
| --- | --- | --- |
| RSSI | Received signal strength indication (often relative and vendor-specific) | Coverage mapping, with caution about calibration |
| Noise floor | Measured background noise plus interference | Detect interference and noise rise |
| SNR / SINR | Signal relative to noise or noise plus interference | Better predictor of throughput and errors than RSSI alone |
| PER / BER | Packet or bit error rate | Direct measure of link quality |
| LQI | Link quality indicator in some 802.15.4 radios | Rough quality estimate |

Industrial Wi-Fi guidance commonly targets RSSI around -65 to -70 dBm and SNR of 25 dB or more in critical areas, with overlapping coverage for roaming [Inference; follow the vendor design guide for the specific application].

### Industrial Environment Effects

- **Metal and reflections:** metal-clad buildings, machines, and racks reflect strongly, which creates rich multipath with deep fades and long delay spreads. Metal also detunes antennas mounted close to it.
- **Dynamic environments:** cranes, forklifts, AGVs, people, and stacked inventory change the channel throughout the day. A survey at 3 a.m. with an empty hall can mislead.
- **Electrical noise:** variable frequency drives, welders, switching power supplies, and arc equipment can raise the noise floor. ISM equipment such as microwave heaters can disturb the 2.4 GHz band.
- **Co-located radios:** multiple radios on the same machine or mast in adjacent channels cause blocking and desensitization even when their frequencies differ.
- **Antenna placement:** mount above clutter where possible, keep antennas away from metal surfaces, align polarization, and avoid long lossy coax runs (cable loss rises with frequency).
- **Enclosures:** metal enclosures and some IP-rated housings attenuate or block RF, so use external antennas.
- **Hazardous areas:** zones with explosive atmospheres limit radiated power and equipment type, so follow the applicable hazardous-area standards and certification for the zone [Verify for the site].

#### Choosing a Band

```mermaid
flowchart TD
    A["Define requirements"] --> B{"Range per link"}
    B -->|"Kilometres"| C["Sub-GHz IoT or licensed cellular"]
    B -->|"Tens to hundreds of metres"| D{"Data rate needed"}
    D -->|"Low, up to about 250 kb/s"| E["Sub-GHz or 2.4 GHz low-power mesh"]
    D -->|"Medium to high"| F{"Latency and reliability needs"}
    F -->|"Strict, controlled spectrum"| G["Licensed or local-licence private 5G"]
    F -->|"Moderate, best effort"| H["Wi-Fi in 5 or 6 GHz, 2.4 GHz where legacy requires"]
    C --> I["Check regional rules, duty cycle, and power limits"]
    E --> I
    G --> I
    H --> I
    I --> J["Link budget, site survey, interference and coexistence check"]
```

| Trade-off | Lower Frequency (sub-GHz) | Higher Frequency (5 GHz and up) |
| --- | --- | --- |
| Range at the same power | Longer | Shorter |
| Penetration and diffraction | Better | Worse |
| Available bandwidth and data rate | Narrower, lower rate | Wider, higher rate |
| Antenna size | Larger | Smaller (enables arrays and beamforming) |
| Interference environment | Often less crowded, but regionally fragmented | Often crowded (2.4 GHz) or cleaner but with DFS and region rules |
| Regulation | Duty-cycle and power limits common | Power limits, DFS, indoor/outdoor rules |

### Mitigation Techniques

| Technique | How It Helps |
| --- | --- |
| Antenna diversity (space, polarization) | Different antennas fade independently, which improves reliability |
| MIMO and beamforming | Spatial multiplexing for capacity, array gain for range |
| Frequency diversity and hopping | Avoids narrowband fades and interference. Channel blacklisting removes bad channels |
| Spread spectrum | Processing gain $G_p = 10\log_{10}(B_{spread}/R_b)$ improves sensitivity and interference tolerance |
| Time diversity and retransmissions | Retries at later times face a different channel state |
| OFDM with cyclic prefix | Handles frequency-selective fading when the cyclic prefix exceeds the delay spread |
| Mesh and multi-hop | Shorter hops mean lower path loss per hop and path redundancy |
| Redundant access points or radios | No single point of coverage failure |
| Directional antennas | Concentrate energy and reject interference from other directions |
| Power control and rate adaptation | Spend margin where needed and keep links robust |
| Site survey and re-survey | Reveal actual coverage, noise, and dynamic changes |

### Site Survey and Validation

| Step | Method | Output |
| --- | --- | --- |
| Requirements | Devices, mobility, data rate, latency, reliability, hazardous areas | Design targets |
| Predictive model | Ray tracing or empirical models using the floor plan and materials | Initial access point or gateway placement |
| Spectrum survey | Spectrum analyzer over time and during production | Noise floor, interferers, channel occupancy |
| Passive and active survey | Measure RSSI, SNR, PER, throughput at representative positions and heights | Coverage and quality maps |
| Pilot and soak test | Run real devices through full shifts and equipment states | Reliability and latency statistics |
| Acceptance | Compare against the link budget margins and application targets | Sign-off and documented baseline |
| Re-survey | After layout changes, new machines, or new radios | Updated design |

### Calculation Toolkit (Python)

```python
import math

C = 299_792_458.0

def wavelength_m(f_hz):
    return C / f_hz

def fspl_db(d_m, f_mhz):
    """Free-space path loss, distance in metres, frequency in MHz."""
    return 20 * math.log10(d_m) + 20 * math.log10(f_mhz) - 27.55

def log_distance_pl_db(d_m, f_mhz, n, d0=1.0, shadow_db=0.0):
    return fspl_db(d0, f_mhz) + 10 * n * math.log10(d_m / d0) + shadow_db

def max_range_m(allowed_pl_db, f_mhz, n, d0=1.0):
    pl0 = fspl_db(d0, f_mhz)
    return d0 * 10 ** ((allowed_pl_db - pl0) / (10 * n))

def thermal_noise_dbm(bw_hz, nf_db=6.0):
    return -174.0 + 10 * math.log10(bw_hz) + nf_db

def fresnel_r1_m(d_total_m, f_hz, d1_m=None):
    lam = wavelength_m(f_hz)
    d1 = d_total_m / 2 if d1_m is None else d1_m
    d2 = d_total_m - d1
    return math.sqrt(lam * d1 * d2 / d_total_m)

def rayleigh_fade_margin_db(p_out):
    """Fade margin for a target outage probability under Rayleigh fading."""
    return 10 * math.log10(-1.0 / math.log(1.0 - p_out))

# Free-space loss at 100 m
for f in (433.92, 868, 915, 2450, 5800, 28000, 60000):
    print(f"{f:>9} MHz  {fspl_db(100, f):6.1f} dB")

# Link budget: 10 dBm Tx, 2 dBi antennas, 0.5 dB cable loss each end,
# -95 dBm sensitivity, 20 dB fade margin
allowed_pl = 10 + 2 + 2 - 2 * 0.5 - (-95) - 20
print("Allowed path loss:", allowed_pl, "dB")
for n in (2, 3, 4):
    print(f"n={n}: {max_range_m(allowed_pl, 2450, n):.0f} m")

# First Fresnel zone radius for a 1 km link
for f_ghz in (2.45, 5.8):
    print(f"r1 at {f_ghz} GHz: {fresnel_r1_m(1000, f_ghz * 1e9):.1f} m")

# Rayleigh fade margins
for p in (1e-2, 1e-3, 1e-4):
    print(f"P_out={p}: {rayleigh_fade_margin_db(p):.1f} dB")

# Noise floor for a 20 MHz channel and a 125 kHz channel
print(round(thermal_noise_dbm(20e6), 1), round(thermal_noise_dbm(125e3), 1))

# 802.15.4 channels clear of Wi-Fi channels 1, 6, 11 (about +/- 11 MHz each)
wifi = {ch: 2412 + 5 * (ch - 1) for ch in range(1, 14)}
busy = [(wifi[c] - 11, wifi[c] + 11) for c in (1, 6, 11)]
zb = {k: 2405 + 5 * (k - 11) for k in range(11, 27)}
free = [k for k, f in zb.items() if all(not (lo <= f <= hi) for lo, hi in busy)]
print("Free 802.15.4 channels:", free)
```

**Output**

```text
    433.92 MHz    65.2 dB
       868 MHz    71.2 dB
       915 MHz    71.7 dB
      2450 MHz    80.2 dB
      5800 MHz    87.7 dB
     28000 MHz   101.4 dB
     60000 MHz   108.0 dB
Allowed path loss: 88.0 dB
n=2: 245 m
n=3: 39 m
n=4: 16 m
r1 at 2.45 GHz: 5.5 m
r1 at 5.8 GHz: 3.6 m
P_out=0.01: 20.0 dB
P_out=0.001: 30.0 dB
P_out=0.0001: 40.0 dB
-95.0 -117.0
Free 802.15.4 channels: [15, 20, 25, 26]
```

### Regulatory Considerations

Regulation constrains frequency, power, and channel access, and it differs between regions and between countries within a region.

| Topic | What to Check |
| --- | --- |
| Transmit power and EIRP | Maximum conducted power, antenna gain rules, and EIRP limits per band |
| Duty cycle and channel access | Duty-cycle caps or listen-before-talk requirements in sub-GHz bands, frequency-hopping rules |
| Dynamic frequency selection and indoor/outdoor limits | 5 GHz and 6 GHz rules |
| Certification | Regional radio equipment rules (for example, FCC Part 15 in the United States, ETSI harmonized standards in Europe such as EN 300 220 for sub-GHz short-range devices, EN 300 328 for 2.4 GHz wideband systems, and EN 301 893 for 5 GHz) and the national equivalent for the deployment country |
| Licensing | License terms for private cellular or licensed links |
| RF exposure | Safety limits for human exposure near high-power antennas |
| Hazardous areas | Equipment certification and radiated-power limits for explosive atmospheres |

Always use the national regulator's current rules, and prefer modules and radios that carry certification for the target region.

### Common Pitfalls

- **Using datasheet range as a design number.** Datasheet range assumes free space, line of sight, and ideal antennas.
- **Mixing dB and linear units,** or adding dBm values.
- **Forgetting cable, connector, and enclosure losses,** and antenna detuning near metal.
- **Skipping fade margin.** Mean received power equal to sensitivity gives roughly 50% packet loss under fading, not a working link.
- **Relying on RSSI alone.** A strong signal with high noise or interference still fails, so check SNR and error rates.
- **Surveying a static, empty plant.** Machinery, vehicles, and people change the channel.
- **Ignoring non-Wi-Fi interference** on 2.4 GHz, including Bluetooth, microwave equipment, and industrial ISM sources.
- **Assuming regions share rules.** A 433 MHz or 915 MHz device may be illegal elsewhere, and 6 GHz availability varies.
- **Using DFS channels for time-critical traffic** without understanding the interruption when radar is detected.
- **Assuming reciprocity means symmetry.** The path loss is reciprocal, but transmit power, antenna gain, and local interference at each end are not.
- **Over-trusting a single propagation model** outside its validated frequency, distance, and height range.

### Verification Notes

Confirm these before using them in a design or specification:

- ISM band edges and footnotes come from the ITU Radio Regulations Article 5. The session sources used for this material are secondary summaries of that text, so check the current Radio Regulations and the national frequency table.
- The 3GPP frequency ranges (FR1 410 to 7125 MHz, FR2-1 24.25 to 52.6 GHz, FR2-2 52.6 to 71 GHz) are taken from 3GPP technical specifications, and the band lists inside them change by release.
- Sub-GHz, 5 GHz, and 6 GHz regional rules, duty-cycle limits, DFS behavior, local-license private 5G bands, and power limits are region-specific and change over time.
- Path-loss exponents, obstruction losses, delay spreads, coherence figures, and range ranges for specific technologies are typical literature or engineering values, not guarantees. Site measurements take precedence.
- Receiver sensitivity values (for example, -95 dBm and -137 dBm) are illustrative and must come from the radio's datasheet at the chosen data rate.
- Empirical models (Hata, ITU indoor, 3GPP InF) have validity ranges and coefficients that should be checked in the source documents.

**Key Points**

- Wavelength determines antenna size, diffraction, penetration, and how fast loss grows, so band choice is a trade-off between range, penetration, bandwidth, and regulation.
- ISM and other unlicensed bands are shared, and ISM equipment can interfere with communications. Licensed and local-licensed spectrum offers more control.
- Free-space loss is a lower bound. Use a log-distance model with a site-fitted exponent and shadowing, and verify with measurements.
- Multipath, Doppler, and shadowing make links fade, so the link budget needs a fade margin tied to the reliability target, and diversity is usually cheaper than margin.
- The noise floor and required SNR set receiver sensitivity, and higher data rates cost sensitivity at roughly 3 dB per doubling.
- Industrial sites need dynamic, site-specific validation, because metal, motion, and electrical noise dominate propagation behavior.

**Conclusion**

Reliable industrial wireless starts with a disciplined link budget grounded in the right band, a realistic propagation model, and a margin sized to the reliability requirement. Regional regulation and the physical environment then decide what is feasible, and surveys over real operating conditions confirm it.

**Related Topics**

- Antenna theory, patterns, and installation practice for industrial environments
- Modulation, coding, and receiver sensitivity (OFDM, DSSS, chirp spread spectrum)
- Wi-Fi design for industrial roaming and low-latency traffic
- IEEE 802.15.4, WirelessHART, and ISA100.11a mesh networking
- LoRaWAN and low-power wide-area network planning
- Private 5G network design and spectrum options for factories
- RF interference, coexistence, and spectrum management
- Site surveys, predictive modeling, and ray tracing
- Wireless localization (UWB, BLE, RTLS) and ranging error sources
- Hazardous-area wireless certification and RF safety