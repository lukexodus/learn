## DDS Concepts and RMW Implementations


### Overview

Data Distribution Service (DDS) is the underlying middleware standard that ROS2's communication layer is built on top of — a significant architectural departure from ROS1, which used a custom, centralized TCP-based transport with a single master node. ROS2 does not implement its own wire protocol; instead, it defines an abstraction layer called RMW (ROS Middleware) that maps ROS2's node/topic/service/action concepts onto whichever DDS (or DDS-like) implementation is configured, allowing multiple, competing, interchangeable middleware vendors to serve as ROS2's transport layer.

### Why DDS

DDS is an OMG (Object Management Group) standard originally developed for distributed real-time systems (defense, aerospace, industrial automation) prior to ROS2's adoption of it. Its core value propositions for ROS2 are:

- **Decentralized discovery** — no single point of failure equivalent to ROS1's `roscore` master; nodes discover each other via a distributed discovery protocol
- **Configurable Quality of Service** — fine-grained control over reliability, durability, history, and deadline semantics per topic, rather than a one-size-fits-all transport guarantee
- **Vendor interchangeability** — the DDS specification is standardized at the wire-protocol level (RTPS — Real-Time Publish-Subscribe), so different vendor implementations can theoretically interoperate

### The RMW Abstraction Layer

```mermaid
flowchart TD
    A["Application code: rclpy / rclcpp"] --> B["rcl (ROS Client Library, C)"]
    B --> C["rmw (ROS Middleware interface)"]
    C --> D["rmw_fastrtps_cpp"]
    C --> E["rmw_cyclonedds_cpp"]
    C --> F["rmw_connextdds"]
    D --> G[Fast DDS]
    E --> H[Eclipse Cyclone DDS]
    F --> I[RTI Connext DDS]
```

`rclpy` and `rclcpp` sit atop `rcl`, a shared C library implementing core ROS2 concepts once rather than duplicating logic per client library. `rcl` in turn calls into `rmw`, an abstract interface that any DDS vendor (or, in principle, a non-DDS middleware) can implement by providing a concrete `rmw_<vendor>_cpp` shared library. Application code written against `rclpy`/`rclcpp` is entirely unaware of which concrete RMW implementation is active underneath — switching vendors requires no application code changes, only an environment variable and the corresponding vendor package installed.

### Selecting an RMW Implementation

```bash
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
ros2 run my_package my_node
```

```bash
echo $RMW_IMPLEMENTATION   # check which is currently active
ros2 doctor --report        # reports the active middleware among other diagnostics
```

If `RMW_IMPLEMENTATION` is unset, the system falls back to whatever the ROS2 distribution's default RMW is (commonly Fast DDS in several distributions, though this default has varied across releases and packaging choices). All nodes intended to communicate with each other must use the **same** RMW implementation — DDS vendor interoperability at the RTPS wire-protocol level is theoretically standardized but has historically had practical gaps, so mixing vendors across nodes in one system is not a reliably supported configuration.

### Common RMW Implementations

| RMW Package | Underlying DDS | Notable Characteristics |
| --- | --- | --- |
| `rmw_fastrtps_cpp` | eProsima Fast DDS | Historically a common default in several ROS2 distributions; open source |
| `rmw_cyclonedds_cpp` | Eclipse Cyclone DDS | Open source, often cited for lower resource footprint |
| `rmw_connextdds` | RTI Connext DDS | Commercial, used in some safety-critical/industrial contexts |
| `rmw_zenoh_cpp` | Zenoh (not DDS) | Non-DDS pub/sub alternative, increasingly supported as an RMW option |

[Unverified] The specific default RMW implementation shipped per ROS2 distribution, and the current status/maturity of Zenoh-based RMW support, are actively evolving areas — this should be verified against the current documentation for the specific ROS2 distribution in use rather than assumed from any single fixed default.

### DDS Discovery

DDS nodes discover each other via a decentralized discovery protocol (SPDP/SEDP under RTPS) — typically multicast-based on a local network by default, meaning nodes on the same subnet discover each other automatically without any central registry. This is architecturally distinct from ROS1, where all nodes had to register with a single `roscore` master process; ROS2 has no equivalent single point of failure for basic node-to-node communication (though tools like `ros2 daemon` provide caching/convenience for CLI introspection, they are not required for nodes to discover and communicate with each other).

```mermaid
flowchart LR
    A[Node A starts] --> B[Multicast discovery announcement]
    C[Node B starts] --> D[Multicast discovery announcement]
    B --> E[Node B receives Node A's announcement]
    D --> F[Node A receives Node B's announcement]
    E --> G[Endpoints matched if QoS compatible]
    F --> G
```

### Domain IDs

```bash
export ROS_DOMAIN_ID=42
```

A **domain ID** partitions DDS discovery traffic — nodes with different `ROS_DOMAIN_ID` values do not discover or communicate with each other, even on the same physical network, as if they were on entirely separate networks from DDS's perspective. This is the standard mechanism for isolating multiple independent ROS2 systems sharing the same physical network (e.g., multiple robots, or a shared lab network with several unrelated ROS2 projects), avoiding accidental cross-talk without requiring physical network segmentation.

### DDS Entities Underlying ROS2 Concepts

| ROS2 Concept | Underlying DDS Entity |
| --- | --- |
| Node | Not a native DDS concept — implemented as a naming/grouping convention over DDS participants |
| Topic (publish) | DDS `DataWriter` on a `Topic` |
| Topic (subscribe) | DDS `DataReader` on the same `Topic` |
| QoS Profile | DDS QoS Policy (Reliability, Durability, History, etc.) |
| Domain ID | DDS `DomainParticipant` domain |

Notably, "node" is a ROS2-level organizational concept without a direct one-to-one DDS primitive — DDS itself only has participants, topics, readers, and writers; ROS2's node abstraction, along with its parameter services and naming conventions, is layered on top by `rcl`/`rmw`, not natively provided by the underlying DDS specification.

### DDS Middleware Configuration Files

Vendor-specific DDS behavior (transport tuning, discovery timeouts, security settings) is typically configured via vendor-specific XML configuration files, pointed to by vendor-specific environment variables (e.g., `FASTRTPS_DEFAULT_PROFILES_FILE` for Fast DDS, `CYCLONEDDS_URI` for Cyclone DDS) — these are not unified under a single ROS2-standard configuration mechanism, since they operate below the `rmw` abstraction boundary and are specific to whichever vendor is active.

### RMW/DDS Layering Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">ROS2 Middleware Stack (svg_diagram)</text>
<rect x="180" y="35" width="280" height="35" class="box" />
<text x="195" y="57" class="txt">rclpy / rclcpp (application-facing)</text>
<rect x="180" y="80" width="280" height="35" class="box" />
<text x="195" y="102" class="txt">rcl (shared C core logic)</text>
<rect x="180" y="125" width="280" height="35" class="box" />
<text x="195" y="147" class="txt">rmw (abstract middleware interface)</text>
<rect x="20" y="170" width="180" height="40" class="box" />
<text x="30" y="190" class="txt">rmw_fastrtps_cpp</text>
<text x="30" y="203" class="txt">-&gt; Fast DDS</text>
<rect x="230" y="170" width="180" height="40" class="box" />
<text x="240" y="190" class="txt">rmw_cyclonedds_cpp</text>
<text x="240" y="203" class="txt">-&gt; Cyclone DDS</text>
<rect x="440" y="170" width="180" height="40" class="box" />
<text x="450" y="190" class="txt">rmw_connextdds</text>
<text x="450" y="203" class="txt">-&gt; RTI Connext</text>
<line x1="320" y1="160" x2="110" y2="170" stroke="#38bdf8" />
<line x1="320" y1="160" x2="320" y2="170" stroke="#38bdf8" />
<line x1="320" y1="160" x2="530" y2="170" stroke="#38bdf8" />
<rect x="20" y="240" width="600" height="35" class="box" />
<text x="30" y="263" class="txt">ROS_DOMAIN_ID partitions discovery; all nodes must share one RMW vendor</text>
</svg>

### Common Pitfalls

- Running nodes with different `RMW_IMPLEMENTATION` values on the same system and expecting them to discover each other — DDS vendor interoperability across implementations is not a reliably supported configuration in practice despite RTPS wire-protocol standardization
- Forgetting `ROS_DOMAIN_ID` isolation when multiple unrelated ROS2 systems share a network, causing unexpected topic/service name collisions and cross-talk between systems that were assumed independent
- Assuming DDS discovery always uses multicast — some network environments (cloud VMs, certain WiFi configurations, restrictive corporate networks) block multicast traffic, requiring vendor-specific unicast discovery configuration that is not automatic
- Treating "node" as a DDS-native concept when debugging at the RMW/DDS layer — tools and vendor-specific diagnostics operate on participants/readers/writers, not directly on ROS2 node abstractions, which can be confusing when cross-referencing `ros2 node` output against lower-level DDS diagnostic tools
- Assuming QoS settings configured at the ROS2 `rclpy`/`rclcpp` level cover every vendor-specific DDS tuning knob — advanced transport behavior often still requires vendor-specific XML configuration files below the RMW abstraction

[Inference] The relative maturity, performance characteristics, and default distribution-level RMW choice among Fast DDS, Cyclone DDS, Connext, and newer non-DDS options like Zenoh continue to shift as the ROS2 ecosystem evolves, so any specific performance or default-selection claim should be treated as a snapshot in time rather than a permanent characteristic of the ecosystem.

**Related Topics**

- Quality of Service (QoS) Policies in Depth
- `ROS_DOMAIN_ID` and Network Isolation Strategies
- DDS Security (`SROS2`) and Authentication/Encryption
- Vendor-Specific DDS Tuning (Fast DDS XML Profiles, CycloneDDS URI Config)
- Zenoh as an Emerging Non-DDS RMW Option