## WiFi Standards and Industrial Roaming


### Scope and Definitions

Mobile robots (AMRs, AGVs, mobile manipulators), handheld terminals, and wireless I/O in automation plants depend on IEEE 802.11 (Wi-Fi) for connectivity that cabling cannot provide. Wi-Fi is a contention-based, shared-medium technology designed for best-effort traffic. Using it for moving machines requires understanding three things: what each standard generation offers, how a moving client switches between access points (roaming), and where Wi-Fi's limits require application-level mitigation.

| Term | Meaning |
| --- | --- |
| **STA** | Station, any 802.11 client device (a robot's wireless NIC) |
| **AP** | Access point, the infrastructure device that bridges wireless clients to the wired network |
| **BSS / BSSID** | Basic Service Set, one AP's cell. The BSSID is its radio MAC address |
| **ESS** | Extended Service Set, multiple APs sharing an SSID that appear as one network |
| **Roaming** | A STA's transition from one AP (BSSID) to another within the same ESS |
| **RSSI / SNR** | Received signal strength (dBm) and signal-to-noise ratio (dB) |
| **MCS** | Modulation and Coding Scheme index, selecting modulation order and code rate |
| **EDCA / WMM** | Enhanced Distributed Channel Access, the 802.11 QoS mechanism, and its Wi-Fi Alliance certification (Wi-Fi Multimedia) |
| **DFS** | Dynamic Frequency Selection, mandatory radar avoidance on some 5 GHz channels |
| **PMK / PTK** | Pairwise Master Key and Pairwise Transient Key, the session keys derived by WPA authentication |
| **FT** | Fast BSS Transition (IEEE 802.11r), a key-hierarchy extension that shortens roams |

**Key Points**

- Wi-Fi is **not deterministic**. Contention, retransmission, interference, and client roaming all add latency variance. Design for bounded *probabilistic* behavior and make the application tolerant of outages.
- Roaming quality is decided by the **client** (when and where to roam), the **infrastructure** (how fast keys and state move), and the **RF design** (how much overlap exists). All three must be engineered together.
- Wi-Fi must not carry safety functions. Safety-rated communication needs a certified channel independent of general-purpose wireless.

### Wi-Fi Standards Evolution

| Name | IEEE amendment | Year | Bands | Max channel width | Max modulation | Headline features | Theoretical max PHY rate |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Wi-Fi 4 | 802.11n | 2009 | 2.4 / 5 GHz | 40 MHz | 64-QAM | MIMO, frame aggregation | 600 Mbps (4 streams) |
| Wi-Fi 5 | 802.11ac | 2013 | 5 GHz | 160 MHz | 256-QAM | Downlink MU-MIMO, beamforming | about 6.9 Gbps (8 streams) |
| Wi-Fi 6 | 802.11ax | 2021 | 2.4 / 5 GHz | 160 MHz | 1024-QAM | OFDMA, uplink MU, BSS Color, Target Wake Time | about 9.6 Gbps (8 streams) |
| Wi-Fi 6E | 802.11ax in 6 GHz | 2021 onward | adds 6 GHz | 160 MHz | 1024-QAM | Clean spectrum, WPA3 mandatory, no legacy devices | same as Wi-Fi 6 |
| Wi-Fi 7 | 802.11be | approved 2024 | 2.4 / 5 / 6 GHz | 320 MHz (6 GHz) | 4096-QAM | Multi-Link Operation, multi-RU, preamble puncturing, Restricted TWT | about 46 Gbps (16 streams) |
| Wi-Fi 8 | 802.11bn (UHR) | in development | 2.4 / 5 / 6 GHz | not finalized | not finalized | Focus on reliability, tail latency, multi-AP coordination [Unverified: scope and schedule may change before ratification] | n/a |

The 802.11-2020 base standard consolidated earlier amendments, including 802.11r, k, v, and w, which are central to roaming. Other members of the family serve niches: 802.11ah (HaLow, sub-GHz, long range and low rate), 802.11ad/ay (60 GHz, short-range high-capacity links), and 802.11p/bd (vehicular V2X).

#### PHY Rate Calculation

The raw PHY rate of an OFDM-based link is:

$$R_{\text{PHY}} = \frac{N_{SD} \cdot N_{BPSCS} \cdot R_c \cdot N_{SS}}{T_{\text{sym}}}$$

where $N_{SD}$ is the number of data subcarriers, $N_{BPSCS}$ the bits per subcarrier per stream ($\log_2$ of the QAM order), $R_c$ the coding rate, $N_{SS}$ the number of spatial streams, and $T_{\text{sym}} = T_{DFT} + T_{GI}$ the symbol duration including the guard interval.

**Example**

Wi-Fi 6 (802.11ax), 80 MHz, 1024-QAM, rate 5/6, one stream, 0.8 µs guard interval. Here $N_{SD}=980$, $N_{BPSCS}=10$, and $T_{\text{sym}}=12.8+0.8=13.6\ \mu s$:

$$R_{\text{PHY}} = \frac{980 \cdot 10 \cdot (5/6) \cdot 1}{13.6\times10^{-6}} \approx 600.5\ \text{Mbps}$$

Wi-Fi 7 (802.11be), 320 MHz, 4096-QAM, rate 5/6, one stream, 0.8 µs guard interval. Here $N_{SD}=3920$ and $N_{BPSCS}=12$:

$$R_{\text{PHY}} = \frac{3920 \cdot 12 \cdot (5/6)}{13.6\times10^{-6}} \approx 2882\ \text{Mbps per stream}$$

Sixteen streams give about 46 Gbps. A robot with a 2x2 NIC at 40 MHz and 1024-QAM reaches about 573 Mbps PHY rate in ideal conditions.

**Key Points**

- PHY rate is a ceiling reached only at very high SNR. A robot at the cell edge may run at a small fraction of it.
- Real application throughput is typically about 50 to 70 percent of the PHY rate because of preambles, interframe spaces, acknowledgments, and contention [Inference: efficiency depends on frame size, aggregation, and load].
- Information-theoretic capacity follows the Shannon bound, $C = B \log_2(1 + \text{SNR})$, so doubling channel width doubles the bound only if SNR per hertz is maintained.

#### Generation Features That Matter for Mobile Industrial Use

| Feature | Introduced | Industrial relevance |
| --- | --- | --- |
| **MIMO and beamforming** | 802.11n / ac | Improves link robustness in multipath-rich metallic spaces |
| **OFDMA** | 802.11ax | Serves many clients with small packets (telemetry) in one transmission, cutting contention overhead |
| **BSS Color** | 802.11ax | Lets neighboring cells on the same channel distinguish each other's frames, improving spatial reuse |
| **Target Wake Time** | 802.11ax | Scheduled wake-ups for battery sensors, rarely needed on powered robots |
| **6 GHz band** | Wi-Fi 6E | Less interference, no DFS in most regulatory domains, WPA3 required |
| **Multi-Link Operation (MLO)** | 802.11be | Uses several bands or channels concurrently between one AP and one client to improve throughput and cut latency tails [Unverified: actual gains depend on chipset and mode] |
| **Restricted TWT** | 802.11be | Reserves protected service periods for latency-sensitive flows [Unverified: product support is still maturing] |

MLO operates between one AP multi-link device and one client multi-link device. It is **not** a mechanism for simultaneous association to two different APs, so it does not by itself remove inter-AP roaming gaps. Multi-AP coordination is a goal of later work [Unverified].

### Spectrum and Channel Planning

| Band | Channels (20 MHz) | Characteristics | Industrial notes |
| --- | --- | --- | --- |
| **2.4 GHz** | 3 non-overlapping (1, 6, 11) in common plans | Long range, heavily congested (Bluetooth, microwave ovens, legacy devices) | Avoid for robot control traffic when possible. Disable 802.11b rates |
| **5 GHz** | Up to 25 in the US (UNII-1, 2A, 2C, 3) | Good capacity, DFS required on UNII-2A and 2C | Workhorse band. DFS events can interrupt service |
| **6 GHz** | 59 in the US (1.2 GHz of spectrum), fewer in Europe (about 500 MHz) | Clean spectrum, WPA3 required, power rules depend on indoor or outdoor and automated frequency coordination [Unverified: regulatory-domain dependent] | Excellent for dense indoor deployments, check regional rules for vehicle-mounted use |

Wider channels raise peak rate but cut the number of non-overlapping channels. In multi-AP deployments, 20 MHz (or 40 MHz where spectrum allows) with careful reuse often outperforms 80 MHz channels that force co-channel interference between neighboring cells. For 6 GHz, channel counts by width are 59 (20 MHz), 29 (40 MHz), 14 (80 MHz), 7 (160 MHz), and 3 (320 MHz).

**DFS and roaming.** On DFS channels the AP must monitor for radar (a channel availability check, typically on the order of a minute before first use on many channels, longer on some) and must vacate when radar is detected. Clients are then interrupted and must scan. Passive-only scanning on DFS channels also slows client scans. Critical robot routes near airports, ports, or weather radar may be better served by non-DFS channels or 6 GHz [Unverified: timers and channel lists vary by regulatory domain].

**6 GHz scanning.** Scanning 59 channels is impractical for a moving client. Wi-Fi 6E defines 15 Preferred Scanning Channels (PSC), spaced every fourth 20 MHz channel, plus Reduced Neighbor Reports (RNR) in 2.4 and 5 GHz beacons that advertise 6 GHz APs. This lets clients find 6 GHz neighbors without sweeping the band.

### Radio Propagation in Industrial Environments

Industrial sites are harsh for RF: metal racking, machinery, reflective surfaces, moving forklifts, variable-frequency drives and welders (electrical noise), and large open volumes with strong multipath.

**Free-space path loss** (distance $d$ in km, frequency $f$ in MHz):

$$\text{FSPL(dB)} = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

A log-distance model extends this to obstructed indoor spaces:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

with path-loss exponent $n$ (about 2 in free space, often 2.5 to 4 in cluttered industrial interiors [Inference]) and shadowing term $X_\sigma$ (zero-mean, in dB).

**Example (cell radius from a link budget)**

Assume 5.5 GHz, EIRP of 17 dBm at the AP, a 3 dBi client antenna, and a target edge RSSI of -67 dBm. At $d_0 = 1$ m, FSPL = $-60 + 74.8 + 32.44 \approx 47.3$ dB. Allowed path loss:

$$PL_{\max} = 17 + 3 - (-67) = 87\ \text{dB}$$

With $n = 3$ and no margin:

$$d = 10^{(87-47.3)/30} \approx 21\ \text{m}$$

Reserving an 8 dB shadow-fade margin (allowed loss 79 dB):

$$d = 10^{(79-47.3)/30} \approx 11.4\ \text{m}$$

Margins and exponents must come from a site survey, but the example shows why industrial cells are much smaller than free-space estimates suggest.

**Noise floor** for a 20 MHz channel with a 6 dB receiver noise figure:

$$N = -174 + 10\log_{10}(20\times10^{6}) + 6 \approx -95\ \text{dBm}$$

An edge RSSI of -67 dBm therefore yields an SNR of about 28 dB, enough for mid-to-high MCS rates in clean conditions. Interference raises the effective noise floor and lowers this figure.

**Doppler.** The Doppler shift is $f_d = v f_c / c$. For an AMR at 2 m/s on 5.5 GHz it is about 37 Hz, and even a forklift at 20 m/s gives about 370 Hz. Both are small compared with the 78.125 kHz subcarrier spacing of 802.11ax, so mobility affects roaming and rate adaptation far more than the physical layer.

**Uplink-limited links.** Client radios usually transmit at lower power with smaller antennas than APs. An AP transmitting at high power creates a link where the client hears the AP but the AP cannot hear the client. Match AP transmit power to what the client can achieve.

### MAC Behavior and Latency

Wi-Fi uses CSMA/CA: a station senses the medium, waits for an arbitration interframe space plus a random backoff, and transmits. Collisions or missing acknowledgments trigger retransmission with a larger contention window.

EDCA provides four access categories with different parameters (typical values for OFDM PHYs; slot time 9 µs):

| Access category | Typical use | AIFSN | CWmin | CWmax |
| --- | --- | --- | --- | --- |
| AC_VO | Voice, urgent control | 2 | 3 | 7 |
| AC_VI | Video | 2 | 7 | 15 |
| AC_BE | Best effort (default) | 3 | 15 | 1023 |
| AC_BK | Background | 7 | 15 | 1023 |

IP traffic maps to access categories through DSCP-to-User-Priority mapping (commonly following the IETF guidance for 802.11 mapping): EF generally to voice, AF41 to video, default to best effort, CS1 to background. Marking only works if every hop (robot stack, AP, controller) preserves and honors the marks.

**Latency budget.** One-way delay across the wireless hop decomposes as:

$$L = L_{\text{queue}} + L_{\text{contention}} + L_{\text{airtime}} + L_{\text{retry}} + L_{\text{proc}}$$

**Reliability from retransmissions.** If each attempt succeeds with probability $p$ and the retry limit allows $k$ attempts, the residual loss probability is:

$$P_{\text{loss}} = (1 - p)^{k}$$

For $p = 0.9$ and $k = 8$ this is $10^{-8}$. Real wireless errors are bursty and correlated (a fade or a roam affects consecutive attempts), so this figure is optimistic. The practical risk is a *burst* of consecutive losses, not isolated ones.

**Key Points**

- Wi-Fi gives good average latency but a heavy tail. Measure p99 and p99.9, not only the mean.
- Airtime is the scarce resource. A client at a low PHY rate consumes disproportionate airtime. At 6 Mbps it takes 50 times the airtime of a client at 300 Mbps for the same bytes.
- Disable low basic rates (for example, below 12 Mbps on 5 GHz, and all 802.11b rates on 2.4 GHz). This shrinks cells, removes airtime hogs, and encourages earlier roaming.
- Disable client power save on powered robots (`iw dev wlan0 set power_save off`) to avoid wake-up latency.

### Roaming Fundamentals

An 802.11 STA decides **by itself** when to leave its AP. The standard defines the mechanisms but leaves the algorithm to the client driver and firmware, so behavior differs across NICs and operating systems.

#### Anatomy of a Roam

1. **Trigger:** the STA decides the current link is inadequate (RSSI, rate, retry count, beacon loss).
2. **Scan:** the STA searches for candidate APs, either passively (listening for beacons) or actively (sending probe requests).
3. **Selection:** the STA ranks candidates by RSSI, load information, or vendor logic.
4. **Authentication and reassociation:** 802.11 authentication frames, then a reassociation exchange.
5. **Key establishment:** the 4-way handshake (and, in enterprise security, possibly a full 802.1X/EAP exchange with a RADIUS server).
6. **Network state recovery:** the wired network learns the new location (switch MAC table update) and, if the subnet changed, the client re-acquires an IP address.
7. **Application recovery:** transport connections and middleware sessions recover.

$$T_{\text{roam}} = T_{\text{trigger}} + T_{\text{scan}} + T_{\text{auth/assoc}} + T_{\text{key}} + T_{\text{L3}} + T_{\text{app}}$$

The scan term is often the largest in slow roams:

$$T_{\text{scan}} \approx N_{\text{ch}} \cdot T_{\text{dwell}}$$

A passive dwell must last at least one beacon interval (typically 100 TU, which is 102.4 ms), while an active dwell is often 10 to 40 ms. Scanning 9 channels at 30 ms per channel costs about 270 ms. A passive scan of 9 channels costs at least about 920 ms. During scanning off-channel the client cannot send or receive on its current channel, so scanning itself causes packet loss.

#### Roaming Mechanism Comparison

| Mechanism | What it removes | Typical outage (order of magnitude) |
| --- | --- | --- |
| Full re-scan plus full 802.1X (EAP-TLS) | Nothing | Hundreds of ms to several seconds [Unverified: varies widely with RADIUS latency and client] |
| Targeted scan plus PMK caching / OKC | Repeat 802.1X exchange | Tens to low hundreds of ms |
| 802.11k plus 802.11r (FT) | Long scan and RADIUS round trip | Often tens of ms, with well-behaved clients [Unverified: depends on client and AP implementation] |
| Proprietary industrial roaming | Client-side decision latency, sometimes association itself | Vendors claim single-digit to tens of ms [Unverified: vendor-specific, verify on your hardware] |
| Dual-radio make-before-break | Interruption (second radio pre-associates) | Near zero in principle, with duplicate-handling needed [Inference] |

```mermaid
sequenceDiagram
    participant S as Robot STA
    participant A1 as AP1 current
    participant A2 as AP2 target
    participant R as RADIUS server
    Note over S,R: Initial association with full 802.1X, FT key hierarchy established
    S->>A1: Association Request with Mobility Domain element
    A1->>R: EAP-TLS exchange
    R-->>A1: Accept with MSK
    A1-->>S: 4-way handshake complete, data flows
    Note over S: RSSI drops below roam threshold
    S->>A1: 802.11k Neighbor Report Request
    A1-->>S: Neighbor Report listing AP2 and its channel
    S->>A2: FT Authentication Request with SNonce
    A2-->>S: FT Authentication Response with ANonce
    S->>A2: Reassociation Request with MIC
    A2-->>S: Reassociation Response with GTK
    Note over S,A2: Data resumes, no RADIUS exchange needed
```

### Fast Roaming Standards

| Amendment | Name | Role in roaming |
| --- | --- | --- |
| **802.11k** | Radio Resource Measurement | Neighbor Reports tell the client which APs and channels to scan, so the scan list shrinks from the whole band to a few channels. Beacon reports and link measurements give the network visibility |
| **802.11v** | BSS Transition Management | The AP can *suggest* that a client move (BTM request, including a candidate list and a "disassociation imminent" flag). The client may decline |
| **802.11r** | Fast BSS Transition (FT) | Pre-derives keys within a Mobility Domain so reassociation needs only a two-exchange handshake. Works "over the air" or "over the DS" |
| **802.11w** | Protected Management Frames | Authenticates deauthentication and disassociation frames, preventing spoofed disconnects. Mandatory with WPA3 |
| **OKC** | Opportunistic Key Caching (de facto, vendor-driven) | Shares the PMK among APs so a client can reuse it without a new 802.1X exchange |
| **802.11ai** | Fast Initial Link Setup | Speeds initial association [Unverified: rarely deployed] |

The Wi-Fi Alliance's Voice-Enterprise certification groups 802.11k, v, and r behaviors, which is a useful procurement filter for both clients and APs.

#### FT Key Hierarchy

FT splits the key derivation so that expensive authentication happens once per mobility domain:

$$\text{MSK} \rightarrow \text{PMK-R0} \rightarrow \text{PMK-R1}_{\text{per AP}} \rightarrow \text{PTK}$$

PMK-R0 is derived after the initial 802.1X (or PSK) authentication and held by an R0 key holder (the controller or a cluster member). A PMK-R1 is derived for each target AP, so the client reaching a new AP only needs the FT exchange and a MIC check, not a RADIUS round trip.

**Key Points**

- FT is only as good as the **client**. Some legacy clients fail to associate or behave erratically when the SSID advertises FT. Test the exact NIC, driver, and firmware, or isolate such devices on a separate SSID.
- 802.11k and 802.11v are *assistive*. A client that ignores neighbor reports or BTM requests will still roam by its own rules.
- WPA3 variants have FT counterparts (for example, FT with SAE) [Unverified: support varies by client and AP].
- Where APs cannot share key material (different vendors, no controller), fast roaming typically degrades to a full authentication.

```mermaid
flowchart TD
    A["Associated, monitoring RSSI, rate, retries"] --> B{"Roam trigger met?"}
    B -- No --> A
    B -- Yes --> C["Targeted scan using neighbor report or configured channel list"]
    C --> D{"Candidate better than current by hysteresis margin?"}
    D -- No --> E["Back off, rescan after interval"]
    E --> A
    D -- Yes --> F["Fast roam using FT or OKC"]
    F --> G{"Roam succeeded?"}
    G -- Yes --> H["Update L3 state, notify application layer"]
    G -- No --> I["Fallback: full scan and full authentication"]
    I --> H
    H --> A
```

#### Roam Decision Logic

A robust client policy combines an **absolute** trigger with a **relative** condition to avoid ping-pong:

$$\text{roam if}\quad \text{RSSI}_{\text{cur}} < \theta \;\;\wedge\;\; \text{RSSI}_{\text{cand}} > \text{RSSI}_{\text{cur}} + H$$

with threshold $\theta$ (for example, -67 to -72 dBm for robots, tuned per site) and hysteresis margin $H$ (commonly 5 to 8 dB [Inference: tune empirically]). Too low a $\theta$ produces *sticky clients* that cling to a distant AP at poor rates. Too small an $H$ produces *ping-pong* roaming between two similar APs. Rate-based or retry-based triggers capture cases where RSSI looks acceptable but interference is destroying the link.

### Industrial Roaming Approaches

| Approach | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| **Standards-based client-driven** (k/v/r) | Client scans and roams with FT assist | Multi-vendor, uses commodity hardware | Behavior depends on client, still has a gap |
| **Controller-based** (centralized data plane) | Tunnels (for example, CAPWAP) to a controller that anchors the client's IP and key state | Simple L3 mobility, central policy | Controller is a bottleneck and a failure point |
| **Distributed / cloud-managed** | APs forward locally, share keys within a cluster | Scales well, no data-plane bottleneck | Needs L3 mobility design (see below) |
| **Single-channel / virtual-cell** | All APs share one BSSID and channel, the infrastructure decides which AP serves the client | The client never "roams" | Lower spatial reuse, vendor-specific [Unverified: product availability and behavior vary] |
| **Proprietary industrial roaming** | Vendor-specific polling or scheduling (for example, Siemens iPCF, or dual-radio fast-handoff products in industrial mesh and trackside systems) | Deterministic-style handoff, designed for moving machines | Requires matching vendor clients, lock-in [Unverified: verify vendor claims in your own tests] |
| **Dual-radio make-before-break** | Two NICs on the robot, the second pre-associates to the next AP while the first still serves traffic | Near-zero interruption, higher availability | Cost, power, antenna space, duplicate and reorder handling |
| **Redundant duplication** | Send each packet over two independent links and deduplicate by sequence number (a PRP-like pattern at the application or overlay layer) | Masks single-link loss and roam gaps | Doubles airtime, needs both links healthy to be useful [Inference] |

### Layer 3 Mobility and Network Architecture

If the client crosses a subnet boundary during a roam, its IP address (and any TCP connection or middleware locator bound to it) breaks. Options:

- **Single large L2 domain** for the robot VLAN: simplest, but limits scale and exposes broadcast and multicast storms. Keep it as small as the fleet allows.
- **Controller tunnel / anchor:** the client keeps its IP, traffic is tunneled to the anchor.
- **Overlay fabric:** VXLAN with distributed anycast gateways keeps the same default gateway and subnet available at every access switch [Unverified: requires compatible switching infrastructure].
- **VPN overlay with a stable virtual IP:** WireGuard or similar gives the robot a persistent address across underlay changes. The tunnel re-converges on the new path.
- **Application-level reconnect:** treat IP changes as normal and make sessions resumable.

**Example (ROS 2 / DDS refresher)**

ROS 2 commonly runs over DDS (Data Distribution Service), a data-centric publish/subscribe standard in which participants discover each other by multicast by default and exchange data over UDP locators (IP and port pairs). Roaming interacts with this in three ways:

1. **Multicast on Wi-Fi is unreliable.** APs send multicast at a low rate and only at DTIM intervals, and many access points restrict it. Discovery can be slow or fail.
2. **IP change invalidates locators.** After an L3 roam, peers still hold the old address until discovery refreshes.
3. **Lease expiry.** If the outage exceeds a participant's liveliness lease, peers drop the participant and re-discovery is needed.

Mitigations: unicast discovery through a **Discovery Server** or static peers, a routed fabric such as Zenoh, stable IP via L2 or overlay design, and QoS and lease durations tuned to exceed the p99 roam outage.

```bash
# Fast DDS Discovery Server on a wired host (unicast discovery, no multicast over Wi-Fi)
fastdds discovery --server-id 0 --port 11811

# On each robot, point ROS 2 nodes to the server
export ROS_DISCOVERY_SERVER=<server-ip>:11811
```

Flag names and environment variables can differ between distributions and versions [Unverified: consult the documentation for your ROS 2 distribution and Fast DDS version].

```mermaid
flowchart LR
    subgraph ROBOTS["Mobile robots"]
        R1["AMR 1 with Wi-Fi NIC"]
        R2["AMR 2 with Wi-Fi NIC"]
    end
    subgraph RF["Wireless access layer"]
        AP1["AP1 channel A"]
        AP2["AP2 channel B"]
        AP3["AP3 channel C"]
    end
    subgraph WIRED["Wired infrastructure"]
        SW["Access and distribution switches"]
        CTRL["Controller or cluster key holder"]
        RAD["Redundant RADIUS servers"]
        DS["Discovery server or router"]
    end
    R1 -. roam .-> AP1
    R1 -.-> AP2
    R2 --> AP3
    AP1 --> SW
    AP2 --> SW
    AP3 --> SW
    SW --> CTRL
    SW --> RAD
    SW --> DS
```

### Cell Design and Capacity Planning

#### Overlap Sizing

A robot must complete a roam before it leaves usable coverage. With speed $v$, detection time $T_{\text{detect}}$ (time between crossing the trigger threshold and starting the roam), and roam time $T_{\text{roam}}$, the required overlap distance is:

$$d_{\text{overlap}} \ge v\,(T_{\text{detect}} + T_{\text{roam}}) \cdot S$$

with safety factor $S$ (for example, 1.5 to 2).

**Example**

$v = 2$ m/s, $T_{\text{detect}} = 0.5$ s, $T_{\text{roam}} = 0.15$ s, $S = 1.5$:

$$d_{\text{overlap}} \ge 2 \times 0.65 \times 1.5 \approx 1.95\ \text{m}$$

Both neighboring APs must provide usable signal (for example, at or above -70 dBm with adequate SNR) across that zone.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" role="img" aria-labelledby="cd1">
<title id="cd1">AP Cell Overlap and Roaming Zones (svg_diagram)</title>
<rect x="1" y="1" width="798" height="298" fill="#ffffff" stroke="#999999" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">AP Cell Overlap and Roaming Zones (svg_diagram)</text>
<ellipse cx="160" cy="150" rx="140" ry="85" fill="#2b6cb0" fill-opacity="0.18" stroke="#2b6cb0" />
<ellipse cx="400" cy="150" rx="140" ry="85" fill="#2f855a" fill-opacity="0.18" stroke="#2f855a" />
<ellipse cx="640" cy="150" rx="140" ry="85" fill="#c05621" fill-opacity="0.18" stroke="#c05621" />
<rect x="262" y="95" width="36" height="110" fill="#f6ad55" fill-opacity="0.55" />
<rect x="502" y="95" width="36" height="110" fill="#f6ad55" fill-opacity="0.55" />
<circle cx="160" cy="110" r="10" fill="#2b6cb0" />
<circle cx="400" cy="110" r="10" fill="#2f855a" />
<circle cx="640" cy="110" r="10" fill="#c05621" />
<text x="160" y="90" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">AP1 (channel A)</text>
<text x="400" y="90" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">AP2 (channel B)</text>
<text x="640" y="90" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">AP3 (channel C)</text>
<line x1="30" y1="190" x2="770" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="60" y="212" font-family="sans-serif" font-size="12" fill="#111111">Robot path</text>
<text x="280" y="236" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Roam zone 1</text>
<text x="520" y="236" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Roam zone 2</text>
<text x="400" y="274" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444444">Overlap length must cover v x (detect time + roam time) x safety factor. Adjacent cells use different channels.</text>
</svg>

#### Capacity per Cell

Per-client airtime fraction is approximately:

$$\rho_i \approx \frac{R_i}{\eta\, r_i}$$

with offered load $R_i$, MAC efficiency $\eta$, and the client's current PHY rate $r_i$. To keep latency low, keep total utilization below a target $\rho_{\text{target}}$ (about 40 to 50 percent is a common planning figure [Inference]). For identical clients, the maximum count is:

$$N_{\max} = \frac{\rho_{\text{target}}\,\eta\, r}{R}$$

**Example**

$\rho_{\text{target}} = 0.4$, $\eta = 0.55$, typical client PHY rate $r = 144$ Mbps, per-robot load $R = 5$ Mbps (compressed video plus telemetry):

$$N_{\max} = \frac{0.4 \times 0.55 \times 144}{5} \approx 6.3$$

So plan about 6 such robots per AP channel. Fleet-wide aggregation points (such as a fleet manager) should be wired.

#### Channel and Power Planning

- Use a channel reuse pattern in which co-channel APs are separated by enough distance that their interference stays below the noise-plus-margin level of the cell. Three or more distinct channels along a robot route is a common minimum.
- Set AP transmit power to the *minimum* that meets edge-coverage goals, not the maximum. Large cells reduce capacity and worsen co-channel interference.
- Use N+1 coverage so that if one AP fails, neighbors still cover the route, since every robot in that cell roams simultaneously.
- Mount APs and choose antennas to match geometry. Directional antennas along racking aisles, omnidirectional or downtilted antennas in open halls, and industrial-rated (IP65/67, extended temperature) enclosures where needed.
- Limit the number of SSIDs, since each one adds beacon overhead. A dedicated robot SSID on 5 or 6 GHz only is typical.

### Client Configuration

#### Linux Client (wpa_supplicant)

**Example**

```conf
# /etc/wpa_supplicant/wpa_supplicant-wlan0.conf (illustrative)
ctrl_interface=/run/wpa_supplicant
update_config=0
ap_scan=1

network={
    ssid="PLANT-ROBOTS"
    key_mgmt=FT-EAP WPA-EAP          # prefer FT, fall back to plain 802.1X
    eap=TLS
    identity="amr-017"
    ca_cert="/etc/certs/ca.pem"
    client_cert="/etc/certs/amr-017.pem"
    private_key="/etc/certs/amr-017.key"
    ieee80211w=1                     # PMF optional, set 2 (required) when all APs support it
    proactive_key_caching=1          # reuse cached PMK where the infrastructure supports it
    scan_freq=5180 5200 5745 5765    # scan only the channels deployed on site
    # bgscan format: simple:<short interval s>:<signal threshold dBm>:<long interval s>
    bgscan="simple:10:-68:120"
}
```

Parameter availability and semantics (for example, whether `proactive_key_caching` is global or per-network, and the exact `bgscan` behavior) vary between wpa_supplicant versions and drivers [Unverified: consult the documentation of the version in use].

Restricting `scan_freq` to the channels actually deployed is one of the most effective roaming optimizations, because it cuts $N_{\text{ch}}$ in the scan-time equation.

#### Inspection and Control Commands

```bash
# Current association: BSSID, frequency, signal, bitrate
iw dev wlan0 link

# Per-station statistics: retries, failed transmissions, signal, TX/RX rate
iw dev wlan0 station dump

# Disable power save for lower latency on powered robots
iw dev wlan0 set power_save off

# Ask wpa_supplicant to roam to a specific BSSID (useful in test runs)
wpa_cli -i wlan0 roam aa:bb:cc:dd:ee:01

# Status and events
wpa_cli -i wlan0 status
```

### Application-Level Resilience

Network design reduces roam gaps, but no Wi-Fi design eliminates them. The robot software must treat connectivity loss as a normal event.

- **Local autonomy:** navigation, obstacle avoidance, and safety behaviors run on the robot. The network supplies goals and telemetry, not real-time control of safety functions.
- **Watchdogs and degraded modes:** if command or heartbeat messages stop for longer than a threshold, the robot slows or stops. The timeout should satisfy

$$T_{\text{watchdog}} \ge T_{\text{roam},\,p99} + T_{\text{margin}}$$

so that a normal roam does not trigger a stop, while a prolonged loss does.

- **Stale-data protection:** a command delivered 2 seconds late can be worse than a dropped one. Use message lifespans and bounded queues so retransmission after a roam does not replay old commands.
- **Store and forward:** buffer telemetry locally during outages and upload with backpressure after reconnection.
- **Idempotent, resumable sessions:** reconnect logic with backoff, avoiding synchronized reconnection storms when many robots roam at once.

**Example (ROS 2 QoS for a command stream)**

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from rclpy.duration import Duration

cmd_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,                                        # never queue a backlog of commands
    reliability=ReliabilityPolicy.RELIABLE,
    lifespan=Duration(nanoseconds=200_000_000),     # expire commands after 200 ms
    deadline=Duration(nanoseconds=100_000_000),     # flag missed update periods
)
```

QoS lifespan and deadline enforcement depend on the middleware implementation [Unverified: verify behavior in the RMW in use]. Sensor streams (lidar, camera) normally use `BEST_EFFORT` with a small depth so a roam drops old frames instead of stalling the pipeline.

### Security and Roaming

- **Authentication:** WPA2/WPA3-Enterprise with EAP-TLS and a per-robot certificate is the strongest common choice. Pre-shared keys are simpler but harder to rotate and revoke across a fleet.
- **RADIUS dependency:** a slow or unreachable RADIUS server breaks full authentications. Use redundant servers close to the APs, and rely on FT or key caching so routine roams do not touch RADIUS at all.
- **Certificates and time:** certificate validation needs correct time, so keep NTP or PTP healthy. Place revocation checks on the initial authentication path, not on every roam.
- **PMF (802.11w):** protects against spoofed deauthentication, a cheap denial-of-service attack against moving clients. WPA3 and the 6 GHz band require it.
- **Segmentation:** put robots in a dedicated VLAN and restrict traffic to required ports. In IEC 62443 terms the wireless network is a conduit between zones and should be treated as untrusted at the boundary.
- **Monitoring:** use wireless intrusion detection to find rogue APs and deauthentication floods.
- **Safety separation:** a wireless e-stop or any safety function uses a dedicated, certified link or a safety protocol with a black-channel design, never general-purpose Wi-Fi.

### Measurement, Validation, and Monitoring

#### Survey and Test Process

1. **Predictive design:** model AP placement with a planning tool, using realistic material attenuation.
2. **Site survey:** verify with measurements (passive for RF environment, active for client performance). Walk the *actual robot routes* at *robot height* with the *robot's own NIC and antenna*.
3. **Roam testing:** drive the robot through every cell boundary repeatedly, logging BSSID changes and measuring the traffic gap.
4. **Load testing:** repeat with the expected number of clients and realistic traffic.
5. **Continuous monitoring:** track KPIs in production, because RF conditions change when racking, stock, or machinery changes.

**Key KPIs:** roam outage p50/p95/p99, packet loss during roams, roams per hour per robot (a high count signals ping-pong), failed roams, per-AP client count, channel utilization, retry rate, PHY rate distribution, and SNR at cell edges.

#### Example: Roam Event Logger

This script polls the association state and records BSSID changes. Its resolution is limited by the polling interval (about 50 ms), so it complements the traffic-based measurement below.

```python
# roamlog.py: log BSSID changes and signal using `iw` (Linux, run on the robot)
import re
import subprocess
import sys
import time

IFACE = sys.argv[1] if len(sys.argv) > 1 else "wlan0"
BSSID = re.compile(r"Connected to ([0-9a-f:]{17})", re.I)
SIGNAL = re.compile(r"signal:\s*(-?\d+) dBm")
FREQ = re.compile(r"freq:\s*(\d+)")


def sample():
    out = subprocess.run(["iw", "dev", IFACE, "link"],
                         capture_output=True, text=True).stdout
    b, s, f = BSSID.search(out), SIGNAL.search(out), FREQ.search(out)
    return (b.group(1).lower() if b else None,
            int(s.group(1)) if s else None,
            int(f.group(1)) if f else None)


last_bssid = None
t_lost = None
while True:
    now = time.monotonic()
    bssid, sig, freq = sample()
    if bssid is None and t_lost is None:
        t_lost = now                      # association lost, start gap timer
    elif bssid is not None:
        if bssid != last_bssid:
            gap = f"{(now - t_lost) * 1000:.0f} ms disconnected" if t_lost else "no gap seen"
            print(f"{time.strftime('%H:%M:%S')} roam {last_bssid} -> {bssid} "
                  f"({freq} MHz, {sig} dBm), {gap}", flush=True)
            last_bssid = bssid
        t_lost = None
    time.sleep(0.05)
```

#### Example: Application-Layer Gap Measurement

A 100 Hz UDP stream from robot to server reveals the outage the application actually sees, including loss and delay, independent of what the radio reports.

```python
# udpgap.py: run "send <host>" on the robot and "recv" on the server
import socket
import struct
import sys
import time

PORT, PERIOD, THRESH_MS = 9000, 0.010, 30.0


def send(host):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    seq, nxt = 0, time.monotonic()
    while True:
        s.sendto(struct.pack("!Q", seq), (host, PORT))
        seq += 1
        nxt += PERIOD                      # fixed schedule, not reactive
        time.sleep(max(0.0, nxt - time.monotonic()))


def recv():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.bind(("0.0.0.0", PORT))
    last_t = last_seq = None
    while True:
        data, _ = s.recvfrom(64)
        now = time.monotonic()
        seq = struct.unpack("!Q", data[:8])[0]
        if last_t is not None:
            gap_ms = (now - last_t) * 1000
            lost = seq - last_seq - 1
            if gap_ms > THRESH_MS or lost > 0:
                print(f"gap={gap_ms:.1f} ms lost={lost} "
                      f"(seq {last_seq + 1}..{seq - 1})", flush=True)
        last_t, last_seq = now, seq


if sys.argv[1] == "send":
    send(sys.argv[2])
else:
    recv()
```

**Output**

The format below shows the shape of the result. The numbers are placeholders, not measurements:

```text
gap=421.7 ms lost=41 (seq 10230..10270)
gap=38.2 ms lost=2 (seq 20871..20872)
```

Correlate each gap with the BSSID-change log to separate roam outages from interference events. For tail-latency analysis, collect hundreds of roams across all cell boundaries and report percentiles, since a handful of samples cannot support a p99 claim.

### Troubleshooting Matrix

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Outage of 500 ms or more at each roam | Full 802.1X re-authentication, FT mismatch, slow RADIUS | Supplicant logs for EAP exchanges, FT advertisement on the SSID, RADIUS response time |
| Robot clings to a distant AP at low rates | Sticky client, roam threshold too low | Raise the threshold, raise minimum basic rate, enable 802.11v BTM, review driver roaming settings |
| Rapid alternation between two APs | Hysteresis too small, unbalanced AP power | Increase margin $H$, equalize transmit power, check overlap geometry |
| Throughput collapses in one aisle | Co-channel interference, hidden nodes, high retry rate | Channel utilization and retry rate per AP, channel plan, AP placement |
| Periodic stalls every few minutes | Background scanning, DFS events, power save | `bgscan` settings, AP radar logs, `iw` power-save state |
| ROS 2 peers vanish after a roam | Multicast discovery failure, IP change, lease expiry | Discovery Server or static peers, L3 design, lease duration versus roam outage |
| Association fails after enabling FT | Legacy clients incompatible with FT advertisement | Test client firmware, move legacy devices to a separate SSID |
| Works on 5 GHz but not 6 GHz | Client lacks WPA3 or 6 GHz support, regulatory mismatch | Client capability, security configuration, regulatory domain on AP and client |

### Common Pitfalls

- **Designing for coverage instead of capacity and handoff:** a signal bar everywhere does not guarantee SNR, airtime, or a clean roam.
- **Surveying with a laptop instead of the robot's radio:** antenna gain, placement, and driver behavior differ, so results do not transfer.
- **Letting APs run at maximum power:** large cells, co-channel interference, and asymmetric links.
- **Wide channels everywhere:** fewer channels means more co-channel interference in multi-AP layouts.
- **Ignoring client behavior:** the roaming algorithm lives in the client. Test and pin driver and firmware versions.
- **Multicast-dependent middleware:** discovery over Wi-Fi fails in ways that are hard to diagnose. Use unicast discovery.
- **Mixed-vendor deployments assuming fast roaming works:** key sharing across vendors is often unsupported, so verify.
- **Not planning for AP failure or mass roaming:** all clients of a failed AP roam at once and can overload neighbors and RADIUS.
- **Treating average latency as the requirement:** control and teleoperation depend on tail latency.
- **Putting a safety function on Wi-Fi:** safety communication needs a certified, independent channel.
- **Trusting vendor roaming claims without field measurement:** published numbers come from controlled setups.

**Conclusion**

Industrial Wi-Fi works when it is engineered as a system. The standard generation (Wi-Fi 6/6E for most current deployments, Wi-Fi 7 where hardware and spectrum allow) sets the capacity and efficiency ceiling. Cell design, channel planning, and transmit-power control determine whether that ceiling is usable. Fast roaming (802.11k/v/r or a proprietary or dual-radio approach) determines how long a moving robot is disconnected, and client configuration decides when and how it roams. Finally, the robot's software must absorb the residual gaps through local autonomy, watchdogs tuned to measured roam outages, and middleware configured for unicast discovery and stale-data protection. Validate every claim with measurements taken on the real robots along the real routes.

**Next Steps**

- Run a robot-height site survey along actual routes with the production NIC, and record baseline roam outage percentiles.
- Instrument the fleet with roam logging and KPI dashboards, and set alerts on roam rate, retry rate, and failed roams.
- Evaluate 6 GHz deployment for dense areas, including regional power rules and client support.
- Prototype dual-radio or redundant-link operation for the most availability-critical vehicles.

**Related Topics**

- Private 5G (including URLLC) versus Wi-Fi for mobile robots
- Time-Sensitive Networking and the limits of wireless determinism
- Wireless site survey tools and predictive RF modeling
- IEEE 802.1X, EAP-TLS, and RADIUS design for fleets
- Fast DDS Discovery Server and Zenoh routing over wireless links
- Multi-Link Operation and Restricted TWT in Wi-Fi 7
- Wireless safety communication and black-channel protocols
- Mesh networking for outdoor and underground industrial sites
- RF interference sources in plants: VFDs, welders, and coexistence