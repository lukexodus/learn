## Multi Machine and Multi Robot Deployments


### Overview

A **multi-machine deployment** runs one logical robot across several computers. A typical split is a real-time controller, a navigation PC, and a GPU module for perception. A **multi-robot deployment** runs several robots that must coexist on the same network. They may share information, be supervised by a central service, or have to avoid each other in shared space. Real systems combine both: each robot is a small cluster of machines, and a site contains many such robots.

Three questions drive nearly every design decision:

1. **What must be one communication graph, and what must be isolated?** ROS 2 nodes that can discover each other can exchange topics, services, and actions. A fleet where every node sees every other node does not scale and is hard to debug.
2. **How do machines find each other?** The middleware's discovery mechanism determines how traffic scales, how the system behaves on Wi-Fi, and what breaks across subnets or a VPN.
3. **What do operators need to deploy, observe, and recover from?** Configuration management, clock synchronization, security, logging, and failure handling matter more as the number of machines grows.

This reference covers the architecture patterns, ROS 2 networking and discovery (DDS and Zenoh), namespacing and frame conventions for fleets, bridging between graphs, deployment automation, security, observability, testing, and troubleshooting.

**Key Points**

- Treat each robot as a unit of isolation. Use a separate graph per robot, or a shared graph with strict namespaces and unique frame names, and bridge only what a fleet service needs.
- ROS 2 nodes in the same domain can freely discover and message each other, and nodes in different domains cannot. The default domain is 0, and IDs between 0 and 101 are a safe choice. Domain IDs separate groups of computers, but they are not a security boundary. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Domain-ID.html)
- The discovery-range setting controls how far automatic discovery propagates. `SUBNET` is the default, `LOCALHOST` limits discovery to one machine, `OFF` disables it, and `ROS_STATIC_PEERS` lists extra hosts to contact. These variables are not honored by the Zenoh middleware. [ros](https://docs.ros.org/en/lyrical/Tutorials/Advanced/Improved-Dynamic-Discovery.html)
- Multicast-based discovery is convenient on a laboratory bench, but it scales poorly and is unreliable on Wi-Fi. For fleets, use a discovery server, static unicast peers, or a router-based middleware such as Zenoh.
- All machines must agree on clocks, ROS 2 distribution, and message definitions. Clock offsets and version mismatches cause subtle failures, such as transform lookups that fail or messages that never arrive.
- Do not send raw sensor streams across fleet links. Compress, down-sample, or process on the robot and send results.
- Automate everything (images, configuration, services, keys). Hand-configured robots do not scale.

---

### Deployment Topologies

The diagram compares three common layouts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 320" width="820" height="320" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Multi-Machine and Multi-Robot Topologies (svg_diagram)</title>
<rect width="820" height="320" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">Deployment Topologies (svg_diagram)</text>
<rect x="10" y="38" width="250" height="262" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="135" y="58" text-anchor="middle" font-weight="bold" fill="#0f172a">A. One robot, several computers</text>
<rect x="25" y="72" width="220" height="140" rx="8" fill="#eff6ff" stroke="#3b82f6" />
<text x="135" y="89" text-anchor="middle" fill="#1e3a8a">Robot (one ROS 2 graph)</text>
<rect x="33" y="100" width="62" height="44" rx="5" fill="#ffffff" stroke="#2563eb" />
<text x="64" y="119" text-anchor="middle" fill="#0f172a">Control</text>
<text x="64" y="134" text-anchor="middle" fill="#0f172a">PC</text>
<rect x="104" y="100" width="62" height="44" rx="5" fill="#ffffff" stroke="#2563eb" />
<text x="135" y="119" text-anchor="middle" fill="#0f172a">Nav</text>
<text x="135" y="134" text-anchor="middle" fill="#0f172a">PC</text>
<rect x="175" y="100" width="62" height="44" rx="5" fill="#ffffff" stroke="#2563eb" />
<text x="206" y="119" text-anchor="middle" fill="#0f172a">GPU</text>
<text x="206" y="134" text-anchor="middle" fill="#0f172a">module</text>
<rect x="33" y="176" width="204" height="24" rx="4" fill="#fef9c3" stroke="#ca8a04" />
<text x="135" y="192" text-anchor="middle" fill="#0f172a">Onboard Ethernet switch</text>
<line x1="64" y1="144" x2="64" y2="176" stroke="#334155" stroke-width="1.5" />
<line x1="135" y1="144" x2="135" y2="176" stroke="#334155" stroke-width="1.5" />
<line x1="206" y1="144" x2="206" y2="176" stroke="#334155" stroke-width="1.5" />
<text x="135" y="240" text-anchor="middle" fill="#334155">Shared domain, wired LAN,</text>
<text x="135" y="257" text-anchor="middle" fill="#334155">time sync, one discovery scope</text>
<rect x="280" y="38" width="250" height="262" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="405" y="58" text-anchor="middle" font-weight="bold" fill="#0f172a">B. Fleet on one shared graph</text>
<rect x="293" y="76" width="64" height="34" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="325" y="97" text-anchor="middle" fill="#0f172a">/robot1</text>
<rect x="363" y="76" width="64" height="34" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="395" y="97" text-anchor="middle" fill="#0f172a">/robot2</text>
<rect x="433" y="76" width="64" height="34" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="465" y="97" text-anchor="middle" fill="#0f172a">/robot3</text>
<rect x="318" y="150" width="174" height="26" rx="4" fill="#fef9c3" stroke="#ca8a04" />
<text x="405" y="167" text-anchor="middle" fill="#0f172a">Wi-Fi AP / switch</text>
<line x1="325" y1="110" x2="325" y2="150" stroke="#334155" stroke-width="1.5" />
<line x1="395" y1="110" x2="395" y2="150" stroke="#334155" stroke-width="1.5" />
<line x1="465" y1="110" x2="465" y2="150" stroke="#334155" stroke-width="1.5" />
<rect x="345" y="206" width="120" height="32" rx="5" fill="#ede9fe" stroke="#7c3aed" />
<text x="405" y="226" text-anchor="middle" fill="#0f172a">Fleet server</text>
<line x1="405" y1="176" x2="405" y2="206" stroke="#334155" stroke-width="1.5" />
<text x="405" y="262" text-anchor="middle" fill="#334155">Namespaces and unique frame</text>
<text x="405" y="279" text-anchor="middle" fill="#334155">names; discovery load grows</text>
<rect x="550" y="38" width="260" height="262" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="680" y="58" text-anchor="middle" font-weight="bold" fill="#0f172a">C. Isolated graphs + bridge</text>
<rect x="565" y="76" width="106" height="40" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="618" y="93" text-anchor="middle" fill="#0f172a">robot1</text>
<text x="618" y="108" text-anchor="middle" fill="#0f172a">(own domain)</text>
<rect x="689" y="76" width="106" height="40" rx="5" fill="#dcfce7" stroke="#16a34a" />
<text x="742" y="93" text-anchor="middle" fill="#0f172a">robot2</text>
<text x="742" y="108" text-anchor="middle" fill="#0f172a">(own domain)</text>
<rect x="625" y="150" width="110" height="28" rx="4" fill="#fef9c3" stroke="#ca8a04" />
<text x="680" y="168" text-anchor="middle" fill="#0f172a">Bridge / router</text>
<line x1="618" y1="116" x2="655" y2="150" stroke="#334155" stroke-width="1.5" />
<line x1="742" y1="116" x2="705" y2="150" stroke="#334155" stroke-width="1.5" />
<rect x="620" y="206" width="120" height="32" rx="5" fill="#ede9fe" stroke="#7c3aed" />
<text x="680" y="226" text-anchor="middle" fill="#0f172a">Fleet manager</text>
<line x1="680" y1="178" x2="680" y2="206" stroke="#334155" stroke-width="1.5" />
<text x="680" y="262" text-anchor="middle" fill="#334155">Explicit, filtered data exchange;</text>
<text x="680" y="279" text-anchor="middle" fill="#334155">robots fail independently</text>
</svg>

| Topology | Use when | Strengths | Risks |
| --- | --- | --- | --- |
| **A. Multi-machine robot** | A single robot needs more compute than one board provides | Simple; all nodes share one graph; low latency over wired links | Clock drift, network saturation by sensor streams, partial failures |
| **B. Shared graph with namespaces** | A few robots in a lab or small site, with direct robot-to-robot topics | Easy to inspect everything with one tool | Discovery traffic grows quickly; name collisions; one misconfigured node affects all |
| **C. Isolated graphs with bridging** | Production fleets, mixed networks, WAN or cloud supervision | Failure isolation; controlled data flow; scales better | More configuration; bridge becomes a component to monitor |

A hybrid is common: topology A inside each robot (wired, shared domain), and topology C between robots and the fleet service.

---

### Network Foundations

Most multi-machine problems are network problems that look like ROS 2 problems. Establish these basics first.

- **Addressing and names.** Use static addresses or DHCP reservations and stable hostnames. Avoid depending on mDNS across subnets.
- **Wired inside the robot.** Use Ethernet between onboard computers. Reserve Wi-Fi for the robot-to-infrastructure link.
- **Multicast.** DDS simple discovery uses UDP multicast. Many managed switches, access points, and VPNs filter or rate-limit multicast. Wi-Fi often converts multicast to very low-rate frames that consume airtime for everyone.
- **MTU and fragmentation.** Large DDS messages travel as UDP datagrams that IP may fragment. Packet loss on a fragmented message drops the whole message. TCP-based transports avoid this class of failure.
- **Firewalls.** DDS uses ports derived from the domain ID. Zenoh uses TCP (the router listens on port 7447 by default). Open only what the chosen middleware needs.
- **VPNs.** A VPN (for example WireGuard) gives robots stable private addresses and encryption. Multicast generally does not cross it, so use unicast discovery or a router.
- **Wi-Fi.** Roaming, power saving, and channel contention cause bursts of latency. Prefer a dedicated robot SSID, fixed channels, and tuned access points, and expect throughput to be shared among all robots on a channel.

#### Quantifying Load

The aggregate bandwidth a link must carry is the sum over streams of payload size times rate:

$$B = \sum_{i} S_i \cdot f_i$$

For a fleet of $R$ robots, each uploading the same set of streams, the server-side ingest is $R \cdot B_{robot}$. Consider a single 640×480 mono8 camera at 10 Hz:

$$B_{robot} = 640 \cdot 480 \cdot 10 = 3{,}072{,}000 \text{ bytes/s} \approx 24.6 \text{ Mbit/s}$$

Twenty robots uploading that one raw stream would need about 491.5 Mbit/s, which exceeds what a shared Wi-Fi channel can deliver in practice. The remedy is to send compressed video, send events and detections instead of pixels, or record on the robot and upload later.

Discovery cost also grows with the number of participants. In a fully meshed simple-discovery graph with $P$ participants, the number of participant pairs that must exchange discovery data is:

$$E = \frac{P(P-1)}{2}$$

For 100 participants that is 4,950 pairs, and each pair exchanges endpoint information for every publisher and subscriber. This is why a discovery server, router, or per-robot isolation is preferred over one flat graph for large systems. These figures are simplified models that ignore middleware optimizations.

---

### Clock Synchronization

ROS 2 messages carry timestamps from the machine that produced them. Transform lookups, sensor fusion, and message filters compare those timestamps with the local clock. If the clocks differ by an offset $\delta$, a consumer may look up a transform at a time that is "in the future" or older than its buffer. A practical requirement is:

$$|\delta| \ll \tau$$

where $\tau$ is the smallest time tolerance in the system (for example the transform-lookup tolerance or a message-synchronizer slop). Millisecond-level agreement is a reasonable target for most mobile robots. Tighter control, such as multi-camera triggering, needs hardware timestamping or PTP.

A simple, robust setup uses chrony. One machine (usually the robot's primary computer, or a site time server) is the reference, and the others follow it:

```ini
# /etc/chrony/chrony.conf on the robot's primary computer (reference)
local stratum 10
allow 192.168.10.0/24

# /etc/chrony/chrony.conf on every other onboard computer
server 192.168.10.2 iburst minpoll 0 maxpoll 4
makestep 0.1 3
```

```bash
chronyc tracking          # offset from reference
chronyc sources -v        # source status
```

For fleets, synchronize every robot to the same site time source so that logs and fleet-level events can be correlated. Also decide on one clock policy: either all nodes use system time, or all use simulated time from a clock publisher. Mixing the two across machines is a common source of "time jumped backwards" errors.

---

### Middleware and Discovery

#### Domain IDs and Discovery Scope

A **DDS** (Data Distribution Service) middleware discovers endpoints automatically. The **domain ID** partitions the network: the domain ID determines which UDP ports DDS uses for discovery and communication, and nodes in different domains do not communicate. The number of processes per domain is also limited by the port range, so avoid putting very large numbers of processes in one domain. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Domain-ID.html)

The discovery-range variables narrow how far automatic discovery reaches:

```bash
# Only discover nodes on this machine
export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST

# ... and additionally reach specific hosts (semicolon-separated)
export ROS_STATIC_PEERS='192.168.10.2;192.168.10.3'
```

These two variables are not supported by `rmw_zenoh`. The client library documentation states an intent for the default to become `LOCALHOST` in future versions of ROS, so do not rely on the default scope. Set it explicitly in every deployment image. The older `ROS_LOCALHOST_ONLY` variable is superseded by this mechanism. [ros](https://docs.ros.org/en/lyrical/Tutorials/Advanced/Improved-Dynamic-Discovery.html)[nav2](https://api.nav2.org/lyrical/html/discovery__options_8h.html)

A practical rule is to combine the settings: isolate each robot with its own domain ID or discovery scope, and open specific, known paths between machines.

#### Choosing a Discovery Strategy

| Strategy | How it works | Good for | Watch out for |
| --- | --- | --- | --- |
| **Multicast simple discovery** (DDS default) | Participants announce themselves by multicast | Bench work, single wired LAN | Wi-Fi, large graphs, cross-subnet, VPN |
| **Static unicast peers** | Each participant is told which peers to contact | Small, fixed machine sets; VPNs | Configuration must be updated when machines change |
| **Fast DDS Discovery Server** | Participants register with one or more servers | Larger DDS systems, networks without multicast | Server availability; CLI tools need "super client" mode |
| **Cyclone DDS peers** | Static peer list in the Cyclone XML configuration | Multicast-free Cyclone deployments | Configuration schema differs between versions |
| **Zenoh router** | Nodes connect to routers over TCP; routers link to each other | Wi-Fi, WAN, fleets, large messages | Different tooling and tuning; the whole graph must use the same distribution |

```mermaid
flowchart TD
    A[Start: how are machines connected?] --> B{Single wired LAN with reliable multicast?}
    B -->|Yes| C{More than about 30 participants or growing?}
    C -->|No| D[DDS simple discovery plus domain ID and discovery range]
    C -->|Yes| E[Discovery server or Zenoh routers]
    B -->|No| F{Wi-Fi, VPN, WAN or multiple subnets?}
    F -->|Yes| G[Zenoh routers, or DDS with static peers or discovery server]
    F -->|No| H[Fix the network: enable or tune multicast, or use static peers]
    E --> I{Need a different graph per robot?}
    G --> I
    D --> I
    I -->|Yes| J[Per-robot isolation plus a bridge to the fleet manager]
    I -->|No| K[Shared graph with strict namespaces]
```

#### Fast DDS Discovery Server

```bash
# On the server host (server id 0)
fastdds discovery -i 0 -l 192.168.10.2 -p 11811

# On every client machine and in every client container
export ROS_DISCOVERY_SERVER=192.168.10.2:11811
ros2 run demo_nodes_cpp talker

# Redundant servers: list them separated by semicolons
export ROS_DISCOVERY_SERVER='192.168.10.2:11811;192.168.10.3:11811'

# Command-line tools need to see the whole graph
export ROS_SUPER_CLIENT=TRUE
ros2 daemon stop
ros2 topic list
```

Command syntax and variable names can vary slightly between Fast DDS versions. Check the installed `fastdds discovery --help`.

#### Cyclone DDS with Static Peers

```xml
<!-- cyclonedds.xml; element names vary between Cyclone DDS versions -->
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain Id="any">
    <General>
      <NetworkInterfaceAddress>eth0</NetworkInterfaceAddress>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <Peers>
        <Peer Address="192.168.10.2"/>
        <Peer Address="192.168.10.3"/>
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
```

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
```

#### Zenoh as the Middleware

**Zenoh** is a pub/sub/query protocol, and `rmw_zenoh` is the ROS 2 middleware layer built on it. Unlike DDS, it communicates over TCP and relies on a lightweight router for discovery instead of UDP multicast. Binary packages are available for Humble, Jazzy, and Lyrical. [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)[stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)

```mermaid
flowchart LR
    subgraph MA[Machine A: robot computer]
        NA1[Node: driver] --> RA[Zenoh router A :7447]
        NA2[Node: nav] --> RA
    end
    subgraph MB[Machine B: operator workstation]
        NB1[Node: RViz2 or Foxglove bridge] --> RB[Zenoh router B :7447]
    end
    RB -->|TCP connect to robot router| RA
```

Key behaviors, as documented:

- Multicast discovery is disabled by default, so a router must be running before nodes start. Nodes can wait for it with `ZENOH_ROUTER_CHECK_ATTEMPTS` (0 waits indefinitely). [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)
- For multi-machine setups, the recommended approach is one router per machine, with the routers connected to each other, and all nodes sharing the same `ROS_DOMAIN_ID`. [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)
- Every machine in the graph must run the same ROS 2 distribution. Since Iron, messages include a type hash that `rmw_zenoh` embeds in its keys, so a Humble node and a Jazzy node discover each other but silently fail to communicate. [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)

```bash
# Every machine, every terminal or container
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
export ZENOH_ROUTER_CHECK_ATTEMPTS=0     # wait for the router at startup

# Robot computer: start a router
ros2 run rmw_zenoh_cpp rmw_zenohd

# Workstation: start a router that connects to the robot's router
export ZENOH_CONFIG_OVERRIDE='connect/endpoints=["tcp/<ROBOT_IP>:7447"]'
ros2 run rmw_zenoh_cpp rmw_zenohd
```

For permanent deployments, copy the default router configuration file shipped with the package, edit the `connect` and `listen` endpoints, and point `ZENOH_ROUTER_CONFIG_URI` at it. A custom file replaces the default configuration entirely, so always start from a copy of the default to keep the recommended values. Nodes can be given a session configuration through `ZENOH_SESSION_CONFIG_URI`. [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)

Large-message tuning matters on real networks:

- With `KEEP_LAST` history, Zenoh uses a drop strategy: a message that cannot be pushed to the network within `wait_before_drop` (1 ms by default) is silently dropped. Under load, large images and point clouds can therefore disappear without any error. Raise the timeout with an override, or use reliable `KEEP_ALL` where blocking is acceptable. [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)
- Shared memory transport for same-machine transfers is disabled by default and must be enabled on the router and every node. In Docker, containers need host IPC (or a large enough shared-memory size) for it to work across containers. [stereolabs](https://docs.stereolabs.com/docs/integrations/ros-2/using-zenoh-as-middleware)

```bash
export ZENOH_CONFIG_OVERRIDE='transport/shared_memory/enabled=true;transport/link/tx/queue/congestion_control/drop/wait_before_drop=1000000'
```

[Unverified: configuration key names and defaults can change between `rmw_zenoh` and Zenoh releases. Confirm them against the documentation for your distribution.]

#### Mixing Middleware

All nodes that must talk to each other directly need compatible middleware. A DDS node and a Zenoh node on the same network do not communicate by default. When you must mix them (for example a legacy robot on DDS and a new one on Zenoh), place a bridge between them rather than relying on direct interoperability.

---

### Multi-Machine Single-Robot Practices

**Partition by latency and hardware.** Keep tightly coupled loops together on one machine: controllers with their hardware interfaces, and perception with the GPU that owns the camera. Put loosely coupled, bandwidth-light consumers on other machines.

**Use composition locally.** A **composable node** is a ROS 2 component loaded into a shared process, allowing in-process message passing without serialization. Use it for high-bandwidth chains (camera, rectification, detection) inside one machine, and cross machine boundaries with already-reduced data.

**Cross the boundary with small messages.** Typical choices are compressed images, detections, poses, costmaps at modest rates, and commands. Avoid pushing raw point clouds or uncompressed images between machines.

**Match QoS to the stream.** Sensor streams are usually best-effort with shallow history so that a slow consumer cannot back-pressure the sensor. Configuration and "latched" data such as static transforms and robot descriptions use reliable delivery with transient-local durability so late joiners receive the last value.

**Use hardware that supports the plan.** A managed gigabit switch with enough ports, and cables rated for the environment, remove many intermittent faults before software is involved.

#### Process Supervision

Run each machine's stack under a supervisor so that nodes restart after crashes and start in the right order. A `systemd` unit is a minimal option:

```ini
# /etc/systemd/system/robot-nav.service
[Unit]
Description=Robot navigation stack
After=network-online.target chrony.service
Wants=network-online.target

[Service]
User=robot
EnvironmentFile=/etc/robot/ros.env
ExecStart=/usr/bin/bash -lc 'source /opt/ros/lyrical/setup.bash && ros2 launch robot_bringup nav.launch.py'
Restart=on-failure
RestartSec=3
KillSignal=SIGINT

[Install]
WantedBy=multi-user.target
```

```bash
# /etc/robot/ros.env
ROS_DOMAIN_ID=42
RMW_IMPLEMENTATION=rmw_zenoh_cpp
ZENOH_ROUTER_CHECK_ATTEMPTS=0
ROBOT_ID=robot1
```

Use **lifecycle (managed) nodes** for components that must start and stop in a defined order. A lifecycle node exposes states (unconfigured, inactive, active, finalized) and transitions that a supervisor can drive, which makes cross-machine startup ordering explicit.

#### Containers Across Machines

Containers give every machine the same runtime. Host networking and host IPC avoid network translation problems for DDS and enable shared-memory transports:

```yaml
# docker-compose.yml on the navigation computer
services:
  zenoh-router:
    image: registry.example.com/robot/base:${ROBOT_RELEASE}
    network_mode: host
    ipc: host
    restart: unless-stopped
    environment:
      RMW_IMPLEMENTATION: rmw_zenoh_cpp
      ROS_DOMAIN_ID: "42"
    command: ["bash", "-lc", "source /opt/ros/lyrical/setup.bash && ros2 run rmw_zenoh_cpp rmw_zenohd"]

  nav:
    image: registry.example.com/robot/nav:${ROBOT_RELEASE}
    network_mode: host
    ipc: host
    restart: unless-stopped
    depends_on: [zenoh-router]
    environment:
      RMW_IMPLEMENTATION: rmw_zenoh_cpp
      ROS_DOMAIN_ID: "42"
      ZENOH_ROUTER_CHECK_ATTEMPTS: "0"
    command: ["bash", "-lc", "source /opt/ros/lyrical/setup.bash && ros2 launch robot_bringup nav.launch.py"]
```

On the GPU module, a second Compose file runs perception with a router that connects to the navigation computer's router (via `ZENOH_CONFIG_OVERRIDE` or a mounted configuration file). Pin image tags to one release so that every machine runs identical ROS 2 and message versions.

---

### Multi-Robot Namespacing and Frames

When several robots share a graph, names must not collide. Three mechanisms apply.

**Namespaces.** A namespace prefixes node, topic, service, and action names. Relative names inside the node then resolve under it (`cmd_vel` becomes `/robot1/cmd_vel`). Write node code with relative names, and assign the namespace at launch.

**Remapping.** Global topics such as `/tf` and `/tf_static` live outside the namespace unless remapped. Remap them to relative names so that each robot publishes `/robot1/tf` and `/robot1/tf_static`.

**Frame names.** Transform-tree frames are plain strings and are not namespaced automatically. Two choices:

| Approach | How | Use when |
| --- | --- | --- |
| **Per-robot TF graph** | Remap `/tf` and `/tf_static` to relative names; every robot has its own tree and may reuse names such as `base_link` | Robots do not need a combined tree; tools are told which robot's topics to read |
| **Shared TF graph with unique frames** | Keep global `/tf` but prefix every frame (`robot1/base_link`, `robot1/odom`) | Robots must appear in one tree (for example in a shared map frame) |

Do not mix the two accidentally. A robot publishing unprefixed frames onto the global `/tf` collides with another doing the same, and the combined tree flickers between them.

#### Launching N Robots

```python
from launch import LaunchDescription
from launch.actions import GroupAction
from launch.substitutions import Command
from launch_ros.actions import Node, PushRosNamespace, SetRemap
from launch_ros.parameter_descriptions import ParameterValue

ROBOTS = ["robot1", "robot2", "robot3"]
URDF = "/opt/robot/description/robot.urdf.xacro"


def robot_group(name: str) -> GroupAction:
    return GroupAction([
        PushRosNamespace(name),
        SetRemap(src="/tf", dst="tf"),
        SetRemap(src="/tf_static", dst="tf_static"),
        Node(
            package="robot_state_publisher",
            executable="robot_state_publisher",
            parameters=[{
                "robot_description": ParameterValue(Command(["xacro ", URDF]), value_type=str),
                "frame_prefix": f"{name}/",
            }],
        ),
        Node(
            package="my_robot_drivers",
            executable="base_driver",
            name="base_driver",
            parameters=[{"robot_id": name}],
        ),
    ])


def generate_launch_description():
    return LaunchDescription([robot_group(n) for n in ROBOTS])
```

Per-robot parameters (poses, IDs, sensors) are best kept in a configuration file keyed by robot. Common frameworks (for example Nav2's multi-robot launch support) rewrite parameter files so that each robot's nodes receive namespaced parameters and a matching `robot_id`. Check the framework's documentation for the exact mechanism in your distribution.

#### Controlling Cross-Talk

- Keep a **robot-local** namespace for everything private to a robot (`/robotN/...`), and a **fleet** namespace (`/fleet/...`) for deliberately shared topics. A simple naming scheme makes bridging filters trivial.
- Namespace action servers and services too. Cross-robot name collisions on services are a frequent cause of "the wrong robot responded".
- For simulation, spawn each simulated robot with a unique name and namespace, and run one set of bridges per robot to the simulator.

---

### Bridging Graphs and Connecting to a Fleet Service

Isolated robot graphs need a controlled way to exchange data. Options:

| Mechanism | Description | Notes |
| --- | --- | --- |
| **Zenoh routers** | Routers link robot, site, and cloud, carrying only the keys that cross | Natural with `rmw_zenoh`; fine-grained filtering via configuration |
| **Domain bridge** | A ROS 2 tool that relays chosen topics, services, and actions between domain IDs | Good for local isolation; configured by YAML |
| **Zenoh DDS bridge** | A standalone bridge between a DDS-based ROS 2 graph and a Zenoh network | Useful for DDS robots that need WAN reach [Unverified: confirm current maintenance status] |
| **Topic relay or throttle nodes** | Subscribe on one side, publish on the other, with rate limiting | Simple, but you own the logic |
| **Web gateways** | WebSocket bridges for dashboards and visualization | See the visualization tooling for your platform |
| **Fleet protocols** | MQTT or standardized AGV protocols such as VDA 5050 | Fits warehouse and industrial fleets |

A domain bridge configuration relays only named topics between two domains:

```yaml
# robot1_to_fleet.yaml (schema may vary by version)
name: robot1_to_fleet
from_domain: 11
to_domain: 100
topics:
  telemetry/battery:
    type: sensor_msgs/msg/BatteryState
  telemetry/pose:
    type: geometry_msgs/msg/PoseStamped
```

```mermaid
flowchart LR
    subgraph R1[Robot 1: own graph]
        N1[Nodes] --> G1[Gateway: filter and rate limit]
    end
    subgraph R2[Robot 2: own graph]
        N2[Nodes] --> G2[Gateway: filter and rate limit]
    end
    G1 --> SITE[Site hub: router or broker]
    G2 --> SITE
    SITE --> FM[Fleet manager: tasks, traffic]
    SITE --> VIS[Dashboards and visualization]
    SITE --> STORE[Log and bag storage]
    FM -->|commands| SITE
```

Design rules for the bridge boundary:

1. **Define a small fleet interface.** Telemetry (pose, battery, status, faults), commands (goals, pause, e-stop), and events. Everything else stays inside the robot.
2. **Down-sample and aggregate.** Send pose at 1 to 5 Hz, not controller rate. Send diagnostics on change.
3. **Make commands idempotent and acknowledged.** Wireless links drop messages. Use actions or request/response with identifiers so that retries are safe.
4. **Keep a safety path local.** A robot must stop safely if the link is lost. Never make the fleet link part of the robot's safety loop.

#### Fleet-Level Coordination

Beyond messaging, multi-robot sites need coordination: task allocation, traffic de-confliction, and sharing of infrastructure such as doors and lifts. **Open-RMF** is an open-source framework for this. It enables interoperability among heterogeneous robot fleets while managing robot traffic that shares space and building systems such as lifts and doors, and it handles task allocation and conflict resolution among participants. A *fleet adapter* connects each vendor's fleet manager or robot API to the framework. In the documented example, the adapter updates the traffic schedule with robot positions and sends navigation commands to the robot through its own API, with a REST interface between the adapter and the fleet manager. Use such a framework when robots from different vendors must share corridors and resources, instead of building ad hoc traffic rules. [github](https://github.com/xiyuoh/rmf_demos)[github](https://osrf.github.io/ros2multirobotbook/integration_fleets_adapter_tutorial.html)

---

### Configuration and Release Management

Fleet reliability depends on every machine running a known, identical software state.

- **One distribution, one set of message definitions.** Build and deploy from a single workspace snapshot. Mismatched message definitions can cause deserialization failures or silent drops. With Zenoh, mismatched distributions fail silently as described above.
- **Immutable images.** Build container images per release and pin tags. Avoid mutable `latest` tags in production.
- **Configuration as code.** Keep per-robot values (ID, domain, IPs, calibration, namespaces) in version-controlled files or a configuration service, and render them at deployment time. Keep secrets (keys, certificates, tokens) in a secret store, not in images.
- **Staged rollout.** Update a canary robot, verify health, then widen the rollout. Keep the ability to roll back.
- **Health gates.** A robot should report its software version and health to the fleet manager. The deployment system should refuse to proceed if reported versions disagree.
- **Calibration and maps are artifacts.** Version them, and distribute them with the same rigor as code.

Provisioning tools (Ansible or similar) can enforce the base operating system, kernel parameters, network configuration, `chrony`, `systemd` units, and container runtime on every machine:

```yaml
# Example Ansible task fragment (illustrative)
- name: Install fleet time configuration
  ansible.builtin.template:
    src: chrony.conf.j2
    dest: /etc/chrony/chrony.conf
  notify: restart chrony

- name: Install robot environment file
  ansible.builtin.template:
    src: ros.env.j2
    dest: /etc/robot/ros.env
    mode: "0644"
  notify: restart robot services
```

---

### Security

Treat the robot network as a security boundary. Domain IDs and discovery settings reduce accidental interference; they do not stop a determined attacker.

- **Network segmentation.** Put robots on a dedicated VLAN or SSID. Restrict which hosts can reach the middleware ports. Do not expose DDS or Zenoh ports to the internet.
- **VPN for remote links.** A point-to-point VPN gives encrypted, authenticated transport over untrusted networks:

```ini
# /etc/wireguard/wg0.conf on a robot
[Interface]
Address = 10.8.0.2/24
PrivateKey = <robot-private-key>

[Peer]
PublicKey = <hub-public-key>
Endpoint = hub.example.com:51820
AllowedIPs = 10.8.0.0/24
PersistentKeepalive = 25
```

- **SROS 2 (DDS-Security).** ROS 2 supports authentication, encryption, and access control for DDS-based middleware through keystores and per-node *enclaves*:

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /robot1/nav

export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run demo_nodes_cpp talker --ros-args --enclave /robot1/nav
```

Security setup is more involved with discovery servers and across machines, because every machine needs the right keys and permissions. [Unverified: the security mechanisms and tooling for `rmw_zenoh` differ from DDS-Security. For Zenoh, plan on transport-level TLS or mutual authentication in the router configuration and confirm current support in the documentation.]

- **Least privilege.** Give each robot credentials that allow only its own namespace. A compromised robot should not be able to command other robots.
- **Authenticated commands.** Fleet commands should be authenticated and authorized at the application level, especially anything that moves hardware.
- **Audit and rotate.** Log connections and rotate certificates and tokens on a schedule.

---

### Observability and Operations

**Per-robot identity in everything.** Include the robot ID in logs, metrics, bag file names, and diagnostics. When data from many robots lands in one place, the ID is how you separate it.

**Logs.** `/rosout` aggregates node logs within a graph. For fleets, forward logs from each robot to a central store and keep local copies on the robot for when the link is down.

**Recording.** Record per robot, locally, to a compact format, and upload after the mission or on a schedule:

```bash
ros2 bag record -s mcap -o /data/robot1/run_$(date +%Y%m%d_%H%M%S) \
  --regex "^/robot1/(tf|tf_static|odom|scan|diagnostics)$"
```

**Health and heartbeats.** Each robot publishes a low-rate heartbeat with its ID, software version, battery, mode, and fault flags. A monitor tracks the last time each robot was heard and raises an alert when one goes silent. A minimal monitor is straightforward to write with standard messages:

```python
import time
import rclpy
from rclpy.node import Node
from diagnostic_msgs.msg import DiagnosticStatus

ROBOTS = ["robot1", "robot2", "robot3"]
TIMEOUT_S = 5.0


class FleetHeartbeatMonitor(Node):
    def __init__(self):
        super().__init__("fleet_heartbeat_monitor")
        self.last_seen = {r: None for r in ROBOTS}
        for r in ROBOTS:
            self.create_subscription(
                DiagnosticStatus, f"/{r}/heartbeat",
                lambda msg, robot=r: self.on_heartbeat(robot, msg), 10)
        self.create_timer(1.0, self.check)

    def on_heartbeat(self, robot, msg):
        self.last_seen[robot] = time.monotonic()

    def check(self):
        now = time.monotonic()
        for robot, seen in self.last_seen.items():
            if seen is None:
                self.get_logger().warn(f"{robot}: no heartbeat yet")
            elif now - seen > TIMEOUT_S:
                self.get_logger().error(f"{robot}: heartbeat lost for {now - seen:.1f}s")


def main():
    rclpy.init()
    rclpy.spin(FleetHeartbeatMonitor())


if __name__ == "__main__":
    main()
```

ROS 2 QoS also offers **liveliness** and **deadline** policies that signal when a publisher stops or a message is late. Support for these events depends on the middleware, so verify them on your RMW, and keep an application-level heartbeat as the portable mechanism.

**Visualization.** Use per-robot connections to a visualization tool rather than loading every robot's streams into one session. Expose only the topics an operator needs, and prefer compressed video for remote views.

**Introspection commands.** Know these on every machine:

```bash
ros2 doctor --report | grep -i middleware
ros2 node list
ros2 topic list -t
ros2 topic info /robot1/odom -v      # shows publishers, subscribers, QoS
ros2 daemon stop && ros2 daemon start
```

The `ros2` daemon caches graph information. After changing discovery environment variables, stop it so that CLI tools see the new settings.

---

### Resilience and Failure Handling

Networks fail. Design the fleet so that failures degrade service rather than causing unsafe behavior.

| Failure | Expected behavior | Mechanism |
| --- | --- | --- |
| Robot loses the fleet link | Continue the current mission or stop safely, per policy; buffer telemetry | Local autonomy; store-and-forward bridging |
| Link returns | Reconnect and resynchronize without operator action | Reconnecting middleware (router reconnect) and idempotent commands |
| Onboard machine fails | Stop safely; report fault | Watchdogs, lifecycle supervision, heartbeats between machines |
| Fleet server fails | Robots keep operating; no new tasks | Redundant servers and local fallbacks |
| Discovery server or router fails | Existing connections continue; new discoveries may fail | Redundant servers (Fast DDS) or multiple routers |
| Clock jump | Detected and handled, not silently ignored | Time-sync monitoring; reject stale data |
| Version skew | Refuse to connect or run | Version checks at startup and in heartbeats |

Treat the single router or discovery server as a potential single point of failure and plan redundancy where the mission requires it. Test the recovery behavior, not just the happy path.

---

### Testing Multi-Machine and Multi-Robot Systems

- **Isolated test networks.** Run CI jobs with distinct domain IDs (or isolated container networks) so that parallel jobs do not interfere with each other.
- **Simulation of many robots.** Spawn several robots in a simulator with unique namespaces and run the real launch files. This finds namespace, frame, and resource-contention bugs early.
- **Network impairment.** Emulate Wi-Fi conditions with traffic control on a test machine:

```bash
# Add 80 ms delay with 20 ms jitter and 2% packet loss on eth0
sudo tc qdisc add dev eth0 root netem delay 80ms 20ms loss 2%

# Limit bandwidth to 10 Mbit/s
sudo tc qdisc add dev eth0 root tbf rate 10mbit burst 32kbit latency 400ms

# Remove the impairment
sudo tc qdisc del dev eth0 root
```

- **Partition tests.** Disconnect a machine mid-mission and verify safe behavior and recovery.
- **Scale tests.** Add robots until discovery time, CPU load, or bandwidth degrades, and record the limits as an operating envelope.
- **Launch testing.** Use the ROS 2 launch-testing framework to start real nodes and assert on the messages and states produced across machines.

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Nodes on different machines do not see each other (DDS) | Different domain ID, multicast blocked, firewall, or wrong interface | Compare `ROS_DOMAIN_ID`; test with static peers or a discovery server; check firewall rules |
| `ros2 topic list` shows topics but no data flows | QoS mismatch, or fragmented large messages lost on Wi-Fi | Check `ros2 topic info -v`; use compressed topics or TCP-based transport |
| CLI shows an incomplete graph with a discovery server | Tool is a normal client, not a super client | Set `ROS_SUPER_CLIENT=TRUE` and restart the daemon |
| Zenoh nodes discover each other but exchange nothing | Mixed ROS 2 distributions (type hash mismatch) | Use the same distribution on every machine |
| Zenoh: large images or point clouds vanish under load | Drop timeout too short for the message size | Raise `wait_before_drop` or use reliable `KEEP_ALL` |
| Zenoh nodes start before the router | Router not ready | Start the router first or set `ZENOH_ROUTER_CHECK_ATTEMPTS=0` |
| Discovery variables have no effect with Zenoh | Those variables are not supported by `rmw_zenoh` | Configure routers and endpoints instead |
| Robots interfere with each other | Same domain and discovery scope, duplicate names | Use unique domains or namespaces; set the discovery range explicitly |
| "Extrapolation into the future" transform errors | Clock offset between machines | Fix time sync; verify with `chronyc tracking` |
| Transform tree flickers between robots | Unprefixed frames on a shared `/tf` | Prefix frames or remap `/tf` per robot |
| High CPU and network use as the fleet grows | Flat graph with simple discovery | Move to a discovery server, routers, or per-robot isolation |
| Wi-Fi throughput collapses with more robots | Multicast traffic and shared channel airtime | Disable multicast discovery; reduce streams; plan channels |
| Container nodes cannot share memory transport | Isolated IPC namespaces | Use host IPC or shared memory settings |
| Works over wired LAN, fails over VPN | Multicast does not cross the VPN | Use static peers, a discovery server, or Zenoh |
| Remote commands applied twice or lost | Non-idempotent commands over an unreliable link | Use actions or acknowledged, identified commands |

Behavior varies by middleware, version, and platform. Reproduce a problem with the smallest possible configuration (two machines, the demo talker and listener) before debugging the full stack.

---

### Engineering Guidance

1. **Decide the isolation model first.** Per-robot graphs with a bridge are the default for production fleets. Use a shared graph only for small systems.
2. **Set discovery explicitly in every image.** Never rely on defaults for domain ID, discovery range, or middleware selection.
3. **Prefer wired links onboard and TCP-based or unicast discovery over Wi-Fi.** Avoid multicast on wireless networks.
4. **Standardize one ROS 2 distribution and one release across all machines,** and verify it at startup.
5. **Synchronize clocks and monitor the offset.** Treat time sync as infrastructure.
6. **Adopt naming conventions early:** robot IDs, namespaces, frame prefixes, topic roles (local versus fleet).
7. **Keep a narrow, versioned fleet interface** and filter everything else at the gateway.
8. **Keep safety local.** The fleet link must never be required for a safe stop.
9. **Automate provisioning, deployment, and rollback,** and roll out in stages.
10. **Measure and record the operating envelope:** number of robots, bandwidth, and latency at which the system degrades.

**Conclusion**

Multi-machine and multi-robot deployments turn a ROS 2 application into a distributed system, where networking, time, naming, configuration, security, and failure handling matter as much as the algorithms. The reliable approach is to isolate each robot, share only a deliberate interface with a fleet service, choose a discovery mechanism that suits the network (DDS with a discovery server or static peers, or Zenoh with routers), and enforce identical, automatically provisioned software and synchronized clocks. Combined with observability, security, and failure testing, this scales from a two-computer robot to a multi-vendor fleet sharing a facility.

**Related Topics**

- ROS 2 QoS profiles, liveliness, deadline, and lifespan policies for unreliable networks
- DDS configuration deep dives: Fast DDS XML profiles, Cyclone DDS tuning, and shared-memory transports
- Zenoh internals: router topologies, access control, TLS, and shared memory configuration
- Open-RMF: fleet adapters, traffic schedule, and task dispatch
- Nav2 multi-robot setups: namespaced parameter rewriting and costmap sharing
- Multi-robot SLAM and map sharing; collaborative localization
- Fleet protocols and integration: VDA 5050 and MQTT-based fleet management
- SROS 2 and DDS-Security: keystores, enclaves, and permissions at scale
- Time synchronization: PTP hardware timestamping and clock monitoring
- Container orchestration for robots: Compose, k3s, and OTA update systems
- Network design for robots: Wi-Fi roaming, QoS marking, VLANs, and private 5G
- Domain bridges, topic relays, and gateway design patterns
- Fleet-scale data pipelines: MCAP recording, upload, and indexing
- Simulation of fleets in Gazebo or Isaac Sim with network impairment testing