## Networking and communication infrastructure


### Overview

**Networking and communication infrastructure** is everything that moves data between the components of an Autonomous Mobile Robot (AMR) and between the AMR and the rest of the site. It covers onboard buses and Ethernet, the wireless access layer (Wi-Fi or cellular), the wired site backbone, middleware and application protocols, and the security, timing, and monitoring services around them.

AMR networks differ from office networks in four ways:

- The clients **move continuously** through a radio environment full of metal racks, forklifts, and people.
- The traffic is **mixed**: small periodic control messages, large sensor streams, and occasional bulk transfers share one wireless channel.
- Some functions tolerate a few hundred milliseconds of delay, while others must not depend on the network at all.
- A link outage is a **normal operating condition** that the robot must handle, not an exceptional fault.

**Key Points**

- Separate **safety-critical and real-time control** (onboard, hardwired) from **soft real-time coordination** (wireless, best-effort) and from **bulk and analytics traffic** (deferrable).
- The wireless hop is the least predictable segment. Design for coverage, capacity, and roaming, not only nominal throughput.
- Keep high-rate middleware traffic **on the robot**. Bridge only the topics that other systems need.
- Multicast discovery, reliable retransmission of stale data, and unbounded buffering are the most common causes of wireless AMR network trouble.
- Treat connectivity as a state (online, degraded, offline) with defined robot behavior in each state.
- Secure every layer: authenticated radio access, segmented VLANs, mutual TLS or VPN for remote links, and authorization on message topics.
- Measure continuously: signal strength, roam events, round-trip time, jitter, loss, and per-stream bandwidth.

### Network Layers and Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-label="AMR communication topology (svg_diagram)">
<title>AMR Communication Topology (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">AMR Communication Topology (svg_diagram)</text>
<rect x="20" y="50" width="210" height="340" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="125" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Robot (onboard LAN)</text>
<rect x="40" y="88" width="170" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="106" text-anchor="middle" font-size="12" fill="currentColor">MCU and drives</text>
<text x="125" y="122" text-anchor="middle" font-size="10" fill="currentColor">CAN, EtherCAT, UART</text>
<rect x="40" y="148" width="170" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="166" text-anchor="middle" font-size="12" fill="currentColor">Sensors</text>
<text x="125" y="182" text-anchor="middle" font-size="10" fill="currentColor">LiDAR, cameras: Ethernet, USB</text>
<rect x="40" y="208" width="170" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="226" text-anchor="middle" font-size="12" fill="currentColor">Onboard computer</text>
<text x="125" y="242" text-anchor="middle" font-size="10" fill="currentColor">ROS 2, DDS, local autonomy</text>
<rect x="40" y="268" width="170" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="286" text-anchor="middle" font-size="12" fill="currentColor">Robot radio</text>
<text x="125" y="302" text-anchor="middle" font-size="10" fill="currentColor">Wi-Fi client or 5G modem</text>
<rect x="40" y="328" width="170" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="125" y="346" text-anchor="middle" font-size="12" fill="currentColor">Safety chain</text>
<text x="125" y="362" text-anchor="middle" font-size="10" fill="currentColor">hardwired, network-independent</text>
<rect x="270" y="50" width="170" height="340" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="355" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Wireless access</text>
<rect x="285" y="100" width="140" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="355" y="126" text-anchor="middle" font-size="12" fill="currentColor">Wi-Fi access points</text>
<text x="355" y="144" text-anchor="middle" font-size="10" fill="currentColor">802.11ac/ax, roaming</text>
<rect x="285" y="200" width="140" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="355" y="226" text-anchor="middle" font-size="12" fill="currentColor">5G radio and core</text>
<text x="355" y="244" text-anchor="middle" font-size="10" fill="currentColor">private network option</text>
<rect x="285" y="300" width="140" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="355" y="326" text-anchor="middle" font-size="12" fill="currentColor">WLAN controller</text>
<text x="355" y="344" text-anchor="middle" font-size="10" fill="currentColor">channels, roaming, QoS</text>
<rect x="480" y="50" width="210" height="340" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="585" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Site network</text>
<rect x="495" y="90" width="180" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="585" y="112" text-anchor="middle" font-size="12" fill="currentColor">Core switch, VLANs</text>
<text x="585" y="128" text-anchor="middle" font-size="10" fill="currentColor">QoS, IGMP snooping</text>
<rect x="495" y="155" width="180" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="585" y="177" text-anchor="middle" font-size="12" fill="currentColor">Fleet manager</text>
<text x="585" y="193" text-anchor="middle" font-size="10" fill="currentColor">orders, traffic control</text>
<rect x="495" y="220" width="180" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="585" y="242" text-anchor="middle" font-size="12" fill="currentColor">Edge server</text>
<text x="585" y="258" text-anchor="middle" font-size="10" fill="currentColor">maps, logging, cache</text>
<rect x="495" y="285" width="180" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="585" y="307" text-anchor="middle" font-size="12" fill="currentColor">Firewall and VPN gateway</text>
<text x="585" y="323" text-anchor="middle" font-size="10" fill="currentColor">segmentation, TLS</text>
<rect x="730" y="50" width="150" height="340" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="805" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Remote</text>
<rect x="745" y="100" width="120" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="805" y="122" text-anchor="middle" font-size="12" fill="currentColor">Cloud services</text>
<text x="805" y="138" text-anchor="middle" font-size="10" fill="currentColor">analytics, storage</text>
<rect x="745" y="200" width="120" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="805" y="222" text-anchor="middle" font-size="12" fill="currentColor">Operator</text>
<text x="805" y="238" text-anchor="middle" font-size="10" fill="currentColor">remote assistance</text>
<rect x="745" y="300" width="120" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="805" y="322" text-anchor="middle" font-size="12" fill="currentColor">OTA service</text>
<text x="805" y="338" text-anchor="middle" font-size="10" fill="currentColor">signed updates</text>
<line x1="232" y1="290" x2="268" y2="290" stroke="currentColor" stroke-width="2" marker-start="url(#arrnet)" marker-end="url(#arrnet)" />
<line x1="442" y1="290" x2="478" y2="290" stroke="currentColor" stroke-width="2" marker-start="url(#arrnet)" marker-end="url(#arrnet)" />
<line x1="692" y1="310" x2="728" y2="310" stroke="currentColor" stroke-width="2" marker-start="url(#arrnet)" marker-end="url(#arrnet)" />
<text x="450" y="425" text-anchor="middle" font-size="12" fill="currentColor">Dashed region: the wireless hop is the least predictable segment</text>
</svg>

| Segment | Typical medium | Latency character | Consequence of failure |
| --- | --- | --- | --- |
| Actuator and drive bus | CAN, EtherCAT, RS-485 | Microseconds to low milliseconds, deterministic | Loss of motion control, so the drive must fail safe |
| Sensor network | Gigabit Ethernet, USB 3 | Sub-millisecond transport, sensor-rate limited | Loss of perception, so slow or stop |
| Onboard middleware | Shared memory or loopback, DDS | Microseconds to milliseconds | Loss of autonomy |
| Wireless access | Wi-Fi, private 5G | Milliseconds with spikes | Loss of fleet coordination, and autonomy must continue |
| Site backbone | Switched Ethernet | Sub-millisecond | Loss of all robots at once, so it needs redundancy |
| Wide-area link | Internet, VPN | Tens to hundreds of milliseconds | Loss of remote services, and the site must run without it |

The main design consequence is a **hierarchy of dependence**. Each layer must continue to operate safely when the layer above it disappears.

### Traffic Classes and Requirements

| Class | Examples | Latency tolerance | Loss tolerance | Preferred delivery |
| --- | --- | --- | --- | --- |
| Safety | E-stop, protective fields | Hard real-time | None | Hardwired, never wireless |
| Real-time control | Velocity commands, teleoperation | Tens to low hundreds of ms | Latest value wins | Best-effort UDP, priority marked |
| State and coordination | Pose, order status, traffic reservations | Hundreds of ms to seconds | Low | Reliable, small messages |
| Perception streams | Camera video, LiDAR, costmaps | Depends on use (remote viewing) | High | Best-effort, compressed, throttled |
| Telemetry and logs | Diagnostics, battery, events | Seconds to minutes | Moderate | Batched, buffered |
| Bulk | Maps, OTA updates, log upload | Minutes to hours | None, must complete | Resumable, background priority |

```mermaid
flowchart TD
    A["Data stream"] --> B{"Safety-critical?"}
    B -->|"yes"| C["Keep onboard on a hardwired safety chain"]
    B -->|"no"| D{"Needs under 100 ms end to end?"}
    D -->|"yes"| E["Best-effort UDP transport with DSCP priority marking"]
    D -->|"no"| F{"Must survive disconnects?"}
    F -->|"yes"| G["MQTT QoS 1 with persistent session or a store-and-forward queue"]
    F -->|"no"| H["Lossy telemetry: QoS 0, throttled rate"]
```

### Onboard Networks

#### Sensor Ethernet

Many 3D LiDARs, GigE cameras, and radar units connect over Ethernet using UDP streams. A dedicated **sensor subnet** that is not routed to the wireless side keeps high-rate sensor traffic away from the radio and the site network.

- Use a small managed or unmanaged gigabit switch. Power over Ethernet (PoE) standards deliver roughly 15 W (802.3af), 30 W (802.3at), and 60 to 90 W (802.3bt) at the power source, so check the sensor's power class and cable losses.
- Use industrial connectors (for example, M12 with locking) and strain relief. Vibration causes intermittent Ethernet faults that look like software problems.
- Assign **static addresses** to sensors and the host interface, and give the sensor interface no default gateway.
- Consider a separate physical interface per high-bandwidth sensor group so one device cannot starve another.

```yaml
# /etc/netplan/50-amr.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp3s0:                     # sensor subnet, no gateway, never routed
      optional: true
      dhcp4: false
      addresses: [192.168.1.10/24]
  wifis:
    wlan0:                      # the only interface with a default route
      dhcp4: true
      access-points:
        "AMR-Ops":
          auth:
            key-management: eap
            method: tls
            identity: "amr01"
            ca-certificate: /etc/amr/certs/ca.pem
            client-certificate: /etc/amr/certs/robot.pem
            client-key: /etc/amr/certs/robot.key
```

The set of `key-management` values (for example, WPA3-Enterprise variants) depends on the installed netplan and wpa_supplicant versions. Ethernet is marked `optional` so that boot does not wait for a link that may be absent.

#### Kernel Buffer Tuning for Large UDP Messages

Point clouds and images fragment into many UDP packets. If the receive buffer is too small or fragment reassembly times out, whole messages are dropped even though the link is healthy.

```plaintext
# /etc/sysctl.d/10-amr-net.conf
net.core.rmem_max=26214400
net.core.rmem_default=26214400
net.ipv4.ipfrag_time=3
net.ipv4.ipfrag_high_thresh=134217728
```

```bash
sudo sysctl --system
```

These values follow commonly published DDS tuning guidance. Appropriate values depend on message sizes and available memory.

#### Fieldbuses

**CAN** is a two-wire multi-node bus with priority-based arbitration, commonly terminated with 120 ohm resistors at both ends. **EtherCAT** is a real-time Ethernet fieldbus in which a master sends frames that pass through every slave, giving cycle times often between a few hundred microseconds and a few milliseconds. Drives and battery management systems on AMRs commonly use one of these. Their timing guarantees stay on the robot and do not extend over the wireless link.

#### Time Synchronization

Sensor fusion and distributed logging assume that timestamps from different devices refer to a common timeline. **Precision Time Protocol (PTP, IEEE 1588)** synchronizes clocks over Ethernet, and hardware timestamping in the network interface can reach sub-microsecond accuracy where supported. Software-only synchronization such as chrony over NTP typically reaches sub-millisecond accuracy on a quiet LAN [Inference: depends on network load and hardware]. Verify hardware timestamping support with `ethtool -T <iface>` before relying on it.

**Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 standards adding time synchronization (802.1AS), scheduled traffic (802.1Qbv), and frame preemption (802.1Qbu) to Ethernet. It is used in some industrial and automotive systems. Standard AMR deployments rarely need it, but it is relevant for deterministic onboard networks.

### Wireless Access

#### Technology Comparison

| Technology | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- |
| Wi-Fi 5 / 6 / 6E (802.11ac/ax) | Low cost, mature tools, high throughput, unlicensed | Contention, roaming quality varies, interference | Indoor warehouses and factories |
| Wi-Fi 7 (802.11be) | Multi-link operation, wider channels | Newer client and infrastructure support | New builds evaluating future capacity |
| Private LTE / 5G | Scheduled access, predictable latency, seamless mobility | Cost, spectrum and regulation, specialist skills | Large sites, outdoor, high mobility |
| Public 4G / 5G | Wide coverage, no infrastructure | Variable latency and bandwidth, carrier dependence | Outdoor delivery, remote sites |
| Mesh radio | No infrastructure, ad hoc | Lower throughput, multi-hop delay | Field and disaster response |
| Wired docking connection | Reliable, high bandwidth | Only while docked | Bulk transfer at charge stations |

Available spectrum, power limits, and licensing vary by country, so check local regulations.

#### Wi-Fi Design for Mobile Clients

- **Bands:** 2.4 GHz has long range but only three non-overlapping 20 MHz channels in many regions and heavy interference. 5 GHz has more channels and is the usual choice for AMRs. 6 GHz (Wi-Fi 6E and later) is cleaner where allowed.
- **Channel width:** narrower channels (20 or 40 MHz) allow more distinct channels and less co-channel interference in dense deployments. Wider channels raise peak rate but reduce reuse.
- **DFS channels:** some 5 GHz channels require radar detection. When radar is detected the AP must vacate the channel, which causes a brief outage. Sites with strict availability needs often avoid DFS channels or plan for them explicitly.
- **Data rates:** disabling the lowest basic data rates reduces airtime waste from management frames and encourages clients to roam earlier.
- **Multicast:** on many APs, multicast frames are sent at a low basic rate to reach all clients, which consumes disproportionate airtime. Convert multicast to unicast where the AP supports it, and avoid multicast-heavy protocols.
- **Antennas:** external, well-placed antennas on the robot matter more than access point count. A radio buried inside a metal chassis performs poorly.

#### Roaming

A robot moving through a site must hand over between access points. Three IEEE amendments help:

| Amendment | Function |
| --- | --- |
| 802.11k | The AP gives the client a list of neighboring APs, so scanning is faster |
| 802.11v | The network can suggest that a client move to a better AP |
| 802.11r | Fast BSS Transition allows key setup to happen before or during the handover, avoiding a full 802.1X exchange |

Without 802.11r and related caching, a WPA-Enterprise handover can take from hundreds of milliseconds to seconds, while fast transition commonly brings it to tens of milliseconds [Inference: depends on infrastructure and client]. Both the infrastructure and the robot's Wi-Fi client must support the features. The **sticky client** problem, where a client stays on a distant AP despite a stronger one nearby, is common and is reduced by minimum-RSSI thresholds, controller-driven steering, and lower-rate cutoffs.

Design robot behavior around roaming: a handover is a short outage, so control commands must have timeouts and the robot must not depend on every packet arriving.

#### Link Budget

For free-space propagation with distance $d$ in kilometers and frequency $f$ in MHz, the path loss is:

$$FSPL(\text{dB}) = 20\log_{10}(d) + 20\log_{10}(f) + 32.44$$

The received power follows from the link budget:

$$P_{rx} = P_{tx} + G_{tx} + G_{rx} - L_{path} - L_{other}$$

Indoor environments have higher loss than free space. The log-distance model captures this with a path-loss exponent $n$ and a shadowing term $X_\sigma$:

$$PL(d) = PL(d_0) + 10\,n\log_{10}\!\left(\frac{d}{d_0}\right) + X_\sigma$$

Here $n=2$ corresponds to free space, and values of roughly 3 to 4 are often used for obstructed indoor spaces [Inference: site-specific, measure to confirm].

**Example**

For a 5180 MHz channel at $d = 30$ m $= 0.03$ km, $FSPL = -30.46 + 74.29 + 32.44 = 76.27$ dB. With $P_{tx} = 20$ dBm, $G_{tx} = 4$ dBi, and $G_{rx} = 3$ dBi:

$$P_{rx} = 20 + 4 + 3 - 76.27 = -49.27\ \text{dBm (free space)}$$

Adding 25 dB of obstruction loss from racks and stock gives about $-74.3$ dBm, which is weak for real-time traffic. A commonly cited design target for real-time client traffic is a signal of about $-67$ dBm or better with a signal-to-noise ratio of at least 25 dB across the whole route [Inference: guideline, validate with the actual radio and application].

#### Airtime Capacity

Wi-Fi capacity is limited by **airtime**, not by the headline data rate. A client that sends $R_i$ of traffic at physical rate $P_i$ with MAC efficiency $e$ uses the airtime fraction $R_i/(e\,P_i)$, and the total must stay below a design ceiling $A_{max}$:

$$A = \sum_{i=1}^{N}\frac{R_i}{e\,P_i} \le A_{max}$$

**Example**

Twenty robots each send 7 Mbps of uplink. Ten sit near an AP at 400 Mbps physical rate and ten sit at the cell edge at 100 Mbps. With $e = 0.6$:

$$A = 10\cdot\frac{7}{0.6\cdot 400} + 10\cdot\frac{7}{0.6\cdot 100} = 0.292 + 1.167 = 1.458$$

That is more than 100% of the airtime, so the design is infeasible even though 140 Mbps looks small next to a 400 Mbps rate. The slow clients dominate. Reducing each robot to 2 Mbps gives $A = 0.083 + 0.333 = 0.417$. Practitioners often keep planned airtime well below saturation, for example under about 50%, to leave room for retries, roaming, and bursts [Inference: not a universal threshold].

**Conclusion of the example:** limit per-robot bandwidth, improve signal at the cell edge, and add access points to raise physical rates.

#### Private 5G Notes

- Cellular networks use scheduled access, so latency and jitter are typically lower and more predictable than contention-based Wi-Fi under load. Realized latency depends on configuration and radio conditions.
- The default time-division pattern in many networks favors downlink. AMR telemetry is uplink-heavy, so the uplink share must be configured for the expected traffic.
- Mobility between cells is handled by the network rather than by the client, which avoids the sticky-client class of problems.
- QoS flows and network slicing can reserve capacity for control traffic where the operator and core support them.

### Site Backbone and Segmentation

The wired backbone must not become a hidden bottleneck or a single point of failure. Use redundant uplinks between switches (for example, rapid spanning tree or link aggregation), enough uplink capacity for all access points, and separate power and switching for critical infrastructure.

#### VLAN and Addressing Plan

**Example** (illustrative addressing):

| VLAN | Purpose | Subnet | Notes |
| --- | --- | --- | --- |
| 10 | Robot control and fleet traffic | 10.30.0.0/24 | AMR radios, fleet manager, edge server |
| 20 | Robot management | 10.31.0.0/24 | SSH, OTA, diagnostics from the operations team |
| 30 | Infrastructure | 10.32.0.0/24 | Access points, controllers, switches |
| 40 | Enterprise systems | 10.40.0.0/24 | WMS, MES, ERP integration |
| 50 | Guest and visitor | 10.50.0.0/24 | Isolated from all of the above |
| Robot-internal | Sensor subnet | 192.168.1.0/24 | Reused per robot, never routed |

Reusing the same internal sensor subnet on every robot is safe only because it is never routed.

#### QoS and Priority Marking

Wi-Fi Multimedia (WMM) defines four access categories: voice, video, best effort, and background. The access point maps IP **Differentiated Services Code Point (DSCP)** markings to these categories. RFC 8325 recommends mapping the expedited forwarding class (DSCP 46) to the voice category, though vendor mappings differ, so verify on the actual controller.

```bash
sudo nft add table inet amr
sudo nft add chain inet amr mangle '{ type route hook output priority mangle; policy accept; }'
sudo nft add rule inet amr mangle udp dport 9000 ip dscp set ef     # teleoperation commands
sudo nft add rule inet amr mangle tcp dport 8883 ip dscp set cs1    # bulk-ish MQTT/TLS if desired
```

Marking only helps if the wired and wireless infrastructure honor it end to end. Reserve the high-priority class for small, latency-critical messages, since marking large streams the same way defeats the purpose.

### Middleware and Application Protocols

#### ROS 2 and DDS

**ROS 2** is a widely used robotics framework. Its nodes exchange data over **DDS (Data Distribution Service)**, a publish-subscribe standard with automatic peer discovery and configurable **Quality of Service (QoS)** policies. By default, DDS discovery uses UDP multicast on the local network, and every participant announces itself and its topics to every other participant.

That default is convenient on a wired LAN and problematic over Wi-Fi:

- Multicast consumes airtime at low rates.
- Discovery traffic grows roughly with the square of the number of participants.
- Robots on the same network can see and interfere with each other's topics.
- Reliable QoS retransmits over a lossy link and can stall behind old samples.

**Mitigations**, in the order they are usually applied:

1. **Keep DDS on the robot.** Restrict discovery to the local host or to the robot's internal network, and bridge selected topics outward.
2. **Isolate robots** with a unique `ROS_DOMAIN_ID` per robot (or namespaces) when DDS must share a network.
3. **Replace multicast discovery** with unicast peers or a discovery server.
4. **Use a WAN-friendly transport** such as Zenoh or a purpose-built bridge for anything crossing the wireless link.

On recent ROS 2 distributions, environment variables such as `ROS_AUTOMATIC_DISCOVERY_RANGE` (for example, `LOCALHOST`, `SUBNET`, or `OFF`) and `ROS_STATIC_PEERS` (a semicolon-separated list of peer addresses) control discovery. Older distributions used `ROS_LOCALHOST_ONLY`. Confirm the variables for the installed distribution.

Unicast-only discovery with Eclipse Cyclone DDS:

```xml
<!-- /etc/amr/cyclonedds.xml -->
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="wlan0" multicast="false"/>
      </Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <MaxAutoParticipantIndex>50</MaxAutoParticipantIndex>
      <Peers>
        <Peer address="10.30.0.5"/>
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
```

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/amr/cyclonedds.xml
```

Element names and defaults differ between Cyclone DDS versions, so check the configuration reference for the installed release.

Fast DDS offers a **Discovery Server**, in which participants talk to a central server instead of flooding multicast:

```bash
# On the server host
fastdds discovery -i 0 -l 10.30.0.5 -p 11811
# On each client
export ROS_DISCOVERY_SERVER="10.30.0.5:11811"
```

The server is a single point of failure unless several servers are configured redundantly.

#### QoS Selection

| Data | Reliability | Durability | History | Rationale |
| --- | --- | --- | --- | --- |
| Sensor streams (scan, image) | Best effort | Volatile | Keep last, small depth | Old samples are worthless, retransmission adds delay |
| Velocity commands | Best effort | Volatile | Keep last 1 | The next command supersedes the last |
| State that late joiners need (map, config) | Reliable | Transient local | Keep last 1 | New subscribers receive the latest value |
| Events and mode changes | Reliable | Volatile or transient local | Keep last, moderate depth | Must not be lost |
| Diagnostics | Reliable or best effort | Volatile | Keep last | Depends on how critical the data is |

```python
from rclpy.duration import Duration
from rclpy.qos import (DurabilityPolicy, HistoryPolicy, LivelinessPolicy,
                       QoSProfile, ReliabilityPolicy, qos_profile_sensor_data)

SENSOR_QOS = qos_profile_sensor_data          # best effort, volatile, keep last 5

COMMAND_QOS = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=1,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    deadline=Duration(seconds=0, nanoseconds=200_000_000),
    liveliness=LivelinessPolicy.AUTOMATIC,
    liveliness_lease_duration=Duration(seconds=1))

STATE_QOS = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL)
```

A publisher and subscriber connect only when their QoS profiles are compatible, for example a reliable subscriber will not receive from a best-effort publisher. Support for deadline and liveliness policies depends on the RMW (middleware implementation), so test the ones you rely on.

#### Zenoh

**Zenoh** is a publish-subscribe and query protocol designed to work across constrained, lossy, and wide-area links. It uses a client-router topology with unicast connections, so it avoids multicast discovery entirely. Two common ways to use it with ROS 2 are the `rmw_zenoh` middleware, which replaces DDS inside ROS 2, and `zenoh-bridge-ros2dds`, which leaves DDS on the robot and bridges selected topics.

```json5
// Illustrative bridge configuration, key names vary by version
{
  mode: "client",
  connect: { endpoints: ["tcp/10.30.0.5:7447"] },
  plugins: {
    ros2dds: {
      namespace: "/amr01",
      allow: {
        publishers: ["/tf", "/amr01/telemetry/.*"],
        subscribers: ["/cmd_vel_remote"],
      },
    },
  },
}
```

The value of an allow list is that only named topics cross the wireless link. Everything else stays local, which protects both bandwidth and security.

#### Integration Patterns

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Flat DDS across Wi-Fi | All robots and servers share one DDS network | No glue code | Multicast load, no isolation, poor scaling |
| Per-robot DDS plus bridge | DDS stays on the robot, a bridge exports selected topics | Isolation, bandwidth control, outage tolerance | Bridge configuration and maintenance |
| Standard fleet interface | Vendor-neutral interface such as VDA 5050 or Open-RMF adapters | Multi-vendor interoperability | Limited to the defined message set |
| Cloud telemetry | Upstream MQTT, HTTPS, or gRPC | Scalable analytics and dashboards | Needs offline buffering and authentication |

#### MQTT and VDA 5050

**MQTT** is a lightweight publish-subscribe protocol over TCP that uses a central broker. Its **Last Will and Testament (LWT)** feature lets the broker publish a message on behalf of a client that disappears without a clean disconnect, which makes presence detection simple. Its three quality-of-service levels are 0 (at most once), 1 (at least once), and 2 (exactly once).

**VDA 5050** is a standard interface between fleet control and driverless transport vehicles that uses JSON messages over MQTT. Its topics follow the pattern `interfaceName/majorVersion/manufacturer/serialNumber/topic`:

| Topic | Direction | Content |
| --- | --- | --- |
| `order` | Fleet to robot | Nodes and edges to traverse, with actions |
| `instantActions` | Fleet to robot | Immediate commands such as pause or cancel |
| `state` | Robot to fleet | Position, order progress, battery, errors |
| `visualization` | Robot to fleet | High-rate position for displays |
| `connection` | Robot to broker | Online and offline status, using the last will |
| `factsheet` | Robot to fleet | Static robot capabilities |

Check the current specification version for message formats and publication rules. Its order identifiers make commands **idempotent**, meaning a repeated delivery of the same order does not cause a repeated action, which is essential when QoS 1 can redeliver.

```python
import json
import time

import paho.mqtt.client as mqtt

ROBOT_ID = "amr01"
BASE = f"fleet/{ROBOT_ID}"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=ROBOT_ID)
client.tls_set(ca_certs="/etc/amr/certs/ca.pem",
               certfile="/etc/amr/certs/robot.pem",
               keyfile="/etc/amr/certs/robot.key")
client.will_set(f"{BASE}/status", json.dumps({"online": False}),
                qos=1, retain=True)
client.reconnect_delay_set(min_delay=1, max_delay=30)   # exponential backoff


def on_connect(c, userdata, flags, reason_code, properties):
    if not reason_code.is_failure:
        c.publish(f"{BASE}/status", json.dumps({"online": True}),
                  qos=1, retain=True)
        c.subscribe(f"{BASE}/orders", qos=1)


def on_message(c, userdata, msg):
    order = json.loads(msg.payload)
    print("order received:", order.get("order_id"))   # deduplicate by order_id


client.on_connect = on_connect
client.on_message = on_message
client.connect_async("broker.example.com", 8883, keepalive=10)
client.loop_start()

while True:
    state = {"t": time.time(), "battery": 0.82, "x": 12.4, "y": 3.1}
    client.publish(f"{BASE}/state", json.dumps(state), qos=0)
    time.sleep(1.0)
```

A broker typically detects a dead client after about 1.5 times the keepalive interval, so a keepalive of 10 seconds gives roughly 15 seconds to declare the robot offline. To have the broker queue orders while a robot is disconnected, the client must use a persistent session (MQTT 3.1.1 `clean_session=False`, or MQTT 5 with a non-zero session expiry). The `paho-mqtt` callback signatures shown are for version 2.x.

### Bandwidth and Latency Engineering

#### Bandwidth Budget

The uplink from each robot is the sum of its exported streams, with protocol overhead:

$$R_{total} = k\sum_{i}\left(S_i\, f_i\, 8\right)$$

where $S_i$ is the message size in bytes, $f_i$ is the rate in hertz, and $k$ is an overhead factor for headers, discovery, and retransmission (commonly 1.1 to 1.3 [Inference]).

```python
streams = {
    "2D LiDAR scan":      8_700 * 25 * 8,     # bytes * Hz * 8
    "Odometry":             700 * 50 * 8,
    "Diagnostics":        2_000 * 5  * 8,
    "Camera (H.264 720p)": 3_000_000,          # encoder bitrate, bits/s
    "Local costmap":     40_000 * 2  * 8,
}
overhead = 1.2

for name, bps in streams.items():
    print(f"{name}: {bps / 1e6:.2f} Mbps")
total = sum(streams.values())
print(f"Total payload: {total / 1e6:.2f} Mbps")
print(f"With 20% protocol overhead: {total * overhead / 1e6:.2f} Mbps")
print(f"Capacity needed at 50% utilization target: {total * overhead / 0.5 / 1e6:.2f} Mbps")
```

**Output**

```plaintext
2D LiDAR scan: 1.74 Mbps
Odometry: 0.28 Mbps
Diagnostics: 0.08 Mbps
Camera (H.264 720p): 3.00 Mbps
Total payload: 5.74 Mbps
With 20% protocol overhead: 6.89 Mbps
Capacity needed at 50% utilization target: 13.78 Mbps
```

Multiply by the number of robots sharing an access point, and compare with the airtime calculation, not just the headline rate.

#### Latency Components

The one-way delay of a packet is the sum of:

$$L = \frac{S}{R} + \frac{d}{v_p} + Q + P$$

where $S$ is the packet size in bits, $R$ is the link rate, $d$ is the distance, $v_p \approx 2\times10^{8}$ m/s is the propagation speed in copper or fiber, $Q$ is queuing delay, and $P$ is processing delay.

**Example**

A 1500-byte packet takes $12000/10^{8} = 120\ \mu\text{s}$ to serialize at 100 Mbps and $12\ \mu\text{s}$ at 1 Gbps. Propagation over 100 m of cable adds $100/(2\times10^{8}) = 0.5\ \mu\text{s}$. On a wired network, queuing under congestion dominates. On Wi-Fi, channel contention and retransmission add milliseconds and can reach tens of milliseconds during interference or roaming, which is why the wireless hop dominates the budget.

#### Reducing Data Volume

- **Compress video** with hardware H.264 or H.265 encoders and use compressed image transports instead of raw images.
- **Downsample** point clouds and costmaps, and send regions of interest instead of full frames.
- **Throttle** topics that leave the robot:

```bash
ros2 run topic_tools throttle messages /scan 2.0 /scan_slow
```

- **Report by exception:** send state on change plus a slow heartbeat rather than at a fixed high rate.
- **Batch and defer** logs and rosbag uploads to charging stations or off-shift periods, ideally over a wired dock connection.
- **Make streams adaptive:** lower resolution or drop secondary cameras when link quality falls.

### Resilience and Offline Operation

Every AMR must treat network loss as a routine state and define its behavior in each state.

```mermaid
stateDiagram-v2
    [*] --> Online
    Online --> Degraded: RTT or loss above threshold
    Degraded --> Online: metrics recover for hold time
    Degraded --> Offline: heartbeat timeout
    Online --> Offline: heartbeat timeout
    Offline --> Reconnecting: link detected
    Reconnecting --> Resync: session established
    Resync --> Online: state snapshot and orders reconciled
    Reconnecting --> Offline: attempt failed, backoff
```

| State | Robot behavior (example policy) |
| --- | --- |
| Online | Full operation, normal telemetry rates |
| Degraded | Lower telemetry and video rate, reduced teleoperation speed, continue mission |
| Offline | Continue or complete the current order using local autonomy, buffer telemetry, hold or park at a safe location if no order remains, and never depend on the network for stopping |
| Reconnecting | Retry with exponential backoff and random jitter to avoid many robots reconnecting at once |
| Resync | Publish a fresh state snapshot, reconcile the current order with the fleet manager, and flush buffered data at a controlled rate |

**Design practices**

- **Bounded store-and-forward:** buffer telemetry in a fixed-size ring or persisted queue. On overflow, drop the oldest low-priority data first.
- **Snapshots over replay:** after a reconnect, send the current state rather than replaying every missed update.
- **Idempotent commands:** attach unique order and action identifiers so redelivery is harmless.
- **Fleet manager tolerance:** a robot that stops reporting should be marked uncertain, not removed, and its reserved space should stay blocked until its state is known.
- **Redundant paths:** use two radios or a Wi-Fi plus cellular pair with automatic failover for critical operations. Multi-link bonding combines paths where available.
- **Edge placement:** run latency-sensitive services (traffic management, map serving) on the site network instead of in a distant cloud, so a wide-area outage does not stop operations.
- **Safety independence:** protective stops, safety-rated sensing, and emergency stops must operate with no network at all.

### Security

Remote-controlled moving machines are high-value targets, so security applies at every layer.

| Layer | Control | Purpose |
| --- | --- | --- |
| Radio access | WPA3-Enterprise or WPA2-Enterprise with 802.1X and per-robot certificates | Only authorized robots join, and credentials can be revoked individually |
| Network | VLAN segmentation, default-deny firewall, no route from guest or enterprise VLANs | Limit lateral movement |
| Remote access | VPN (for example, WireGuard) or mutual TLS | Encrypt and authenticate wide-area traffic |
| Application | MQTT authentication and topic-level access control lists | A robot can publish only to its own topics |
| Middleware | SROS2 (DDS-Security) authentication, encryption, and permissions | Protect and authorize topic access on the robot network |
| Software supply chain | Signed firmware and software images | Prevent malicious updates |
| Operations | Central logging, certificate rotation, alerting on anomalies | Detect and respond to incidents |

**SROS2** is the ROS 2 tooling for DDS-Security. Nodes are grouped into *enclaves* that each have a certificate and a permissions document.

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /amr01/navigation
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run demo_nodes_cpp talker --ros-args --enclave /amr01/navigation
```

Encryption adds CPU and latency cost, and support details vary by RMW and distribution, so benchmark before enabling it on high-rate streams.

**WireGuard client configuration** for a robot reaching the site gateway:

```ini
[Interface]
PrivateKey = <robot-private-key>
Address = 10.99.0.11/32

[Peer]
PublicKey = <gateway-public-key>
Endpoint = vpn.example.com:51820
AllowedIPs = 10.99.0.0/24, 10.30.0.0/24
PersistentKeepalive = 25
```

**Default-deny host firewall** on the robot:

```plaintext
# /etc/nftables.conf
table inet filter {
  chain input {
    type filter hook input priority 0; policy drop;
    ct state established,related accept
    iif "lo" accept
    iifname "enp3s0" accept                                    # sensor subnet
    iifname "wlan0" tcp dport 22 ip saddr 10.31.0.0/24 accept  # management VLAN only
    iifname "wlan0" udp dport 9000 ip saddr 10.30.0.0/24 accept
    icmp type echo-request accept
  }
}
```

Default ROS bridge and web interface configurations are commonly unauthenticated, and they must never be exposed to the internet without authentication and encryption. Command channels should also carry sequence numbers and timestamps to prevent replay.

### Monitoring and Diagnostics

Connectivity problems are intermittent and location-dependent, so instrument the robot from the first day of commissioning.

**Metrics worth collecting**

| Metric | Why it matters |
| --- | --- |
| Signal strength (dBm), noise, SNR | Coverage quality by map position |
| Connected access point (BSSID), roam events | Roaming frequency and sticky-client detection |
| Transmit and receive bitrate, retries | Effective link quality |
| Round-trip time, jitter, packet loss to the gateway and fleet manager | Application-level experience |
| Per-stream bandwidth and message age | Detects budget overruns and stale data |
| Reconnect counts and offline duration | Availability |
| Interface errors, CRC errors on wired links | Cable and connector faults |

```python
import re


def parse_iw_link(text):
    """Parse the output of `iw dev <iface> link`; return None if not connected."""
    if "Not connected" in text:
        return None
    bssid = re.search(r"Connected to ([0-9a-fA-F:]{17})", text)
    freq = re.search(r"freq:\s*(\d+)", text)
    signal = re.search(r"signal:\s*(-?\d+) dBm", text)
    tx = re.search(r"tx bitrate:\s*([\d.]+)", text)
    return {
        "bssid": bssid.group(1) if bssid else None,
        "freq_mhz": int(freq.group(1)) if freq else None,
        "signal_dbm": int(signal.group(1)) if signal else None,
        "tx_mbps": float(tx.group(1)) if tx else None,
    }


sample = """Connected to 3c:84:6a:12:34:56 (on wlan0)
\tSSID: AMR-Ops
\tfreq: 5220
\tsignal: -61 dBm
\ttx bitrate: 433.3 MBit/s VHT-MCS 9 80MHz short GI VHT-NSS 1
"""
print(parse_iw_link(sample))
```

**Output**

```plaintext
{'bssid': '3c:84:6a:12:34:56', 'freq_mhz': 5220, 'signal_dbm': -61, 'tx_mbps': 433.3}
```

Comparing the BSSID between successive samples detects a roam event. Log the robot's map position with every sample so signal problems can be plotted as a heat map. The exact `iw` output format can differ between versions.

**Round-trip probe with loss and jitter estimation**

The jitter estimate uses the smoothed interarrival-difference filter from RFC 3550, $J \leftarrow J + (|D| - J)/16$, where $D$ is the difference between consecutive round-trip times.

```python
import socket
import struct
import time


def link_stats(rtts_ms, sent):
    got = [r for r in rtts_ms if r is not None]
    loss = 100.0 * (sent - len(got)) / sent
    jitter, prev = 0.0, None
    for r in got:
        if prev is not None:
            jitter += (abs(r - prev) - jitter) / 16.0
        prev = r
    return loss, sum(got) / len(got), max(got), jitter


def probe(host, port, count=20, interval=0.1, timeout=0.5):
    """UDP echo probe. The peer must echo each datagram back unchanged."""
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    rtts = []
    for seq in range(count):
        t0 = time.monotonic()
        s.sendto(struct.pack("!Id", seq, t0), (host, port))
        rtt, deadline = None, t0 + timeout
        while True:
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                break
            s.settimeout(remaining)
            try:
                data, _ = s.recvfrom(64)
            except socket.timeout:
                break
            if struct.unpack("!Id", data[:12])[0] == seq:
                rtt = (time.monotonic() - t0) * 1000.0
                break
        rtts.append(rtt)
        time.sleep(interval)
    return link_stats(rtts, count)


sample = [20, 22, 21, 45, 23, None, 22, 24]
loss, mean, worst, jit = link_stats(sample, len(sample))
print(f"loss={loss:.1f}% mean={mean:.2f} ms max={worst:.1f} ms jitter={jit:.2f} ms")
```

**Output**

```plaintext
loss=12.5% mean=25.29 ms max=45.0 ms jitter=2.77 ms
```

The peer is a trivial UDP echo loop (`recvfrom` then `sendto` back to the sender). Run the probe against both the gateway and the fleet manager, since a fault near the robot and a fault deeper in the network produce different patterns.

### Site Survey, Commissioning, and Testing

#### Commissioning Workflow

1. **Requirements:** list robot count, routes, traffic classes, per-robot bandwidth, latency targets, and availability targets.
2. **Predictive design:** model access point placement from floor plans, rack heights, and materials.
3. **On-site survey:** measure signal, noise, and interference with a survey tool, including 3D placement around racks and at aisle ends and doorways.
4. **Configure:** channel plan, transmit power, minimum data rates, roaming features, VLANs, and QoS.
5. **Validate with the robot:** drive every route with the actual robot radio and log signal, roaming, and application-level loss against map position.
6. **Tune:** adjust antenna placement, add or move access points, and fix dead zones.
7. **Load test:** run the full fleet's planned traffic and confirm airtime and latency targets.
8. **Handover:** document the design, credentials handling, and monitoring thresholds.
9. **Re-survey** after any change to racking, layout, or neighboring wireless systems.

Layout changes such as new racking or stock stacking change radio behavior, so re-verification should be part of site change management.

#### Test Commands

```bash
# Throughput, loss, and jitter over UDP (5 Mbps for 30 s)
iperf3 -s                                     # on the site server
iperf3 -c 10.30.0.5 -u -b 5M -t 30 -i 5       # on the robot

# Per-hop path quality report
mtr -rwc 50 10.30.0.5

# Radio state and per-station statistics
iw dev wlan0 link
iw dev wlan0 station dump

# Impairment emulation (affects egress only), then removal
sudo tc qdisc add dev wlan0 root netem delay 60ms 20ms loss 2%
sudo tc qdisc del dev wlan0 root
```

**Test checklist**

- Coverage: signal and SNR meet the target along every route, including turning points and docks.
- Roaming: handover times measured while driving, with no sustained loss at handover.
- Capacity: the full fleet's traffic at peak, with latency and loss inside limits.
- Impairment: mission and teleoperation behavior under emulated delay, jitter, and loss.
- Link loss: unplugging the radio and switching off an access point produce the documented offline behavior, with no unsafe motion and clean resynchronization on return.
- Discovery: robots and servers connect after reboot and after infrastructure restart without manual steps.
- Failover: loss of one uplink, switch, or access point degrades service without stopping the site.
- Security: unauthorized clients are rejected, revoked certificates stop working, and unauthorized topic access is denied.
- Coexistence: operation continues when other wireless systems (scanners, handsets, other fleets) are active.

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Robots freeze or stutter when several are online | Multicast discovery or reliable QoS over Wi-Fi | Unicast peers or discovery server, best-effort for streams, bridge selected topics |
| Fine near the AP, bad in aisles | Coverage gaps, rack shadowing, weak robot antenna | Survey, add APs, external antennas |
| Periodic multi-second dropouts | Slow roaming, sticky client, DFS radar events | 802.11k/v/r, RSSI thresholds, avoid DFS channels |
| Video stalls while commands continue (or the reverse) | Shared queue, no prioritization | Separate channels, DSCP marking, per-stream limits |
| Latency grows steadily during a mission | Unbounded buffering (bufferbloat) or reliable retransmit backlog | Bound queues, depth-1 histories, active queue management |
| Large messages never arrive | UDP fragmentation loss, small kernel buffers | Increase buffers, reduce message size, compress |
| Reconnect storm after an outage | All robots retry at the same time | Exponential backoff with random jitter |
| Old commands executed after reconnect | Buffered reliable transport | Best-effort commands with timestamps and timeouts |
| Robot cannot find fleet manager after reboot | Static configuration drift, time not synchronized for certificates | Managed configuration, time sync at boot |
| Intermittent wired sensor loss | Connector vibration, cable damage, EMI | Industrial connectors, shielded cable, strain relief |
| Fleet shown offline but robots fine | Broker or gateway outage | Redundant brokers, robots continue locally |
| Unexpected robot-to-robot interference | Shared DDS domain on one network | Unique domain IDs or DDS kept local |

### Best Practices

- Separate traffic classes and keep safety-critical functions off the network entirely.
- Keep DDS traffic on the robot and export only what is needed through an allow-listed bridge or a standard fleet interface.
- Avoid multicast over Wi-Fi, and design discovery to be unicast or server-based.
- Use best-effort, depth-1 delivery for streams and commands, and reliable delivery only where loss is unacceptable.
- Budget bandwidth per robot in terms of airtime, not just Mbps, and re-check when adding robots.
- Survey with the real robot radio and antenna, and repeat after layout changes.
- Enable and test fast roaming, and design robot behavior around short outages.
- Define explicit behavior for online, degraded, and offline states, and test the transitions.
- Make commands idempotent and timestamped, and send snapshots rather than replaying history on reconnect.
- Segment networks, authenticate every device, encrypt wide-area links, and authorize topic access.
- Instrument signal, roams, latency, loss, and per-stream bandwidth from the first day, and log them against robot position.
- Keep configuration under version control and provision robots reproducibly.

**Conclusion**

Networking and communication infrastructure for AMRs is a layered engineering problem. Deterministic, hardwired links handle motion and safety on the robot, and a best-effort wireless network carries coordination and telemetry. The wireless hop is the constraint that shapes everything else: coverage, airtime, and roaming determine what the fleet can rely on, while middleware choices such as discovery mode, QoS, and bridging determine how gracefully the software copes. Robots that treat disconnection as a normal state, keep autonomy and safety independent of the network, and resynchronize cleanly will remain productive across the network conditions real sites produce. Continuous measurement and disciplined change management keep the design valid as the site and fleet evolve.

**Related Topics**

- Wi-Fi site surveys, RF planning, and roaming optimization (802.11k/v/r)
- Private 5G and network slicing for industrial robotics
- DDS internals: discovery, QoS policies, and transports
- Zenoh and `rmw_zenoh` for wide-area robotics
- MQTT broker design, clustering, and topic ACLs
- VDA 5050 and Open-RMF fleet interoperability
- Time-Sensitive Networking and PTP time synchronization
- SROS2, DDS-Security, and zero-trust architectures for robot fleets
- Video streaming and congestion control (WebRTC, adaptive bitrate)
- Edge computing and compute offloading for mobile robots
- Network monitoring, observability, and alerting for fleets
- Industrial fieldbuses and real-time Ethernet (CAN, EtherCAT, PROFINET)
- Over-the-air updates and secure boot for robot fleets