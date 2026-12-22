## Industrial Wireless (WiFi, Bluetooth, cellular, 5G)


### Overview

Industrial wireless connects PLCs, remote I/O, drives, sensors, HMIs, mobile machines, and remote sites without fixed cabling. Four technology families cover most deployments:

- **Wi-Fi (IEEE 802.11):** unlicensed 2.4, 5, and 6 GHz wireless LAN. It offers high throughput over a shared, contention-based medium. It suits HMIs, mobile equipment, supervisory traffic, and carefully engineered cyclic I/O.
- **Bluetooth (Classic and Bluetooth Low Energy):** short-range 2.4 GHz personal-area networking. It suits commissioning, diagnostics, wearables, and battery-powered sensors.
- **Cellular (2G to 4G, LTE-M, NB-IoT):** licensed wide-area networks for remote sites, mobile assets, and telemetry.
- **5G NR:** licensed or shared spectrum, in public or private networks. It combines high throughput, device density, and low-latency options, with integration paths to Time-Sensitive Networking (TSN, the IEEE 802.1 toolset for deterministic Ethernet).

This reference covers RF fundamentals, each technology, selection, PLC integration (timeouts, safety, programming), security, validation, and troubleshooting.

**Key Points**

- Wireless adds loss, delay variation, and interruption modes that wired Ethernet largely avoids. PLC connection timeouts and watchdogs must be engineered for them.
- No wireless technology removes the need to keep safety functions and fast control loops local to the machine, unless the link is explicitly engineered, validated, and (for safety) certified.
- Wi-Fi is contention-based with probabilistic latency. Cellular and 5G use scheduled access, which improves predictability but adds operator and core-network dependencies.
- Link budget, fade margin, and interference management matter more than headline data rates.
- Wireless security is a design input. Use strong authentication, segmentation, and monitoring.

---

### Why Wireless in Industrial Automation

| Application | Typical Requirement | Common Choice |
| --- | --- | --- |
| Operator HMI tablets, mobile panels | 50 to 500 ms response | Wi-Fi |
| Engineering laptop access, local diagnostics | Interactive | Wi-Fi, Bluetooth LE |
| AGV/AMR fleets | 10 to 100 ms control exchange plus seamless roaming | Wi-Fi with fast roaming, private 5G |
| Cranes, shuttles, rotating tables (replacing slip rings and festoons) | 8 to 32 ms cyclic I/O, mobility | Industrial Wi-Fi, private 5G, proprietary radios |
| Retrofit sensors (temperature, vibration, level) | Seconds to minutes | Bluetooth LE, WirelessHART, NB-IoT, LoRaWAN |
| Remote RTUs/PLCs (pump stations, wellheads, tank farms) | Seconds to hours | LTE, LTE-M, NB-IoT, private LTE |
| Video, AR-assisted maintenance, vision | Tens of Mb/s | Wi-Fi 6/6E/7, 5G |
| Wireless e-stop, enabling devices | Bounded response with safety integrity | Dedicated safety-rated radios |
| Servo/motion control loops (sub-millisecond) | Hard real-time | Wired (not recommended wirelessly) |

**Drivers:** elimination of wear-prone cables and slip rings, mobility, retrofit economics, access to hazardous or remote areas, and lower installation cost in brownfield sites.

**Constraints:** shared or uncontrolled spectrum, fading and multipath, no physical access control to the medium, regulatory limits, and ongoing RF maintenance.

**Design principle:** Keep fast and safety-critical loops on a machine-resident PLC. Let wireless carry supervisory data, coordination, and non-critical I/O unless the link has been designed and validated for the required cycle time.

---

### RF Fundamentals for Industrial Engineers

#### Units

| Unit | Definition | Notes |
| --- | --- | --- |
| dB | $10\log_{10}(P_2/P_1)$ | Ratio. +3 dB is about ×2 and +10 dB is ×10 |
| dBm | $10\log_{10}(P/1\,\text{mW})$ | 0 dBm = 1 mW, 20 dBm = 100 mW, −70 dBm = 100 pW |
| dBi | Antenna gain relative to an isotropic radiator | Directional antennas concentrate energy |
| EIRP | $P_{tx}-L_{cable}+G_{ant}$ (dBm) | Regulatory limits are typically expressed as EIRP or conducted power |
| RSSI | Received signal strength indicator | Vendor-specific scale, so use it cautiously |
| SNR | Signal minus noise floor (dB) | Determines the usable modulation rate |

#### Free-Space Path Loss

$$FSPL_{dB}=20\log_{10}(d_{km})+20\log_{10}(f_{MHz})+32.44$$

At 2.4 GHz and 100 m: $-20+67.60+32.44\approx80.0$ dB. At 5.5 GHz and 100 m: $-20+74.81+32.44\approx87.3$ dB. Higher frequencies lose more energy over the same distance and are blocked more by obstacles.

#### Log-Distance Model for Industrial Floors

Factories contain metal machinery, racking, and moving vehicles, so free-space loss underestimates real loss:

$$PL(d)=PL(d_0)+10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right)+X_\sigma$$

Here $n$ is the path-loss exponent (2 in free space) and $X_\sigma$ is shadow fading (zero-mean random term). Industrial environments with heavy machinery are commonly modeled with $n$ of about 2.5 to 4 [Inference: site-specific, verify with a survey].

#### Link Budget

$$P_{rx}=P_{tx}+G_{tx}-L_{tx}-PL+G_{rx}-L_{rx}$$



$$FM = P_{rx}-S_{rx}$$

$FM$ is the fade margin, and $S_{rx}$ is the receiver sensitivity at the target data rate. Industrial designs commonly aim for 15 to 20 dB of margin above the sensitivity of the modulation rate actually needed [vendor and practitioner guidance varies].

**Example: Wi-Fi link budget with a path-loss exponent**

Given a 5.5 GHz link, 50 m, $n=3.0$, $d_0=1$ m:

- $PL(1\,\text{m})$ at 5.5 GHz is $20\log_{10}(0.001)+74.81+32.44=47.25$ dB
- $PL(50\,\text{m})=47.25+30\log_{10}(50)=47.25+50.97=98.2$ dB
- With $P_{tx}=20$ dBm, AP antenna 5 dBi, client antenna 3 dBi, 1 dB cable loss: $P_{rx}=20+5+3-1-98.2=-71.2$ dBm
- If the target modulation (for example 802.11n MCS 3 on 20 MHz, typical sensitivity about −74 dBm) is to keep 15 dB of margin, the design level is $-74+15=-59$ dBm
- The shortfall is about 12 dB. Path loss scales as $10\,n\log_{10}(d)$, so the required distance reduction is $10^{12/30}\approx2.5$. The AP should be about 20 m away, or more APs and better antennas are needed

#### Noise Floor and SNR

$$N_{dBm}=-174+10\log_{10}(B_{Hz})+NF_{dB}$$

For a 20 MHz channel and a 6 dB noise figure: $-174+73.0+6=-95$ dBm. At $P_{rx}=-71.2$ dBm, the SNR is about 23.8 dB.

#### Shannon Capacity Bound

$$C=B\log_2(1+SNR)$$

For $B=100$ MHz and $SNR=20$ dB (linear 100): $C\approx100\times10^6\times6.66\approx666$ Mb/s per spatial stream. This is a theoretical ceiling. Real links are lower because of coding, overhead, and implementation losses.

#### Fresnel Zone

Obstructions inside the first Fresnel zone degrade a link even when the direct line of sight is clear. At the path midpoint:

$$r_1\approx8.657\sqrt{\frac{D_{km}}{f_{GHz}}}\ \text{meters}$$

For 5.5 GHz and 100 m, $r_1\approx8.657\sqrt{0.1/5.5}\approx1.17$ m, so keep about 60% of that (0.7 m) clear. For 2.4 GHz and 1 km, $r_1\approx5.6$ m, and about 3.4 m should be kept clear.

#### Propagation Impairments

| Impairment | Description | Mitigation |
| --- | --- | --- |
| Multipath fading | Reflections from metal cause constructive and destructive combining | Antenna diversity, MIMO, OFDM, careful AP placement |
| Shadowing | Obstacles such as machines and racks attenuate the signal | Dense AP placement, mounting above obstacles |
| Doppler | Mobile clients shift received frequencies | Vendor-rated mobile profiles, limit speed or tune roaming |
| Co-channel interference | Same-channel APs share airtime | Channel planning, power tuning, 5/6 GHz usage |
| Adjacent-channel interference | Strong neighbors leak into nearby channels | Channel spacing, filters, antenna separation |
| External sources | Microwave ovens, welders, VFD noise, other radios | Spectrum analysis, channel selection, shielding |
| Hidden node | Two clients cannot hear each other but both reach the AP | RTS/CTS, better coverage, AP placement |

---

### Technology Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 460" width="720" height="460" role="img" aria-label="Industrial wireless technology positioning (svg_diagram)" font-family="sans-serif">
<title>Industrial Wireless Technology Positioning (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Industrial Wireless Technology Positioning (svg_diagram)</text>
<g stroke="currentColor" stroke-opacity="0.15" stroke-width="1">
<line x1="200" y1="60" x2="200" y2="360" /><line x1="320" y1="60" x2="320" y2="360" /><line x1="440" y1="60" x2="440" y2="360" /><line x1="560" y1="60" x2="560" y2="360" /><line x1="680" y1="60" x2="680" y2="360" />
<line x1="80" y1="60" x2="680" y2="60" /><line x1="80" y1="110" x2="680" y2="110" /><line x1="80" y1="160" x2="680" y2="160" /><line x1="80" y1="210" x2="680" y2="210" /><line x1="80" y1="260" x2="680" y2="260" /><line x1="80" y1="310" x2="680" y2="310" />
</g>
<line x1="80" y1="60" x2="80" y2="360" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="360" x2="680" y2="360" stroke="currentColor" stroke-width="2" />
<g font-size="11" fill="currentColor">
<text x="80" y="378" text-anchor="middle">1 m</text><text x="200" y="378" text-anchor="middle">10 m</text><text x="320" y="378" text-anchor="middle">100 m</text><text x="440" y="378" text-anchor="middle">1 km</text><text x="560" y="378" text-anchor="middle">10 km</text><text x="680" y="378" text-anchor="middle">100 km</text>
<text x="72" y="364" text-anchor="end">10 kb/s</text><text x="72" y="314" text-anchor="end">100 kb/s</text><text x="72" y="264" text-anchor="end">1 Mb/s</text><text x="72" y="214" text-anchor="end">10 Mb/s</text><text x="72" y="164" text-anchor="end">100 Mb/s</text><text x="72" y="114" text-anchor="end">1 Gb/s</text><text x="72" y="64" text-anchor="end">10 Gb/s</text>
</g>
<g fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5">
<rect x="200" y="245" width="120" height="65" rx="6" />
<rect x="257" y="110" width="120" height="100" rx="6" />
<rect x="377" y="110" width="147" height="100" rx="6" />
<rect x="440" y="260" width="120" height="100" rx="6" />
</g>
<g fill="currentColor" font-size="13" font-weight="bold" text-anchor="middle">
<text x="260" y="274">Bluetooth LE</text>
<text x="317" y="158">Wi-Fi</text>
<text x="450" y="158">LTE / 5G NR</text>
<text x="500" y="308">LTE-M / NB-IoT</text>
</g>
<g fill="currentColor" font-size="11" text-anchor="middle">
<text x="260" y="292">10 to 100 m</text>
<text x="317" y="176">30 to 300 m</text>
<text x="450" y="176">0.3 to 5 km</text>
<text x="500" y="326">1 to 10 km</text>
</g>
<text x="380" y="412" text-anchor="middle" font-size="12" fill="currentColor">Typical range (log scale)</text>
<text transform="translate(18,210) rotate(-90)" text-anchor="middle" font-size="12" fill="currentColor">Typical data rate (log scale)</text>
<text x="380" y="440" text-anchor="middle" font-size="11" font-style="italic" fill="currentColor">Indicative operating regions only; real values depend on configuration and environment.</text>
</svg>

| Attribute | Wi-Fi | Bluetooth LE | LTE / LTE Cat 1/4 | LTE-M / NB-IoT | 5G NR (public) | 5G NR (private) |
| --- | --- | --- | --- | --- | --- | --- |
| Spectrum | Unlicensed (2.4/5/6 GHz) | Unlicensed 2.4 GHz | Licensed | Licensed | Licensed | Licensed, shared, or local licenses |
| Range | 30 to 300 m per AP | 10 to 100 m (longer with Coded PHY, line-of-sight) | km | km, with deep coverage | Hundreds of m to km | Site-scale |
| Peak throughput | Hundreds of Mb/s to Gb/s | About 1 to 2 Mb/s | Tens to hundreds of Mb/s | NB-IoT: tens to low hundreds of kb/s; LTE-M: up to about 1 Mb/s | Hundreds of Mb/s to Gb/s | Same, configurable |
| Latency | Low ms typical, high tail without tuning | 7.5 ms to seconds (connection interval) | Tens of ms | LTE-M: tens to hundreds of ms; NB-IoT: seconds | Several ms to tens of ms | Low ms possible with tuning [Inference] |
| Access method | CSMA/CA (contention), optional scheduled in Wi-Fi 6/7 | Scheduled connection events | Scheduled | Scheduled | Scheduled | Scheduled with URLLC options |
| Determinism | Low to moderate (proprietary polling can raise it) | Low | Moderate | Low | Moderate to high | Highest among these [Inference: needs validation] |
| Power draw | Moderate to high | Very low | High | Very low (PSM/eDRX) | High | Moderate (RedCap lowers it) |
| Control/ownership | Plant owns | Plant owns | Carrier owns | Carrier owns | Carrier owns | Plant or operator-managed |
| Typical PLC use | HMI, mobile I/O, vision | Commissioning, sensors | Remote sites, routers | Telemetry sensors | Mobility, high-density | Mobile robots, I/O, TSN integration |

---

### Wi-Fi (IEEE 802.11)

#### Standards and Generations

| Amendment | Marketing Name | Bands | Notable Features | Theoretical PHY Peak |
| --- | --- | --- | --- | --- |
| 802.11a/b/g | (legacy) | 5 / 2.4 / 2.4 GHz | OFDM and DSSS | 54 Mb/s max |
| 802.11n | Wi-Fi 4 | 2.4, 5 GHz | MIMO, 40 MHz channels | Up to 600 Mb/s |
| 802.11ac | Wi-Fi 5 | 5 GHz | MU-MIMO (downlink), 80/160 MHz, 256-QAM | Multi-Gb/s |
| 802.11ax | Wi-Fi 6 / 6E | 2.4, 5, 6 GHz (6E) | OFDMA, uplink MU, BSS Coloring, Target Wake Time (TWT), 1024-QAM | About 9.6 Gb/s |
| 802.11be | Wi-Fi 7 | 2.4, 5, 6 GHz | Multi-Link Operation (MLO), 320 MHz channels, 4096-QAM, Restricted TWT | About 46 Gb/s |
| 802.11bn | Wi-Fi 8 (under development) | 2.4, 5, 6 GHz | Focus on ultra-high reliability and latency tail reduction | [Unverified: in development; features and timeline may change] |

PHY peaks are theoretical maxima under ideal conditions. Application-layer throughput is commonly 50 to 70% of the PHY rate or lower on shared channels.

#### Bands and Channels

| Band | Notes |
| --- | --- |
| 2.4 GHz | Three non-overlapping 20 MHz channels (1, 6, 11 in many regions). Crowded, with interference from Bluetooth, microwave ovens, and legacy devices. Longer range, worse capacity |
| 5 GHz | Roughly two dozen 20 MHz channels, depending on region. Some are subject to **Dynamic Frequency Selection (DFS)**: the AP must detect radar and vacate the channel. Typical rules involve a channel availability check of about 60 s and a non-occupancy period of about 30 min [regulation-dependent] |
| 6 GHz | Up to 1200 MHz in some regions and fewer in others. Wi-Fi 6E and later only. Requires WPA3 and the lowest-interference spectrum available. Power class (Low Power Indoor, Standard Power with automated frequency coordination, Very Low Power) and antenna restrictions vary by regulator [Unverified: verify local rules] |

DFS events can interrupt service for tens of seconds. In industrial cells, prefer non-DFS channels, or validate DFS behavior (including radar-false-positive rates) with a site test.

#### Medium Access and Why Latency Varies

Wi-Fi uses **CSMA/CA** (Carrier Sense Multiple Access with Collision Avoidance). A station that wants to transmit waits for the channel to be idle for an inter-frame space, then counts down a random backoff drawn from a contention window. Collisions double the window. Consequences:

- Latency has a random component that grows with the number of contending stations.
- Retransmissions at lower PHY rates consume more airtime, so a single weak client degrades everyone.
- There is no hard upper bound on delay in standard Wi-Fi, so any bound must be statistical and validated.

**EDCA (Enhanced Distributed Channel Access) / WMM** provides four access categories with default parameters (OFDM PHYs):

| Access Category | CWmin | CWmax | AIFSN |
| --- | --- | --- | --- |
| AC_VO (voice) | 3 | 7 | 2 |
| AC_VI (video) | 7 | 15 | 2 |
| AC_BE (best effort) | 15 | 1023 | 3 |
| AC_BK (background) | 15 | 1023 | 7 |

Control traffic should be mapped to a high-priority access category, but only through a consistent DSCP and 802.1p to WMM mapping end to end. The default mapping on many devices leaves industrial protocols in best effort. For reference, ODVA CIP QoS commonly defines DSCP 47 for scheduled I/O and 27 for explicit messages [Unverified: verify against the ODVA specification and device defaults].

**Power save:** clients in 802.11 power-save mode only wake on the DTIM beacon (commonly a multiple of a 102.4 ms beacon interval), which adds latency to downlink traffic. Disable power save on controllers and control-connected clients.

**Multicast and broadcast:** these frames are sent at a low basic rate, are not acknowledged, and are delayed until the DTIM beacon. Protocols depending on multicast (for example, EtherNet/IP multicast I/O or PROFINET discovery) are fragile over Wi-Fi.

#### Industrial Deployment Architectures

| Architecture | Description | Typical Use |
| --- | --- | --- |
| Infrastructure (BSS/ESS) | Fixed APs (autonomous, controller-based, or cloud-managed) with mobile clients | Plant-wide coverage |
| Workgroup bridge (WGB) | A client radio that bridges an Ethernet device or switch to the WLAN | Retrofitting wired PLCs and I/O on mobile machines |
| Point-to-point / point-to-multipoint bridge | Directional links with 802.11-based or proprietary radios | Fixed links between buildings or conveyors |
| Mesh | APs relay traffic wirelessly to a wired uplink | Hard-to-cable areas, with a latency cost per hop |
| Trackside / railed systems | Directional antennas or leaky feeders along a path | AGV paths, cranes, and shuttles |

Many vendors add industrial extensions: polling-based channel access (for example, Siemens iPCF, industrial Point Coordination Function), seamless or redundant roaming, and proprietary fast-handoff schemes (for example, Cisco Ultra-Reliable Wireless Backhaul). These can deliver more predictable behavior, but they are vendor-specific, depend on model and firmware, and are not interoperable with other vendors' clients [Unverified: figures and availability vary by product].

#### Roaming

When a mobile client moves between APs, it must find a new AP, authenticate, associate, and complete key exchange. Standards that reduce the gap:

| Standard / Feature | Role |
| --- | --- |
| 802.11r (Fast BSS Transition) | Pre-negotiates keys so reassociation avoids a full authentication exchange |
| 802.11k | Neighbor reports reduce scanning time |
| 802.11v | AP-assisted steering (BSS Transition Management) |
| PMK caching / Opportunistic Key Caching | Avoids full 802.1X re-authentication |

Typical orders of magnitude [Inference: vendor, security mode, and client dependent]:

- Full 802.1X re-authentication during a roam: hundreds of milliseconds to seconds
- Key caching or OKC: tens to roughly 100 ms
- 802.11r with a well-behaved client: tens of milliseconds

A client-driven scan-and-roam decision is often the weakest part. Many clients roam only when the signal is already poor, causing a long outage. Tune the client's roaming threshold and scanning behavior, and use dense AP coverage so the signal is strong at the handoff point.

#### Wi-Fi 6, 7, and Reliability Features

| Feature | Benefit for Industrial Traffic |
| --- | --- |
| OFDMA (Wi-Fi 6) | Carries many small packets from many clients in one scheduled transmission, which reduces contention overhead for small cyclic frames |
| Trigger-based uplink | The AP schedules client transmissions, which lowers random access delay |
| BSS Coloring | Improves spatial reuse in dense deployments |
| TWT (Target Wake Time) | Scheduled wake times save power for battery clients and organize access |
| Restricted TWT (Wi-Fi 7) | Protects latency-sensitive flows by reserving service periods |
| Multi-Link Operation (Wi-Fi 7) | Uses multiple bands concurrently for redundancy or load reduction [Inference: industrial client availability may be limited] |
| 802.11bn (Wi-Fi 8) | Targets reliability and latency tail [Unverified: in development] |

#### Wi-Fi and Industrial Protocols

| Protocol | Transport | Behavior Over Wi-Fi |
| --- | --- | --- |
| EtherNet/IP implicit (Class 1) I/O | UDP 2222 | Prefer unicast connections over multicast, since multicast is slow and unacknowledged on Wi-Fi. Explicit messaging uses TCP/UDP 44818 |
| PROFINET RT | Layer 2 (EtherType 0x8892) | Requires a bridge that passes Layer 2 frames transparently. Discovery (DCP) uses multicast. Use longer update times and larger watchdog factors, or a vendor-supported mechanism |
| Modbus TCP | TCP 502 | Works well. Tune TCP timeouts and application retries |
| OPC UA client/server | TCP 4840 | Works well. Reverse connect is useful when the server is behind NAT |
| OPC UA PubSub over UDP multicast | UDP multicast | Same multicast problems as above. Prefer broker-based (MQTT) transport |
| Siemens S7 communication | TCP 102 | Works, with timeout tuning |
| MQTT | TCP 1883 / TLS 8883 | Well suited to unreliable links |

PROFINET and EtherNet/IP are industrial Ethernet protocols that exchange cyclic I/O data between a controller and field devices at a configured update interval. If a configured number of updates is missed, the connection is declared lost and outputs go to their fail-safe state.

#### Airtime Budget

Airtime utilization is:

$$U=\sum_i f_i\,t_i$$

where $f_i$ is the frame rate of flow $i$ and $t_i$ is its total channel occupation per frame, including preamble, contention, payload, and acknowledgment.

**Example: Airtime utilization for cyclic I/O**

20 clients each exchange one frame every 20 ms in each direction, giving $20\times(50+50)=2000$ frames/s. If each small-frame exchange occupies about 250 µs of airtime [Inference: depends on PHY rate, preamble, and contention overhead], then $U=2000\times250\ \mu s=0.5$ s/s, or 50% utilization before any other traffic, retries, or neighboring networks. Contention delays rise sharply as utilization approaches saturation. Small frames are dominated by overhead, so a high PHY rate alone does not fix the problem.

#### Wi-Fi Design Rules

1. Design for the **weakest client**, not the access point. Use the client's real antenna gain and transmit power.
2. Aim for strong signal at every point of the path. A commonly cited design target is −67 dBm or better with adequate SNR for real-time traffic [vendor guidance varies].
3. Use 5 or 6 GHz for control traffic and reserve 2.4 GHz for legacy devices.
4. Limit the number of SSIDs, because each adds beacon overhead. Disable low legacy data rates (for example, 1, 2, 5.5, 11 Mb/s) so broadcasts and management frames use faster rates.
5. Use channel plans with at least one channel of reuse separation. Reduce AP transmit power on purpose, instead of maximizing it, to shrink cells.
6. Provide redundant AP coverage so a single AP failure does not leave a coverage hole.
7. Use industrial-rated hardware where needed (IP65/67, extended temperature, vibration resistance, M12 connectors, ATEX/IECEx or Class I Div 2 certification for hazardous areas).
8. Test with real traffic and real mobility paths. Do not rely on predictive models alone.

#### Configuration Examples

**Example: Lab access point with WPA3-Personal (hostapd)**

```text
# /etc/hostapd/hostapd.conf  (lab use only)
interface=wlan0
driver=nl80211
ssid=OT-LAB
country_code=US
hw_mode=a
channel=36
ieee80211n=1
ieee80211ac=1
wmm_enabled=1

# WPA3-Personal (SAE) with mandatory protected management frames
wpa=2
wpa_key_mgmt=SAE
ieee80211w=2
rsn_pairwise=CCMP
sae_password=Replace-With-A-Long-Random-Passphrase
```

**Example: Mobile client with 802.1X EAP-TLS and fast transition (wpa_supplicant)**

```text
# /etc/wpa_supplicant/wpa_supplicant.conf
ctrl_interface=/var/run/wpa_supplicant
update_config=1
# country=XX   (set the regulatory domain for the site)

network={
    ssid="PLANT-OT"
    key_mgmt=WPA-EAP FT-EAP
    ieee80211w=2
    eap=TLS
    identity="agv-017"
    ca_cert="/etc/certs/plant-ca.pem"
    client_cert="/etc/certs/agv-017.pem"
    private_key="/etc/certs/agv-017.key"
    # Scan faster when signal drops below -70 dBm, slowly otherwise
    bgscan="simple:5:-70:60"
}
```

**Example: Inspecting a link and measuring latency from a Linux client**

```text
iw dev wlan0 link
iw dev wlan0 station dump

# Jitter and loss over 10 minutes (small frames at a fixed rate)
iperf3 -c 10.20.0.10 -u -b 2M -l 200 -t 600

# Latency distribution at 20 ms intervals (requires root for sub-0.2 s intervals)
ping -i 0.02 -c 50000 10.20.0.10 | tail -n 3
```

**Output**

```text
Connected to 04:bd:97:aa:bb:cc (on wlan0)
	SSID: PLANT-OT
	freq: 5500
	signal: -58 dBm
	rx bitrate: 433.3 MBit/s VHT-MCS 9 80MHz short GI VHT-NSS 1
	tx bitrate: 390.0 MBit/s VHT-MCS 8 80MHz short GI VHT-NSS 1

50000 packets transmitted, 49987 received, 0.026% packet loss
rtt min/avg/max/mdev = 1.9/3.4/212.8/6.1 ms
```

(Illustrative output. The maximum round-trip time of 212.8 ms shows why average latency is a poor acceptance metric. Evaluate the tail.)

---

### Bluetooth

#### Variants

| Variant | Description |
| --- | --- |
| **Bluetooth Classic (BR/EDR)** | 79 channels of 1 MHz, frequency hopping, continuous connection. Used for audio and legacy serial profiles |
| **Bluetooth Low Energy (BLE)** | 40 channels of 2 MHz (3 advertising channels: 37, 38, 39; 37 data channels), designed for low power and intermittent data |
| **Bluetooth Mesh** | Managed-flooding mesh on top of BLE advertising, mainly for lighting and building automation |

BLE physical layers (PHYs) from Bluetooth 5.0 onward:

| PHY | Data Rate | Notes |
| --- | --- | --- |
| LE 1M | 1 Mb/s | Default |
| LE 2M | 2 Mb/s | Higher throughput, shorter range |
| LE Coded (S=2) | 500 kb/s | Forward error correction, longer range |
| LE Coded (S=8) | 125 kb/s | Longest range, lowest rate |

#### Version Highlights Relevant to Industry

| Version | Relevant Additions |
| --- | --- |
| 4.2 | LE Secure Connections (ECDH P-256 key exchange), larger data packets |
| 5.0 | LE 2M and Coded PHYs, advertising extensions |
| 5.1 | Direction finding (angle of arrival / departure) for asset location |
| 5.2 | Isochronous channels (LE Audio), enhanced attribute protocol |
| 5.3/5.4 | Connection and advertising efficiency, Periodic Advertising with Responses (PAwR) for large-scale sensor and tag networks |
| 6.0 | Channel Sounding for secure distance measurement [Unverified: product availability] |

#### Protocol Stack Essentials

- **GAP (Generic Access Profile)** defines roles: broadcaster, observer, peripheral, and central.
- **ATT/GATT** exposes data as services containing characteristics (values) and descriptors. A client reads, writes, or subscribes to a characteristic through notifications (unacknowledged) or indications (acknowledged).
- The default ATT MTU is 23 bytes and can be negotiated up to 517 bytes. Data Length Extension raises the link-layer payload to 251 bytes.
- The Bluetooth SIG defines standard services such as Environmental Sensing and Battery. It also defines an **Automation IO Service (AIOS)** for digital and analog I/O.

#### Throughput and Latency

The **connection interval** (7.5 ms to 4 s in 1.25 ms steps) sets the schedule at which two connected devices exchange data. Worst-case latency for a notification is on the order of one connection interval (more if slave latency is used).

$$\text{Throughput}\approx\frac{N_{pkts}\cdot L_{payload}\cdot8}{T_{ci}}$$

**Example: BLE throughput**

With $T_{ci}=7.5$ ms, 2 packets per connection event, and 244-byte payloads: $2\times244\times8/0.0075\approx520$ kb/s on the 1M PHY. The number of packets that actually fit per event depends on the controller, PHY, and acknowledgments.

#### Industrial Roles and Limits

| Use | Suitability |
| --- | --- |
| Commissioning and parameterization of devices with BLE | Good |
| Handheld or wearable operator interfaces | Good |
| Battery-powered condition-monitoring sensors (advertising or short connections) | Good |
| Asset and tool tracking, direction finding | Good (accuracy depends on environment) |
| Local diagnostic access, nameplate and log retrieval | Good |
| Cyclic control I/O | Poor (latency and determinism are insufficient) |
| Safety functions | Not appropriate unless a safety-rated implementation exists |

**Coexistence:** Bluetooth uses **adaptive frequency hopping (AFH)** to avoid occupied channels, but heavy 2.4 GHz Wi-Fi use still reduces reliability. Co-located radios on one machine need antenna separation or coexistence signaling.

#### Bluetooth Security

| Mechanism | Detail |
| --- | --- |
| LE Legacy Pairing | Weak, since it can be passively attacked. Avoid it |
| LE Secure Connections | ECDH P-256 key agreement with association models: Just Works (no MITM protection), Numeric Comparison, Passkey Entry, and Out-of-Band (OOB) |
| Security levels | Level 1: none. Level 2: unauthenticated encryption. Level 3: authenticated encryption. Level 4: authenticated LE Secure Connections with a 128-bit key |
| Practical controls | Require authenticated pairing (level 3 or 4), disable discoverability and advertising when not needed, use bonding with caution, patch stacks, and restrict which services are exposed |

Known classes of Bluetooth vulnerabilities (for example, key-negotiation downgrade attacks and stack implementation flaws) demonstrate the need for patching and for treating Bluetooth endpoints as part of the attack surface.

**Example: BLE gateway reading a sensor characteristic (Python, bleak)**

```python
import asyncio
import struct
from bleak import BleakClient

DEVICE_ADDRESS = "AA:BB:CC:DD:EE:FF"                       # On macOS, bleak uses a UUID instead
TEMP_CHAR_UUID = "00002a6e-0000-1000-8000-00805f9b34fb"    # GATT Temperature: sint16, 0.01 degC

def on_temperature(_, data: bytearray):
    (raw,) = struct.unpack("<h", data[:2])
    print(f"Temperature: {raw / 100:.2f} degC")
    # Forward to MQTT, OPC UA, or a PLC register from here

async def main():
    async with BleakClient(DEVICE_ADDRESS, timeout=20.0) as client:
        await client.start_notify(TEMP_CHAR_UUID, on_temperature)
        await asyncio.sleep(60)
        await client.stop_notify(TEMP_CHAR_UUID)

asyncio.run(main())
```

Library APIs and platform behavior vary by version and operating system.

---

### Cellular (LTE, LTE-M, NB-IoT)

#### Generations and IoT Categories

| Technology | Role | Notes |
| --- | --- | --- |
| 2G (GSM/GPRS/EDGE) | Legacy | Retired or being retired in many countries |
| 3G (UMTS/HSPA) | Legacy | Largely retired in many countries |
| 4G LTE (Cat 1, Cat 4, and higher) | General-purpose broadband and routers | Mature, widely available |
| LTE-M (Cat-M1) | Low-power wide-area with mobility and voice support | Up to about 1 Mb/s, tens to hundreds of ms latency [Inference] |
| NB-IoT (Cat-NB1/NB2) | Very low-power, deep coverage, fixed sensors | 180 kHz carrier, tens to low hundreds of kb/s, latency of seconds [Inference] |
| 5G NR | See the 5G section | eMBB, URLLC, RedCap, and more |

Network sunsets and band availability differ by country and carrier. Confirm supported bands and radio technologies with the carrier before selecting hardware [Unverified: regional].

NB-IoT and LTE-M use coverage-enhancement techniques (repetition) to reach basements and shielded locations. Reference maximum coupling loss figures are roughly 164 dB for NB-IoT, 156 dB for LTE-M, and 144 dB for LTE [typical, verify].

#### Architecture (4G)

```mermaid
flowchart LR
    PLC["PLC or RTU"] -- Ethernet or serial --> RTR["Cellular router or modem (UE)"]
    RTR -- "LTE radio" --> ENB["eNodeB"]
    ENB -- S1-U --> SGW["Serving Gateway"]
    ENB -- S1-MME --> MME["MME"]
    SGW -- S5 --> PGW["PDN Gateway"]
    MME --- HSS["HSS: subscriber data"]
    PGW -- "Private APN" --> VPN["Operator link or VPN to plant"]
    PGW -- "Public APN" --> INET["Internet"]
    VPN --> SCADA["SCADA, historian, MES"]
```

The **APN (Access Point Name)** selects which network a device's data session connects to. A **private APN** places devices on a dedicated operator-provided network that is reached from the enterprise through a VPN, leased line, or direct interconnect, so devices need not have publicly routable addresses.

#### Signal Quality Metrics

| Metric | Meaning | Rule-of-Thumb Ranges (LTE) |
| --- | --- | --- |
| RSRP | Reference signal received power (dBm) | Excellent ≥ −80, good −80 to −90, fair −90 to −100, poor < −100 |
| RSRQ | Reference signal received quality (dB) | Better than −10 is good; worse than −15 is poor |
| SINR | Signal-to-interference-plus-noise ratio (dB) | ≥ 20 excellent, 13 to 20 good, 0 to 13 fair, below 0 poor |

These are common field rules of thumb that vary by source and device.

The AT command `AT+CSQ` returns an index $n$ (0 to 31, or 99 for unknown), which maps to RSSI as:

$$RSSI_{dBm}=-113+2n$$

An index of 20 corresponds to −73 dBm. Index 31 means −51 dBm or better.

#### Remote Site Design Considerations

| Topic | Guidance |
| --- | --- |
| Addressing and NAT | Carrier-grade NAT often blocks inbound connections. Prefer device-initiated sessions (MQTT, OPC UA reverse connect, VPN tunnels) over inbound polling |
| Keepalives | Keep application and VPN keepalives shorter than the carrier's NAT idle timeout (operator-dependent, commonly tens of seconds to minutes) [Inference] |
| Protocols | Use TLS or VPN for Modbus TCP, DNP3, and IEC 60870-5-104, which are cleartext by default |
| Data efficiency | Use report-by-exception, deadbands, compression, and store-and-forward buffering during outages |
| Dual SIM and carrier diversity | Fail over between carriers to reduce single-operator risk |
| Router watchdogs | Configure ping-based connection checks with automatic modem or router restarts |
| Power | Size for peak transmit current. Battery or solar sites may need PSM and eDRX |
| Antennas | Use external, properly mounted antennas, and avoid placing them inside metal cabinets |

**LTE-M / NB-IoT power saving:**

- **PSM (Power Saving Mode):** the device sleeps and is unreachable for incoming traffic until it wakes. Design around device-initiated communication.
- **eDRX (extended Discontinuous Reception):** longer paging cycles (up to roughly 44 minutes for LTE-M and roughly 3 hours for NB-IoT) trade latency for battery life [Unverified: verify against current 3GPP limits and operator support].

PSM and eDRX are incompatible with PLC-style cyclic polling. Use push-based reporting.

**Example: Monthly data volume estimate**

An MQTT report of about 150 bytes of payload plus about 100 bytes of MQTT, TLS, TCP, and IP overhead, sent every 10 s:

- Messages per month: $6\times60\times24\times30=259{,}200$
- Data: $259{,}200\times250\ \text{B}\approx64.8$ MB per month, before handshakes, keepalives, and retransmissions

Report-by-exception with a deadband can reduce this by an order of magnitude or more, depending on process dynamics.

**Example: Modem diagnostics and bring-up (ModemManager and AT commands)**

```text
mmcli -L
mmcli -m 0
mmcli -m 0 --signal-setup=10
mmcli -m 0 --signal-get
mmcli -m 0 --simple-connect="apn=plant.private,ip-type=ipv4"

# Raw AT commands (3GPP-standard unless noted)
AT+CPIN?                          # SIM state
AT+CSQ                            # signal index
AT+CEREG?                         # LTE registration status
AT+C5GREG?                        # 5G registration status
AT+CGDCONT=1,"IP","plant.private" # define the PDP context / APN
AT+COPS?                          # current operator
AT+QENG="servingcell"             # Quectel-specific: serving cell detail
```

**Example: WireGuard tunnel from a remote cellular router to a plant gateway**

```text
[Interface]
PrivateKey = <router-private-key>
Address = 10.99.0.12/32

[Peer]
PublicKey = <plant-gateway-public-key>
Endpoint = vpn.plant.example:51820
AllowedIPs = 10.20.0.0/16
PersistentKeepalive = 25
```

`PersistentKeepalive` keeps the carrier NAT mapping alive so the plant side can send traffic to the router.

#### SIM Management

- Physical SIM form factors include 2FF, 3FF, 4FF, and the soldered MFF2 for harsh environments.
- eSIM (remote SIM provisioning) allows profile changes without physical access. GSMA specifications for IoT eSIM include SGP.32 [Unverified: adoption status varies by vendor and operator].
- Lock the SIM to the device (IMEI binding), use a SIM PIN, and restrict SMS-based management.

---

### 5G

#### Concepts and Terms

**5G NR (New Radio)** is the 3GPP radio interface for 5G. The 5G system (5GS) has a radio access network (RAN) and a 5G Core (5GC). The **gNB** is the 5G base station. The **UE** (user equipment) is the device-side radio, which in industrial settings is typically an industrial router, gateway, or module connected to a PLC by Ethernet.

**Service categories:**

| Category | Goal | Industrial Relevance |
| --- | --- | --- |
| eMBB (enhanced Mobile Broadband) | High throughput | Video, AR, large data |
| URLLC (Ultra-Reliable Low-Latency Communication) | High reliability, low latency | Motion, closed-loop process, AGV control |
| mMTC (massive Machine-Type Communication) | Very high device density | Sensors |
| RedCap (Reduced Capability, Release 17) | Simplified devices with reduced bandwidth and antennas | Industrial sensors, wearables, video [Inference: ecosystem still maturing] |

3GPP design targets for URLLC include a user-plane latency of about 0.5 ms each way and a reliability of 99.999% for small packets. These are radio-interface design targets, and end-to-end results in real plants are typically several milliseconds or more, depending on configuration [Inference].

#### Spectrum

| Range | Frequencies | Properties |
| --- | --- | --- |
| FR1 (sub-6 GHz) | About 410 MHz to 7.125 GHz | Good coverage and penetration. Most industrial deployments |
| FR2 (mmWave) | About 24.25 to 52.6 GHz (extended toward 71 GHz in later releases) | Very high capacity, short range, line-of-sight sensitive |

Common industrial bands include n77/n78 (about 3.3 to 4.2 GHz), n79 (about 4.4 to 5 GHz), n48 (CBRS, 3.55 to 3.7 GHz, United States), and n257/n258/n260 for mmWave. Private network spectrum models differ by country: local licenses (for example, a dedicated industrial block in some European countries and in Japan), shared access (for example, CBRS with a Spectrum Access System), or leased spectrum from a public operator [Unverified: regional rules change, so verify with the national regulator].

#### Numerology and Timing

NR scales its subcarrier spacing (SCS) with a numerology index $\mu$:

$$SCS=15\cdot2^{\mu}\ \text{kHz},\qquad T_{slot}=\frac{1}{2^{\mu}}\ \text{ms}$$

| $\mu$ | SCS | Slot Duration | Typical Band |
| --- | --- | --- | --- |
| 0 | 15 kHz | 1 ms | FR1 |
| 1 | 30 kHz | 0.5 ms | FR1 (common for 3.5 GHz TDD) |
| 2 | 60 kHz | 0.25 ms | FR1 / FR2 |
| 3 | 120 kHz | 0.125 ms | FR2 |

A slot has 14 OFDM symbols with normal cyclic prefix. Smaller slots reduce scheduling granularity and latency.

**TDD pattern effect.** A common FR1 TDD pattern is DDDSU (three downlink slots, one special slot, one uplink slot). At 30 kHz SCS the pattern repeats every 2.5 ms. A packet that arrives just after the uplink opportunity can wait close to 2 ms for the next uplink slot, plus scheduling-request and grant exchange unless **configured grant** (pre-allocated uplink resources) is used. Low-latency deployments use uplink-heavy or shorter patterns, configured grants, and mini-slots [Inference: exact latency depends on vendor configuration].

#### 5G Core and Architecture

| Function | Role |
| --- | --- |
| AMF (Access and Mobility Management Function) | Registration, mobility, and access control |
| SMF (Session Management Function) | PDU session establishment and policy enforcement |
| UPF (User Plane Function) | Forwards user data. Deployed on-premises for low latency and local data breakout |
| UDM / AUSF | Subscriber data and authentication |
| PCF | Policy control, including QoS rules |
| NSSF | Network slice selection |
| NRF | Service discovery |

The 5G equivalent of an APN is the **DNN (Data Network Name)**. A **PDU session** can be of IP type or **Ethernet type**, which carries Layer 2 frames. Ethernet PDU sessions let Layer 2 industrial protocols traverse 5G, subject to vendor support [Unverified: product-dependent].

```mermaid
flowchart LR
    PLC["PLC"] -- Ethernet --> UE1["5G UE or industrial gateway"]
    IO["Remote I/O and drives"] -- Ethernet --> UE2["5G UE or industrial gateway"]
    UE1 -- "NR radio" --> GNB["gNB (RU, DU, CU)"]
    UE2 -- "NR radio" --> GNB
    GNB -- N3 --> UPF["UPF on premises"]
    GNB -- N2 --> AMF["AMF"]
    AMF --- SMF["SMF"]
    SMF -- N4 --> UPF
    UDM["UDM and AUSF"] --- AMF
    PCF["PCF: QoS policy"] --- SMF
    UPF -- N6 --> PLANT["Plant network, SCADA, MES, edge compute"]
```

#### Deployment Models

| Model | Description | Notes |
| --- | --- | --- |
| Public network | Use the operator's public 5G service | Lowest effort. Limited control over latency and capacity |
| Public network with slice or private DNN | Operator provides a dedicated logical network, possibly with an on-premises UPF | Common hybrid. Terminology: PNI-NPN uses **Closed Access Groups (CAG)** |
| Standalone Non-Public Network (SNPN) | Fully private 5G system, identified by PLMN ID plus a network identifier | Maximum control. Plant or integrator operates it |
| Shared RAN and control-plane variants | Combinations of on-premises and operator-hosted elements | Defined in 5G-ACIA (5G Alliance for Connected Industries and Automation) scenarios [Inference: verify terminology against current publications] |

**Network slicing** creates logically separate end-to-end networks. A slice is identified by an **S-NSSAI**: a Slice/Service Type (SST) value (commonly 1 = eMBB, 2 = URLLC, 3 = massive IoT, 4 = V2X) and an optional Slice Differentiator.

#### QoS

5G uses 5QI (5G QoS Identifier) values to describe packet delay budget (PDB), error rate, and burst size. Selected standardized values for delay-critical guaranteed-bit-rate traffic:

| 5QI | Example Service | PDB | Packet Error Rate |
| --- | --- | --- | --- |
| 82 | Discrete automation (small packets) | 10 ms | $10^{-4}$ |
| 83 | Discrete automation (larger packets) | 10 ms | $10^{-4}$ |
| 85 | Electricity distribution (high voltage) | 5 ms | $10^{-5}$ |

[Unverified: confirm exact values against the current 3GPP TS 23.501 table.]

#### URLLC and Industrial Features

| Feature | Purpose |
| --- | --- |
| Configured grant (uplink) and semi-persistent scheduling (downlink) | Removes grant-request delay |
| Mini-slots and higher SCS | Shorter transmission opportunities |
| Robust MCS and CQI tables | Lower block-error targets for reliability |
| PDCP duplication / dual connectivity | Sends copies over independent paths to increase reliability |
| Preemption indication | Lets urgent traffic interrupt lower-priority transmissions |
| RedCap | Low-complexity devices |
| Positioning (RTT, TDOA based) | Indoor localization of assets and vehicles |

#### TSN Integration

IEEE 802.1 **TSN** adds scheduled traffic (802.1Qbv time-aware shaper), frame preemption, redundancy, and time synchronization (802.1AS, a profile of PTP, the Precision Time Protocol) to Ethernet. 3GPP Release 16 and later define how the 5G system can act as a **logical TSN bridge**:

- **DS-TT (Device-Side TSN Translator)** at the UE and **NW-TT (Network-Side TSN Translator)** at the UPF present 5G as Ethernet bridge ports.
- A **TSN Application Function (TSN AF)** interacts with the **CNC (Centralized Network Configuration)** entity (IEEE 802.1Qcc) that computes schedules.
- 5G can distribute gPTP time to attached devices, with accuracy targets on the order of 1 µs defined for time-sensitive communication [Unverified: verify against current 3GPP specifications and measured product performance].

#### Provisioning a Private 5G Subscriber

| Parameter | Purpose |
| --- | --- |
| SUPI/IMSI | Permanent subscriber identity |
| K and OPc | Authentication keys stored in the SIM and the UDM |
| Allowed S-NSSAI / DNN | Slices and data networks the device may use |
| Session-AMBR | Aggregate maximum bit rate |
| Default 5QI / ARP | Quality of service and priority |
| Static IP (optional) | Predictable addressing for PLCs |

Open-source stacks such as Open5GS, free5GC, OpenAirInterface, and srsRAN are used for labs, with software-defined radios, while production systems normally use commercial private 5G products.

#### Reliability Example for Cyclic I/O

If cyclic data is lost independently with probability $p$ per cycle and the connection drops after $N$ consecutive misses, then:

$$P_{drop}\approx p^{N}$$

**Example: Consecutive-loss probability**

With $p=10^{-3}$, $N=3$, and a 10 ms cycle: $P_{drop}\approx10^{-9}$ per window. There are 360,000 cycles per hour, so the expected number of drops is about $3.6\times10^{-4}$ per hour, or about one every 2,800 hours. Real wireless losses are correlated (fades, interference bursts, handovers), so independence overestimates reliability. Measure burst-loss statistics on the real link [Inference].

#### 5G in PLC Applications

| Use Case | Notes |
| --- | --- |
| Controller-to-I/O over wireless | Supported in demonstrations and early deployments. Validate cycle time, jitter, and loss. Many sites keep safety and fast loops on wired or local control |
| Controller-to-controller exchange for AGVs and mobile robots | Strong fit, with seamless mobility across cells |
| Mobile HMI, AR, video | eMBB capacity |
| Wireless retrofit of rotating or moving equipment | Replaces slip rings and trailing cables |
| Edge compute (MEC) with on-premises UPF | Keeps traffic local and latency low |

---

### Other Industrial Wireless Technologies

| Technology | Key Characteristics | Typical Use |
| --- | --- | --- |
| **WirelessHART** (IEC 62591) | IEEE 802.15.4 at 2.4 GHz, 15 channels, TDMA with 10 ms slots, channel hopping, self-healing mesh, AES-128 | Process instrumentation retrofit, update periods of seconds to minutes |
| **ISA100.11a** (IEC 62734) | 802.15.4-based, flexible networking and priorities | Process automation |
| **IO-Link Wireless** | 2.4 GHz, short cycle times (a few ms) and dozens of devices per master [Unverified: figures vary by configuration] | Factory-automation sensors and actuators |
| **LoRaWAN** | Sub-GHz LPWAN, km range, very low data rate | Non-critical telemetry |
| **Zigbee / Thread** | 802.15.4 mesh | Building and light industrial monitoring |
| **Wi-Fi HaLow (802.11ah)** | Sub-GHz Wi-Fi for IoT | Longer-range, low-rate Wi-Fi sensors [Unverified: ecosystem maturity] |

---

### Choosing a Technology

```mermaid
flowchart TD
    A["Define the application and its failure consequences"] --> B{"Safety function or hard real-time closed loop?"}
    B -->|Yes| W["Use wired control or safety-rated wireless. Keep the loop local"]
    B -->|No| C{"Coverage area?"}
    C -->|"Cell, hall, or building"| D{"Latency and cyclic I/O needs?"}
    C -->|"Site-wide or outdoor with mobility"| E{"Need seamless mobility and bounded latency?"}
    C -->|"Remote or wide area"| F{"Data volume and power budget?"}
    D -->|"Tolerant: above tens of ms, mostly supervisory"| G["Wi-Fi on 5 or 6 GHz with industrial APs"]
    D -->|"Few ms and high reliability"| H["Private 5G, vendor deterministic wireless, or wired"]
    D -->|"Short range, low rate, battery sensors"| I["Bluetooth LE or 802.15.4-based sensors"]
    E -->|Yes| H
    E -->|No| G
    F -->|"Small, periodic, battery powered"| J["LTE-M or NB-IoT"]
    F -->|"Large, interactive, or mobile"| K["LTE or 5G router with private APN and VPN"]
```

**Selection checklist:**

1. Worst-case latency and the cycle time the PLC connection requires, and how many consecutive misses it tolerates.
2. Mobility: speed, handover frequency, and path.
3. Device density and traffic pattern (many small frames versus bulk data).
4. Reliability target and the cost of a dropout (stop time, scrap, safety).
5. Spectrum control: shared unlicensed versus licensed.
6. Ownership model: plant-operated versus operator-provided.
7. Security and compliance requirements.
8. Lifecycle: firmware support, device availability, and the technology sunset risk.
9. Environmental and hazardous-area requirements.

---

### PLC System Integration

#### Timeouts and Watchdogs

Cyclic I/O connections use an update interval and a watchdog:

$$T_{wd}=N_{miss}\cdot T_{upd}$$

where $T_{upd}$ is the update interval and $N_{miss}$ is the number of consecutive missed updates tolerated. The connection survives only if no gap in valid data exceeds $T_{wd}$.

| Platform | Setting |
| --- | --- |
| Siemens PROFINET IO (TIA Portal) | Update time and "Accepted update cycles with missing IO data" (commonly 3) set the watchdog |
| Rockwell Logix (EtherNet/IP) | Requested Packet Interval (RPI) with a connection timeout multiplier, commonly 4 × RPI by default [Unverified: verify per module and firmware] |
| Modbus TCP master | Response timeout and retry count in the master configuration |

**Example: Roaming versus watchdog**

A PROFINET device with $T_{upd}=16$ ms and 3 accepted missed cycles has a 48 ms watchdog. A Wi-Fi roam of 80 ms without fast transition drops the connection and sends outputs to their fail-safe state. Options include:

- Increase $T_{upd}$ to 128 ms, giving a 384 ms watchdog, if the process tolerates it
- Use 802.11r, key caching, and proper signal thresholds so roaming completes in tens of milliseconds
- Use a vendor seamless or redundant roaming mechanism
- Place the time-critical function on a PLC local to the moving machine, and exchange only coordination data over wireless

**Rule of thumb:** set the update interval to at least 2 to 3 times the measured worst-case latency tail (for example the 99.99th percentile) and choose the watchdog multiplier to cover expected burst losses and the longest roam [Inference: engineering guidance, validate in the field].

#### Safety over Wireless

Functional-safety protocols such as PROFIsafe and CIP Safety use the **black channel** principle: the transmission path is untrusted, and the safety layer detects corruption, loss, delay, repetition, and insertion errors through CRCs, sequence numbers, and timeouts. A wireless link can be a black channel, but:

- Added latency and loss increase **spurious safety trips**, which hurts availability.
- The safety watchdog must exceed worst-case latency plus jitter plus retransmission effects, and the resulting response time must still satisfy the safety function's time budget.
- Residual error probabilities and the probability of dangerous failure per hour (PFH) must be evaluated for the full safety function (relevant standards include IEC 61508, ISO 13849-1, and IEC 62061).
- Wireless e-stops and enabling devices should use purpose-built, certified safety radios.

#### Design Patterns

| Pattern | Description |
| --- | --- |
| Local control, wireless supervision | A PLC on the moving machine runs the fast loop. Wireless carries recipes, status, and commands |
| Heartbeat and degraded modes | Each side exchanges a heartbeat counter and reduces speed or stops safely on loss |
| Store-and-forward | Remote PLCs buffer timestamped data during outages and send on reconnection |
| Dual-path redundancy | Two independent links (for example, Wi-Fi plus private 5G, or two carriers) with a redundancy protocol such as PRP (Parallel Redundancy Protocol, IEC 62439-3, which sends duplicate frames over two paths) where supported [Inference: device support varies] |
| Gateway segregation | Wireless clients terminate in a controlled industrial DMZ or network zone before reaching control networks |

#### Time Synchronization over Wireless

Wireless paths add variable delay and asymmetry. Standard NTP works acceptably for logging. PTP-class accuracy over ordinary Wi-Fi degrades to milliseconds. IEEE 802.1AS defines a mapping over 802.11 using timing-measurement frames, and 5G Release 16 and later can distribute time as part of its TSN integration. Achievable accuracy depends on hardware [Inference].

#### Example: Wireless Link Monitor in Structured Text

This non-safety function block tracks a peer heartbeat and optional signal level, and raises slow-mode and stop requests. It is not a replacement for safety functions.

```iecst
TYPE E_LinkState :
(
    LINK_OK       := 0,
    LINK_DEGRADED := 1,
    LINK_LOST     := 2
);
END_TYPE

FUNCTION_BLOCK FB_WirelessLinkMonitor
VAR_INPUT
    udiPeerHeartbeat : UDINT;             // counter the remote peer increments every cycle
    iRssiDbm         : INT;               // radio-reported signal level in dBm (0 = not available)
    tDegradedAfter   : TIME := T#150MS;   // no heartbeat change for this long -> degraded
    tLostAfter       : TIME := T#500MS;   // no heartbeat change for this long -> lost
    iRssiWarnDbm     : INT  := -72;       // weaker than this -> degraded
END_VAR
VAR_OUTPUT
    eState           : E_LinkState;
    xRequestSlowMode : BOOL;              // reduce speed, inhibit new motion
    xRequestSafeStop : BOOL;              // controlled stop of the non-safety function
    tStale           : TIME;              // time since last heartbeat change (saturates at tLostAfter)
END_VAR
VAR
    udiPrev          : UDINT;
    xChanged         : BOOL;
    xWeakSignal      : BOOL;
    fbDegradedTmr    : TON;
    fbLostTmr        : TON;
END_VAR

xChanged := (udiPeerHeartbeat <> udiPrev);
udiPrev  := udiPeerHeartbeat;

// The timers run while the heartbeat is NOT changing and reset on every change
fbDegradedTmr(IN := NOT xChanged, PT := tDegradedAfter);
fbLostTmr(IN := NOT xChanged, PT := tLostAfter);
tStale := fbLostTmr.ET;

xWeakSignal := (iRssiDbm <> 0) AND (iRssiDbm < iRssiWarnDbm);

IF fbLostTmr.Q THEN
    eState := E_LinkState.LINK_LOST;
ELSIF fbDegradedTmr.Q OR xWeakSignal THEN
    eState := E_LinkState.LINK_DEGRADED;
ELSE
    eState := E_LinkState.LINK_OK;
END_IF;

xRequestSlowMode := (eState = E_LinkState.LINK_DEGRADED);
xRequestSafeStop := (eState = E_LinkState.LINK_LOST);
```

**Programming guidelines:**

1. Make the peer's heartbeat period clearly shorter than `tDegradedAfter`.
2. Add recovery hysteresis, for example require several seconds of healthy heartbeat, or an operator acknowledgment, before leaving `LINK_LOST`.
3. Log link-state transitions with timestamps and the radio's signal metrics for later analysis.
4. Read RSSI and link statistics from the radio through SNMP, a REST API, or a vendor-specific interface, and treat 0 or stale values as "unavailable".
5. Test every state transition, including a link that flaps repeatedly.

---

### Security

#### Wi-Fi

| Control | Detail |
| --- | --- |
| Authentication and encryption | WPA3-Enterprise (802.1X) or WPA2-Enterprise with EAP-TLS and per-device certificates. WPA3-Personal (SAE) for small isolated cells with strong random passphrases. Do not use WEP, WPA, or TKIP |
| Protected Management Frames (802.11w) | Required by WPA3. Blocks deauthentication spoofing |
| Segmentation | Separate SSIDs mapped to separate VLANs and firewall zones for control devices, HMIs, guests, and maintenance |
| Rogue AP detection | Wireless intrusion prevention (WIPS) or controller-based monitoring |
| Client hygiene | Disable unneeded radios and ad hoc modes, and manage certificates and revocation |
| Physical | Lock down AP console and PoE ports. Wireless RF extends beyond the building, so assume it can be observed |

#### Bluetooth

Require authenticated LE Secure Connections pairing, minimize advertising, disable unused services, and patch stacks and firmware.

#### Cellular and 5G

| Control | Detail |
| --- | --- |
| Network isolation | Private APN or DNN, no public IP addresses on field devices, VPN or private interconnect to the plant |
| Device hardening | SIM PIN, IMEI binding, disable unused management channels (SMS, remote web interface), signed firmware |
| Radio security | 4G and 5G encrypt over the air. 5G conceals the subscriber identifier (SUPI) by encrypting it as a SUCI, supports 5G-AKA or EAP-AKA' authentication, and offers optional user-plane integrity protection. Disable 2G fallback where possible because legacy networks are exposed to downgrade attacks |
| Private 5G | Protect the core and its subscriber database (keys), secure the management network, and restrict who can provision SIMs |
| Operator dependence | Understand the operator's responsibilities, logging, and incident response for public and hybrid models |

#### General Practices

- Apply IEC 62443 zone and conduit thinking: wireless segments are zones, and every conduit to the control network is firewalled and monitored.
- Treat jamming and interference as availability threats. Design a safe failure mode and, where justified, a wired or alternate-technology fallback.
- Monitor continuously: unexpected clients, AP or cell changes, authentication failures, and abnormal retry or loss rates.

---

### Regulatory, Environmental, and Hazardous-Area Factors

| Topic | Considerations |
| --- | --- |
| Radio regulation | Transmit power limits, permitted bands and channels, DFS rules, and equipment certification differ by country. Use devices certified for the site's region |
| Licensing | Private 5G may need a spectrum license or access to shared spectrum |
| RF exposure | Observe human-exposure limits and antenna placement distances |
| Hazardous areas | Use equipment certified for the zone or division (for example, ATEX, IECEx, or Class I Division 2) |
| Environmental | Temperature range, ingress protection (IP65/IP67), vibration, shock, and chemical exposure. Use M12 connectors for Ethernet and N-type or similar connectors for antennas |
| EMC | Variable-frequency drives, welders, and switching power supplies produce broadband noise. Route and shield cables, and separate antennas from noise sources |
| Antenna selection | Omni for open areas, panel or patch for directional coverage, Yagi for point-to-point, leaky feeder for tunnels and rails. Match polarization and use diversity or MIMO |

---

### Commissioning and Validation

**Procedure**

1. **Requirements:** per application, record latency target, loss tolerance, mobility path, coverage area, availability target, and failure behavior.
2. **Predictive design:** model coverage with realistic materials, then plan AP, cell, or antenna locations with redundancy.
3. **Site survey:**
   - *Spectrum survey:* identify existing interferers and occupied channels with a spectrum analyzer.
   - *Passive survey:* map signal strength and SNR.
   - *Active survey:* measure throughput, loss, and latency while associated.
4. **Installation:** mount antennas with clearance (see the Fresnel guidance), verify cabling and grounding, and label everything.
5. **Configuration:** apply consistent security, QoS, channel, and power settings, and disable unused legacy rates and features.
6. **Application-level tests:** run the real PLC connections, then log connection drops, diagnostic buffer entries, and loss statistics for at least a full production cycle, including peak load.
7. **Mobility tests:** drive or run the actual path repeatedly at operating speed, and measure the interruption at each handoff.
8. **Fault injection:** power-cycle an AP or cell, remove a backhaul link, inject interference, trigger a DFS event, and block the primary SIM or carrier. Verify the system reaches the defined safe or degraded state and recovers.
9. **Acceptance criteria:** state them in terms of tail latency (for example, 99.99th percentile), maximum gap, packet loss, and connection-drop rate, not just averages.
10. **Monitoring and alarms:** alarm on weak signal, high retry rate, roam failures, link loss, unexpected devices, and degraded modulation rate.
11. **Documentation:** record the topology, settings, measured results, spare parts, and a re-survey schedule. Re-test after any change to machinery, racking, or RF neighbors.

**Key metrics:**

| Metric | Why It Matters |
| --- | --- |
| Signal level and SNR | Determines usable modulation rate and margin |
| Retry rate / retransmissions | Indicates interference or weak links |
| Channel utilization | Predicts contention delay |
| Latency percentiles (p50, p99, p99.99) and maximum | Determines cyclic-connection stability |
| Roam time | Determines whether the connection survives mobility |
| Packet loss and burst length | Determines watchdog sizing |
| Availability | Defines the dropout cost |

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| PLC I/O connection drops during motion | Roam gap exceeds the watchdog | Enable fast roaming, tune client thresholds, add APs, or increase the update interval and watchdog |
| Periodic latency spikes of hundreds of ms | Background scanning, power save, DFS channel change, or interference | Disable power save, pin the channel, avoid DFS channels, and inspect spectrum |
| Works at low load, fails at high load | Airtime saturation from many small frames | Reduce client count per AP, use 5/6 GHz, increase update interval, and add APs |
| Multicast-based protocol is unreliable | Multicast sent at low rate without acknowledgment | Use unicast I/O connections or a Layer 2 mechanism the vendor supports |
| Good signal but poor throughput | High noise or co-channel interference, low SNR, or legacy rates enabled | Check SNR and retry rate, change channels, and disable legacy rates |
| One slow client degrades others | Client at a low PHY rate consumes airtime | Raise minimum rates, improve the client antenna, and relocate coverage |
| Bluetooth connection unstable | 2.4 GHz interference or too-short supervision timeout | Adjust connection parameters, avoid congested channels, and shorten the distance |
| Cellular device not reachable inbound | Carrier NAT or no static or private address | Use device-initiated sessions, a private APN, or VPN |
| Cellular session drops periodically | Idle timeout, weak RSRP/SINR, or handover problems | Shorten keepalives, check signal, test antennas, and review the carrier's coverage |
| Modem registers but no data | Wrong APN, missing data plan, or authentication mismatch | Verify APN and credentials, check `AT+CGDCONT`, and confirm SIM provisioning |
| 5G latency higher than expected | TDD pattern, scheduling-request delay, distant UPF, or no QoS flow | Review the slot pattern, use configured grants, place the UPF locally, and verify 5QI and PDU session settings |
| Layer 2 protocol fails across 5G | PDU session is IP type, or UE does not bridge Layer 2 | Use an Ethernet PDU session or a gateway that supports the protocol |
| Frequent safety timeouts on wireless | Safety watchdog too short for the link | Re-evaluate the link, improve reliability, or use a dedicated safety radio |
| Unauthorized client appears | Rogue AP, weak authentication, or shared passphrase | Enforce 802.1X with certificates, run WIPS, and rotate credentials |

---

**Key Points**

- Choose technology from engineered requirements: cycle time, tail latency, mobility, density, reliability, spectrum control, and security.
- RF engineering (link budget, fade margin, Fresnel clearance, interference) determines real-world performance more than nominal data rates.
- Wi-Fi is flexible and economical but contention-based. Use 5 or 6 GHz, strong coverage, fast roaming, and tuned watchdogs. Use proprietary deterministic extensions only with awareness of lock-in.
- Bluetooth LE suits commissioning, diagnostics, and sensors, not cyclic control.
- LTE, LTE-M, and NB-IoT serve remote sites. Use private APNs, VPNs, device-initiated sessions, and report-by-exception.
- 5G adds scheduled access, URLLC features, slicing, private network models, and TSN integration. Validate end-to-end latency, reliability, and Layer 2 support on the actual system.
- Keep safety and fast loops local, treat wireless as an untrusted black channel, and validate dropout behavior with fault injection.
- Accept wireless links using tail-latency, loss-burst, and roam-time measurements, not averages.

**Conclusion**

Industrial wireless is an engineering discipline in which the radio environment, protocol behavior, PLC timeout configuration, and security architecture must be designed together. Wi-Fi, Bluetooth, cellular, and 5G each occupy distinct regions of range, throughput, latency, and control. The most reliable designs match each traffic class to a suitable technology, keep time-critical and safety functions local, size watchdogs against measured behavior, segment and monitor the wireless edge, and verify the whole system through site surveys, mobility tests, and fault injection.

**Related Topics**

- IEEE 802.11 roaming internals (802.11r/k/v) and mobile client tuning
- Wi-Fi 7 Multi-Link Operation and Restricted TWT for deterministic traffic
- 3GPP Release 16 to 19 industrial features and 5G-Advanced
- 5G TSN integration, CNC, and gPTP time distribution
- Private 5G core design, SNPN versus PNI-NPN, and MEC
- CBRS and local-license spectrum models
- WirelessHART, ISA100.11a, and IO-Link Wireless
- LoRaWAN and other low-power wide-area options
- Black channel safety protocols (PROFIsafe, CIP Safety) over wireless
- IEC 62443 zones and conduits for wireless access
- Parallel Redundancy Protocol (PRP) and dual-path wireless architectures
- RF site surveys, spectrum analysis, and antenna selection
- Hazardous-area wireless certification (ATEX, IECEx, Class I Division 2)

**Next Steps**

- Perform a spectrum and coverage survey of a representative production cell and compute the link budget for the weakest client.
- Measure the latency distribution and roam time of an existing wireless PLC connection, then size its watchdog from the tail results.
- Build a lab with a Wi-Fi AP, a cellular modem on a private APN, and a small private 5G testbed, and compare latency percentiles and loss bursts for the same cyclic traffic.
- Implement the link-monitor function block in a test project and exercise every state transition by degrading the link in a controlled way.