## Wireless Networking for Robots (WiFi, 5G, Mesh)


### Overview

Wireless networking connects mobile robots to operators, fleet managers, edge servers, and each other. A wired robot cell has a stable, deterministic link. A mobile robot has a link whose capacity, latency, and loss change with position, interference, and load. Good robotic software treats the radio link as an unreliable, time-varying resource and is designed around that.

This reference covers three families of technology:

- **Wi-Fi (IEEE 802.11):** unlicensed spectrum, cheap and ubiquitous, with contention-based medium access.
- **5G (3GPP NR):** licensed or locally licensed spectrum, scheduled medium access, carrier-grade mobility, and optional quality-of-service guarantees.
- **Mesh networking:** multi-hop topologies (IEEE 802.11s, B.A.T.M.A.N. Advanced, proprietary MANET radios) where nodes forward traffic for each other.

It also covers radio fundamentals, middleware behavior (ROS 2/DDS over wireless), reliability engineering, security, testing, and design guidance.

**Key Points**

- Design for link degradation and link loss, not only for the nominal case.
- Match the technology to the traffic class: teleoperation video, control commands, and bulk logs have different requirements.
- Roaming, multicast discovery, and airtime contention are the most common causes of "works on the bench, fails on the floor."
- Measure with real robots moving through the real site. Static lab throughput numbers are a poor predictor.

---

### Wireless Requirements of Robotic Systems

#### Traffic Classes

| Traffic class | Typical direction | Rate | Latency sensitivity | Loss tolerance | Preferred transport behavior |
| --- | --- | --- | --- | --- | --- |
| Safety/heartbeat | Bidirectional | Bytes at 1–50 Hz | High | Low (but tolerates gaps up to a timeout) | Small UDP packets, strict timeout logic |
| Velocity/command | Operator → robot | Bytes to KB at 10–100 Hz | High | Moderate (latest value matters) | Best-effort, latest-wins |
| Telemetry/state | Robot → operator | KB at 1–50 Hz | Medium | High | Best-effort or reliable with small depth |
| Video (teleoperation) | Robot → operator | 1–20 Mbps | High | Moderate (codec concealment) | RTP/WebRTC/UDP with adaptive bitrate |
| Point clouds/maps | Robot → server | 10–100+ Mbps raw | Medium | Moderate | Compress, downsample, throttle |
| Logs/bags/OTA updates | Both | Bulk | Low | None | TCP/QUIC, background priority |

#### Bandwidth Budgeting

Uncompressed sensor bandwidth follows directly from resolution, channels, and frame rate:

$$B = W \cdot H \cdot c \cdot f \cdot 8 \quad \text{(bits per second)}$$

where $W$ and $H$ are pixel dimensions, $c$ is bytes per pixel, and $f$ is frames per second.

**Example**

A 1280×720 RGB camera at 30 fps:

$$B = 1280 \cdot 720 \cdot 3 \cdot 30 \cdot 8 = 663{,}552{,}000 \approx 664\ \text{Mbps}$$

No Wi-Fi link sustains this reliably. Hardware-encoded H.264 or H.265 brings the same stream to a few Mbps (the exact figure depends on scene complexity and encoder settings).

A 3D LiDAR producing 300,000 points per second at 16 bytes per point gives $300{,}000 \times 16 \times 8 \approx 38.4$ Mbps before compression.

**Conclusion:** compress or downsample at the robot, transmit only what the remote consumer needs, and budget for the shared airtime of all robots on one access point, not one robot in isolation.

---

### Radio Fundamentals

#### Link Budget

The received power in dBm is:

$$P_r = P_t + G_t + G_r - L_{path} - L_{other}$$

where $P_t$ is transmit power, $G_t$ and $G_r$ are antenna gains (dBi), $L_{path}$ is path loss, and $L_{other}$ covers cable loss, body or enclosure loss, and fade margin.

**Free-space path loss** (distance $d$ in km, frequency $f$ in MHz):

$$FSPL(\text{dB}) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

**Indoor and obstructed environments** are better modeled with the log-distance model:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

where $n$ is the path-loss exponent (about 2 in free space, commonly 3–4 in cluttered indoor environments), $d_0$ is a reference distance, and $X_\sigma$ is a zero-mean shadowing term in dB.

**Example**

A 5.5 GHz link at 100 m in free space:

$$FSPL = 20\log_{10}(0.1) + 20\log_{10}(5500) + 32.44 \approx -20 + 74.8 + 32.44 \approx 87.2\ \text{dB}$$

With $P_t = 20$ dBm, $G_t = 3$ dBi, $G_r = 2$ dBi:

$$P_r \approx 20 + 3 + 2 - 87.2 = -62.2\ \text{dBm}$$

The thermal noise floor for a 20 MHz channel is about $-174 + 10\log_{10}(20\times10^6) \approx -101$ dBm. With a 6 dB receiver noise figure, the floor is about $-95$ dBm, giving:

$$SNR \approx -62.2 - (-95) \approx 33\ \text{dB}$$

**Output**

The same link at 2.4 GHz (2437 MHz) has about 80.2 dB path loss, roughly 7 dB less than at 5.5 GHz. Lower frequencies penetrate and diffract better but offer less spectrum, and 2.4 GHz is usually the most congested band.

#### Capacity Bound

The Shannon–Hartley theorem gives the theoretical upper bound:

$$C = B\log_2(1 + SNR_{linear})$$

For $SNR = 33$ dB ($\approx 1995$ linear) and $B = 20$ MHz, $C \approx 20\times10^6 \times 10.96 \approx 219$ Mbps per spatial stream. Real throughput is much lower because of protocol overhead, modulation and coding limits, contention, and retransmissions.

#### Channel Impairments Relevant to Robots

- **Multipath and fading:** reflections off metal racks, walls, and machinery cause deep, position-dependent signal nulls. A robot moving a few centimeters can cross a fade.
- **Doppler:** relevant for fast vehicles (outdoor AGVs, drones). Indoor robot speeds are usually too low for it to matter.
- **Co-channel and adjacent-channel interference:** neighboring APs, other robots, Bluetooth, microwave ovens (2.4 GHz), and industrial equipment.
- **Antenna orientation and body shadowing:** a robot's own chassis or payload can block its antenna. Antenna placement and diversity matter.
- **Hidden nodes:** two clients that cannot hear each other both transmit to the same AP, causing collisions that carrier sensing cannot prevent.

---

### Wi-Fi (IEEE 802.11)

#### Standards Summary

| Generation | Standard | Bands | Notable features | Theoretical peak PHY rate |
| --- | --- | --- | --- | --- |
| Wi-Fi 4 | 802.11n | 2.4/5 GHz | MIMO, 40 MHz channels | ~600 Mbps |
| Wi-Fi 5 | 802.11ac | 5 GHz | 80/160 MHz, downlink MU-MIMO | ~6.9 Gbps |
| Wi-Fi 6 / 6E | 802.11ax | 2.4/5 (and 6 GHz for 6E) | OFDMA, uplink MU-MIMO, BSS Coloring, Target Wake Time | ~9.6 Gbps |
| Wi-Fi 7 | 802.11be | 2.4/5/6 GHz | 320 MHz channels, 4096-QAM, Multi-Link Operation | ~46 Gbps |

Peak rates assume the maximum number of spatial streams and ideal conditions. Real robot radios typically have 1–2 streams and achieve a fraction of these rates.

#### Medium Access: CSMA/CA and Airtime

Wi-Fi uses carrier-sense multiple access with collision avoidance (CSMA/CA). Every station listens before transmitting and backs off randomly when the channel is busy. Consequences for robotics:

- **Latency is non-deterministic.** Under contention, per-packet latency has a long tail, so plan around p99 and p99.9, not the mean.
- **Airtime fairness, not throughput fairness.** A robot at a poor signal level transmits at a low PHY rate and occupies the channel for longer per byte, slowing every other client (the "performance anomaly" of Wi-Fi).
- **Multicast and broadcast frames** are typically sent at a low basic rate without acknowledgment or retransmission, which is both slow and unreliable. This matters for DDS discovery.

#### Wi-Fi 6 Features Useful for Fleets

- **OFDMA:** divides a channel into resource units so multiple small transmissions (for example, many robots sending small telemetry packets) share one transmission opportunity. This reduces per-packet overhead for small-packet workloads.
- **BSS Coloring:** lets devices distinguish overlapping BSSs and improves spatial reuse in dense deployments.
- **Target Wake Time (TWT):** scheduled wake times, mainly for battery-powered IoT devices. Mobile robots with large batteries rarely benefit.
- **Wi-Fi 7 Multi-Link Operation (MLO):** lets a device use multiple bands simultaneously for throughput or redundancy, a promising fit for robot links. Client and AP support and real-world behavior vary by vendor [Unverified].

#### Band Selection

| Band | Advantages | Disadvantages |
| --- | --- | --- |
| 2.4 GHz | Longest range, best penetration | Only three non-overlapping 20 MHz channels (1, 6, 11 in many regions), heavily congested |
| 5 GHz | Many more channels, less interference | Shorter range; DFS channels are subject to radar avoidance |
| 6 GHz | Large clean spectrum, no legacy devices | Shortest range, requires WPA3, availability and power rules vary by regulatory domain |

**DFS caveat:** on Dynamic Frequency Selection channels, an AP must vacate the channel when it detects radar, and must perform a Channel Availability Check (commonly 60 seconds, longer on some weather-radar channels) before using a channel. That can drop every robot on the AP. For safety-relevant fleets, prefer non-DFS channels where regulations permit.

#### Roaming

Roaming is the most common Wi-Fi failure mode for mobile robots. By default, clients are "sticky": they hold on to a weak AP until the link is nearly unusable, then scan and reassociate, producing a gap that can last from tens of milliseconds to several seconds depending on configuration and security mode.

Standards and techniques that help:

- **802.11r (Fast BSS Transition):** precomputes keying material so reassociation skips most of the full authentication handshake, shortening the gap.
- **802.11k (Radio Resource Management):** APs provide neighbor reports so the client knows which channels to scan.
- **802.11v (BSS Transition Management):** APs can suggest that a client move to a better AP.
- **Client-side background scanning:** roaming thresholds are client-configurable (for example, `bgscan` in `wpa_supplicant`).
- **Consistent AP configuration:** same SSID, same security, and the same mobility domain across APs.

Actual roam times depend on driver, firmware, and AP vendor. Always measure on the real hardware combination [Unverified for any specific target number].

```mermaid
sequenceDiagram
    participant R as Robot Client
    participant A1 as AP1 (current)
    participant A2 as AP2 (target)
    R->>A1: Data traffic (RSSI falling)
    R->>R: RSSI below roam threshold
    R->>A1: 802.11k neighbor report request
    A1-->>R: Neighbor list (AP2, channel)
    R->>A2: Probe/scan target channel
    R->>A2: FT authentication request (802.11r)
    A2-->>R: FT authentication response
    R->>A2: Reassociation request
    A2-->>R: Reassociation response
    Note over R,A2: Data path resumes via AP2
```

#### Quality of Service (WMM/EDCA)

Wi-Fi Multimedia (WMM) defines four access categories via Enhanced Distributed Channel Access (EDCA): Voice (AC_VO), Video (AC_VI), Best Effort (AC_BE), and Background (AC_BK). Higher categories get shorter contention windows and therefore statistically earlier access. Packets are mapped to categories from their DSCP marking or 802.1p priority. The DSCP-to-category mapping is driver- and vendor-dependent, so verify how your AP and client map markings.

Priority access improves the odds but does not guarantee anything, because it does not help against interference or a saturated channel.

#### Client Configuration on Linux

The following `wpa_supplicant` configuration enables WPA3 with Fast Transition and background scanning. Whether the options take effect depends on driver and AP support.

```ini
# /etc/wpa_supplicant/wpa_supplicant-wlan0.conf
ctrl_interface=DIR=/run/wpa_supplicant GROUP=netdev
update_config=1
country=US            # set to your regulatory domain

network={
    ssid="robot-fleet"
    key_mgmt=FT-SAE SAE
    sae_password="CHANGE_ME"
    ieee80211w=2                 # Protected Management Frames required
    # bgscan="simple:<short_s>:<rssi_threshold>:<long_s>"
    bgscan="simple:5:-70:30"     # scan every 5 s when below -70 dBm, else every 30 s
}
```

Useful inspection commands:

```bash
iw dev wlan0 link                 # current AP, frequency, signal, bitrates
iw dev wlan0 station dump         # per-station statistics (retries, failed frames)
iw dev wlan0 scan | grep -E "SSID|signal|freq"
iw reg get                        # active regulatory domain
iw list | grep -A10 "Supported interface modes"   # check for mesh point support
```

---

### 5G (3GPP NR)

#### Architecture

A 5G system consists of user equipment (UE), the radio access network (gNodeB, or gNB), and the 5G Core (5GC).

- **UE:** the robot's modem (module or USB/PCIe modem card).
- **gNB:** the base station, which schedules all radio resources.
- **AMF (Access and Mobility Management Function):** registration, authentication, and mobility.
- **SMF (Session Management Function):** sets up PDU sessions and assigns IP addresses.
- **UPF (User Plane Function):** forwards user data between the RAN and data networks. Placing the UPF at the site edge keeps traffic local and reduces latency.

**Non-Standalone (NSA)** operation uses a 4G core with a 5G radio anchored on LTE. **Standalone (SA)** operation uses the 5GC and is required for most advanced features, such as network slicing and the lowest-latency modes.

```mermaid
flowchart LR
    R1[Robot UE 1] -- NR radio --> G[gNB]
    R2[Robot UE 2] -- NR radio --> G
    G -- N2 control --> AMF[AMF]
    G -- N3 user plane --> UPF[UPF at site edge]
    AMF --> SMF[SMF]
    SMF --> UPF
    UPF --> EDGE[Edge compute: fleet manager, perception]
    UPF --> WAN[Enterprise or cloud network]
```

#### Service Categories

| Category | Purpose | Relevance to robotics |
| --- | --- | --- |
| eMBB (enhanced Mobile Broadband) | High throughput | Video, point clouds, map uploads |
| URLLC (Ultra-Reliable Low-Latency Communication) | Low latency, high reliability | Remote control, safety signaling, coordinated motion |
| mMTC (massive Machine-Type Communication) | Many low-rate devices | Sensor networks, asset tracking |

The 3GPP/ITU design targets for URLLC are about 1 ms user-plane latency and 99.999% reliability for small packets. These are design targets, not measured performance. Field deployments depend on configuration, spectrum, radio conditions, and core placement. Private SA networks with edge UPFs commonly report single-digit to tens of milliseconds end to end [Unverified, site-dependent].

#### Numerology and Scheduling

NR supports flexible subcarrier spacing selected by the numerology index $\mu$:

$$\Delta f = 15 \cdot 2^{\mu}\ \text{kHz}, \qquad T_{slot} = \frac{1}{2^{\mu}}\ \text{ms}$$

Each slot contains 14 OFDM symbols (normal cyclic prefix).

| $\mu$ | Subcarrier spacing | Slot duration |
| --- | --- | --- |
| 0 | 15 kHz | 1 ms |
| 1 | 30 kHz | 0.5 ms |
| 2 | 60 kHz | 0.25 ms |
| 3 | 120 kHz | 0.125 ms |

Larger $\mu$ shortens slots and therefore the scheduling granularity, which is a building block for low latency. Not every numerology is available in every band.

Unlike Wi-Fi's contention model, the gNB scheduler grants radio resources. This gives more predictable latency under load, but uplink traffic still waits for a scheduling grant unless the network uses configured grants (grant-free or semi-persistent uplink allocations), which reduce uplink access latency for periodic traffic.

#### Quality of Service

Each traffic flow maps to a QoS Flow identified by a 5G QoS Identifier (5QI), which defines priority, packet delay budget, and packet error rate targets. 3GPP TS 23.501 defines delay-critical guaranteed-bit-rate 5QI values (for example, the 82–85 range) intended for discrete automation and similar use cases. Network slicing can dedicate logical resources (for example, a control-traffic slice separate from a video slice), subject to operator or private-network support.

#### Private Networks and Spectrum

Robots in factories, ports, and warehouses often use a **private 5G** network operated by the site owner or a managed-service provider. Spectrum options vary by country: shared-access bands (for example, CBRS, band n48, in the United States), locally licensed industrial spectrum in several countries, or operator-provided slices on a public network. Regulations and availability differ, so check the current rules for the deployment location.

#### Practical Considerations

- **Hardware:** industrial 5G modems and modules are more expensive than Wi-Fi radios, and robot integrators must handle SIM/eSIM provisioning, antenna placement, and thermal limits.
- **Roaming and handover:** cellular handover between cells is network-controlled and designed for mobility, so there is generally no robot-side roaming logic to tune (unlike 802.11r on Wi-Fi).
- **Coverage design:** requires radio planning and surveys, particularly indoors with metal structures.
- **Edge placement:** a UPF and compute node on-site is typically the main lever for bringing latency down to useful values.
- **IP behavior:** the modem's PDU session provides an IP address. Robots usually reach the fleet manager through the UPF, often over a VPN or private APN.

**Example**

Querying a modem via ModemManager on Linux (module support and output format vary):

```bash
mmcli -L                          # list modems
mmcli -m 0                        # status, access technology, signal quality
mmcli -m 0 --signal-setup=5       # poll extended signal info every 5 s (if supported)
mmcli -m 0 --signal-get           # RSRP, RSRQ, SINR where reported
```

---

### Mesh Networking

#### Concept

In a mesh network, nodes forward each other's traffic, so coverage extends beyond the range of any single access point. Mesh suits environments where installing wired backhaul is impractical: mines, tunnels, disaster response, outdoor construction, and swarms of robots with no fixed infrastructure. Robots themselves can act as relay nodes.

#### Mesh Technologies

| Technology | Layer | Description |
| --- | --- | --- |
| IEEE 802.11s | Layer 2 | Standardized Wi-Fi mesh. HWMP (Hybrid Wireless Mesh Protocol) for path selection, airtime link metric. Linux supports it in mac80211 drivers that offer mesh-point mode. |
| B.A.T.M.A.N. Advanced (`batman-adv`) | Layer 2 | Linux kernel module that builds a virtual Ethernet bridge (`bat0`) over radios, with transparent roaming for clients. |
| OLSR / Babel / BMX | Layer 3 | Routing daemons that compute IP routes across nodes. |
| Proprietary MANET radios | Varies | Commercial radios with their own waveform and routing, often offering higher range and reliability than commodity Wi-Fi. |

#### Routing Metrics

Path selection depends on a link-quality metric. Two common ones:

**Expected Transmission Count (ETX)**, where $d_f$ and $d_r$ are the forward and reverse delivery ratios:

$$ETX = \frac{1}{d_f \cdot d_r}$$

**Airtime link metric** (IEEE 802.11s), where $O$ is channel-access and protocol overhead, $B_t$ is the test frame size in bits, $r$ is the data rate, and $e_f$ is the frame error rate:

$$c_a = \left[O + \frac{B_t}{r}\right]\frac{1}{1 - e_f}$$

Both penalize lossy and slow links, so a two-hop path over good links can beat a one-hop path over a marginal link.

#### Multi-Hop Throughput

With a single radio and a single channel, a relay cannot receive and transmit at the same time, and neighboring nodes contend for the same airtime. As a rough first-order model, end-to-end throughput for an $n$-hop chain in one collision domain is approximately:

$$T_n \approx \frac{T_1}{n}$$

where $T_1$ is single-hop throughput. Spatial reuse in long chains softens this in theory, but in practice contention, hidden nodes, and retransmissions often make things worse [Inference]. Mitigations:

- **Dual-radio or tri-radio nodes** with dedicated backhaul on a separate channel or band from the client-facing access radio.
- **Directional antennas** on fixed backhaul links.
- **Fewer hops:** place a few fixed mesh nodes strategically instead of relying on a long chain of robots.
- **Latency budgeting:** each hop adds queueing and forwarding delay, which matters for control traffic.

#### Linux Configuration Examples

Driver support is required. Check for `mesh point` under `iw list` first.

**IEEE 802.11s mesh point:**

```bash
sudo iw dev wlan0 interface add mesh0 type mp
sudo ip link set mesh0 up
sudo iw dev mesh0 mesh join robot-mesh freq 5180 HT20
sudo ip addr add 10.10.0.11/24 dev mesh0
iw dev mesh0 mpath dump          # inspect HWMP paths
iw dev mesh0 station dump        # inspect mesh peers and link quality
```

**batman-adv over a mesh-capable interface** (recent `batctl` syntax; older releases use `batctl if add`):

```bash
sudo modprobe batman-adv
sudo batctl meshif bat0 interface add mesh0
sudo ip link set up dev mesh0
sudo ip link set up dev bat0
sudo ip addr add 10.10.0.11/24 dev bat0
sudo batctl meshif bat0 originators   # routing table
```

Behavior varies by kernel version, driver, and firmware, so validate on the target hardware.

#### Mesh Design Guidance for Robots

- Separate **fixed infrastructure nodes** (stable, powered, well-placed antennas) from **mobile robot nodes**. Use robots as opportunistic relays only when necessary.
- Keep the control plane (heartbeat, stop commands) working when the mesh partitions. Every robot needs a safe autonomous behavior on isolation.
- Bound mesh convergence time: routing protocol timers that are too slow make a robot's link appear dead while paths reconverge.

---

### Topology Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Robot Wireless Connectivity Topologies (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Robot Wireless Connectivity Topologies (svg_diagram)</text>
<rect x="290" y="44" width="180" height="44" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="380" y="71" font-family="sans-serif" font-size="13" text-anchor="middle">Edge Server / Fleet Manager</text>
<line x1="340" y1="88" x2="130" y2="150" stroke="#555555" stroke-width="2" />
<line x1="380" y1="88" x2="380" y2="150" stroke="#555555" stroke-width="2" />
<line x1="420" y1="88" x2="630" y2="150" stroke="#555555" stroke-width="2" />
<rect x="50" y="150" width="160" height="44" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="130" y="169" font-family="sans-serif" font-size="13" text-anchor="middle">Wi-Fi APs</text>
<text x="130" y="185" font-family="sans-serif" font-size="11" text-anchor="middle">(wired backhaul)</text>
<rect x="300" y="150" width="160" height="44" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="380" y="169" font-family="sans-serif" font-size="13" text-anchor="middle">5G gNB + UPF</text>
<text x="380" y="185" font-family="sans-serif" font-size="11" text-anchor="middle">(scheduled radio)</text>
<rect x="550" y="150" width="160" height="44" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="630" y="169" font-family="sans-serif" font-size="13" text-anchor="middle">Mesh gateway node</text>
<text x="630" y="185" font-family="sans-serif" font-size="11" text-anchor="middle">(multi-hop backhaul)</text>
<line x1="130" y1="194" x2="90" y2="270" stroke="#555555" stroke-dasharray="5,4" />
<line x1="130" y1="194" x2="170" y2="270" stroke="#555555" stroke-dasharray="5,4" />
<line x1="380" y1="194" x2="380" y2="270" stroke="#555555" stroke-dasharray="5,4" />
<line x1="630" y1="194" x2="630" y2="230" stroke="#555555" stroke-width="2" />
<rect x="560" y="230" width="140" height="30" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="630" y="250" font-family="sans-serif" font-size="12" text-anchor="middle">Relay node</text>
<line x1="600" y1="260" x2="570" y2="290" stroke="#555555" stroke-dasharray="5,4" />
<line x1="660" y1="260" x2="690" y2="290" stroke="#555555" stroke-dasharray="5,4" />
<rect x="50" y="270" width="80" height="34" rx="17" fill="#ffffff" stroke="#333333" />
<text x="90" y="291" font-family="sans-serif" font-size="12" text-anchor="middle">Robot A</text>
<rect x="130" y="270" width="80" height="34" rx="17" fill="#ffffff" stroke="#333333" />
<text x="170" y="291" font-family="sans-serif" font-size="12" text-anchor="middle">Robot B</text>
<rect x="340" y="270" width="80" height="34" rx="17" fill="#ffffff" stroke="#333333" />
<text x="380" y="291" font-family="sans-serif" font-size="12" text-anchor="middle">Robot C</text>
<rect x="530" y="290" width="80" height="34" rx="17" fill="#ffffff" stroke="#333333" />
<text x="570" y="311" font-family="sans-serif" font-size="12" text-anchor="middle">Robot D</text>
<rect x="650" y="290" width="80" height="34" rx="17" fill="#ffffff" stroke="#333333" />
<text x="690" y="311" font-family="sans-serif" font-size="12" text-anchor="middle">Robot E</text>
<text x="380" y="344" font-family="sans-serif" font-size="11" text-anchor="middle">Solid lines: infrastructure or backhaul links. Dashed lines: robot radio links.</text>
</svg>

---

### Technology Comparison

| Criterion | Wi-Fi (6/6E/7) | Private 5G (SA) | Mesh (802.11s / MANET) |
| --- | --- | --- | --- |
| Spectrum | Unlicensed | Licensed, shared, or local license | Usually unlicensed, sometimes licensed (proprietary radios) |
| Medium access | Contention (CSMA/CA, OFDMA) | Scheduled by gNB | Contention or TDMA (waveform-dependent) |
| Latency predictability | Moderate, long tail under load | Higher, scheduler-controlled | Lower, grows with hops |
| Mobility/handover | Client-driven roaming (tune 802.11r/k/v) | Network-controlled handover | Path re-selection, varies by protocol |
| Infrastructure | Wired APs | gNB, core, site planning | Minimal, ad hoc possible |
| Cost and complexity | Low | High | Low to medium (commodity), high (proprietary) |
| Typical fit | Warehouses, labs, most indoor fleets | Large industrial sites, high-reliability needs, campus-wide coverage | Infrastructure-poor sites, outdoor, swarms, disaster response |

```mermaid
flowchart TD
    S[Start: define robot and site] --> Q1{Fixed wired infrastructure feasible?}
    Q1 -- No --> M[Mesh or MANET radios]
    Q1 -- Yes --> Q2{Need scheduled low-latency and wide-area mobility?}
    Q2 -- Yes --> Q3{Budget and expertise for private cellular?}
    Q3 -- Yes --> C[Private 5G SA with edge UPF]
    Q3 -- No --> W[Wi-Fi with fast roaming and surveyed APs]
    Q2 -- No --> W
    W --> Q4{Coverage gaps remain?}
    Q4 -- Yes --> H[Hybrid: Wi-Fi plus mesh backhaul]
    Q4 -- No --> D[Deploy and validate]
    C --> D
    M --> D
    H --> D
```

Hybrid designs are common: Wi-Fi for robot access, mesh for backhaul to hard-to-wire areas, and cellular as a failover path.

---

### Middleware and Transport over Wireless

#### ROS 2 and DDS over Wi-Fi

ROS 2 uses DDS (Data Distribution Service) and the RTPS wire protocol by default. Out of the box, DDS implementations rely on UDP multicast for participant discovery, which performs poorly on Wi-Fi because multicast is sent at a low basic rate, is unacknowledged, and is often filtered by APs or disabled for power saving. Typical symptoms include nodes that do not discover each other, slow startup, and discovery traffic that loads the channel as the number of nodes grows.

Mitigations, depending on ROS 2 distribution and RMW implementation (verify against the documentation of the exact version in use):

```bash
# Restrict discovery to the local subnet (ROS 2 Iron and later)
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET

# Or use unicast static peers and disable multicast reliance (Iron and later)
export ROS_AUTOMATIC_DISCOVERY_RANGE=SYSTEM_DEFAULT
export ROS_STATIC_PEERS="192.168.10.10;192.168.10.11"

# Fast DDS Discovery Server: a central discovery point instead of multicast
fastdds discovery --server-id 0
export ROS_DISCOVERY_SERVER="192.168.10.10:11811"

# Zenoh-based RMW: designed for constrained and routed networks
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd    # start the Zenoh router
```

#### QoS Profiles for Lossy Links

Reliable delivery retransmits lost samples. On a lossy wireless link this causes head-of-line blocking and bursts of stale data after a recovery. Choose the policy per topic.

```python
from rclpy.qos import (QoSProfile, ReliabilityPolicy, HistoryPolicy,
                       DurabilityPolicy)

# High-rate sensor stream: newest sample wins, never retransmit
sensor_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    durability=DurabilityPolicy.VOLATILE,
)

# Mission-critical command or state: reliable, but small queue to bound staleness
command_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=5,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
)
```

Additional practices:

- **Compress before you transmit.** Use compressed image transports and point-cloud compression instead of raw messages.
- **Throttle topics** to the rate the remote consumer needs (for example, with `topic_tools`).
- **Mind fragmentation.** Large DDS messages are fragmented into many UDP datagrams, and losing any fragment loses the whole sample under best-effort. Keep messages small or tune the RMW fragment and message-size settings (implementation-specific).
- **Use a VPN or overlay** (for example, WireGuard) when traffic crosses subnets. WireGuard tolerates endpoint IP changes, which helps with roaming.

#### Protocol Selection

| Need | Good fit | Note |
| --- | --- | --- |
| Real-time video | RTP/WebRTC over UDP | Congestion-aware, adaptive bitrate |
| Command and telemetry pub/sub | DDS/RTPS, Zenoh, MQTT | MQTT runs over TCP and suffers head-of-line blocking on lossy links |
| Bulk transfer | TCP, QUIC | Use rate limiting and low priority marking |
| Multi-path resilience | MPTCP, bonding overlays, application-level redundancy | Combines Wi-Fi and cellular paths |

---

### Reliability Engineering

#### Link-Loss Behavior

A robot must have a defined behavior when the link degrades or disappears. A typical design uses a heartbeat with a timeout:

$$T_{timeout} > k \cdot T_{hb} + J_{p99}$$

where $T_{hb}$ is the heartbeat period, $k$ is the number of tolerated consecutive misses (commonly 3 or more), and $J_{p99}$ is the 99th-percentile network jitter measured on the actual site. This is a practical heuristic, not a standard [Inference].

On timeout, the robot transitions through a graded set of safe behaviors: hold position, stop with controlled deceleration, return to a known safe zone, or continue autonomously, depending on the application's safety analysis. The safety function itself should not depend on the wireless link unless it has been designed and certified for that purpose.

#### Link Monitor Example

The following Python watchdog reads signal strength and round-trip time, smooths the signal with an exponentially weighted moving average, and applies hysteresis so it does not flap between states. It parses the output of `iw` and `ping`, whose exact text formats can vary between versions.

```python
#!/usr/bin/env python3
"""Wireless link watchdog with hysteresis (Linux, requires `iw` and `ping`)."""
import re
import subprocess
import time
from enum import Enum


class LinkState(Enum):
    GOOD = "good"
    DEGRADED = "degraded"
    LOST = "lost"


SIGNAL_RE = re.compile(r"signal:\s*(-?\d+)\s*dBm")
RTT_RE = re.compile(r"time=([\d.]+)\s*ms")


def read_signal_dbm(iface: str):
    try:
        out = subprocess.run(
            ["iw", "dev", iface, "link"],
            capture_output=True, text=True, timeout=1.0, check=False,
        ).stdout
    except (subprocess.TimeoutExpired, FileNotFoundError):
        return None
    if "Not connected" in out:
        return None
    match = SIGNAL_RE.search(out)
    return int(match.group(1)) if match else None


def ping_rtt_ms(host: str):
    try:
        out = subprocess.run(
            ["ping", "-c", "1", "-W", "1", host],
            capture_output=True, text=True, timeout=2.0, check=False,
        ).stdout
    except (subprocess.TimeoutExpired, FileNotFoundError):
        return None
    match = RTT_RE.search(out)
    return float(match.group(1)) if match else None


class LinkWatchdog:
    def __init__(self, iface, peer, degrade_dbm=-72, recover_dbm=-65,
                 rtt_limit_ms=50.0, lost_after=3, alpha=0.3):
        self.iface, self.peer = iface, peer
        self.degrade_dbm, self.recover_dbm = degrade_dbm, recover_dbm
        self.rtt_limit_ms, self.lost_after, self.alpha = rtt_limit_ms, lost_after, alpha
        self.state = LinkState.GOOD
        self.ewma = None
        self.misses = 0
        self.bad_streak = 0
        self.good_streak = 0

    def step(self):
        sig = read_signal_dbm(self.iface)
        rtt = ping_rtt_ms(self.peer)

        # Count consecutive probe failures (no signal or no reply)
        self.misses = self.misses + 1 if (sig is None or rtt is None) else 0
        if self.misses >= self.lost_after:
            self.state = LinkState.LOST
            return self.state, sig, rtt

        if sig is not None:
            self.ewma = sig if self.ewma is None else (
                self.alpha * sig + (1 - self.alpha) * self.ewma)

        bad = ((self.ewma is not None and self.ewma < self.degrade_dbm) or
               (rtt is not None and rtt > self.rtt_limit_ms))
        good = ((self.ewma is not None and self.ewma > self.recover_dbm) and
                (rtt is not None and rtt <= self.rtt_limit_ms))

        self.bad_streak = self.bad_streak + 1 if bad else 0
        self.good_streak = self.good_streak + 1 if good else 0

        # Hysteresis: require several consecutive samples before switching state
        if self.state == LinkState.GOOD and self.bad_streak >= 3:
            self.state = LinkState.DEGRADED
        elif self.state in (LinkState.DEGRADED, LinkState.LOST) and self.good_streak >= 5:
            self.state = LinkState.GOOD
        elif self.state == LinkState.LOST and sig is not None and rtt is not None:
            self.state = LinkState.DEGRADED
        return self.state, sig, rtt


if __name__ == "__main__":
    wd = LinkWatchdog("wlan0", "192.168.10.1")
    while True:
        state, sig, rtt = wd.step()
        print(f"state={state.value} signal={sig} dBm ewma={wd.ewma} rtt={rtt} ms")
        time.sleep(1.0)
```

**Output**

```text
state=good signal=-58 dBm ewma=-58 rtt=2.9 ms
state=good signal=-66 dBm ewma=-60.4 rtt=3.4 ms
state=good signal=-75 dBm ewma=-65.1 rtt=8.7 ms
state=degraded signal=-78 dBm ewma=-69.3 rtt=61.0 ms
state=lost signal=None ewma=-69.3 rtt=None
```

In a real robot, publish the state to the behavior layer (for example, as a ROS 2 topic) and have the planner react: slow down, stop, or navigate back toward coverage.

#### Redundancy and Failover

- **Dual-radio links:** two independent radios (for example, Wi-Fi plus 5G), with the application or an overlay choosing the best path or duplicating critical packets.
- **Multi-path transports:** MPTCP or application-level redundancy for control traffic.
- **Coverage-aware navigation:** the planner avoids zones with known poor coverage, using a signal-strength map collected from earlier runs.
- **Store-and-forward:** buffer non-urgent data locally and upload when connectivity returns.

#### Traffic Shaping and Marking

Prioritize control traffic over bulk data on the robot's uplink. On Linux, `tc` and packet marking can do this. The example below marks traffic in the default DDS port range with a high-priority DSCP class, then applies a per-class queueing discipline (adapt ports to your DDS domain and RMW).

```bash
# Mark DDS UDP traffic (example port range) with DSCP EF
sudo iptables -t mangle -A OUTPUT -p udp --dport 7400:7500 -j DSCP --set-dscp-class EF

# Cap bulk traffic with a simple token bucket on the interface (example values)
sudo tc qdisc add dev wlan0 root tbf rate 20mbit burst 32kbit latency 50ms
```

Whether DSCP markings survive and translate to WMM categories depends on the AP and driver. Verify with packet captures.

---

### Security

Wireless links expose robots to eavesdropping, injection, and denial of service. Baseline controls:

- **WPA3-SAE or WPA3-Enterprise (802.1X with EAP-TLS)** with per-device certificates for fleets, so a lost robot's credential can be revoked individually.
- **Protected Management Frames (802.11w):** mitigates deauthentication and disassociation attacks. It is mandatory on 6 GHz and with WPA3.
- **Network segmentation:** separate robot, operator, and guest VLANs or slices, with firewall rules limiting robot traffic to required services.
- **End-to-end encryption above the radio:** a VPN such as WireGuard, or SROS2 (DDS-Security) for ROS 2, so security does not depend on the wireless layer alone.
- **5G:** SIM/eSIM-based mutual authentication and encryption are built in. Protect SIM provisioning and core credentials, and isolate the UPF from enterprise networks.
- **Jamming resilience:** radio jamming cannot be fully prevented in software. Design the safe-state behavior assuming the link can be lost at any time.
- **Rogue AP detection and monitoring:** wireless intrusion detection on the AP infrastructure, and logging of client association events.

---

### Site Survey, Testing, and Validation

#### Planning and Survey

1. **Predictive model:** start from floor plans and material attenuation to estimate AP or gNB placement.
2. **Passive survey:** measure RSSI and SNR, noise floor, and channel utilization across the whole robot route, at robot antenna height, with the actual robot radio.
3. **Active survey:** measure throughput, loss, and latency with traffic (for example, `iperf3`) at sampled points.
4. **Re-survey after layout changes.** Moving racks, pallets, or machines changes propagation.

#### Measurement Tools

```bash
# Throughput and loss, UDP at 20 Mbps for 30 s, robot as client
iperf3 -c 192.168.10.1 -u -b 20M -t 30

# Latency distribution at a high sample rate (requires privileges for small intervals)
sudo ping -i 0.02 -c 500 192.168.10.1

# Path and per-hop loss
mtr --report --report-cycles 100 192.168.10.1

# Per-station Wi-Fi stats (retries and failures indicate a poor link)
iw dev wlan0 station dump
```

#### Network Emulation for Software Testing

Emulate degraded links in the lab to test robot behavior without a physical radio environment. `netem` adds delay, jitter, loss, and rate limits:

```bash
# Add 40 ms delay with 15 ms jitter, 2% loss, and 10 Mbit/s rate limit
sudo tc qdisc add dev eth0 root netem delay 40ms 15ms distribution normal loss 2% rate 10mbit

# Inspect and remove
tc qdisc show dev eth0
sudo tc qdisc del dev eth0 root
```

Test scenarios to include in CI or hardware-in-the-loop:

- Latency steps and jitter spikes during teleoperation.
- Total link loss for varied durations, with verification of the robot's safe-state transitions.
- Bandwidth collapse (for example, from 50 Mbps to 1 Mbps) with verification that video adapts and control traffic keeps priority.
- Multicast discovery failure and recovery after roaming.

Note that `netem` on a wired interface does not reproduce radio-specific effects such as contention, rate adaptation, and roaming gaps, so also test on the real wireless network.

---

### Worked Design Example

**Scenario:** a fleet of 20 warehouse AMRs (autonomous mobile robots), each sending 4 Mbps of compressed video and 1 Mbps of telemetry, with 100 Hz velocity commands and a 3 m/s maximum speed. Coverage must be continuous across a large metal-racked floor.

1. **Aggregate load:** $20 \times (4 + 1) = 100$ Mbps of uplink application traffic, plus overhead.
2. **Capacity reasoning:** effective Wi-Fi throughput per AP is commonly well below PHY rate, often around half or less under contention [Inference]. Splitting robots across several APs on non-overlapping channels reduces per-cell contention.
3. **Band plan:** 5 GHz non-DFS (and 6 GHz where allowed) for robots, 2.4 GHz avoided.
4. **Roaming:** a single SSID with WPA3 and 802.11r/k/v, APs spaced so cell overlap is sufficient for the roam-threshold margin at robot speed, and all roaming tested at operating speed.
5. **Discovery:** unicast static peers or a discovery server or Zenoh router on an on-site edge server, instead of multicast discovery.
6. **Control traffic:** small best-effort UDP messages with a heartbeat timeout tuned from measured jitter, with the robot stopping safely when the timeout fires.
7. **Video:** hardware-encoded stream with adaptive bitrate, and lower-priority marking than control.
8. **Validation:** walk-through survey, iperf3 loaded tests, scheduled roaming tests, and a link-loss drill.

If the site later requires tighter latency guarantees or wider campus mobility, evaluate private 5G SA with an edge UPF. If parts of the site cannot receive wired backhaul, add mesh backhaul links.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Testing only with a stationary robot | Roaming and fading problems appear only in production | Test at operating speed along real routes |
| Relying on multicast discovery over Wi-Fi | Nodes fail to discover each other, or discovery floods the channel | Discovery server, static peers, or Zenoh |
| Reliable QoS on high-rate sensors | Latency bursts and stale data after loss | Best-effort with depth 1 for streams |
| Sending raw point clouds or images | Channel saturation | Compression, throttling, downsampling |
| Using DFS channels for critical links | Channel vacate events drop connectivity | Non-DFS channels where permitted |
| Too many SSIDs or low basic rates | Wasted airtime from beacons and slow management frames | Minimal SSIDs, disable legacy rates |
| Long mesh chains of robots | Latency and throughput collapse | Fixed relay nodes, dual-radio backhaul, fewer hops |
| No defined link-loss behavior | Unsafe or undefined robot actions | Heartbeat timeout with graded safe states |
| Ignoring antenna placement | Nulls and body shadowing | Antenna diversity, mounting survey, testing on the actual chassis |
| Trusting vendor peak-rate numbers | Overprovisioning and missed SLAs | Measure with the target traffic mix |

---

**Conclusion**

Wireless robotics networking is an engineering discipline of managing variability. Wi-Fi offers low cost and broad availability but requires careful roaming, channel planning, and airtime management. 5G offers scheduled access, carrier-grade mobility, and quality-of-service mechanisms at higher cost and deployment effort. Mesh networking extends coverage without wired backhaul but trades away throughput and latency with each hop. In all cases, robust systems combine accurate site measurement, traffic-appropriate middleware settings, security layered above the radio, redundancy where justified, and explicit, tested behavior for degraded and lost links.

**Related Topics**

- Quality of Service policies in DDS and Zenoh
- Time-Sensitive Networking (TSN) and 5G-TSN integration
- Network slicing and 5QI configuration for industrial automation
- Wi-Fi 7 Multi-Link Operation for redundancy
- Multipath transports (MPTCP, QUIC multipath)
- Fleet management architectures and edge computing
- SROS2 and DDS-Security
- Radio site surveying and RF propagation modeling
- Delay-tolerant networking and store-and-forward messaging
- Safety standards for wireless control of mobile machinery