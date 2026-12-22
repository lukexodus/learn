## Connectivity Management (WiFi Roaming, 5G, Private Networks)


**Connectivity management** is the discipline of planning, configuring, monitoring, and adapting the wireless and wired network paths that connect robots and automation devices to each other, to site infrastructure, and to fleet platforms. A robot is a moving radio endpoint. As it travels it crosses coverage boundaries, competes for airtime, passes through radio shadows, and may switch between networks. Connectivity management makes those transitions predictable, observable, and safe, so that software above the network can make sound assumptions about latency, loss, and availability.

This reference covers the radio and network fundamentals, Wi-Fi design and roaming, cellular and 5G options including private networks, multi-link strategies, application-layer resilience, security, Quality of Service (QoS), monitoring, deployment practice, and testing. Product features, spectrum rules, and standards vary by region and change over time, so verify specifics against current documentation and local regulations before making design or procurement decisions.

### Scope and Terminology

| Term | Meaning |
| --- | --- |
| Control plane | Services that decide intent, identity, and policy for the fleet |
| Data plane | The channels that carry live traffic (video, commands, telemetry) |
| Edge agent | The daemon on the robot that maintains connectivity to the platform and applies local policy |
| Roaming | A client moving its association from one access point (Wi-Fi) or cell (cellular) to another while keeping its network session |
| Handover / handoff | The cellular term for transferring a connection between cells |
| BSS / ESS / SSID | Basic service set (one access point and its clients), extended service set (several access points sharing a network), and the network name |
| RSSI | Received signal strength indicator, a vendor-dependent power measure, usually in dBm |
| SNR | Signal-to-noise ratio, the margin of signal above the noise floor, in dB |
| RSRP / RSRQ / SINR | Cellular signal power, quality, and signal-to-interference-plus-noise measurements |
| MCS | Modulation and coding scheme, the rate selection of the radio link |
| Airtime | The share of time the shared radio channel is occupied |
| Jitter | Variation in packet delay |
| Bufferbloat | Excessive queueing delay caused by oversized buffers under load |
| SSID / VLAN | Wireless network name and the layer-2 segment it maps to |
| APN / DNN | Access Point Name (4G) and Data Network Name (5G), the identifiers selecting a data network |
| UPF | User Plane Function, the 5G core component that forwards user traffic |
| SIM / eSIM | Subscriber identity module, physical or embedded |
| NAT / CGNAT | Network address translation and carrier-grade NAT |
| MTU / MSS | Maximum transmission unit and TCP maximum segment size |

**Network layers considered**

| Layer | Concern | Typical tools |
| --- | --- | --- |
| Radio (L1) | Coverage, interference, channel planning | Site survey, spectrum analysis |
| Link (L2) | Association, authentication, roaming, rate adaptation | Wi-Fi roaming standards, cellular mobility |
| Network (L3) | Addressing, routing, mobility of IP address | DHCP, VLANs, tunnels, overlays |
| Transport (L4) | Retransmission, congestion control | TCP, QUIC, UDP with application control |
| Application | Reconnection, buffering, degradation behavior | MQTT, gRPC, WebRTC, edge agent logic |

**Design principle.** The robot must remain safe, and where possible useful, when connectivity is poor or absent. The network is a *management and supervisory* dependency. It must not be a *safety* dependency, and applications should treat connectivity as variable by design.

### Requirements and Traffic Classes

Different traffic has different needs, so the first step is to classify what must cross the network.

| Traffic class | Examples | Latency sensitivity | Loss tolerance | Bandwidth | Typical handling |
| --- | --- | --- | --- | --- | --- |
| Safety-adjacent signaling | Heartbeats to a watchdog, wireless safety-rated signals | Very high | Very low | Tiny | Prefer wired or dedicated safety-rated wireless systems, never a general best-effort link |
| Real-time control | Teleoperation commands, fleet traffic-manager reservations | High | Moderate (latest wins) | Small | Priority queues, unordered unreliable delivery |
| Video and live sensors | Camera streams for remote operators | High | Moderate | High | Adaptive bitrate, on-demand streaming |
| Mission and state | Task assignment, desired-state sync, status | Moderate | Low (needs delivery) | Small | Reliable messaging with retries |
| Telemetry and logs | Metrics, events, diagnostics | Low | Moderate | Moderate | Batching, edge aggregation, store-and-forward |
| Bulk transfer | OTA artifacts, maps, recordings, ML models | Very low | Low | Large | Background, rate-limited, resumable, off-peak |
| Infrastructure interaction | Elevators, doors, conveyors, PLCs | Moderate to high | Low | Small | Dedicated, access-controlled segments |

**Key point.** Wireless safety functions are generally implemented with purpose-built, validated safety-rated technology, and general-purpose Wi-Fi or cellular links are not substitutes. Where a network carries any safety-relevant signal, follow the applicable standards and the machine's safety case.

### Radio Fundamentals for Robot Fleets

**Path loss and link budget.** Signal strength falls with distance and obstacles. The free-space path loss is:

$$FSPL(\text{dB}) = 20\log_{10}(d_{km}) + 20\log_{10}(f_{MHz}) + 32.44$$

**Worked example.** At 5.5 GHz ($f = 5500$ MHz) and $d = 30$ m ($0.03$ km):

$$FSPL = 20\log_{10}(0.03) + 20\log_{10}(5500) + 32.44 = -30.46 + 74.81 + 32.44 \approx 76.8 \text{ dB}$$

Real indoor environments add loss from walls, racking, metal shelving, and people, so a path-loss exponent greater than 2 is common indoors. A log-distance model captures this:

$$PL(d) = PL(d_0) + 10\,n\,\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

where $n$ is the exponent (roughly 2 in free space and often 3 to 4 in cluttered indoor spaces), $d_0$ a reference distance, and $X_\sigma$ a shadowing term. [Inference] Dense metal racking, reflective surfaces, and moving forklifts make warehouse and factory channels highly variable, so measured surveys outperform models for placement decisions.

**Link margin.** The link works when received power exceeds the receiver sensitivity for the chosen data rate by a safety margin (the *fade margin*):

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - PL - L_{misc}, \qquad M = P_{rx} - S_{rx}$$

Plan for a margin large enough to absorb fading and body or cargo blockage, and set it from measurements instead of assuming a fixed number.

**SNR and rate.** Achievable data rate depends on SNR, and the radio selects a modulation and coding scheme accordingly. The Shannon bound gives an upper limit on capacity for bandwidth $W$:

$$C = W\log_2(1 + SNR)$$

Real radios fall well below this bound, but the relationship shows why a drop in SNR cuts throughput and raises retransmissions.

**Co-channel interference and airtime.** Wi-Fi is a shared medium using carrier-sense multiple access. All devices on the same channel within hearing range share the same airtime, and low-rate clients consume disproportionate airtime, because a frame sent at a low rate occupies the channel longer. A single robot at the cell edge transmitting at a low rate can slow every other client on the access point.

**Doppler and speed.** Typical mobile-robot speeds (a few meters per second) are well below the speeds where Doppler spread becomes a concern for Wi-Fi or cellular, so the dominant mobility problem for robots is **handover and roaming timing**, not Doppler. Rapid movement still matters because a robot crosses coverage boundaries faster than a pedestrian, giving the roaming logic less time to react.

### Wi-Fi Fundamentals for Robots

**Standards overview** (verify regional availability):

| Standard | Marketing name | Bands | Notes for robots |
| --- | --- | --- | --- |
| 802.11n | Wi-Fi 4 | 2.4 and 5 GHz | Common in older robots, limited capacity |
| 802.11ac | Wi-Fi 5 | 5 GHz | Widely deployed, MU-MIMO on downlink |
| 802.11ax | Wi-Fi 6 | 2.4 and 5 GHz | OFDMA and BSS coloring improve dense-client efficiency |
| 802.11ax in 6 GHz | Wi-Fi 6E | 6 GHz added | Clean spectrum where permitted, shorter range, regional rules apply |
| 802.11be | Wi-Fi 7 | 2.4, 5, 6 GHz | Multi-link operation and wider channels, [Unverified] robot client chipset availability and maturity vary |

**Band characteristics**

| Band | Strengths | Weaknesses |
| --- | --- | --- |
| 2.4 GHz | Longer range, good penetration | Few non-overlapping channels (in many regions three: 1, 6, 11), crowded by Bluetooth, microwave ovens, and legacy devices |
| 5 GHz | Many channels, higher capacity | Some channels require radar detection (DFS), which can force an abrupt channel change |
| 6 GHz | Wide clean channels, no legacy clients | Regional availability and power rules differ, shorter range, device support varies |

**DFS caution.** On DFS channels, an access point that detects radar must vacate the channel, interrupting all connected clients until they reassociate. For mobile fleets, prefer **non-DFS channels** where the channel plan allows, or test DFS events at the site, because a forced channel move behaves like a coverage outage.

**Channel width trade-off.** Wider channels (80 or 160 MHz) raise peak throughput but reduce the number of non-overlapping channels, increasing co-channel interference. For robot fleets that need reliability more than peak speed, 20 or 40 MHz channels in a dense reuse plan are often better. Verify with surveys and measured throughput.

**Cell sizing.** Smaller, lower-power cells give each robot a stronger signal and higher rates but require more access points and more roaming events. Larger cells reduce roaming but give lower rates at the edge. Design cell boundaries so that robots seldom operate at low signal levels, and so that overlap regions provide enough time and margin for roaming decisions.

### Wi-Fi Roaming

**Roaming** is a client's transition from one access point (AP) to another within the same network. **The client decides when and where to roam.** The infrastructure can only influence that decision through standards-based hints. This is the central difficulty for robot fleets, because client roaming logic in embedded Wi-Fi chipsets is often tuned for laptops and phones, not for robots moving through a warehouse.

#### The Roaming Process

A roam consists of phases:

1. **Trigger**: The client decides the current AP is no longer good enough (signal below a threshold, retry rate high, beacon loss).
2. **Scan**: The client searches for candidate APs, either by passive listening or active probing across channels. Scanning takes the radio off the serving channel, so traffic stalls during the scan.
3. **Select**: The client picks a target, usually by signal strength, sometimes with load or capability hints.
4. **Authenticate and reassociate**: The client authenticates to the target AP and reassociates. With enterprise security this can involve a full authentication exchange with a RADIUS server.
5. **Key establishment**: A four-way handshake derives fresh encryption keys.
6. **Resume**: Traffic flows again, and the network updates its forwarding tables so frames reach the client at its new AP.

Total interruption is the sum of these phases:

$$T_{roam} = T_{trigger} + T_{scan} + T_{auth} + T_{key} + T_{resume}$$

**Why the numbers matter.** Roaming that takes a few tens of milliseconds is usually invisible to robot applications. Roaming that takes hundreds of milliseconds to several seconds (a full scan across many channels plus a full 802.1X authentication) will trip watchdogs, break TCP sessions, and stall video. [Inference] Typical unoptimized embedded clients with enterprise authentication and wide scan lists can fall in the several-hundred-millisecond to multi-second range, so measure your own robots.

**Scan time.** If the client scans $K$ channels with a dwell time $t_d$ per channel, the scan takes approximately:

$$T_{scan} \approx K \cdot t_d$$

With $K = 25$ channels and $t_d = 40$ ms the scan takes about $1.0$ s. Restricting the scan list to the channels actually in use (for example, 4 channels) reduces this to about $160$ ms. This is among the most effective and cheapest roaming optimizations.

**Roaming trigger geometry.** Let the robot move at speed $v$ across an overlap region of width $w$ between two cells. The time available to complete a roam before signal on the old AP becomes unusable is approximately:

$$T_{avail} = \frac{w}{v}$$

**Worked example.** With a 15 m overlap region and a robot traveling at 1.5 m/s, $T_{avail} = 10$ s. The same robot with a 3 m overlap has only $2$ s. If the roam takes 1.2 s and the client waits until the signal is already poor before starting, the roam may begin too late. Designing sufficient overlap and an early-enough trigger is essential.

**Trigger threshold placement.** The client's roam threshold $R_{th}$ should be set such that the signal at the trigger point leaves enough margin to complete the roam while still connected:

$$d_{trigger} \le d_{loss} - v\,(T_{roam,max} + T_{margin})$$

where $d_{loss}$ is the distance at which the serving link becomes unusable and $T_{roam,max}$ is the worst-case roam duration. This is a simplified one-dimensional model. Real signal strength fluctuates, so use hysteresis (different thresholds for leaving and joining) to prevent ping-pong roaming.

#### Roaming Pathologies

| Pathology | Description | Effect |
| --- | --- | --- |
| Sticky client | Client stays attached to a distant AP at low signal and low rate | Low throughput, airtime hogging, high retries |
| Ping-pong roaming | Client bounces between two APs with similar signal | Repeated stalls |
| Late roaming | Trigger fires only after the link is nearly gone | Long outage |
| Scan storms | Many clients scan simultaneously, for example after an outage | Channel congestion |
| Authentication bottleneck | Full 802.1X exchange with a slow or distant RADIUS server | Multi-second roams |
| Roaming across subnets | Target AP maps to a different VLAN or subnet | IP address change, broken sessions |
| Reauthentication timer | Periodic session timeouts cause unexpected mid-mission disconnects | Random dropouts |
| Power-save interaction | Aggressive power save delays frames | Added latency and jitter |

#### Fast Roaming Standards

| Standard | Function | Notes |
| --- | --- | --- |
| 802.11r (Fast BSS Transition) | Pre-establishes key material so reassociation skips most of the authentication exchange | Can cut roam time substantially, and client and infrastructure compatibility must be tested, since some devices fail with it enabled |
| 802.11k (Radio Resource Management) | Provides the client a neighbor report listing nearby APs and their channels | Shortens scanning by focusing on known channels |
| 802.11v (BSS Transition Management) | Lets the infrastructure suggest or request that a client move to another AP | Client may ignore the suggestion |
| OKC / PMK caching | Opportunistic key caching or PMK caching, vendor-specific shortcuts that avoid repeated full authentication | Behavior depends on vendor and client support |
| WPA3 considerations | Newer security modes interact with fast roaming | Verify combination support on both sides |

**802.11r variants.** Fast transition can be performed "over-the-air" (the client talks directly to the target AP) or "over-the-DS" (the exchange travels through the current AP). Some deployments support both, and client behavior differs, so verify against your robot's wireless chipset and driver.

**Practical guidance**

- **Test each client type before enabling fast roaming fleet-wide.** Some embedded clients mis-handle 802.11r and fail to connect at all.
- **Use 802.11k and 802.11v where clients support them**, since they reduce scan time and let the network nudge sticky clients.
- **Use a shared mobility domain.** All APs a robot may roam between must be configured as part of the same fast-roaming domain and share the same key-holder arrangement.
- **Keep the scan list short.** Configure the client to scan only the channels in the site's plan.
- **Avoid long full-authentication roams.** For enterprise authentication, ensure fast roaming or key caching works, and place RADIUS servers close to the network.

**Example: inspecting and configuring roaming parameters with `wpa_supplicant`** (option support varies by version and driver, so verify against your installed release):

```text
# /etc/wpa_supplicant/wpa_supplicant.conf (illustrative)
ctrl_interface=/var/run/wpa_supplicant
update_config=1
country=US

# Limit scanning to the channels actually used at the site (frequencies in MHz)
freq_list=5180 5200 5220 5240

network={
    ssid="robot-net"
    key_mgmt=FT-PSK WPA-PSK     # prefer fast transition when available
    psk="CHANGE-ME-USE-A-PER-FLEET-SECRET"
    ieee80211w=1                 # optional management frame protection
    bgscan="simple:30:-67:300"   # background scan: short interval, signal threshold, long interval
}
```

The `bgscan` parameters are the short scan interval in seconds, the signal threshold in dBm below which the short interval is used, and the long interval in seconds. Tune them for your environment, and note that background scans themselves interrupt traffic briefly.

**Example: observing link quality and roams from Linux**

```bash
# Current association, signal, and bitrate
iw dev wlan0 link

# Station statistics: signal, retries, failed frames, tx bitrate
iw dev wlan0 station dump

# Live events including connect, disconnect, and roam notifications
iw event -t

# Trigger a scan restricted to specific frequencies
sudo iw dev wlan0 scan freq 5180 5200 5220 5240 | grep -E "BSS|SSID|signal|freq"
```

**Example: a simple roam-event logger in Python.** This sketch parses `iw event` output to record BSSID changes with timestamps and flags long gaps. It assumes `iw` is installed, the interface is `wlan0`, and the process has the privileges to run `iw event`.

```python
import re
import subprocess
import time

IFACE = "wlan0"
BSSID_RE = re.compile(r"([0-9a-fA-F]{2}(?::[0-9a-fA-F]{2}){5})")


def current_bssid() -> str | None:
    out = subprocess.run(["iw", "dev", IFACE, "link"], capture_output=True, text=True).stdout
    match = re.search(r"Connected to ([0-9a-fA-F:]{17})", out)
    return match.group(1).lower() if match else None


def main() -> None:
    last_bssid = current_bssid()
    disconnected_at: float | None = None
    print(f"start: bssid={last_bssid}")
    proc = subprocess.Popen(["iw", "event"], stdout=subprocess.PIPE, text=True)
    assert proc.stdout is not None
    for line in proc.stdout:
        if IFACE not in line:
            continue
        now = time.monotonic()
        if "disconnected" in line or "deauth" in line or "disassoc" in line:
            disconnected_at = now
            print(f"{time.strftime('%H:%M:%S')} link down: {line.strip()}")
        elif "connected to" in line or "new station" in line or "associated" in line:
            match = BSSID_RE.search(line)
            new_bssid = match.group(1).lower() if match else current_bssid()
            gap = (now - disconnected_at) * 1000 if disconnected_at else 0.0
            label = "roam" if new_bssid != last_bssid else "reconnect"
            print(f"{time.strftime('%H:%M:%S')} {label}: {last_bssid} -> {new_bssid} outage~{gap:.0f} ms")
            last_bssid, disconnected_at = new_bssid, None


if __name__ == "__main__":
    main()
```

**Output** (illustrative, with the robot driving between two access points):

```text
start: bssid=aa:bb:cc:00:00:01
14:02:11 link down: wlan0 (phy #0): disconnected (local request)
14:02:11 roam: aa:bb:cc:00:00:01 -> aa:bb:cc:00:00:02 outage~95 ms
14:05:43 link down: wlan0 (phy #0): deauth aa:bb:cc:00:00:02 -> 5c:xx:xx:xx:xx:xx reason 4
14:05:46 reconnect: aa:bb:cc:00:00:02 -> aa:bb:cc:00:00:02 outage~2870 ms
```

Event text differs between kernel and driver versions, so treat the parsing as a starting point. Application-layer measurements (for example, continuous probe packets) are a more reliable way to measure outage duration seen by your software.

#### Layer-3 Considerations in Roaming

If the target AP maps the robot to a **different subnet**, the robot's IP address changes and every TCP connection breaks. Prevent this by design:

- **Flat layer-2 across the roaming domain.** All APs a robot may reach place it in the same VLAN and subnet. Broadcast domain size must be controlled, because very large flat networks can suffer from broadcast and multicast load.
- **Controller-based or tunneled architectures.** Many enterprise systems tunnel client traffic to a central controller, so the client keeps its address and gateway as it moves. Some also offer layer-3 mobility (anchor controllers).
- **Robust session design.** Even with careful design, assume addresses can change and sessions can drop. Use reconnecting protocols and idempotent operations at the application layer.
- **DHCP behavior.** Short lease times and slow DHCP servers can create delays after reassociation. Use reasonable leases and verify DHCP response time.

#### Roaming Time Budget

```mermaid
sequenceDiagram
    autonumber
    participant R as Robot Wi-Fi Client
    participant A1 as AP 1 (serving)
    participant A2 as AP 2 (target)
    participant C as Controller or RADIUS
    R->>A1: Traffic flowing, signal falling
    Note over R: Roam trigger fires at threshold
    R->>A1: 802.11k neighbor report request
    A1-->>R: Neighbor list (AP 2, channel 44)
    R->>A2: Scan restricted to known channels
    A2-->>R: Probe response with signal level
    R->>A2: 802.11r reassociation with FT keys
    A2->>C: Validate key holder, update forwarding
    C-->>A2: Key material confirmed
    A2-->>R: Reassociation response
    Note over R,A2: Traffic resumes, outage measured in tens of milliseconds
    R->>A2: Application traffic continues
```

### Wi-Fi Network Design for Mobile Robots

**Site survey.** Before deployment, perform a survey in the real environment with the robots' own radios and antennas, at robot height, with representative inventory and equipment present. Re-survey after layout changes, because racking moves and stock levels change signal behavior.

| Survey type | What it measures |
| --- | --- |
| Predictive | Simulated coverage from a floor plan, useful for early planning |
| Passive | Signal strength and interference listening at survey points |
| Active | Throughput, latency, and retries while associated, closest to real behavior |
| Spectrum analysis | Non-Wi-Fi interference such as microwave ovens, wireless cameras, or industrial equipment |
| Robot-path survey | Measurements recorded along the actual robot paths and docking locations |

**Design guidelines**

- **Plan coverage for the weakest client**, including robot antenna placement and body shadowing, not for a laptop held at waist height.
- **Plan for capacity**, not just coverage. Count simultaneous clients per AP, bandwidth per client, and airtime overhead.
- **Set target signal levels with margin**, for example a design target for the minimum acceptable received signal and SNR along all robot paths. Choose the value from measured robot performance, since commonly quoted figures vary by client and application.
- **Use sufficient overlap** between adjacent cells to allow roaming, with attention to the 3D geometry of aisles and racking.
- **Disable low data rates** (minimum basic rate raised) so clients at the edge are pushed to roam instead of clinging at slow rates and consuming airtime.
- **Limit transmit power mismatch.** A high-power AP paired with low-power clients creates asymmetric links where the robot hears the AP but the AP cannot hear the robot. Match AP power to the client's capabilities.
- **Use directional or specialized antennas** in aisles and tunnels where appropriate.
- **Separate networks by purpose.** Use different SSIDs or VLANs for robots, corporate users, guests, and operational technology, mapped to different security and QoS policies.
- **Dedicated channels for robots** where the spectrum allows, so human traffic cannot compete for the same airtime.
- **Consider wired backhaul** with enough capacity and low latency for the APs, and power the APs with reliable power over Ethernet.
- **Plan for dock and charger areas**, where robots cluster and may be stationary for long periods, and for elevators and metal-enclosed spaces, which can be radio dead zones.

**Capacity estimate.** A rough per-AP airtime model: if an AP serves $N$ robots each generating offered load $r_i$ at PHY rate $R_i$, the airtime utilization is approximately:

$$U \approx \sum_{i=1}^{N} \frac{r_i}{R_i \cdot \eta}$$

where $\eta$ is MAC efficiency, often well below 1 and typically around 0.5 to 0.7 for real traffic mixes. [Inference] Keep $U$ comfortably under about 0.5 for latency-sensitive traffic so contention delays stay low.

**Worked example.** Twenty robots each send 4 Mbit/s of telemetry and video at a PHY rate of 130 Mbit/s with $\eta = 0.6$:

$$U \approx 20 \times \frac{4}{130 \times 0.6} \approx 1.03$$

That exceeds one, so a single AP cannot carry that load. Splitting the robots across more cells, lowering per-robot bitrate, or using a faster PHY is required. If a few of those robots sit at the cell edge at 26 Mbit/s instead, their share of airtime multiplies by five, which shows why edge clients dominate airtime.

### Cellular Fundamentals

**Generations in use**

| Generation | Typical name | Relevance to robots |
| --- | --- | --- |
| 4G | LTE, LTE-M, NB-IoT | Widely available, mature, LTE-M and NB-IoT suited to low-rate sensors and trackers |
| 5G NR | 5G New Radio, in non-standalone (NSA) or standalone (SA) modes | Higher capacity, lower latency potential, network slicing and private network features in SA |

**5G service categories** (a standards framing):

| Category | Goal | Robotics relevance |
| --- | --- | --- |
| eMBB | Enhanced mobile broadband | High-bandwidth video and data |
| URLLC | Ultra-reliable low-latency communication | Deterministic control traffic, [Unverified] actual deployment support and measured performance depend heavily on the vendor, spectrum, and configuration |
| mMTC | Massive machine-type communication | Large numbers of low-power sensors |
| RedCap (reduced capability) | Simplified 5G devices | Cheaper, lower-power 5G modules for mid-rate IoT, [Unverified] module availability varies |

**NSA versus SA.** In **non-standalone** mode, 5G radio relies on a 4G core network for control, so features that need the 5G core (slicing, some low-latency features) are unavailable. In **standalone** mode, the 5G core handles control, enabling the full feature set. For private networks, SA is the usual target when newer features are required.

**Spectrum bands**

| Band class | Typical range | Characteristics |
| --- | --- | --- |
| Low band (sub-1 GHz) | Wide area | Excellent coverage and penetration, lower capacity |
| Mid band (roughly 1 to 7 GHz, including 3.3 to 4.2 GHz and CBRS in the US) | Medium | Good balance of capacity and coverage, the main band for many private networks |
| mmWave (24 GHz and above) | Short | Very high capacity, poor penetration, line-of-sight sensitivity |

Spectrum allocations, licensing, and power rules vary by country, so verify local regulations.

**Cellular mobility.** Cellular networks are designed for mobility: the network manages handover under control of the infrastructure, using measurement reports from the device. This is a major difference from Wi-Fi, where the client decides. Handover interruption times are generally designed to be short, though they vary by deployment, and some handovers cause brief stalls. The device reports signal measurements:

| Measure | Meaning | Use |
| --- | --- | --- |
| RSRP | Reference signal received power | Coverage and handover decisions |
| RSRQ | Reference signal received quality | Interference-aware quality indicator |
| SINR | Signal-to-interference-plus-noise ratio | Predicts achievable rate |
| CQI / MCS | Channel quality indicator and modulation and coding scheme | Rate adaptation |

**Latency expectations.** Public cellular networks generally add tens of milliseconds of one-way latency with considerable variation, driven by scheduling, backhaul, and the path to the application server. [Inference] A well-engineered private 5G network with local user-plane breakout can achieve lower and more consistent latency, but figures must be measured per deployment.

**Public cellular challenges for robots**

- **Variable uplink**, which is the direction most robots need for video, and which is often limited relative to downlink.
- **Carrier-grade NAT**, preventing inbound connections, so robots use outbound-only connections.
- **Bufferbloat** under uplink load, inflating latency.
- **Handovers** causing short stalls and sometimes IP address changes, depending on network configuration.
- **Coverage gaps** indoors, in basements, in metal buildings, and in remote yards.
- **Carrier policies** such as idle timeouts that drop NAT mappings (use periodic keepalives).
- **Data plan costs and caps**, which matter for video-heavy fleets.

### Private Cellular Networks

A **private cellular network** (private LTE or private 5G, also called a non-public network, NPN) is a cellular network dedicated to one organization's site, with its own radio access network, core, and SIM policy.

**Models**

| Model | Description | Trade-offs |
| --- | --- | --- |
| Standalone NPN | Fully independent network with its own spectrum, RAN, and core | Maximum control and isolation, highest operational responsibility |
| Public-network-integrated NPN | Uses the operator's network with dedicated slices or local breakout | Less infrastructure to manage, depends on the operator's offering |
| Hybrid | Dedicated local RAN with an operator-managed core | Balances control and effort |
| Neutral host | A third party provides shared infrastructure for multiple tenants | Cost sharing, requires agreements |
| Managed private network as a service | A vendor deploys and operates the network for the site | Lower in-house expertise needed, recurring cost and vendor dependence |

**Spectrum for private networks** (region dependent, verify locally):

| Region and mechanism | Notes |
| --- | --- |
| United States: CBRS (Citizens Broadband Radio Service, 3.55 to 3.7 GHz) | Three-tier sharing managed by a Spectrum Access System (SAS), with General Authorized Access tiers available without a license, and priority licenses for some use |
| Germany and some other countries | Dedicated local industrial spectrum licensed for private campus use |
| United Kingdom and others | Shared access or local licenses in specified bands |
| Operator-leased spectrum | Operator provides coverage or leases spectrum to the site |
| Unlicensed or lightly licensed options | Technologies such as MulteFire or 5G NR-U in unlicensed bands, [Unverified] ecosystem maturity varies |

Spectrum availability and rules change, so confirm current regulations with your regulator and equipment vendors.

**Architecture**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Private 5G Network Architecture (svg_diagram)</title>
<rect width="760" height="470" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Private 5G Network Architecture (svg_diagram)</text>
<rect x="15" y="42" width="230" height="330" rx="8" fill="#eefaf0" stroke="#2f9e44" />
<text x="130" y="64" text-anchor="middle" font-weight="bold" fill="#1d6b2e">Robots and Devices</text>
<rect x="30" y="78" width="200" height="50" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="130" y="98" text-anchor="middle" fill="#111111">AMR with 5G module</text>
<text x="130" y="115" text-anchor="middle" font-size="10" fill="#555555">SIM or eSIM, per-device identity</text>
<rect x="30" y="136" width="200" height="50" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="130" y="156" text-anchor="middle" fill="#111111">Fixed cameras and sensors</text>
<text x="130" y="173" text-anchor="middle" font-size="10" fill="#555555">5G or RedCap modules</text>
<rect x="30" y="194" width="200" height="50" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="130" y="214" text-anchor="middle" fill="#111111">Industrial gateway</text>
<text x="130" y="231" text-anchor="middle" font-size="10" fill="#555555">bridges Ethernet-only machines</text>
<rect x="30" y="252" width="200" height="50" rx="5" fill="#ffffff" stroke="#2f9e44" />
<text x="130" y="272" text-anchor="middle" fill="#111111">Operator handheld</text>
<text x="130" y="289" text-anchor="middle" font-size="10" fill="#555555">separate slice or DNN</text>
<text x="130" y="335" text-anchor="middle" font-size="11" fill="#555555">Edge agent on each robot handles</text>
<text x="130" y="351" text-anchor="middle" font-size="11" fill="#555555">reconnects and fallback links</text>
<rect x="275" y="42" width="215" height="330" rx="8" fill="#eef4ff" stroke="#3b6fd4" />
<text x="382" y="64" text-anchor="middle" font-weight="bold" fill="#1f3f8f">Radio Access Network</text>
<rect x="290" y="78" width="185" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="382" y="98" text-anchor="middle" fill="#111111">Radio units (small cells)</text>
<text x="382" y="115" text-anchor="middle" font-size="10" fill="#555555">placed from RF survey</text>
<rect x="290" y="136" width="185" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="382" y="156" text-anchor="middle" fill="#111111">Distributed unit (DU)</text>
<text x="382" y="173" text-anchor="middle" font-size="10" fill="#555555">real-time scheduling</text>
<rect x="290" y="194" width="185" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="382" y="214" text-anchor="middle" fill="#111111">Centralized unit (CU)</text>
<text x="382" y="231" text-anchor="middle" font-size="10" fill="#555555">higher-layer processing</text>
<rect x="290" y="252" width="185" height="50" rx="5" fill="#ffffff" stroke="#3b6fd4" />
<text x="382" y="272" text-anchor="middle" fill="#111111">Timing source</text>
<text x="382" y="289" text-anchor="middle" font-size="10" fill="#555555">GNSS or PTP for TDD sync</text>
<text x="382" y="335" text-anchor="middle" font-size="11" fill="#555555">Wired fronthaul and backhaul</text>
<text x="382" y="351" text-anchor="middle" font-size="11" fill="#555555">with low jitter</text>
<rect x="520" y="42" width="225" height="330" rx="8" fill="#fff6e5" stroke="#d48b1f" />
<text x="632" y="64" text-anchor="middle" font-weight="bold" fill="#8a5a0f">5G Core and Site Services</text>
<rect x="535" y="78" width="195" height="50" rx="5" fill="#ffffff" stroke="#d48b1f" />
<text x="632" y="98" text-anchor="middle" fill="#111111">AMF, SMF, AUSF, UDM</text>
<text x="632" y="115" text-anchor="middle" font-size="10" fill="#555555">mobility, sessions, auth, subscribers</text>
<rect x="535" y="136" width="195" height="50" rx="5" fill="#ffffff" stroke="#d48b1f" />
<text x="632" y="156" text-anchor="middle" fill="#111111">UPF (local breakout)</text>
<text x="632" y="173" text-anchor="middle" font-size="10" fill="#555555">user traffic stays on site</text>
<rect x="535" y="194" width="195" height="50" rx="5" fill="#ffffff" stroke="#d48b1f" />
<text x="632" y="214" text-anchor="middle" fill="#111111">Edge compute</text>
<text x="632" y="231" text-anchor="middle" font-size="10" fill="#555555">fleet manager, perception, video</text>
<rect x="535" y="252" width="195" height="50" rx="5" fill="#ffffff" stroke="#d48b1f" />
<text x="632" y="272" text-anchor="middle" fill="#111111">Firewall and site network</text>
<text x="632" y="289" text-anchor="middle" font-size="10" fill="#555555">to PLCs, WMS, and cloud</text>
<text x="632" y="335" text-anchor="middle" font-size="11" fill="#555555">Optional cloud-connected</text>
<text x="632" y="351" text-anchor="middle" font-size="11" fill="#555555">management and SIM provisioning</text>
<line x1="245" y1="200" x2="275" y2="200" stroke="#444444" stroke-width="2" marker-start="url(#arr5)" marker-end="url(#arr5)" />
<text x="260" y="192" text-anchor="middle" font-size="9" fill="#111111">NR</text>
<line x1="490" y1="200" x2="520" y2="200" stroke="#444444" stroke-width="2" marker-start="url(#arr5)" marker-end="url(#arr5)" />
<text x="505" y="192" text-anchor="middle" font-size="9" fill="#111111">N2/N3</text>
<text x="380" y="400" text-anchor="middle" font-size="11" fill="#555555">Local user-plane breakout keeps robot traffic on the premises, reducing latency and keeping data on site.</text>
<text x="380" y="418" text-anchor="middle" font-size="11" fill="#555555">SIM provisioning, slicing, and QoS policies are defined in the core and enforced at the RAN and UPF.</text>
<text x="380" y="436" text-anchor="middle" font-size="11" fill="#555555">Wi-Fi and wired links remain available as fallback paths from the robot's edge agent.</text>
</svg>

**Why choose private cellular for robots**

| Benefit | Explanation |
| --- | --- |
| Seamless, network-controlled mobility | The network manages handovers, so large sites need not rely on client roaming logic |
| Coverage with fewer radios | Cellular cells generally cover larger areas than Wi-Fi cells at comparable power |
| Controlled QoS | Scheduler-based access can give more predictable latency than contention-based Wi-Fi |
| Licensed or coordinated spectrum | Less exposure to uncontrolled interference than unlicensed Wi-Fi bands (though interference is still possible) |
| Strong SIM-based identity | Per-device cryptographic identity at the radio level |
| Data stays on site | Local breakout keeps traffic inside the premises |
| Slicing and policy | Different traffic classes can receive different treatment |

**Challenges**

| Challenge | Explanation |
| --- | --- |
| Cost and complexity | Radio units, core, and integration cost more than a typical Wi-Fi deployment |
| Expertise | Cellular planning, SIM management, and core operations need specialized skills, or a managed service |
| Device ecosystem | Robot-grade modules, certification, and band support must match the network |
| Spectrum rules | Licensing, coordination, and regional differences |
| Integration | Interworking with existing Wi-Fi, wired networks, PLCs, and IT security |
| Timing and synchronization | TDD networks need accurate timing to avoid interference |
| Vendor dependence | Interoperability among RAN, core, and devices varies, [Inference] so plan for integration testing |
| Capacity limits | Uplink capacity in common TDD patterns is lower than downlink, which affects video-heavy robot fleets |

**TDD uplink share.** In a time-division duplex pattern, the fraction of time slots assigned to uplink limits robot-to-network throughput. If the pattern assigns a fraction $u$ of slots to uplink and the link supports a downlink rate $R_{dl}$ with comparable spectral efficiency, then:

$$R_{ul} \approx R_{dl} \cdot \frac{u}{1 - u}$$

**Worked example.** If a pattern gives uplink 20 percent of the time ($u = 0.2$) and downlink 80 percent, the uplink-to-downlink ratio is about $0.25$. A cell that delivers 600 Mbit/s downlink therefore delivers on the order of 150 Mbit/s uplink at best, before accounting for lower transmit power on devices. Because robots are uplink-heavy (video, sensor data), request an **uplink-oriented slot pattern** where the vendor and spectrum rules allow it. This is a simplified estimate, and real throughput depends on many factors.

**Slicing and QoS in 5G.** In the 5G standalone core, traffic is mapped to **QoS flows** with identifiers (5QI values) that specify priority, delay budget, and error rate targets. **Network slices** group these into logically separate virtual networks (for example, one slice for robot control, one for video, one for corporate users). [Unverified] Slice isolation, guaranteed bitrate, and URLLC-class latency depend on the equipment and configuration in use, so verify with the vendor and measure.

| Example slice or flow | Purpose | Notes |
| --- | --- | --- |
| Control and signaling | Low latency, small packets | High priority, guaranteed bitrate where available |
| Video and sensors | High bandwidth uplink | Controlled bitrate, tolerant of some loss |
| Telemetry and bulk | Background | Best effort, lowest priority |
| Operator devices | Humans' tablets and phones | Separate DNN, firewall rules |

**SIM and identity management**

- **Per-device SIM or eSIM credentials** with unique keys, held in a secure element, authenticated by the core.
- **SIM lifecycle**: provisioning, activation, suspension, replacement, and decommissioning, linked to the robot's registry record.
- **Binding SIM to device.** Where possible, tie the SIM to the hardware identity (IMEI) so a stolen SIM cannot be used in another device, and detect unexpected SIM swaps.
- **Separation of network and fleet identity.** Radio-level authentication admits a device to the network, while the fleet platform still authenticates the robot with its own certificates. Treat the network as untrusted for application purposes.

**Local breakout and edge compute.** A UPF located on site keeps robot traffic from traversing the operator's wide-area network, which reduces latency and exposure. Hosting the fleet manager, perception services, or video relays at the site edge shortens paths further. Plan edge compute redundancy and define what happens if the on-site core fails.

**Core resilience.** A private core is a single point of failure unless designed otherwise. Options include redundant core instances, cloud-hosted cores with local survivability modes, and Wi-Fi or public-cellular fallback in the robot.

### Wi-Fi Versus Private 5G Versus Public Cellular

| Criterion | Wi-Fi (managed enterprise) | Private 5G or LTE | Public cellular |
| --- | --- | --- | --- |
| Mobility handling | Client-driven roaming, needs tuning | Network-controlled handover | Network-controlled, outside your control |
| Latency consistency | Good when uncongested, varies with contention | Scheduler-based, more predictable (measure) | Variable, depends on carrier and load |
| Coverage per radio | Smaller cells | Larger cells | Operator's footprint |
| Capacity per area | High with dense APs | Moderate to high, uplink-limited in some configs | Shared with other subscribers |
| Spectrum | Unlicensed, shared and uncontrolled | Licensed or coordinated | Operator-licensed |
| Cost to deploy | Lower | Higher | Lowest upfront, recurring fees |
| Operational skill | Widely available | Specialized | Minimal for the customer |
| Device ecosystem | Very broad, cheap radios | Narrower, higher module cost | Broad |
| Indoor coverage | Designed to be strong | Needs indoor small cells | Often weak indoors |
| Outdoor and wide area | Poor | Good | Good |
| Control and privacy | You operate it | You operate it, data stays on site | Traffic crosses carrier network |
| Failure isolation | Local | Local, with core as shared fate | Outside your control |
| Typical fit | Warehouses, factories, hospitals | Large campuses, ports, mines, plants needing deterministic wireless | Outdoor fleets, remote sites, backup link |

[Inference] Many deployments combine technologies: Wi-Fi for dense indoor areas, private 5G for large or demanding campuses, public cellular for outdoors and backup, and wired connections at docks and stations. Measured performance on your site should drive the choice, not marketing figures.

### Other Wireless and Wired Options

| Technology | Role | Notes |
| --- | --- | --- |
| Wired Ethernet at docks and stations | Reliable bulk transfer and charging-time updates | Robots can download large artifacts and upload recordings while docked |
| Industrial Ethernet and fieldbus | PLC and machine integration | Often determines infrastructure interaction latency |
| Bluetooth Low Energy | Local pairing and provisioning | Short range, low rate |
| LoRaWAN and sub-GHz | Low-rate telemetry for sensors and trackers | Not for control or video |
| UWB | Precise positioning | Positioning, not a data backbone |
| Satellite (LEO and GEO) | Remote areas | Higher latency, variable throughput, outbound-only patterns, cost |
| Mesh Wi-Fi and radio mesh | Ad hoc coverage extension | Backhaul contention and added hops affect latency |
| Wireless safety-rated systems | Wireless e-stop and safety signaling | Purpose-built and validated, never replaced by general data links |
| Point-to-point and point-to-multipoint radios | Outdoor backhaul | Alignment, interference, weather considerations |

**Docked-time strategy.** Schedule large transfers (OTA artifacts, map updates, recording offload) for when robots are docked on wired Ethernet, which saves wireless airtime and avoids mid-mission network congestion.

### Multi-Link and Redundancy Strategies

Combining links improves availability and can improve performance. The approach depends on what is combined and where the combining happens.

| Strategy | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Active-standby failover | A primary link carries traffic, a backup activates upon failure | Simple, predictable cost | Failover delay, sessions may break on IP change |
| Active-active load sharing | Flows spread across links | Better use of capacity | Flows pinned to one link, asymmetric paths complicate TCP |
| Packet-level bonding | Packets of one flow split across links with reordering | Aggregate bandwidth, smoother failover | Needs a bonding endpoint, reordering and latency from the slowest link |
| Redundant duplication | Critical packets sent on two links, first copy wins | Very high reliability for small flows | Doubles traffic for those flows |
| MPTCP or multipath QUIC | Transport-level multipath | Standards-based, application transparent for some uses | Support and deployment vary, [Unverified] client and server availability |
| SD-WAN | Policy-based path selection with measurement | Per-application steering, central policy | Depends on vendor features, adds complexity |
| Overlay with connection migration | Tunnels or protocols that survive IP changes | Sessions persist across link changes | Needs overlay infrastructure |
| Dual-SIM or multi-carrier | Two cellular providers on one device | Carrier diversity | Coverage and cost |

**Availability of redundant links.** If two links fail independently with unavailabilities $U_1$ and $U_2$, the combined unavailability is:

$$U_{combined} = U_1 \cdot U_2$$

**Worked example.** Two links each with 99 percent availability ($U = 0.01$) yield $U_{combined} = 10^{-4}$, or 99.99 percent. This assumes independent failures and instantaneous, perfect failover, which is optimistic. A wireless dead zone, a power outage at a shared switch, or a site-wide interference event can take out several links together, and failover itself takes time. Treat the formula as an upper bound and test the real failover behavior.

**Failover time.** Detection plus switching bounds the outage:

$$T_{failover} = T_{detect} + T_{switch} + T_{reconnect}$$

If detection relies on a heartbeat every $T_h$ seconds and the link is declared down after $k$ missed beats, then $T_{detect} \approx k\,T_h$. For $T_h = 1$ s and $k = 3$, detection alone takes about 3 s. Faster detection (sub-second probes, interface link-state events, radio quality triggers) reduces this, at the cost of more false positives on noisy links.

**Link health scoring.** A robot agent can keep a score from measured latency, loss, and throughput on each link, and prefer the best one with hysteresis to avoid flapping.

**Example: a link selector with hysteresis**

```python
import time
from dataclasses import dataclass, field


@dataclass
class LinkStats:
    name: str
    rtt_ms: float = 50.0
    loss_pct: float = 0.0
    cost_per_gb: float = 0.0       # cellular costs money, wired and Wi-Fi do not
    up: bool = True
    history: list = field(default_factory=list)


def score(link: LinkStats) -> float:
    """Lower is better. Weights are illustrative and should be tuned from field data."""
    if not link.up:
        return float("inf")
    return link.rtt_ms + 40.0 * link.loss_pct + 5.0 * link.cost_per_gb


class LinkSelector:
    def __init__(self, links, switch_margin=0.25, hold_s=10.0, clock=time.monotonic):
        self.links = {link.name: link for link in links}
        self.active = min(self.links.values(), key=score).name
        self.margin = switch_margin       # new link must be this much better (25%)
        self.hold_s = hold_s              # minimum dwell time on a link
        self.clock = clock
        self.last_switch = clock()

    def update(self, name: str, **measurements) -> None:
        link = self.links[name]
        for key, value in measurements.items():
            setattr(link, key, value)

    def choose(self) -> str:
        best = min(self.links.values(), key=score)
        current = self.links[self.active]
        now = self.clock()
        if not current.up:                               # current link dead: switch immediately
            self.active, self.last_switch = best.name, now
        elif best.name != self.active and now - self.last_switch >= self.hold_s:
            if score(best) < score(current) * (1.0 - self.margin):
                self.active, self.last_switch = best.name, now
        return self.active


class FakeClock:
    def __init__(self):
        self.t = 0.0

    def __call__(self):
        return self.t


def main() -> None:
    clk = FakeClock()
    sel = LinkSelector(
        [LinkStats("wifi", rtt_ms=20), LinkStats("private5g", rtt_ms=30), LinkStats("lte", rtt_ms=70, cost_per_gb=8)],
        clock=clk,
    )
    print(f"t={clk.t:>4.0f}s active={sel.choose()}")

    clk.t += 20
    sel.update("wifi", rtt_ms=35, loss_pct=1.0)          # degraded, but not dead
    print(f"t={clk.t:>4.0f}s wifi degraded      -> active={sel.choose()}")

    clk.t += 20
    sel.update("wifi", rtt_ms=300, loss_pct=8.0)         # badly degraded
    print(f"t={clk.t:>4.0f}s wifi badly degraded -> active={sel.choose()}")

    clk.t += 1
    sel.update("private5g", up=False)                    # current link dies, switch immediately
    print(f"t={clk.t:>4.0f}s active link down    -> active={sel.choose()}")


if __name__ == "__main__":
    main()
```

**Output**

```text
t=   0s active=wifi
t=  20s wifi degraded      -> active=wifi
t=  40s wifi badly degraded -> active=private5g
t=  41s active link down    -> active=lte
```

**Production gaps this sketch omits:** actual probing of each interface, per-flow policy (keep control traffic off costly links, pause bulk transfers on metered links), routing table and source-address handling, session migration, rate limiting, and safe interaction with the robot's degradation behavior.

**Example: Linux policy routing for two uplinks with metric-based failover**

```bash
# Prefer Wi-Fi (metric 100), fall back to cellular (metric 200)
sudo ip route add default via 192.168.10.1 dev wlan0 metric 100
sudo ip route add default via 10.20.30.1  dev wwan0 metric 200

# Reply-path correctness: send traffic sourced from each interface out the same interface
sudo ip rule add from 192.168.10.42 table 100
sudo ip route add default via 192.168.10.1 dev wlan0 table 100
sudo ip rule add from 10.20.30.42 table 200
sudo ip route add default via 10.20.30.1 dev wwan0 table 200
```

Metric-based failover only changes routes when the interface or gateway goes down. A Wi-Fi link that is associated but unusable (no upstream connectivity) stays preferred unless a health checker removes or demotes its route, which is why active probing matters. Tools such as ModemManager, NetworkManager, `mwan3` (OpenWrt), and SD-WAN agents implement parts of this.

**Example: querying a cellular modem with ModemManager**

```bash
mmcli -L                       # list modems
mmcli -m 0 --signal-get        # signal metrics (RSRP, RSRQ, SINR when available)
mmcli -m 0 | grep -E "access tech|signal quality|state|operator"
mmcli -m 0 --location-get      # location if enabled, optional
```

Output fields differ by modem and ModemManager version.

### Application-Layer Resilience

Network-level redundancy does not make applications resilient on its own. Software must tolerate disconnects, address changes, delay, and loss.

**Design practices**

| Practice | Rationale |
| --- | --- |
| Outbound-only connections from the robot | Works behind NAT and firewalls, requires no inbound rules |
| Reconnect with exponential backoff and jitter | Prevents synchronized reconnect storms after an outage |
| Idempotent, versioned messages | Safe to retry after uncertain delivery |
| Desired-state synchronization | The robot converges to the latest intent when it reconnects, with no replay of every missed command |
| Store-and-forward with bounded buffers | Telemetry and events survive outages without exhausting disk |
| Priorities and drop policies | Heartbeats and safety events outrank bulk logs under congestion |
| Keepalives tuned to NAT timeouts | Carrier NAT mappings may expire in minutes, so send periodic traffic |
| Connection migration | QUIC and similar protocols survive client address changes |
| Persistent sessions and retained state | MQTT persistent sessions and retained messages deliver latest state after reconnect |
| Timeouts matched to the link | Fixed long timeouts hide failure, very short ones cause flapping |
| MTU awareness | Tunnels reduce effective MTU, so clamp MSS or use path MTU discovery to avoid black-holed packets |
| DNS resilience | Cache resolutions, use multiple resolvers, avoid dependence on a single name server |
| Time synchronization | NTP or chrony with several sources, since certificate validation and telemetry correlation depend on correct clocks |

**Reconnect backoff with full jitter.** After $k$ failed attempts the wait time is drawn uniformly:

$$t_k = U\left(0,\ \min\left(t_{max},\ t_{base}\cdot 2^{k}\right)\right)$$

For 5000 robots recovering over a 120 s window, the arrival rate is about $5000/120 \approx 42$ connections per second instead of a single burst of 5000.

**Keepalive and offline detection.** For MQTT, the broker treats a client as disconnected after roughly 1.5 times its keepalive interval, per the MQTT specification. Choose the interval to be shorter than the shortest NAT idle timeout on the path, yet long enough to avoid unnecessary radio wakeups and false offline alerts. Cellular modems and carrier policies vary, so measure mapping lifetimes on your own network.

**Example: MQTT client tuned for unreliable links** (paho-mqtt 2.x):

```python
import json
import time

import paho.mqtt.client as mqtt

ROBOT_ID = "amr-0042"
BASE = f"fleet/warehouse-a/{ROBOT_ID}"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=ROBOT_ID, clean_session=False)
client.tls_set(ca_certs="/etc/fleet/ca.pem", certfile="/etc/fleet/robot.crt", keyfile="/etc/fleet/robot.key")
client.will_set(f"{BASE}/status", json.dumps({"online": False}), qos=1, retain=True)
client.reconnect_delay_set(min_delay=1, max_delay=120)          # exponential backoff
client.max_queued_messages_set(1000)                            # bounded in-memory queue
client.max_inflight_messages_set(20)


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        return
    client.subscribe(f"{BASE}/desired", qos=1)
    client.publish(f"{BASE}/status", json.dumps({"online": True, "link": "wifi"}), qos=1, retain=True)


client.on_connect = on_connect
client.connect_async("broker.example.com", 8883, keepalive=30)  # shorter than carrier NAT idle timeout
client.loop_start()

while True:
    client.publish(f"{BASE}/heartbeat", json.dumps({"ts": time.time()}), qos=0)
    time.sleep(5)
```

`clean_session=False` appears here for MQTT 3.1.1 semantics, and MQTT 5 uses a session expiry interval instead, so adapt to the protocol version in use.

**Congestion and QoS in the application.** Different channels deserve different transport semantics, such as unordered unreliable delivery for latest-wins control, reliable ordered delivery for configuration, and low-priority background transfer for bulk data. Adaptive video that scales bitrate to the measured available bandwidth prevents congestion collapse.

### Quality of Service and Traffic Engineering

**Marking and queuing.** Classify traffic, mark packets (DSCP at layer 3, WMM access categories at the Wi-Fi layer), and place them in separate queues with appropriate priorities and rate limits.

| Class | Example traffic | Wi-Fi WMM category | Typical DSCP (illustrative) |
| --- | --- | --- | --- |
| Voice or real-time control | Teleop commands, heartbeats | AC_VO | EF (46) |
| Video | Operator video | AC_VI | AF41 (34) |
| Best effort | Mission messaging, general data | AC_BE | 0 |
| Background | Bulk transfers, logs | AC_BK | CS1 (8) |

Markings are honored only across networks that you control, since public networks frequently re-mark or ignore them. On Wi-Fi, WMM prioritization is relative, so a flood of high-priority traffic can starve the rest. Rate-limit high-priority classes.

**Example: marking and shaping on a robot with Linux traffic control** (device names and rates are placeholders):

```bash
# Mark UDP control traffic on port 5004 as EF
sudo iptables -t mangle -A OUTPUT -p udp --dport 5004 -j DSCP --set-dscp-class EF

# Prevent bufferbloat on the uplink: fq_codel keeps queues short; cap slightly below link rate
sudo tc qdisc replace dev wlan0 root fq_codel
# Or shape to a fixed uplink rate with cake (when available), leaving headroom for bursts:
# sudo tc qdisc replace dev wwan0 root cake bandwidth 8mbit
```

**Bufferbloat.** Large buffers in modems, access points, and routers absorb bursts as delay. A bulk upload on a saturated cellular uplink can add seconds of latency to everything else. Use active queue management (fq_codel, CAKE), shape traffic slightly below the bottleneck rate, and rate-limit bulk transfers.

**Queueing delay estimate.** For a bottleneck of rate $C$ with a standing queue of $Q$ bytes, the added delay is:

$$D_{queue} = \frac{8\,Q}{C}$$

At $C = 5$ Mbit/s and a 250 kB buffer, $D_{queue} = 8 \times 250{,}000 / 5{,}000{,}000 = 0.4$ s of extra delay, which is enough to ruin remote teleoperation.

**Bulk transfer policies.** Limit OTA downloads by time window, bandwidth cap, link type (do not use metered cellular for multi-gigabyte images unless necessary), battery state, and robot state (docked and idle). Support resumable transfers and verification, and use site-local artifact caches so each artifact crosses the wide-area link once.

**Example: a transfer policy check on the robot**

```python
from dataclasses import dataclass


@dataclass
class Context:
    link: str                # "wired", "wifi", "private5g", "lte"
    metered: bool
    battery_pct: float
    mode: str                # "docked", "idle", "mission"
    uplink_utilization: float


def may_download_large_artifact(ctx: Context, size_mb: float) -> tuple[bool, str]:
    if ctx.mode == "mission":
        return False, "robot is on a mission"
    if ctx.battery_pct < 40:
        return False, "battery below threshold"
    if ctx.metered and size_mb > 50:
        return False, "metered link, large artifact"
    if ctx.link not in ("wired", "wifi", "private5g") and size_mb > 200:
        return False, "unsuitable link for large transfer"
    if ctx.uplink_utilization > 0.7:
        return False, "link busy"
    return True, "ok"


if __name__ == "__main__":
    print(may_download_large_artifact(Context("wired", False, 85, "docked", 0.1), 1500))
    print(may_download_large_artifact(Context("lte", True, 85, "idle", 0.1), 1500))
```

**Output**

```text
(True, 'ok')
(False, 'metered link, large artifact')
```

### Security

Connectivity is part of the attack surface. A network that carries robot commands, video of customer sites, and credentials requires layered protection.

| Layer | Controls |
| --- | --- |
| Wi-Fi authentication | WPA3 or WPA2 Enterprise with 802.1X and per-device credentials (certificates) where practicable. Shared passphrases are weaker because a leak exposes every robot |
| Management frames | Protected management frames reduce deauthentication spoofing, verify client support |
| Rogue AP defense | Wireless intrusion detection, rogue AP detection, and containment policies |
| Network segmentation | Separate VLANs and firewall zones for robots, corporate users, guests, and operational technology |
| Cellular authentication | SIM-based mutual authentication, with per-device SIMs and monitoring for SIM swaps |
| Private network isolation | Core and RAN management interfaces isolated from user traffic, strict access control |
| Transport security | Mutual TLS from robot to platform regardless of the underlying network, so the network is untrusted |
| Least privilege | Per-robot network policy limits reach to the fleet gateway only |
| Monitoring | Alerts on unknown devices, duplicate identities, unusual traffic, and sudden roaming patterns |
| Firmware and configuration | Signed updates for radio firmware, access points, and modems |
| Physical security | Protect access points, small cells, and SIM slots from tampering |

**Zero-trust stance.** Do not assume that being on the robot Wi-Fi or private cellular network implies trust. Authenticate each robot with its own certificate at the application layer, authorize it for only its own topics and APIs, and encrypt traffic end to end. This holds even on a private network.

**Enterprise Wi-Fi with per-device certificates.** EAP-TLS with device certificates avoids shared secrets and allows per-device revocation, at the cost of running a certificate authority and RADIUS service. Provision and rotate certificates as part of device enrollment, and plan for devices that return after long storage with expired credentials.

**Example: WPA2/WPA3 Enterprise client block for `wpa_supplicant`** (certificate paths are placeholders):

```text
network={
    ssid="robot-net"
    key_mgmt=WPA-EAP FT-EAP
    eap=TLS
    identity="amr-0042"
    ca_cert="/etc/fleet/radius-ca.pem"
    client_cert="/etc/fleet/robot.crt"
    private_key="/etc/fleet/robot.key"
    ieee80211w=2
}
```

**Interference and jamming.** Unlicensed bands can be disrupted deliberately or accidentally. Monitor for noise floor changes, design fallbacks that do not depend on a single band or technology, and ensure the robot fails safe when connectivity disappears.

**Regulatory compliance.** Radio equipment must comply with regional regulations for power, channels, and certification. Roaming robots that cross countries need devices certified for each region and country-code configuration set correctly. Verify requirements with your compliance function.

### Monitoring and Observability

Connectivity problems are often invisible in application logs, so collect network metrics at the radio, network, and application layers, and correlate them with robot position and mission events.

| Metric | Layer | Why it matters |
| --- | --- | --- |
| RSSI, SNR, noise floor | Wi-Fi | Coverage and interference |
| Tx and Rx bitrate, MCS | Wi-Fi | Link health and airtime consumption |
| Retry rate, failed frames | Wi-Fi | Interference and weak signal |
| BSSID and channel | Wi-Fi | Roaming events and sticky clients |
| Roam count and duration | Wi-Fi | Roaming quality |
| RSRP, RSRQ, SINR | Cellular | Coverage and quality |
| Serving cell ID, handover count | Cellular | Mobility behavior |
| Radio access technology (4G, 5G) | Cellular | Capability and fallback events |
| RTT, jitter, loss (active probes) | Network | What the application experiences |
| Throughput and goodput | Transport | Capacity and congestion |
| Queue depth and drops | Edge agent | Back-pressure and data loss |
| Link failover events | Edge agent | Redundancy behavior |
| DHCP and DNS latency | Network | Reassociation delays |
| Data usage per link | Edge agent | Cost control |
| Connection count and reconnect rate | Platform | Gateway load, storms |
| Heartbeat freshness | Platform | Offline detection |

**Position-tagged measurements.** Record link metrics together with the robot's map position. Aggregating signal strength, loss, and roam events by map location produces a **coverage heatmap from real operation**, which exposes dead zones, bad aisles, and elevators that surveys missed, and reveals changes over time.

**Example: active probe measuring RTT, jitter, and loss to the gateway**

```python
import socket
import statistics
import struct
import time


def probe(host: str, port: int, count: int = 50, interval: float = 0.1, timeout: float = 0.5):
    """UDP echo probe. Requires an echo responder at host:port."""
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    sock.settimeout(timeout)
    rtts, lost = [], 0
    for seq in range(count):
        sent = time.perf_counter()
        sock.sendto(struct.pack("!Id", seq, sent), (host, port))
        try:
            data, _ = sock.recvfrom(64)
            rseq, _ = struct.unpack("!Id", data[:12])
            if rseq == seq:
                rtts.append((time.perf_counter() - sent) * 1000)
            else:
                lost += 1
        except socket.timeout:
            lost += 1
        time.sleep(interval)
    return rtts, lost, count


if __name__ == "__main__":
    rtts, lost, total = probe("10.0.0.1", 7)
    if rtts:
        jitter = statistics.pstdev(rtts)
        p95 = sorted(rtts)[max(0, int(0.95 * len(rtts)) - 1)]
        print(f"rtt mean={statistics.mean(rtts):.1f} ms  p95={p95:.1f} ms  jitter={jitter:.1f} ms  loss={100*lost/total:.1f}%")
    else:
        print(f"no replies, loss=100% ({total} probes)")
```

**Output** (illustrative):

```text
rtt mean=14.2 ms  p95=31.8 ms  jitter=6.4 ms  loss=1.0%
```

**Alerting.** Alert on symptoms such as a rising roam duration at a site, a cohort of robots with high retry rates, or a spike in safe stops caused by link loss, not just on raw counters. Segment by site, access point, hardware revision, firmware version, and time of day.

**Network SLIs**

| SLI | Definition |
| --- | --- |
| Link availability | Fraction of time robots have an application-level working path |
| Roam interruption p95 | 95th percentile outage during a roam |
| Command round-trip p95 and jitter | What teleoperation and fleet control experience |
| Heartbeat freshness | Fraction of robots with a heartbeat inside the expected window |
| Failover success rate and time | How often and how quickly redundancy works |
| Bytes per link per robot | Cost and congestion tracking |

**Availability budget.** For a fleet with target availability $A$ over a period $T$, the allowed downtime is:

$$T_{down} = (1 - A)\,T$$

For $A = 99.9$ percent over a 30-day month ($43{,}200$ minutes), the allowance is about $43.2$ minutes per robot. A single 3-second roam stall every hour accumulates $3 \times 720 = 2160$ s, or $36$ minutes of interruption per month, which consumes most of that budget on its own. This shows why roaming performance matters when availability is defined at the application level.

### Deployment, Operations, and Lifecycle

**Rollout practice**

- **Pilot first.** Deploy network changes (new APs, firmware, channel plans, roaming settings) in one area or site before the fleet, with rollback procedures.
- **Configuration as code.** Store wireless controller and network configurations in version control with review, audit, and the ability to revert.
- **Change windows and freezes.** Network changes can disrupt every robot at once, so schedule them and honor customer freezes.
- **Firmware management.** Track AP, controller, modem, and client radio firmware versions, since roaming and throughput behavior can change across releases.
- **Test with real robots** after each significant change, driving representative routes while logging roam events and latency.
- **Spare and recovery paths.** Keep out-of-band access (wired management, local console, cellular management modem) so a misconfigured wireless network can still be repaired.

**Robot-side configuration management**

Treat network configuration like any other fleet configuration: declarative, validated, staged, and reversible. A bad Wi-Fi profile pushed to every robot at once can strand the fleet, because robots may lose the very connectivity needed to receive a fix.

| Safeguard | Purpose |
| --- | --- |
| Apply with a confirmation timer | The robot reverts to the previous profile if it cannot reach the platform within a time limit |
| Keep a known-good fallback profile | A secondary network (for example, a maintenance SSID or wired port) remains available |
| Stage by ring | Canary robots first, then wider groups |
| Validate before applying | Check SSID, security mode, certificate presence, and frequency list |
| Preserve local recovery | A technician can reset network settings through a local interface |

```mermaid
flowchart TD
    A[New network profile received] --> B[Validate schema, certificates, and frequency list]
    B --> C{Valid?}
    C -- No --> D[Reject and report reason]
    C -- Yes --> E[Save current profile as known-good]
    E --> F[Apply new profile]
    F --> G{Reach platform within confirmation timer?}
    G -- Yes --> H[Commit profile and report applied version]
    G -- No --> I[Revert to known-good profile]
    I --> J[Report failure with link diagnostics]
    H --> K[Continue staged rollout to next ring]
```

**Capacity planning.** Track client counts per AP, airtime utilization, uplink usage per cell, and growth in fleet size and per-robot data rates. Update surveys and designs when the fleet grows or the facility changes. Add margin for peak events such as shift changes, mass reconnects after outages, and large OTA rollouts.

**Special environments**

| Environment | Challenges | Practices |
| --- | --- | --- |
| Metal-dense warehouses | Reflections, shadowing from racking and stock | Robot-path surveys, ceiling and aisle antennas, re-survey as layouts change |
| Cold storage | Equipment ratings, condensation, battery performance | Rated APs and robots, local verification of radio performance |
| Elevators and stairwells | Faraday-cage behavior | In-elevator coverage, state-aware robot behavior, local autonomy during transit |
| Outdoor yards and ports | Weather, long distances, vehicles | Directional antennas, private cellular or point-to-multipoint radios |
| Hospitals | Strict RF coordination, sensitive equipment | Coordination with clinical engineering, validated coverage |
| Mines and tunnels | Long linear coverage, no public service | Leaky feeder or distributed small cells, private LTE and 5G |
| Multi-tenant buildings | Neighbor interference | Channel coordination, power control, preference for non-congested bands |

### Testing and Validation

- **Roaming tests.** Drive or simulate robots along real paths, with synchronized logging of BSSID, signal, probe-measured outage, and application behavior. Repeat across speeds, directions, and robot models, and compare the distribution (p50, p95, maximum) instead of the average.
- **Client characterization.** Test each robot's wireless chipset and driver with the intended roaming features (802.11k, v, r), security mode, and band plan in a lab and on site.
- **Network emulation.** Reproduce delay, jitter, loss, and bandwidth caps to test application behavior and degradation.

```bash
# Emulate a degraded cellular link (Linux, requires root)
sudo tc qdisc add dev eth0 root netem delay 80ms 40ms distribution normal loss 2% rate 4mbit
# ...run the scenario and observe watchdogs, reconnects, and video adaptation...
sudo tc qdisc del dev eth0 root
```

- **Failure injection.** Unplug an access point, disable a radio unit, block UDP, drop the core network, fail the primary link, change the DHCP lease, trigger DFS channel changes, and skew clocks. Verify that robots fail safe, fall back, and recover without operator intervention.
- **Throughput and latency under load.** Use traffic generators such as `iperf3` in both directions, with realistic robot counts, to find capacity limits.

```bash
iperf3 -s                            # on the site server
iperf3 -c SERVER -u -b 4M -t 60 -R   # from a robot: 60 s UDP test at 4 Mbit/s, reverse direction
iperf3 -c SERVER -u -b 4M -t 60      # uplink direction
```

- **Load and storm tests.** Simulate many virtual robots reconnecting simultaneously to confirm backoff, jitter, and gateway capacity.
- **Security testing.** Test rogue AP handling, deauthentication resistance, segmentation, credential revocation, and SIM-swap detection.
- **Regression gates.** Include network metrics in rollout health gates, such as roam outage p95, retry rate, and reconnect rate, so a firmware or configuration change that degrades connectivity is halted early.
- **Site acceptance.** Define acceptance criteria before commissioning, for example minimum signal and SNR along robot paths, maximum roam interruption, minimum uplink throughput, and maximum loss under load, then verify them with documented tests.

### Platform and Tooling Landscape

Product capabilities, names, and support status change often, so verify against current vendor documentation.

| Category | Examples | Typical focus |
| --- | --- | --- |
| Enterprise Wi-Fi controllers and cloud-managed APs | Cisco, Aruba (HPE), Juniper Mist, Ruckus, Extreme, Ubiquiti, Meraki | Centralized configuration, roaming features, analytics |
| Wi-Fi survey and analysis | Ekahau, NetAlly, Hamina, iPerf, Wireshark, Kismet | Site surveys, spectrum analysis, troubleshooting |
| Private LTE and 5G vendors | Ericsson, Nokia, Samsung, Airspan, Celona, JMA Wireless, Druid, and others | RAN, core, and managed private networks |
| Open and disaggregated cellular software | Open5GS, free5GC, srsRAN, OpenAirInterface | Labs, research, and some production uses, [Inference] more integration effort than commercial products |
| Cellular modules and connectivity management | Quectel, Sierra Wireless (Semtech), Telit, u-blox, Thales | Robot modems, certification, firmware |
| SD-WAN and multi-link bonding | Cradlepoint (Ericsson), Peplink, Cisco SD-WAN, Fortinet, Teltonika, Speedify | Policy routing, bonding, failover |
| Linux networking tools | NetworkManager, ModemManager, `wpa_supplicant`, `iw`, `tc`, `mwan3`, systemd-networkd | On-robot link management |
| IoT SIM and connectivity platforms | Multi-carrier SIM and eSIM management services | Global SIM provisioning and monitoring |
| Overlay networks and zero-trust access | WireGuard, Tailscale, ZeroTier, Nebula | Stable addressing across link changes |
| Fleet platforms | Formant, InOrbit, Viam, Freedom Robotics, Transitive Robotics | Telemetry and fleet visibility, network features vary |
| Observability | Prometheus, Grafana, OpenTelemetry, Foxglove | Metrics, dashboards, data replay |

**Build versus buy.** Consider fleet size, site count, spectrum and regulatory constraints, in-house radio and networking expertise, uptime requirements, and total cost of ownership. [Inference] Many teams buy radio infrastructure (APs, small cells, core) and build the robot-side link management, health scoring, degradation behavior, and fleet integration, since those encode robot-specific knowledge. Managed private network services can reduce operational burden when cellular expertise is scarce, at the cost of recurring fees and vendor dependence.

### Common Failure Modes and Anti-Patterns

| Anti-pattern | Consequence | Mitigation |
| --- | --- | --- |
| Treating Wi-Fi as a safety channel | Uncontrolled behavior on link loss | Keep safety functions local or on dedicated safety-rated links |
| Designing coverage for laptops, not robots | Dead spots at robot height and antenna location | Survey with the robot's own radio on its real paths |
| Ignoring capacity, designing only for signal strength | Congestion and high latency despite good signal | Estimate airtime and client counts per AP |
| Low data rates left enabled | Sticky clients, airtime hogging | Raise minimum basic rates, tune roaming thresholds |
| Wide scan lists on clients | Multi-second roam outages | Restrict scan to site channels, use 802.11k |
| Enabling 802.11r fleet-wide without testing | Some clients fail to connect | Test each client type, stage the change |
| Roaming across subnets | IP changes break sessions | Flat roaming domain or controller tunneling, reconnecting applications |
| Using DFS channels without testing | Forced channel moves cause outages | Prefer non-DFS channels, test radar events |
| Very wide channels everywhere | Co-channel interference and fewer channels | Use narrower channels in dense plans |
| Single shared Wi-Fi passphrase | One leak compromises the network | Per-device certificates with EAP-TLS |
| Unmeasured private 5G assumptions | Latency and uplink fall short of expectations | Measure on the real network, request uplink-heavy slot patterns |
| Single point of failure in the private core | Total outage on core failure | Redundancy, local survivability, fallback links |
| Failover that never triggers because the link is "up" | Robot stuck on a dead path | Active end-to-end health probes, not just link state |
| Flapping between links | Instability and session loss | Hysteresis and minimum dwell time |
| Bulk OTA over metered or saturated links | Cost spikes and mission failures | Transfer policies, docked-time wired downloads, site caches |
| Synchronized reconnects | Gateway overload after an outage | Exponential backoff with jitter |
| Ignoring bufferbloat | Seconds of latency under load | Active queue management, shaping, rate limits |
| Keepalives longer than carrier NAT timeouts | Silent connection loss | Measure and set keepalives below the NAT idle timeout |
| Pushing network config with no revert path | Fleet stranded offline | Confirmation timers, known-good fallback profile, staged rollout |
| No position-tagged link data | Dead zones go unnoticed | Record link metrics with map position, build heatmaps |
| Averages instead of percentiles | Rare long outages hidden | Track p95, p99, and maximum |
| Neglecting re-survey after layout changes | Coverage decays silently | Scheduled and event-driven re-surveys |
| Assuming network trust on a private network | Lateral movement after compromise | Application-layer mutual TLS and per-robot authorization |
| Unpatched AP, modem, and controller firmware | Vulnerabilities and unexpected behavior | Firmware inventory, staged updates |

### Standards and References

| Reference | Relevance |
| --- | --- |
| IEEE 802.11 (including 802.11k, v, r, ax, be) | Wi-Fi radio, roaming, and management standards |
| Wi-Fi Alliance certifications (Wi-Fi CERTIFIED, WPA3, Voice-Enterprise) | Interoperability and security programs |
| IEEE 802.1X and EAP-TLS (RFC 5216) | Port-based authentication with certificates |
| RFC 7030 and related PKI standards | Certificate enrollment for device credentials |
| 3GPP Release 15 and later (NR, 5G core, slicing, URLLC, RedCap) | 5G specifications |
| 3GPP TS 23.501 and TS 23.502 | 5G system architecture and procedures |
| 3GPP TS 23.501 (QoS model and 5QI) | QoS flows and 5G QoS identifiers |
| CBRS rules (47 CFR Part 96 in the United States) and regional equivalents | Shared and licensed spectrum for private networks |
| IEEE 1588 (PTP) and ITU-T G.8275 profiles | Time synchronization for TDD networks |
| MQTT specification (OASIS) | Keepalive and session semantics |
| RFC 9000 (QUIC) and RFC 9114 | Connection migration and modern transport |
| RFC 8684 (MPTCP) | Multipath TCP |
| RFC 8290 (fq_codel) and RFC 8033 (PIE) | Active queue management |
| IEC 62443 | Industrial automation and control system security |
| IEC 61784 and IEC 61158 | Industrial communication networks and fieldbus profiles |
| ISO 13849-1, IEC 61508, IEC 62061 | Functional safety, including requirements affecting wireless safety functions |
| NIST SP 800-153 | Guidelines for securing wireless local area networks |
| NIST SP 800-207 | Zero trust architecture |
| ETSI and FCC/CE equipment regulations | Radio equipment certification and spectrum use |

Applicable standards, spectrum rules, and certification requirements depend on region, application, and the role the network plays in the machine's safety function, so confirm with your compliance and safety functions.

**Key Points**

- Treat connectivity as variable by design. The robot stays safe without the network, and the network is a supervisory dependency, never a safety dependency.
- Classify traffic by latency, loss tolerance, and bandwidth, and give each class its own queue, transport semantics, and policy.
- Survey with the robot's own radio on its real paths, plan for capacity and airtime, not only signal strength, and re-survey when layouts change.
- In Wi-Fi, the client decides when to roam, so characterize each robot's roaming behavior, restrict scan lists, use 802.11k, v, and r where the clients support them, and keep subnets flat across the roaming domain.
- Size overlap and trigger thresholds from $T_{avail} = w/v$ and the measured roam time, and measure roam outage as a distribution, not an average.
- Raise minimum data rates, avoid DFS channels where possible, and use narrower channels in dense designs to protect airtime and stability.
- Choose private 5G when large coverage, network-controlled mobility, and scheduler-based QoS justify its cost and skill requirements, and verify uplink share, latency, and slicing behavior by measurement.
- Combine links for resilience (wired at docks, Wi-Fi or private 5G in operation, public cellular as backup), detect failures with end-to-end probes, and use hysteresis to prevent flapping.
- Build application-layer resilience: outbound-only connections, backoff with jitter, idempotent messages, desired-state sync, bounded store-and-forward, and keepalives shorter than NAT timeouts.
- Control bufferbloat with active queue management and shaping, and keep bulk transfers to docked, wired, or off-peak windows with resumable transfers.
- Authenticate robots at both the network layer (EAP-TLS or SIM) and the application layer (mutual TLS), segment networks, and never treat the wireless network as trusted.
- Tag link metrics with robot position and software version, build coverage heatmaps from real operation, alert on symptoms, and use percentile SLIs.
- Roll out network configuration changes in stages, with confirmation timers and known-good fallback profiles so a bad change cannot strand the fleet.
- Test with network emulation, failure injection, robot-path roaming trials, and load tests, and include network metrics in rollout health gates.

**Conclusion**

Connectivity management turns an unpredictable radio environment into a dependable service for moving machines. The essential ideas are designing coverage and capacity for the robot instead of the laptop, understanding that Wi-Fi roaming is a client-side decision whose timing must be measured and tuned, using private cellular where its network-controlled mobility and scheduled access justify the added cost, combining links with honest failover testing, and building software that tolerates delay, loss, and address changes. Whether a site relies on managed Wi-Fi, private 5G, public cellular, or a mix, the quality of the design shows in how rarely the network interrupts a mission, how gracefully robots degrade and recover when it does, and how clearly the fleet's telemetry reveals where and why connectivity is failing.

**Related Topics**

- Wi-Fi 6, 6E, and 7 features for mobile clients (OFDMA, BSS coloring, multi-link operation)
- 802.11r, k, and v client behavior and chipset-level roaming tuning
- Private 5G core operations, slicing, and SIM lifecycle management
- CBRS, local licensing, and spectrum planning for private networks
- Time-sensitive networking and deterministic wireless for industrial automation
- SD-WAN, multipath transport (MPTCP and multipath QUIC), and link bonding
- Active queue management, bufferbloat control, and traffic shaping
- Edge computing and local breakout for robot workloads
- WebRTC and low-latency video over variable links
- Wireless security: 802.1X with EAP-TLS, rogue AP detection, and SIM security
- Coverage heatmapping and position-tagged telemetry
- Network resilience testing and chaos engineering for fleets