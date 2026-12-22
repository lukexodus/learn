## DDS Layers and RMW Implementations


### Overview

ROS 2 does not implement networking itself. Every ROS 2 process communicates through a **middleware**, which provides discovery, serialization, and transport. Two terms matter throughout this topic:

- **DDS (Data Distribution Service)** is an Object Management Group (OMG) standard for data-centric publish/subscribe. Its wire protocol is **DDSI-RTPS (Real-Time Publish-Subscribe)**, which lets different vendors' implementations interoperate on the network in principle.
- **RMW (ROS Middleware interface)** is a C API that the ROS 2 stack (the `rcl` C library and the client libraries `rclcpp` and `rclpy`) calls to reach a middleware. An **RMW implementation** is a package that adapts one concrete middleware to this API.

The RMW interface is what makes the middleware replaceable at runtime without recompiling application code. Per the ROS documentation, ROS 2 supports multiple middleware implementations that provide discovery, serialization, and transport, and DDS is only one family among them. ROS 2 supports multiple middleware implementations which provide discovery, serialisation, and transportation communications. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Different-Middleware-Vendors.html)

**Key Points**

- Application code never calls DDS directly. It goes through client library, then `rcl`, then `rmw`, then the vendor middleware.
- DDS-based RMWs share common packages and patterns. Many ROS 2 middleware solutions are based on full or partial DDS implementations, such as Connext DDS, Fast DDS and GurumDDS. [ros](https://docs.ros.org/en/lyrical/Concepts/Advanced/About-Middleware-Implementations.html)
- Non-DDS RMWs also exist. `rmw_zenoh_cpp` is the main example, built on the Eclipse Zenoh protocol.
- Choosing an RMW is a production decision with consequences for discovery, latency, network topology, security tooling, and operations.

### The Middleware Stack

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 470" width="720" height="470" role="img">
<title>ROS 2 Middleware Stack: DDS Layers and RMW (svg_diagram)</title>
<rect x="0" y="0" width="720" height="470" fill="#ffffff" stroke="#333333" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">ROS 2 Middleware Stack: DDS Layers and RMW (svg_diagram)</text>
<rect x="30" y="45" width="660" height="40" fill="#dbeafe" stroke="#1e3a8a" />
<text x="360" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Application nodes (user code)</text>
<rect x="30" y="95" width="660" height="40" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="360" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Client libraries: rclcpp | rclpy | others</text>
<rect x="30" y="145" width="660" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">rcl (C library: nodes, wait sets, timers, graph, parameters)</text>
<rect x="30" y="195" width="660" height="40" fill="#fde68a" stroke="#854d0e" />
<text x="360" y="220" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">rmw interface + rmw_implementation (runtime loader, RMW_IMPLEMENTATION)</text>
<rect x="30" y="245" width="155" height="40" fill="#fecaca" stroke="#7f1d1d" />
<text x="107" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rmw_fastrtps_cpp</text>
<rect x="198" y="245" width="155" height="40" fill="#fecaca" stroke="#7f1d1d" />
<text x="275" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rmw_cyclonedds_cpp</text>
<rect x="366" y="245" width="155" height="40" fill="#fecaca" stroke="#7f1d1d" />
<text x="443" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rmw_connextdds</text>
<rect x="534" y="245" width="156" height="40" fill="#e9d5ff" stroke="#581c87" />
<text x="612" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">rmw_zenoh_cpp</text>
<rect x="30" y="295" width="155" height="50" fill="#fed7aa" stroke="#7c2d12" />
<text x="107" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Fast DDS (DCPS API)</text>
<rect x="198" y="295" width="155" height="50" fill="#fed7aa" stroke="#7c2d12" />
<text x="275" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Cyclone DDS (DCPS API)</text>
<rect x="366" y="295" width="155" height="50" fill="#fed7aa" stroke="#7c2d12" />
<text x="443" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Connext DDS (DCPS API)</text>
<rect x="534" y="295" width="156" height="50" fill="#f3e8ff" stroke="#581c87" />
<text x="612" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Zenoh session (non-DDS)</text>
<rect x="30" y="355" width="491" height="40" fill="#d9f99d" stroke="#365314" />
<text x="275" y="380" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">DDSI-RTPS wire protocol (interoperable across DDS vendors)</text>
<rect x="534" y="355" width="156" height="40" fill="#f3e8ff" stroke="#581c87" />
<text x="612" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Zenoh protocol</text>
<rect x="30" y="405" width="660" height="40" fill="#e5e7eb" stroke="#374151" />
<text x="360" y="430" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Transports: UDP (unicast/multicast) | shared memory | TCP</text>
</svg>

```mermaid
flowchart TD
    A["publisher.publish(msg)"] --> B["rclcpp / rclpy"]
    B --> C["rcl_publish"]
    C --> D["rmw_publish"]
    D --> E["Vendor RMW: serialize message"]
    E --> F["DDS DataWriter (or Zenoh publisher)"]
    F --> G["RTPS / Zenoh protocol"]
    G --> H["Transport: UDP, SHM, TCP"]
    H --> I["Remote or local subscriber"]
```

### DDS Layers

The DDS specification family is layered. Understanding the layers explains which behaviors come from the standard and which come from a vendor or from ROS 2.

| Layer | Specification | Role |
| --- | --- | --- |
| Application-facing API | **DCPS (Data-Centric Publish-Subscribe)** | `DomainParticipant`, `Publisher`, `Subscriber`, `DataWriter`, `DataReader`, `Topic`, and QoS policies |
| Optional higher-level API | DLRL (Data Local Reconstruction Layer) | Object-oriented mapping; rarely implemented and not used by ROS 2 |
| Wire protocol | **DDSI-RTPS** | Discovery messages, data and heartbeat submessages, fragmentation, reliability protocol |
| Type system | **DDS-XTypes** | Extensible and dynamic types, type evolution |
| Serialization | **CDR (Common Data Representation)** | Binary encoding of samples on the wire |
| Security | **DDS-Security** | Authentication, access control, and cryptography plugins |
| Transport | UDP, TCP, shared memory | Vendor-specific, with UDP the interoperable baseline |

**DCPS concepts that matter in ROS 2**

- **Domain**: an isolated communication space identified by an integer domain ID. Participants in different domains do not discover each other.
- **DomainParticipant**: the entry point into a domain. It owns discovery state, threads, and transports.
- **Topic**: a named, typed channel. Writers and readers match when topic name, type, and compatible QoS agree.
- **Data-centric model**: the system is organized around the data (topic plus type plus QoS), not around point-to-point connections.
- **QoS (Quality of Service)**: per-endpoint policies that govern reliability, durability, history, deadlines, and liveliness.

### How ROS 2 Maps onto DDS

DDS-based RMW implementations translate ROS 2 concepts into DDS entities. The mapping is a ROS 2 design convention. Exact entity layouts can vary by implementation and distribution.

| ROS 2 concept | DDS-level representation (typical) |
| --- | --- |
| Context (one per process) | One `DomainParticipant` per context in the common case |
| Node | A logical entity within a participant; node-to-participant mapping is published on a dedicated discovery topic (`ros_discovery_info`) |
| Topic `/chatter` | DDS topic `rt/chatter` |
| Message type `std_msgs/msg/String` | DDS type `std_msgs::msg::dds_::String_` |
| Service `/add` | Two topics: `rq/addRequest` and `rr/addReply` |
| Action | Services for goal, cancel, and result, plus feedback and status topics under an `_action` sub-namespace |
| Parameters | Services on each node, plus a global `parameter_events` topic |
| `ROS_DOMAIN_ID` | DDS domain ID |
| ROS QoS profile | DDS QoS policies |

Because services are built from a request topic and a reply topic, they depend on correct request/reply correlation by the RMW. This is one reason cross-vendor interoperability is weaker for services and actions than for plain topics (see Interoperability below).

#### Domain IDs and RTPS ports

In standard RTPS port mapping, ports derive from the domain ID $d$ and participant index $p$. With the default constants $PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$, $d_2 = 1$, $d_3 = 11$:

$$P_{disc,mc} = PB + DG \cdot d + d_0$$



$$P_{meta,uc} = PB + DG \cdot d + d_1 + PG \cdot p$$



$$P_{user,mc} = PB + DG \cdot d + d_2$$



$$P_{user,uc} = PB + DG \cdot d + d_3 + PG \cdot p$$

For $d = 0$ and $p = 0$, discovery multicast uses port 7400, user multicast 7401, metatraffic unicast 7410, and user unicast 7411. Because ports are bounded by 65535, large domain IDs are not usable. In practice, ROS 2 guidance recommends domain IDs 0 to 101, which avoids overlap with the default Linux ephemeral port range for typical participant counts. Non-DDS RMWs (such as Zenoh) do not use RTPS port mapping.

### The RMW Interface Layer

The `rmw` package defines a C API that every implementation provides. Responsibilities include:

- Initialization and shutdown of a middleware context.
- Creating and destroying nodes, publishers, subscriptions, services, clients, and guard conditions.
- Wait-set integration, so `rcl` can block until data, timers, or events are ready.
- Graph introspection (listing nodes, topics, endpoints, and their QoS).
- Serialization and deserialization of messages.
- QoS event reporting (for example incompatible QoS, deadline missed, liveliness changed).
- QoS compatibility checks between a publisher and subscription profile.
- Optional features such as loaned messages for zero-copy paths.

Two supporting pieces connect application code to a chosen implementation:

1. **`rmw_implementation`**: a thin library that loads the selected RMW at runtime, controlled by the `RMW_IMPLEMENTATION` environment variable.
2. **Type support**: `rosidl` generates message definitions and type-support code per language and per middleware. DDS-based ROS middleware implementations use generated `.idl` files to create vendor-specific pre-compiled type support, though not every implementation needs a separate wrapper package. For example, Cyclone DDS already provides a CMake module that its RMW implementation uses directly. [ros](https://docs.ros.org/en/lyrical/Concepts/Advanced/About-Middleware-Implementations.html)[ros](https://docs.ros.org/en/lyrical/Concepts/Advanced/About-Middleware-Implementations.html)

Many RMW packages also build on the shared `rmw_dds_common` package, which holds common graph-discovery logic for DDS-based implementations.

### RMW Implementations

| Implementation | RMW package | Protocol family | Notes |
| --- | --- | --- | --- |
| eProsima Fast DDS | `rmw_fastrtps_cpp` (static type support), `rmw_fastrtps_dynamic_cpp` (dynamic type support) | DDS / RTPS | Default RMW |
| Eclipse Cyclone DDS | `rmw_cyclonedds_cpp` | DDS / RTPS | Open source |
| RTI Connext DDS | `rmw_connextdds` | DDS / RTPS | Requires a Connext installation and license terms from RTI |
| GurumNetworks GurumDDS | `rmw_gurumdds_cpp` | DDS / RTPS | Commercial vendor implementation |
| Eclipse Zenoh | `rmw_zenoh_cpp` | Zenoh (non-DDS) | Router-based discovery; packaged with binary releases starting with Kilted Kaiju |

Relevant facts from the ROS documentation:

- `rmw_fastrtps_cpp` adapts eProsima's Fast DDS to ROS 2's middleware API, while `rmw_zenoh_cpp` provides similar integration for the Zenoh protocol. [ros](https://docs.ros.org/en/kilted/Concepts/Advanced/About-Middleware-Implementations.html)
- The default RMW vendor is eProsima's Fast DDS. The Lyrical supported-platforms page states that the default middleware in ROS Lyrical is `rmw_fastrtps_cpp`. [ros](https://docs.ros.org/en/lyrical/Installation/RMW-Implementations.html)[ros](https://docs.ros.org/en/kilted/Releases/lyrical/supported-platforms.html)
- Binary releases for active distributions include built-in support for several RMW implementations (Fast DDS, RTI Connext Pro, Eclipse Cyclone DDS, GurumDDS), and since Kilted Kaiju also Eclipse Zenoh. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Different-Middleware-Vendors.html)
- RMWs other than Fast DDS can be enabled by installing additional packages, without rebuilding anything or replacing existing packages. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Different-Middleware-Vendors.html)
- In a source-built workspace, multiple RMW implementations can be built simultaneously, and Fast DDS is selected as the default if it is available. [ros](https://docs.ros.org/en/lyrical/Concepts/Intermediate/About-Different-Middleware-Vendors.html)
- For Lyrical, the platform-support documentation lists Connext DDS, Cyclone DDS, Fast DDS, and `rmw_zenoh_cpp` among the middleware implementations, with Tier 1 entries for them. Middleware support depends on the platform tier: a Tier 1 middleware on a Tier 2 platform receives only Tier 2 support. The exact per-platform matrix is defined in REP 2000 and the distribution's supported-platforms page, so confirm it for your target distribution. [ros](https://docs.ros.org/en/kilted/Releases/lyrical/supported-platforms.html)

### Selecting and Verifying an RMW

**Example** (select an RMW per shell or per process):

```bash
# Install additional implementations (package names follow ros-<distro>-<package>)
sudo apt install ros-lyrical-rmw-cyclonedds-cpp

# Select for the current shell
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

# Or per process
RMW_IMPLEMENTATION=rmw_fastrtps_cpp ros2 run demo_nodes_cpp talker

# Verify what is in use
ros2 doctor --report | grep -i middleware
```

**Example** (query the active implementation at runtime):

```python
from rclpy.utilities import get_rmw_implementation_identifier

print(get_rmw_implementation_identifier())
```

```cpp
#include <cstdio>
#include "rmw/rmw.h"

int main()
{
  std::printf("%s\n", rmw_get_implementation_identifier());
  return 0;
}
```

**Output**

```text
rmw_cyclonedds_cpp
```

**Operational rules**

- Use the **same RMW implementation for every process in a graph** unless you have validated interoperability for your exact feature set.
- The `ros2` command-line tools use a background daemon for graph queries. After changing `RMW_IMPLEMENTATION`, domain ID, or discovery settings, restart it (`ros2 daemon stop`) so introspection reflects the new configuration.
- Launch files can set `RMW_IMPLEMENTATION` per node through environment actions, but mixing implementations across nodes of one system is an advanced configuration.

### Discovery

DDS-based implementations use RTPS discovery in two phases:

- **SPDP (Simple Participant Discovery Protocol)**: participants announce themselves, typically via multicast (and optionally unicast peers).
- **SEDP (Simple Endpoint Discovery Protocol)**: matched participants exchange information about their readers and writers, and endpoints match when topic, type, and QoS are compatible.

```mermaid
sequenceDiagram
    participant A as Participant A
    participant M as Multicast / Peers
    participant B as Participant B
    A->>M: SPDP announce (participant info)
    B->>M: SPDP announce (participant info)
    M-->>A: B discovered
    M-->>B: A discovered
    A->>B: SEDP (my readers and writers)
    B->>A: SEDP (my readers and writers)
    Note over A,B: Endpoints match if topic, type and QoS are compatible
    A->>B: Data samples
```

**Scaling.** In simple discovery with $N$ participants, each pair exchanges discovery state, so the number of participant pairs is:

$$\binom{N}{2} = \frac{N(N-1)}{2}$$

This quadratic growth is why large fleets, Wi-Fi networks that handle multicast poorly, and cross-subnet deployments often need a different discovery strategy. Endpoint matching adds further cost, since a topic with $w$ writers and $r$ readers yields up to $w \cdot r$ matches.

**Controlling discovery scope** (environment variables defined by ROS 2; availability depends on distribution):

| Variable | Purpose |
| --- | --- |
| `ROS_DOMAIN_ID` | Isolates a graph into a numbered domain |
| `ROS_AUTOMATIC_DISCOVERY_RANGE` | Limits automatic discovery (for example to the local host, the subnet, or off) |
| `ROS_STATIC_PEERS` | Semicolon-separated list of peers to contact explicitly, used when automatic discovery is limited |
| `ROS_LOCALHOST_ONLY` | Older mechanism, superseded by the discovery-range variable in newer distributions |

**Fast DDS Discovery Server.** Fast DDS offers a centralized discovery mode in which clients contact a server instead of using multicast.

```bash
# Terminal 1: start a discovery server
fastdds discovery --server-id 0

# Terminal 2: point a node at the server
export ROS_DISCOVERY_SERVER=127.0.0.1:11811
ros2 run demo_nodes_cpp talker
```

Introspection tools such as `ros2 topic list` need a client configuration capable of seeing the full graph (Fast DDS calls this a super client). Consult the Fast DDS documentation for the setup that matches your version.

### Zenoh and `rmw_zenoh_cpp`

`rmw_zenoh_cpp` replaces RTPS with the Zenoh protocol. Its architecture differs from DDS in ways that matter operationally:

- **Router-based discovery.** Nodes connect to a Zenoh router and receive discovery information about other peers through the router's gossip functionality. The project notes that manually launching the router is expected to become unnecessary in the future. [github](https://github.com/atolab/rmw_zenoh)
- **Services use queryables.** `rmw_zenoh_cpp` uses Zenoh queryables to implement ROS 2 services. [ros](https://docs.ros.org/en/kilted/Concepts/Advanced/About-Middleware-Implementations.html)
- **Startup behavior.** Nodes check for a router at startup. If `ZENOH_ROUTER_CHECK_ATTEMPTS` is unset or 0, they wait indefinitely for a router; a negative value skips the check; a positive value makes that many attempts with a one-second wait between checks. [github](https://github.com/atolab/rmw_zenoh)
- **Configuration files.** The router and session use separate default configuration files (`DEFAULT_RMW_ZENOH_ROUTER_CONFIG.json5` and `DEFAULT_RMW_ZENOH_SESSION_CONFIG.json5`), which can be replaced through `ZENOH_ROUTER_CONFIG_URI` and `ZENOH_SESSION_CONFIG_URI`. The `ZENOH_CONFIG_OVERRIDE` variable overrides individual fields after those files are processed. [github](https://github.com/atolab/rmw_zenoh)[ros](https://index.ros.org/r/rmw_zenoh)
- **Multi-host bridging.** To bridge hosts, one host's router configuration is updated with an endpoint of the other host's router, so the router connects to it at startup. [github](https://github.com/atolab/rmw_zenoh)
- **IPv4-only systems.** The default configuration makes the router listen on IPv6 only, which can crash it on IPv4-only systems. Replacing `tcp/[::]:7447` with `tcp/0.0.0.0:7447` in the `listen.endpoints` list resolves this. [ros](https://index.ros.org/r/rmw_zenoh)

**Example** (start a router and run a node over Zenoh):

```bash
# Terminal 1: Zenoh router
ros2 run rmw_zenoh_cpp rmw_zenohd

# Terminal 2: node using Zenoh
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run demo_nodes_cpp talker
```

**Example** (custom session configuration):

```bash
export ZENOH_SESSION_CONFIG_URI=/etc/robot/zenoh_session.json5
export ZENOH_ROUTER_CHECK_ATTEMPTS=5
ros2 run my_pkg my_node
```

Zenoh and DDS use different wire protocols, so a Zenoh-based node does not talk directly to a DDS-based node. Bridging DDS and Zenoh networks requires a separate bridge component maintained outside the core RMW. Verify its maturity and supported distributions before depending on it.

### Transports and Large Data

- **UDP** is the interoperable baseline. Multicast discovery works on many wired LANs but is often unreliable on Wi-Fi.
- **Shared memory** lets processes on the same host exchange data without crossing the network stack. Availability and defaults differ per vendor (for example, Fast DDS includes a shared-memory transport, and Cyclone DDS integrates with iceoryx).
- **TCP** is supported by some vendors for routed or WAN links.
- **Loaned messages and zero-copy** let publishers write directly into middleware-owned buffers. Support depends on the RMW, the message type (fixed-size types are the usual requirement), and configuration. The Lyrical release also introduces `rosidl::Buffer`, which is described as bringing zero-copy GPU data transfer to ROS 2. [x](https://x.com/NVIDIARobotics/status/2057930658664812631)

UDP datagrams are limited in size, so large samples (images, point clouds) are fragmented by RTPS. Under load, the Linux IP reassembly and socket buffers can overflow, which appears as dropped or incomplete large messages. A common tuning starting point:

```bash
# Illustrative values; tune for your workload and memory budget
sudo sysctl -w net.ipv4.ipfrag_time=3
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728
sudo sysctl -w net.core.rmem_max=2147483647
```

Behavior varies by kernel, NIC, and vendor, and any specific numbers should be validated by measurement.

### Vendor-Specific Configuration

Each DDS vendor has its own configuration mechanism, in addition to ROS-level settings.

**Fast DDS** reads XML profiles:

```bash
export FASTRTPS_DEFAULT_PROFILES_FILE=/etc/robot/fastdds_profile.xml
# Let the XML profile's QoS override ROS-provided QoS (use with care)
export RMW_FASTRTPS_USE_QOS_FROM_XML=1
# Publication mode for the RMW (synchronous or asynchronous)
export RMW_FASTRTPS_PUBLICATION_MODE=SYNCHRONOUS
```

**Cyclone DDS** reads configuration from `CYCLONEDDS_URI` (a file URI or inline XML):

```bash
export CYCLONEDDS_URI='<CycloneDDS><Domain><General><Interfaces><NetworkInterface name="eth0"/></Interfaces></General></Domain></CycloneDDS>'
```

Element names in Cyclone DDS configuration have changed between releases, so check the reference for the installed version.

**Connext DDS** uses XML QoS profile files and RTI-specific environment variables. Consult RTI documentation for the version matching your `rmw_connextdds` build.

Treat vendor configuration as part of your deployment artifact: version it, test it, and pin the vendor library version alongside the ROS distribution.

### QoS Mapping and Compatibility

ROS 2 exposes DDS QoS policies through a profile with reliability, durability, history, depth, deadline, lifespan, liveliness, and lease duration. DDS uses a **request-offered** model: a subscription requests a policy level, a publisher offers one, and the endpoints match only if the offer satisfies the request.

| Policy | Publisher offers | Subscriber requests | Result |
| --- | --- | --- | --- |
| Reliability | RELIABLE | RELIABLE | Connects |
| Reliability | RELIABLE | BEST_EFFORT | Connects (best-effort behavior) |
| Reliability | BEST_EFFORT | BEST_EFFORT | Connects |
| Reliability | BEST_EFFORT | RELIABLE | **Incompatible** |
| Durability | TRANSIENT_LOCAL | TRANSIENT_LOCAL | Connects, late joiners receive stored samples |
| Durability | TRANSIENT_LOCAL | VOLATILE | Connects (volatile behavior) |
| Durability | VOLATILE | VOLATILE | Connects |
| Durability | VOLATILE | TRANSIENT_LOCAL | **Incompatible** |
| Deadline | Offered period at most requested period |  | Connects |
| Liveliness | Offered kind at least as strong as requested, offered lease at most requested |  | Connects |

When profiles are incompatible, the endpoints do not connect and a QoS-incompatibility event is raised. Inspect them with:

```bash
ros2 topic info /scan --verbose
```

Choose QoS deliberately for each data class. Sensor streams usually use the sensor-data profile (best-effort, shallow history), command and configuration topics use reliable delivery, and latched configuration topics use transient-local durability. The RMW layer exposes a compatibility-check function so tools and libraries can detect mismatches programmatically.

### Interoperability Across Vendors

RTPS is designed for cross-vendor interoperability, and basic topic traffic between DDS-based RMWs commonly works. Production systems should not assume full interoperability:

- Services and actions rely on request/reply correlation conventions that vary by RMW, so cross-vendor use can fail or behave inconsistently. [Unverified] for any specific vendor pair; test your own combination.
- Vendor-specific QoS extensions, type-support details, and discovery behavior may differ.
- Zenoh-based nodes are not wire-compatible with DDS-based nodes.
- Version skew within one vendor (for example different Fast DDS versions across hosts) can also cause problems.

The conservative production policy is a single RMW and a single vendor version across the system, with interoperability treated as an explicitly tested exception.

### Security

ROS 2 security (SROS 2) builds on DDS-Security for DDS-based RMWs. DDS-Security defines plugin interfaces for **authentication** (identity certificates), **access control** (signed permissions per participant), and **cryptography** (encryption and message authentication).

```bash
ros2 security create_keystore demo_keystore
ros2 security create_enclave demo_keystore /talker_listener/talker

export ROS_SECURITY_KEYSTORE=$PWD/demo_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
```

Support depends on the RMW and on how it was built. For Zenoh, the mechanism differs: the `zenoh_security_tools` package generates Zenoh session config files with access control, authentication, and encryption parameters, based on policies and keystores generated using `sros2`. Verify the security feature matrix of your chosen RMW and distribution before relying on it. [ros](https://docs.ros.org/en/ros2_packages/jazzy/api/zenoh_security_tools)

### Choosing an RMW for Production

| Priority | Candidate to evaluate first | Reason to evaluate |
| --- | --- | --- |
| Broadest default compatibility and tutorials | Fast DDS | It is the default and the most commonly assumed in documentation |
| Open-source DDS with its own configuration model | Cyclone DDS | Common alternative, easy to switch to |
| Commercial support and vendor tooling | Connext DDS or GurumDDS | Vendor-backed support contracts and tooling |
| Many hosts, Wi-Fi, routed or WAN networks | Zenoh | Router-based topology avoids multicast discovery |
| Fleet-wide centralized discovery on DDS | Fast DDS with Discovery Server | Reduces discovery traffic |

```mermaid
flowchart TD
    A["Need to pick an RMW"] --> B{"Multicast discovery reliable on your network?"}
    B -->|Yes| C{"Need commercial vendor support?"}
    B -->|No| D{"Willing to run Zenoh routers?"}
    C -->|Yes| E["Evaluate Connext or GurumDDS"]
    C -->|No| F["Evaluate Fast DDS and Cyclone DDS"]
    D -->|Yes| G["Evaluate rmw_zenoh_cpp"]
    D -->|No| H["Fast DDS with Discovery Server or static peers"]
    E --> I["Benchmark on target hardware with real message mix"]
    F --> I
    G --> I
    H --> I
    I --> J["Pin RMW, vendor version and config in the deployment"]
```

**Benchmarking guidance**

- Measure on the target hardware, network, and message mix. Published benchmarks rarely match your workload, and any ranking of vendors without measurement is [Unverified].
- Track latency distribution (median and tail percentiles), not only the mean. For a one-way sample, latency is $L = t_{recv} - t_{send}$, which requires synchronized clocks. Round-trip latency $L_{RTT}$ avoids clock sync, with one-way latency approximated by $L_{RTT}/2$ under symmetric paths.
- Measure CPU load, memory use, discovery time at your node count, and behavior under packet loss and node restarts.
- Test the failure modes that matter: network partitions, late joiners, and QoS mismatches.

### Containers, Hosts and Networking

- **Host networking.** DDS multicast and shared memory often work most simply with `--network host`. Bridge networks can break multicast discovery, so use unicast peers, a discovery server, or Zenoh routers.
- **Shared memory across containers.** Same-host shared-memory transports generally need shared IPC and a shared `/dev/shm` between containers. Without these, communication falls back to the network path or fails to match.
- **Firewalls.** DDS-based systems need the RTPS port range for the chosen domain open (see the port formulas above). Zenoh needs the router's listen port (7447 in the default configuration).
- **Time and clocks.** Use a common time source (NTP or PTP) when correlating timestamps across hosts.

### Troubleshooting

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| Nodes do not see each other across hosts | Multicast blocked, different domain ID, discovery range set to localhost | `ROS_DOMAIN_ID`, `ROS_AUTOMATIC_DISCOVERY_RANGE`, firewall, network multicast support |
| Nodes see each other but no data | QoS incompatibility | `ros2 topic info -v`, QoS events, publisher vs subscriber profiles |
| Works on one RMW, fails on another | Different QoS defaults, type support, or discovery behavior | Retest with explicit QoS and the same RMW everywhere |
| CLI shows stale or wrong graph | Daemon running with old RMW or settings | `ros2 daemon stop`, then retry |
| Large messages dropped | UDP fragmentation or buffer limits | Kernel buffer tuning, shared memory, reduce message size |
| High CPU at startup in large systems | Discovery storm from many participants | Discovery server, static peers, Zenoh, fewer participants |
| Zenoh nodes hang at startup | No router reachable | Start `rmw_zenohd`, check `ZENOH_ROUTER_CHECK_ATTEMPTS`, router endpoint |
| Zenoh router crashes on start | IPv6-only default listener on an IPv4-only host | Change the listen endpoint to an IPv4 address |

### Common Pitfalls

1. **Assuming the default is always optimal.** Fast DDS is the default for compatibility reasons, so evaluate alternatives against your own workload.
2. **Mixing RMWs or vendor versions casually.** Interoperability is partial and often untested for services and actions.
3. **Leaving multicast discovery on production Wi-Fi.** Discovery loss and traffic storms are common, so use controlled peers, a discovery server, or Zenoh.
4. **Forgetting to restart the daemon** after changing RMW or discovery settings, then debugging stale graph data.
5. **Ignoring QoS.** Default QoS is not appropriate for all data. Sensor data, commands, and latched configuration each need explicit choices.
6. **Using domain IDs outside the recommended range.** High IDs can collide with ephemeral ports or exceed port limits.
7. **Unpinned vendor versions.** An OS update that silently upgrades a middleware library can change behavior.
8. **Assuming zero-copy is automatic.** Loaned or zero-copy paths depend on message types, RMW, and configuration.

### Verification Notes

- The default RMW, the list of RMWs shipped in binary releases, Zenoh packaging since Kilted Kaiju, Lyrical's Tier 1 listing, and the Zenoh router, configuration, and startup behavior come from ROS and `rmw_zenoh` documentation as of October 2026.
- The DDS layering, the ROS-to-DDS naming conventions, RTPS port formulas, QoS compatibility rules, and `rmw` API responsibilities reflect standard, documented behavior, but exact naming and defaults can differ by distribution and vendor version.
- Vendor environment variables (Fast DDS, Cyclone DDS, Connext) and kernel tuning values are common practice. Behavior may vary by version, so verify against the documentation for the exact versions you deploy.

**Conclusion**

The RMW interface isolates ROS 2 applications from the middleware. DDS contributes a layered standard (DCPS API, RTPS wire protocol, XTypes, DDS-Security) that several vendors implement behind RMW packages, while Zenoh offers a non-DDS alternative with router-based discovery. Fast DDS is the default, and Cyclone DDS, Connext DDS, GurumDDS, and Zenoh are available alternatives. In production, treat the RMW as a deliberate, pinned, benchmarked component. Use one implementation across the graph, set QoS and discovery scope explicitly, tune the network and OS for your message sizes, and validate security and interoperability for your own configuration.

**Related Topics**

- QoS policy design and QoS overrides per topic
- SROS 2 keystores, enclaves, and access-control policies
- Fast DDS XML profiles and Discovery Server deployment
- Cyclone DDS configuration and iceoryx shared memory
- Zenoh router topologies, ACLs, and multi-site bridging
- Loaned messages, zero-copy, and `rosidl::Buffer` for GPU data
- Network tuning for large messages and Wi-Fi robots
- Tracing and performance measurement with `ros2_tracing` and benchmark tools
- Fleet-scale deployment topologies and containerized networking