## Discovery Configuration at Scale


### Overview

**Discovery** is the mechanism by which ROS 2 processes learn which other processes, topics, services, and actions exist, and match publishers to subscribers. At small scale it works with no configuration. At fleet scale (hundreds of participants, many hosts, containers, Wi-Fi, VPNs, or Kubernetes) it becomes the main source of start-up delay, idle network noise, CPU and memory load, and "nodes cannot see each other" incidents.

Terms used throughout:

- **DDS (Data Distribution Service)**: the publish/subscribe middleware standard beneath most ROS 2 RMW implementations.
- **RMW (ROS Middleware)**: the abstraction layer between the ROS 2 client libraries and a concrete middleware (Fast DDS, Cyclone DDS, Zenoh).
- **Participant**: a middleware-level member of a domain. ROS 2 creates one participant per process context, so all nodes in one process share one.
- **Endpoint**: a DDS DataWriter or DataReader. Each publisher, subscription, service server, and service client contributes one or two endpoints.
- **Domain ID** (`ROS_DOMAIN_ID`): an integer partitioning communication. Participants in different domains never discover each other.
- **SPDP (Simple Participant Discovery Protocol)**: periodic announcements that a participant exists.
- **SEDP (Simple Endpoint Discovery Protocol)**: exchange of endpoint descriptions (topic, type, QoS) between participants that know each other.
- **Lease duration**: how long a participant is considered alive without a refresh announcement.
- **Discovery Server**: a Fast DDS mode where clients discover each other through a central server instead of all-to-all.
- **Zenoh router**: the hub process used by `rmw_zenoh_cpp`, which replaces DDS-style discovery.

**What "at scale" changes**

| Concern | Small system | Large system |
| --- | --- | --- |
| Discovery traffic | Negligible | Dominated by SPDP refresh and SEDP bursts |
| Start-up | Seconds | Tens of seconds, sometimes minutes, with storms |
| Memory and CPU | Negligible | Each participant stores state for every remote endpoint |
| Failure detection | Not noticed | Ghost nodes linger until lease expiry |
| Configuration | Environment variables | Must be generated, versioned, and tested |
| Network assumptions | Multicast works | Multicast is absent or unreliable |

### Cost Model

#### Counting endpoints

A node that does nothing useful still creates endpoints: the six parameter services (each a request reader and a response writer), a parameter-events publisher, and a `/rosout` publisher. A bare node therefore contributes roughly a dozen or more endpoints [Inference]. Each user publisher or subscriber adds one more. ROS 2 also uses an internal `ros_discovery_info` topic that participants use to publish their node-to-endpoint mapping, so graph introspection data is itself discovery-adjacent traffic [Unverified: exact message layout varies by distribution].

Let $N$ be the participant count, $E$ the mean endpoints per participant, and $s$ the mean bytes of one endpoint description.

#### Pair and record counts

Under simple discovery, every pair of participants in the same domain exchanges discovery data:

$$P(N)=\binom{N}{2}=\frac{N(N-1)}{2}$$

Each participant sends its endpoint descriptions to every other participant, so the number of directed endpoint records and the total bytes during convergence are:

$$R_{simple}=N(N-1)E,\qquad V_{simple}=N(N-1)\,E\,s$$

Each participant also stores remote state proportional to $(N-1)E$.

#### Steady-state announcements

With SPDP announcement period $T_a$, each participant announces once per period. For multicast announcements, every other participant receives and processes each one:

$$\text{announcements received per host per second}=\frac{N-1}{T_a}$$

With unicast peer lists, each sender transmits one copy per configured peer. For $P$ peers per participant:

$$\text{wire sends per second}=\frac{N\,P}{T_a}$$

#### Failure detection

A crashed participant is declared gone when its lease expires, so detection time is bounded by the lease duration $D_{lease}$. A conventional rule of thumb is $D_{lease}\ge 3\,T_a$ so that two lost announcements do not cause a false departure [Inference].

#### Server-mediated discovery

In a Discovery Server deployment where the server filters by interest, each client uploads its endpoints once and receives records only for endpoints that match something it has. If a fraction $f$ of other participants' endpoints match a given client:

$$R_{server}\approx N\,E\,\bigl(1+f(N-1)\bigr)$$

The ratio against simple discovery tends to $f$ for large $N$:

$$\frac{R_{server}}{R_{simple}}=\frac{1+f(N-1)}{N-1}\;\longrightarrow\;f$$

#### Domain sharding

Splitting $N$ participants evenly into $k$ domains gives:

$$R_{k}=k\cdot\frac{N}{k}\left(\frac{N}{k}-1\right)E\approx\frac{N^{2}E}{k}$$

#### Worked example ($E=60$, $f=0.1$)

| $N$ | Pairs $P$ | Records received per participant $(N-1)E$ | Total records, simple | Total records, server | Total records, $k=10$ shards |
| --- | --- | --- | --- | --- | --- |
| 50 | 1,225 | 2,940 | 147,000 | 17,700 | 10 × (5×4×60) = 12,000 |
| 100 | 4,950 | 5,940 | 594,000 | 65,400 | 10 × (10×9×60) = 54,000 |
| 200 | 19,900 | 11,940 | 2,388,000 | 250,800 | 10 × (20×19×60) = 228,000 |
| 500 | 124,750 | 29,940 | 14,970,000 | 1,527,000 | 10 × (50×49×60) = 1,470,000 |

At $s=300$ bytes (an assumed figure), $N=100$ moves $594{,}000\times300\approx178$ MB across the whole network during convergence, but each participant receives only about $5{,}940\times300\approx1.8$ MB. Raw bandwidth is rarely the bottleneck on wired LANs. The costs that bite are per-participant CPU for matching, reliable-protocol handshakes and retransmissions, memory for remote state, and lossy links such as Wi-Fi [Inference]. Measure on your hardware rather than trusting the model's absolute values. The model's value is the scaling shape: the number of participants (not nodes) and the endpoints per participant are the two levers.

**Key Points**

- Count **participants**, not nodes. One composed process with 20 nodes is one participant.
- Reduce $N$ (composition, fewer tools), reduce $E$ (lean nodes), or reduce who-sees-whom (domains, peer lists, servers, filters).
- Topology choice changes the exponent. Tuning intervals only changes constants.

### Strategy Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Discovery Topologies and Connection Counts (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Discovery Topologies and Connection Counts (svg_diagram)</text>
<rect x="10" y="45" width="280" height="290" rx="8" fill="#eef4ff" stroke="#3b6bbf" stroke-width="1.5" />
<text x="150" y="68" font-size="13" font-weight="bold" text-anchor="middle" fill="#1d3f7a">A. Simple (all-to-all)</text>
<g stroke="#3b6bbf" stroke-width="1.2">
<line x1="150" y1="105" x2="226" y2="160" />
<line x1="150" y1="105" x2="197" y2="250" />
<line x1="150" y1="105" x2="103" y2="250" />
<line x1="150" y1="105" x2="74" y2="160" />
<line x1="226" y1="160" x2="197" y2="250" />
<line x1="226" y1="160" x2="103" y2="250" />
<line x1="226" y1="160" x2="74" y2="160" />
<line x1="197" y1="250" x2="103" y2="250" />
<line x1="197" y1="250" x2="74" y2="160" />
<line x1="103" y1="250" x2="74" y2="160" />
</g>
<g fill="#ffffff" stroke="#3b6bbf" stroke-width="1.5">
<circle cx="150" cy="105" r="14" />
<circle cx="226" cy="160" r="14" />
<circle cx="197" cy="250" r="14" />
<circle cx="103" cy="250" r="14" />
<circle cx="74" cy="160" r="14" />
</g>
<text x="150" y="109" font-size="11" text-anchor="middle" fill="#111111">1</text>
<text x="226" y="164" font-size="11" text-anchor="middle" fill="#111111">2</text>
<text x="197" y="254" font-size="11" text-anchor="middle" fill="#111111">3</text>
<text x="103" y="254" font-size="11" text-anchor="middle" fill="#111111">4</text>
<text x="74" y="164" font-size="11" text-anchor="middle" fill="#111111">5</text>
<text x="150" y="292" font-size="11" text-anchor="middle" fill="#1d3f7a">N(N-1)/2 = 10 links for N = 5</text>
<text x="150" y="311" font-size="10" text-anchor="middle" fill="#333333">grows quadratically; needs multicast or peer lists</text>
<rect x="310" y="45" width="280" height="290" rx="8" fill="#effaf0" stroke="#2f8f46" stroke-width="1.5" />
<text x="450" y="68" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e2c">B. Server or router mediated</text>
<rect x="390" y="100" width="120" height="44" rx="5" fill="#ffffff" stroke="#2f8f46" stroke-width="1.5" />
<text x="450" y="119" font-size="11" text-anchor="middle" fill="#111111">Discovery Server</text>
<text x="450" y="135" font-size="10" text-anchor="middle" fill="#333333">or Zenoh router</text>
<g stroke="#2f8f46" stroke-width="1.2">
<line x1="450" y1="144" x2="345" y2="236" />
<line x1="450" y1="144" x2="397" y2="236" />
<line x1="450" y1="144" x2="450" y2="236" />
<line x1="450" y1="144" x2="503" y2="236" />
<line x1="450" y1="144" x2="555" y2="236" />
</g>
<g fill="#ffffff" stroke="#2f8f46" stroke-width="1.5">
<circle cx="345" cy="250" r="14" />
<circle cx="397" cy="250" r="14" />
<circle cx="450" cy="250" r="14" />
<circle cx="503" cy="250" r="14" />
<circle cx="555" cy="250" r="14" />
</g>
<text x="345" y="254" font-size="11" text-anchor="middle" fill="#111111">1</text>
<text x="397" y="254" font-size="11" text-anchor="middle" fill="#111111">2</text>
<text x="450" y="254" font-size="11" text-anchor="middle" fill="#111111">3</text>
<text x="503" y="254" font-size="11" text-anchor="middle" fill="#111111">4</text>
<text x="555" y="254" font-size="11" text-anchor="middle" fill="#111111">5</text>
<text x="450" y="292" font-size="11" text-anchor="middle" fill="#1b5e2c">N = 5 links to the hub</text>
<text x="450" y="311" font-size="10" text-anchor="middle" fill="#333333">linear control traffic; hub is a dependency</text>
<rect x="610" y="45" width="280" height="290" rx="8" fill="#fff6e9" stroke="#c9822b" stroke-width="1.5" />
<text x="750" y="68" font-size="13" font-weight="bold" text-anchor="middle" fill="#7a4a0d">C. Sharded domains + bridge</text>
<rect x="620" y="95" width="120" height="150" rx="6" fill="#ffffff" stroke="#c9822b" stroke-dasharray="4,3" />
<rect x="760" y="95" width="120" height="150" rx="6" fill="#ffffff" stroke="#c9822b" stroke-dasharray="4,3" />
<text x="680" y="112" font-size="10" text-anchor="middle" fill="#7a4a0d">domain 11</text>
<text x="820" y="112" font-size="10" text-anchor="middle" fill="#7a4a0d">domain 12</text>
<g stroke="#c9822b" stroke-width="1.2">
<line x1="655" y1="150" x2="705" y2="150" />
<line x1="655" y1="150" x2="680" y2="210" />
<line x1="705" y1="150" x2="680" y2="210" />
<line x1="795" y1="150" x2="845" y2="150" />
<line x1="795" y1="150" x2="820" y2="210" />
<line x1="845" y1="150" x2="820" y2="210" />
</g>
<g fill="#ffffff" stroke="#c9822b" stroke-width="1.5">
<circle cx="655" cy="150" r="12" />
<circle cx="705" cy="150" r="12" />
<circle cx="680" cy="210" r="12" />
<circle cx="795" cy="150" r="12" />
<circle cx="845" cy="150" r="12" />
<circle cx="820" cy="210" r="12" />
</g>
<line x1="740" y1="230" x2="760" y2="230" stroke="#c9822b" stroke-width="2" stroke-dasharray="3,2" />
<text x="750" y="262" font-size="10" text-anchor="middle" fill="#7a4a0d">bridge (allowlist)</text>
<text x="750" y="292" font-size="11" text-anchor="middle" fill="#7a4a0d">about N^2 E / k records</text>
<text x="750" y="311" font-size="10" text-anchor="middle" fill="#333333">local discovery; cross-domain by policy</text>
<text x="450" y="365" font-size="11" text-anchor="middle" fill="#333333">The panels are alternatives, and hybrids are common (for example B inside each shard of C).</text>
<text x="450" y="385" font-size="11" text-anchor="middle" fill="#333333">Link counts show discovery relationships only, and user data is normally exchanged directly between participants.</text>
</svg>

| Strategy | Mechanism | Needs multicast | Scaling shape | Single point of failure | Typical fit |
| --- | --- | --- | --- | --- | --- |
| Simple discovery, multicast | SPDP multicast + SEDP unicast | Yes | Quadratic | None | Small wired LAN |
| Static peers / unicast lists | SPDP to configured addresses | No | Quadratic in list size, controllable by role | None | Small or role-structured fixed fleets |
| Discovery range limits | Restrict to localhost or subnet | Depends | Reduces $N$ visible | None | Isolating dev machines, single-host stacks |
| Fast DDS Discovery Server | Server mediates, filters by interest | No | Near-linear [Inference] | Server (mitigated by redundancy) | Large, containerized, or routed deployments |
| Zenoh routers | Router graph, liveliness tokens | No | Router-dependent [Unverified at scale] | Router (mitigated by meshing) | Large fleets, WAN, NAT |
| Domain sharding + bridge | Partition graph | Per shard | $N^2/k$ | Bridge per link | Fleets with natural cells or robots |

```mermaid
flowchart TD
    A["Participants on one domain exceed about 100?"] -->|no| B["Is multicast reliable end to end?"]
    A -->|yes| C["Do participants need to see all others?"]
    B -->|yes| D["Keep simple discovery; monitor convergence time"]
    B -->|no| E["Static peers, role-based lists"]
    C -->|"no, natural cells"| F["Shard by domain; bridge allowlisted topics"]
    C -->|yes| G["Fast DDS: Discovery Server; Zenoh: router mesh"]
    F --> H["Inside each shard: apply the same question again"]
    E --> I["Peer lists grow with N?"]
    I -->|yes| G
    I -->|no| J["Generate lists from inventory; test asymmetric reachability"]
```

### Narrowing Discovery Scope

The cheapest optimization is to make fewer participants see each other.

#### Environment variables

| Variable | Values | Effect | Notes |
| --- | --- | --- | --- |
| `ROS_DOMAIN_ID` | 0 to 232 | Hard partition of discovery and data | Domains 0 to 101 are the conventional safe range because of Linux ephemeral-port overlap on default RTPS port mapping |
| `ROS_AUTOMATIC_DISCOVERY_RANGE` | `SUBNET`, `LOCALHOST`, `OFF`, `SYSTEM_DEFAULT` | Limits automatic discovery reach | Iron and later; support differs by RMW [Unverified per RMW] |
| `ROS_STATIC_PEERS` | Semicolon-separated addresses | Adds explicit unicast peers | Iron and later; support differs by RMW [Unverified per RMW] |
| `ROS_LOCALHOST_ONLY` | `1` | Loopback only | Older mechanism, superseded by the range variable |
| `ROS_DISCOVERY_SERVER` | `ip:port;ip:port` | Fast DDS client mode | Fast DDS only |
| `ROS_SUPER_CLIENT` | `TRUE` | Tools see the full graph in server mode | Fast DDS only |

A typical fleet policy: `LOCALHOST` for simulation containers and unit tests, `SUBNET` or static peers for production robots, and an explicit server or router address for anything crossing subnets.

#### Reduce endpoints per participant

Every service, publisher, and subscriber adds discovery state. Nodes that do not need parameter services or rosout publishing can drop them.

```cpp
// src/lean_node.cpp
#include <rclcpp/rclcpp.hpp>

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);

  rclcpp::NodeOptions options;
  options.start_parameter_services(false);        // removes the 6 parameter services
  options.start_parameter_event_publisher(false); // removes /parameter_events publisher
  options.enable_rosout(false);                   // removes /rosout publisher

  auto node = std::make_shared<rclcpp::Node>("lean_node", options);
  rclcpp::spin(node);
  rclcpp::shutdown();
  return 0;
}
```

```python
# lean_node.py
import rclpy
from rclpy.node import Node


def main():
    rclpy.init()
    node = Node(
        "lean_node",
        enable_rosout=False,
        start_parameter_services=False,
        start_parameter_event_publisher=False,
    )
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.try_shutdown()


if __name__ == "__main__":
    main()
```

For nodes that cannot change code, `--ros-args --disable-rosout-logs` removes the rosout publisher.

**Trade-offs:** without parameter services, `ros2 param` cannot inspect or change that node. Without rosout, log messages no longer appear on `/rosout` (they still print to the console). Keep these features on for nodes that operators need to tune or inspect, and apply the lean profile to high-count, low-interaction nodes.

#### Reduce participants

- **Component composition:** several nodes in one container process share one participant, one set of sockets, and one discovery announcement. This is usually the largest single saving on a robot with many nodes.
- **Limit operator tools:** each `rviz2`, `rqt`, `ros2 topic echo`, web bridge, or recording process is a participant. Prefer one recorder and one long-lived census node over repeated short-lived CLI invocations.
- **Avoid polling loops** like `while true; do ros2 topic list; done`. They create and destroy participants repeatedly (or churn the daemon), producing continual discovery traffic.
- **Run the CLI daemon deliberately.** The ROS 2 daemon is a participant per user and domain. Many operators on one network mean many daemons. In scripts, `--no-daemon` avoids spawning one, at the cost of slower commands.

### Fast DDS Discovery Server

#### Architecture

In server mode, clients announce themselves to one or more servers instead of to every peer. Servers hold the discovery database and tell each client about the remote endpoints relevant to it. User data still flows directly between participants, so client hosts must remain mutually reachable [Unverified for every transport configuration; verify with a packet capture]. Discovery Server v2, the default in current Fast DDS releases [Unverified], filters by interest, so a client learns only about endpoints it could match. This is why the plain `ros2` CLI, which has no topic interest of its own, sees a filtered view unless it runs as a **super client**.

```mermaid
sequenceDiagram
    participant A as Client A (publishes /scan)
    participant S as Discovery Server
    participant B as Client B (subscribes /scan)
    participant C as Client C (unrelated topics)
    A->>S: Announce participant and endpoints
    B->>S: Announce participant and endpoints
    C->>S: Announce participant and endpoints
    S-->>A: Info about B (matching endpoint)
    S-->>B: Info about A (matching endpoint)
    Note over S,C: C receives nothing about A or B (interest filtering)
    A->>B: User data sent directly (peer to peer)
    Note over A,B: Server is only needed for new discoveries and departures
```

#### Running servers

```bash
# Server 0 on host 192.168.1.10
fastdds discovery -i 0 -l 192.168.1.10 -p 11811

# Server 1 on host 192.168.1.11 (redundant)
fastdds discovery -i 1 -l 192.168.1.11 -p 11811
```

Flag names and extra options such as persistent backup mode differ by Fast DDS release [Unverified], so check `fastdds discovery -h` on your installation.

```ini
# /etc/systemd/system/fastdds-discovery.service
[Unit]
Description=Fast DDS Discovery Server 0
After=network-online.target
Wants=network-online.target

[Service]
User=ros
ExecStart=/bin/bash -c 'source /opt/ros/jazzy/setup.bash && exec fastdds discovery -i 0 -l 192.168.1.10 -p 11811'
Restart=always
RestartSec=1
LimitNOFILE=65536

[Install]
WantedBy=multi-user.target
```

Clients, one process or the whole host environment:

```bash
# Position in the list equals server id: first entry is server 0, second is server 1
export ROS_DISCOVERY_SERVER="192.168.1.10:11811;192.168.1.11:11811"

# Only server 1 reachable? Leave the first position empty
export ROS_DISCOVERY_SERVER=";192.168.1.11:11811"

# Operator tools that must see the whole graph
export ROS_SUPER_CLIENT=TRUE
ros2 daemon stop
ros2 node list
```

Use numeric IP addresses in `ROS_DISCOVERY_SERVER`. Hostname resolution support differs across releases [Unverified].

#### XML profile for explicit control

Environment variables suit most deployments. An XML profile (set with `FASTRTPS_DEFAULT_PROFILES_FILE`) is used when you need server identity, timing, or transport options. Server profile:

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <participant profile_name="ds_server_0" is_default_profile="true">
    <rtps>
      <prefix>44.53.00.5f.45.50.52.4f.53.49.4d.41</prefix>
      <builtin>
        <discovery_config>
          <discoveryProtocol>SERVER</discoveryProtocol>
        </discovery_config>
        <metatrafficUnicastLocatorList>
          <locator>
            <udpv4>
              <address>192.168.1.10</address>
              <port>11811</port>
            </udpv4>
          </locator>
        </metatrafficUnicastLocatorList>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

Client (super client) profile:

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <participant profile_name="ds_super_client" is_default_profile="true">
    <rtps>
      <builtin>
        <discovery_config>
          <discoveryProtocol>SUPER_CLIENT</discoveryProtocol>
          <discoveryServersList>
            <RemoteServer prefix="44.53.00.5f.45.50.52.4f.53.49.4d.41">
              <metatrafficUnicastLocatorList>
                <locator>
                  <udpv4>
                    <address>192.168.1.10</address>
                    <port>11811</port>
                  </udpv4>
                </locator>
              </metatrafficUnicastLocatorList>
            </RemoteServer>
          </discoveryServersList>
        </discovery_config>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

The GUID prefix encodes the server id, and the third byte changes per id (`44.53.00...` for id 0, `44.53.01...` for id 1) [Unverified: confirm against the Fast DDS documentation for your version]. Whether an XML profile combines with `ROS_DISCOVERY_SERVER` in the ROS RMW layer or the environment variable overrides the profile's discovery section is version-dependent [Unverified], so test the combination you ship.

#### Redundancy and federation

- **Redundant servers:** list two or more servers in every client. A client announces to all of them, so losing one does not stop new discoveries.
- **Established matches** generally keep exchanging data if the server dies, but **new** participants and departures are not noticed until a server returns [Unverified for all versions; test by killing the server].
- **Server-to-server links** let servers act as clients of each other so that a site server can exchange information with other sites. Combine with per-site client lists to build a hierarchy [Unverified: configuration details are release-specific].
- **Restart behavior:** a restarted server starts empty unless a persistence (backup) mode is enabled. Clients re-announce, but a restart creates a mini start-up storm. Prefer a supervisor with fast restart and avoid restarting all servers at once.

#### Operational caveats

- Clients configured with different server lists form **silently partitioned graphs**. Treat the list as a versioned, fleet-wide setting.
- Mixing server clients and simple-discovery participants on one domain gives asymmetric visibility. Standardize per domain.
- Filtered views confuse debugging. When `ros2 topic list` looks wrong, test with `ROS_SUPER_CLIENT=TRUE` before concluding anything is missing.

### Fast DDS Simple Discovery Tuning

When staying with simple discovery (small fleets, controlled LANs), the knobs are timing, transports, and scope filters. Values below are illustrative.

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <participant profile_name="tuned_simple" is_default_profile="true">
    <rtps>
      <builtin>
        <discovery_config>
          <discoveryProtocol>SIMPLE</discoveryProtocol>
          <leaseDuration>
            <sec>30</sec>
          </leaseDuration>
          <leaseAnnouncement>
            <sec>5</sec>
          </leaseAnnouncement>
          <initialAnnouncements>
            <count>5</count>
            <period>
              <nanosec>200000000</nanosec>
            </period>
          </initialAnnouncements>
          <ignoreParticipantFlags>FILTER_DIFFERENT_HOST</ignoreParticipantFlags>
        </discovery_config>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

| Setting | Effect | Trade-off |
| --- | --- | --- |
| `leaseAnnouncement` (announcement period $T_a$) | Longer period lowers steady-state traffic by a factor $\propto 1/T_a$ | Slower recovery if announcements are lost |
| `leaseDuration` ($D_{lease}$) | Longer lease tolerates more loss before declaring departure | Ghost nodes persist longer after a crash |
| `initialAnnouncements` | Burst of fast announcements at start-up | Faster convergence, larger start-up storm when many start together |
| `ignoreParticipantFlags` | Ignore participants by locality (for example `FILTER_DIFFERENT_HOST` for host-local stacks) | Cuts $N$ visible, but breaks cross-host communication on that profile |

The default announcement period and lease duration in Fast DDS are of the order of a few seconds and about twenty seconds respectively [Unverified: check your installed version]. Keep $D_{lease}\ge 3T_a$.

**Transports.** Fast DDS can use shared memory for same-host traffic and UDP otherwise. Shared memory across containers requires a shared `/dev/shm` and compatible users. If discovery works across hosts but same-host containers cannot talk, force UDP for them. The `FASTDDS_BUILTIN_TRANSPORTS` environment variable (for example `UDPv4`) is available in recent releases [Unverified], or use a profile with `useBuiltinTransports` disabled and an explicit UDP transport.

### Cyclone DDS Configuration

Cyclone DDS has no discovery server. Scale comes from unicast peers, careful participant-index handling, and scope control.

```xml
<!-- /etc/robot/cyclonedds.xml; set CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml -->
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain Id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="eth0"/>
      </Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <MaxAutoParticipantIndex>60</MaxAutoParticipantIndex>
      <Peers>
        <Peer address="192.168.1.10"/>
        <Peer address="192.168.1.11"/>
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
```

Element names and accepted values vary by Cyclone release [Unverified], so validate this file against the schema shipped with your installed version.

| Setting | Purpose | Scale consideration |
| --- | --- | --- |
| `NetworkInterface` | Pin discovery and data to one adapter | Mandatory on multi-homed hosts (Wi-Fi, VPN, Docker bridges) |
| `AllowMulticast` | `false` for unicast only; recent releases also offer a mode that uses multicast for SPDP only [Unverified] | Use unicast-only where multicast is unreliable |
| `Peers` | Explicit unicast peer addresses | **Not transitive** (see below) |
| `ParticipantIndex` | `auto` probes for a free index | Each process on a host needs a distinct index |
| `MaxAutoParticipantIndex` | Upper bound of probing | Must exceed the number of Cyclone participants on one host. The default is small [Unverified] |
| SPDP interval setting | Announcement period | Longer period lowers steady traffic, slower failure detection |

#### Peers are not transitive

If host A lists B and B lists C, A does not learn about C through B. Cyclone peer lists therefore grow with the number of hosts each participant must reach. This is the quadratic problem in a different form, and it is also an opportunity: **peer lists can encode who actually needs to talk to whom**.

**Role-based peer lists.** In a fleet where robots talk only to servers and operators (not to each other), give each robot a list containing only server and operator hosts. Robot-to-robot discovery then disappears, and discovery load per robot is bounded by the number of non-robot hosts instead of by fleet size. Keep lists symmetric (if A lists B then B lists A) because behavior with one-sided peers is implementation-dependent [Unverified].

#### Participant index exhaustion

Cyclone allocates unicast ports from the participant index. With `auto`, each process on a host takes the next free index up to `MaxAutoParticipantIndex`. A host running more participant processes than that limit fails to create participants. Size the setting to the worst-case process count per host plus headroom, and remember each CLI invocation, rviz instance, and recorder counts.

### Zenoh Router Discovery

`rmw_zenoh_cpp` replaces DDS-style discovery with routers and liveliness-based graph tracking. Each process opens a Zenoh session that connects to a router, and the router mesh carries the discovery information. Availability and support tier depend on the ROS distribution [Unverified per distribution].

```bash
export RMW_IMPLEMENTATION=rmw_zenoh_cpp

# Router host
ros2 run rmw_zenoh_cpp rmw_zenohd

# Every other process
export ZENOH_SESSION_CONFIG_URI=/etc/robot/zenoh_session.json5
ros2 run demo_nodes_cpp talker
```

```json5
// /etc/robot/zenoh_session.json5 (key names follow the Zenoh configuration schema; verify for your release)
{
  mode: "client",
  connect: { endpoints: ["tcp/192.168.1.10:7447", "tcp/192.168.1.11:7447"] },
  scouting: { multicast: { enabled: false } },
}
```

```json5
// /etc/robot/zenoh_router.json5: join routers into a mesh across sites
{
  mode: "router",
  listen: { endpoints: ["tcp/0.0.0.0:7447"] },
  connect: { endpoints: ["tcp/site-b-router.example.net:7447"] },
}
```

Guidance:

- A session in client mode talks only to its routers and does not form direct links to every peer, which limits fan-out. Peer mode with gossip scouting can create more direct links. Check the shipped default session configuration and set the mode, scouting, and endpoints explicitly [Unverified].
- Provide at least two router endpoints in every session and supervise routers like any critical service.
- Nodes may wait or fail at start-up if no router is reachable, with the retry behavior controlled by environment settings [Unverified: variable name and default vary by release]. Order router start-up before nodes.
- Domain separation under Zenoh is carried in the key expressions rather than in port mapping. Verify isolation with a test rather than assuming DDS semantics [Unverified].
- Router, session configuration schema, and environment variable names change between releases. Pin versions and test upgrades.

### Timing, Liveliness, and Start-up Storms

#### Choosing announcement and lease values

| Goal | Direction | Cost |
| --- | --- | --- |
| Lower steady-state traffic and CPU | Increase $T_a$ | Slower recovery after loss, longer worst-case detection |
| Faster detection of dead peers | Decrease $D_{lease}$ | More false departures on lossy links |
| Lossy wireless | Increase $D_{lease}$ and keep $D_{lease}\ge 3T_a$ | Ghost nodes visible for longer |
| Large simultaneous start | Moderate initial announcements | Slower first discovery |

Always change timing on **all** participants of a domain together. Mismatched leases cause one side to expire the other while the other does not.

#### Staggering start-up

When 200 participants boot simultaneously after a power event, the network sees every participant announce and exchange endpoints at once. Add jitter between machine boots and between process groups.

```ini
# /etc/systemd/system/robot-bringup.service.d/jitter.conf
[Service]
# $$ is a literal dollar sign in systemd unit files
ExecStartPre=/bin/bash -c 'sleep $$((RANDOM % 20))'
```

Start infrastructure (servers, routers, bridges) before robots, and robots before operator tooling. Use `After=` and health checks so that nodes do not start against a missing server.

#### Reconnect storms

After a network partition heals, every participant on both sides re-discovers the other side at once. Mitigations: keep partitions small (domains or cells), avoid restarting every process on reconnect, use longer leases on unreliable links, and test with a deliberate partition.

### Host Resource Limits

Each participant opens several sockets and, in some middlewares, memory-mapped regions. Dense hosts (many containers or processes per machine) hit OS limits before the network does.

```bash
# Check current limits for the service user
ulimit -n                              # open file descriptors
cat /proc/sys/net/ipv4/ip_local_port_range
cat /proc/sys/net/core/rmem_max
```

```ini
# In the unit file for dense hosts
[Service]
LimitNOFILE=65536
```

| Limit | Symptom when exceeded | Action |
| --- | --- | --- |
| File descriptors | Participant creation fails with socket errors | Raise `LimitNOFILE`; reduce participants via composition |
| Ephemeral port overlap | Random bind failures for high participant indices or high domain IDs | Keep domain IDs low, or narrow the ephemeral range |
| Socket receive buffer | Dropped discovery or data bursts under load | Raise `net.core.rmem_max` and verify RMW buffer settings |
| Memory | Growth with remote endpoint state | Reduce $N$ visible or $E$ per participant |

### Inventory-Driven Configuration Management

At scale, discovery files must come from a single source of truth, not hand edits. The generator below emits a Cyclone configuration per host from an inventory of hosts, roles, and allowed role links, producing role-based symmetric peer lists.

```yaml
# inventory.yaml
site: plant-a
interface: eth0
max_participants_per_host: 40
hosts:
  - {name: robot-01, address: 192.168.10.11, role: robot}
  - {name: robot-02, address: 192.168.10.12, role: robot}
  - {name: robot-03, address: 192.168.10.13, role: robot}
  - {name: fleet-01, address: 192.168.10.2,  role: server}
  - {name: ops-01,   address: 192.168.10.3,  role: operator}
links:            # symmetric role pairs that must discover each other
  - [robot, server]
  - [operator, server]
  - [operator, robot]
```

```python
#!/usr/bin/env python3
# tools/gen_discovery.py
import argparse
import pathlib
from xml.sax.saxutils import quoteattr

import yaml

TEMPLATE = """<CycloneDDS xmlns="https://cdds.io/config">
  <Domain Id="any">
    <General>
      <Interfaces>
        <NetworkInterface name={iface}/>
      </Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <MaxAutoParticipantIndex>{max_index}</MaxAutoParticipantIndex>
      <Peers>
{peers}
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
"""


def peers_for(host, hosts, links):
    allowed = set()
    for a, b in links:
        if host["role"] == a:
            allowed.add(b)
        if host["role"] == b:
            allowed.add(a)
    return [
        h for h in hosts
        if h["name"] != host["name"] and h["role"] in allowed
    ]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("inventory")
    parser.add_argument("--out", default="out")
    args = parser.parse_args()

    inv = yaml.safe_load(pathlib.Path(args.inventory).read_text())
    hosts, links = inv["hosts"], inv["links"]
    total_edges = 0

    for host in hosts:
        peers = peers_for(host, hosts, links)
        total_edges += len(peers)
        peer_xml = "\n".join(
            f"        <Peer address={quoteattr(p['address'])}/>" for p in peers
        )
        xml = TEMPLATE.format(
            iface=quoteattr(inv["interface"]),
            max_index=inv["max_participants_per_host"],
            peers=peer_xml,
        )
        target = pathlib.Path(args.out) / host["name"]
        target.mkdir(parents=True, exist_ok=True)
        (target / "cyclonedds.xml").write_text(xml)
        print(f"{host['name']}: {len(peers)} peers")

    n = len(hosts)
    print(f"directed peer entries: {total_edges} (full mesh would be {n * (n - 1)})")


if __name__ == "__main__":
    main()
```

**Output** (illustrative, for the inventory above):

```text
robot-01: 2 peers
robot-02: 2 peers
robot-03: 2 peers
fleet-01: 4 peers
ops-01: 4 peers
directed peer entries: 14 (full mesh would be 20)
```

Practices that apply regardless of RMW:

- Keep the inventory, generated files, and the environment file that sets `ROS_DOMAIN_ID`, `RMW_IMPLEMENTATION`, and discovery variables in version control, and deploy them atomically per host.
- Fail CI if the generated peer graph is not symmetric or if any host exceeds a peer-count budget.
- Stamp each deployment with a configuration version and expose it (for example as a ROS parameter or log line) so mixed-version fleets are detectable.
- Roll changes out in canary waves. Discovery settings load when a participant is created, so a change takes effect only after process restart.

### Security Interaction

Enabling SROS2 (DDS-Security, which adds certificate-based authentication, signed permissions, and encryption) adds an authentication handshake between each pair of matched participants. In simple discovery that is one handshake per pair, so the quadratic cost in the model above also multiplies by cryptographic work, and start-up of large secured domains is noticeably slower [Inference]. Discovery protection can additionally enlarge discovery messages. Server-mediated discovery combined with security is supported in Fast DDS [Unverified for every version], so verify the combination you plan to ship. Role-based peer lists and domain sharding reduce handshake counts in the same way they reduce discovery records. Do not expose Discovery Server or Zenoh router ports to untrusted networks, because a discovery hub reveals graph structure even when data is protected.

### Observability

#### Long-lived graph census

Instead of looping CLI commands, run one lean node that samples the graph and logs counts.

```python
#!/usr/bin/env python3
# tools/graph_census.py
import rclpy
from rclpy.node import Node


class GraphCensus(Node):
    def __init__(self):
        super().__init__(
            "graph_census",
            enable_rosout=False,
            start_parameter_services=False,
            start_parameter_event_publisher=False,
        )
        self.create_timer(10.0, self.sample)

    def sample(self):
        nodes = self.get_node_names_and_namespaces()
        topics = self.get_topic_names_and_types()
        pubs = sum(self.count_publishers(name) for name, _ in topics)
        subs = sum(self.count_subscribers(name) for name, _ in topics)
        self.get_logger().info(
            f"nodes={len(nodes)} topics={len(topics)} "
            f"publishers={pubs} subscribers={subs}"
        )


def main():
    rclpy.init()
    node = GraphCensus()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.try_shutdown()


if __name__ == "__main__":
    main()
```

**Output** (illustrative):

```text
[INFO] [1767680000.123456789] [graph_census]: nodes=104 topics=2143 publishers=2210 subscribers=2188
```

In Discovery Server mode, run the census with `ROS_SUPER_CLIENT=TRUE`, otherwise it reports a filtered view. Export these numbers to your metrics system and alarm on sudden drops (partition) or steady growth (leaks of participants from short-lived tools).

#### Convergence probe

This measures how long a **late joiner** takes to see an expected number of worker nodes, which is a direct proxy for discovery health.

```python
#!/usr/bin/env python3
# tools/discovery_probe.py
"""
Usage:
  discovery_probe.py worker <index> <num_publishers>
  discovery_probe.py probe <expected_workers> [timeout_s]
"""
import sys
import time

import rclpy
from rclpy.node import Node
from std_msgs.msg import Empty


def run_worker(index: int, num_pubs: int) -> int:
    rclpy.init()
    node = Node(f"worker_{index}")
    pubs = [
        node.create_publisher(Empty, f"probe/w{index}/t{k}", 1)
        for k in range(num_pubs)
    ]
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        del pubs
        node.destroy_node()
        rclpy.try_shutdown()
    return 0


def run_probe(expected: int, timeout_s: float) -> int:
    rclpy.init()
    node = Node(
        "probe",
        enable_rosout=False,
        start_parameter_services=False,
        start_parameter_event_publisher=False,
    )
    t0 = time.monotonic()
    seen = 0
    try:
        while time.monotonic() - t0 < timeout_s:
            rclpy.spin_once(node, timeout_sec=0.05)
            names = {
                n for n, _ in node.get_node_names_and_namespaces()
                if n.startswith("worker_")
            }
            seen = len(names)
            if seen >= expected:
                print(f"converged: {seen} workers in {time.monotonic() - t0:.2f}s")
                return 0
        print(f"timeout: saw {seen}/{expected} workers after {timeout_s:.0f}s")
        return 1
    finally:
        node.destroy_node()
        rclpy.try_shutdown()


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "worker":
        sys.exit(run_worker(int(sys.argv[2]), int(sys.argv[3])))
    sys.exit(run_probe(int(sys.argv[2]), float(sys.argv[3]) if len(sys.argv) > 3 else 120.0))
```

```bash
# 100 workers, each its own participant with 20 publishers
for i in $(seq 1 100); do python3 tools/discovery_probe.py worker "$i" 20 & done
sleep 10
python3 tools/discovery_probe.py probe 100 120
kill $(jobs -p)
```

**Output** (illustrative; values depend heavily on hardware, RMW, and configuration):

```text
converged: 100 workers in 6.84s
```

Repeat the experiment per candidate configuration (simple, static peers, server, router) and per $N$, and record the median and the tail. Run it from a separate host to include the real network.

#### Packet-level view

Domain $d$ uses the UDP port window $7400+250d$ through $7649+250d$ under default RTPS port mapping. Count what is actually on the wire:

```bash
# domain 0 shown: discovery multicast 7400, user multicast 7401,
# unicast discovery 7410+2p, unicast user data 7411+2p
sudo tshark -i eth0 -a duration:30 -f 'udp portrange 7400-7649' \
  -Y rtps -T fields -e udp.dstport | sort | uniq -c | sort -rn | head
```

**Output** (illustrative):

```text
   4120 7400
   1893 7412
   1766 7410
    312 7413
```

A large count on the discovery multicast port that grows with $N$ indicates SPDP multicast load. Many packets to unicast discovery ports indicate SEDP or peer-list traffic. Non-RTPS Zenoh traffic uses its own TCP ports (default `7447` for routers [Unverified]).

### Failure Modes

| Failure | Cause | Effect | Mitigation |
| --- | --- | --- | --- |
| Server or router down | Crash, host reboot | New participants cannot be discovered, departures unseen | Redundant servers or routers, supervision, fast restart |
| Partitioned graph | Clients configured with different server lists or different peers | Subsets silently cannot see each other | Single versioned config source, census alarms |
| Ghost nodes | Crash with long lease | Dead nodes appear in the graph | Tune $D_{lease}$, monitor heartbeats at application level |
| False departures | Lease too short for lossy link | Nodes flap, spurious re-matches | Raise $D_{lease}$, keep $D_{lease}\ge 3T_a$ |
| Start-up storm | Simultaneous boot | Long convergence, drops | Jitter, boot order, initial-announcement tuning |
| Participant index exhaustion | More processes per host than the index limit | Participant creation fails | Raise limit, compose nodes |
| Descriptor exhaustion | Dense hosts, many participants | Socket errors | Raise limits, reduce participants |
| One-sided peers | Asymmetric peer lists | Intermittent or one-way visibility | Generate symmetric lists, test both directions |
| Wrong interface | Multi-homed host | Discovery on VPN or Docker bridge | Pin interface explicitly |
| Filtered tools | Server mode without super client | CLI reports missing endpoints that exist | `ROS_SUPER_CLIENT=TRUE` for operator tools |

### Capacity Planning Procedure

1. **Inventory participants and endpoints.** Count processes per host (participants) and measure endpoints per participant on a representative robot with the census tool and `ros2 topic info -v` samples.
2. **Compute the model.** Evaluate $R_{simple}$, per-participant received records $(N-1)E$, and SPDP rate $(N-1)/T_a$ at the target fleet size and at 2x headroom.
3. **Pick a topology** from the strategy table using the model's output and your network constraints (multicast availability, NAT, containers).
4. **Reduce the load first.** Compose nodes, apply lean node options where safe, and cap operator tools, then recompute.
5. **Prototype and measure.** Run the convergence probe at the target $N$ on real hosts, under normal and degraded network conditions (use `tc netem` to add delay and loss).
6. **Set timing parameters** with $D_{lease}\ge 3T_a$ and test partition and recovery.
7. **Automate** configuration generation, validation, and canary rollout.
8. **Monitor** graph counts, convergence time of a scheduled probe, and discovery-server or router health continuously.
9. **Re-run** the procedure whenever the fleet size, node set, or network changes materially.

### Architectural Decision Points

**1. At what size do we leave multicast simple discovery?**

*Recommendation:* leave it as soon as any host group is on Wi-Fi, a VPN, containers, or multiple subnets, or when measured convergence on a wired LAN exceeds your start-up budget. A common practical range for leaving is on the order of a hundred participants on one domain [Inference], but measure instead of using a fixed number.

**2. Discovery Server, router, static peers, or sharded domains?**

*Recommendation:* use role-based static peers when each participant only needs a small, stable set of counterparts. Use a Discovery Server (Fast DDS) or router mesh (Zenoh) for large, dynamic, or containerized sets. Shard by domain when the system has natural cells or per-robot boundaries and add a bridge only for allowlisted topics.

**3. How many servers or routers, and where?**

*Recommendation:* at least two per site on separate hosts and power domains, listed in every client, supervised with fast restart. Do not co-locate both on the same host as heavy workloads.

**4. Who may be a participant?**

*Recommendation:* budget operator and debug participants explicitly. Provide shared tools (one census, one recorder, one bridge) instead of letting every engineer attach a full toolchain to production domains.

**5. Lean nodes or full-featured nodes?**

*Recommendation:* keep parameter services and rosout on nodes that operators tune or inspect, and drop them on high-count, low-interaction nodes. Prefer composition over per-node processes first, since it saves more with no feature loss.

**6. What are the lease and announcement values?**

*Recommendation:* keep the defaults until measurements justify change. On lossy wireless, raise $D_{lease}$ while keeping $D_{lease}\ge 3T_a$. Change all participants of a domain together and canary the change.

**7. Where does configuration truth live?**

*Recommendation:* in version control as an inventory plus a generator, with CI checks for peer symmetry and peer-count budgets, and deployment stamped with a version visible at runtime.

**8. What do we test continuously?**

*Recommendation:* a scheduled convergence probe from an independent host, a deliberate server-kill test in staging, and a partition-and-heal test, each with pass or fail thresholds.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Nodes on different hosts never appear | Different domain or RMW, firewall, multicast blocked | Compare `ROS_DOMAIN_ID` and `RMW_IMPLEMENTATION`; test multicast with `ros2 multicast receive` and `ros2 multicast send`; allow the domain's UDP window |
| Discovery works for minutes then fades | Multicast group membership expiring (for example IGMP snooping without a querier), AP multicast timeout | Switch IGMP settings, or move to unicast peers |
| `ros2 topic list` incomplete in server mode | Filtered view | `ROS_SUPER_CLIENT=TRUE`; `ros2 daemon stop`; retry |
| Server running but clients do not discover | Wrong server list order or id, hostname instead of IP, firewall on the server port | Verify list positions and server ids, use IPs, check port `11811` reachability |
| Works with one server, breaks when it restarts | No redundancy, no persistence, clients not reconnecting as expected | Add second server, test restart in staging |
| Intermittent one-way visibility with peers | Asymmetric peer lists | Generate symmetric lists; capture packets on both ends |
| Participant creation fails on dense hosts | Participant index limit or descriptor limit | Raise `MaxAutoParticipantIndex`, `LimitNOFILE`; compose nodes |
| Bursty start-up delays | Storm on simultaneous boot | Add jitter, order infrastructure first |
| Ghost nodes remain after crash | Lease duration | Check lease setting; use application heartbeats for fast detection |
| High CPU on idle fleet | Frequent announcements, many participants, polling tools | Increase $T_a$, reduce participants, remove polling loops |
| High discovery traffic after enabling security | Handshakes per pair | Reduce visible pairs via roles, domains, or servers |
| Zenoh nodes hang at start | Router unreachable | Check router process, endpoint config, start order |

**Key Points**

- Discovery cost scales with participants squared and endpoints per participant, so reduce $N$, reduce $E$, or change who sees whom. Interval tuning only moves constants.
- Compose nodes, drop unneeded parameter and rosout endpoints, and limit tool participants before touching middleware settings.
- Use multicast only where it is reliable end to end. Elsewhere use role-based symmetric peer lists, a Discovery Server, a Zenoh router mesh, or sharded domains with bridges.
- Fast DDS Discovery Server needs redundancy, numeric server addresses, a consistent fleet-wide list, and super clients for operator tools.
- Cyclone peer lists are not transitive, so generate them per role and size `MaxAutoParticipantIndex` for the densest host.
- Keep $D_{lease}\ge 3T_a$, stagger start-up, and change timing on all participants together.
- Generate discovery configuration from an inventory in version control, and validate it in CI.
- Measure convergence with a late-joiner probe and a long-lived graph census, and test server loss and partition recovery before the field does.

**Conclusion**

Discovery configuration at scale is a topology and operations problem rather than a tuning problem. The model shows that participant count and endpoints per participant dominate cost, so the highest-value steps are structural: compose nodes, narrow who must see whom, and choose a mediated or sharded topology once multicast all-to-all stops fitting. Once the topology is chosen, generated configuration, redundant infrastructure, staggered start-up, and continuous measurement of convergence keep a growing fleet predictable.

**Related Topics**

- Fast DDS Discovery Server federation, persistence, and security integration
- Cyclone DDS network and discovery reference configuration
- `rmw_zenoh_cpp` router topologies and Zenoh access-control configuration
- Domain bridging with `domain_bridge`, eProsima DDS Router, and `zenoh-bridge-ros2dds`
- SROS2 enclaves and the cost of secured discovery
- Component composition and intra-process communication design
- Linux network tuning for DDS (socket buffers, fragmentation, descriptor limits)
- Network emulation (`tc netem`) and chaos testing for robotic fleets
- Kubernetes service discovery and networking for ROS 2 workloads
- ROS 2 graph introspection APIs and monitoring pipelines