## Multi Machine and Multi Domain Deployments


### Overview

A production ROS 2 system rarely runs on one computer. A typical deployment has an on-robot compute unit, a perception or GPU edge box, operator workstations, and a fleet manager. Several robots may share a site, and sites may connect over a WAN. Two separate concerns appear:

- **Multi machine**: making ROS 2 processes on different hosts discover each other and exchange data reliably, with synchronized clocks and bounded bandwidth.
- **Multi domain**: partitioning the ROS graph into isolated communication spaces, then selectively connecting them.

Terms used throughout:

- **Domain ID** (`ROS_DOMAIN_ID`): an integer that partitions DDS communication. Participants in different domains do not discover or exchange data.
- **Participant**: a middleware-level member of a domain. In ROS 2, each process context creates one participant, so all nodes in one process share it.
- **RMW** (ROS Middleware): the abstraction layer between ROS 2 client libraries and a concrete middleware such as Fast DDS, Cyclone DDS, or Zenoh.
- **Discovery**: how participants find each other and match endpoints. In DDS this uses SPDP (Simple Participant Discovery Protocol, announcing participants) and SEDP (Simple Endpoint Discovery Protocol, exchanging publisher and subscriber information).
- **Namespace**: a name prefix for nodes and topics that groups them logically *inside* one graph.

**Boundary types are different tools**

| Boundary | Mechanism | Isolates discovery traffic? | Isolates data? | Typical use |
| --- | --- | --- | --- | --- |
| Machine | Network placement | No | No | Place compute where it fits |
| Namespace | `PushRosNamespace`, remapping | No | Logical only | Multi-robot naming in one graph |
| Domain | `ROS_DOMAIN_ID` | Yes | Yes | Per-robot or per-cell isolation, test separation |
| Network segment | VLAN, subnet, firewall | Yes | Yes | Site and trust isolation |
| Middleware router | Zenoh router, DDS Router, discovery server | Controlled | Controlled | WAN, NAT, Kubernetes, large fleets |

### Deployment Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Deployment Topologies (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" />
<text x="450" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Deployment Topologies (svg_diagram)</text>
<rect x="10" y="45" width="280" height="330" rx="8" fill="#eef4ff" stroke="#3b6bbf" stroke-width="1.5" />
<text x="150" y="68" font-size="13" font-weight="bold" text-anchor="middle" fill="#1d3f7a">A. One domain, static peers</text>
<rect x="85" y="90" width="130" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="150" y="115" font-size="11" text-anchor="middle" fill="#111111">Operator PC</text>
<rect x="25" y="250" width="115" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="82" y="275" font-size="11" text-anchor="middle" fill="#111111">Robot 1</text>
<rect x="160" y="250" width="115" height="40" rx="5" fill="#ffffff" stroke="#3b6bbf" />
<text x="217" y="275" font-size="11" text-anchor="middle" fill="#111111">Robot 2</text>
<line x1="135" y1="130" x2="90" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<line x1="165" y1="130" x2="210" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<line x1="140" y1="270" x2="160" y2="270" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<text x="150" y="190" font-size="10" text-anchor="middle" fill="#333333">domain 42, unicast peer list</text>
<text x="150" y="205" font-size="10" text-anchor="middle" fill="#333333">all-to-all discovery</text>
<text x="150" y="320" font-size="10" text-anchor="middle" fill="#1d3f7a">No extra processes needed</text>
<text x="150" y="336" font-size="10" text-anchor="middle" fill="#1d3f7a">Discovery cost grows as O(N^2)</text>
<text x="150" y="352" font-size="10" text-anchor="middle" fill="#1d3f7a">Best for a few fixed hosts</text>
<rect x="310" y="45" width="280" height="330" rx="8" fill="#effaf0" stroke="#2f8f46" stroke-width="1.5" />
<text x="450" y="68" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e2c">B. Domain per robot + bridge</text>
<rect x="360" y="88" width="180" height="40" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="450" y="113" font-size="11" text-anchor="middle" fill="#111111">Fleet manager (domain 0)</text>
<rect x="330" y="170" width="120" height="34" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="390" y="192" font-size="11" text-anchor="middle" fill="#111111">domain_bridge</text>
<rect x="470" y="170" width="120" height="34" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="530" y="192" font-size="11" text-anchor="middle" fill="#111111">domain_bridge</text>
<line x1="420" y1="128" x2="390" y2="170" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<line x1="480" y1="128" x2="530" y2="170" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<rect x="330" y="250" width="120" height="44" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="390" y="269" font-size="11" text-anchor="middle" fill="#111111">Robot 1</text>
<text x="390" y="285" font-size="10" text-anchor="middle" fill="#333333">domain 11</text>
<rect x="470" y="250" width="120" height="44" rx="5" fill="#ffffff" stroke="#2f8f46" />
<text x="530" y="269" font-size="11" text-anchor="middle" fill="#111111">Robot 2</text>
<text x="530" y="285" font-size="10" text-anchor="middle" fill="#333333">domain 12</text>
<line x1="390" y1="204" x2="390" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<line x1="530" y1="204" x2="530" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<text x="450" y="330" font-size="10" text-anchor="middle" fill="#1b5e2c">Discovery stays local to each robot</text>
<text x="450" y="346" font-size="10" text-anchor="middle" fill="#1b5e2c">Only allowlisted topics cross domains</text>
<text x="450" y="362" font-size="10" text-anchor="middle" fill="#1b5e2c">The bridge is a gateway to monitor</text>
<rect x="610" y="45" width="280" height="330" rx="8" fill="#fff6e9" stroke="#c9822b" stroke-width="1.5" />
<text x="750" y="68" font-size="13" font-weight="bold" text-anchor="middle" fill="#7a4a0d">C. Router or server mediated</text>
<rect x="650" y="88" width="200" height="44" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="750" y="107" font-size="11" text-anchor="middle" fill="#111111">Discovery Server or</text>
<text x="750" y="123" font-size="11" text-anchor="middle" fill="#111111">Zenoh router</text>
<rect x="628" y="250" width="75" height="40" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="665" y="275" font-size="11" text-anchor="middle" fill="#111111">PC</text>
<rect x="713" y="250" width="75" height="40" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="750" y="275" font-size="11" text-anchor="middle" fill="#111111">Robot 1</text>
<rect x="798" y="250" width="75" height="40" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="835" y="275" font-size="11" text-anchor="middle" fill="#111111">Robot 2</text>
<line x1="720" y1="132" x2="665" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<line x1="750" y1="132" x2="750" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<line x1="780" y1="132" x2="835" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#t1)" marker-end="url(#t1)" />
<text x="750" y="330" font-size="10" text-anchor="middle" fill="#7a4a0d">Works without multicast</text>
<text x="750" y="346" font-size="10" text-anchor="middle" fill="#7a4a0d">Server or router is a dependency</text>
<text x="750" y="362" font-size="10" text-anchor="middle" fill="#7a4a0d">Run redundant instances</text>
<text x="450" y="405" font-size="11" text-anchor="middle" fill="#333333">The panels are alternatives, not a progression. Hybrids are common, for example C inside each site and B between sites.</text>
<text x="450" y="425" font-size="11" text-anchor="middle" fill="#333333">Every link here also requires synchronized clocks and a bandwidth budget.</text>
</svg>

| Topology | Discovery | Isolation | Operational cost | Scales to |
| --- | --- | --- | --- | --- |
| Single domain, multicast | Automatic | None | Lowest | Small LAN (tens of participants) |
| Single domain, static peers | Configured list | None | Low (list maintenance) | Small fixed fleets |
| Single domain, Discovery Server | Server mediated (Fast DDS) | None | Medium (server availability) | Hundreds of participants [Inference] |
| Zenoh router based (`rmw_zenoh_cpp`) | Router mediated | Domain-keyed | Medium (router availability) | Large fleets and WAN [Unverified at scale] |
| Domain per robot + bridge | Local to each domain | Strong | Higher (bridge config and monitoring) | Large fleets |
| Domain per site + VPN + bridge or router | Local to each site | Strong | Highest | Multi-site |

### Domain IDs

#### Semantics

- `ROS_DOMAIN_ID` is read when a process initializes its context. Changing it requires restarting the process.
- Unset means domain 0.
- The valid range is 0 to 232, derived from how DDS maps domains to UDP ports.
- The ROS 2 command-line daemon is also per-domain. `ros2 node list` run with a different `ROS_DOMAIN_ID` talks to a different daemon and sees a different graph.
- A domain is **not a security boundary**. Any process that sets the same ID and can reach the network can join.

#### Port mapping

With the default RTPS parameters (port base 7400, domain gain 250, participant gain 2), the UDP ports used by domain $d$ and participant index $p$ are:

| Purpose | Port |
| --- | --- |
| Discovery multicast | $7400 + 250d$ |
| User-data multicast | $7400 + 250d + 1$ |
| Discovery unicast | $7400 + 250d + 10 + 2p$ |
| User-data unicast | $7400 + 250d + 11 + 2p$ |

The highest valid domain follows from the 16-bit port limit:

$$d_{max} = \left\lfloor \frac{65535 - 7400}{250} \right\rfloor = 232$$

**Linux ephemeral port collision.** Linux assigns outgoing connections from `32768` upward by default. If a participant's unicast ports fall in that range, an unrelated socket can already hold one. The number of participant indices available below the floor is approximately:

$$p_{max}(d) = \left\lfloor \frac{32767 - (7400 + 250d + 11)}{2} \right\rfloor$$

For $d = 101$ this gives $p_{max} = 53$. For $d = 102$, the base port is already above `32768`. This is why domain IDs 0 to 101 are the conventional safe range and 102 to 232 need care. Check `cat /proc/sys/net/ipv4/ip_local_port_range` on your hosts, since the floor is configurable and other operating systems use different ranges.

**Example.** Domain 42, participant 0 uses: discovery multicast `17900`, user multicast `17901`, discovery unicast `17910`, user unicast `17911`. A firewall must allow UDP `17900` to `18149` for that domain, since $7400 + 250 \times 42 = 17900$ and the window is 250 ports wide.

**Verify against your RMW.** Fast DDS and Cyclone DDS use these standard defaults, but participant-index behavior and port configuration options differ by vendor and version. Middleware that is not RTPS-based (Zenoh) does not use this mapping at all.

#### Discovery scaling and why domains help

Under simple discovery, every participant pair that shares a domain exchanges discovery data. The number of pairs for $N$ participants is:

$$P(N) = \binom{N}{2} = \frac{N(N-1)}{2}$$

Splitting $N$ participants evenly into $k$ domains gives:

$$P_k(N) = k \cdot \binom{N/k}{2} \approx \frac{N^2}{2k}$$

For $N = 200$, a single domain has $P = 19900$ participant pairs. Ten domains of 20 each have $10 \times 190 = 1900$. Each pair also exchanges endpoint information, so total discovery messages scale with endpoints per participant as well. This is the main structural reason to partition large fleets into per-robot domains.

#### Choosing domain IDs

| Policy | Example | Notes |
| --- | --- | --- |
| Per environment | 0 dev, 1 CI, 2 staging, 10 production | Prevents tests from talking to real robots |
| Per robot | `10 + robot_index` | Isolates discovery, requires a bridge for fleet visibility |
| Per site or cell | Site A = 20, site B = 21 | Pairs well with VPN plus bridge |
| Per developer | Hash of username into 0 to 101 | Avoids cross-talk on shared lab networks |

Keep the mapping in version-controlled configuration, not tribal knowledge. Reserve a block for infrastructure (fleet domain, simulation).

#### One process in several domains

A single process can create several contexts, each in its own domain. This is how bridges and gateways are built. The C++ example below relays one topic from domain 2 to domain 3, with each domain having its own context, node, and executor.

```cpp
// src/domain_relay.cpp
#include <memory>
#include <thread>
#include <rclcpp/rclcpp.hpp>
#include <std_msgs/msg/string.hpp>

namespace
{
rclcpp::Context::SharedPtr make_context(int argc, char ** argv, size_t domain_id)
{
  rclcpp::InitOptions init_options;
  init_options.set_domain_id(domain_id);
  auto context = std::make_shared<rclcpp::Context>();
  context->init(argc, argv, init_options);
  return context;
}
}  // namespace

int main(int argc, char ** argv)
{
  auto ctx_in = make_context(argc, argv, 2);
  auto ctx_out = make_context(argc, argv, 3);

  rclcpp::NodeOptions opts_in;
  opts_in.context(ctx_in);
  rclcpp::NodeOptions opts_out;
  opts_out.context(ctx_out);
  auto node_in = std::make_shared<rclcpp::Node>("relay_in", opts_in);
  auto node_out = std::make_shared<rclcpp::Node>("relay_out", opts_out);

  auto pub = node_out->create_publisher<std_msgs::msg::String>("chatter", rclcpp::QoS(10));
  auto sub = node_in->create_subscription<std_msgs::msg::String>(
    "chatter", rclcpp::QoS(10),
    [pub](std_msgs::msg::String::ConstSharedPtr msg) { pub->publish(*msg); });

  rclcpp::ExecutorOptions exec_opts_in;
  exec_opts_in.context = ctx_in;
  rclcpp::executors::SingleThreadedExecutor exec_in(exec_opts_in);
  exec_in.add_node(node_in);

  rclcpp::ExecutorOptions exec_opts_out;
  exec_opts_out.context = ctx_out;
  rclcpp::executors::SingleThreadedExecutor exec_out(exec_opts_out);
  exec_out.add_node(node_out);

  std::thread in_thread([&exec_in]() { exec_in.spin(); });
  exec_out.spin();  // returns when ctx_out is shut down (for example on SIGINT)

  ctx_in->shutdown("relay exiting");
  in_thread.join();
  return 0;
}
```

The equivalent Python setup:

```python
import rclpy
from rclpy.context import Context
from rclpy.executors import SingleThreadedExecutor

ctx = Context()
rclpy.init(context=ctx, domain_id=3)          # domain_id keyword availability depends on distribution
node = rclpy.create_node("relay_out", context=ctx)
executor = SingleThreadedExecutor(context=ctx)
executor.add_node(node)
```

**Caveats for hand-written relays**

- The relay is one-directional. A bidirectional relay on the same topic name can feed its own output back and loop.
- Message header timestamps pass through unchanged, so clock differences between domains' source hosts are preserved.
- Signal-handler and shutdown behavior with several contexts is distribution-dependent [Unverified]. Test clean shutdown.
- For production, prefer the maintained `domain_bridge` (below) unless the relay needs filtering or transformation logic.

### Discovery

#### Simple discovery flow

```mermaid
sequenceDiagram
    participant A as Participant A (robot)
    participant M as Multicast group
    participant B as Participant B (workstation)
    A->>M: SPDP announcement (participant data)
    M-->>B: SPDP announcement
    B->>A: SPDP announcement (periodic multicast or unicast)
    A->>B: SEDP endpoint info (unicast)
    B->>A: SEDP endpoint info (unicast)
    Note over A,B: Endpoints match only if topic, type, and QoS are compatible
    A->>B: User data (unicast by default)
```

With static peers, the SPDP announcements are sent by unicast to the configured addresses instead of (or in addition to) the multicast group. Everything after that is unchanged.

#### Strategy selection

```mermaid
flowchart TD
    A["Same subnet and multicast works?"] -->|yes| B["Default simple discovery"]
    A -->|no| C["Crosses subnets, VPN, Wi-Fi, cloud, or Kubernetes?"]
    C -->|"small, fixed set of hosts"| D["Static peers"]
    C -->|"many participants or changing hosts"| E["Discovery Server or Zenoh router"]
    C -->|"site isolation or WAN"| F["Domain per site plus bridge or router"]
    B --> G["More than about 100 participants on the domain?"]
    G -->|yes| E
    G -->|no| H["Keep default and monitor discovery time"]
```

#### Environment variables

| Variable | Purpose | Notes |
| --- | --- | --- |
| `ROS_DOMAIN_ID` | Domain partition (0 to 232) | All RMWs that use domains |
| `RMW_IMPLEMENTATION` | Select the middleware | Must be the same across all machines in one graph (see Decision Points) |
| `ROS_AUTOMATIC_DISCOVERY_RANGE` | `SUBNET` (default), `LOCALHOST`, `OFF`, `SYSTEM_DEFAULT` | Iron and later; support varies by RMW [Unverified per RMW] |
| `ROS_STATIC_PEERS` | Semicolon-separated list of peer addresses | Iron and later; support varies by RMW [Unverified per RMW] |
| `ROS_LOCALHOST_ONLY` | `1` restricts to loopback | Humble-era; deprecated in favor of the range variable |
| `ROS_DISCOVERY_SERVER` | Server addresses for Fast DDS Discovery Server mode | Fast DDS only |
| `ROS_SUPER_CLIENT` | `TRUE` lets CLI tools and the daemon see the whole graph in Discovery Server mode | Fast DDS only |
| `FASTRTPS_DEFAULT_PROFILES_FILE` | Path to a Fast DDS XML profile | Fast DDS only |
| `CYCLONEDDS_URI` | Cyclone DDS configuration (`file://...` or inline XML) | Cyclone DDS only |
| `ZENOH_SESSION_CONFIG_URI`, `ZENOH_ROUTER_CONFIG_URI` | Zenoh session and router configuration files | `rmw_zenoh_cpp` only |

**Example: two machines with static peers (Iron and later)**

```bash
# Workstation 192.168.1.10
export ROS_DOMAIN_ID=42
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export ROS_STATIC_PEERS="192.168.1.20"
ros2 run demo_nodes_cpp listener

# Robot 192.168.1.20
export ROS_DOMAIN_ID=42
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export ROS_STATIC_PEERS="192.168.1.10"
ros2 run demo_nodes_cpp talker
```

**Output** (illustrative): the listener on the workstation prints the talker's messages.

```text
[INFO] [listener]: I heard: [Hello World: 1]
[INFO] [listener]: I heard: [Hello World: 2]
```

Using `OFF` together with static peers to disable multicast discovery entirely is RMW and version dependent [Unverified]. Confirm with a packet capture that no multicast discovery traffic remains.

#### Fast DDS: initial peers (Humble-era and later)

Save as `/etc/robot/fastdds_unicast.xml` and point `FASTRTPS_DEFAULT_PROFILES_FILE` at it:

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <transport_descriptors>
    <transport_descriptor>
      <transport_id>udp_transport</transport_id>
      <type>UDPv4</type>
    </transport_descriptor>
  </transport_descriptors>

  <participant profile_name="unicast_participant" is_default_profile="true">
    <rtps>
      <useBuiltinTransports>false</useBuiltinTransports>
      <userTransports>
        <transport_id>udp_transport</transport_id>
      </userTransports>
      <builtin>
        <initialPeersList>
          <locator><udpv4><address>192.168.1.10</address></udpv4></locator>
          <locator><udpv4><address>192.168.1.20</address></udpv4></locator>
        </initialPeersList>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

Disabling built-in transports also disables the shared-memory transport, so same-host communication falls back to UDP loopback. This simplifies containers (no shared `/dev/shm` requirement) at a latency cost for same-host data. Behavior when many participants share one host and the peer entry has no explicit port is version dependent [Unverified]. Discovery Server is more predictable at scale.

#### Fast DDS: Discovery Server

```bash
# Server host 192.168.1.10 (run under a supervisor such as systemd)
fastdds discovery -i 0 -l 192.168.1.10 -p 11811

# Backup server, host 192.168.1.11 (server id 1)
fastdds discovery -i 1 -l 192.168.1.11 -p 11811

# Every client process (list position equals server id)
export ROS_DISCOVERY_SERVER="192.168.1.10:11811;192.168.1.11:11811"
ros2 run demo_nodes_cpp talker

# Operator CLI: needs a super client to see all endpoints
export ROS_SUPER_CLIENT=TRUE
ros2 daemon stop
ros2 topic list
```

Properties:

- Clients discover only through the server, so multicast is not needed and discovery traffic grows roughly linearly with participant count rather than quadratically [Inference].
- The server is a runtime dependency for **new** discoveries. Established matches usually keep working if it stops, and redundant servers reduce the risk. Verify failover behavior on your version.
- Without `ROS_SUPER_CLIENT`, CLI tools see only a filtered view, which is a common source of "the topic list is empty" reports.

#### Cyclone DDS: peers

Save as `/etc/robot/cyclonedds.xml` and set `CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml`:

```xml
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
      <MaxAutoParticipantIndex>50</MaxAutoParticipantIndex>
      <Peers>
        <Peer address="192.168.1.10"/>
        <Peer address="192.168.1.20"/>
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
```

Notes:

- Binding to a named interface avoids discovery on the wrong adapter (VPN, Docker bridge, Wi-Fi) of a multi-homed host. Older Cyclone releases used a different element name for the interface setting, and defaults for `ParticipantIndex` and multicast values differ by version [Unverified]. Validate this file against the schema of your installed Cyclone DDS.
- With `auto`, Cyclone probes peer ports for participant indices up to `MaxAutoParticipantIndex`, so a larger value means more probing traffic.

#### Zenoh (`rmw_zenoh_cpp`)

`rmw_zenoh_cpp` uses a router process rather than DDS discovery. Availability and support tier depend on the ROS distribution [Unverified per distribution].

```bash
# Router host 192.168.1.10
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd

# Every other host: point the session at the router
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
export ZENOH_SESSION_CONFIG_URI=/etc/robot/zenoh_session.json5
ros2 run demo_nodes_cpp talker
```

```json5
// /etc/robot/zenoh_session.json5 (key names follow Zenoh's configuration schema; verify against your release)
{
  mode: "peer",
  connect: { endpoints: ["tcp/192.168.1.10:7447"] },
  scouting: { multicast: { enabled: false } },
}
```

Routers can also connect to one another, which gives a natural multi-site fabric over TCP without multicast. Domain separation is carried in the key expressions the RMW uses [Unverified], so verify domain isolation with a test. Router and session configuration schemas change between releases.

#### When multicast is unreliable

Test it directly, with no ROS application in the loop:

```bash
# Host A
ros2 multicast receive
# Host B
ros2 multicast send
```

If Host A never receives the datagram, multicast is not crossing between the hosts. Common causes:

| Cause | Check |
| --- | --- |
| Different subnets or VLANs | Multicast does not route without multicast routing configured |
| IGMP snooping without a querier on the switch | Group membership expires and traffic stops after a few minutes |
| Wi-Fi access point | Multicast often sent at low basic rates, or filtered by AP isolation |
| Host firewall | Allow the domain's UDP port window (see Domain IDs) |
| Wrong interface chosen on a multi-homed host | Bind explicitly (Cyclone `NetworkInterface`, Fast DDS interface whitelist) |
| VPN or container bridge | Usually no multicast, so use unicast peers or a router |

### Network Engineering

#### Bandwidth budgeting

Data rate for a stream of message size $m$ bytes at rate $r$ Hz delivered to $S$ remote subscribers, assuming each subscriber receives its own unicast copy (typical default):

$$B = 8 \cdot m \cdot r \cdot S \quad \text{(bits per second)}$$

**Example.** An uncompressed 1920x1080 RGB8 image is $m = 6\,220\,800$ bytes. At 30 Hz:

$$B_1 = 8 \times 6\,220\,800 \times 30 \approx 1.49 \times 10^9 \ \text{bit/s}$$

That is about 1.5 Gbit/s for one subscriber and about 4.5 Gbit/s for three, which exceeds 1 GbE and far exceeds any practical Wi-Fi link. Reduce it at the source:

- Publish compressed images (JPEG or video codecs via `image_transport` plugins) for remote consumers and keep raw images local.
- Throttle or downsample rate for monitoring subscribers.
- Run the consumer on the same host as the producer where possible.
- Separate "local high-rate" topics from "remote low-rate" topics by design, not by accident.

Treat every cross-machine topic as an interface with a declared maximum rate and size.

#### Fragmentation and MTU

Messages larger than the path MTU (commonly 1500 bytes on Ethernet, lower on VPNs) are fragmented. Large fragmented UDP messages are fragile on lossy links, because losing one fragment loses the whole message and, with reliable QoS, triggers retransmission.

- Check path MTU with `ping -M do -s 1400 <peer>`, increasing the size until it fails. VPN tunnels such as WireGuard lower the effective MTU.
- Tune transport message size to stay below the path MTU on constrained links (for example, `maxMessageSize` in a Fast DDS UDP transport descriptor, or the message-size settings in the Cyclone DDS configuration). Parameter names vary by vendor and version.
- On hosts receiving large fragmented data, the commonly cited Linux tuning raises kernel reassembly and buffer limits:

```bash
# /etc/sysctl.d/10-ros2-network.conf (starting values; tune for your memory and traffic)
net.core.rmem_max=2147483647
net.ipv4.ipfrag_time=3
net.ipv4.ipfrag_high_thresh=134217728
```

Apply with `sudo sysctl --system`. The reassembly threshold consumes kernel memory under load, so size it to the host. These values are widely recommended starting points, not guarantees [Unverified for your workload].

#### QoS over unreliable links

| Data type | Suggested QoS | Reason |
| --- | --- | --- |
| High-rate sensors (images, point clouds, LiDAR) | `SensorDataQoS` (best effort, small depth) | Stale data is worthless; avoid retransmission stalls |
| Velocity or command streams | Reliable, small depth, optionally a deadline | Commands should not be silently dropped, but queues must not grow |
| Latched state (map, robot description, mission) | Reliable plus transient local | Late joiners receive the last value |
| Heartbeats | Best effort, keep last 1 | Absence is the signal |

A reliable subscription on a lossy wireless link can throttle the publisher through retransmission and flow control, so pair reliable QoS with modest rates and message sizes. Always confirm matches with `ros2 topic info -v <topic>`, which shows each endpoint's QoS, since incompatible QoS silently produces no match.

#### Firewalls and segmentation

- Allow only the UDP window of the domain in use, between known hosts. For domain $d$ it is $7400 + 250d$ through $7649 + 250d$.
- Allow the Discovery Server port (default `11811`) or Zenoh router port (default `7447`) only from known clients.
- Put robot-control traffic on a dedicated VLAN separate from corporate and guest Wi-Fi.
- Use a VPN (for example WireGuard) between sites. Do not expose DDS ports to the public internet.

### Time Synchronization

ROS 2 messages carry timestamps from the sender's clock. With unsynchronized hosts, TF lookups fail (`Lookup would require extrapolation into the future`), message filters drop data, and logs interleave incorrectly. Clock offset directly shifts every cross-host timestamp comparison.

NTP-style estimation uses four timestamps: $T_1$ (client send), $T_2$ (server receive), $T_3$ (server send), $T_4$ (client receive). Offset and round-trip delay are:

$$\theta = \frac{(T_2 - T_1) + (T_3 - T_4)}{2}, \qquad \delta = (T_4 - T_1) - (T_3 - T_2)$$

The estimate assumes symmetric network paths. Asymmetric delay, common on Wi-Fi, appears directly as offset error.

| Method | Typical accuracy (qualitative) | Use when |
| --- | --- | --- |
| chrony or NTP over wired LAN | Sub-millisecond to low milliseconds [Inference] | Most multi-machine robots |
| chrony over Wi-Fi | Milliseconds, variable [Inference] | Acceptable for monitoring, marginal for tight sensor fusion |
| PTP (IEEE 1588) with hardware timestamping | Sub-microsecond to microseconds [Inference] | Multi-sensor fusion, synchronized camera triggering |
| GPS PPS disciplined source | Microsecond class [Inference] | Outdoor and field robotics |

**chrony on a LAN where the workstation is the time source**

```text
# /etc/chrony/chrony.conf on the workstation
local stratum 10
allow 192.168.1.0/24

# /etc/chrony/chrony.conf on each robot
server 192.168.1.10 iburst minpoll 4 maxpoll 6
makestep 1.0 3
```

```bash
chronyc tracking        # offset and dispersion
chronyc sources -v      # reachability and selected source
```

**Output** (illustrative):

```text
System time     : 0.000012345 seconds fast of NTP time
Last offset     : -0.000003210 seconds
RMS offset      : 0.000009871 seconds
```

For PTP, check hardware timestamping support with `ethtool -T <interface>`, then run `ptp4l` (clock synchronization on the wire) and `phc2sys` (copy the NIC clock to the system clock) from `linuxptp`.

**Operational rules**

- Start ROS processes only after time sync converges (systemd ordering on the chrony service).
- Monitor offset as a metric and alarm above a threshold derived from your tightest consumer (for example, the TF buffer tolerance).
- In simulation, set `use_sim_time` consistently across all hosts and make sure `/clock` reaches every domain that needs it. A mismatch between wall-clock and simulated time causes the same symptoms as clock skew.
- For safety-relevant timeouts such as link watchdogs, measure elapsed time with a **steady clock on receipt**, not by comparing the sender's timestamp to the local wall clock. This makes the check immune to clock offset (see Resilience).

### Multi-Domain Bridging

#### `domain_bridge`

`domain_bridge` is a ROS 2 package that forwards topics (and, depending on the version, services) between domains using generic serialized publishers and subscribers. It does not require compiled message code for the forwarded types, but it does load each type's typesupport at runtime, so the interface packages for every bridged type must be installed on the bridge host.

```yaml
# /etc/robot/bridge_robot11.yaml
name: robot11_bridge
from_domain: 11
to_domain: 0
topics:
  status:
    type: robot_msgs/msg/RobotStatus
    qos:
      history: keep_last
      depth: 5
      reliability: reliable
      durability: volatile
    remap: robot11/status
  odom:
    type: nav_msgs/msg/Odometry
    qos:
      history: keep_last
      depth: 1
      reliability: best_effort
      durability: volatile
    remap: robot11/odom
```

```bash
ros2 run domain_bridge domain_bridge /etc/robot/bridge_robot11.yaml
```

YAML key names for per-topic direction (`bidirectional`, per-topic `from_domain` and `to_domain` overrides), service bridging, and QoS fields differ between releases [Unverified]. Read the README of the installed version before relying on a specific key.

Launch integration:

```python
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        Node(
            package="domain_bridge",
            executable="domain_bridge",
            name="robot11_bridge",
            arguments=["/etc/robot/bridge_robot11.yaml"],
            output="screen",
        ),
    ])
```

#### Fleet pattern

```mermaid
flowchart LR
    subgraph FLEET["Fleet domain 0"]
        FM["Fleet manager"]
        UI["Dashboard"]
    end
    subgraph R1["Robot 1, domain 11"]
        N1["Navigation and control nodes"]
        B1["domain_bridge"]
    end
    subgraph R2["Robot 2, domain 12"]
        N2["Navigation and control nodes"]
        B2["domain_bridge"]
    end
    N1 -->|"status, odometry (compact)"| B1
    B1 -->|"robot11/status, robot11/odom"| FM
    FM -->|"mission goals (allowlist)"| B1
    B1 --> N1
    N2 -->|"status, odometry (compact)"| B2
    B2 -->|"robot12/status, robot12/odom"| FM
    FM -->|"mission goals (allowlist)"| B2
    B2 --> N2
    FM --> UI
```

Design rules for fleet bridging:

- **Allowlist, never mirror.** Bridge only the topics each side needs. Mirroring a whole graph recreates the single-domain discovery cost and widens the failure blast radius.
- **Compact upstream, authoritative downstream.** Robots publish low-rate summaries upward. Downward commands should be few, validated, and idempotent (mission goals, not joint commands).
- **Prefix upward topics per robot** with `remap` (`robot11/status`) so the fleet domain does not see name collisions.
- **Avoid loops.** Do not bridge the same topic name in both directions without remapping one direction.
- **Treat the bridge as critical infrastructure.** Supervise it, log its drops, and export its liveness as a metric. A dead bridge looks like a dead robot to the fleet manager.
- **Bridge latency.** The end-to-end latency across one bridge is approximately the sum of the three hops:

$$L_{e2e} \approx L_{pub \to br} + L_{br} + L_{br \to sub}$$

where $L_{br}$ is the bridge's own receive, copy, and publish time. Measure it under realistic load, not at idle.

#### Alternatives to `domain_bridge`

| Option | Use when | Notes |
| --- | --- | --- |
| Application gateway node | You need filtering, rate limiting, schema translation, or authorization logic | You own the code. Treat it as a security boundary |
| eProsima DDS Router | Fast DDS fleets that need domain-to-domain or WAN bridging with YAML configuration | Separate product; verify supported ROS and DDS versions |
| `zenoh-bridge-ros2dds` | DDS-based ROS 2 graphs that must cross NAT or WAN over Zenoh | Separate project; command-line flags and configuration schema vary by release [Unverified] |
| `rmw_zenoh_cpp` with routers | Fleet built on Zenoh natively | No DDS bridge needed, but the whole graph must use the Zenoh RMW |

### Fleet Namespacing and TF

Multiple robots in **one** domain need non-colliding names. Namespaces solve topics and node names, but global names such as `/tf` still collide.

```python
# launch/robot_group.launch.py
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, GroupAction
from launch.substitutions import Command, LaunchConfiguration
from launch_ros.actions import Node, PushRosNamespace
from launch_ros.parameter_descriptions import ParameterValue


def generate_launch_description():
    robot = LaunchConfiguration("robot_name")
    # Placeholder path: point this at your xacro file.
    urdf = ParameterValue(
        Command(["xacro ", "/opt/robot/urdf/robot.urdf.xacro"]), value_type=str
    )
    return LaunchDescription([
        DeclareLaunchArgument("robot_name", default_value="robot_01"),
        GroupAction([
            PushRosNamespace(robot),
            Node(
                package="robot_state_publisher",
                executable="robot_state_publisher",
                parameters=[{
                    "robot_description": urdf,
                    "frame_prefix": ParameterValue([robot, "/"], value_type=str),
                }],
                remappings=[("/tf", "tf"), ("/tf_static", "tf_static")],
            ),
        ]),
    ])
```

Rules:

- Remap `/tf` and `/tf_static` to relative names (`tf`, `tf_static`) so each robot's TF tree lives under its namespace. Every node that reads or writes TF in that robot must be remapped the same way. A single un-remapped node reads the wrong tree.
- Prefix frame IDs (`robot_01/base_link`) when TF trees are shared or bridged, so frames from different robots never alias.
- Namespace all parameters, action names, and service names through the same `PushRosNamespace` group.
- Many third-party stacks (navigation, drivers) have their own namespace and remapping conventions. Test a two-robot simulation before the real fleet.

**Namespace or domain?** Namespaces share one discovery graph, so cost grows with fleet size, while domains isolate it. For fleets beyond a handful of robots on one network, prefer a domain per robot and bridge to a fleet domain.

### Process Placement and Launch

#### Placement guidelines

| Workload | Place on | Reason |
| --- | --- | --- |
| Hardware drivers, low-level controllers, safety watchdogs | Robot compute | Lowest latency, survives link loss |
| Local navigation and obstacle avoidance | Robot compute | Must not depend on the network |
| Heavy perception (GPU models) | Edge or robot GPU | Place by compute availability, send compact results |
| Mapping, fleet planning, analytics | Server | Not latency-critical, benefits from compute |
| Visualization and teleoperation UI | Operator machine | Consume compressed or throttled data |

Principle: the robot must remain **safe and minimally functional with all remote links down**. Keep control loops, local safety logic, and stop behavior on the robot. Within one host, use component composition and intra-process communication to avoid serialization and network stack overhead.

#### Launching across hosts

ROS 2 launch does not start processes on remote machines. Use an external supervisor per host, with identical environment management:

```text
# /etc/robot/ros_env.conf
ROS_DISTRO=jazzy
ROS_DOMAIN_ID=11
RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
```

```bash
#!/usr/bin/env bash
# /usr/local/bin/robot-bringup.sh
set -e
source "/opt/ros/${ROS_DISTRO}/setup.bash"
source /opt/robot/install/setup.bash
exec ros2 launch my_robot bringup.launch.py
```

```ini
# /etc/systemd/system/robot-bringup.service
[Unit]
Description=Robot bringup
After=network-online.target chrony.service
Wants=network-online.target

[Service]
User=ros
EnvironmentFile=/etc/robot/ros_env.conf
ExecStart=/usr/local/bin/robot-bringup.sh
Restart=on-failure
RestartSec=2

[Install]
WantedBy=multi-user.target
```

Manage the environment file, discovery configuration, and launch files with configuration management (for example Ansible) so every host in a deployment provably shares the same RMW, domain, and discovery settings.

### Containers and Orchestration

Container networking breaks multicast discovery unless handled deliberately.

```yaml
# docker-compose.yml (fragment)
services:
  navigation:
    image: registry.example.com/robot/nav:2.3.0
    network_mode: host          # multicast and host interfaces visible to DDS
    ipc: host                   # only needed for Fast DDS shared memory between containers
    restart: unless-stopped
    environment:
      ROS_DOMAIN_ID: "11"
      RMW_IMPLEMENTATION: rmw_cyclonedds_cpp
      CYCLONEDDS_URI: file:///config/cyclonedds.xml
    volumes:
      - ./config/cyclonedds.xml:/config/cyclonedds.xml:ro
```

| Environment | Guidance |
| --- | --- |
| Docker host networking | Simplest. Discovery and ports behave like a native process. Loses network isolation between containers |
| Docker default bridge | Multicast is not forwarded between host and containers. Use static peers or a discovery server |
| Fast DDS shared memory between containers | Needs a shared `/dev/shm` and compatible users (`ipc: host`), or disable shared memory via an XML profile as shown earlier |
| Kubernetes | Most CNIs do not carry multicast. Use `hostNetwork: true` for robot-adjacent pods, or run a Discovery Server or Zenoh router as a Service and configure clients with its address |
| Mixed distribution versions in containers | All containers in one graph should use the same distribution and RMW (see Decision Points) |

### Resilience

Networks partition. DDS liveliness and discovery detect departure and re-discover on return, but applications must define safe behavior in between.

| Concern | Practice |
| --- | --- |
| Link loss between robot and operator | Robot-side watchdog drives a defined safe state (stop, hold, return) |
| Reconnect behavior | Expect a discovery burst when many participants return together. Stagger restarts and avoid reconnect storms |
| Late joiners | Use transient local durability for state that must be available on reconnect |
| Stale commands after reconnect | Include sequence numbers or timestamps in commands and reject old ones |
| Bridge or router failure | Supervise, restart, and run redundant instances where the design allows |

A portable heartbeat watchdog, using the steady clock on receipt so clock offset between hosts cannot cause false trips or missed trips:

```cpp
// src/link_watchdog.cpp
#include <chrono>
#include <rclcpp/rclcpp.hpp>
#include <std_msgs/msg/empty.hpp>
#include <geometry_msgs/msg/twist.hpp>

using namespace std::chrono_literals;

class LinkWatchdog : public rclcpp::Node
{
public:
  LinkWatchdog() : Node("link_watchdog")
  {
    timeout_s_ = declare_parameter<double>("timeout_s", 0.5);
    last_rx_ = steady_.now();

    sub_ = create_subscription<std_msgs::msg::Empty>(
      "operator_heartbeat", rclcpp::SensorDataQoS().keep_last(1),
      [this](std_msgs::msg::Empty::ConstSharedPtr) { last_rx_ = steady_.now(); });

    stop_pub_ = create_publisher<geometry_msgs::msg::Twist>("safe_stop_cmd", 1);

    timer_ = create_wall_timer(50ms, [this]() {
      if ((steady_.now() - last_rx_).seconds() > timeout_s_) {
        stop_pub_->publish(geometry_msgs::msg::Twist());  // zero velocity
      }
    });
  }

private:
  rclcpp::Clock steady_{RCL_STEADY_TIME};
  rclcpp::Time last_rx_{0, 0, RCL_STEADY_TIME};
  double timeout_s_{0.5};
  rclcpp::Subscription<std_msgs::msg::Empty>::SharedPtr sub_;
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr stop_pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<LinkWatchdog>());
  rclcpp::shutdown();
  return 0;
}
```

**Important:** this is an application-level fallback, **not a safety-rated function**. Hardware E-stops, drive-level timeouts, and certified safety controllers must independently stop the robot on communication loss. DDS QoS deadline and liveliness policies can complement a heartbeat, but their event semantics differ across RMW implementations [Unverified], so verify them on your middleware before relying on them.

### Security Considerations

- A domain ID is a namespace for discovery, not an access control mechanism.
- **SROS2** applies DDS-Security (certificate-based authentication, signed permissions, and encryption) to ROS 2. It uses per-process enclaves and works within one domain, so it complements domains rather than replacing them. A bridge host that holds credentials in two domains is a high-value target and should have narrowly scoped permissions in each.
- Separate trust zones with network segmentation (VLANs, firewall rules) and encrypted tunnels between sites.
- Bridges and gateways are policy enforcement points. Keep their allowlists small and in version control.
- Do not expose Discovery Server, Zenoh router, or DDS ports to untrusted networks.

### Observability and Testing

**Runtime inspection**

```bash
ros2 doctor --report                 # network and RMW summary
ROS_DOMAIN_ID=11 ros2 node list      # graph of one specific domain
ros2 topic info -v /robot11/status   # endpoints and QoS on both sides
ros2 topic hz /robot11/odom
ros2 topic bw /robot11/odom
ss -ulpn | grep -E ':(179|180|181)[0-9]{2}'   # sockets for a chosen domain's port window
```

Packet capture, filtered to a domain's port window (domain 42 shown), reveals whether discovery is multicast or unicast and whether anything crosses the wrong interface:

```bash
sudo tcpdump -i eth0 -n 'udp and portrange 17900-18149'
```

Wireshark's RTPS dissector decodes the same traffic.

**Link impairment testing.** Emulate real links in CI or a lab with `tc netem`:

```bash
sudo tc qdisc add dev eth0 root netem delay 40ms 10ms distribution normal loss 1%
# run the scenario, then remove the impairment
sudo tc qdisc del dev eth0 root
```

**Test matrix**

| Test | Expected result |
| --- | --- |
| Two hosts, multicast blocked, static peers configured | Discovery succeeds, endpoints match |
| Process in the wrong domain | Does not see the target graph |
| Allowlisted topic through bridge | Arrives with expected QoS and acceptable latency |
| Non-allowlisted topic | Does not cross the bridge |
| Kill the bridge or router, then restart | Matches re-establish within the target time |
| Impose delay and loss with `netem` | Control stays safe, watchdog triggers at the configured timeout |
| Offset one host's clock by 500 ms | Time-dependent components fail visibly, and monitoring alarms |
| Start all robots simultaneously | Discovery completes within budget, with no reconnect storm |

Automate these with `launch_testing` and containers or network namespaces so regressions are caught before field deployment.

### Architectural Decision Points

**1. One domain or a domain per robot?**

*Recommendation:* use a single domain only for small, fixed groups (roughly a handful of hosts). Beyond that, use a domain per robot or per cell with an explicit fleet domain and bridges. This bounds discovery cost and failure blast radius, at the cost of bridge configuration.

**2. Multicast, static peers, discovery server, or Zenoh router?**

*Recommendation:* use multicast discovery only on a controlled wired LAN. Use static peers for small fixed host sets, and a Discovery Server or Zenoh router for large, dynamic, containerized, or WAN deployments. Avoid Wi-Fi multicast in production.

**3. Which RMW, and is it uniform across the fleet?**

*Recommendation:* standardize on one RMW and one ROS distribution across every machine in a graph. Interoperability between different DDS vendors exists for basic cases but is not guaranteed for QoS, discovery modes, or tooling [Unverified]. Pin the RMW in configuration management, not in shell profiles.

**4. `domain_bridge`, a custom gateway, or a middleware router?**

*Recommendation:* use `domain_bridge` for plain allowlisted forwarding. Write a gateway node when you need validation, rate limiting, or transformation. Use a middleware router or DDS Router for WAN, NAT, or very large fleets.

**5. Where does the fleet manager live?**

*Recommendation:* on-site for latency-sensitive coordination, with a cloud tier only for analytics and long-horizon planning, fed over a VPN plus bridge. Robots must remain safe and locally functional if the cloud link is down.

**6. NTP or PTP?**

*Recommendation:* chrony over wired LAN is sufficient for most deployments. Use PTP with hardware timestamping only when sensor-fusion timing or triggered capture requires it, and measure offset continuously either way.

**7. Host networking or isolated container networking?**

*Recommendation:* use host networking for robot-resident containers to preserve discovery behavior. Use bridge networking with a discovery server or static peers where container isolation matters more than simplicity.

**8. What crosses a machine boundary?**

*Recommendation:* declare each cross-host topic with a maximum rate, size, and QoS. Send compressed or summarized data, keep high-rate raw streams local, and review the list as part of design review.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Nodes on two hosts never see each other | Different `ROS_DOMAIN_ID` or RMW; multicast blocked; firewall | `echo` the variables on both hosts; `ros2 multicast`; allow the domain's UDP window |
| Discovery works briefly, then drops after minutes | IGMP snooping without a querier, or AP multicast timeout | Switch IGMP settings; use unicast peers |
| `ros2 topic list` empty while nodes run | Daemon started in a different environment, or Discovery Server without super client | `ros2 daemon stop`; export the same variables; `ROS_SUPER_CLIENT=TRUE` |
| Works on LAN, fails over VPN | Multicast not carried, MTU too low | Static peers or router; lower message size; check MTU |
| Topic visible but no data | QoS incompatibility, or firewall allows discovery but not user-data ports | `ros2 topic info -v`; allow the full port window |
| Large messages arrive intermittently | Fragmentation loss, kernel buffers too small | Reduce message size; raise `rmem_max` and fragment-reassembly limits; use best effort |
| TF "extrapolation into the future" errors across hosts | Clock offset | `chronyc tracking`; verify `use_sim_time` consistency |
| Two robots overwrite each other's TF | Un-remapped `/tf` or unprefixed frames | Relative `tf` remapping; `frame_prefix` |
| Bridge forwards nothing | Interface package for the type missing on bridge host, or domain IDs wrong | Install message packages; verify domains in YAML |
| Message echo storm between domains | Bidirectional bridging of the same topic name | Make rules unidirectional or remap directions |
| Containers cannot discover each other | Bridge networking, no multicast; shared memory without shared `/dev/shm` | Host networking; static peers; disable shared memory in the profile or share IPC |
| Participant fails to start on a high domain ID | Unicast port collision with ephemeral range | Use domain IDs 0 to 101, or check `ip_local_port_range` |
| Slow start-up of large fleets | Discovery growing as $O(N^2)$ | Partition into domains or use a Discovery Server or router |

**Key Points**

- A **domain** partitions discovery and data (0 to 232, with 0 to 101 the conventional safe range). A **namespace** only groups names within one graph. A domain is not a security boundary.
- Default multicast discovery is convenient on a wired LAN but unreliable on Wi-Fi, VPNs, containers, and routed networks. Use static peers, a Discovery Server, or a Zenoh router there.
- Discovery cost scales roughly with participant pairs, so partitioning $N$ participants into $k$ domains cuts it by about a factor of $k$.
- Bridge domains with allowlists, unidirectional rules, per-robot prefixes, and supervision. Treat the bridge as critical infrastructure and a security boundary.
- Budget bandwidth per cross-host topic ($B = 8 m r S$), send compressed or throttled data to remote consumers, and keep high-rate raw data local.
- Synchronize clocks (chrony or PTP) and monitor offset. Use steady-clock receipt time for watchdogs.
- Standardize RMW, distribution, domain mapping, and discovery configuration across all hosts through configuration management, and test with emulated link impairment.
- The robot must remain safe on its own when every remote link is down. Application watchdogs are fallbacks, not safety functions.

**Conclusion**

Multi machine and multi domain deployments succeed when communication boundaries are designed rather than discovered by accident. Domains bound discovery cost and failure scope, discovery mechanisms are chosen for the network that actually exists, bridges expose only declared interfaces, clocks are synchronized and monitored, and every cross-host topic has a bandwidth and QoS budget. With uniform configuration management and tested failure behavior, a fleet can grow from a pair of hosts to many sites without the graph itself becoming the bottleneck.

**Related Topics**

- DDS discovery internals (SPDP and SEDP, locators, participant index allocation)
- Fast DDS Discovery Server redundancy, and Cyclone DDS network configuration reference
- `rmw_zenoh_cpp` router topologies and Zenoh access-control configuration
- eProsima DDS Router and `zenoh-bridge-ros2dds` for WAN bridging
- SROS2 enclaves, permissions, and securing bridge hosts
- Linux network tuning for DDS (socket buffers, IP fragmentation, traffic shaping with `tc`)
- PTP deployment with `linuxptp` and hardware timestamping
- Multi-robot navigation, namespacing in Nav2, and fleet management systems
- Kubernetes and edge orchestration for ROS 2 workloads
- Network emulation and chaos testing in CI for robotics