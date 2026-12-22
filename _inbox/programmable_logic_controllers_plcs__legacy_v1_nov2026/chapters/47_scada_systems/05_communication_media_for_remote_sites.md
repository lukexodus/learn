## Communication Media for Remote Sites


### Overview

A SCADA (Supervisory Control and Data Acquisition) system links a central master station to geographically distributed field devices. These are typically RTUs (Remote Terminal Units) or PLCs (Programmable Logic Controllers) at pump stations, wells, substations, pipelines, tank farms, or wind and solar sites. The **communication medium** is the physical or radio path that carries SCADA protocol traffic between the master and each remote site.

The medium sets the achievable bandwidth, latency, availability, operating cost, power demand, and security exposure of the whole system. It also constrains which protocols, polling schemes, and PLC/RTU configurations are practical.

**Key Points**

- No single medium fits every site. Real SCADA networks are usually hybrids, such as fiber for the backbone, licensed radio for field clusters, cellular for isolated sites, and satellite as a last resort or backup.
- Remote-site data volumes are typically small (tens of bytes per poll), so bandwidth is often less important than latency, availability, power draw, and recurring cost.
- Physical-layer decisions drive protocol decisions. Slow or high-latency links favor report-by-exception and event buffering, while fast, reliable links tolerate cyclic polling.
- Figures in this reference are representative. Actual performance depends on equipment, terrain, regulation, carrier policy, and firmware, and may vary.
- Regulatory rules (spectrum licensing, power limits, duty cycles) differ by country and change over time. Confirm the current rules with the local regulator before design.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 410" width="900" height="410" role="img" aria-label="Communication media paths between a SCADA master station and remote sites">
<rect x="0" y="0" width="900" height="410" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Remote Site Communication Paths (svg_diagram)</text>
<rect x="20" y="50" width="150" height="330" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="95" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCADA Master</text>
<text x="95" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Station</text>
<text x="95" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Front-end processor</text>
<text x="95" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Firewall / VPN</text>
<rect x="260" y="50" width="350" height="60" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="435" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fiber / Leased Line / Carrier Ethernet</text>
<text x="435" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">High capacity, low latency, wired</text>
<rect x="260" y="140" width="350" height="60" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="435" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Licensed or ISM Radio, with Repeaters</text>
<text x="435" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Private network, line of sight, kbps to Mbps</text>
<rect x="260" y="230" width="350" height="60" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="435" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cellular: LTE, LTE-M, NB-IoT, 5G</text>
<text x="435" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Carrier network, private APN and VPN</text>
<rect x="260" y="320" width="350" height="60" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="435" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Satellite: GEO, LEO, L-band</text>
<text x="435" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Needs sky view, higher latency on GEO</text>
<rect x="700" y="50" width="180" height="60" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="790" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Substation RTU</text>
<text x="790" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote site</text>
<rect x="700" y="140" width="180" height="60" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="790" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Well Site RTU / PLC</text>
<text x="790" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote site</text>
<rect x="700" y="230" width="180" height="60" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="790" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Remote Tank PLC</text>
<text x="790" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote site</text>
<rect x="700" y="320" width="180" height="60" rx="8" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="790" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Pipeline Valve RTU</text>
<text x="790" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote site</text>
<line x1="172" y1="80" x2="258" y2="80" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="172" y1="170" x2="258" y2="170" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="172" y1="260" x2="258" y2="260" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="172" y1="350" x2="258" y2="350" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="612" y1="80" x2="698" y2="80" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="612" y1="170" x2="698" y2="170" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="612" y1="260" x2="698" y2="260" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<line x1="612" y1="350" x2="698" y2="350" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<text x="450" y="402" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Arrows are bidirectional: data and alarms flow to the master, commands flow to the remote site.</text>
</svg>

---

### Selection Criteria

Choosing a medium is a multi-factor engineering decision. The table lists the main factors and why each matters for SCADA.

| Factor | Why it matters | Typical questions |
| --- | --- | --- |
| Distance and geography | Determines whether wires, line-of-sight radio, or wide-area services are feasible | How far is the site? Is there terrain blocking line of sight? |
| Data volume and update rate | Sets minimum bandwidth and polling feasibility | How many points? How often must they refresh? |
| Latency tolerance | Affects control loops, alarm response, and protocol timeouts | Is the link used for supervisory control only, or time-critical commands? |
| Availability target | Drives redundancy and medium choice | What is the cost of an hour of lost visibility? |
| Capital cost (CAPEX) | Towers, radios, trenching, and licenses | Is infrastructure already available? |
| Operating cost (OPEX) | Data plans, lease fees, maintenance visits | What is the monthly cost over 10 to 20 years? |
| Power availability | Remote sites are often solar or battery powered | What is the communications power budget? |
| Security | Exposure to interception, spoofing, and denial of service | Is the path public, shared, or private? |
| Regulatory | Spectrum licensing and power limits | Is a license needed? Are there duty-cycle limits? |
| Longevity and lifecycle | Technology sunsets (analog lines, older cellular generations) | Will the service still exist in 10 years? |
| Environment | Lightning, temperature, flooding, vegetation growth | Is the site exposed to surges or ice loading? |

---

### Medium Comparison Summary

| Medium | Typical data rate | Typical latency | Range | Cost profile | Best fit |
| --- | --- | --- | --- | --- | --- |
| Private single-mode fiber | 100 Mbps to 10+ Gbps | Under 1 ms per 100 km of fiber (propagation about 5 µs/km) | Tens of km per span | High CAPEX, low OPEX | Substations, plant backbones, critical sites |
| Carrier leased circuits and Carrier Ethernet/MPLS | 64 kbps to Gbps | Low, service dependent | Wherever carrier serves | Low CAPEX, recurring fees | Sites near carrier infrastructure |
| Licensed narrowband radio (VHF/UHF/900 MHz) | About 4.8 to 19.2 kbps per channel, higher with wider channels | Tens to hundreds of ms | 20 to 60+ km line of sight, more with repeaters | Medium CAPEX, license fees, low OPEX | Water, oil and gas, utilities with many small sites |
| Unlicensed spread-spectrum radio (900 MHz, 2.4 GHz, 5 GHz) | 9.6 kbps to tens of Mbps | Tens to hundreds of ms | Several km to tens of km | Low CAPEX, no license, no protection from interference | Cost-sensitive networks, short or medium links |
| Licensed microwave point-to-point | Tens of Mbps to Gbps | Very low | 10 to 60+ km | High CAPEX, license coordination | Backbone links, repeater feeders |
| Cellular (LTE, LTE-M, NB-IoT, 5G) | NB-IoT: tens to low hundreds of kbps; LTE-M: up to about 1 Mbps; LTE/5G: Mbps to Gbps | Tens of ms to seconds | Wherever coverage exists | Low CAPEX, recurring data fees | Scattered, accessible sites with coverage |
| GEO satellite broadband (VSAT) | Hundreds of kbps to Mbps | Round trip typically over 500 ms | Global (coverage footprints) | Medium CAPEX, high OPEX | Sites with no terrestrial option |
| LEO satellite broadband | Tens to hundreds of Mbps | Tens of ms (varies) | Global or regional | Medium CAPEX, subscription | Remote sites needing broadband |
| L-band satellite messaging | Messages of hundreds of bytes | Seconds to minutes | Global | Low CAPEX, per-message billing | Very remote, infrequent data |
| LoRa/LoRaWAN | About 0.3 to 50 kbps | Seconds | Several km to tens of km | Low | Monitoring-only, battery sensors |
| Power Line Carrier (PLCC) | Low kbps to Mbps | Low to moderate | Along the power line | High-voltage coupling equipment | Utility transmission lines |

These values are indicative and depend on the specific product, configuration, and conditions.

---

### Wired Media

#### Private Fiber Optic

Single-mode fiber carries light over distances far beyond copper and is immune to electromagnetic interference (EMI). For many utilities, fiber is the preferred backbone medium.

- **Single-mode** optics are commonly available in reach classes such as 10 km, 40 km, and 80 km without intermediate amplification.
- **Multimode** fiber suits short runs inside a plant or substation.
- **Electrical isolation**: fiber is a dielectric, so it avoids ground potential rise (GPR) hazards that affect copper entering electric substations.
- **OPGW (Optical Ground Wire)** and **ADSS (All-Dielectric Self-Supporting)** cables allow fiber to be installed on existing transmission structures.
- **Drawbacks**: trenching or aerial installation is expensive, and cable cuts can occur from excavation. Ring topologies are often used so a single cut does not isolate sites.

Common fiber-based transport includes Ethernet switches with ring protocols, SONET/SDH (legacy but still deployed), and MPLS-TP.

#### Leased Lines and Carrier Services

A telecom carrier can provide point-to-point or multipoint circuits, so the owner does not need to build infrastructure.

| Service | Notes |
| --- | --- |
| Carrier Ethernet / MPLS VPN | Common modern replacement for older leased services; SLA available |
| Dedicated digital circuits (T1/E1 family) | Legacy; availability varies by region |
| Analog leased line (4-wire, 2-wire) | Legacy; used with line-driver modems; widely retired |
| DSL and cable broadband | Inexpensive, best-effort; usually requires VPN and has no strong SLA |
| Dial-up PSTN | Legacy dial-on-alarm and polled dial-up; many regions are retiring copper PSTN service |

Carrier-dependent services carry sunset risk. A medium that works today may be withdrawn, so long-lived projects should confirm service roadmaps before committing.

#### Private Copper Pair and Shielded Cable

Owner-installed copper pairs with short-haul or line-driver modems have been used for campuses and substations. Practical issues include:

- Signal attenuation and noise rise with distance.
- Lightning and surge exposure along long cable runs.
- GPR hazards where cables connect to energized substations. Protection practices (for example guidance in IEEE 487) include isolation equipment rated for the potential rise.

#### Power Line Carrier (PLCC)

PLCC (Power Line Carrier Communication) injects a high-frequency signal onto high-voltage conductors through coupling capacitors and line traps. This acronym refers to a communication technique and should not be confused with a Programmable Logic Controller. It is used mainly in utility transmission systems for protection signaling, voice, and low-rate telemetry. It needs specialized coupling equipment and engineering.

#### Local Cabling at the Remote Site

Inside the site, devices connect to the communication gateway by short-range media:

| Medium | Typical limit | Notes |
| --- | --- | --- |
| RS-232 | About 15 m | Point-to-point, ground-referenced |
| RS-485 | Up to about 1200 m at low rates | Multidrop, differential; terminate and bias correctly |
| Ethernet copper (Cat5e/Cat6) | 100 m per segment | Use fiber for longer or noisy runs |
| Ethernet fiber | Hundreds of meters (multimode) to kilometers (single-mode) | Isolation and EMI immunity |

---

### Radio Media

#### Licensed Narrowband Radio (VHF, UHF, 900 MHz)

Licensed radios operate on frequencies assigned to the user by the regulator, which gives protection from interference by other licensed users.

- Typical bands include VHF (about 150 MHz), UHF (about 450 MHz), and licensed 900 MHz allocations. Exact bands vary by country.
- Channel widths of 12.5 kHz or 25 kHz yield data rates of roughly 4.8 to 19.2 kbps, with wider channels yielding more.
- Master-and-repeater networks cover large areas using tall towers and high-gain antennas.
- Typical use is poll-response SCADA over serial protocols (Modbus RTU, DNP3 serial) with a single master polling many RTUs.
- Drawbacks include license cost and lead time, tower and site expense, and limited bandwidth.

#### Unlicensed (ISM) Spread-Spectrum Radio

Unlicensed bands such as 902 to 928 MHz in the Americas, 868 MHz in Europe, 2.4 GHz, and 5 GHz allow license-free operation within power limits.

- **FHSS (Frequency Hopping Spread Spectrum)** hops across channels and tolerates narrowband interference.
- **DSSS and OFDM** techniques suit higher-rate links at 2.4 and 5 GHz.
- Lower frequencies (900 MHz) penetrate foliage better and reach farther than 2.4 and 5 GHz at the same power.
- No protection from interference. Other users may share the band, so the link's availability is not guaranteed.
- Power and antenna gain limits are set by regulation (for example FCC Part 15 in the United States and ETSI standards in Europe). Check current limits before choosing antenna gain.

#### Point-to-Multipoint Broadband and Mesh

- **PtMP broadband radios** (5 GHz and other bands) provide Mbps-class links to many sites from one base station, supporting IP cameras, Ethernet PLCs, and SCADA together.
- **Mesh radio** nodes relay traffic for each other, which extends coverage and provides alternate paths. Throughput falls as hop count rises, and latency grows with each hop.
- **Wi-Fi** is generally suited to inside a plant or yard and is less common for long-haul SCADA links.

#### Licensed Microwave

Point-to-point microwave radios operate commonly from about 6 GHz up through 11, 18, 23 GHz and higher, with licensed channels coordinated by the regulator. They provide high capacity and high availability backbones, often used to feed repeater sites. Higher frequencies suffer rain fade, which is part of the link engineering.

#### LPWAN (LoRa and LoRaWAN)

LoRa uses chirp spread spectrum in sub-GHz bands to achieve long range at low data rates.

- Suited to low-rate telemetry such as tank levels, soil moisture, and meter reads.
- Payloads are small (tens to a couple hundred bytes depending on region and data rate), and regional duty-cycle or dwell-time rules limit transmissions.
- In LoRaWAN Class A operation, the device can receive downlinks only briefly after it transmits. This makes the technology a poor fit for responsive remote control.

#### Other Radio Technologies

| Technology | Notes |
| --- | --- |
| Trunked and land mobile radio (P25, TETRA, DMR) | Primarily voice systems; some provide data channels usable for telemetry |
| HF radio | Beyond-line-of-sight over very long ranges using ionospheric propagation; low rate and variable; niche or backup |
| Meteor burst | Historical long-range niche; rarely used today |

---

### Radio Link Engineering

#### Free-Space Path Loss

Free-space path loss (FSPL) in decibels, with distance $d$ in kilometers and frequency $f$ in megahertz, is:

$$FSPL = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

Loss increases by 6 dB each time distance or frequency doubles.

#### Link Budget and Fade Margin

The received power is:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{tx} - L_{rx} - FSPL$$

where $P_{tx}$ is transmitter power (dBm), $G_{tx}$ and $G_{rx}$ are antenna gains (dBi), and $L_{tx}$ and $L_{rx}$ are cable and connector losses (dB). The fade margin is the amount by which the received signal exceeds receiver sensitivity:

$$FM = P_{rx} - S_{rx}$$

where $S_{rx}$ is the receiver sensitivity (dBm) at the chosen data rate.

**Example**

A 900 MHz link between a master and a remote site 20 km apart:

- Transmit power: 20 dBm (100 mW)
- Antenna gain at each end: 10 dBi
- Cable and connector loss at each end: 2 dB
- Receiver sensitivity: −105 dBm at the chosen data rate

Step 1: path loss.

$$FSPL = 20\log_{10}(20) + 20\log_{10}(900) + 32.44 = 26.02 + 59.08 + 32.44 = 117.54\ \text{dB}$$

Step 2: received power.

$$P_{rx} = 20 + 10 + 10 - 2 - 2 - 117.54 = -81.54\ \text{dBm}$$

Step 3: fade margin.

$$FM = -81.54 - (-105) = 23.46\ \text{dB}$$

**Output**

```text
FSPL            = 117.54 dB
Received power  = -81.54 dBm
Fade margin     =  23.46 dB
```

Many designers target a fade margin on the order of 20 to 30 dB or more for reliable SCADA links, with more margin for long paths, foliage, and unlicensed bands where interference is likely. [Inference] The right target depends on the required availability and local conditions.

#### Radio Horizon and Earth Curvature

With the standard effective-earth-radius factor $k = 4/3$, the radio horizon distance for antenna heights $h_1$ and $h_2$ in meters is approximately:

$$d \approx 4.12\left(\sqrt{h_1} + \sqrt{h_2}\right)\ \text{km}$$

**Example**

A 30 m tower at the master and a 10 m mast at the remote site:

$$d \approx 4.12\left(\sqrt{30} + \sqrt{10}\right) = 4.12 \times (5.477 + 3.162) \approx 35.6\ \text{km}$$

Beyond about 35.6 km in this geometry, the earth blocks the direct path, and a repeater or taller structures are required.

#### Fresnel Zone Clearance

Radio waves occupy an ellipsoidal volume around the straight line between antennas. The first Fresnel zone radius at a point is:

$$r_1 = 17.32\sqrt{\frac{d_1 d_2}{f\,d}}$$

where $d_1$ and $d_2$ are distances in km from each end to the point, $d = d_1 + d_2$ is the total path length in km, $f$ is frequency in GHz, and $r_1$ is in meters. Designers commonly aim to keep about 60 percent of the first Fresnel zone clear of obstructions.

**Example**

At the midpoint of the 20 km, 900 MHz link ($d_1 = d_2 = 10$ km, $f = 0.9$ GHz):

$$r_1 = 17.32\sqrt{\frac{10 \times 10}{0.9 \times 20}} = 17.32 \times 2.357 \approx 40.8\ \text{m}$$

60 percent clearance is about 24.5 m. The earth bulge at the midpoint with $k = 4/3$ is:

$$h = \frac{d_1 d_2}{12.74\,k} = \frac{100}{12.74 \times 1.333} \approx 5.9\ \text{m}$$

This bulge adds to the height the antennas must clear, together with terrain and tree height.

**Output**

```text
First Fresnel radius (midpoint) : 40.8 m
60% clearance requirement       : 24.5 m
Earth bulge at midpoint         :  5.9 m
```

#### Propagation Impairments

| Impairment | Effect | Mitigation |
| --- | --- | --- |
| Multipath and reflections | Fading, signal cancellation | Antenna height and diversity, directional antennas |
| Foliage and seasonal growth | Added loss, especially at 2.4 GHz and above | Lower frequency, extra margin, vegetation management |
| Rain fade | Significant above about 10 GHz | Extra margin, lower frequency, space diversity |
| Interference | Packet loss, especially in unlicensed bands | Directional antennas, frequency planning, licensed band |
| Ducting and atmospheric effects | Occasional overreach interference or fades | Margin and frequency coordination |
| Lightning | Equipment damage | Surge protection on feedlines and power, proper grounding |

---

### Cellular Media

Cellular networks provide wide coverage without private infrastructure, at the cost of dependence on a carrier.

#### Technology Options

| Technology | Typical use | Notes |
| --- | --- | --- |
| LTE (Cat-1, Cat-4 and above) | General SCADA data, video, remote engineering access | Mbps-class; widely available |
| LTE-M (Cat-M1) | Low-power, moderate-rate telemetry | Supports mobility, lower power than standard LTE; PSM and eDRX power-saving modes |
| NB-IoT | Very low-rate, battery-powered devices | Narrow bandwidth, deep coverage; higher latency; feature support varies by network |
| 5G (including RedCap) | High throughput, low latency, private networks | Availability and features vary by operator and region |
| 2G and 3G | Legacy modems | Widely shut down or being retired; confirm current service status before any design |

#### Private APN and VPN

Public SIM cards often receive private-range addresses behind carrier NAT (Network Address Translation) and are not directly reachable from the internet. Two common SCADA approaches:

- **Private APN (Access Point Name)** with a carrier-provisioned private network connecting SIMs to the owner's data center via a dedicated circuit or VPN. Devices receive static or fixed private addresses and are not exposed to the public internet.
- **Router-based VPN** using IPsec or OpenVPN from a cellular router at each site to a VPN concentrator at the master.

Avoid exposing PLCs or RTUs on public IP addresses with port forwarding. This is a common cause of compromise.

#### Design Considerations

| Consideration | Notes |
| --- | --- |
| Coverage | Verify signal strength (for example RSRP) at the actual installation point with the actual antenna |
| Antennas | External high-gain or directional antennas can rescue marginal sites |
| Multi-carrier SIMs | Dual-SIM or multi-carrier SIMs improve resilience against a single carrier outage |
| Congestion | Shared cell capacity can degrade during emergencies or events |
| Latency variability | Latency can vary from tens of milliseconds to seconds depending on technology and load |
| Sunset risk | Older generations are retired on carrier timelines; plan hardware refresh cycles |
| Data plans | Billing models can be per MB, pooled, or flat; SCADA traffic is small but continuous |
| SIM management | Use APN restrictions, IMEI locking where supported, and inventory tracking |

**Example**

A remote tank RTU sends a 200-byte MQTT message every 60 seconds.

$$\text{Daily payload} = 200\ \text{B} \times 1440 = 288{,}000\ \text{B}$$



$$\text{Monthly payload} = 288{,}000 \times 30 = 8.64\ \text{MB}$$

Assuming TCP, TLS, and keepalive overhead roughly doubles the data consumed (an assumption, not a measured value), the plan allowance needed is about 17 MB per month.

**Output**

```text
Payload per month           : 8.64 MB
Estimated with overhead x2  : ~17.3 MB
```

#### Private LTE and 5G

Organizations with large footprints can deploy private LTE or 5G on licensed, shared, or dedicated spectrum, for example CBRS shared spectrum in the United States or dedicated utility spectrum in some regions. This gives them control over coverage, quality of service, and security, at the cost of building and operating the network.

---

### Satellite Media

Satellite links serve sites beyond terrestrial reach.

| Type | Orbit | Typical role | Notes |
| --- | --- | --- | --- |
| GEO VSAT | About 35,786 km | Always-on broadband or dedicated SCADA service | High latency, fixed dish aimed at the satellite |
| LEO broadband constellations | Roughly several hundred to about 2000 km | Broadband with lower latency | Terminal tracks moving satellites; service terms vary |
| L-band mobile satellite (Iridium, Inmarsat, Globalstar and similar services) | LEO or GEO | Small-message telemetry, store-and-forward | Payloads of a few hundred bytes; per-message or low-volume plans |

#### Latency of GEO Links

The minimum one-way propagation delay from ground to satellite to ground is:

$$t_{oneway} \ge \frac{2 \times 35786\ \text{km}}{299792\ \text{km/s}} \approx 0.239\ \text{s}$$

A request and response therefore need at least about 0.48 s of propagation delay, and real systems add processing, scheduling, and hub delays. Typical GEO round-trip times therefore exceed 500 ms, and the exact value varies by provider and network design.

**Example**

A SCADA master with a 1 s response timeout polls a GEO-connected RTU.

```text
Propagation round trip   : ~0.48 s (minimum)
Satellite network overhead: variable (hundreds of ms possible)
Result                   : timeouts or false comm-failure alarms are likely
```

Increase timeouts, reduce retries, or move to report-by-exception.

#### Design Considerations

- Many VSAT services use TCP acceleration or protocol spoofing. SCADA protocols over UDP, or encrypted tunnels, may bypass acceleration and perform differently.
- Ku- and Ka-band links are subject to rain fade.
- Terminals need a clear view of the sky and stable mounting. Wind and ice loading can mispoint dishes.
- Service plans (data caps, throttling, contention ratios) affect continuous SCADA traffic.
- L-band messaging is typically one-way or slow two-way, so it suits alarms and periodic reports and is unsuitable for interactive control.

---

### Network Topologies

```mermaid
flowchart LR
    M["SCADA Master / Front-End Processor"] --> FW["Firewall / VPN Concentrator"]
    FW --> FIB["Fiber / Carrier Ethernet"]
    FW --> RFM["Radio Master / Base Station"]
    FW --> CEL["Cellular Carrier / Private APN"]
    FW --> SAT["Satellite Hub / Teleport"]
    FIB --> R1["Substation RTU"]
    RFM --> REP["Repeater Site"]
    REP --> R2["Well Site RTU 1"]
    REP --> R3["Well Site RTU 2"]
    RFM --> R4["Pump Station PLC"]
    CEL --> R5["Remote Tank PLC"]
    SAT --> R6["Remote Pipeline RTU"]
```

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Point-to-point | Dedicated link between master and one site | Simple, predictable | Cost scales with site count |
| Point-to-multipoint (star) | One master or base station serves many remotes | Efficient, common for radio | Master is a single point of failure; shared bandwidth |
| Multidrop (poll-response bus) | One master polls many RTUs on a shared channel | Matches serial radio and RS-485 | Scan time grows with RTU count |
| Repeater (store and forward) | Intermediate site relays traffic | Extends range and gets around obstacles | Added latency; repeater is a critical asset |
| Mesh | Nodes relay for each other | Path diversity, self-healing | Variable latency; capacity drops with hops |
| Ring | Loop of fiber or radio with two directions | Survives single break | Needs ring protocols and careful design |
| Hybrid | Mix of media by site | Best fit per site | More complex operations and security |

---

### Protocols and Polling Design

#### Polling Methods

| Method | How it works | Fit |
| --- | --- | --- |
| Cyclic poll-response | Master asks each RTU in turn for data | Reliable, predictable; consumes bandwidth even when nothing changes |
| Report by exception (RBE) | RTU reports only when a value changes beyond a deadband or an event occurs | Efficient on slow or metered links |
| Unsolicited response | RTU initiates messages on events | Lower latency for alarms; needs collision handling on shared channels |
| Hybrid | Periodic integrity polls plus event reporting | Common in DNP3 and IEC 60870-5 designs |

#### Protocol Suitability

| Protocol | Typical media | Notes |
| --- | --- | --- |
| Modbus RTU (serial) | Serial radio, RS-485 | Simple; no native timestamps or event buffering |
| Modbus TCP | Ethernet, cellular, satellite over VPN | Polling model; no built-in security; sensitive to latency and timeouts |
| DNP3 (serial and IP) | Radio, cellular, fiber | Event buffering, timestamps, unsolicited responses; widely used in utilities and water |
| IEC 60870-5-101 / 104 | Serial and IP | Common in electric utilities, especially outside North America |
| MQTT (with Sparkplug B) | Cellular, satellite, IP networks | Publish/subscribe, report by exception, session state awareness |
| OPC UA | IP networks | Rich data model and built-in security; heavier overhead |

#### Airtime Budget for Serial Radio

For a shared serial radio channel with $N$ RTUs polled in sequence, the poll time per RTU is:

$$T_{poll} = \frac{(B_{req} + B_{resp}) \times b}{R} + t_{overhead}$$

where $B_{req}$ and $B_{resp}$ are the request and response sizes in bytes, $b$ is bits per character on the line, $R$ is the baud rate, and $t_{overhead}$ covers radio key-up, turnaround, and device response delay. The full scan time is $T_{scan} = N \times T_{poll}$.

**Example**

A Modbus RTU master reads 20 holding registers from each RTU over a 9600 bps radio network, using 11 bits per character.

- Request: 8 bytes (address, function, start address 2, quantity 2, CRC 2).
- Response: $5 + 2 \times 20 = 45$ bytes.
- Assumed overhead: 100 ms per transaction.

$$T_{poll} = \frac{(8 + 45) \times 11}{9600} + 0.100 = 0.0607 + 0.100 = 0.1607\ \text{s}$$

For 50 RTUs:

$$T_{scan} = 50 \times 0.1607 \approx 8.04\ \text{s}$$

For a required scan time of 10 s, the number of RTUs supported is:

$$N_{max} = \left\lfloor \frac{10}{0.1607} \right\rfloor = 62$$

**Output**

```text
Airtime per poll  : 60.7 ms
Poll incl. overhead: 160.7 ms
Scan, 50 RTUs     : 8.04 s
Max RTUs at 10 s  : 62
```

Retries, failed RTUs waiting for timeouts, and added repeater hops lengthen the real scan time. A single non-responding RTU with a long timeout can slow the whole cycle.

#### Timeout and Retry Guidance

| Link type | Starting timeout (to be tuned) | Notes |
| --- | --- | --- |
| Serial radio, single hop | About 0.5 to 1 s | Increase for repeater hops |
| Licensed radio with repeaters | About 1 to 3 s | Depends on hop count |
| Cellular IP | About 3 to 10 s | Latency can be variable |
| GEO satellite | At least 3 to 5 s | Account for over 500 ms round trip plus network delays |

[Inference] These starting values are typical rules of thumb. Tune them by measuring actual response times on the installed link.

---

### Reliability and Redundancy

Redundant independent paths raise availability. For two paths with availabilities $A_1$ and $A_2$ that fail independently:

$$A_{system} = 1 - (1 - A_1)(1 - A_2)$$

**Example**

Primary path (cellular) availability 99.0 percent, backup path (satellite or radio) availability 99.5 percent.

$$A_{system} = 1 - (0.01)(0.005) = 0.99995 = 99.995\%$$

Expected downtime per year:

$$0.00005 \times 8760\ \text{h} = 0.438\ \text{h} \approx 26.3\ \text{min}$$

**Output**

```text
Combined availability : 99.995 %
Downtime per year     : ~26.3 minutes
```

This calculation assumes true independence. Shared failure modes such as the same tower, the same carrier backhaul, a common power supply, or a common router lower the real result.

#### Redundancy Strategies

| Strategy | Notes |
| --- | --- |
| Diverse media | For example fiber primary with cellular backup, or licensed radio with satellite backup |
| Diverse routes and carriers | Avoid shared physical paths and shared carriers |
| Dual-SIM routers | Fail over between carriers automatically |
| Redundant master communications | Duplicate front-end processors and radio masters |
| Failover detection | Use heartbeats and link monitoring, not just link-up status |
| Priority and QoS | Reserve capacity for SCADA when links carry other traffic |

---

### Remote Site PLC and RTU Configuration

Communication loss is a normal operating condition at remote sites, so the local controller must remain safe and functional without the master.

**Key Points**

- Local control logic should keep the process in a safe state during communication loss, with defined fallback setpoints or modes.
- Protect the process with local interlocks. The communication link should never be the only safeguard.
- Time-stamp events at the RTU or PLC so buffered data keeps the correct time when it is uploaded after reconnection.
- Distribute time through GPS, NTP, or protocol time-synchronization services to keep timestamps aligned.

#### Communication Watchdog in IEC 61131-3 Structured Text

The master increments a heartbeat counter written to the PLC. If the counter stops changing for 120 s, the PLC declares communication lost and falls back to local control.

```iecst
VAR
    Heartbeat_In    : DINT;       // written by SCADA master
    Heartbeat_Prev  : DINT;
    CommTimer       : TON;
    CommLost        : BOOL;
    LocalAutoMode   : BOOL;
    Setpoint_Remote : REAL;       // written by SCADA
    Setpoint_Local  : REAL := 50.0;   // safe fallback value
    Setpoint_Active : REAL;
END_VAR

// Timer runs while the heartbeat is unchanged, resets when it changes
CommTimer(IN := (Heartbeat_In = Heartbeat_Prev), PT := T#120s);

IF Heartbeat_In <> Heartbeat_Prev THEN
    Heartbeat_Prev := Heartbeat_In;
END_IF;

CommLost := CommTimer.Q;

// Fall back to local setpoint when communication is lost
IF CommLost THEN
    LocalAutoMode   := TRUE;
    Setpoint_Active := Setpoint_Local;
ELSE
    LocalAutoMode   := FALSE;
    Setpoint_Active := Setpoint_Remote;
END_IF;
```

The master can read `CommLost` and `LocalAutoMode` when the link returns, so operators see that the site ran in local mode.

#### Event Buffering and Store-and-Forward

| Mechanism | Description |
| --- | --- |
| DNP3 event buffers | RTU stores time-stamped events until the master retrieves them |
| MQTT with persistent sessions and local queueing | Publisher queues messages while offline and sends on reconnect |
| Local data logging | PLC or gateway stores history in local memory for later upload |
| Sparkplug B state handling | Birth and death messages let the host application know whether data is current |

Buffer sizes are finite, so size them for the longest expected outage and define what happens when they fill (drop oldest, drop newest).

---

### Power and Environment

Remote sites often depend on solar panels and batteries, so communication power draw directly drives the power system size.

**Example**

A site's communication equipment (radio or cellular router, RTU) averages 0.25 A at 12 V.

- Average power: $0.25 \times 12 = 3$ W
- Daily energy: $3 \times 24 = 72$ Wh
- Autonomy of 3 days: $72 \times 3 = 216$ Wh
- With a 50 percent usable depth of discharge: $216 / 0.5 = 432$ Wh nominal, or $432 / 12 = 36$ Ah at 12 V
- Solar with 4 peak sun hours and a 1.3 derating factor for losses: $(72 / 4) \times 1.3 = 23.4$ W, so a panel of about 30 to 50 W gives practical headroom

**Output**

```text
Average load      : 3 W
Daily energy      : 72 Wh
Battery (3 days)  : ~36 Ah at 12 V (50% DoD)
Solar array       : ~23.4 W minimum, 30-50 W practical
```

These assumptions (sun hours, derating, depth of discharge) vary with location, season, and battery chemistry.

| Environmental concern | Mitigation |
| --- | --- |
| Lightning and surge | Surge protectors on antenna feedlines, power, and data lines; low-impedance grounding; equipotential bonding |
| Temperature extremes | Industrial-rated equipment, enclosures with heating or ventilation as needed |
| Moisture and dust | Appropriately rated enclosures (for example NEMA or IP ratings) |
| Antenna mounting | Mechanical strength for wind and ice loads; weatherproof connector seals |
| Physical security | Locks, tamper detection, secure mounting of towers and equipment |
| Power-saving modes | Duty cycling, PSM and eDRX for cellular IoT, wake-on-schedule designs |

---

### Security

Remote links often traverse shared, wireless, or public infrastructure, which widens the attack surface.

| Control | Purpose |
| --- | --- |
| Encryption (IPsec, TLS, radio-level AES) | Protects confidentiality and integrity on the path |
| Authentication | DNP3 Secure Authentication, TLS client certificates, VPN credentials |
| Private networks and APNs | Avoid exposure to the public internet |
| Firewalls and allow-lists | Permit only needed addresses, ports, and protocols |
| Network segmentation | Separate SCADA from business IT networks, in line with zone-and-conduit models |
| Change of default credentials | Disable or change factory credentials on radios, routers, and PLCs |
| Logging and monitoring | Detect unauthorized access and link anomalies |
| Physical protection | Lock enclosures and towers; protect SIM cards |
| Jamming and interference resilience | Licensed spectrum, directional antennas, and monitoring of link quality |

Relevant frameworks include IEC 62443 for industrial automation and control system security, NIST SP 800-82 for ICS security guidance, and sector-specific rules such as NERC CIP for the North American bulk electric system. Standard Modbus has no authentication or encryption, so protect it with VPNs, secure gateways, or network controls.

---

### Medium Selection Workflow

```mermaid
flowchart TD
    A["Start: new remote site"] --> B{"Fiber or leased circuit available at acceptable cost?"}
    B -- Yes --> C["Use fiber or carrier circuit"]
    B -- No --> D{"Cellular coverage and carrier support adequate?"}
    D -- Yes --> E{"Is data small and infrequent with tight power limits?"}
    E -- Yes --> F["LTE-M or NB-IoT with report by exception"]
    E -- No --> G["LTE or 5G router with VPN and private APN"]
    D -- No --> H{"Line of sight to a radio network, or can a repeater be built?"}
    H -- Yes --> I{"Need protected spectrum and long range?"}
    I -- Yes --> J["Licensed narrowband radio or microwave"]
    I -- No --> K["Unlicensed spread-spectrum radio or LoRa"]
    H -- No --> L{"Is broadband capacity needed?"}
    L -- Yes --> M["LEO or GEO satellite broadband"]
    L -- No --> N["L-band satellite messaging with store and forward"]
    C --> O["Add a secondary diverse path for critical sites"]
    F --> O
    G --> O
    J --> O
    K --> O
    M --> O
    N --> O
```

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Intermittent timeouts on a radio network | Low fade margin, interference, vegetation growth, antenna misalignment | Measure received signal level; check VSWR; inspect antenna alignment; scan for interference |
| Site works at night but drops during the day (or the reverse) | Interference with daily patterns, temperature drift, solar charging problem | Log signal strength over time; check battery voltage and equipment temperature |
| Long scan times | Too many RTUs per channel, slow timeouts from failed units, extra repeater hops | Review poll list; shorten timeouts for known-bad units; use RBE |
| Cellular router connected but SCADA data fails | APN or VPN misconfigured, carrier NAT timeout, firewall rule, wrong port | Check tunnel status; enable keepalives; verify routing and firewall |
| Cellular drops after months | Carrier changes, SIM or plan limits, coverage shifts, sunset of an older network | Contact carrier; verify SIM status and network type |
| GEO satellite link false alarms | Timeouts shorter than round-trip delay | Increase timeouts; reduce retries; switch to event-driven reporting |
| Rain-related outages (satellite or microwave) | Rain fade exceeding margin | Check margin; consider lower band or additional margin |
| Equipment damage after storms | Poor grounding or missing surge protection | Inspect grounding, bonding, and arrestors; check cable routing |
| Data gaps after link recovery | No event buffering or full buffers | Enable and size DNP3 or MQTT buffering; verify time sync |
| Good signal but corrupted data | Serial settings mismatch, baud rate or parity error, noise on RS-485 | Verify serial parameters; check termination, bias, and shielding |
| Link appears up but device unreachable | Stale routes, duplicate IPs, DNS or NAT issues | Test with ping and traceroute; verify addressing plan |

---

### Best Practices

- Define availability, latency, and data volume requirements before selecting a medium.
- Perform a site survey and link analysis (path profile, link budget, Fresnel clearance) for every radio path, and verify it with field measurements after installation.
- Prefer report-by-exception or event-driven protocols on slow, metered, or high-latency links.
- Design local autonomy into every remote site, with safe fallback behavior on communication loss.
- Use dual or diverse paths for critical sites, and verify that the paths are truly independent.
- Plan for lifecycle changes, including cellular generation sunsets, carrier service withdrawals, and equipment end of life.
- Document frequencies, link budgets, IP addressing, SIM inventory, and antenna configurations.
- Protect equipment with grounding, surge protection, and appropriately rated enclosures.
- Secure every link with encryption and authentication, and avoid direct public internet exposure of controllers.
- Monitor link health continuously (signal strength, packet loss, latency, retries) and alarm on degradation, not only on failure.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Designing with zero or minimal fade margin | Frequent outages with seasonal or weather changes |
| Ignoring protocol timeouts on high-latency links | Constant false communication alarms |
| Polling too many RTUs on one slow channel | Scan times that exceed process needs |
| Exposing PLCs on public IP addresses | Unauthorized access and compromise |
| Treating a backup path as independent when it shares a tower or carrier | Simultaneous failure of primary and backup |
| Assuming current carrier services will last for the project life | Forced rework after sunsets |
| No local fallback logic | Unsafe or inefficient process behavior on communication loss |
| Underestimating power draw of communications | Battery depletion and outages in winter |
| Skipping surge protection | Repeated equipment failures after lightning |

---

### Commissioning Checklist

| Item | Verified |
| --- | --- |
| Link budget calculated and field-verified (signal level and margin recorded) | ☐ |
| Antenna alignment, cable losses, and VSWR measured | ☐ |
| Frequencies, licenses, and power levels confirmed with regulations | ☐ |
| Cellular signal and APN or VPN connectivity tested at the final location | ☐ |
| Protocol timeouts and retries tuned for measured latency | ☐ |
| Scan time confirmed under full load and with failures simulated | ☐ |
| Failover between primary and backup paths tested | ☐ |
| Local fallback behavior verified by disconnecting the link | ☐ |
| Event buffering and time synchronization verified after reconnection | ☐ |
| Security controls (encryption, authentication, firewall rules) tested | ☐ |
| Grounding, surge protection, and power system inspected | ☐ |
| Documentation completed and handed over | ☐ |

**Conclusion**

Communication media for remote sites determine how reliably a SCADA master can see and control distant PLCs and RTUs. Fiber and carrier circuits deliver capacity and low latency where they are available. Licensed and unlicensed radio networks give owners control over coverage in the field, while cellular and satellite services reach scattered or inaccessible sites with minimal infrastructure. Successful designs match the medium to the site through link engineering, protocol choices such as report by exception, local autonomy in the controller, diverse redundant paths, and strong security. They also account for power, environment, and the lifecycle of each service.

**Related Topics**

- SCADA protocols: DNP3, IEC 60870-5-104, Modbus, and MQTT with Sparkplug B
- Report-by-exception and deadband configuration
- RF site surveys, path profiling, and link-budget tools
- Antenna selection, feedlines, grounding, and lightning protection
- Cellular IoT (LTE-M, NB-IoT) power-saving modes and private APN design
- Private LTE and 5G for industrial networks
- Satellite network design for industrial telemetry
- Redundant communication architectures and failover testing
- Industrial cybersecurity (IEC 62443, NIST SP 800-82, NERC CIP)
- Remote site power systems: solar, battery sizing, and low-power design
- Time synchronization (GPS, NTP, PTP) for distributed SCADA systems
- Network monitoring and communication diagnostics for SCADA