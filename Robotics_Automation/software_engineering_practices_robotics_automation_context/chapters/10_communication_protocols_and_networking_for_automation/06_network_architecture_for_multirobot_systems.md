## Network Architecture for Multi-Robot Systems


### Overview

Network architecture for multi-robot systems addresses how a fleet of robots, and the infrastructure coordinating them, communicate with each other and with any centralized or edge/cloud services — extending the single-robot onboard and protocol concerns covered elsewhere in this chapter and the concurrency chapter to a genuinely distributed, multi-machine, often wireless setting. Unlike a single robot's onboard network (where processors are physically co-located and interconnects are typically wired and reliable), a multi-robot network must contend with wireless connectivity, variable and sometimes hostile RF conditions, and the fundamental distributed-systems reality that any given robot may become unreachable from any other at any time.

### Topology Choices

```mermaid
flowchart TD
    A[Multi-Robot Network Topology] --> B[Centralized]
    A --> C[Decentralized / Peer-to-Peer]
    A --> D[Hierarchical / Hybrid]
    B --> B1["All robots ↔ central server/base station"]
    C --> C1["Robots communicate directly with each other, no central authority"]
    D --> D1["Local robot clusters peer-to-peer, aggregated upward to a coordinator"]
```

**Key Points**

- **Centralized**: every robot communicates with a central base station or fleet-management server, which typically also handles cross-robot coordination logic — simplest to reason about and implement, but the central point becomes both a single point of failure and a potential bandwidth/latency bottleneck as fleet size grows, and requires every robot to maintain connectivity back to that central point even when robots are physically near each other and could communicate directly
- **Decentralized/peer-to-peer**: robots communicate directly with nearby robots without routing through a central authority, offering better fault tolerance (no single point of failure) and potentially lower latency for robot-to-robot coordination that doesn't need to traverse to a central point and back, at the cost of substantially more complex coordination logic, since there is no single authoritative view of overall fleet state that any one node possesses by default
- **Hierarchical/hybrid**: combines both — robots form local peer-to-peer clusters (e.g., by physical proximity) with a designated cluster coordinator or gateway aggregating state upward to a central system, balancing the coordination simplicity of centralization against decentralization's fault tolerance and reduced central bottleneck, at the cost of the additional architectural complexity of defining and managing the cluster/hierarchy structure itself
- The choice among these fundamentally mirrors the general centralized-vs-decentralized architecture tradeoff introduced under network topology considerations elsewhere (e.g., the companion-computer-plus-multiple-onboard-processor topologies discussed under distributed computation across onboard processors), scaled up from within a single robot to across an entire fleet

### Wireless Connectivity Considerations

**Key Points**

- **Wi-Fi (IEEE 802.11)**: widely available, high bandwidth, but with connectivity range and reliability heavily dependent on physical environment (walls, RF interference, distance from access points) — well suited to indoor, infrastructure-supported deployments (warehouses, factories with dedicated Wi-Fi coverage) but less suitable for outdoor or highly mobile fleets that move beyond fixed access point coverage
- **Cellular (4G/5G)**: provides wide-area coverage without requiring dedicated local infrastructure, at the cost of dependency on external carrier network availability, variable latency, and potential cost-per-data considerations — appropriate for outdoor, wide-ranging fleets (delivery robots, agricultural equipment) where deploying dedicated Wi-Fi infrastructure across the entire operational area is impractical
- **Mesh networking**: robots (or dedicated relay nodes) forward each other's traffic hop-by-hop, extending effective communication range beyond any single robot's direct radio range and providing some resilience to a single link failure, at the cost of increased latency for multi-hop traffic and the added complexity of mesh routing protocols — a common choice for fleets operating in environments without reliable fixed infrastructure (search-and-rescue, outdoor exploration)
- **Intermittent connectivity as the normal case, not an edge case**: unlike a typical enterprise network where connectivity loss is treated as an exceptional failure, multi-robot systems — particularly outdoor, mobile, or long-range deployments — should be architected assuming that connectivity to any given peer or central system will be intermittent as a routine, expected condition, not a rare fault to merely tolerate gracefully as an afterthought [Inference]

### Discovery and Addressing at Fleet Scale

**Key Points**

- ROS2's default DDS discovery protocol (SPDP/SEDP, introduced across the ROS2 middleware items in this chapter) uses multicast for participant discovery by default — this works well within a single local network segment but does not automatically span multiple physically or logically separated network segments (different Wi-Fi access points' subnets, or robots connecting via cellular with no shared local multicast domain), a common practical obstacle when naively extending a single-robot ROS2 deployment to a multi-robot fleet
- **Domain ID partitioning**: ROS2's `ROS_DOMAIN_ID` mechanism allows multiple independent ROS2 graphs to coexist without interfering (each robot's own onboard ROS2 graph typically uses its own domain ID), but this is an isolation mechanism between graphs, not by itself a mechanism for meaningfully connecting multiple robots' graphs into one coordinated fleet-level system — a distinct architectural decision (discussed below) is needed for cross-robot topic/service sharing
- **Discovery Server / unicast discovery**: as an alternative to multicast-based discovery, ROS2 (via the underlying DDS implementation's discovery server feature, where supported) can use a centralized discovery server with unicast connections — better suited to multi-segment or WAN-spanning deployments where multicast discovery traffic wouldn't propagate correctly across the relevant network boundaries, trading multicast's more resilient any-to-any discovery for a design requiring the discovery server itself to remain reachable
- Zenoh (`rmw_zenoh`, introduced under lightweight and proprietary middleware alternatives) is specifically positioned as better suited than default DDS discovery for WAN-spanning or constrained-bandwidth multi-robot scenarios, since its discovery and routing model was designed with these broader-scale scenarios in mind rather than DDS's original single-LAN-segment assumptions

### Isolating Robot-Local vs. Fleet-Wide Communication

```mermaid
flowchart TD
    subgraph Robot1["Robot 1 (local ROS2 graph, own DOMAIN_ID)"]
        R1N[Onboard nodes]
    end
    subgraph Robot2["Robot 2 (local ROS2 graph, own DOMAIN_ID)"]
        R2N[Onboard nodes]
    end
    R1N -->|selected topics only| BRIDGE1[Fleet Bridge / Gateway Node]
    R2N -->|selected topics only| BRIDGE2[Fleet Bridge / Gateway Node]
    BRIDGE1 <--> FLEET[Fleet Coordination Layer]
    BRIDGE2 <--> FLEET
```

**Key Points**

- A common and generally preferable architectural pattern keeps each robot's own internal ROS2 graph (sensor drivers, low-level control, internal perception pipelines) isolated to that robot alone, with only a deliberately selected, minimal set of topics/services exposed across the fleet-wide network boundary through an explicit bridge or gateway node — rather than naively merging every robot's full internal ROS2 graph into one shared DDS domain
- This mirrors the general "explicit, minimal, auditable gateway rather than bridge-everything" principle introduced under interfacing across middleware generations (there applied to `ros1_bridge`'s `--bridge-all-topics` versus a static, explicitly scoped configuration) — the same reasoning applies at fleet scale: bridging every internal topic across a wireless, bandwidth-constrained, and potentially unreliable fleet network multiplies both the bandwidth cost and the failure surface unnecessarily
- Isolating each robot's internal graph also means a temporary loss of fleet-wide connectivity does not affect that robot's own internal sensor-to-actuator control loops, which continue operating entirely within the robot's own onboard network regardless of external connectivity state — a direct extension of the fault-isolation principle from distributed computation across onboard processors, now applied at the inter-robot rather than intra-robot boundary

### Fleet Coordination Communication Patterns

**Key Points**

- **Centralized fleet manager pattern**: a central service (potentially cloud-hosted) receives status updates from each robot and issues task assignments or coordination commands back — appropriate when the coordination logic genuinely benefits from a global view of the entire fleet's state (e.g., optimal task allocation across many robots), accepting the central service as an explicit dependency and potential bottleneck
- **Distributed consensus / auction-based coordination**: robots negotiate task allocation or coordination decisions directly among themselves (e.g., market-based task auction algorithms) without requiring a central coordinator to be reachable — more resilient to connectivity loss to any central point, at the cost of more complex peer-to-peer negotiation protocols and the general challenges of distributed consensus under unreliable, variable-latency communication
- **Shared blackboard / distributed database**: robots and coordination services read and write to a shared, possibly eventually-consistent data store representing fleet-wide state (robot positions, task assignments, map data) — this pattern accepts that different robots may observe slightly stale or inconsistent views of fleet state at any given moment, in exchange for not requiring every coordination decision to synchronously round-trip through a single point
- Bandwidth-constrained fleet networks commonly favor sending compact, high-level state summaries (robot pose, battery level, current task status) rather than raw sensor data across the fleet-wide network boundary, reserving high-bandwidth raw data transfer (e.g., full sensor logs, map data) for occasions when a robot has higher-bandwidth connectivity available (e.g., docked and connected to wired Ethernet or high-bandwidth Wi-Fi) rather than attempting continuous raw data streaming over a bandwidth-constrained wireless link [Inference]

### Time Synchronization Across a Fleet

**Key Points**

- Coordinated multi-robot behaviors (formation control, synchronized task execution, or simply meaningfully comparing timestamped observations from different robots for shared-map building) require some degree of clock synchronization across the fleet, extending the cross-processor clock synchronization need introduced under distributed computation across onboard processors to a wireless, potentially higher-latency and more variable-latency network setting
- **NTP (Network Time Protocol)** is the common choice for fleet-wide time synchronization over standard Wi-Fi/cellular networks, offering millisecond-to-sub-millisecond accuracy sufficient for many coordination tasks, though generally less precise than PTP's sub-microsecond capability — PTP's higher precision typically assumes a more controlled, lower-jitter network than a wireless multi-robot fleet network usually provides, making NTP's more modest precision often the practically achievable target in this specific setting
- Systems requiring tighter synchronization than NTP over wireless can achieve sometimes fall back to distributed algorithms that explicitly account for and estimate inter-robot clock offset and communication latency, rather than assuming a shared, precisely synchronized clock is achievable at all — an application-level accommodation for the network's actual achievable precision rather than an attempt to force higher precision than the physical network supports

### Security Considerations Specific to Multi-Robot Networks

**Key Points**

- A wireless, multi-robot network is a substantially larger and more exposed attack surface than a single robot's wired onboard network — authentication between robots and any central coordination service, and encryption of fleet-wide traffic, are considerations that a purely onboard, physically-secured single-robot network might reasonably deprioritize but that a wireless multi-robot deployment cannot
- DDS-Security (an extension to the DDS specification underlying ROS2's default middleware) provides authentication, access control, and encryption capabilities specifically for this kind of scenario, and its use becomes considerably more important once a robot's ROS2 graph, or any bridged subset of it, is exposed across a wireless fleet network rather than remaining confined to a single robot's isolated onboard wiring
- Physical/RF-layer security considerations (e.g., resistance to jamming or eavesdropping on the wireless link itself) are a distinct concern layered beneath any application/middleware-level security, relevant particularly for fleets operating in security-sensitive or adversarial environments — a consideration generally outside the scope of software architecture alone and requiring coordination with the fleet's RF/hardware design

### Design Considerations Summary

**Example**

| Consideration | Single-Robot Onboard Network | Multi-Robot Fleet Network |
| --- | --- | --- |
| Physical medium | Wired, reliable, low-latency (per distributed computation across onboard processors) | Wireless (Wi-Fi/cellular/mesh), variable latency, routine intermittent connectivity |
| Discovery | Default DDS multicast discovery, single local segment | Requires explicit handling — discovery server, domain partitioning, or Zenoh — for multi-segment/WAN scenarios |
| Fault isolation boundary | Between onboard processors (companion computer vs. MCU) | Between individual robots — one robot's network loss should not affect another's internal operation |
| Time synchronization | PTP achievable, sub-microsecond | NTP more realistic given wireless network jitter; sub-millisecond typical target |
| Security posture | Physically secured onboard wiring, lower external exposure | Wireless, externally exposed; DDS-Security and equivalent authentication/encryption considerably more important |
| Coordination pattern | Direct IPC/shared memory between co-located processes | Explicit gateway/bridge exposing only a deliberately minimal, selected topic set fleet-wide |

---

**Related Topics**

- ROS2 Discovery Server configuration for multi-segment and WAN-spanning fleet deployments
- DDS-Security configuration (authentication, access control, encryption) for networked multi-robot systems
- Distributed consensus and market-based task allocation algorithms for decentralized fleet coordination
- Mesh networking protocols and multi-hop routing for infrastructure-free multi-robot deployments
- Bandwidth-aware data prioritization strategies for intermittently-connected robot fleets