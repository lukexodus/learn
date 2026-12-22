## Wireless Sensor Networks


### Overview

A **Wireless Sensor Network (WSN)** is a set of spatially distributed, typically battery-powered nodes that sense physical quantities and forward the data over wireless multi-hop or single-hop links to one or more sinks (gateways). In Industry 4.0 and cyber-physical systems, WSNs provide the sensing layer for condition monitoring, process measurement, asset tracking, and retrofit instrumentation where cabling is expensive, impractical, or impossible. Examples include rotating machinery, mobile equipment, and hazardous areas.

Terms used throughout:

- **Duty cycling**: keeping the radio and MCU asleep most of the time to conserve energy.
- **Gateway / sink**: the node that bridges the wireless network to a wired plant or IP network.
- **Mesh network**: a topology where nodes relay each other's traffic, giving path diversity.
- **TSCH (Time-Slotted Channel Hopping)**: an IEEE 802.15.4 MAC mode combining time-division scheduling with per-slot frequency hopping.
- **Link budget**: the accounting of transmit power, gains, and losses that determines received signal strength and fade margin.

### Architecture

#### Node Anatomy

| Subsystem | Role | Typical industrial considerations |
| --- | --- | --- |
| Sensor front end | Transduction and conditioning (MEMS accelerometer, RTD, pressure, gas) | Calibration drift, sampling rate, excitation power |
| MCU | Sampling, local processing, protocol stack | Low-power sleep states, hardware crypto, memory for OTA updates |
| Radio transceiver | 2.4 GHz or sub-GHz PHY | Sensitivity, output power, coexistence, antenna type |
| Power subsystem | Primary cell, rechargeable cell, or energy harvesting | Temperature range, self-discharge, intrinsic safety limits |
| Enclosure and antenna | Mechanical and RF integration | Metal shadowing, ingress protection, hazardous-area certification |

#### Network Roles

- **Field node**: sensing and reporting, sometimes also routing.
- **Router / relay**: forwards traffic for other nodes, often mains-powered.
- **Gateway / border router**: protocol translation between the wireless domain and plant IP networks.
- **Network manager**: in centrally managed standards, computes routes and schedules and distributes keys.

#### Topologies

- **Star**: nodes talk directly to one coordinator. Simple and low-latency, but range-limited and a single point of failure.
- **Tree / cluster-tree**: hierarchical relaying. Efficient but fragile when a parent fails.
- **Mesh**: multiple neighbors per node, giving path diversity and self-healing at the cost of scheduling and routing complexity.
- **Star-of-stars (LPWAN)**: nodes talk to any gateway in range, and a backend deduplicates frames.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img">
<title>Industrial WSN reference architecture (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Industrial WSN Reference Architecture (svg_diagram)</text>
<g stroke="#9ca3af" stroke-width="2" fill="none">
<line x1="70" y1="90" x2="230" y2="130" />
<line x1="70" y1="90" x2="230" y2="260" />
<line x1="70" y1="200" x2="230" y2="130" />
<line x1="70" y1="200" x2="230" y2="260" />
<line x1="70" y1="290" x2="230" y2="260" />
<line x1="70" y1="200" x2="70" y2="290" />
<line x1="230" y1="130" x2="230" y2="260" />
<line x1="230" y1="130" x2="360" y2="190" />
<line x1="230" y1="260" x2="360" y2="215" />
</g>
<g stroke="#111111" stroke-width="2" fill="none">
<line x1="440" y1="200" x2="520" y2="200" />
<line x1="630" y1="200" x2="680" y2="200" />
</g>
<line x1="400" y1="90" x2="400" y2="170" stroke="#7c3aed" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="70" cy="90" r="16" fill="#2563eb" />
<circle cx="70" cy="200" r="16" fill="#2563eb" />
<circle cx="70" cy="290" r="16" fill="#2563eb" />
<circle cx="230" cy="130" r="16" fill="#16a34a" />
<circle cx="230" cy="260" r="16" fill="#16a34a" />
<rect x="360" y="170" width="80" height="60" fill="#d97706" />
<rect x="340" y="50" width="120" height="40" fill="#7c3aed" />
<rect x="520" y="170" width="110" height="60" fill="#0f766e" />
<rect x="680" y="170" width="100" height="60" fill="#374151" />
<g font-family="sans-serif" font-size="11" fill="#ffffff" text-anchor="middle">
<text x="70" y="94">S1</text>
<text x="70" y="204">S2</text>
<text x="70" y="294">S3</text>
<text x="230" y="134">R1</text>
<text x="230" y="264">R2</text>
<text x="400" y="204">Gateway</text>
<text x="400" y="74">Network manager</text>
<text x="575" y="196">Edge</text>
<text x="575" y="212">OPC UA / MQTT</text>
<text x="730" y="196">MES /</text>
<text x="730" y="212">Cloud</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="70" y="126">Field nodes</text>
<text x="230" y="168">Mesh routers</text>
<text x="400" y="250">Border router</text>
<text x="400" y="110" fill="#7c3aed">schedule, routes, keys</text>
<text x="400" y="326">Illustrative topology with redundant paths from every field node.</text>
</g>
</svg>

### Industrial Requirements and Constraints

| Requirement | Implication for WSN design |
| --- | --- |
| Reliability | End-to-end delivery targets are often expressed as 99.9% or better, which needs channel diversity, retransmissions, and path redundancy |
| Bounded latency | Contention-based MACs cannot bound delay. Scheduled MACs such as TSCH can |
| Battery life | Multi-year life drives duty cycles well below 1% and strict reporting-rate budgets |
| Harsh RF environment | Metal reflection, moving machinery, and interference cause multipath fading and temporal link variation |
| Hazardous areas | Intrinsic-safety constraints limit stored energy and power (ATEX and IECEx regimes) |
| Security | Wireless exposure requires encryption, authentication, and defense-in-depth consistent with industrial cybersecurity practice |
| Maintainability | Commissioning, diagnostics, battery monitoring, and secure over-the-air updates must scale to hundreds or thousands of nodes |

WSNs are generally suited to monitoring and slow-loop control. Hard-real-time closed-loop motion control with microsecond jitter is not a typical WSN use case. Behavior varies by technology and deployment.

### Radio Propagation and Link Budget

Free-space path loss, with $d$ in meters and $f$ in Hz:

$$PL_{FSPL}(d) = 20\log_{10}(d) + 20\log_{10}(f) - 147.55 \ \text{dB}$$

Real industrial environments are better modeled with the log-distance model with shadowing, where $n$ is the path-loss exponent (about 2 in free space, often 2.7 to 4 or higher in obstructed indoor plants) and $X_\sigma$ is a zero-mean Gaussian term in dB:

$$PL(d) = PL(d_0) + 10\,n\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

Received power and fade margin, with sensitivity $S_{rx}$:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - PL(d), \qquad M_{fade} = P_{rx} - S_{rx}$$

Thermal noise floor for bandwidth $B$ and receiver noise figure $NF$:

$$N = -174 + 10\log_{10}(B) + NF \ \text{dBm}$$

Packet error rate for an $L$-byte frame and bit error rate $BER$, assuming independent bit errors:

$$PER = 1 - (1 - BER)^{8L}$$

Design rules of thumb that appear in vendor and planning guidance (values vary by vendor):

- Plan for a fade margin of roughly 10 to 20 dB rather than operating near the sensitivity limit.
- Link quality in plants is time-varying, so design for multiple neighbors per node.
- Multipath fading is frequency-selective, which is the main motivation for channel hopping.

### Standards and Technology Landscape

| Technology | Band | Nominal PHY rate | Topology / MAC | Typical use |
| --- | --- | --- | --- | --- |
| WirelessHART (IEC 62591) | 2.4 GHz | 250 kb/s (IEEE 802.15.4 PHY) | Mesh, TSCH with 10 ms slots, centralized manager | Process measurement and monitoring |
| ISA100.11a (IEC 62734) | 2.4 GHz | 250 kb/s | Mesh / star, slotted hopping, IPv6-based | Process automation |
| WIA-PA (IEC 62601) | 2.4 GHz | 250 kb/s | Hierarchical star-mesh | Process monitoring (mainly in China-originated deployments) |
| 6TiSCH (IETF) | 2.4 GHz or sub-GHz | 802.15.4 PHY dependent | IPv6 over TSCH with 6LoWPAN, RPL, 6top | Open IP-native industrial mesh |
| Zigbee / Thread | 2.4 GHz | 250 kb/s | Mesh, CSMA-based | Building and lighting automation |
| Bluetooth LE / Mesh | 2.4 GHz | 1 to 2 Mb/s | Star and managed-flooding mesh | Asset tracking, short-range sensing |
| IO-Link Wireless | 2.4 GHz | Vendor/standard specific | Star-like master with tracks, cyclic | Factory-floor sensors and actuators [Unverified: confirm cycle time and device-count limits against the current specification] |
| LoRaWAN | Sub-GHz ISM | About 0.3 to 50 kb/s | Star-of-stars, ALOHA-type access | Wide-area, low-rate monitoring |
| NB-IoT / LTE-M | Licensed cellular | Up to hundreds of kb/s | Cellular star | Remote assets, utilities |

### IEEE 802.15.4 Foundations

IEEE 802.15.4 is the physical and MAC basis for WirelessHART, ISA100.11a, Zigbee, Thread, and 6TiSCH.

- **2.4 GHz PHY**: O-QPSK with direct-sequence spreading, 250 kb/s, 16 channels numbered 11 to 26 with 5 MHz spacing.
- **Frame size**: maximum PHY payload of 127 bytes. A maximum-length frame with PHY header takes about 133 bytes, or roughly 4.3 ms at 32 µs per byte.
- **Beacon-enabled mode**: superframes with an active and inactive period, contention access period, and up to 7 guaranteed time slots (GTS). The base superframe duration at 2.4 GHz is 15.36 ms.
- **MAC modes**: the 2015 revision incorporates TSCH, DSME, and LLDN alongside classic CSMA/CA.
- **Security**: AES-128-based CCM* with selectable integrity and encryption levels, and frame counters for replay protection.

The 2.4 GHz band is shared with Wi-Fi and Bluetooth. In the common three-channel Wi-Fi plan (channels 1, 6, 11), 802.15.4 channels 15, 20, 25, and 26 fall in the gaps and are often least affected. Sites vary, so measure the spectrum.

### Medium Access Control

#### Contention-Based and Low-Power Listening

Unslotted 802.15.4 CSMA/CA uses randomized backoff with default parameters: minimum backoff exponent 3, maximum 5, up to 4 CSMA backoffs, up to 3 frame retries, and a unit backoff period of 320 µs at 2.4 GHz. The sender backs off for a random number of unit periods, performs clear channel assessment (CCA), and transmits if idle. Otherwise it increments the backoff exponent and tries again until the limit is reached.

Low-power listening protocols (B-MAC, X-MAC, ContikiMAC) let receivers sleep and wake periodically to sample the channel, while senders use long preambles or repeated strobes. They save energy for sparse traffic but add per-packet energy cost at the sender and give no deterministic latency bound.

#### Schedule-Based Access and TSCH

TSCH divides time into fixed-length **timeslots** (about 10 ms in WirelessHART), groups them into a repeating **slotframe**, and assigns **cells** identified by a pair of slot offset and channel offset. A global **Absolute Slot Number (ASN)** counts slots since network start and drives channel hopping:

$$ch = HopSeq\big[(ASN + chOffset) \bmod \lvert HopSeq \rvert\big]$$

Properties:

- **Collision avoidance**: dedicated cells give contention-free delivery, while shared cells handle joins and advertisements.
- **Channel diversity**: retransmissions occur on different frequencies, which mitigates narrowband interference and multipath fading.
- **Blacklisting**: persistently bad channels are removed from the hopping sequence.
- **Synchronization**: nodes correct their clocks from the arrival time of frames and acknowledgments.
- **Joining**: new nodes listen for Enhanced Beacons that carry slotframe, hopping, and time information.

Worst-case latency with one cell per hop depends on cell ordering. For $h$ hops and slotframe length $T_{sf}$, a poor ordering gives roughly $h \cdot T_{sf}$, while cells arranged in path order along the route can pipeline the packet within about one slotframe.

### Routing and Network Layer

| Approach | Description | Use |
| --- | --- | --- |
| Flooding / gossip | Rebroadcast to neighbors (probabilistically for gossip) | Discovery, Bluetooth Mesh-style managed flooding |
| Directed diffusion / data-centric | Interests flood outward and gradients pull data back | Research, query-driven sensing |
| Hierarchical clustering (LEACH) | Rotating cluster heads aggregate and forward | Energy-balancing research designs |
| RPL (RFC 6550) | Distance-vector DODAG toward the root with objective functions | IP-based industrial meshes |
| Graph and source routing | Manager-computed redundant graphs or explicit routes | WirelessHART |

**RPL** builds a destination-oriented DAG rooted at the border router. Control messages are DIO, DAO, and DIS, and Trickle timers (RFC 6206) throttle control traffic. Objective functions (OF0, RFC 6552, and MRHOF, RFC 6719) select parents using hop count or link-quality metrics such as ETX. Modes are *storing* (nodes hold downward routes) and *non-storing* (the root holds source routes). The expected transmission count of a link, with forward and reverse delivery ratios $d_f$ and $d_r$, is:

$$ETX = \frac{1}{d_f \cdot d_r}$$

The LEACH cluster-head election threshold for round $r$ with desired cluster-head fraction $p$ is:

$$T(n) = \frac{p}{1 - p\,(r \bmod 1/p)}$$

for nodes that have not been cluster head in the last $1/p$ rounds.

**6TiSCH** stacks IPv6, 6LoWPAN header compression (RFC 4944 and RFC 6282), RPL, and CoAP (RFC 7252) over TSCH. The 6top sublayer and 6P protocol (RFC 8480) negotiate cells, and the Minimal Scheduling Function (RFC 9033) and minimal configuration provide interoperable defaults. Scheduling can be centralized, distributed, or autonomous.

End-to-end delivery with per-hop link delivery probability $p$, $R$ retries, and $h$ hops, assuming independent attempts (channel diversity makes this more plausible, but correlated fades violate it):

$$PDR_{e2e} = \left(1 - (1-p)^{R+1}\right)^{h}$$

### Time Synchronization

Synchronization underpins TSCH, coordinated sensing, and event timestamping. Clock error comes from crystal tolerance (commonly tens of ppm) and temperature drift.

| Protocol | Idea | Notes |
| --- | --- | --- |
| RBS | Receivers compare reception times of a common broadcast | Removes sender-side nondeterminism, costs extra messages |
| TPSN | Hierarchical two-way exchange with timestamps | Needs level discovery |
| FTSP | Flooded MAC-layer timestamps with linear regression for skew | Microsecond-level accuracy reported on research platforms [Inference: platform-dependent] |
| TSCH time-correction | Offset measured from frame or ACK arrival timing | Keeps nodes aligned within the guard time |

For a receiver that must tolerate relative clock drift up to $2\delta$ between two nodes, each with maximum drift $\delta$, over resynchronization interval $T_{sync}$, the required guard time satisfies:

$$t_{guard} \ge 2\,\delta\,T_{sync}$$

With $\delta = 20$ ppm and $T_{sync} = 30$ s, $t_{guard} \ge 1.2$ ms. This is why slot structures include receive windows on the order of a millisecond or more.

### Energy Management

The first-order radio energy model for transmitting $k$ bits over distance $d$ with path-loss exponent $\gamma$, and for receiving:

$$E_{tx}(k,d) = k\,E_{elec} + k\,\epsilon_{amp}\,d^{\gamma}, \qquad E_{rx}(k) = k\,E_{elec}$$

Average current over a reporting period $T$ with active events $(I_j, t_j)$, sleep current $I_{sleep}$, and background protocol overhead $I_{ovh}$ (synchronization, beacon listening, routing maintenance), and lifetime for capacity $C$ and usable fraction $\eta$:

$$I_{avg} = \frac{1}{T}\left(\sum_j I_j t_j + I_{sleep}\Big(T - \sum_j t_j\Big)\right) + I_{ovh}, \qquad L = \frac{\eta\,C}{I_{avg}}$$

Energy-saving techniques:

- **Duty cycling and slot scheduling**: the radio is on only in assigned cells.
- **Report-by-exception**: send on deadband or threshold crossing, plus a slow heartbeat.
- **In-node processing**: reduce raw data to features before transmission.
- **Energy-aware routing**: avoid draining nodes near the sink, which relay the most traffic (the funneling or hot-spot effect).
- **Energy harvesting**: vibration, thermal, or photovoltaic sources can supplement or replace batteries where available power is sufficient.

Practical caveats: battery capacity depends on temperature and discharge profile, self-discharge reduces usable life, and radio retries on poor links dominate real consumption. Treat calculated lifetime as an upper bound.

### Reliability and Coexistence

- **Spatial diversity**: at least two usable parents per node. Planning guidance commonly recommends several neighbors, but the exact figure varies by vendor.
- **Frequency diversity**: channel hopping and blacklisting.
- **Time diversity**: retransmissions in later slots.
- **Coexistence**: survey the spectrum, assign Wi-Fi channels away from the 802.15.4 channels in use, and limit high-power transmitters near the WSN.
- **Link metrics**: RSSI, LQI, PDR, ETX, and per-channel statistics collected by the network manager drive adaptation.
- **Gateway redundancy**: multiple gateways or a redundant manager avoid a single point of failure. Failover behavior varies by implementation.

Connectivity of randomly deployed nodes: for $n$ nodes uniformly distributed in a unit area, the critical communication radius for asymptotic connectivity (Gupta and Kumar) is:

$$r_c(n) = \sqrt{\frac{\ln n + c(n)}{\pi\,n}}, \qquad c(n)\to\infty$$

Real industrial deployments are engineered rather than random, but the result shows that density must grow logarithmically to preserve connectivity.

### Security

Threats include eavesdropping, frame injection and replay, jamming, selective forwarding, sinkhole and wormhole attacks, Sybil attacks, node capture, and battery-exhaustion attacks.

Controls:

- **Link-layer security**: AES-128 CCM* from IEEE 802.15.4 with frame counters for replay protection.
- **Join and key management**: pre-provisioned join keys with a network or security manager issuing session keys (WirelessHART style), or IP-based approaches such as the 6TiSCH Constrained Join Protocol (RFC 9031) and lightweight end-to-end protocols such as OSCORE (RFC 8613). [Unverified: confirm which mechanisms apply to a given product line.]
- **Device identity and storage**: unique credentials per device, hardware key storage or secure element where affordable, signed firmware images, and secure boot.
- **Segmentation**: treat the gateway as a conduit between the wireless zone and plant networks, in the spirit of IEC 62443 zones and conduits.
- **Anti-jamming**: channel hopping raises the cost of narrowband jamming but does not stop wideband jamming.
- **Monitoring**: detect abnormal join attempts, counter anomalies, and sudden loss of neighbors.

### Data Handling and Industry 4.0 Integration

Link capacity constrains what data can leave the node. A 3-axis accelerometer sampled at $f_s$ with $b$-bit resolution generates:

$$R = f_s \cdot b \cdot a = 10{,}000 \times 16 \times 3 = 480{,}000 \ \text{b/s}$$

where $a$ is the number of axes. That exceeds the 250 kb/s PHY rate before any overhead, so vibration monitoring on 802.15.4 relies on in-node feature extraction (RMS, crest factor, kurtosis, spectral band energies, FFT peaks) and periodic reporting, with raw capture only on demand.

```mermaid
flowchart LR
    S["Sensor nodes"] -->|"802.15.4 TSCH or LPWAN uplink"| R["Routers and relay nodes"]
    R --> GW["Gateway and border router"]
    NM["Network manager"] <-->|"schedule, keys, health"| GW
    GW -->|"CoAP, MQTT, OPC UA PubSub"| EDGE["Edge platform"]
    EDGE --> DT["Digital twin and analytics"]
    EDGE --> SCADA["SCADA, DCS, MES"]
    DT -->|"maintenance triggers"| SCADA
```

Integration patterns:

- **Protocol mapping**: the gateway converts native device data to OPC UA information models, MQTT topics (often with a payload convention such as Sparkplug B), or Modbus registers.
- **Timestamping**: carry sensor-time or gateway-time stamps with each sample, since multi-hop latency makes arrival time unreliable.
- **Asset context**: attach device identity, location, and engineering units so analytics and the digital twin can use the data.
- **Predictive maintenance**: trend features such as vibration bands and bearing temperature, then feed anomaly models at the edge or in the cloud.

### Deployment and Operation

1. **Requirements**: list measurement types, update rates, latency and reliability targets, hazardous-area classes, and battery-life goals.
2. **Site survey**: measure the 2.4 GHz and sub-GHz spectrum, identify metal obstructions and moving machinery.
3. **Placement**: put the gateway centrally with line of sight to routers, position antennas away from metal, and ensure each node has multiple viable neighbors.
4. **Commissioning**: provision keys and identity, join nodes, and verify path redundancy.
5. **Validation**: check PDR, latency, and per-channel statistics under production load, including with machinery running.
6. **Operation**: monitor battery voltage, link health, and join events. Schedule over-the-air updates with signed images and rollback.
7. **Change management**: re-survey after layout changes such as new equipment or storage racks.

### Simulation and Tooling

- **Simulators**: Cooja with Contiki-NG, ns-3, OMNeT++ (with INET and similar frameworks).
- **Testbeds**: FIT IoT-LAB and FlockLab provide real hardware for protocol evaluation.
- **Hardware platforms**: SoCs from Nordic (nRF52 family), Texas Instruments (CC26xx family), and Silicon Labs (EFR32 family), plus research boards such as OpenMote.
- **Analysis**: 802.15.4 sniffers with Wireshark dissectors for frame, schedule, and security inspection.

A minimal Contiki-NG build selecting TSCH and RPL (macro and variable names vary by release):

```make
CONTIKI = ../..
MAKE_MAC = MAKE_MAC_TSCH
MAKE_ROUTING = MAKE_ROUTING_RPL_CLASSIC
include $(CONTIKI)/Makefile.include
```

### Practical Example

**Example**

The script combines a log-distance link budget (fade margin against a $-95$ dBm sensitivity assumption), the idealized AWGN BER and PER model for the 802.15.4 2.4 GHz PHY, a lifetime estimate, a TSCH channel-hopping trace, and an end-to-end PDR comparison. The 16-entry hopping sequence is illustrative.

```python
import math
from math import comb

F_HZ = 2.4e9


def fspl_db(d_m, f_hz):
    return 20 * math.log10(d_m) + 20 * math.log10(f_hz) - 147.55


def path_loss_db(d_m, f_hz, n, d0=1.0):
    return fspl_db(d0, f_hz) + 10 * n * math.log10(d_m / d0)


def max_range_m(ptx_dbm, sens_dbm, margin_db, f_hz, n, d0=1.0):
    pl_max = ptx_dbm - (sens_dbm + margin_db)
    return d0 * 10 ** ((pl_max - fspl_db(d0, f_hz)) / (10 * n))


def ber_oqpsk_154(sinr_lin):
    s = sum((-1) ** k * comb(16, k) * math.exp(20 * sinr_lin * (1 / k - 1)) for k in range(2, 17))
    return max((8 / 15) * (1 / 16) * s, 0.0)


def per(ber, nbytes):
    return 1 - (1 - ber) ** (8 * nbytes)


def link_table(ptx_dbm=0.0, sens_dbm=-95.0, n=3.0):
    print(f"{'d (m)':>6} {'PL (dB)':>8} {'Prx (dBm)':>10} {'fade margin (dB)':>17}")
    for d in (10, 20, 30, 40, 50):
        pl = path_loss_db(d, F_HZ, n)
        prx = ptx_dbm - pl
        print(f"{d:>6} {pl:>8.2f} {prx:>10.2f} {prx - sens_dbm:>17.2f}")
    print(f"range at 10 dB fade margin = {max_range_m(ptx_dbm, sens_dbm, 10.0, F_HZ, n):.1f} m")


def per_table(frame_bytes=50):
    print(f"{'SINR (dB)':>10} {'BER':>10} {'PER (50 B)':>11}")
    for snr in (-3, -2, -1, 0, 1, 2):
        ber = ber_oqpsk_154(10 ** (snr / 10))
        print(f"{snr:>10} {ber:>10.2e} {per(ber, frame_bytes):>11.2e}")


def lifetime(cap_mah, usable, i_sleep_ua, i_overhead_ua, events, period_s):
    active_mc = sum(i * d / 1000 for i, d in events)
    sleep_s = period_s - sum(d for _, d in events) / 1000
    sleep_mc = (i_sleep_ua / 1000) * sleep_s
    i_avg_ma = (active_mc + sleep_mc) / period_s + i_overhead_ua / 1000
    days = cap_mah * usable / i_avg_ma / 24
    return i_avg_ma, days


def hop_table(seq, slotframe_len, timeslot, offset, count):
    for k in range(count):
        asn = timeslot + k * slotframe_len
        print(f"ASN={asn:>3}  channel={seq[(asn + offset) % len(seq)]}")


def e2e_pdr(p_link, hops, retries):
    return (1 - (1 - p_link) ** (retries + 1)) ** hops


if __name__ == "__main__":
    link_table()
    print()
    per_table()
    print()
    events = [(2.0, 20), (8.0, 5), (6.0, 5)]  # sense, transmit, receive ACK (mA, ms)
    i_avg, days = lifetime(2400, 0.7, 2.0, 15.0, events, 10)
    print(f"avg current = {i_avg * 1000:.2f} uA, lifetime = {days:.0f} days ({days / 365:.1f} years)")
    print()
    seq = [16, 17, 23, 18, 26, 15, 25, 22, 19, 11, 12, 13, 24, 14, 20, 21]
    hop_table(seq, slotframe_len=5, timeslot=1, offset=0, count=6)
    print()
    print(f"e2e PDR, 4 hops, p=0.9: no retries = {e2e_pdr(0.9, 4, 0):.4f}, 3 retries = {e2e_pdr(0.9, 4, 3):.4f}")
```

**Output**

```text
 d (m)  PL (dB)  Prx (dBm)  fade margin (dB)
    10    70.05     -70.05             24.95
    20    79.09     -79.09             15.91
    30    84.37     -84.37             10.63
    40    88.12     -88.12              6.88
    50    91.02     -91.02              3.98
range at 10 dB fade margin = 31.5 m

 SINR (dB)        BER  PER (50 B)
        -3   1.64e-02    9.99e-01
        -2   5.20e-03    8.76e-01
        -1   1.15e-03    3.69e-01
         0   1.62e-04    6.26e-02
         1   1.29e-05    5.15e-03
         2   5.13e-07    2.05e-04

avg current = 27.99 uA, lifetime = 2501 days (6.9 years)

ASN=  1  channel=17
ASN=  6  channel=25
ASN= 11  channel=13
ASN= 16  channel=16
ASN= 21  channel=15
ASN= 26  channel=12

e2e PDR, 4 hops, p=0.9: no retries = 0.6561, with 3 retries = 0.9996
```

Interpretation:

- With $n = 3$ and 0 dBm transmit power, the usable range for a 10 dB fade margin is about 31 m. Reflection, interference, and body or machinery shadowing in real plants can reduce this, which is why planning uses margin and not the nominal sensitivity.
- The PER table is an idealized AWGN waterfall. Real links suffer from interference, multipath, and receiver implementation loss, so measured PER curves shift to higher SINR. [Inference: the offset depends on the radio and environment.]
- The lifetime is dominated by background overhead and sleep current, not by the sensing and transmit events. The 6.9-year result is an upper bound that ignores temperature derating and retries.
- A single cell hops across channels $17, 25, 13, 16, 15, 12$ in successive slotframes, which is how TSCH spreads each link across the band.
- Four-hop delivery at 90% per-hop link success is about 66% without retries, but retries across hops on different channels raise it above 99.9% under the independence assumption.

### Design Pitfalls

- **Ignoring retries in energy budgets**: poor links multiply transmit energy and can shorten life severalfold.
- **Single-parent topologies**: one failed relay isolates its whole subtree.
- **Underestimating synchronization overhead**: frequent resynchronization or beacon listening can dominate average current.
- **Overloading the funnel**: nodes next to the gateway carry aggregated traffic and drain first. Plan relay power or multiple gateways.
- **Sending raw high-rate data**: link capacity and battery cannot support continuous waveform streaming.
- **Static channel plans**: interference changes over time, so use blacklisting and monitoring.
- **Weak onboarding**: shared default keys across devices undermine link-layer security.
- **Assuming wired-like determinism**: wireless links remain probabilistic. Specify reliability targets and verify them in the production RF environment.

**Key Points**

- A WSN comprises battery-powered sensing nodes, optional routers, a gateway, and often a network manager that centralizes routing, scheduling, and keys.
- Industrial WSNs rely on IEEE 802.15.4 with TSCH for bounded latency and reliability through slot scheduling and channel hopping, as in WirelessHART and 6TiSCH.
- Link planning uses log-distance path loss, a fade margin of at least 10 dB, and multiple neighbors per node.
- Energy life is set by the duty cycle, protocol overhead, retries, and sleep current, so in-node data reduction is essential.
- Routing ranges from manager-computed graphs (WirelessHART) to distributed RPL with ETX-based parent selection.
- Security combines link-layer AES-CCM*, managed join and key distribution, secure firmware, and network segmentation.
- Integration with Industry 4.0 systems happens at the gateway through OPC UA, MQTT, or CoAP, with timestamps and asset context.

**Conclusion**

Wireless sensor networks extend plant instrumentation to places where cabling is costly or infeasible. Their value depends on matching the technology to the requirement: scheduled, channel-hopping mesh for reliable process monitoring, LPWAN for sparse wide-area data, and in-node processing to fit within link and energy limits. Reliability and lifetime come from engineering margin, redundancy, and monitoring, not from nominal datasheet figures.

**Related Topics**

- IEEE 802.15.4 TSCH and 6TiSCH scheduling functions (6top, MSF, autonomous scheduling)
- WirelessHART and ISA100.11a network management and security architecture
- RPL objective functions, trickle timers, and routing metrics
- LPWAN technologies: LoRaWAN classes, NB-IoT, and LTE-M
- IO-Link Wireless and factory-floor wireless sensing
- Energy harvesting and ultra-low-power design
- Wireless time synchronization (FTSP, TPSN, RBS) and clock disciplining
- Localization and real-time location systems
- 5G for industrial IoT (mMTC, RedCap, URLLC) and its relationship to WSNs
- IEC 62443 security for wireless industrial components
- Edge analytics and TinyML for condition monitoring
- Wireless coexistence and spectrum management in industrial plants