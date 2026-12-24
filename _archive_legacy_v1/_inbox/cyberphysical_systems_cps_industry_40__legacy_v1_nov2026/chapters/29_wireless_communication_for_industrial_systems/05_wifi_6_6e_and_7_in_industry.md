## Wi-Fi 6, 6E, and 7 in Industry


### Overview

Wi-Fi is the most widely deployed wireless LAN technology in industrial facilities. It carries traffic for handheld terminals, autonomous mobile robots (AMRs), automated guided vehicles (AGVs), machine-vision cameras, augmented-reality (AR) maintenance tools, condition-monitoring gateways, and edge-to-cloud telemetry. Three IEEE 802.11 generations matter for Cyber-Physical Systems (CPS) and Industry 4.0:

- **Wi-Fi 6 (IEEE 802.11ax, HE: High Efficiency)** adds scheduled, multi-user channel access to the 2.4 GHz and 5 GHz bands. OFDMA, UL MU-MIMO, BSS coloring, and Target Wake Time (TWT) improve efficiency in dense, small-packet environments.
- **Wi-Fi 6E** is Wi-Fi 6 operating in the 6 GHz band (roughly 5.925–7.125 GHz, depending on region). It adds clean, wide, DFS-free spectrum and a WPA3-only security baseline.
- **Wi-Fi 7 (IEEE 802.11be, EHT: Extremely High Throughput)** adds 320 MHz channels, 4096-QAM, Multi-Link Operation (MLO), Multi-RU allocation, enhanced preamble puncturing, and Restricted TWT (rTWT) for latency-sensitive traffic.

Wi-Fi remains a contention-based, unlicensed-spectrum technology. It can provide high throughput and low *typical* latency, but it does not natively provide the bounded, deterministic latency of wired Time-Sensitive Networking (TSN) or scheduled cellular systems. A sound industrial design assigns each traffic class to the technology whose guarantees match its requirements.

**Key Points**

- Wi-Fi 6 improves efficiency under load rather than peak speed alone.
- Wi-Fi 6E adds spectrum and removes legacy-device interference. It does not change the PHY or MAC.
- Wi-Fi 7 targets latency tails and reliability through MLO, rTWT, and puncturing, in addition to throughput.
- Regulatory rules for 6 GHz differ by country. Verify local rules before design.

### Wi-Fi Generations at a Glance

| Attribute | Wi-Fi 5 (802.11ac) | Wi-Fi 6 (802.11ax) | Wi-Fi 6E (802.11ax + 6 GHz) | Wi-Fi 7 (802.11be) |
| --- | --- | --- | --- | --- |
| Bands | 5 GHz | 2.4, 5 GHz | 2.4, 5, 6 GHz | 2.4, 5, 6 GHz |
| Max channel width | 160 MHz | 160 MHz | 160 MHz | 320 MHz (6 GHz) |
| Max modulation | 256-QAM | 1024-QAM | 1024-QAM | 4096-QAM |
| Max spatial streams | 8 | 8 | 8 | 16 |
| OFDM subcarrier spacing | 312.5 kHz | 78.125 kHz | 78.125 kHz | 78.125 kHz |
| Multi-user features | DL MU-MIMO | DL/UL OFDMA, DL/UL MU-MIMO | Same as Wi-Fi 6 | Same, plus Multi-RU, MLO |
| Theoretical max PHY rate | ~6.9 Gbps | ~9.6 Gbps | ~9.6 Gbps | ~46 Gbps |
| Latency-oriented features | None | TWT | TWT | Restricted TWT, MLO |
| Security baseline | WPA2 typical | WPA3 via certification | WPA3 and PMF mandatory in 6 GHz | WPA3 |

Theoretical maximum rates assume the maximum number of spatial streams, which most industrial clients do not support. Typical industrial clients are 1×1 or 2×2.

### Industrial Requirements and Where Wi-Fi Fits

Industrial wireless differs from enterprise Wi-Fi in its requirements:

- **Latency and jitter:** the 99th-percentile and worst-case latency matter more than the mean.
- **Reliability:** control loops and safety functions tolerate few lost or late frames.
- **Mobility:** AGVs, AMRs, and handhelds roam continuously between access points (APs).
- **Density:** many small-payload devices (sensors, tags, scanners) contend for airtime.
- **RF environment:** metal surfaces cause strong multipath, and welding, motors, and variable-frequency drives add interference.
- **Lifecycle:** industrial clients often stay in service 5–10+ years, so mixed-generation client fleets are normal.
- **Security and segmentation:** networks must align with IEC 62443 zones and conduits.

**Typical suitable workloads**

- AMR/AGV fleet communication and telemetry
- Handheld scanners, tablets, and wearable terminals
- Machine-vision and video analytics backhaul
- AR/VR-assisted maintenance and remote expert support
- Wireless sensor and gateway aggregation (non-hard-real-time)
- Supervisory data (OPC UA, MQTT, Modbus TCP) and soft-real-time traffic

**Workloads that generally need other technologies**

- Servo and motion-control loops with cycle times of roughly 1 ms or below (wired TSN, PROFINET IRT, EtherCAT)
- Functional-safety signals where the safety layer cannot tolerate unbounded wireless delay. Safety protocols using the *black channel principle* (IEC 61784-3) treat the transport as untrusted and detect errors end-to-end, but watchdog timeouts must still be sized for wireless delay behavior.

### Wi-Fi 6 (IEEE 802.11ax) Mechanisms

#### OFDMA and Resource Units

Orthogonal Frequency Division Multiple Access (OFDMA) divides a channel into **Resource Units (RUs)**, each a group of OFDM subcarriers (tones) assigned to a different station within the same transmission. Earlier Wi-Fi generations gave the whole channel to one station at a time.

| RU size (tones) | Approx. bandwidth | RUs per 20 MHz |
| --- | --- | --- |
| 26 | ~2 MHz | 9 |
| 52 | ~4 MHz | 4 |
| 106 | ~8 MHz | 2 |
| 242 | 20 MHz | 1 |
| 484 / 996 / 2×996 | 40 / 80 / 160 MHz | n/a |

For uplink OFDMA, the AP sends a **Trigger Frame** that allocates RUs. Stations then transmit simultaneously in a Trigger-Based (TB) PPDU, which removes per-station backoff and collisions among triggered stations. This matters most for industrial traffic composed of many small packets (typically tens to hundreds of bytes), where preamble and contention overhead dominate airtime.

**Example:** In a 20 MHz channel, nine 26-tone RUs can serve nine sensors in one transmission opportunity. A 26-tone RU has 24 data subcarriers, so its rate at MCS 11 (1024-QAM, rate 5/6, 1 spatial stream, 0.8 µs guard interval) is approximately:

$$\frac{24 \times 10 \times 5/6}{13.6\,\mu s} \approx 14.7\ \text{Mbps}$$

At MCS 0 it is about 0.88 Mbps. This is ample for sensor payloads and gives robust, low-SNR operation.

Uplink OFDMA Random Access (UORA) also lets unassociated or unscheduled stations contend for designated random-access RUs, which is useful for bursty event traffic.

#### MU-MIMO

Multi-User MIMO transmits spatially separated streams to (downlink) or from (uplink) several stations simultaneously. Wi-Fi 6 supports up to 8 users in downlink and uplink MU-MIMO. Uplink MU-MIMO device support arrived later in the certification program (Wi-Fi CERTIFIED 6 Release 2) [certification-program details may vary by version]. In metal-heavy environments, MU-MIMO gains depend on channel decorrelation between users and are often smaller than OFDMA gains for small packets [Inference].

#### BSS Coloring and Spatial Reuse

Each BSS (an AP and its associated stations) carries a **BSS Color**, a 6-bit identifier (values 1–63 in use) in the preamble. A station that detects a frame from a different color (an Overlapping BSS, OBSS) at low received power may ignore it and transmit concurrently. This is **spatial reuse**. The standard defines an adjustable OBSS Packet Detect threshold, with typical bounds of roughly −82 dBm to −62 dBm, and requires transmit power reduction when the threshold is raised. Behavior and tuning vary by vendor implementation. Spatial reuse can improve capacity in dense AP deployments such as warehouses, but poor color planning can cause collisions.

#### Target Wake Time (TWT)

TWT lets an AP and station negotiate scheduled wake periods:

- **Individual TWT:** a pairwise agreement between the AP and a station.
- **Broadcast TWT:** the AP advertises schedules for groups of stations.

For a battery-powered sensor reporting every 10 s with a 5 ms wake window, the radio duty cycle is:

$$D = \frac{T_{wake}}{T_{interval}} = \frac{5\ \text{ms}}{10\ \text{s}} = 0.05\%$$

TWT also reduces contention, because stations access the medium at planned times.

#### Modulation and Symbol Timing

802.11ax uses a 12.8 µs OFDM symbol (78.125 kHz spacing, four times longer than 802.11ac's 3.2 µs symbol) with guard intervals of 0.8, 1.6, or 3.2 µs. The longer symbol and guard interval improve tolerance of delay spread, which is common among reflective machinery. 1024-QAM raises peak rate but needs high SNR, so it is rarely sustained at the cell edge.

**Key Points**

- OFDMA is the main feature for small-packet industrial traffic.
- TWT helps battery sensors and reduces contention.
- Dual-band operation keeps 2.4 GHz available for long-range, low-rate legacy clients.

### Wi-Fi 6E: Extending Wi-Fi 6 into 6 GHz

#### Spectrum and Channel Plan

Wi-Fi 6E uses the same 802.11ax PHY and MAC in the 6 GHz band. The US opened 1200 MHz (5.925–7.125 GHz). The 20 MHz channel counts below follow the US channelization, which numbers channels differently from the raw bandwidth division.

| Region (example) | 6 GHz range | 20 MHz | 40 MHz | 80 MHz | 160 MHz | 320 MHz |
| --- | --- | --- | --- | --- | --- | --- |
| US (full band) | 5925–7125 MHz | 59 | 29 | 14 | 7 | 3 (Wi-Fi 7) |
| EU (lower 6 GHz) | 5945–6425 MHz | 24 | 12 | 6 | 3 | 1 (Wi-Fi 7) |

Regulatory status changes. Allocation of the upper 6 GHz range (6425–7125 MHz) has been contested between unlicensed and mobile use in several regions, and some countries have not opened the band to Wi-Fi at all [verify current local regulation before deployment].

#### Power Classes and Automated Frequency Coordination

6 GHz is shared with incumbents such as fixed microwave links and satellite uplinks. Regulators protect them through power classes rather than radar-style DFS:

- **Low Power Indoor (LPI):** indoor-only APs at reduced power, with no coordination database. Typical US limits are about 30 dBm EIRP for APs and a 5 dBm/MHz power spectral density (PSD). Client limits are lower [values vary by jurisdiction].
- **Very Low Power (VLP):** short-range, low-power devices, permitted indoors and outdoors in some regions.
- **Standard Power (SP):** higher power (about 36 dBm EIRP in the US), allowed only when an **Automated Frequency Coordination (AFC)** system confirms no incumbent interference at the AP's location. SP suits outdoor industrial sites such as yards, ports, and mines, and large open indoor halls [AFC availability varies by country].

**Industrial implications**

- LPI rules may restrict deployment on moving vehicles or in some outdoor installations, and some regimes require integrated (non-detachable) antennas. Whether LPI applies to indoor AGVs and AMRs depends on local interpretation [Unverified. Confirm with the regulator or a compliance specialist].
- Because 6 GHz has no DFS, there is no radar-triggered forced channel vacate or channel-availability-check delay. This is a significant reliability advantage for mobile assets over DFS channels in 5 GHz.

#### Security and Discovery Rules

- **WPA3 and Protected Management Frames (PMF) are mandatory** in 6 GHz. Legacy open networks must use Opportunistic Wireless Encryption (OWE), and WPA2-only, WEP, and TKIP are not permitted. Personal mode uses SAE with hash-to-element (H2E) password derivation. Enterprise mode uses 802.1X.
- **No legacy 802.11a/b/g/n/ac devices** operate in 6 GHz, so airtime is not consumed by slow legacy rates or protection mechanisms.
- **Discovery:** active probing on all 6 GHz channels is slow, so devices use out-of-band discovery through Reduced Neighbor Report (RNR) elements in 2.4/5 GHz beacons. Fast Initial Link Setup (FILS) discovery frames or unsolicited probe responses are sent on 6 GHz channels, and 15 **Preferred Scanning Channels (PSCs)**, every fourth 20 MHz channel (5, 21, 37, ...), speed up scanning.

#### Propagation

Free-space path loss (FSPL) increases with frequency. With distance $d$ in km and frequency $f$ in MHz:

$$FSPL(\text{dB}) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

At 50 m, FSPL is about 74.2 dB at 2437 MHz, 80.7 dB at 5180 MHz, and 82.2 dB at 6135 MHz, roughly 8 dB worse than 2.4 GHz. In industrial interiors, wall, rack, and machinery attenuation adds to this, and 6 GHz signals typically penetrate obstacles less effectively. Plan for higher AP density than a 2.4 GHz design [Inference. Verify with a site survey].

**Key Points**

- Wi-Fi 6E is a spectrum upgrade: clean, DFS-free, legacy-free channels.
- LPI/VLP/SP limits determine coverage, so verify regulation before design.
- Out-of-band discovery requires 2.4/5 GHz radios to remain in the deployment.

### Wi-Fi 7 (IEEE 802.11be) Mechanisms

Wi-Fi 7 builds on 802.11ax (same 78.125 kHz subcarrier spacing and 12.8 µs symbol). The Wi-Fi Alliance began certifying Wi-Fi 7 devices in early 2024.

#### 320 MHz Channels and 4096-QAM

Doubling the channel width to 320 MHz (available only in 6 GHz) and moving to 4096-QAM (12 bits per subcarrier) raise peak rates. Wider channels raise the noise floor and need contiguous clean spectrum, and 4096-QAM needs very high SNR, so the benefits appear mainly at short range with clean signals. Few industrial sites will sustain 320 MHz operation across a dense multi-AP floor [Inference].

#### Multi-Link Operation (MLO)

An MLO-capable device is a **Multi-Link Device (MLD)** that combines several radios on different bands or channels under one MAC identity. An AP MLD and a non-AP MLD (for example, an AMR) associate once and can use multiple links in parallel.

```mermaid
flowchart LR
    subgraph APMLD["AP MLD - single MLD MAC address"]
        A1["AP link 1 - 2.4 GHz"]
        A2["AP link 2 - 5 GHz"]
        A3["AP link 3 - 6 GHz"]
    end
    subgraph STAMLD["Non-AP MLD - for example an AMR"]
        S1["STA link 1"]
        S2["STA link 2"]
        S3["STA link 3"]
    end
    S1 <-->|"2.4 GHz"| A1
    S2 <-->|"5 GHz"| A2
    S3 <-->|"6 GHz"| A3
```

Operating modes are defined by whether a device can transmit on one link while receiving on another:

- **STR (Simultaneous Transmit and Receive):** independent link operation. It needs sufficient frequency separation or filtering and is the most capable and most expensive mode.
- **NSTR (Non-Simultaneous Transmit and Receive):** links are coupled when they are too close in frequency for simultaneous TX/RX.
- **eMLSR (enhanced Multi-Link Single Radio):** one radio listens on several links and switches to the one that wins access. This is low cost and suits constrained devices.
- **eMLMR (enhanced Multi-Link Multi-Radio):** radios can be aggregated onto one link for higher throughput.

MLO supports three usage patterns:

| Pattern | Benefit | Industrial relevance |
| --- | --- | --- |
| Aggregation across links | Higher throughput | Video, AR, bulk data |
| Link switching to the least-congested link | Lower latency tails | Mobile robots, handhelds |
| Duplication of frames across links | Higher reliability | Critical telemetry and alarms |

The standard defines the link-management mechanisms (including TID-to-link mapping, which assigns traffic categories to links), but the traffic-scheduling policy across links is vendor-implementation dependent. Real-world latency and reliability gains vary by implementation, and published results come largely from vendor and industry studies [Unverified. Validate with on-site measurements].

#### Multi-RU and Preamble Puncturing

- **Multi-RU:** an 802.11ax station gets a single RU. 802.11be lets the AP combine several RUs (within limits) for one station, which improves spectral efficiency when parts of a channel are unavailable.
- **Preamble puncturing:** the AP can transmit a wide channel while excluding an interfered 20 MHz subchannel (for example from narrowband interference or an overlapping BSS). A wide channel then stays usable despite partial interference, which is common near industrial equipment.

#### Restricted TWT (rTWT)

Restricted TWT extends TWT with *protected service periods* for latency-sensitive traffic. Member stations and the AP use the service period, and non-member stations are asked to refrain from transmitting. It is the closest air-interface mechanism in Wi-Fi to scheduled, TSN-like treatment, but it depends on other stations honoring the restriction and on the interference environment, so it does not provide a hard deterministic guarantee [Inference].

#### Scope Limits

Multi-AP coordination (coordinated beamforming, coordinated OFDMA, joint transmission) was largely deferred beyond the first release of 802.11be and is being developed in the follow-on 802.11bn (Wi-Fi 8, UHR: Ultra High Reliability) [feature split between releases may vary; verify current drafts].

**Key Points**

- MLO is the headline feature for mobility and latency tails.
- rTWT and puncturing target industrial reliability needs.
- Peak-rate gains (320 MHz, 4096-QAM) matter less than tail latency for most CPS traffic.

### PHY Rate Calculation

The PHY data rate for an OFDM-based Wi-Fi link is:

$$R = \frac{N_{SD} \cdot N_{BPSCS} \cdot R_c \cdot N_{SS}}{T_{DFT} + T_{GI}}$$

where $N_{SD}$ is the number of data subcarriers (234 / 468 / 980 / 1960 / 3920 for 20 / 40 / 80 / 160 / 320 MHz in 802.11ax/be), $N_{BPSCS}$ is the bits per subcarrier per stream (8 for 256-QAM, 10 for 1024-QAM, 12 for 4096-QAM), $R_c$ is the coding rate, $N_{SS}$ is the number of spatial streams, $T_{DFT}$ is the symbol duration (3.2 µs for 802.11ac, 12.8 µs for 802.11ax/be), and $T_{GI}$ is the guard interval.

**Example**

```python
def phy_rate_mbps(n_sd, bits, rate, n_ss, t_dft_us, gi_us):
    # bits per microsecond equals Mbps
    return n_sd * bits * rate * n_ss / (t_dft_us + gi_us)

cases = {
    "Wi-Fi 5, 80 MHz, 2SS, 256-QAM 5/6":   phy_rate_mbps(234, 8, 5/6, 2, 3.2, 0.4),
    "Wi-Fi 6, 80 MHz, 2SS, 1024-QAM 5/6":  phy_rate_mbps(980, 10, 5/6, 2, 12.8, 0.8),
    "Wi-Fi 6, 160 MHz, 2SS, 1024-QAM 5/6": phy_rate_mbps(1960, 10, 5/6, 2, 12.8, 0.8),
    "Wi-Fi 6, 160 MHz, 8SS, 1024-QAM 5/6": phy_rate_mbps(1960, 10, 5/6, 8, 12.8, 0.8),
    "Wi-Fi 7, 320 MHz, 2SS, 4096-QAM 5/6": phy_rate_mbps(3920, 12, 5/6, 2, 12.8, 0.8),
    "Wi-Fi 7, 320 MHz, 16SS, 4096-QAM 5/6": phy_rate_mbps(3920, 12, 5/6, 16, 12.8, 0.8),
}
for name, r in cases.items():
    print(f"{name}: {r:.1f} Mbps")
```

**Output**

```plaintext
Wi-Fi 5, 80 MHz, 2SS, 256-QAM 5/6: 866.7 Mbps
Wi-Fi 6, 80 MHz, 2SS, 1024-QAM 5/6: 1201.0 Mbps
Wi-Fi 6, 160 MHz, 2SS, 1024-QAM 5/6: 2402.0 Mbps
Wi-Fi 6, 160 MHz, 8SS, 1024-QAM 5/6: 9607.8 Mbps
Wi-Fi 7, 320 MHz, 2SS, 4096-QAM 5/6: 5764.7 Mbps
Wi-Fi 7, 320 MHz, 16SS, 4096-QAM 5/6: 46117.6 Mbps
```

These are PHY rates. Application throughput is lower because of MAC overhead, contention, and retransmissions, and is lowest for small packets. Expect a fraction of the PHY rate, and measure it rather than assuming it [behavior varies by implementation].

### Latency, Contention, and Determinism

#### Where Wi-Fi Latency Comes From

- Channel access (carrier sensing and random backoff)
- Collisions and retransmissions as stations increase
- Queuing delay at the AP and client
- Rate adaptation and low-MCS fallback at poor SNR
- Power-save wake delays
- Roaming interruptions
- External interference

#### EDCA Access Categories

Enhanced Distributed Channel Access (EDCA) prioritizes four traffic classes by assigning different arbitration interframe space numbers (AIFSN) and contention window (CW) ranges. Default parameters:

| Access Category | AIFSN | CWmin | CWmax |
| --- | --- | --- | --- |
| AC_VO (voice) | 2 | 3 | 7 |
| AC_VI (video) | 2 | 7 | 15 |
| AC_BE (best effort) | 3 | 15 | 1023 |
| AC_BK (background) | 7 | 15 | 1023 |

A first-order model for uncontended channel access time is:

$$T_{access} \approx T_{SIFS} + AIFSN \cdot T_{slot} + \frac{CW_{min}}{2} \cdot T_{slot}$$

With $T_{SIFS}=16\ \mu s$ and $T_{slot}=9\ \mu s$ in 5/6 GHz (SIFS is 10 µs in 2.4 GHz):

```python
SIFS, SLOT = 16, 9  # microseconds (5/6 GHz)
ac = {"AC_VO": (2, 3), "AC_VI": (2, 7), "AC_BE": (3, 15), "AC_BK": (7, 15)}
for name, (aifsn, cwmin) in ac.items():
    t = SIFS + aifsn * SLOT + (cwmin / 2) * SLOT
    print(f"{name}: {t:.1f} us mean uncontended access")
```

**Output**

```plaintext
AC_VO: 47.5 us mean uncontended access
AC_VI: 65.5 us mean uncontended access
AC_BE: 110.5 us mean uncontended access
AC_BK: 146.5 us mean uncontended access
```

This model ignores collisions. With $n$ contending stations and per-slot transmit probability $\tau$, a transmission collides with probability:

$$p = 1 - (1-\tau)^{n-1}$$

Each collision doubles the contention window, so latency tails grow quickly as station count rises. This is why OFDMA scheduling, rTWT, and station-count planning matter more than the mean access time.

#### Relationship to TSN

Wi-Fi cannot natively carry IEEE 802.1Qbv time-aware gating across the air interface. IEEE 802.1AS time synchronization can be carried over 802.11 using Timing Measurement procedures [accuracy depends on implementation]. For hard real-time flows, keep the control loop on wired TSN and use Wi-Fi for soft-real-time and supervisory traffic.

**Key Points**

- Design for p99 and p99.9 latency, not averages.
- Map OT traffic to the correct EDCA categories with consistent DSCP-to-UP mapping end to end.
- Limit station count per AP and channel for latency-critical cells.

### Mobility and Roaming

Mobile assets must hand over between APs without breaking application sessions.

- **IEEE 802.11k:** neighbor reports help clients scan efficiently.
- **IEEE 802.11v:** BSS Transition Management lets the network steer clients.
- **IEEE 802.11r (Fast BSS Transition):** pre-derives keys so reassociation avoids a full authentication exchange. Typical design targets are tens of milliseconds, but results vary by client driver, AP vendor, and EAP method.

Doppler shift for a client moving at speed $v$ is:

$$f_d = \frac{v \cdot f_c}{c}$$

At 2 m/s and 6.5 GHz, $f_d \approx 43$ Hz, which gives a coherence time of roughly $0.423/f_d \approx 10$ ms. Long frames on a fast-moving vehicle can therefore see a changing channel during one transmission, so keep frames short and use conservative MCS selection for mobile clients.

**Practical roaming guidance**

- Keep the AP cell overlap at about 15–20% so clients have a roam target before the signal degrades.
- Avoid "sticky client" behavior with minimum-RSSI roaming thresholds and 802.11v steering.
- With 6 GHz, scanning overhead falls when the AP advertises neighbors through RNR and the client scans PSCs first.
- MLO could in principle shorten roaming interruptions by keeping one link active while another re-establishes [Inference. Mechanisms are vendor-implementation dependent].
- Pin AMR fleets to a tested firmware and client-driver combination, because roaming behavior is highly driver-specific.

### Security Architecture

**Link layer**

- **WPA3-Enterprise** with 802.1X/EAP-TLS and per-device certificates is the preferred model for plant-floor devices. WPA3-Enterprise 192-bit mode exists for higher-assurance environments.
- **WPA3-Personal (SAE)** can serve constrained devices, but per-device credentials are not available, so limit it to isolated segments.
- **PMF (802.11w)** protects management frames against deauthentication-style attacks. It is mandatory in 6 GHz and strongly recommended elsewhere.
- **Wi-Fi Easy Connect (DPP)** provides scalable device onboarding without shared passwords.
- Use certification programs as a baseline: WPA3 has been required for Wi-Fi CERTIFIED 6 devices since mid-2020 [program requirements may change by version].

**Network layer**

- Map WLAN segments to IEC 62443 zones and conduits, and keep wireless traffic outside Purdue Level 0–1 control networks unless explicitly engineered.
- Terminate SSIDs in dedicated VLANs and enforce inter-segment traffic with firewalls and allow-lists.
- Place management planes (controller, cloud management) in a dedicated management VLAN with MFA.

**Monitoring**

- Run Wireless Intrusion Prevention (WIPS) or equivalent rogue-AP detection.
- Alert on evil-twin SSIDs, unexpected BSSIDs, and abnormal deauthentication rates.
- RF jamming and denial-of-service cannot be cryptographically prevented. Mitigate through spectrum monitoring, redundancy (wired fallback, MLO duplication), and physical-security controls.

**Key Points**

- Cryptography protects confidentiality and integrity, not availability.
- Treat Wi-Fi availability as an operational risk and design fallback paths.

### Design and Deployment

#### Site Survey

- **Predictive survey:** model coverage from floor plans, but metal racks and machinery make models unreliable without validation.
- **Passive/active survey:** measure RSSI, SNR, retries, and throughput with the actual client hardware.
- **Spectrum analysis:** identify non-Wi-Fi interferers (microwave heating, welding, wireless video links, other ISM devices).
- Repeat the survey after layout changes or major machinery installation.

#### Typical Design Targets

| Metric | Common design target |
| --- | --- |
| RSSI at cell edge | −65 to −67 dBm or better for real-time apps |
| SNR | ≥ 25 dB for higher MCS, higher for 4096-QAM |
| Channel utilization | Below ~50% for latency-sensitive cells |
| Retry rate | Below ~10% |
| Co-channel overlap | Minimized through channel and power plan |

These are common industry guidelines, not standards, and vary by vendor and application.

#### Channel Planning and Width

- **2.4 GHz:** only three non-overlapping 20 MHz channels (1, 6, 11 in most regions). Reserve it for legacy devices and long range.
- **5 GHz:** avoid DFS channels for mobile assets. A radar event forces a channel change and may cause a pause for the channel availability check.
- **6 GHz:** no DFS and many 20/40/80 MHz channels. Prefer it for latency-critical, high-density cells where clients support it.

Wider channels raise the noise floor. With noise figure $NF$ and bandwidth $B$:

$$N(\text{dBm}) = -174 + 10\log_{10}(B_{Hz}) + NF$$

```python
import math
def noise_floor_dbm(bw_mhz, nf_db=6):
    return -174 + 10 * math.log10(bw_mhz * 1e6) + nf_db

for bw in (20, 40, 80, 160, 320):
    print(f"{bw} MHz: {noise_floor_dbm(bw):.1f} dBm")
```

**Output**

```plaintext
20 MHz: -95.0 dBm
40 MHz: -92.0 dBm
80 MHz: -89.0 dBm
160 MHz: -86.0 dBm
320 MHz: -83.0 dBm
```

Each doubling of width costs about 3 dB of sensitivity. Many industrial cells perform better at 20–80 MHz with more APs than at 160/320 MHz with fewer. Use wide channels only where throughput demands justify them.

#### Hardware and Infrastructure

- Choose industrial-grade APs and antennas where needed: IP65/IP67 enclosures, extended temperature range, vibration resistance, and hazardous-area certification (ATEX/IECEx) where applicable.
- Use directional or sector antennas for aisles and long corridors, and omnidirectional antennas for open halls.
- Provision multi-gigabit uplinks (2.5/5/10GBASE-T), since Wi-Fi 6/7 APs can exceed 1 Gbps.
- Check PoE budgets (802.3at vs. 802.3bt), because tri-band Wi-Fi 7 APs often draw more power than older models.
- Use wireless mesh or point-to-multipoint backhaul (6 GHz or 5 GHz) only where cabling is impractical, and plan for the throughput cost of shared backhaul.

#### Protocols over Wi-Fi

Common industrial protocols over Wi-Fi include OPC UA, MQTT, Modbus TCP, EtherNet/IP (CIP), and non-isochronous PROFINET traffic. Isochronous real-time classes generally require wired transport.

### Technology Selection

```mermaid
flowchart TD
    A["Traffic requirement"] --> B{"Cycle time near or below 1 ms with hard determinism?"}
    B -- "Yes" --> C["Wired TSN, PROFINET IRT, EtherCAT"]
    B -- "No" --> D{"Wide-area mobility, licensed spectrum, or SLA needed?"}
    D -- "Yes" --> E["Private 5G NR or URLLC"]
    D -- "No" --> F{"High throughput or dense client count?"}
    F -- "Yes" --> G["Wi-Fi 6E or Wi-Fi 7 on 6 GHz"]
    F -- "No" --> H{"Battery sensors with low data rates?"}
    H -- "Yes" --> I["802.15.4, BLE, LoRaWAN, or Wi-Fi with TWT"]
    H -- "No" --> J["Wi-Fi 6 on 5 GHz"]
```

#### Comparison with Other Industrial Wireless Options

| Attribute | Wi-Fi 6/6E | Wi-Fi 7 | Private 5G NR | Wired TSN |
| --- | --- | --- | --- | --- |
| Spectrum | Unlicensed | Unlicensed | Licensed or locally licensed | Not applicable |
| Channel access | Contention, with scheduled UL OFDMA | Plus rTWT and MLO | Scheduled by base station | Time-scheduled (802.1Qbv) |
| Determinism | Statistical | Improved statistical | Scheduled, with URLLC features | Bounded |
| Mobility | Roaming (802.11k/v/r) | Same, plus MLO | Native handover | None |
| Cost and ecosystem | Low cost, very broad | Growing | Higher cost, still maturing | Mature |
| Typical role | General plant connectivity | High-throughput, latency-sensitive mobile | Wide-area mobile, SLA-driven | Hard real-time control |

Entries are general characterizations and vary by implementation and deployment.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 430" width="100%" role="img">
<title>Industrial Wi-Fi Reference Architecture (svg_diagram)</title>
<rect width="800" height="430" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Industrial Wi-Fi Reference Architecture (svg_diagram)</text>
<text x="100" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Field Devices (Wi-Fi clients)</text>
<text x="380" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Access Layer</text>
<text x="670" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Wired Core and OT/IT Boundary</text>
<rect x="20" y="68" width="160" height="44" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="100" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AMR / AGV (MLD client)</text>
<rect x="20" y="128" width="160" height="44" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="100" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Machine-vision camera</text>
<rect x="20" y="188" width="160" height="44" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="100" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Handheld terminal</text>
<rect x="20" y="248" width="160" height="44" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="100" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Sensor gateway (TWT)</text>
<rect x="20" y="308" width="160" height="44" rx="6" fill="#eef6ff" stroke="#2b5d8a" />
<text x="100" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AR maintenance headset</text>
<rect x="300" y="100" width="160" height="70" rx="6" fill="#e9f7ef" stroke="#1e7a4a" />
<text x="380" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">AP-1</text>
<text x="380" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2.4 / 5 / 6 GHz radios</text>
<rect x="300" y="250" width="160" height="70" rx="6" fill="#e9f7ef" stroke="#1e7a4a" />
<text x="380" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">AP-2</text>
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2.4 / 5 / 6 GHz radios</text>
<rect x="560" y="68" width="220" height="50" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="670" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">PoE Access Switch</text>
<text x="670" y="107" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2.5 / 5 / 10 GbE, 802.3bt</text>
<rect x="560" y="148" width="220" height="50" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="670" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Core Switch + WLC</text>
<text x="670" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">or cloud management</text>
<rect x="560" y="228" width="220" height="50" rx="6" fill="#fdecec" stroke="#a33a3a" />
<text x="670" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Industrial DMZ Firewall</text>
<text x="670" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Segmentation, 802.1X / RADIUS</text>
<rect x="560" y="308" width="220" height="50" rx="6" fill="#f4f4f4" stroke="#555555" />
<text x="670" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Edge Server / MES / SCADA</text>
<line x1="670" y1="118" x2="670" y2="148" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="198" x2="670" y2="228" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="278" x2="670" y2="308" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="460" y1="135" x2="560" y2="93" stroke="#555555" stroke-width="2" />
<line x1="460" y1="285" x2="560" y2="93" stroke="#555555" stroke-width="2" />
<line x1="180" y1="90" x2="300" y2="120" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="180" y1="150" x2="300" y2="135" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="180" y1="210" x2="300" y2="152" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="180" y1="270" x2="300" y2="270" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="180" y1="330" x2="300" y2="300" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<line x1="380" y1="172" x2="380" y2="248" stroke="#d9730d" stroke-width="2" marker-end="url(#arro)" />
<text x="388" y="214" font-family="Arial, sans-serif" font-size="11" fill="#d9730d">11k/v/r roaming</text>
<line x1="20" y1="388" x2="50" y2="388" stroke="#0a7c86" stroke-width="2" stroke-dasharray="6,4" />
<text x="58" y="392" font-family="Arial, sans-serif" font-size="11" fill="#333333">Wireless link</text>
<line x1="170" y1="388" x2="200" y2="388" stroke="#555555" stroke-width="2" />
<text x="208" y="392" font-family="Arial, sans-serif" font-size="11" fill="#333333">Wired Ethernet / PoE</text>
<line x1="350" y1="388" x2="380" y2="388" stroke="#d9730d" stroke-width="2" marker-end="url(#arro)" />
<text x="392" y="392" font-family="Arial, sans-serif" font-size="11" fill="#333333">Client roaming path</text>
</svg>

### Configuration and Verification Examples

The following Linux `hostapd` configuration is illustrative for a 6 GHz Wi-Fi 6E lab AP. Support depends on the chipset, driver, kernel, `hostapd` version, and local regulatory domain, and 6 GHz AP mode is not available on all hardware.

```ini
# Illustrative 6 GHz AP: PLANT-OT-6G (80 MHz, primary channel 37, a PSC)
interface=wlan0
driver=nl80211
country_code=US
ssid=PLANT-OT-6G
hw_mode=a
op_class=133
channel=37
ieee80211ax=1
he_oper_chwidth=2
he_oper_centr_freq_seg0_idx=39
he_bss_color=12
he_twt_responder=1
wmm_enabled=1

# WPA3 and PMF are mandatory in 6 GHz
wpa=2
wpa_key_mgmt=SAE
rsn_pairwise=CCMP
ieee80211w=2
sae_pwe=2
sae_password=CHANGE-ME-LAB-ONLY

# Wi-Fi 7 (requires a hostapd build with 802.11be support and a capable driver):
# ieee80211be=1
```

For production industrial networks, prefer WPA3-Enterprise (802.1X) over a shared SAE password.

Client-side verification on Linux:

```bash
iw reg get                                   # regulatory domain in effect
iw dev wlan0 link                            # current BSS, frequency, signal, bitrate
iw dev wlan0 scan | grep -E "SSID|freq|HE capabilities|EHT"   # capability fields (EHT output requires a recent iw)
```

### Operations and Troubleshooting

Monitor these metrics continuously and alert on percentile degradation:

| Metric | Why it matters |
| --- | --- |
| p50/p95/p99 latency per traffic class | Reveals contention and queuing tails |
| Retry rate and packet error rate | Indicates interference or poor SNR |
| Channel utilization by AP and band | Capacity and co-channel planning |
| MCS and rate distribution | Shows link quality and sticky clients |
| Roam events and roam duration | Mobility performance for AGVs/AMRs |
| Client count per AP and per radio | Density planning |
| Authentication failures and deauth rates | Security events and misconfiguration |

**Common problems and checks**

- **Intermittent AMR stalls:** check roaming thresholds, DFS events, client driver version, and power-save settings.
- **High latency at low utilization:** look for external interference, hidden nodes, or aggressive power-save.
- **6 GHz clients not connecting:** verify WPA3/SAE/H2E settings, PMF, regulatory domain, and PSC or RNR advertisements.
- **Throughput below expectation:** check channel width versus noise floor, client spatial streams, backhaul speed, and MAC overhead for small packets.

### Migration Strategy

1. **Inventory clients:** record Wi-Fi generation, bands, security support, firmware, and replacement cycles.
2. **Upgrade the infrastructure first.** Wi-Fi 6/6E/7 APs serve legacy clients, so an AP refresh can precede client replacement.
3. **Segment by capability:** place legacy devices on 2.4/5 GHz SSIDs and capable devices on 6 GHz.
4. **Raise the minimum data rate** (disable 1/2/5.5/11 Mbps in 2.4 GHz and consider a 12 or 24 Mbps basic rate) to stop slow clients from consuming airtime. Verify legacy device compatibility first.
5. **Pilot in one cell:** measure latency percentiles and roaming before plant-wide rollout.
6. **Specify requirements at procurement:** require WPA3, 802.11k/v/r, 6 GHz and MLO support (as needed), and a documented firmware lifecycle for new industrial clients.

### Common Pitfalls

- Treating peak PHY rate as expected application throughput.
- Using 160/320 MHz channels in dense cells and losing SNR and capacity.
- Using DFS channels for mobile assets.
- Assuming all clients support 6 GHz, MLO, or TWT. Client support is the usual bottleneck.
- Neglecting regulatory limits (LPI power, vehicle or outdoor restrictions) in 6 GHz.
- Depending on unlicensed Wi-Fi for hard real-time or safety-critical timing without a fallback.
- Ignoring non-Wi-Fi interference sources in 2.4 GHz.
- Skipping post-deployment validation after layout changes.

**Conclusion**

Wi-Fi 6 delivers efficiency gains for dense, small-packet industrial traffic through OFDMA, BSS coloring, and TWT. Wi-Fi 6E adds clean, DFS-free, WPA3-only spectrum that suits mobile assets and high-density cells. Wi-Fi 7 adds MLO, Multi-RU, puncturing, and Restricted TWT, which target tail latency and reliability. These improvements make Wi-Fi viable for more soft-real-time CPS workloads, but it remains a contention-based technology with statistical rather than guaranteed latency. Successful industrial deployments combine site-surveyed RF design, careful channel-width and power planning, segmented WPA3 security, tested roaming, client-capability planning, and a clear boundary between traffic that tolerates wireless variability and traffic that requires wired TSN or scheduled cellular transport.

**Related Topics**

- IEEE 802.11bn (Wi-Fi 8, Ultra High Reliability) and multi-AP coordination
- IEEE 802.11bf (Wi-Fi sensing) for presence and motion detection in plants
- IEEE 802.11ah (Wi-Fi HaLow) for long-range, low-power industrial sensors
- Private 5G (NR) and URLLC for industrial campuses
- IEEE 802.1 Time-Sensitive Networking (802.1AS, 802.1Qbv, 802.1CB)
- IEC 62443 zones and conduits for wireless segments
- WPA3-Enterprise, EAP-TLS, and certificate lifecycle management for OT devices
- Wireless site surveys and RF spectrum analysis for industrial environments
- OPC UA PubSub and MQTT over wireless networks
- Functional safety over wireless (black channel principle, IEC 61784-3)
- Wi-Fi coexistence with Bluetooth LE, IEEE 802.15.4, and LoRaWAN