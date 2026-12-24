## Distributed Discovery Across Networks

### Overview

Distributed Discovery in ROS 2 refers to how DDS participants (nodes) find and establish communication with each other across a network, and the strategies used to make this scale and function reliably across subnets, WANs, and constrained-bandwidth links. Default DDS discovery assumes a flat multicast-capable local network, which breaks down for larger fleets, cross-subnet deployments, and cloud-connected robots.

### Key Points

- Default ROS 2 discovery uses **Simple Discovery Protocol (SDP)**, relying on UDP multicast for participants to announce themselves — this generates O(n²) discovery traffic and typically does not traverse routed networks or firewalls without explicit configuration.
- A **Discovery Server** architecture (built into Fast DDS, ROS 2's default RMW in many distributions) replaces peer-to-peer multicast discovery with a centralized broker, reducing discovery traffic and enabling discovery across routed networks.
- `ROS_DOMAIN_ID` and `ROS_AUTOMATIC_DISCOVERY_RANGE` are environment-level controls governing discovery scope, independent of application-level namespacing.
- Cross-network communication (e.g. robot-to-cloud, or robots on separate physical sites) generally requires either a discovery server, a WAN-capable DDS configuration, or a bridging layer such as `zenoh` or `domain_bridge`, since raw multicast-based discovery does not function across most routed/WAN links.

### Default Discovery Behavior

```mermaid
flowchart TD
    A[Node A] -->|multicast announce| B((Local Network Multicast Group))
    C[Node B] -->|multicast announce| B
    D[Node C] -->|multicast announce| B
    B --> A
    B --> C
    B --> D
```

Every participant periodically multicasts its presence and listens for others', building a full mesh of known peers. This works well on a single flat LAN with a small number of participants but degrades as participant count grows (each addition increases discovery traffic roughly quadratically) and fails outright across most routed networks, since multicast is frequently blocked or not forwarded by routers.

### ROS_DOMAIN_ID

The domain ID partitions DDS traffic at the network level — participants on different domain IDs never discover each other, regardless of other configuration:

```bash
export ROS_DOMAIN_ID=42
```

| Value Range | Consideration |
| --- | --- |
| 0–232 (typical usable range) | Each domain ID maps to distinct UDP port ranges; too many concurrent domains on one network segment can exhaust the practical port range |

Distinct domain IDs are commonly used to isolate unrelated ROS 2 systems sharing physical network infrastructure (e.g. multiple independent robots' internal stacks) from each other entirely, as a coarser alternative or complement to namespacing.

### ROS_AUTOMATIC_DISCOVERY_RANGE

Controls how broadly a participant searches for peers:

```bash
export ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST   # only same-machine participants
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET      # same-subnet participants (default-like behavior)
export ROS_AUTOMATIC_DISCOVERY_RANGE=SYSTEM_DEFAULT  # defer to RMW-specific default behavior
```

Restricting discovery range reduces unnecessary discovery traffic and cross-talk in environments with multiple unrelated ROS 2 systems on the same physical network.

### Discovery Server Architecture (Fast DDS)

Instead of every participant discovering every other participant via multicast, a **Discovery Server** acts as a centralized rendezvous point: participants register with the server, and the server informs them of relevant peers.

```mermaid
flowchart TD
    A[Discovery Server] <-->|register/query| B[Robot 1 Participants]
    A <-->|register/query| C[Robot 2 Participants]
    A <-->|register/query| D[Cloud Node]
    B -.->|direct data traffic after discovery| C
    B -.->|direct data traffic after discovery| D
```

Critically, **data traffic still flows peer-to-peer** after discovery completes — the Discovery Server only brokers the initial discovery handshake, not ongoing communication, so it does not become a data-plane bottleneck.

Starting a discovery server:

```bash
fastdds discovery --server-id 0 --ip-address 192.168.1.10 --port 11811
```

Configuring participants to use it:

```bash
export ROS_DISCOVERY_SERVER="192.168.1.10:11811"
```

For redundancy, multiple discovery servers can be configured (participants register with all configured servers), avoiding a single point of failure for discovery itself.

### Discovery Across Routed Networks / WAN

Since UDP multicast typically does not traverse routers, cross-subnet or WAN deployments require one of:

| Approach | Mechanism |
| --- | --- |
| **Discovery Server with unicast** | Discovery Server communicates via unicast (routable), removing the multicast dependency for initial discovery |
| **Initial peers list** | Manually configuring known unicast addresses of remote participants, bypassing multicast discovery entirely |
| **`domain_bridge`** | A ROS 2 package that relays specific topics/services between separate ROS domains, useful when domains are intentionally isolated but selective data sharing is needed |
| **Zenoh RMW / zenoh-bridge-ros2dds** | An alternative middleware/bridge designed explicitly for WAN-scale, bandwidth-constrained, and intermittent-connectivity scenarios, often used for robot-to-cloud communication |

```xml
<!-- Fast DDS XML profile: initial peers for non-multicast discovery -->
<participant profile_name="wan_participant">
  <rtps>
    <builtin>
      <initialPeersList>
        <locator>
          <udpv4>
            <address>203.0.113.10</address>
            <port>7400</port>
          </udpv4>
        </locator>
      </initialPeersList>
    </builtin>
  </rtps>
</participant>
```

### Zenoh Bridging for Cloud/Remote Connectivity

For robots communicating with cloud infrastructure or across unreliable/high-latency links, `zenoh-bridge-ros2dds` is a common pattern: it presents itself as a DDS participant locally (participating in normal discovery) while relaying data over a Zenoh network session designed for WAN efficiency, NAT traversal, and intermittent connectivity — avoiding the assumption of a flat multicast-capable network that raw DDS discovery requires.

```mermaid
flowchart LR
    A[Robot ROS 2 Nodes] -->|local DDS discovery| B[zenoh-bridge-ros2dds]
    B -->|Zenoh session over WAN/TCP| C[Cloud zenoh-bridge-ros2dds]
    C -->|local DDS discovery| D[Cloud ROS 2 Nodes]
```

[Inference] Selection between a Discovery Server, `domain_bridge`, or a Zenoh-based bridge generally depends on the specific network topology and reliability characteristics involved — Discovery Server suits reliable LAN/routed-LAN fleets needing centralized discovery, while Zenoh-based bridging is more commonly reached for when WAN latency, intermittent connectivity, or NAT traversal are primary concerns.

### Discovery Scaling Summary

```mermaid
flowchart TD
    A{Fleet Size / Topology} -->|Small, single LAN| B[Default Multicast SDP]
    A -->|Larger LAN fleet, discovery traffic a concern| C[Discovery Server]
    A -->|Cross-subnet / routed network| D[Discovery Server + Unicast/Initial Peers]
    A -->|WAN / Cloud / Intermittent connectivity| E[Zenoh Bridge]
    A -->|Intentionally isolated domains, selective sharing| F[domain_bridge]
```

### Diagnosing Discovery Issues

```bash
# List discovered nodes - if empty/incomplete, discovery is likely misconfigured
ros2 node list

# Check active domain
echo $ROS_DOMAIN_ID

# Inspect DDS-level participant/discovery traffic (Fast DDS)
ros2 daemon stop
ros2 daemon start
ros2 topic list -v   # verbose shows discovered publisher/subscriber counts
```

### Common Issues

- **Nodes on the same machine don't discover each other**: mismatched `ROS_DOMAIN_ID` between terminals/processes, or an overly restrictive `ROS_AUTOMATIC_DISCOVERY_RANGE` setting.
- **Discovery works locally but fails across a router/VPN**: expected with default multicast-based SDP; requires a Discovery Server with unicast configuration, explicit initial peers, or a bridging solution.
- **Slow node startup with many participants**: default multicast discovery's O(n²) traffic scaling; migrate to a Discovery Server architecture.
- **Discovery Server single point of failure concerns**: configure multiple redundant discovery servers rather than relying on a single instance for critical fleet deployments.
- **Firewall blocking DDS traffic**: DDS typically uses a range of UDP ports derived from the domain ID; verify firewall rules permit the relevant port range, or configure TCP-based transport if UDP is entirely blocked.

**Related Topics**

- Namespacing Strategies for Robot Fleets as a complementary topic-level isolation mechanism
- Fast DDS Discovery Server deployment and redundancy configuration
- Zenoh middleware and `zenoh-bridge-ros2dds` for cloud/WAN connectivity
- `domain_bridge` for selective cross-domain topic relaying
- DDS QoS configuration for unreliable or high-latency network links