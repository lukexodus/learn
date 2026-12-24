## Industrial Wi-Fi Design, Roaming, and Site Surveys


### Introduction

Industrial Wi-Fi design is the discipline of planning, building, validating, and operating IEEE 802.11 wireless LANs (WLANs) in environments such as factories, warehouses, ports, mines, tunnels, refineries, and automated logistics centers. These environments combine heavy RF multipath (metal machinery, racking, structures), moving obstructions (cranes, forklifts, AGVs), strict uptime expectations, and clients that are often legacy, resource-constrained, or mobile.

Standard Wi-Fi is a contention-based, shared-medium technology using CSMA/CA (Carrier Sense Multiple Access with Collision Avoidance). Latency is statistical rather than bounded. A successful industrial design therefore reduces the *variance* of latency and the *probability* of loss through disciplined RF planning, channel planning, roaming tuning, QoS, and verification, rather than relying on peak data rates.

This reference covers requirements analysis, RF fundamentals, predictive design, channel and power planning, antenna selection, roaming mechanisms (802.11k/v/r), mobile-client design (AGV/AMR), site-survey methodology (predictive, passive, active, spectrum, and post-deployment validation), acceptance criteria, and operations. Values given as thresholds are common industry guidelines and starting points, not guarantees, and must be validated against the specific application, client hardware, and regulatory domain.

### Design Lifecycle Overview

```mermaid
flowchart TD
    A["1. Requirements: applications, latency, loss, mobility, density"] --> B["2. Client and environment inventory"]
    B --> C["3. Predictive RF design (model, AP count, channels, power)"]
    C --> D["4. Pre-deployment survey (spectrum scan, AP-on-a-stick)"]
    D --> E["5. Installation and configuration"]
    E --> F["6. Post-deployment validation survey (passive and active)"]
    F --> G{"Meets acceptance criteria?"}
    G -- No --> H["Tune: power, channels, rates, antennas, AP position"]
    H --> F
    G -- Yes --> I["7. Operations: monitoring, change control, periodic re-survey"]
    I --> J{"Environment or clients changed?"}
    J -- Yes --> C
    J -- No --> I
```

### Requirements Analysis

Design starts from the application, not the access point (AP). Capture the following:

| Requirement | Questions to Answer |
| --- | --- |
| Application classes | Telemetry, HMI/SCADA, voice, handheld scanning, vision/video, AR, AGV control, cyclic I/O? |
| Latency tolerance | Maximum acceptable one-way delay and jitter, and application timeout values |
| Loss tolerance | Acceptable packet loss rate and behavior of the application on loss (retry, fail-safe stop) |
| Throughput | Per-client and aggregate uplink/downlink, packet sizes, burst behavior |
| Client density | Clients per AP, per cell, and per area at peak |
| Mobility | Maximum speed, route geometry, handoff frequency |
| Availability | Required uptime and acceptable outage duration during roaming or channel changes |
| Client capability | Supported standards, bands, MIMO streams, transmit power, security, 802.11k/v/r support |
| Security | Authentication method, segmentation, compliance (for example IEC 62443 zones and conduits) |
| Environment | Materials, ceiling height, temperature, dust, moisture, hazardous areas, outdoor exposure |
| Regulatory | Country-specific channels, power limits, DFS (Dynamic Frequency Selection) rules, 6 GHz rules |

**Indicative application requirements** (application-specific, verify with vendors):

| Application | Typical Latency Target | Typical Throughput | Design Emphasis |
| --- | --- | --- | --- |
| Condition monitoring / telemetry | 100 ms to seconds | kbps | Coverage, battery life, density |
| HMI / SCADA polling | 50–500 ms | 1–10 Mbps | Reliability, security |
| Voice (handheld) | <150 ms one-way | <200 kbps per call | Roaming, QoS, coverage overlap |
| AGV/AMR fleet traffic | 10–100 ms | 1–5 Mbps | Roaming speed, continuous coverage |
| Machine vision / video | 10–100 ms | 5–100+ Mbps | Capacity, SNR, channel width |
| Hard real-time motion control (≤1 ms cycles) | ≤1 ms | Low | Not suitable for standard Wi-Fi |

Functional-safety protocols (such as PROFIsafe, CIP Safety, and FSoE) use the "black channel" principle: the safety layer ensures integrity, while the wireless link affects only availability. Safety watchdog times must tolerate wireless jitter and retries, and behavior depends on implementation and certification.

### RF Fundamentals for Design

**Received signal and link budget**

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path} - L_{misc} - M_{fade}$$

Where $P_{tx}$ is transmit power (dBm), $G_{tx}$ and $G_{rx}$ are antenna gains (dBi), $L_{path}$ is path loss, $L_{misc}$ covers cable, connector, and obstruction losses, and $M_{fade}$ is the fade margin (commonly 10–15 dB or more in industrial settings).

**Free-space path loss** (distance $d$ in meters, frequency $f$ in MHz):

$$FSPL = 20\log_{10}(d) + 20\log_{10}(f) - 27.55\ \text{(dB)}$$

For $d = 50$ m, $FSPL \approx 74.2$ dB at 2437 MHz, $\approx 80.3$ dB at 5200 MHz, and $\approx 82.2$ dB at 6175 MHz. Higher bands lose more energy per meter and are attenuated more by obstructions, so 5 and 6 GHz generally require denser AP placement than 2.4 GHz for equal coverage.

**Indoor log-distance model.** Real industrial spaces deviate from free space. A common empirical model is:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\left(\frac{d}{d_0}\right) + X_\sigma$$

where $n$ is the path-loss exponent (about 2 in open space, often 3 to 4+ in cluttered industrial interiors) and $X_\sigma$ is shadow fading (a zero-mean Gaussian term in dB). Exponents and variances must be measured on site and vary by environment.

**Signal-to-noise ratio and noise floor**

$$SNR = P_{rx} - N, \qquad N = -174 + 10\log_{10}(B) + NF\ \text{(dBm)}$$

With $B$ in Hz and receiver noise figure $NF$ in dB. For $NF = 6$ dB the noise floors are approximately −95 dBm (20 MHz), −92 dBm (40 MHz), −89 dBm (80 MHz), and −86 dBm (160 MHz). Each doubling of channel width raises the noise floor by about 3 dB and halves the number of non-overlapping channels, so **20 or 40 MHz channels are normally preferred in dense industrial deployments**.

Practical interference raises the effective noise floor above thermal values, so measured noise (survey) should replace the theoretical value in design.

**Minimum SNR guidelines (indicative, vary by client and rate)**

| Target | Approximate SNR | Comment |
| --- | --- | --- |
| Basic connectivity, low rate | ≥ 10–15 dB | Not suitable for latency-sensitive traffic |
| Robust data and telemetry | ≥ 20 dB | Common minimum for general industrial use |
| Voice, AGV, latency-sensitive | ≥ 25 dB | Provides margin against fading and retries |
| High-order modulation (256/1024-QAM) | ≥ 30–35+ dB | Rarely sustained at the cell edge in industrial areas |

**Multipath and delay spread.** Metal surfaces produce strong reflections and long delay spreads. OFDM tolerates delay spread through its guard interval (GI). 802.11ax and 802.11be offer 1.6 and 3.2 µs GI options that improve resilience in large halls. Multipath also causes deep fades, so antenna diversity (MIMO, spatially separated antennas) improves reliability.

**Fresnel zone.** For a point-to-point link, the first Fresnel zone radius at distance $d_1$ from one end and $d_2$ from the other is:

$$r_1 = 17.32\sqrt{\frac{d_1 d_2}{f\,(d_1 + d_2)}}\ \text{m}$$

where $d_1, d_2$ are in km and $f$ is in GHz. Keeping about 60% of this zone clear of obstructions is a common guideline for backhaul and long outdoor links.

### Cell Design Principles

**Cell size philosophy.** Many small, low-power cells with controlled overlap generally outperform few large cells in industrial settings. Smaller cells give higher per-client SNR, fewer clients per cell (less contention), and better spatial reuse. The tradeoff is more APs, more roaming events, and more co-channel interference management.

**Design targets (starting points, validate by survey):**

| Parameter | Typical Starting Target |
| --- | --- |
| Primary signal at cell edge | −65 to −67 dBm (latency-sensitive), −70 dBm (general data) |
| SNR at cell edge | ≥ 25 dB (latency-sensitive), ≥ 20 dB (general) |
| Cell overlap | About 15–20% (higher for fast-moving clients) |
| Co-channel interference (CCI) | Next-nearest same-channel AP below approximately −85 dBm at any point |
| Retry rate | Below roughly 10% sustained |
| Channel utilization | Below roughly 50% sustained (lower for latency-critical cells) |
| Clients per AP radio | Application-dependent; limit by airtime, not by count alone |

**Uplink/downlink asymmetry.** AP transmit power is usually much higher than client transmit power. A client may *hear* an AP at −65 dBm while the AP cannot hear the client's lower-power transmissions, creating one-way links. Set AP transmit power to match the weakest important client, and design to the **client's** uplink capability. A common rule is to set AP power no more than a few dB above the client's typical transmit power plus any antenna gain difference.

**Airtime as the scarce resource.** Capacity is governed by airtime, not link rate. Per-frame overhead (preamble, interframe spacing, backoff, acknowledgment) dominates small-packet industrial traffic.

**Example**

Airtime check for small-packet AGV telemetry. Assume 40 AGVs in one cell, each sending a 200-byte application payload at 50 packets/s (2000 packets/s total) on 802.11n, 5 GHz, 20 MHz, MCS 7, AC_BE. The MPDU is roughly 270 bytes (about 2160 bits).

| Component | Calculation | Time (µs) |
| --- | --- | --- |
| AIFS (AIFSN = 3) | 16 + 3 × 9 | 43 |
| Mean backoff | 7.5 slots × 9 µs | 67.5 |
| HT mixed preamble (1 SS) | 20 + 8 + 4 + 4 | 36 |
| Data symbols | 9 symbols × 4 µs | 36 |
| SIFS |  | 16 |
| ACK at 24 Mbps | 20 + 2 × 4 | 28 |
| **Total per packet** |  | **≈ 226.5** |

Utilization is $2000 \times 226.5\ \mu s \approx 0.453$ s per second, about **45% of the channel**, before collisions, retries, beacons, and other traffic. Dividing the AGV fleet across more cells, using OFDMA-capable Wi-Fi 6/7 clients and APs, or aggregating where latency permits, reduces this load. The calculation is simplified, and real values vary with rate adaptation, retries, and aggregation.

### Spectrum and Channel Planning

**2.4 GHz.** Use 20 MHz channels only. In regions allowing channels 1–11 the non-overlapping set is 1, 6, 11. It is shared with Bluetooth, 802.15.4-based protocols (WirelessHART, ISA100.11a, Zigbee), microwave ovens, and cordless devices. Limit 2.4 GHz to legacy clients and low-rate devices, and disable 802.11b rates.

**5 GHz (US example; verify local rules).**

| Sub-band | 20 MHz Channels | DFS |
| --- | --- | --- |
| U-NII-1 | 36, 40, 44, 48 | No |
| U-NII-2A | 52, 56, 60, 64 | Yes |
| U-NII-2C | 100–144 | Yes |
| U-NII-3 | 149, 153, 157, 161, 165 | No |

DFS requires APs to detect radar and vacate the channel. Typical parameters include a 60-second channel availability check before first use and a 30-minute non-occupancy period after a radar detection, though details vary by regulatory domain. Facilities near airports, ports, or weather radar can see spurious or real radar events. Reserve non-DFS channels for roaming-critical and safety-adjacent traffic, and use DFS channels for capacity only where events are verified to be rare.

**6 GHz (Wi-Fi 6E / Wi-Fi 7).** There is no legacy 802.11a/n/ac, generally no DFS, abundant spectrum, mandatory WPA3 and Protected Management Frames, and discovery via Preferred Scanning Channels (PSC), FILS discovery, and Reduced Neighbor Reports. Availability, power classes (Low Power Indoor, Standard Power with AFC, Very Low Power), and channel ranges vary by country, so verify local regulations. Client support in industrial radios may lag consumer silicon.

**Channel reuse planning.** The objective is to ensure that APs on the same channel are separated enough that their co-channel signal at any location is well below the noise-plus-interference tolerance of the cell.

```mermaid
flowchart LR
    subgraph Aisle_Cells["Linear AGV aisle: channel reuse (5 GHz, 20 MHz)"]
        AP1["AP1 ch 36"] --- AP2["AP2 ch 40"] --- AP3["AP3 ch 44"] --- AP4["AP4 ch 48"] --- AP5["AP5 ch 36 (reuse)"]
    end
```

In a linear route, a four-channel repeating pattern places same-channel APs about four cells apart. A two-dimensional floor generally needs a larger reuse pattern (for example seven channels in an idealized hexagonal grid), which is one reason 5 and 6 GHz with narrow channels are preferred for dense areas.

**Static versus dynamic channel assignment.** Radio Resource Management (RRM) or auto-channel features can adapt to interference, but dynamic changes cause brief disruptions. On mobile-client routes, prefer static channels and static power, so that roaming behavior stays predictable and clients can use a short, fixed channel list. Dynamic assignment may suit stationary-client areas, provided change windows and hold-down timers are configured.

**Power planning.**

- Set AP power to the lowest level that meets cell-edge targets, which limits CCI.
- Align AP power with client uplink capability (see above).
- Where both 2.4 and 5/6 GHz radios exist, avoid equal coverage on 2.4 GHz. Use lower 2.4 GHz power or disable 2.4 GHz radios on most APs to reduce interference.
- Keep power symmetry between neighbors in a mobile route to avoid asymmetric roaming triggers.

### Antenna Selection and AP Placement

| Antenna Type | Typical Use | Notes |
| --- | --- | --- |
| Omnidirectional (vertical dipole) | Open floors, general coverage | Wide horizontal pattern, limited vertical coverage under the AP |
| Patch / panel (directional) | Aisles, walls, outdoor zones | Moderate gain, controlled cell shape |
| Sector | Yards, outdoor areas | Wider horizontal beam, higher gain than omni |
| Yagi / high-gain directional | Point-to-point links, long corridors | Narrow beam, alignment-sensitive |
| Leaky coaxial cable | Tunnels, mines, tracks | Continuous coverage along a path |
| Cross-polarized MIMO pair | MIMO links, handhelds | Polarization diversity improves reliability |

**Placement guidance**

- Mount APs where line of sight to client areas is best, usually above the clutter height (often 4–8 m or higher depending on facility), and away from metal surfaces that cause severe reflections or blockage.
- In high-rack warehouses, place APs or directional antennas along aisles with the pattern oriented along the aisle axis. Metal racking attenuates signals heavily across aisles.
- For AGV routes, orient directional antennas along the path and plan overlap so that each point on the route is covered by at least two APs with acceptable signal.
- Mount vehicle-side antennas high, away from metal, with consistent orientation. Account for body shadowing and antenna cable loss.
- Avoid placing APs near large sources of electromagnetic interference such as variable-frequency drives and welders where possible.
- Use industrial enclosures (IP65/IP67), extended temperature ratings, and hazardous-area certifications (ATEX, IECEx, Class I Div 2) where required. Use M12 connectors and N-type antenna connectors for vibration resistance.

**Cabling and power.** Power-over-Ethernet (PoE, 802.3at/bt) is common. Plan cable run lengths (100 m maximum for copper Ethernet), switch capacity, redundant uplinks, and grounding and surge protection for outdoor and tall-structure mounts.

### Roaming Fundamentals

Roaming is the process by which a client moves its association from one AP to another. In standard Wi-Fi, **the client decides** when and where to roam. The network can only influence the client through assistance mechanisms. Roam latency has several components:

$$T_{roam} = T_{trigger} + T_{scan} + T_{auth} + T_{reassoc} + T_{key}$$

where $T_{trigger}$ is the time to detect the need to roam, $T_{scan}$ is the channel scanning time, $T_{auth}$ and $T_{reassoc}$ are the 802.11 authentication and (re)association exchanges, and $T_{key}$ is the security key establishment time (for example 802.1X/EAP exchange plus the four-way handshake). Optimizing roaming means minimizing each term.

**Typical contributions (indicative, highly implementation-dependent):**

| Component | Without Optimization | With Optimization |
| --- | --- | --- |
| Trigger | Hundreds of ms to seconds (client waits for low RSSI) | Tuned threshold, 802.11v steering |
| Scan | 100–several hundred ms across many channels | Short channel list, 802.11k neighbor report |
| Authentication and key | 100s of ms (full 802.1X) | Tens of ms (802.11r FT or OKC) |
| Reassociation | Few ms to tens of ms | Few ms to tens of ms |

**Roaming standards**

- **802.11k (Radio Resource Measurement):** The AP supplies a neighbor report listing candidate APs and channels. The client scans only those channels, which shortens $T_{scan}$.
- **802.11v (BSS Transition Management):** The AP can suggest (or, in some implementations, request) that a client move to a better AP. It is advisory, and clients may ignore it.
- **802.11r (Fast BSS Transition, FT):** Pre-derives keys through a key hierarchy (PMK-R0 / PMK-R1) so that reassociation does not require a full 802.1X exchange. FT works over-the-air or over-the-distribution-system (DS), and FT-PSK and FT-802.1X key management suites exist. Mixed 802.11r and non-r clients on one SSID have caused compatibility problems on some older clients, so verify behavior with the actual client hardware.
- **Opportunistic Key Caching (OKC) and PMK caching:** Alternatives to 802.11r commonly used with 802.1X. OKC is vendor-dependent in interoperability.
- **Protected Management Frames (802.11w):** Protect disassociation and deauthentication frames. Test their interaction with roaming on legacy clients.

```mermaid
sequenceDiagram
    participant C as Client (AGV)
    participant A1 as AP1 (current)
    participant A2 as AP2 (target)
    C->>A1: Neighbor Report Request (802.11k)
    A1-->>C: Neighbor Report (candidate APs and channels)
    A1->>C: BSS Transition Management Request (802.11v)
    C->>A2: Probe on short channel list (if needed)
    C->>A2: FT Authentication (802.11r, over-the-air)
    A2-->>C: FT Authentication Response
    C->>A2: Reassociation Request (with FT elements)
    A2-->>C: Reassociation Response
    Note over C,A2: Data transfer resumes on AP2
```

**Why roaming problems occur**

- **Sticky clients.** Many clients hold their current AP until the signal is very poor (for example below −75 to −80 dBm), long after a better AP is available. The result is low data rates, retries, and high airtime use.
- **Premature or ping-pong roaming.** Aggressive thresholds and overlapping cells with similar signal levels cause repeated transitions and disruption.
- **Long scans.** Clients scanning dozens of channels, including DFS channels with passive-only scanning, take much longer to find candidates.
- **Slow authentication.** Full 802.1X/EAP exchanges with a distant RADIUS server add hundreds of milliseconds or more.
- **Asymmetric power.** The client believes the AP is strong because the AP transmits at high power, while the AP cannot hear the client.
- **Inconsistent configuration.** Mismatched SSID, security, VLAN, QoS, or mobility-domain settings between APs break fast roaming or cause traffic drops.
- **Layer 3 boundaries.** If APs on different subnets lack mobility anchoring or tunneling, the client's IP address may change after a roam, breaking sessions.

**Example**

An AGV travels at 2 m/s through a 10 m overlap region between two cells. It spends

$$t_{overlap} = \frac{10\ \text{m}}{2\ \text{m/s}} = 5\ \text{s}$$

in the overlap. A 50 ms FT roam uses 1% of that window. A full 802.1X re-authentication of 400 ms uses 8% and may exceed application timeouts or safety watchdog limits. At 5 m/s the overlap time drops to 2 s, and cell geometry or overlap must be increased accordingly. Actual values depend on client driver behavior, scanning, and AP implementation, so test with the real client.

### Roaming Design for Mobile Clients

**Layer 2 versus Layer 3 design**

- **Single Layer 2 domain/VLAN for mobile clients:** The simplest approach. The client keeps its IP address across roams, and no mobility tunneling is needed. The tradeoff is a larger broadcast domain, which should be limited with multicast/broadcast filtering and careful segmentation.
- **Layer 3 roaming with anchor/tunnel:** Controllers or cloud-managed architectures can tunnel traffic back to an anchor, preserving the client's IP across subnets. This adds latency and a failure dependency, so test behavior under failover.

**Controller and architecture options**

| Architecture | Characteristics | Industrial Consideration |
| --- | --- | --- |
| Controller-based (centralized) | Central policy, RRM, and mobility | Controller is a dependency; plan redundancy |
| Distributed / controller-less | APs coordinate roaming and keys among themselves | Resilient to uplink loss, with fewer central dependencies |
| Cloud-managed | Simple management and analytics | Verify local data-path survivability if the WAN is down |
| Mesh / wireless backhaul | Reduces cabling | Adds hops, latency, and shared airtime |
| Client-bridge / "workgroup bridge" (WGB) | Connects wired devices or vehicle equipment to the WLAN | Roaming performance depends on WGB firmware and configuration |

**Client-side tuning (where supported)**

- Restrict the scan list to the deployed channels.
- Set the roam trigger threshold (RSSI or SNR) so roaming begins while the current signal is still adequate. Typical starting points are in the −65 to −72 dBm range, depending on cell design.
- Set a roam hysteresis, so that the candidate AP must be better by a configured margin (for example 6–10 dB) to avoid ping-pong.
- Enable 802.11k/v/r only after confirming that the client driver implements them correctly.
- Disable unnecessary background scanning during time-critical operation if the client allows it, since scanning interrupts data flow.
- Disable power-save features on latency-critical clients, or tune them carefully.

**AP-side tuning**

- Disable low legacy data rates (1, 2, 5.5, 11 Mbps, and often 6/9 Mbps) where client compatibility allows. This forces clients to roam sooner and reduces management airtime.
- Configure a minimum RSSI or "client load balancing" threshold carefully. Forcing disassociation of clients can cause application interruptions.
- Reduce the number of SSIDs, since each adds beacon overhead. A small number (often three or fewer) is a common guideline.
- Match EDCA/WMM, DSCP-to-UP mapping, and VLAN settings across all APs on a route.
- Tune beacon interval and DTIM in line with client power-save needs and roaming discovery time.

### Quality of Service

**EDCA Access Categories (default parameters for OFDM PHYs):**

| Access Category | Typical Use | AIFSN | CWmin | CWmax |
| --- | --- | --- | --- | --- |
| AC_VO | Voice | 2 | 3 | 7 |
| AC_VI | Video | 2 | 7 | 15 |
| AC_BE | Best effort | 3 | 15 | 1023 |
| AC_BK | Background | 7 | 15 | 1023 |

Map time-sensitive control or telemetry traffic to AC_VI or AC_VO using DSCP markings (for example EF or CS5/CS6 mapped to appropriate 802.11 User Priority values), and keep bulk traffic in AC_BE/AC_BK. Verify the DSCP-to-UP mapping end to end across APs, controllers, and switches, since inconsistent mappings are a frequent cause of QoS failure. Mapping everything to a high priority defeats the purpose of QoS and increases contention.

For Wi-Fi 6 and Wi-Fi 7 deployments, scheduled mechanisms such as OFDMA, Target Wake Time (TWT), and Restricted TWT (R-TWT, Wi-Fi 7) can reduce contention for many small devices. Their benefit depends on both AP and client implementation, which varies by vendor and firmware.

### Site Survey Methodology

A site survey measures the actual RF environment and the performance of the actual or representative equipment. Predictive models cannot capture all industrial RF behavior, so measurement is essential.

```mermaid
flowchart TD
    A["Site Survey Types"] --> B["Predictive (software model)"]
    A --> C["Pre-deployment / AP-on-a-stick"]
    A --> D["Spectrum analysis"]
    A --> E["Post-deployment validation"]
    E --> F["Passive survey"]
    E --> G["Active survey"]
    E --> H["Roaming / mobility test"]
    E --> I["Application and capacity test"]
```

### Predictive Survey

A predictive survey uses a floor plan or 3D model with assigned attenuation values for walls, floors, racking, machinery, and glass to simulate coverage and interference.

**Workflow**

1. Import a scaled floor plan (CAD or image) and set the scale accurately.
2. Define materials and heights (ceiling, racking, large machinery). Include inventory conditions, because full racks attenuate more than empty ones.
3. Select target client radio parameters (standard, band, MIMO, transmit power, antenna gain) rather than the AP defaults.
4. Place APs and select antennas, mounting heights, channels, widths, and power.
5. Evaluate heatmaps for primary signal strength, SNR, secondary coverage (for roaming), co-channel interference, channel overlap, and capacity per AP.
6. Iterate to meet design targets.

**Limitations.** Attenuation values are estimates, and dynamic obstructions (vehicles, cranes, stock levels) are not represented well. Treat predictive output as a starting point, not as validation.

### Pre-Deployment (AP-on-a-Stick) Survey

An AP-on-a-stick (APoS) survey mounts a real AP, with the intended antenna, at the planned mounting height on a temporary pole, mast, or lift. A surveyor measures signal at representative points with a survey adapter or the real client.

**Steps**

1. Place the AP at a candidate location and height with the planned power, channel, and antenna.
2. Measure RSSI, SNR, noise, and neighbor APs at locations along the area and routes, including worst-case spots (behind machinery, between racks, near doors).
3. Record the distance at which target thresholds are reached to calibrate the predictive model's attenuation parameters.
4. Repeat for several candidate locations in difficult areas, and refine the AP count and layout.

APoS surveys are particularly valuable in new, unusual, or RF-hostile areas such as tunnels, steel mills, and high-bay warehouses with dense racking.

### Spectrum Analysis

A spectrum analyzer shows all RF energy in the band, not just 802.11 signals. It identifies non-Wi-Fi interference sources such as microwave ovens, Bluetooth, video links, cordless equipment, industrial heating, and faulty electrical equipment.

**What to capture**

- **Duty cycle and utilization** per channel (how busy the channel is over time).
- **Persistent narrowband interferers** versus bursty ones.
- **Noise floor** per channel across the survey area, and variation over a production cycle.
- **Time dependence.** Run captures across shifts, since interference may appear only when particular machinery operates.

The result informs channel selection, the exclusion of problem channels, and whether interferers should be relocated, shielded, or replaced.

### Post-Deployment Validation Survey

After installation, validate that the actual network meets the design targets.

**Passive survey.** The survey adapter listens on all channels (without associating) and records signal strength, noise, and the identity of every AP heard, at many points. It validates:

- Primary coverage (strongest AP above the target, for example −65 to −67 dBm).
- Secondary coverage (a second AP above, for example, −72 dBm) for roaming and redundancy.
- Co-channel interference (same-channel APs below roughly −85 dBm).
- Channel overlap and rogue or neighbor networks.
- SNR across the area.

**Active survey.** The survey client associates to the production SSID and runs traffic. It measures:

- Association and roaming behavior.
- Data rates, retry counts, and packet loss.
- Throughput (uplink and downlink) and latency.
- Behavior of QoS and security (authentication time, DHCP, DNS, gateway reachability).

**Roaming / mobility test.** Move the real client (for example mounted on the AGV or handheld) along its full route at operating speed, with continuous ping or application traffic.

- Record the roam events, the target APs, and the interruption time (the largest gap in successful pings or application packets).
- Test in both directions, and under different load conditions.
- Repeat across several client units, since driver and firmware differences cause variation.

```bash
# Example: continuous latency probe from a mobile client (Linux) during a roam test
# -D prints timestamps, -i sets the interval; a gap in replies indicates interruption.
ping -D -i 0.02 192.0.2.10 | tee roam_test.log

# Example: log association events and signal while moving
iw event -t                                # kernel wireless events (associate, disconnect)
watch -n 0.5 "iw dev wlan0 link | grep -E 'Connected|signal|bitrate'"
```

**Output**

Illustrative (not measured) fragment of a roam test log, showing a gap during a transition:

```text
[1727800000.100] 64 bytes from 192.0.2.10: icmp_seq=210 ttl=63 time=4.1 ms
[1727800000.120] 64 bytes from 192.0.2.10: icmp_seq=211 ttl=63 time=3.9 ms
[1727800000.220] 64 bytes from 192.0.2.10: icmp_seq=216 ttl=63 time=18.7 ms
```

Here sequence numbers 212 to 215 are missing, representing about 100 ms of interruption around the roam. The acceptance threshold depends on the application.

**Application and capacity test.** Generate representative traffic (for example with `iperf3`), including many concurrent clients if possible, and measure latency, jitter, and loss with the production QoS settings.

```bash
# UDP test at a fixed rate with 200-byte datagrams, reporting jitter and loss
iperf3 -c 192.0.2.10 -u -b 2M -l 200 -t 60 --get-server-output

# Reverse direction (server to client) to test downlink
iperf3 -c 192.0.2.10 -u -b 2M -l 200 -t 60 -R
```

### Survey Tools and Measurements

| Tool Class | Purpose | Examples of Capability |
| --- | --- | --- |
| Survey software | Predictive modeling, heatmaps, reporting | Floor-plan import, material libraries, AP simulation |
| Survey adapter / sensor | Accurate multi-channel measurement | Dedicated passive scanning, supports bands including 6 GHz where equipped |
| Spectrum analyzer | Non-802.11 interference | Duty cycle, waterfall/spectrogram, interferer classification |
| Packet capture (monitor mode) | Frame-level analysis of roaming, retries, management traffic | Radiotap headers, retry bits, rate information |
| Throughput / latency tools | Active performance | `iperf3`, `ping`, application probes |
| AP and controller telemetry | Ongoing operational data | Client RSSI/SNR, retries, channel utilization, roam logs |

**Key metrics and how to read them**

| Metric | Meaning | Concern Threshold (indicative) |
| --- | --- | --- |
| RSSI | Received signal strength (dBm) | Below −70 dBm at the cell edge for latency-sensitive use |
| Noise floor | Background RF energy (dBm) | Above about −90 dBm in 20 MHz suggests interference |
| SNR | Signal minus noise (dB) | Below 20–25 dB |
| Retry rate | Fraction of frames retransmitted | Sustained above approximately 10% |
| Channel utilization | Airtime busy fraction | Sustained above approximately 50% |
| Data rate / MCS | Selected PHY rate | Persistently low MCS in mobile cells |
| Roam time | Interruption during transition | Above application tolerance |
| Packet loss / jitter | End-to-end quality | Above application tolerance |

Note that RSSI values from different adapters are not directly comparable, because each vendor scales and calibrates RSSI differently. Use the same survey adapter consistently, or one that approximates the real client's receive sensitivity, and where possible compare against the real client's reported signal.

**Packet capture analysis.** A monitor-mode capture reveals the detailed cause of roaming and performance problems.

```bash
# Put an interface into monitor mode on a chosen channel (Linux, example)
sudo ip link set wlan1 down
sudo iw dev wlan1 set type monitor
sudo ip link set wlan1 up
sudo iw dev wlan1 set channel 36 HT20

# Capture 802.11 management frames relevant to roaming
sudo tcpdump -i wlan1 -w roam.pcap \
  'type mgt and (subtype auth or subtype assoc-req or subtype reassoc-req or subtype reassoc-resp or subtype deauth or subtype disassoc)'
```

Examining the captured authentication, reassociation, and key-exchange frames shows whether FT was used, how long each stage took, and whether the client scanned excessively before moving.

### Acceptance Criteria and Reporting

Define measurable acceptance criteria *before* surveying, so that results are objective. Example set:

| Criterion | Example Threshold |
| --- | --- |
| Primary RSSI | ≥ −67 dBm throughout the defined area |
| SNR | ≥ 25 dB throughout the defined area |
| Secondary AP RSSI | ≥ −72 dBm on mobile routes |
| Co-channel interference | ≤ −85 dBm from same-channel APs |
| Retry rate | ≤ 10% under test load |
| Roam interruption | ≤ application-specific limit (for example 50–150 ms, depending on application) |
| Latency / jitter / loss | Within application limits for the stated load |
| Channel utilization | ≤ 50% at design load |

The final survey report should include: scope and method, equipment used, floor plans with heatmaps, channel and power tables, AP locations and mounting details, measured results versus criteria, roaming test records, identified issues with remediation, and recommendations. Retain the raw measurement data and configuration baselines for future comparison.

### Operations, Monitoring, and Re-Survey

Wireless performance changes as the environment changes (new machinery, rearranged racking, new neighbors, new client firmware). Plan for ongoing assurance.

- **Monitor continuously:** channel utilization, retry rates, client SNR, roam events and failures, DFS events, authentication failures, and rogue devices.
- **Baseline and alert:** capture baselines at acceptance and alert on deviations.
- **Change control:** treat AP configuration, firmware, and client driver updates as controlled changes, and test on a representative route before wide rollout. Roaming behavior can change with client firmware.
- **Periodic re-survey:** repeat validation after significant layout changes, new equipment, or growth in client density, and at regular intervals.
- **Security operations:** run wireless intrusion detection/prevention (WIDS/WIPS), keep certificates and credentials current, and apply patches promptly.
- **Redundancy:** provide redundant uplinks, power, controllers or management planes, and sufficient AP overlap so that a single AP failure does not create a coverage hole on critical routes.
- **Spare strategy:** keep spare APs, antennas, and cables of the same model and with pre-staged configuration for fast replacement.

### Security in Design

- Use **WPA3-Enterprise** (802.1X with EAP-TLS and certificate-based identity) where clients support it, or **WPA2-Enterprise** otherwise. Avoid WEP and TKIP.
- For headless devices, consider per-device or per-group keys (such as identity PSK or private PSK, depending on vendor support) instead of one shared network key.
- Enable **Protected Management Frames (802.11w)**, and confirm client compatibility, since they are required with WPA3 and in 6 GHz.
- Place authentication servers (RADIUS) close to APs or use local survivability options, so that authentication and fast roaming stay fast and work during WAN outages.
- Segment the WLAN with VLANs and firewalls aligned with IEC 62443 zones and conduits, treating the wireless access network as a lower-trust boundary toward control zones.
- Use client isolation where peer-to-peer traffic is not needed, and restrict multicast/broadcast.
- Detect and respond to rogue APs and unauthorized clients with WIDS/WIPS and regular RF audits.

### Troubleshooting Guide

| Symptom | Likely Causes | Diagnostic Approach |
| --- | --- | --- |
| Intermittent drops along an AGV route | Coverage gaps, sticky client, DFS events, asymmetric power | Passive survey plus roam test; check DFS logs and client scan list |
| High latency under load | Channel utilization too high, legacy rates, too many SSIDs, wide channels | Review utilization, retries, and rate sets; narrow channels, add APs |
| Frequent retries at good RSSI | Interference, hidden nodes, low SNR, multipath | Spectrum analysis; check noise floor; packet capture |
| Slow or failed roams | Full 802.1X on every roam, long scan lists, FT incompatibility | Capture reassociation exchange; enable FT/OKC; shorten channel list |
| Clients remain on a distant AP | Sticky client behavior, high AP power | Reduce AP power; raise minimum data rate; tune client roam threshold |
| Ping-pong between two APs | Similar signal levels, no hysteresis, aggressive thresholds | Adjust overlap and roam hysteresis |
| One-way communication | AP power much higher than client power | Match AP power to client uplink capability |
| Session breaks after roaming | IP address change across L3 boundary | Use a common VLAN or L3 mobility anchoring |
| Voice or control traffic mis-prioritized | DSCP-to-UP mapping errors, WMM disabled | Verify QoS end to end with packet capture |
| Outages at specific times | Intermittent interferer, radar events, scheduled machinery | Long-duration spectrum capture across shifts |

### Common Pitfalls

- **Designing from a coverage map alone.** A "green" RSSI heatmap does not prove capacity, low interference, or roaming performance.
- **Using AP defaults for client assumptions.** Always model with the *client's* power, antenna gain, and sensitivity.
- **Wide channels in dense plants.** They raise the noise floor and exhaust channel reuse.
- **Over-powered APs.** They increase co-channel interference and cause asymmetric links.
- **Enabling every roaming feature without testing.** Some clients mishandle 802.11r, 802.11k, or 802.11v. Test with each client model.
- **Dynamic RRM on mobile routes.** Automatic channel or power changes disrupt roaming.
- **Ignoring DFS risk.** Radar events can cause outages on critical routes.
- **Surveying with an empty facility.** Racking, inventory, and personnel change attenuation, so survey under representative conditions.
- **Skipping validation after changes.** Firmware, layout, and equipment changes alter behavior.
- **Assuming Wi-Fi is deterministic.** Keep hard real-time and safety-critical loops on wired or dedicated deterministic links, and use safety black-channel protocols.

### Hands-On Example: Roaming Configuration Reference

**Example**

An illustrative `hostapd` configuration for a Linux-based AP supporting 802.11r, 802.11k, and 802.11v on a 5 GHz non-DFS channel. Options, defaults, and driver support vary by hostapd version, driver, and hardware, so verify against the documentation for the specific platform. The key values below are placeholders and must be replaced.

```ini
# hostapd-roam.conf (illustrative example only)
interface=wlan0
driver=nl80211
ssid=PLANT-OT-AGV
country_code=US
ieee80211d=1
hw_mode=a
channel=36                    # non-DFS channel; static assignment for mobile routes
ieee80211n=1
ieee80211ac=1
wmm_enabled=1

# Security: WPA2-Enterprise with Fast Transition
wpa=2
wpa_key_mgmt=WPA-EAP FT-EAP
ieee80211w=1                  # PMF optional; use 2 (required) only if all clients support it
ieee8021x=1
auth_server_addr=192.0.2.50
auth_server_port=1812
auth_server_shared_secret=ChangeMe-Example

# 802.11r Fast BSS Transition (over-the-air)
ieee80211r=1
mobility_domain=4f57
ft_over_ds=0
nas_identifier=ap1.plant.example
r0kh=ff:ff:ff:ff:ff:ff * 000102030405060708090a0b0c0d0e0f
r1kh=00:00:00:00:00:00 00:00:00:00:00:00 000102030405060708090a0b0c0d0e0f

# 802.11k and 802.11v roaming assistance
rrm_neighbor_report=1
rrm_beacon_report=1
bss_transition=1

# Raise the minimum basic rate to reduce management airtime (rates in units of 100 kbps)
supported_rates=60 90 120 180 240 360 480 540
basic_rates=120 240
```

**Python helper: overlap time and roam budget**

```python
# Compute time spent in the overlap region and the fraction used by a roam.
def overlap_budget(overlap_m: float, speed_mps: float, roam_ms: float):
    t_overlap_s = overlap_m / speed_mps
    fraction = (roam_ms / 1000.0) / t_overlap_s
    return t_overlap_s, fraction

scenarios = [
    ("FT roam, 2 m/s",       10.0, 2.0,  50.0),
    ("Full 802.1X, 2 m/s",   10.0, 2.0, 400.0),
    ("FT roam, 5 m/s",       10.0, 5.0,  50.0),
    ("Full 802.1X, 5 m/s",   10.0, 5.0, 400.0),
]

for name, overlap, speed, roam in scenarios:
    t, f = overlap_budget(overlap, speed, roam)
    print(f"{name:<22} overlap={t:4.1f}s  roam uses {f*100:5.1f}% of overlap")
```

**Output**

```text
FT roam, 2 m/s         overlap= 5.0s  roam uses   1.0% of overlap
Full 802.1X, 2 m/s     overlap= 5.0s  roam uses   8.0% of overlap
FT roam, 5 m/s         overlap= 2.0s  roam uses   2.5% of overlap
Full 802.1X, 5 m/s     overlap= 2.0s  roam uses  20.0% of overlap
```

The fraction of overlap consumed is only one criterion. The roam must also complete *before* the signal on the current AP degrades below usable levels, so the roam trigger point and cell geometry matter as much as the roam duration.

### Key Points

**Key Points**

- Start from application requirements and the *client* radio characteristics, not from AP specifications or peak rates.
- Prefer many small, low-power cells with controlled overlap (about 15–20%), narrow (20/40 MHz) channels, and careful channel reuse.
- Match AP transmit power to the client's uplink capability to avoid one-way links, and keep static channel and power on mobile routes.
- Roaming latency is the sum of trigger, scan, authentication, reassociation, and key terms. Reduce each with tuned thresholds, 802.11k neighbor reports, 802.11v steering, and 802.11r or OKC.
- Clients, not APs, decide when to roam, so test every client model and firmware version on the real route.
- Use predictive surveys for planning, AP-on-a-stick and spectrum surveys for calibration, and passive, active, and roaming surveys for validation.
- Define quantitative acceptance criteria before surveying, and document results against them.
- Continue monitoring and re-survey after environmental, client, or firmware changes.
- Standard Wi-Fi provides statistical, not bounded, latency, so keep hard real-time and safety-critical control on wired deterministic links.

### Conclusion

Industrial Wi-Fi performance is determined less by the standard generation than by disciplined design and verification: right-sized cells, controlled channel and power plans, antennas matched to the geometry, and a roaming configuration tested with the actual clients along the actual routes. Site surveys, from predictive modeling through spectrum analysis to active roaming tests, convert assumptions into measured evidence, and acceptance criteria make that evidence objective. Because industrial RF conditions evolve, monitoring, change control, and periodic re-survey keep the network within its design envelope over its lifetime.

### Next Steps

**Related Topics**

- Wi-Fi 6/6E/7 features for industrial use (OFDMA, TWT, R-TWT, MLO)
- Antenna theory and RF propagation modeling for industrial sites
- Industrial private 4G/5G versus Wi-Fi for mobile robotics
- IEEE 802.1X, EAP-TLS, and certificate lifecycle management for OT wireless
- IEC 62443 zone and conduit design for wireless networks
- Wireless mesh and point-to-point backhaul for outdoor and mining environments
- Time-Sensitive Networking (TSN) and wireless integration
- Industrial protocol behavior over WLAN (PROFINET, EtherNet/IP, OPC UA, MQTT)
- Wireless intrusion detection and rogue AP management
- AGV/AMR fleet communication architecture and edge computing
- Hazardous-area (ATEX/IECEx) wireless equipment selection