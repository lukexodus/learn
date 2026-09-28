## Discovery and Domain ID Configuration

### Overview

Discovery is the process by which ROS2 nodes locate each other on a network without any central registry or master process — a fundamental architectural shift from ROS1's single-`roscore` design. Domain ID configuration is the primary mechanism for partitioning that discovery process, allowing multiple independent ROS2 systems to coexist on the same physical network without interfering with one another. Both are governed by the underlying DDS middleware rather than being ROS2-specific inventions layered separately on top.

### How DDS Discovery Works

DDS discovery operates in two phases, standardized under the RTPS (Real-Time Publish-Subscribe) wire protocol:

```mermaid
flowchart TD
    A["Node starts -> creates DomainParticipant"] --> B["SPDP: Simple Participant Discovery Protocol"]
    B --> C["Multicast announcement: 'I exist, here is my domain'"]
    C --> D["Other participants in same domain receive announcement"]
    D --> E["SEDP: Simple Endpoint Discovery Protocol"]
    E --> F["Exchange of topic/DataReader/DataWriter metadata"]
    F --> G["QoS compatibility checked per endpoint pair"]
    G --> H["Matched endpoints begin data exchange"]
```

- **SPDP (Participant Discovery)** — participants announce their existence, typically via UDP multicast on a well-known port range, allowing any other participant in the same domain to become aware of them without prior configuration
- **SEDP (Endpoint Discovery)** — once participants are aware of each other, they exchange detailed metadata about their topics, `DataWriter`/`DataReader` endpoints, and QoS settings, at which point compatible endpoints are matched and begin actual data exchange

This entire process happens automatically and continuously in the background — nodes do not need to be told about each other's existence in advance, and new nodes joining a running system are discovered dynamically without restarting anything already running.

### ROS_DOMAIN_ID

```bash
export ROS_DOMAIN_ID=42
ros2 run my_package my_node
```

`ROS_DOMAIN_ID` maps directly onto the DDS domain concept — nodes with different domain ID values are, from DDS's discovery perspective, effectively on separate networks, even if physically on the same subnet. This is the standard mechanism for:

- Isolating multiple robots on a shared lab or office network, so each robot's ROS2 graph doesn't discover or interfere with another's
- Separating a development/testing ROS2 system from a production one running concurrently on the same machine or network
- Preventing accidental topic/service name collisions between genuinely unrelated ROS2 projects sharing infrastructure

Valid domain ID values are constrained to a specific range (commonly 0-232, though the exact usable range and any reserved values can depend on the underlying DDS vendor's port-mapping scheme, since domain ID is used to compute the actual UDP port numbers used for discovery traffic). Because of this port-derivation relationship, an excessively large domain ID can produce port numbers outside the OS's usable range, causing discovery to silently fail rather than raising an immediately obvious configuration error.

### Verifying Domain Isolation

```bash
# Terminal 1
export ROS_DOMAIN_ID=1
ros2 topic pub /test std_msgs/msg/String "{data: 'hello from domain 1'}"

# Terminal 2 (different domain)
export ROS_DOMAIN_ID=2
ros2 topic echo /test
# Nothing received - different domains, no discovery occurs
```

```bash
ros2 daemon status   # confirms which domain the CLI daemon itself is operating on
```

The `ros2` CLI tool's background daemon (used for caching node/topic introspection) itself operates within a specific domain — a common point of confusion when a node published on one domain doesn't appear in `ros2 topic list` run from a shell with a different `ROS_DOMAIN_ID` exported.

### Multicast Discovery in Constrained Network Environments

Multicast-based discovery, while automatic and convenient on a typical local network, can fail silently in environments where multicast traffic is blocked or unsupported:

- Cloud VM networks (many cloud providers disable multicast by default between instances)
- Certain WiFi access point configurations that suppress multicast for power-saving or interference reasons
- Corporate/restrictive network environments with multicast explicitly filtered

In these cases, vendor-specific configuration is required to fall back to unicast discovery — for example, Fast DDS and Cyclone DDS each provide XML/environment-variable-based configuration for explicit peer lists or discovery server modes that bypass multicast dependency entirely. [Unverified] The exact configuration syntax and feature names for unicast/discovery-server fallback differ meaningfully between RMW vendor implementations and have evolved across ROS2 releases, so the specific vendor's current documentation should be consulted directly when multicast discovery is known to be unavailable in a target deployment environment.

### Discovery Server (Alternative to Peer-to-Peer Discovery)

Some DDS vendors (notably Fast DDS) offer a **Discovery Server** mode as an alternative to the default fully peer-to-peer multicast discovery model — a lightweight centralized discovery broker that participants register with, reducing multicast discovery traffic in large systems with many participants, though notably this is a discovery-time optimization rather than a reintroduction of a ROS1-style single point of failure for actual data transport, since data exchange itself remains direct peer-to-peer once endpoints are matched.

```mermaid
flowchart LR
    A[Discovery Server process] --> B[Participant 1 registers]
    A --> C[Participant 2 registers]
    A --> D[Participant 3 registers]
    B -.->|Direct data exchange, no server involvement| C
    B -.->|Direct data exchange| D
```

### Domain ID and Discovery Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Domain Isolation (svg_diagram)</text>
<rect x="20" y="45" width="280" height="90" class="box" />
<text x="30" y="65" class="txt">ROS_DOMAIN_ID=1</text>
<text x="30" y="85" class="txt">Robot A: driver_node</text>
<text x="30" y="100" class="txt">Robot A: controller_node</text>
<text x="30" y="115" class="txt">(mutual discovery only)</text>
<rect x="340" y="45" width="280" height="90" class="box" />
<text x="350" y="65" class="txt">ROS_DOMAIN_ID=2</text>
<text x="350" y="85" class="txt">Robot B: driver_node</text>
<text x="350" y="100" class="txt">Robot B: controller_node</text>
<text x="350" y="115" class="txt">(mutual discovery only)</text>
<rect x="150" y="160" width="340" height="35" class="box" />
<text x="160" y="183" class="txt">Same physical network, zero cross-discovery</text>
<rect x="20" y="220" width="600" height="35" class="box" />
<text x="30" y="243" class="txt">SPDP: multicast participant announcement (per-domain)</text>
<rect x="20" y="265" width="600" height="35" class="box" />
<text x="30" y="288" class="txt">SEDP: endpoint/QoS metadata exchange -&gt; matched pairs communicate</text>
</svg>

### Common Pitfalls

- Forgetting to export `ROS_DOMAIN_ID` consistently across every terminal/process expected to communicate, resulting in nodes that appear to "not see" each other despite being on the same physical machine and network
- Assuming multicast-based discovery works uniformly across all network environments — cloud, VPN, and restrictive WiFi setups frequently block multicast, causing silent discovery failure with no obvious error message
- Choosing an excessively large or otherwise invalid `ROS_DOMAIN_ID` value that maps to out-of-range or already-in-use UDP ports, causing discovery to silently fail rather than producing a clear configuration error
- Confusing the `ros2` CLI daemon's own domain context with the domain of the nodes being inspected, leading to `ros2 topic list`/`ros2 node list` appearing to miss nodes that are actually running correctly on a different domain
- Assuming a Discovery Server (where used) reintroduces a single point of failure for data transport — it typically only affects the discovery/registration handshake, not the peer-to-peer data path once endpoints are matched, though the failure characteristics of any centralized discovery component should still be understood for the specific vendor implementation in use

[Inference] Exact default discovery behavior, available discovery-server-style alternatives, and their configuration syntax differ across RMW vendor implementations and continue to evolve across ROS2 distributions, so any specific claim about discovery fallback mechanisms should be confirmed against the current documentation of whichever RMW implementation is actually active in a given deployment.

**Related Topics**

- DDS Concepts and RMW Implementations
- SROS2 Security and Encrypted Discovery
- Multi-Robot Network Architecture and Domain Partitioning Strategies
- Vendor-Specific Discovery Configuration (Fast DDS Discovery Server, CycloneDDS Peers)
- `ros2 daemon` Behavior and CLI Introspection Caching