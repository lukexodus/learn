## Discovery and Network Configuration Tuning


### Overview

ROS 2 applications communicate through a middleware layer reached via the **RMW (ROS Middleware Interface)**. Most RMW implementations (`rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`, `rmw_connextdds`) are built on **DDS (Data Distribution Service)** and its wire protocol **RTPS (Real-Time Publish-Subscribe)**. Other RMWs, such as `rmw_zenoh_cpp`, use different discovery architectures. Before any message flows, each participant must find its peers and match publishers to subscribers. This process is called **discovery**.

In robotics and automation deployments (multi-robot fleets, Wi-Fi links, containers, VPNs, constrained embedded computers), default discovery settings often cause problems:

- Excess traffic
- Slow graph convergence
- Stale `ros2 topic list` results
- Failed communication across subnets
- Cross-talk between unrelated robots

This reference covers the mechanics of discovery, the ROS 2-level and vendor-level configuration knobs, data-plane network tuning, measurement, and deployment profiles.

> Behavior described here varies by ROS 2 distribution, RMW implementation, vendor library version, OS, and network hardware. Verify every setting on your target stack with packet captures or vendor logs.

---

### Discovery Fundamentals

#### Refresher: Core DDS/RTPS Concepts

- **Domain**: An isolated communication space identified by an integer **domain ID** (`ROS_DOMAIN_ID` in ROS 2). Participants in different domains do not exchange data.
- **Participant**: The DDS entity representing a communication endpoint-owner on the network. In current ROS 2 releases, there is typically one participant per process context (`rclcpp::init` / `rclpy.init`), not one per node.
- **Endpoint**: A DataWriter (publisher side) or DataReader (subscriber side). Every ROS 2 publisher, subscription, service, and action uses one or more endpoints.
- **Matching**: A writer and reader match when they share a topic name and type and have compatible QoS.

#### The Two-Phase Discovery Process

RTPS defines the **Simple Discovery Protocol (SDP)** with two phases:

1. **Participant Discovery Protocol (PDP / SPDP)**: Participants periodically announce themselves, by default over UDP multicast. Receivers reply or add the announcer to their peer list.
2. **Endpoint Discovery Protocol (EDP / SEDP)**: Once two participants know each other, they exchange descriptions of all their local endpoints over reliable unicast built-in endpoints.

```mermaid
sequenceDiagram
    participant A as Participant A
    participant M as Multicast group
    participant B as Participant B
    A->>M: SPDP announcement (participant GUID, locators, lease)
    M-->>B: SPDP announcement
    B->>A: SPDP announcement (unicast reply / own multicast)
    Note over A,B: Participants now know each other
    A->>B: SEDP (A's writers and readers)
    B->>A: SEDP (B's writers and readers)
    Note over A,B: Endpoint matching by topic, type, and QoS
    A-->>B: User data over matched endpoints
    loop every announcement period
        A->>M: SPDP keep-alive (liveliness / lease renewal)
    end
```

#### Domain ID to UDP Port Mapping

The RTPS specification defines default UDP port assignments from the domain ID $d$ and participant ID $p$:

| Parameter | Default | Meaning |
| --- | --- | --- |
| $PB$ | 7400 | Port base |
| $DG$ | 250 | Domain gain |
| $PG$ | 2 | Participant gain |
| $d_0$ | 0 | Offset for discovery multicast |
| $d_1$ | 10 | Offset for discovery unicast |
| $d_2$ | 1 | Offset for user multicast |
| $d_3$ | 11 | Offset for user unicast |

$$P_{\text{disc-mcast}} = PB + DG \cdot d + d_0$$



$$P_{\text{disc-ucast}} = PB + DG \cdot d + d_1 + PG \cdot p$$



$$P_{\text{user-mcast}} = PB + DG \cdot d + d_2$$



$$P_{\text{user-ucast}} = PB + DG \cdot d + d_3 + PG \cdot p$$

**Example**: For `ROS_DOMAIN_ID=42`, $PB + DG \cdot d = 7400 + 250 \cdot 42 = 17900$.

| Traffic type | Port formula | Domain 42 value |
| --- | --- | --- |
| Discovery multicast | 17900 | 17900 |
| User multicast | 17901 | 17901 |
| Discovery unicast | $17910 + 2p$ | 17910, 17912, ... |
| User unicast | $17911 + 2p$ | 17911, 17913, ... |

Firewall rules must allow these UDP ranges in both directions.

#### Practical Limits Derived from the Port Formulas

- **Participants per domain per host**: Unicast ports of adjacent domains must not overlap, so $p < (DG - d_3)/PG \approx 119$. This gives roughly 120 participants per domain per host.
- **Ephemeral port collisions**: On Linux, the default ephemeral port range starts at 32768. To avoid collisions, require $PB + DG \cdot d + d_3 + PG \cdot p < 32768$. For $d = 101$ this limits $p \le 53$. Higher domain IDs therefore reduce participant capacity. ROS 2 documentation recommends domain IDs 0 to 101 as broadly safe, and your OS may differ.

#### Liveliness and Lease Duration

Each participant advertises a **lease duration** $L$. If no announcement or traffic arrives within $L$, peers consider the participant lost and remove its endpoints from the graph. The announcement period $T_a$ must be smaller than $L$:

$$T_a < L$$

A common heuristic [Inference] is $T_a \le L/3$, so that a couple of lost announcements do not cause false disconnects. Longer $L$ tolerates lossy links but detects crashes more slowly. Shorter $L$ detects failures faster but is prone to spurious removals on Wi-Fi.

---

### Scaling Behavior and Traffic Modeling

With Simple Discovery, every participant eventually learns every other participant's endpoints. Let $N$ be the number of participants and $\bar{E}$ the average number of endpoints per participant (including the many built-in and ROS-internal endpoints such as parameter services, `/rosout`, and `/parameter_events`).

Participant pairs in a full mesh:

$$\text{pairs} = \frac{N(N-1)}{2}$$

Endpoint descriptions exchanged system-wide (each participant sends its endpoints to every other):

$$M_{\text{SEDP}} \approx N(N-1)\,\bar{E}$$

**Example**: $N = 50$ participants, $\bar{E} = 40$:

$$M_{\text{SEDP}} \approx 50 \cdot 49 \cdot 40 = 98{,}000$$

endpoint announcements system-wide at startup. This grows quadratically in $N$. A centralized discovery architecture (Discovery Server, Zenoh router) changes the dominant term toward $N\bar{E}$ upstream, and filtered redistribution further reduces downstream traffic [Inference; the ratio depends on topic overlap and vendor implementation].

#### Topology Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="Discovery topologies (svg_diagram)">
<title>Discovery Topologies: Multicast Mesh vs Centralized Server (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Discovery Topologies (svg_diagram)</text>

<text x="190" y="52" font-family="sans-serif" font-size="13" text-anchor="middle">Simple Discovery (full mesh, O(N^2))</text>

<g stroke="`#7a7a7a`" stroke-width="1.5">

<line x1="90" y1="110" x2="290" y2="110" />

<line x1="90" y1="110" x2="90" y2="260" />

<line x1="90" y1="110" x2="290" y2="260" />

<line x1="290" y1="110" x2="90" y2="260" />

<line x1="290" y1="110" x2="290" y2="260" />

<line x1="90" y1="260" x2="290" y2="260" />

</g>

<g fill="`#dbeafe`" stroke="`#1d4ed8`" stroke-width="2">

<circle cx="90" cy="110" r="26" />

<circle cx="290" cy="110" r="26" />

<circle cx="90" cy="260" r="26" />

<circle cx="290" cy="260" r="26" />

</g>

<g font-family="sans-serif" font-size="12" text-anchor="middle">

<text x="90" y="114">Node A</text>

<text x="290" y="114">Node B</text>

<text x="90" y="264">Node C</text>

<text x="290" y="264">Node D</text>

</g>

<text x="570" y="52" font-family="sans-serif" font-size="13" text-anchor="middle">Discovery Server / Router (star, O(N))</text>

<g stroke="`#7a7a7a`" stroke-width="1.5">

<line x1="470" y1="110" x2="570" y2="185" />

<line x1="670" y1="110" x2="570" y2="185" />

<line x1="470" y1="260" x2="570" y2="185" />

<line x1="670" y1="260" x2="570" y2="185" />

</g>

<rect x="525" y="160" width="90" height="50" rx="8" fill="`#fef3c7`" stroke="`#b45309`" stroke-width="2" />

<text x="570" y="190" font-family="sans-serif" font-size="12" text-anchor="middle">Server</text>

<g fill="`#dbeafe`" stroke="`#1d4ed8`" stroke-width="2">

<circle cx="470" cy="110" r="26" />

<circle cx="670" cy="110" r="26" />

<circle cx="470" cy="260" r="26" />

<circle cx="670" cy="260" r="26" />

</g>

<g font-family="sans-serif" font-size="12" text-anchor="middle">

<text x="470" y="114">Client A</text>

<text x="670" y="114">Client B</text>

<text x="470" y="264">Client C</text>

<text x="670" y="264">Client D</text>

</g>

<text x="380" y="316" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#555555`">Data traffic (user topics) still flows peer-to-peer in the DDS-based case; only discovery is centralized.</text>

</svg>

---

### ROS 2-Level Configuration (RMW-Independent Controls)

These environment variables are interpreted by the ROS 2 client libraries and RMW layer. Support level differs by distribution and RMW, so check your distribution's documentation.

| Variable | Purpose | Notes |
| --- | --- | --- |
| `ROS_DOMAIN_ID` | Selects the DDS domain | Integer; 0 to 101 recommended |
| `ROS_AUTOMATIC_DISCOVERY_RANGE` | Limits how far automatic discovery reaches | Values: `SUBNET` (default), `LOCALHOST`, `OFF`, `SYSTEM_DEFAULT` |
| `ROS_STATIC_PEERS` | Semicolon-separated list of peer addresses contacted via unicast | Used where multicast is unavailable or undesirable |
| `ROS_LOCALHOST_ONLY` | Legacy toggle for localhost-only communication | Deprecated in favor of the discovery range variable in newer distributions |
| `RMW_IMPLEMENTATION` | Selects the RMW | e.g. `rmw_fastrtps_cpp`, `rmw_cyclonedds_cpp`, `rmw_zenoh_cpp` |
| `ROS_DISCOVERY_SERVER` | Fast DDS Discovery Server address(es) | Fast DDS only |
| `ROS_SUPER_CLIENT` | Makes CLI tools see the entire graph under a Discovery Server | Fast DDS only |

**Example**: Shell configurations for common cases.

```bash
# 1) Isolate a single machine's ROS graph (no network traffic leaves the host)
export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST

# 2) Give each robot its own domain
export ROS_DOMAIN_ID=17

# 3) Discovery by explicit unicast peers (e.g., Wi-Fi without multicast)
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
export ROS_STATIC_PEERS="192.168.1.10;192.168.1.20;operator-ws.local"

# 4) Disable automatic discovery entirely, rely on static peers only
export ROS_AUTOMATIC_DISCOVERY_RANGE=OFF
export ROS_STATIC_PEERS="192.168.1.10;192.168.1.20"
```

> Whether static peers combine with each discovery range setting, and how hostnames are resolved, can vary by RMW and version. Confirm with a packet capture.

#### The ROS 2 Daemon

The `ros2 daemon` is a background process that joins the ROS graph and caches it for CLI tools such as `ros2 node list` and `ros2 topic list`. Because it is a separate long-lived process:

- It only picks up `ROS_DOMAIN_ID`, discovery-range, and `RMW_IMPLEMENTATION` settings from the environment where it was **started**.
- It can return stale entries after configuration changes.

```bash
ros2 daemon stop                      # restart daemon with the current environment
ros2 daemon start
ros2 topic list --no-daemon           # bypass the cache for this command
ros2 topic list --spin-time 5         # give discovery longer before reporting
```

---

### Fast DDS Tuning

#### Selecting and Loading a Profile

Fast DDS (`rmw_fastrtps_cpp`, the default RMW in several distributions) is configured by XML profiles.

```bash
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export FASTRTPS_DEFAULT_PROFILES_FILE=/etc/robot/fastdds_profile.xml
export RMW_FASTRTPS_USE_QOS_FROM_XML=1     # let XML profile QoS apply to ROS entities (optional)
```

#### Unicast Discovery Profile with Interface Pinning

**Example**: Static-peer discovery on a specific interface, with enlarged socket buffers and explicit lease settings.

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">

  <transport_descriptors>
    <transport_descriptor>
      <transport_id>udp_robot_net</transport_id>
      <type>UDPv4</type>
      <interfaceWhiteList>
        <address>192.168.1.20</address>
      </interfaceWhiteList>
      <sendBufferSize>8388608</sendBufferSize>
      <receiveBufferSize>8388608</receiveBufferSize>
    </transport_descriptor>
  </transport_descriptors>

  <participant profile_name="robot_unicast" is_default_profile="true">
    <rtps>
      <useBuiltinTransports>false</useBuiltinTransports>
      <userTransports>
        <transport_id>udp_robot_net</transport_id>
      </userTransports>

      <builtin>
        <discovery_config>
          <discoveryProtocol>SIMPLE</discoveryProtocol>
          <leaseDuration>
            <sec>20</sec>
          </leaseDuration>
          <leaseAnnouncement>
            <sec>5</sec>
          </leaseAnnouncement>
          <initialAnnouncements>
            <count>5</count>
            <period>
              <nanosec>100000000</nanosec>
            </period>
          </initialAnnouncements>
        </discovery_config>

        <initialPeersList>
          <locator>
            <udpv4>
              <address>192.168.1.10</address>
            </udpv4>
          </locator>
        </initialPeersList>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

**Key Points**

- `interfaceWhiteList` pins traffic to one NIC, which is essential on multi-homed robots (Wi-Fi, Ethernet, LTE, VPN).
- `initialPeersList` provides unicast targets for participant announcements. Without multicast, a participant must know at least one peer or a server.
- `initialAnnouncements` sends a burst of fast announcements at startup, speeding up initial discovery. Higher counts increase startup traffic.
- `leaseDuration` and `leaseAnnouncement` implement the $T_a < L$ relationship. Here $T_a = 5\,\text{s}$ and $L = 20\,\text{s}$.
- Element names and schema details can differ between Fast DDS major versions. Validate against the version shipped with your ROS 2 distribution.

#### Built-in Transport Selection

Newer Fast DDS versions allow selecting built-in transports through an environment variable, which is convenient in containers and CI:

```bash
export FASTDDS_BUILTIN_TRANSPORTS=UDPv4        # disable shared memory (SHM), use UDP only
# other values include DEFAULT, SHM, LARGE_DATA  (availability depends on Fast DDS version)
```

Disabling SHM is a common workaround when containers do not share `/dev/shm` or IPC namespaces, which otherwise manifests as nodes that discover each other but receive no data.

#### Fast DDS Discovery Server

The Discovery Server replaces multicast mesh discovery with a client-server model. Clients send their endpoint information to the server, and the server distributes only what each client needs (server-side filtering in the more recent protocol version).

```bash
# On the server host (server ID 0)
fastdds discovery --server-id 0 --ip-address 0.0.0.0 --port 11811

# On every client (robot node, laptop)
export ROS_DISCOVERY_SERVER=192.168.1.10:11811
ros2 run demo_nodes_cpp talker

# Redundant servers: list in server-ID order, separated by semicolons
export ROS_DISCOVERY_SERVER="192.168.1.10:11811;192.168.1.11:11811"
```

To inspect the whole graph with CLI tools, use a **super client** and restart the daemon in that environment:

```bash
ros2 daemon stop
export ROS_DISCOVERY_SERVER=192.168.1.10:11811
export ROS_SUPER_CLIENT=True
ros2 daemon start
ros2 topic list
```

**Key Points**

- A regular client only sees endpoints relevant to its own endpoints. A super client sees everything, which is useful for debugging.
- The server is a discovery single point of failure unless redundant servers are configured. Already-matched endpoints keep communicating if the server dies, but new discoveries fail.
- Clients start with a persistent relationship to the server, so they converge faster on lossy links than multicast-based discovery.
- Data traffic remains peer-to-peer between participants; only discovery is centralized. All peers must still be mutually routable for data.

---

### Cyclone DDS Tuning

Cyclone DDS (`rmw_cyclonedds_cpp`) is configured by an XML file or inline XML string via `CYCLONEDDS_URI`.

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
```

**Example**: Interface selection, multicast limited to SPDP, static peers, and larger receive buffers.

```xml
<CycloneDDS xmlns="https://cdds.io/config"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xsi:schemaLocation="https://cdds.io/config https://raw.githubusercontent.com/eclipse-cyclonedds/cyclonedds/master/etc/cyclonedds.xsd">
  <Domain Id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="wlan0"/>
      </Interfaces>
      <AllowMulticast>spdp</AllowMulticast>
    </General>

    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <MaxAutoParticipantIndex>20</MaxAutoParticipantIndex>
      <Peers>
        <Peer address="192.168.1.10"/>
        <Peer address="192.168.1.30"/>
      </Peers>
    </Discovery>

    <Internal>
      <SocketReceiveBufferSize min="10MB"/>
    </Internal>
  </Domain>
</CycloneDDS>
```

**Key Points**

- `AllowMulticast` set to `spdp` restricts multicast to participant discovery and uses unicast for everything else. Setting it to `false` disables multicast entirely, which then requires `Peers`.
- With `ParticipantIndex` set to `auto`, a peer is probed on several consecutive ports. `MaxAutoParticipantIndex` bounds how many ports are probed per peer, so lowering it reduces probing traffic and increases the risk of missing processes beyond the limit.
- `SocketReceiveBufferSize` requests larger kernel receive buffers. The kernel cap `net.core.rmem_max` must be at least as large, or the request is truncated.
- Option names, accepted values, and schema layout differ across Cyclone DDS versions (the layout above matches the 0.10 series). Check the version in use.

**Tracing discovery** (verbosity categories and output options vary by version):

```xml
<Tracing>
  <Category>discovery</Category>
  <OutputFile>/tmp/cdds-discovery.log</OutputFile>
</Tracing>
```

---

### Zenoh-Based Discovery (`rmw_zenoh_cpp`)

`rmw_zenoh_cpp` replaces DDS discovery with Eclipse **Zenoh**, a protocol with a router-centric topology. Nodes (Zenoh sessions) connect to a **router** (`zenohd`), and graph information propagates through the router rather than multicast mesh announcements. The router can be reached across NATs, Wi-Fi, and WANs over TCP.

```bash
# Terminal 1: start the router
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd

# Terminal 2+: run nodes using the zenoh RMW
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run demo_nodes_cpp talker
```

Configuration is provided via JSON5 files referenced by environment variables:

```bash
export ZENOH_SESSION_CONFIG_URI=/etc/robot/zenoh_session.json5
export ZENOH_ROUTER_CONFIG_URI=/etc/robot/zenoh_router.json5
```

**Example**: Session config connecting a node to a remote router (default Zenoh router port is 7447).

```json5
{
  mode: "peer",
  connect: {
    endpoints: ["tcp/192.168.1.10:7447"]
  },
  scouting: {
    multicast: { enabled: false }
  }
}
```

**Key Points**

- Nodes expect a router to be available unless configured otherwise. Without one, startup may log connection retries.
- Disabling multicast scouting and pinning `connect.endpoints` yields deterministic discovery on networks where multicast is unreliable.
- The support tier of `rmw_zenoh_cpp` differs by ROS 2 distribution [Unverified for the current release]. Consult the distribution's RMW support policy before adopting it for production.
- Config keys evolve with the Zenoh version bundled in the RMW.

---

### Data-Plane Network Tuning

Discovery gets nodes connected. The data plane determines whether messages actually arrive at the required rate and latency.

#### Kernel Socket Buffers and IP Fragmentation

Large messages (images, point clouds, maps) exceed the Ethernet MTU (typically 1500 bytes) and are fragmented. UDP receive buffers that are too small drop bursts, and the IP reassembly cache can overflow.

**Example**: Linux tuning values commonly recommended for ROS 2 large-message workloads with DDS.

```bash
# Apply immediately
sudo sysctl -w net.core.rmem_max=2147483647
sudo sysctl -w net.core.rmem_default=134217728
sudo sysctl -w net.ipv4.ipfrag_time=3
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728

# Persist across reboots
sudo tee /etc/sysctl.d/10-ros2-network.conf >/dev/null <<'EOF'
net.core.rmem_max=2147483647
net.core.rmem_default=134217728
net.ipv4.ipfrag_time=3
net.ipv4.ipfrag_high_thresh=134217728
EOF
sudo sysctl --system
```

Sizing guidance for the receive buffer $B$, given data rate $R$ and the worst-case time $T_{\text{stall}}$ the receiving process may be descheduled:

$$B \ge R \cdot T_{\text{stall}}$$

**Example**: $R = 100\,\text{MB/s}$ and $T_{\text{stall}} = 50\,\text{ms}$ gives $B \ge 5\,\text{MB}$. Add margin for bursts.

#### Why Fragmentation Hurts

A UDP datagram of size $S$ over an MTU with usable payload $m$ (about 1472 bytes for a standard IPv4/UDP Ethernet path) produces

$$k = \left\lceil \frac{S}{m} \right\rceil$$

IP fragments. If each fragment is lost independently with probability $p$, the probability the whole datagram is delivered is

$$P_{\text{ok}} = (1 - p)^k$$

**Example**: $S \approx 65{,}500$ bytes gives $k = 45$.

| Fragment loss $p$ | $P_{\text{ok}}$ |
| --- | --- |
| 0.1% | $0.999^{45} \approx 0.956$ |
| 1% | $0.99^{45} \approx 0.636$ |

Loss amplification is why Wi-Fi links with even small loss rates devastate large best-effort messages. Mitigations are listed below.

- Use reliable QoS for large payloads, which lets DDS retransmit at its own fragment level.
- Reduce message size (compressed image transport, downsampled point clouds).
- Keep DDS-level maximum message sizes below the path MTU so fragmentation happens in DDS (with selective retransmit) rather than in IP.
- Use Ethernet where possible.

#### Multicast on Wi-Fi and Switches

- Many access points send multicast frames at the lowest basic data rate and may buffer them until the DTIM interval. This inflates latency and drops announcements [behavior varies by hardware and configuration].
- Managed switches with IGMP snooping but no IGMP querier can silently stop forwarding multicast after the group membership times out.
- Mitigation: use static peers, Discovery Server, or a Zenoh router for any wireless hop.

#### Containers

| Concern | Guidance |
| --- | --- |
| Multicast across Docker bridge networks | Not forwarded by default; use `network_mode: host` or macvlan |
| Shared memory transport | Requires shared IPC/`/dev/shm`; use `ipc: host` or disable SHM |
| Domain/port collisions | Containers on host networking share the host's port space |

```yaml
# docker-compose.yml excerpt
services:
  navigation:
    image: my-robot/nav:latest
    network_mode: host
    ipc: host
    environment:
      - ROS_DOMAIN_ID=17
      - ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST
```

#### Firewalls

Open UDP ranges derived from the port formulas for the chosen domain. For domain $d$ and up to $P$ participants per host:

- Discovery and user multicast ports: $7400 + 250d$ and $7401 + 250d$
- Unicast ports: $7410 + 250d$ through $7411 + 250d + 2(P-1)$

```bash
# Example for domain 42, up to 20 participants per host (ports 17900 to 17950)
sudo ufw allow proto udp from 192.168.1.0/24 to any port 17900:17950
```

---

### Choosing a Strategy

```mermaid
flowchart TD
    A[Where do the nodes run?] --> B{Single host only?}
    B -- Yes --> C[ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST<br/>Keep SHM transport enabled]
    B -- No --> D{Reliable multicast available?<br/>wired LAN, IGMP configured}
    D -- Yes --> E{More than ~30-50 participants<br/>or large graph?}
    E -- No --> F[Simple Discovery + unique ROS_DOMAIN_ID per system<br/>Pin network interface]
    E -- Yes --> G[Discovery Server or Zenoh router<br/>to cut O of N squared traffic]
    D -- No --> H{Crossing subnets, NAT or VPN?}
    H -- No --> I[ROS_STATIC_PEERS or vendor Peers list<br/>unicast discovery]
    H -- Yes --> J[Zenoh router or Discovery Server over routed network<br/>plus VPN or bridge]
```

---

### Deployment Profiles

| Profile | Environment | Recommended configuration |
| --- | --- | --- |
| Single robot, onboard compute | Everything on one host | `LOCALHOST` discovery range, SHM on |
| Lab bench with several developers | Shared wired LAN | Unique `ROS_DOMAIN_ID` per developer or team |
| Fleet on Wi-Fi | Many robots, one network | Domain per robot plus Discovery Server or Zenoh router for the cross-robot subset |
| Robot to operator over VPN | Routed network, multicast absent | `ROS_STATIC_PEERS` or server/router discovery |
| CI and simulation containers | Many containers on one host | `LOCALHOST` range with host networking and unique domain IDs per job |

**Example**: Launch file that sets discovery configuration for all child processes.

```python
from launch import LaunchDescription
from launch.actions import SetEnvironmentVariable
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        SetEnvironmentVariable("ROS_DOMAIN_ID", "42"),
        SetEnvironmentVariable("ROS_AUTOMATIC_DISCOVERY_RANGE", "LOCALHOST"),
        Node(package="demo_nodes_cpp", executable="talker", name="talker"),
        Node(package="demo_nodes_cpp", executable="listener", name="listener"),
    ])
```

**Example**: systemd unit for a robot service.

```ini
[Service]
Environment=ROS_DOMAIN_ID=42
Environment=RMW_IMPLEMENTATION=rmw_fastrtps_cpp
Environment=FASTRTPS_DEFAULT_PROFILES_FILE=/etc/robot/fastdds_profile.xml
ExecStart=/opt/ros/robot_bringup.sh
Restart=on-failure
```

---

### Measurement and Diagnostics

#### CLI Tools

```bash
ros2 doctor --report                     # network config, RMW, and platform report
ros2 daemon stop && ros2 daemon start    # reset the CLI graph cache
ros2 node list --no-daemon --spin-time 5
ros2 topic info /chatter --verbose       # endpoints, QoS profiles, incompatibilities
ros2 multicast receive                   # terminal 1: test multicast reachability
ros2 multicast send                      # terminal 2 (other host)
```

If `ros2 multicast receive` on one host never sees the sender on another, multicast discovery between the two hosts will not work, so switch to static peers or a server.

#### OS and Packet-Level Inspection

```bash
ip maddr show dev eth0                              # multicast group membership
ss -uanp | grep -E '74[0-9]{2}|1[0-9]{4}'           # UDP sockets used by DDS
sudo tcpdump -i eth0 -n udp portrange 7400-7600     # raw RTPS traffic for domain 0
```

Wireshark provides an `rtps` display filter that dissects SPDP/SEDP messages. Useful fields include participant GUIDs, locators, and lease durations.

#### Measuring Discovery Latency

**Example**: An `rclpy` probe that measures the time from node creation until a publisher is visible in the graph.

```python
import sys
import time

import rclpy
from rclpy.node import Node
from std_msgs.msg import String


def main():
    rclpy.init()
    topic = sys.argv[1] if len(sys.argv) > 1 else "/chatter"
    timeout = float(sys.argv[2]) if len(sys.argv) > 2 else 30.0

    t0 = time.monotonic()
    node = Node("discovery_probe")
    node.create_subscription(String, topic, lambda msg: None, 10)

    found = False
    while rclpy.ok() and (time.monotonic() - t0) < timeout:
        if node.count_publishers(topic) > 0:
            found = True
            break
        rclpy.spin_once(node, timeout_sec=0.01)

    elapsed = time.monotonic() - t0
    if found:
        print(f"publisher on {topic} discovered after {elapsed:.3f} s")
    else:
        print(f"no publisher on {topic} after {elapsed:.1f} s (timeout)")

    node.destroy_node()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output** (illustrative; values depend on network and RMW):

```text
publisher on /chatter discovered after 0.412 s
```

`count_publishers` reflects graph visibility of the endpoint. Full QoS matching and first data delivery may occur slightly later. Run the probe repeatedly (for example 30 times per configuration) and compare median and 95th-percentile times between configurations.

#### Vendor Tools

- **Fast DDS**: `fastdds discovery` (server), `fastdds shm clean` (remove stale shared-memory segments), and the Fast DDS Monitor application for graph and traffic statistics.
- **Cyclone DDS**: Tracing categories in the XML config, and the `cyclonedds` command-line utilities (`ps`, `ls`, `typeof`, `subscribe`) where installed.

---

### Security Interaction

With SROS2 enabled (`ROS_SECURITY_ENABLE`, `ROS_SECURITY_STRATEGY`, `ROS_SECURITY_KEYSTORE`), participants perform authentication and key exchange handshakes during discovery. Consequences for tuning:

- Discovery takes longer, because handshake messages are exchanged per participant pair. Measure discovery latency again after enabling security.
- Participants with mismatched permissions or certificates are ignored by the discovery process, which looks like "nodes cannot see each other" rather than an explicit error.
- Discovery range limits and firewall rules complement, but do not replace, authentication. Multicast discovery announcements reveal that participants exist, even if their data is encrypted.

---

### Troubleshooting Matrix

| Symptom | Likely cause | Verification | Remedy |
| --- | --- | --- | --- |
| `ros2 topic list` empty but nodes run | Different `ROS_DOMAIN_ID`, `RMW_IMPLEMENTATION`, or discovery range | `printenv | grep -E 'ROS|RMW'` on both sides | Align environment; restart daemon |
| Stale topics or nodes in CLI | Daemon cache | `--no-daemon` returns correct list | `ros2 daemon stop` |
| Nodes visible, no data received | QoS incompatibility, SHM issue in containers, firewall on unicast ports | `ros2 topic info -v`; try `FASTDDS_BUILTIN_TRANSPORTS=UDPv4` | Fix QoS; disable SHM or share IPC; open unicast ports |
| Works on Ethernet, fails on Wi-Fi | Multicast loss, DTIM buffering | `ros2 multicast` test; Wireshark | Static peers, Discovery Server, or Zenoh |
| Discovery slow with many nodes | $O(N^2)$ SEDP exchange | Packet capture counts; probe script timing | Discovery Server, router, or reduced participants |
| Large messages drop intermittently | Small socket buffers, IP fragment loss | `netstat -su` (receive errors), `nstat` | Raise `rmem_max`; adjust fragmentation settings; reduce message size |
| Different robots interfere | Shared domain on the same LAN | Wireshark shows foreign participants | Unique domain IDs or `LOCALHOST` range |
| Wrong NIC used on multi-homed host | DDS binds all interfaces | `ss`, capture on each NIC | Interface whitelist (Fast DDS) or `NetworkInterface` (Cyclone) |
| Nodes disappear and reappear | Lease expiry on lossy link | Participant lost/found log entries | Increase lease duration; shorten announcement period |

---

### Best-Practice Checklist

- Assign **unique domain IDs** per robot or per developer, and stay within the safe range for your OS.
- Prefer `LOCALHOST` discovery range for onboard-only graphs, including simulation and CI.
- **Avoid multicast over Wi-Fi.** Use static peers, Discovery Server, or a Zenoh router.
- **Pin the network interface** on multi-homed machines.
- Treat the `ros2 daemon` as a stateful component: restart it whenever discovery-related environment variables change.
- **Raise kernel socket buffer limits** where large messages are used, and persist them via `sysctl.d`.
- Keep **lease duration > 3 x announcement period** [heuristic] and test on the real network.
- In containers, choose between host networking with shared IPC and explicit SHM disabling. Do not rely on bridge networking with multicast.
- **Measure** discovery latency and graph traffic before and after each change, using packet captures and the probe script.
- Version-control vendor XML/JSON5 configuration files alongside the launch files and deploy them as part of the robot image.
- Re-validate configuration after upgrading the ROS 2 distribution, RMW, or DDS library, because defaults and schemas change.

---

**Conclusion**

Discovery and network configuration are first-order concerns for any non-trivial ROS 2 deployment. The default Simple Discovery protocol works well on a quiet wired LAN with a modest number of participants, but its multicast dependence and quadratic scaling cause failures on wireless links, containers, large graphs, and routed networks. Effective tuning combines (1) scope control through domain IDs and discovery range, (2) topology control through static peers, Discovery Server, or router-based RMWs, (3) interface and transport pinning, and (4) kernel-level buffer tuning for the data plane, all validated by measurement.

**Related Topics**

- Quality of Service (QoS) profile design and incompatibility debugging
- Shared memory and zero-copy transports (Fast DDS SHM, Cyclone DDS with iceoryx, loaned messages)
- SROS2 security configuration, keystores, and permissions
- Multi-robot fleet architectures with namespaces and domain bridges
- `zenoh-bridge-ros2dds` and WAN connectivity patterns
- Real-time networking with TSN, VLAN, and DSCP traffic prioritization
- Containerized ROS 2 deployments and Kubernetes networking
- Graph introspection tooling (`ros2 doctor`, Fast DDS Monitor, Wireshark RTPS dissector)
- Executor and callback-group tuning for latency under load