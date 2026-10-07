## Wireless Antenna Selection and Installation


### Overview

Antennas convert guided electrical signals into radiated electromagnetic waves and back. In Industrial Networks & Communication Protocols, the antenna and its installation frequently determine whether a wireless link is reliable, because the radio's transmit power and receiver sensitivity are only useful if the antenna system delivers energy where it is needed. Industrial sites add difficulty: metal structures, moving machinery, high electrical noise, extreme temperatures, vibration, washdown, and explosive atmospheres.

**Key Points**

- Antenna choice is driven by coverage geometry (omnidirectional vs. directional), frequency band, gain, polarization, and environmental rating.
- Higher gain narrows the radiation pattern; it does not create energy, it redistributes it.
- Cable loss, connector quality, and lightning protection often matter as much as the antenna itself.
- Regulatory limits (EIRP, antenna gain limits, certified antenna lists) constrain which antennas may legally be used with a given radio. Rules vary by jurisdiction.
- A site survey with measured RSSI/SNR is more reliable than predictions alone.

---

### Fundamental Antenna Parameters

| Parameter | Definition | Practical Meaning |
| --- | --- | --- |
| Frequency / bandwidth | Range over which the antenna meets its specs | Must cover the radio's band (for example, 2.4 GHz, 5 GHz, 900 MHz, 450 MHz, cellular bands) |
| Gain (dBi) | Power in the peak direction relative to an isotropic radiator | Higher gain means longer reach in one direction, narrower coverage |
| Radiation pattern | 3D distribution of radiated power | Determines where signal is strong or has nulls |
| Beamwidth (HPBW) | Angle between half-power (-3 dB) points | Narrow beamwidth needs precise aiming |
| Polarization | Orientation of the E-field (vertical, horizontal, circular, slant) | Mismatch between transmit and receive antennas causes loss |
| VSWR / return loss | Impedance match to the feedline | VSWR below about 1.5:1 is a common target |
| Impedance | Normally 50 ohm in RF systems | Mismatch reflects power |
| Front-to-back ratio | Forward gain relative to rear gain | Helps reject interference from behind |
| Efficiency | Radiated power / input power | Compact or poorly mounted antennas are less efficient |
| Power handling | Maximum input power | Rarely limiting at ISM-band powers |

#### Gain and the dB Scale

Gain in dBi is relative to an isotropic radiator, while dBd is relative to a half-wave dipole:

$$G_{dBi} = G_{dBd} + 2.15$$

Power ratio and decibel conversion:

$$G_{dB} = 10\log_{10}\left(\frac{P_{out}}{P_{in}}\right)$$

Approximate relationship between directivity and beamwidth (for a pencil-beam antenna, $\theta_E$ and $\theta_H$ in degrees):

$$D \approx \frac{41253}{\theta_E \theta_H}$$

[Inference: this is an idealized approximation; real antennas with side lobes and losses deliver less gain.]

---

### Antenna Types and Selection

#### Omnidirectional Antennas

Radiate roughly uniformly in the horizontal plane, with a donut-shaped 3D pattern. Higher gain flattens the donut, concentrating energy toward the horizon and reducing coverage directly above and below the antenna.

- **Rubber duck / dipole (2 to 5 dBi):** Compact, wide vertical beamwidth, suitable for in-cabinet or small-area coverage.
- **Collinear / fiberglass (6 to 12 dBi):** Narrow vertical beam, good for flat open areas such as yards and tank farms.
- **Ceiling-mount omni:** Low-profile, for indoor and warehouse coverage.

**Use when:** Clients are distributed in all directions around the access point or gateway.

#### Directional Antennas

| Type | Typical Gain | Beamwidth | Typical Use |
| --- | --- | --- | --- |
| Yagi | 8 to 18 dBi | 20 to 60 degrees | Point-to-point links, remote sites |
| Patch / panel | 6 to 20 dBi | 30 to 90 degrees | Sector coverage, wall mounting, tunnels |
| Sector | 12 to 17 dBi | 60 to 120 degrees (horizontal) | Cellular-style area coverage |
| Parabolic dish / grid | 18 to 34 dBi | 4 to 15 degrees | Long-range backhaul |
| Log-periodic | 5 to 11 dBi | Wide | Broadband or multi-band use |

**Use when:** The target is in a known direction, interference must be rejected, or range must be extended.

#### Specialty Antennas

- **Leaky feeder (radiating coax):** Provides uniform coverage along tunnels, mines, and conveyor corridors.
- **Distributed antenna systems (DAS):** Multiple remote antennas fed from a central source for large or complex structures.
- **MIMO antennas:** Multiple elements for 802.11n/ac/ax and LTE/5G, using spatial multiplexing. Requires correct element spacing and consistent cable lengths.
- **Mobile / vehicle antennas:** Low-profile, vibration-resistant designs for AGVs, cranes, and forklifts.
- **Diversity antennas:** Two antennas mitigate multipath fading by selecting or combining the better signal.
- **Hazardous-area antennas:** Certified for ATEX/IECEx or Class I Division 1/2 locations, depending on the zone.

---

### Selection Workflow

```mermaid
flowchart TD
    A[Define coverage requirement] --> B{Link type?}
    B -->|Point-to-point| C[Directional: Yagi / dish / panel]
    B -->|Point-to-multipoint| D{Client distribution?}
    D -->|All directions| E[Omnidirectional]
    D -->|One side / sector| F[Sector or panel]
    D -->|Linear corridor| G[Leaky feeder or directional]
    B -->|Mobile asset| H[Vehicle antenna with diversity]
    C --> I[Check regulatory EIRP limit]
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J[Compute link budget and fade margin]
    J --> K{Margin sufficient?}
    K -->|No| L[Raise gain, reduce cable loss, relocate, add node]
    L --> J
    K -->|Yes| M[Check environmental and hazardous-area ratings]
    M --> N[Install, aim, verify with survey]
```

Selection criteria summary:

1. **Frequency band and radio compatibility:** Match the antenna to the radio's band and connector type.
2. **Coverage geometry:** Omni for surrounding area, directional for a known target or interference rejection.
3. **Gain vs. beamwidth:** Choose the lowest gain that closes the link with margin, since higher gain increases aiming difficulty and may violate EIRP limits.
4. **Polarization:** Match on both ends; use dual-polarized antennas for MIMO.
5. **Environment:** Ingress protection (IP65/IP67), UV resistance, temperature range, corrosion resistance, ice and wind loading.
6. **Mechanical:** Mounting hardware, weight, wind-load rating, vibration tolerance.
7. **Certification:** Regulatory approval with the specific radio, and hazardous-area approvals if required.

---

### Link Budget Fundamentals

A link budget accounts for all gains and losses from transmitter to receiver:

$$P_{rx} = P_{tx} + G_{tx} - L_{tx,cable} - L_{path} + G_{rx} - L_{rx,cable}$$

Free-space path loss, with $d$ in km and $f$ in MHz:

$$FSPL(dB) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

Fade margin is the difference between received power and receiver sensitivity:

$$FM = P_{rx} - S_{rx}$$

Effective Isotropic Radiated Power, the quantity regulators typically limit:

$$EIRP = P_{tx} - L_{cable} + G_{ant}$$

**Example: 5 GHz point-to-point link**

| Parameter | Value |
| --- | --- |
| Transmit power | 20 dBm |
| Cable + connector loss (each end) | 1.5 dB |
| Antenna gain (each end) | 23 dBi |
| Distance | 2 km |
| Frequency | 5800 MHz |
| Receiver sensitivity (at chosen data rate) | -80 dBm |

FSPL:

$$FSPL = 20\log_{10}(2) + 20\log_{10}(5800) + 32.44 \approx 6.02 + 75.27 + 32.44 = 113.7\ dB$$

Received power:

$$P_{rx} = 20 + 23 - 1.5 - 113.7 + 23 - 1.5 = -50.7\ dBm$$

Fade margin:

$$FM = -50.7 - (-80) = 29.3\ dB$$

This margin is comfortable for a clear line-of-sight link [Inference: a 20 to 30 dB margin is a commonly used planning target, but required margin depends on weather, multipath, interference, and availability goals]. EIRP for this configuration is 20 - 1.5 + 23 = 41.5 dBm, which may exceed limits in some jurisdictions and bands, so confirm local regulations.

#### Line of Sight and the Fresnel Zone

Reliable long links need an unobstructed first Fresnel zone, with at least 60% clearance commonly targeted. The radius of the first Fresnel zone at a point along the path:

$$r_1 = 17.32\sqrt{\frac{d_1 d_2}{f\,D}}$$

where $r_1$ is in meters, $d_1$ and $d_2$ are distances in km to each end, $D = d_1 + d_2$ is the total distance in km, and $f$ is in GHz. Earth curvature must also be accounted for on links beyond a few kilometers.

---

### Cabling, Connectors, and Passive Components

#### Coaxial Cable Loss

Loss scales with length and frequency. Representative values (approximate; verify against manufacturer datasheets):

| Cable | Approx. Loss at 2.4 GHz (dB/100 m) | Approx. Loss at 5.8 GHz (dB/100 m) | Use |
| --- | --- | --- | --- |
| RG-58 | 60 to 80 | 110 to 140 | Very short jumpers only |
| LMR-240 | ~30 | ~50 | Short to medium runs |
| LMR-400 | ~22 | ~36 | Standard feeder |
| LMR-600 | ~14 | ~24 | Long runs |
| 1/2 inch hardline | ~11 | ~19 | Long runs, towers |

Total feedline loss:

$$L_{cable} = \alpha \cdot \ell + n_{conn} \cdot L_{conn}$$

where $\alpha$ is attenuation per unit length, $\ell$ is cable length, and $L_{conn}$ is loss per connector (commonly 0.1 to 0.5 dB).

**Guidance:** Keep cable runs as short as possible. At 5 GHz, a 30 m run of LMR-400 loses over 10 dB, which can negate the benefit of a high-gain antenna. When the radio can be placed near the antenna (for example, an outdoor-rated AP or radio at the mast), use Ethernet/PoE for the long run instead of RF coax.

#### Connectors

| Connector | Notes |
| --- | --- |
| N-type | Weather-resistant, standard for outdoor industrial use, low loss |
| SMA / RP-SMA | Small, common on radios; RP (reverse polarity) variants are not interchangeable with standard SMA |
| TNC | Threaded, vibration resistant |
| RP-TNC | Common on Wi-Fi equipment |
| 7/16 DIN | Low passive intermodulation, high power, used in cellular infrastructure |
| 4.3-10 | Newer low-PIM cellular connector |

**Practices:**

- Minimize the number of connector transitions and adapters.
- Weatherproof outdoor connections with self-amalgamating tape plus UV-resistant outer tape, or purpose-made boots.
- Torque connectors to specification; do not overtighten.
- Use a drip loop so water does not run down the cable into the connector.

#### Passive and Active Components

- **Lightning/surge arrestors:** Gas-discharge-tube-based coaxial protectors installed at the building entry point and bonded to ground.
- **Attenuators:** Reduce power to meet EIRP limits or protect receivers.
- **Splitters/combiners and diplexers:** Share an antenna or feeder; introduce insertion loss.
- **Bandpass filters:** Reject out-of-band interference from nearby transmitters.
- **Low-noise amplifiers (LNA) and bi-directional amplifiers (BDA):** Use cautiously. Amplifiers can raise noise and may violate regulatory limits.

---

### Installation Practices

#### Placement and Mounting

- **Height:** Raise antennas to clear obstacles and improve line of sight, balanced against wind load and lightning exposure.
- **Clearance from metal:** Keep antennas away from nearby metal surfaces, pipes, and cable trays. Reflections, detuning, and pattern distortion occur at close range. Ground-plane-dependent antennas (for example, quarter-wave whips) need a proper ground plane, and mounting position relative to that plane affects the pattern.
- **Separation between antennas:** Co-located radios in the same or adjacent bands need vertical or horizontal separation or filtering to avoid desensitization. Required spacing depends on frequencies, powers, and filter selectivity [Inference: rule-of-thumb values vary by vendor guidance].
- **Mast and pole mounting:** Use rated brackets with stainless or galvanized hardware; allow for wind loading and ice accumulation.
- **Orientation of omni antennas:** Mount vertically (for vertical polarization) and plumb; tilt degrades coverage on the horizon.
- **Orientation of directional antennas:** Align polarization on both ends of a link (both vertical or both horizontal).

#### Aiming and Alignment

1. Estimate the bearing and elevation from site coordinates and map or GIS data.
2. Perform coarse alignment visually or with a compass and inclinometer.
3. Fine-tune using RSSI or signal quality readouts from the radio, adjusting azimuth and elevation in small steps and locking when the maximum is reached.
4. Verify throughput and error statistics at the target data rate, not just RSSI.
5. Torque all mounting hardware and recheck alignment after tightening.

#### MIMO and Diversity Installation

- Keep cable lengths and types matched across chains so that phase and amplitude stay balanced.
- Maintain antenna spacing (commonly at least a half to one wavelength) to reduce correlation. Wavelength:

$$\lambda = \frac{c}{f}$$

At 2.4 GHz, $\lambda \approx 12.5\ cm$; at 5 GHz, $\lambda \approx 6\ cm$.

- Label chains consistently so that replacement does not swap ports.

#### Environmental Protection

- Select IP-rated and UV-stable enclosures and radomes for outdoor installs.
- In corrosive environments (chemical plants, coastal), use stainless or coated hardware and sealed connectors.
- In vibration-prone locations, use locking connectors, strain relief, and flexible jumpers.
- In hazardous areas, use certified antennas, barriers, and installation practices per the applicable area classification and local code.

---

### Grounding and Lightning Protection

Outdoor antennas are exposed to direct strikes and induced surges. Protection is based on a combination of air terminals, bonding, grounding, and surge suppression, following standards such as IEC 62305 and local electrical codes.

```mermaid
flowchart LR
    ANT[Antenna] --> JMP1[Short Jumper]
    JMP1 --> FEED[Feeder Cable]
    FEED --> SPD[Coax Surge Protector at Entry Point]
    SPD --> JMP2[Short Jumper]
    JMP2 --> RADIO[Radio / Access Point]
    MAST[Mast / Tower] --> GND[Grounding Electrode / Bonding Bar]
    SPD --> GND
    FEED -. Cable shield bonded at top and bottom .-> GND
    RADIO --> PE[Equipment Protective Earth]
    PE --> GND
```

Key practices:

- Bond the mast and cable shield to the ground system at the top, at the entry point, and at intervals on long vertical runs.
- Install coaxial surge protectors at the building entry with a low-impedance connection to the common ground bar.
- Install PoE/Ethernet surge protectors on data lines when radios are mast-mounted.
- Keep grounding conductors short and straight, avoiding sharp bends.
- Ensure ground potential equalization among all connected equipment to avoid ground loops.
- Use a lightning protection system design that follows the site's risk assessment; consult qualified professionals for towers and structures.

Protection reduces but does not eliminate damage risk. Behavior during surges depends on protector ratings, grounding quality, and strike characteristics.

---

### Regulatory and Safety Considerations

- **EIRP and power limits** vary by region and band (for example, FCC Part 15 in the United States, ETSI EN 300 328 and EN 301 893 in Europe). Point-to-point links in some bands are allowed higher antenna gain than point-to-multipoint. Verify current rules for the deployment country.
- **Certified antenna lists:** Some radios are authorized only with specific antennas or antenna types; substituting an uncertified antenna may violate the equipment authorization.
- **DFS and TPC** apply in certain 5 GHz channels to protect radar.
- **RF exposure:** Maintain safe distances from high-gain antennas according to applicable limits (for example, ICNIRP guidelines or FCC MPE limits). Safe distance increases with EIRP.
- **Work-at-height and electrical safety:** Tower and mast climbing require trained personnel, fall protection, and de-energized RF during close work.
- **Hazardous locations:** Follow area classification (ATEX/IECEx zones, NEC classes/divisions) for certified equipment and wiring methods.

Approximate far-field power density at distance $R$ from an antenna:

$$S = \frac{EIRP}{4\pi R^2}$$

with $EIRP$ in watts and $R$ in meters giving $S$ in W/m². Compare against the applicable limit to find a minimum safe distance.

---

### Verification and Troubleshooting

#### Commissioning Checks

| Check | Method | Target |
| --- | --- | --- |
| VSWR / return loss | Antenna analyzer or vector network analyzer (VNA) at the antenna port | Typically VSWR below 1.5:1 across the band |
| Cable fault location | Distance-to-fault (DTF) measurement | No unexpected reflections or water ingress |
| Signal level and SNR | Radio diagnostics, spectrum analyzer | Meets the margin required for the chosen data rate |
| Throughput and packet loss | Traffic generator, iperf-style tests | Meets application requirements |
| Spectrum survey | Spectrum analyzer | No persistent interferers on the chosen channel |
| Coverage mapping | Walk-test with survey tool | Required minimum RSSI and SNR at all points |

#### Common Problems

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| High VSWR | Damaged antenna, bad connector, wrong antenna band, water in cable | Inspect and test with VNA/DTF; replace components |
| Low RSSI on a short link | Misalignment, polarization mismatch, excessive cable loss | Re-aim, verify polarization, shorten run |
| Intermittent link | Loose connector, corrosion, vibration, multipath fading | Reseat and reseal connectors, add diversity |
| Good RSSI but poor throughput | Interference, co-channel noise, low SNR | Spectrum scan, change channel, add filters, use directional antennas |
| Coverage holes | Obstruction, nulls above/below high-gain omni, shadowing | Add nodes, change antenna type or tilt |
| Radio desensitization | Co-located transmitters, insufficient separation | Add filters, increase isolation, retune channels |
| Equipment damage after storms | Poor grounding or missing surge protection | Audit bonding and protector placement |

---

### Example: Specifying Antennas for a Warehouse and Yard Deployment

**Scenario:** A logistics facility with an indoor racking area (Wi-Fi for handheld scanners and AGVs) and an outdoor yard with a remote gate 800 m away.

1. **Indoor racking aisles:** Ceiling-mounted omnidirectional antennas with moderate gain (3 to 6 dBi) and a wide vertical pattern, or directional panel antennas aimed down aisles, because racking and metal inventory cause heavy multipath. Cell sizes are kept small with lower transmit power for channel reuse.
2. **Yard coverage:** Roof-mounted sector or high-gain omni antennas (8 to 10 dBi) with downtilt as needed. Placement considers shadowing from containers.
3. **Remote gate link:** A 5 GHz point-to-point link using 20 dBi panel or dish antennas, verified with a link budget, Fresnel clearance, and EIRP compliance check.
4. **AGVs:** Vehicle-mounted low-profile antennas with diversity, vibration-rated connectors, and short jumpers to the onboard radio.
5. **Protection and monitoring:** Surge protection at each outdoor entry point, bonded masts, and periodic VSWR checks as part of preventive maintenance.
6. **Acceptance:** Walk-test coverage maps, throughput verification, and roaming tests for moving assets.

---

### Common Pitfalls

- Selecting maximum gain by default, which narrows beams, creates coverage nulls, and risks regulatory violations.
- Ignoring cable loss, especially at 5 GHz and above.
- Mixing polarizations between link ends.
- Mounting antennas against or behind metal structures.
- Using non-weatherproofed connectors outdoors.
- Omitting surge protection or using poor grounding.
- Skipping post-installation measurements such as VSWR and spectrum scans.
- Assuming indoor propagation models apply to metallic industrial environments without a site survey.
- Replacing antennas with uncertified alternatives that change the radio's compliance.

---

### Best-Practice Checklist

- Define coverage, capacity, and availability requirements before choosing hardware.
- Match antenna band, connector, polarization, and impedance to the radio.
- Use the minimum gain and transmit power that deliver the required margin.
- Compute link budget, fade margin, and EIRP against local regulations.
- Minimize feedline length; prefer remote radios with PoE for long distances.
- Use quality connectors, weatherproofing, and strain relief.
- Install lightning protection, bonding, and surge arrestors.
- Verify installation with VNA/antenna analyzer, spectrum analysis, and throughput tests.
- Document antenna types, positions, azimuths, tilts, and cable lengths for maintenance.
- Schedule periodic inspections for corrosion, loosened hardware, and alignment drift.

**Conclusion**

Antenna selection and installation turn a radio specification into real-world coverage. Matching antenna pattern, gain, and polarization to the geometry of the plant, controlling feedline losses, respecting regulatory limits, and protecting the installation against weather and lightning produce links that remain stable over years of service. Measured verification, rather than assumption, closes the loop between design and performance.

**Related Topics**

- Site surveys and RF propagation modeling for industrial environments
- Link budgeting and fade margin planning for point-to-point and mesh networks
- Wi-Fi channel planning, roaming, and coexistence in 2.4 GHz and 5 GHz
- Leaky feeder and DAS design for tunnels and large structures
- Hazardous-area (ATEX/IECEx, Class/Division) wireless equipment
- Lightning protection and grounding standards (IEC 62305)
- Spectrum analysis and interference hunting
- MIMO, beamforming, and 5G private network antenna systems
- RF exposure assessment and compliance
- Preventive maintenance of wireless infrastructure