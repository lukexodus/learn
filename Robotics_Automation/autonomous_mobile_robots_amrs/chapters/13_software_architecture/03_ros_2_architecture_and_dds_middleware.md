## ROS 2 Architecture and DDS Middleware


### Overview

ROS 2 is a middleware framework for robot software whose architecture is built around a layered client-library stack and a pluggable communication middleware. The default communication layer is based on the Data Distribution Service (DDS), an Object Management Group (OMG) standard for data-centric publish/subscribe communication, with its wire protocol RTPS (Real-Time Publish-Subscribe, also called DDSI-RTPS). ROS 2 hides the specific DDS vendor behind an abstraction called the ROS Middleware Interface (RMW), so application code stays independent of the middleware implementation.

For Autonomous Mobile Robots (AMRs), this architecture provides decentralized discovery (no central master), configurable Quality of Service (QoS), multi-robot isolation through domains and namespaces, optional security, and support for real-time-capable designs. Understanding how layers, discovery, QoS, and transports interact is essential for diagnosing latency, connectivity, and scaling problems in fleets.

**Key Points**

- ROS 2 layers: application, client library (`rclcpp`, `rclpy`), `rcl` (C), `rmw` (interface), RMW implementation, DDS vendor library, transport.
- DDS is data-centric: participants exchange typed samples on named topics, with QoS policies negotiated per endpoint pair.
- Discovery is peer-to-peer by default, using multicast, which is a frequent source of problems on Wi-Fi and across subnets.
- The RMW layer permits vendor changes (Fast DDS, Cyclone DDS, Connext DDS, and non-DDS options such as Zenoh) without recompiling application code. Supported middleware, defaults, and variable names differ by ROS 2 distribution; verify against the documentation of the release in use.

### Layered Architecture

```mermaid
flowchart TD
    A[Application nodes and libraries] --> B[Client libraries: rclcpp, rclpy, rclc, others]
    B --> C[rcl: C client library, common logic]
    C --> D[rmw: middleware-agnostic interface]
    D --> E1[rmw_fastrtps_cpp]
    D --> E2[rmw_cyclonedds_cpp]
    D --> E3[rmw_connextdds]
    D --> E4[rmw_zenoh_cpp]
    E1 --> F1[Fast DDS]
    E2 --> F2[Cyclone DDS]
    E3 --> F3[Connext DDS]
    E4 --> F4[Zenoh]
    F1 --> G[Transports: UDP, TCP, shared memory]
    F2 --> G
    F3 --> G
    F4 --> G
```

| Layer | Responsibility |
| --- | --- |
| Application | Node logic, algorithms, launch files, parameters |
| Client library | Language-specific API: nodes, publishers, subscriptions, timers, executors |
| `rcl` | Language-independent C implementation of core concepts (naming, graph, timers, parameters, lifecycle), so language bindings stay thin |
| `rmw` | Stable C interface for pub/sub, services, discovery graph, QoS, serialization hooks, and wait sets |
| RMW implementation | Adapter that maps `rmw` calls to a specific middleware |
| DDS / middleware | Discovery, serialization transport, QoS enforcement, reliability, history |
| Transport | UDP unicast/multicast, TCP, shared memory, or other links |

Other important packages in the stack:

- **`rosidl`**: generates language-specific code (C, C++, Python) and type support from `.msg`, `.srv`, and `.action` files. Type support is middleware-specific (`rosidl_typesupport_fastrtps`, `rosidl_typesupport_introspection`) and is selected at runtime.
- **`rclcpp` executors and waitsets**: schedule callbacks from ready entities.
- **`rcutils` and `rcpputils`**: allocators, logging, string, and filesystem utilities.
- **`rosgraph`-equivalent introspection**: graph queries expose nodes, topics, and endpoint QoS.

### Selecting and Configuring the Middleware

The RMW implementation is chosen at runtime.

```bash
# Select middleware per process (environment variable)
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
ros2 run demo_nodes_cpp talker

# List installed RMW implementations
ros2 doctor --report | grep -i middleware
```

Nodes using different RMW implementations can often interoperate over the standard RTPS wire protocol, but QoS behavior, vendor extensions (such as shared memory), and discovery details differ, so mixing vendors is discouraged in production. [Unverified] Interoperability across vendors depends on versions and features used; test on the target configuration.

| Middleware | Character | Notes |
| --- | --- | --- |
| Fast DDS (eProsima) | Feature-rich, shared memory transport, Discovery Server | Historically default in several distributions |
| Cyclone DDS (Eclipse) | Lightweight, low overhead | Often chosen for simplicity and performance; iceoryx shared memory integration available |
| Connext DDS (RTI) | Commercial, safety-oriented variants, extensive tooling | Requires licensing for some uses |
| Zenoh (`rmw_zenoh`) | Non-DDS, router-based, scalable discovery | [Unverified] Status and default-ness vary by distribution |

### DDS Concepts

| Concept | Definition |
| --- | --- |
| Domain | Isolated communication space identified by an integer domain ID |
| DomainParticipant | Entry point of an application into a domain; ROS 2 typically maps one context (process) to one participant, with nodes multiplexed on it |
| Topic | Named channel associated with a type |
| Publisher / DataWriter | Sends samples on a topic |
| Subscriber / DataReader | Receives samples on a topic |
| Sample / Instance | A data value; keyed topics identify instances by key fields |
| History cache | Buffers samples at writers and readers according to QoS |
| QoS policy | Configurable delivery behavior, matched between writer and reader |
| Partition | Logical grouping of endpoints within a domain |
| Discovery | Process by which participants and endpoints find one another |

```mermaid
flowchart LR
    subgraph Process A
        PA[DomainParticipant] --> W[DataWriter: /scan]
    end
    subgraph Process B
        PB[DomainParticipant] --> R1[DataReader: /scan]
        PB --> R2[DataReader: /odom]
    end
    subgraph Process C
        PC[DomainParticipant] --> W2[DataWriter: /odom]
    end
    W -- RTPS samples --> R1
    W2 -- RTPS samples --> R2
```

**ROS 2 to DDS mapping**

| ROS 2 | DDS |
| --- | --- |
| Context (process-level) | DomainParticipant |
| Node | Logical entity within a participant (a participant can host many nodes) |
| Topic `/scan` | DDS topic `rt/scan` (the `rt` prefix denotes ROS topics) |
| Service `/set_mode` | Two DDS topics: request `rq/set_modeRequest` and reply `rr/set_modeReply` |
| Action | Composed of services (`send_goal`, `cancel_goal`, `get_result`) and topics (`feedback`, `status`) |
| Publisher, Subscription | DataWriter, DataReader |
| `ROS_DOMAIN_ID` | DDS domain ID |
| Namespace | Part of the topic name string |

Domain ID selection influences UDP port numbers used by RTPS. The standard port mapping is:

$$\text{PB} + \text{DG}\times d + \text{PG}\times p$$

More explicitly, with port base $PB = 7400$, domain gain $DG = 250$, participant gain $PG = 2$, and per-message-class offsets $d_0$ to $d_3$:

$$\text{multicast discovery port} = PB + DG \cdot \text{domainId} + d_0$$



$$\text{unicast user port} = PB + DG \cdot \text{domainId} + d_3 + PG \cdot \text{participantId}$$

Because ports are derived from the domain ID, very high domain IDs can push ports into the operating system's ephemeral range, so ROS 2 documentation recommends keeping domain IDs within a limited range (commonly 0 to 101 for portability; check the current guidance).

### RTPS Wire Protocol

RTPS defines how DDS entities exchange data over unreliable transports such as UDP.

- **Submessages**: `DATA` (payload), `HEARTBEAT` (writer advertises available sequence numbers), `ACKNACK` (reader acknowledges or requests missing samples), `GAP` (irrelevant sequence numbers), and `INFO_TS`/`INFO_DST` (timestamp and destination info).
- **Reliable mode**: writers send heartbeats, readers reply with ACKNACKs, and writers retransmit missing samples from their history cache.
- **Best-effort mode**: no acknowledgments and no retransmission; lowest latency and overhead.
- **Fragmentation**: large samples are split into fragments (`DATA_FRAG`) that fit within the transport MTU; loss of any fragment loses the sample unless reliable mode retransmits it.
- **Serialization**: samples are encoded with CDR (Common Data Representation).

```mermaid
sequenceDiagram
    participant W as DataWriter
    participant R as DataReader
    W->>R: DATA (seq 1)
    W->>R: DATA (seq 2)
    Note over R: seq 2 lost in transit
    W->>R: HEARTBEAT (available 1..3)
    R->>W: ACKNACK (have 1, missing 2)
    W->>R: DATA (seq 2 retransmit)
    W->>R: DATA (seq 3)
```

### Discovery

Discovery lets participants learn about each other and match compatible endpoints. It has two phases:

1. **Participant Discovery Protocol (PDP)**: participants announce their presence and locators (addresses and ports).
2. **Endpoint Discovery Protocol (EDP)**: matched participants exchange information about their readers and writers (topic, type, QoS), and endpoints with compatible topics and QoS become matched.

#### Simple Discovery (default)

- Participants send periodic announcements to a well-known multicast address and ports, and respond via unicast.
- **Strength**: zero configuration.
- **Weaknesses**: multicast is unreliable on many Wi-Fi networks and is often blocked across subnets and VPNs; the number of discovery messages grows roughly with the square of participants, since each participant connects to every other.

If $N$ participants each announce to and maintain state with $N-1$ others, the total pairwise connection state scales as:

$$\frac{N(N-1)}{2} = O(N^2)$$

#### Alternatives for Scaling and Constrained Networks

| Approach | Description | Trade-off |
| --- | --- | --- |
| Static peers / initial peers list | Explicit unicast addresses of peers (`ROS_STATIC_PEERS` in newer distributions, or vendor XML) | Predictable; needs address maintenance |
| Discovery Server (Fast DDS) | Central server(s) that relay discovery information, participants connect as clients (super client for tools) | Less multicast and discovery traffic; server is a dependency (can be replicated) |
| Restricting discovery range | `ROS_AUTOMATIC_DISCOVERY_RANGE` (newer distributions) or `ROS_LOCALHOST_ONLY` (older) | Limits traffic to localhost or subnet |
| Zenoh routers | Router hierarchy with scalable discovery | Extra infrastructure |
| Partitions and namespaces | Reduce matching scope | Does not reduce participant-level discovery |

[Unverified] Environment variable names and their availability have changed across ROS 2 distributions; consult the documentation of the specific release.

**Example**: a Fast DDS Discovery Server setup.

```bash
# On the server host
fastdds discovery --server-id 0 --ip-address 192.168.1.10 --port 11811

# On each robot
export ROS_DISCOVERY_SERVER=192.168.1.10:11811
ros2 run demo_nodes_cpp talker

# For CLI tools to see the whole graph
export ROS_DISCOVERY_SERVER=192.168.1.10:11811
ros2 daemon stop
ros2 node list --no-daemon       # tools may need super client configuration
```

**Output**

```text
/talker
```

Tool visibility with a Discovery Server depends on the client type used by the tool (a "super client" sees all participants). [Unverified] Details differ by Fast DDS and ROS 2 versions.

### Quality of Service

QoS policies are set per endpoint. A writer and reader match only if the reader's requested policies are compatible with the writer's offered policies ("request versus offer" model).

| Policy | Values | Effect | Compatibility rule |
| --- | --- | --- | --- |
| Reliability | `RELIABLE`, `BEST_EFFORT` | Retransmit or not | Reliable reader needs reliable writer |
| Durability | `VOLATILE`, `TRANSIENT_LOCAL` | Late joiners receive stored samples | Transient-local reader needs transient-local writer |
| History | `KEEP_LAST(N)`, `KEEP_ALL` | Samples retained | Local; not negotiated |
| Depth | integer | Queue size for `KEEP_LAST` | Local |
| Deadline | duration | Expected maximum sample interval | Writer deadline must be at most the reader's |
| Lifespan | duration | Sample expiry | Writer-side |
| Liveliness | `AUTOMATIC`, `MANUAL_BY_TOPIC`, lease duration | Detects failed publishers | Writer kind and lease must satisfy reader |
| Resource limits | max samples, instances | Memory bounds | Local |

**Predefined ROS 2 QoS profiles**

| Profile | Settings | Use |
| --- | --- | --- |
| Default | Reliable, volatile, keep last 10 | General topics |
| Sensor data | Best effort, volatile, keep last (small depth) | High-rate sensors |
| Services | Reliable, volatile | Request/reply |
| Parameters | Reliable, volatile, larger depth | Parameter events |
| System default | Middleware default | Rarely appropriate |

**Compatibility matrix (reliability)**

| Writer offers | Reader requests | Match |
| --- | --- | --- |
| Reliable | Reliable | Yes |
| Reliable | Best effort | Yes (delivered as best effort) |
| Best effort | Best effort | Yes |
| Best effort | Reliable | No |

**Diagnosing mismatches**

```bash
ros2 topic info /scan --verbose
```

**Output**

```text
Type: sensor_msgs/msg/LaserScan
Publisher count: 1
Node name: lidar_driver
Endpoint type: PUBLISHER
QoS profile:
  Reliability: BEST_EFFORT
  Durability: VOLATILE
  ...
Subscription count: 1
Node name: slam_node
Endpoint type: SUBSCRIPTION
QoS profile:
  Reliability: RELIABLE
  ...
```

In this output the reliable subscription cannot match the best-effort publisher, and recent distributions also raise a QoS incompatibility event. The remedy is to make the subscriber use the sensor-data profile.

**Example**

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy, qos_profile_sensor_data

# Sensor streams
scan_sub = node.create_subscription(LaserScan, 'scan', cb, qos_profile_sensor_data)

# Map: late joiners receive the latest map
map_qos = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
)
map_pub = node.create_publisher(OccupancyGrid, 'map', map_qos)
```

**QoS events**: endpoints can register callbacks for deadline missed, liveliness changed, incompatible QoS, and message lost, supporting runtime health monitoring.

### Transports and Shared Memory

| Transport | Scope | Characteristics |
| --- | --- | --- |
| UDPv4/UDPv6 | Network | Default, low overhead, supports multicast |
| TCP | Network | Reliable stream, useful through NAT and firewalls; head-of-line blocking on loss |
| Shared memory (Fast DDS, iceoryx with Cyclone) | Same host | Avoids network stack and copies for large payloads |
| Intra-process (`rclcpp`) | Same process | Pointer passing, bypasses the middleware for eligible topics |
| Loaned messages | Same host or process | Publisher borrows middleware-owned memory to build a message, enabling zero-copy for fixed-size types |

**Zero-copy conditions**: [Inference] true zero-copy generally requires plain-data (fixed-size, non-dynamic) message types, a middleware and RMW with loan support, and compatible QoS (for example, `KEEP_LAST` with a bounded depth and volatile durability). Types with strings or unbounded sequences typically require serialization. Verify support per distribution and vendor.

#### Message Size and Fragmentation

Large samples (images, point clouds) are fragmented at the RTPS layer to the transport's maximum message size. For UDP, fragmentation combined with packet loss can stall reliable readers, so common mitigations include increasing socket buffer sizes, tuning the middleware's flow controller, compressing data, and using shared memory locally.

```bash
# Increase Linux UDP receive buffer (illustrative values)
sudo sysctl -w net.core.rmem_max=26214400
sudo sysctl -w net.core.rmem_default=26214400
```

[Inference] Appropriate buffer sizes depend on message sizes and rates; tune and measure on the deployment hardware.

### Nodes, Participants, and Contexts

In `rclcpp` and `rclpy`, a **context** owns shared middleware state, and by default one DDS participant is created per context (per process). Multiple nodes in the same process share that participant, which reduces discovery overhead compared with one participant per node.

- Composable nodes in one container reduce participant count and enable intra-process communication.
- Very large numbers of processes on one network multiply participant discovery traffic.
- Security (SROS 2) is applied per participant, so identities and permissions map to enclaves associated with participants.

### Executors and the Wait Set Model

Middleware readers signal data availability through wait sets (or listeners in some vendors). The executor loop is:

1. Build a wait set of subscriptions, timers, services, clients, and guard conditions.
2. Block until at least one entity is ready.
3. Take the data or event from the middleware and run the callback.

```mermaid
flowchart TD
    A[Executor spin] --> B[Collect entities into wait set]
    B --> C[Wait for ready entity or timeout]
    C --> D{Entity ready?}
    D -- Subscription --> E[rmw_take message]
    D -- Timer --> F[Fire timer callback]
    D -- Service --> G[Take request and handle]
    E --> H[Run callback]
    F --> H
    G --> H
    H --> B
```

Design implications: callback execution order is not globally prioritized in the default executors, a long callback delays every other ready entity in a single-threaded executor, and end-to-end latency includes middleware delivery, wait-set wakeup, and queueing in the executor. Callback groups (mutually exclusive or reentrant) and multi-threaded executors regulate concurrency. [Unverified] Executor scheduling semantics have evolved across distributions, particularly with the events executor.

### Message Serialization and Type Support

1. `rosidl` generates C structures, C++ classes, and Python classes from interface files.
2. Type support code serializes messages to CDR for DDS transport.
3. Introspection type support allows generic tools to inspect messages without compile-time type knowledge (used by `ros2 topic echo`, `rosbag2`, and generic subscriptions).

Serialization cost is proportional to message size and structure complexity. Bounded, fixed-size messages serialize cheaply, while nested dynamic arrays cost more. Serialized (raw) subscriptions let recorders and bridges receive bytes without deserializing.

### Services and Actions over DDS

- A **service** is implemented as a pair of topics with a request identifier (writer GUID and sequence number) used to correlate replies. Clients must wait for the server to be discovered before the first call, otherwise the request may be lost, so use `wait_for_service`.
- An **action** builds on three services and two topics. Goal state machine: accepted, executing, canceling, succeeded, canceled, aborted. Late-joining clients rely on durability of status topics.

```mermaid
stateDiagram-v2
    [*] --> Accepted: send_goal
    Accepted --> Executing: execute
    Executing --> Canceling: cancel_goal
    Executing --> Succeeded: goal done
    Executing --> Aborted: failure
    Canceling --> Canceled: cancel confirmed
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
```

### Security Architecture (SROS 2)

SROS 2 uses DDS-Security specifications to add:

| Feature | Mechanism |
| --- | --- |
| Authentication | X.509 certificates issued by a certificate authority; participants mutually authenticate |
| Access control | Signed permissions and governance documents specifying allowed topics and actions per identity |
| Encryption and integrity | Cryptographic plugins (AES-GCM) for data and submessage protection |
| Enclaves | Named security contexts (per process or node group) with their own keys and permissions |

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /amr/navigation
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
export ROS_SECURITY_ENCLAVE_OVERRIDE=/amr/navigation
```

Security adds handshake time and per-message cryptographic overhead, which [Inference] can noticeably affect high-rate topics on constrained hardware, so measure before deployment. Governance and permission files must be maintained as topics change, and multicast discovery combined with security still exposes participant metadata unless discovery protection is enabled.

### Lifecycle and Graph Introspection

- The **ROS graph** consists of nodes, topics, services, actions, and their endpoints. The `ros2 daemon` caches graph information for CLI tools to speed up queries; a stale daemon is a common source of confusing tool output.
- Graph change events allow nodes to react when peers appear or disappear (`wait_for_service`, `count_publishers`, graph guard conditions).
- Lifecycle nodes add a managed state machine on top of standard nodes, with services and transition-event topics under the node namespace.

```bash
ros2 daemon stop && ros2 daemon start
ros2 node info /slam_node
ros2 topic list -t
ros2 service list -t
```

### Multi-Robot Deployment Considerations

| Concern | Practice |
| --- | --- |
| Robot isolation | Unique `ROS_DOMAIN_ID` per robot, or unique namespaces on a shared domain, or both |
| Discovery traffic | Discovery Server, static peers, or restricted discovery range instead of network-wide multicast |
| Wi-Fi | Avoid multicast-dependent discovery; prefer unicast and reliable QoS only where needed |
| Bridging robot to cloud | Zenoh, `rosbridge`, or a gateway; avoid exposing raw DDS over the wide-area network |
| Topic exposure | Expose only necessary topics off-robot, keep high-rate sensors local |
| Fleet interfaces | Adapters to standards such as VDA 5050 or Open-RMF, keeping robot-internal DDS separate from fleet networks |
| Time synchronization | NTP or PTP so timestamps compare across machines |

Namespacing example:

```bash
ros2 run nav2_bringup navigation_launch.py --ros-args -r __ns:=/amr7 -r /tf:=tf -r /tf_static:=tf_static
```

Remapping `tf` to a namespaced topic is a common approach when several robots share a domain, so each robot maintains its own transform tree.

### Real-Time Design

The stack can support real-time-capable systems if the full path is engineered for determinism.

- Use a **PREEMPT_RT** kernel or RTOS, fixed-priority scheduling (`SCHED_FIFO`), CPU isolation and memory locking (`mlockall`).
- Pre-allocate memory, avoid dynamic allocation in the critical path, and use real-time-safe allocators where supported (TLSF allocator with `rclcpp`).
- Use loaned messages or fixed-size types to avoid heap allocation during publishing.
- Separate real-time control threads (for example, `ros2_control`'s controller manager loop) from non-real-time DDS discovery and network threads.
- Configure middleware threads' priorities where the vendor allows it.
- Measure with `ros2_tracing` (LTTng-based) and kernel tools such as `cyclictest`.

Latency budget of a publish-subscribe hop:

$$L_{total} = L_{serialize} + L_{middleware} + L_{transport} + L_{wakeup} + L_{deserialize} + L_{queue}$$

Each term varies by implementation and load. [Inference] On a single host with shared memory or intra-process communication, the transport term can be very small, whereas over Wi-Fi it typically dominates and shows jitter.

### Performance Tuning Checklist

| Symptom | Likely cause | Action |
| --- | --- | --- |
| High CPU with images | Serialization and copies | Composition with intra-process comms, loaned messages, shared memory, compression |
| Latency grows over time | Deep queues, slow consumer | Reduce depth, best-effort QoS, faster callback |
| Packet loss on large messages | UDP fragment loss, small socket buffers | Raise buffers, use shared memory locally, reduce size |
| Slow startup or missing endpoints | Multicast discovery issues | Discovery Server, static peers, check firewall and IGMP snooping |
| Discovery storm with many nodes | O(N²) participant matching | Fewer participants (composition), discovery server, restricted range |
| Sporadic disconnects on Wi-Fi | Roaming gaps, lease timeouts | Tune liveliness and participant lease durations, use robust link |
| Subscriber receives nothing | QoS mismatch | `ros2 topic info -v`, align QoS |
| Service call hangs | Server not yet discovered or executor blocked | `wait_for_service`, async client, callback groups |

### Vendor Configuration Example

Fast DDS reads XML profiles for transports, discovery, and QoS defaults.

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <participant profile_name="amr_participant" is_default_profile="true">
    <rtps>
      <builtin>
        <discovery_config>
          <discoveryProtocol>SIMPLE</discoveryProtocol>
          <leaseDuration><sec>20</sec></leaseDuration>
        </discovery_config>
        <initialPeersList>
          <locator><udpv4><address>192.168.1.20</address></udpv4></locator>
        </initialPeersList>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

```bash
export FASTRTPS_DEFAULT_PROFILES_FILE=/opt/amr/fastdds_profile.xml
```

Cyclone DDS uses `CYCLONEDDS_URI` with an XML or inline configuration:

```bash
export CYCLONEDDS_URI='<CycloneDDS><Domain><General><Interfaces><NetworkInterface name="wlan0"/></Interfaces></General></Domain></CycloneDDS>'
```

[Unverified] XML schemas, element names, and environment variables differ across vendor versions, so validate against the vendor documentation for the installed release.

### Example: Measuring Publish-Subscribe Latency

**Example**

```python
import time
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64

class Ping(Node):
    def __init__(self):
        super().__init__('ping')
        self.pub = self.create_publisher(Float64, 'ping', 10)
        self.create_timer(0.1, self.send)

    def send(self):
        m = Float64()
        m.data = time.time()
        self.pub.publish(m)

class Pong(Node):
    def __init__(self):
        super().__init__('pong')
        self.lat = []
        self.create_subscription(Float64, 'ping', self.recv, 10)

    def recv(self, msg):
        d = (time.time() - msg.data) * 1000.0
        self.lat.append(d)
        if len(self.lat) == 100:
            s = sorted(self.lat)
            self.get_logger().info(
                f'median={s[50]:.3f} ms  p95={s[94]:.3f} ms  max={s[-1]:.3f} ms')
            self.lat.clear()

def main():
    rclpy.init()
    ping, pong = Ping(), Pong()
    ex = rclpy.executors.SingleThreadedExecutor()
    ex.add_node(ping); ex.add_node(pong)
    try:
        ex.spin()
    finally:
        rclpy.shutdown()

if __name__ == '__main__':
    main()
```

**Output**

```text
[INFO] [pong]: median=0.412 ms  p95=0.870 ms  max=2.310 ms
```

The values are illustrative. Same-process measurement excludes network effects, and Python adds interpreter overhead, so use C++ nodes and separate hosts for realistic figures. For cross-machine measurements, clocks must be synchronized (PTP or well-tuned NTP), or use round-trip timing on a single clock.

### Alternatives and Emerging Middleware

- **`rmw_zenoh`**: Zenoh-based RMW that replaces multicast peer discovery with routers and a scalable discovery approach, aimed at constrained networks and larger deployments. [Unverified] Maturity, tier-one support, and configuration syntax vary by distribution; review the current repository and ROS 2 documentation.
- **micro-ROS**: brings ROS 2 to microcontrollers through XRCE-DDS, where a micro-ROS agent bridges to a full DDS network.
- **Gateways and bridges**: `rosbridge_suite` (WebSocket and JSON for web clients), `ros1_bridge` (migration), and MQTT or gRPC gateways for cloud and fleet interfaces.
- **Type adaptation and native types**: recent `rclcpp` versions allow publishing user-defined types with conversion hooks to avoid extra copies. [Unverified] Availability depends on the distribution.

### Illustration: DDS Domain, Participants, and Endpoint Matching

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<text x="360" y="20" text-anchor="middle" font-weight="bold">DDS Domain and Endpoint Matching (svg_diagram)</text>
<rect x="10" y="35" width="700" height="250" rx="10" fill="#f8fafc" stroke="#64748b" stroke-dasharray="6" />
<text x="30" y="55">Domain ID 42</text>
<rect x="40" y="80" width="200" height="120" fill="#dbeafe" stroke="#1e40af" />
<text x="140" y="100" text-anchor="middle" font-weight="bold">Participant A (process)</text>
<text x="140" y="125" text-anchor="middle">Node: lidar_driver</text>
<rect x="70" y="145" width="140" height="35" fill="#fff" stroke="#1e40af" />
<text x="140" y="167" text-anchor="middle">DataWriter rt/scan</text>
<rect x="440" y="80" width="230" height="120" fill="#dcfce7" stroke="#166534" />
<text x="555" y="100" text-anchor="middle" font-weight="bold">Participant B (process)</text>
<text x="555" y="125" text-anchor="middle">Nodes: slam_node, planner</text>
<rect x="470" y="145" width="170" height="35" fill="#fff" stroke="#166534" />
<text x="555" y="167" text-anchor="middle">DataReader rt/scan</text>
<line x1="210" y1="162" x2="470" y2="162" stroke="#333" marker-end="url(#dd)" />
<text x="340" y="155" text-anchor="middle">RTPS DATA / HEARTBEAT</text>
<line x1="140" y1="80" x2="555" y2="80" stroke="#854d0e" stroke-dasharray="4" />
<text x="345" y="72" text-anchor="middle" fill="#854d0e">PDP + EDP discovery (multicast or unicast)</text>
<rect x="250" y="215" width="220" height="50" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="236" text-anchor="middle">QoS check: offered vs requested</text>
<text x="360" y="254" text-anchor="middle">match if compatible</text>
<text x="360" y="315" text-anchor="middle">Endpoints in other domains never match, regardless of topic name</text>
</svg>

### Testing and Diagnostics

| Task | Tool or method |
| --- | --- |
| Inspect graph and QoS | `ros2 node info`, `ros2 topic info -v`, `rqt_graph` |
| Measure rate, bandwidth, delay | `ros2 topic hz`, `bw`, `delay` |
| Check environment and network | `ros2 doctor --report` |
| Tracing of middleware calls and callbacks | `ros2_tracing` with LTTng and Trace Compass |
| Packet inspection | Wireshark with the RTPS dissector |
| Vendor tools | Fast DDS Monitor, Connext Admin Console, Cyclone DDS tools |
| Network impairment tests | `tc netem` for latency, jitter, loss; test roaming and partitions |
| Fault injection | Kill discovery servers, drop links, restart nodes, check reconnection and QoS events |

### Design Guidelines

1. **Standardize one RMW implementation** across the fleet and pin versions, since QoS defaults and behavior differ by vendor.
2. **Set QoS explicitly per data class**: best-effort for high-rate sensors, reliable with transient-local for maps and configuration, reliable with small depth for commands.
3. **Control discovery**: avoid relying on Wi-Fi multicast, and use discovery servers, static peers, or routers as fleet size grows.
4. **Reduce participant count** with composable nodes and shared containers.
5. **Keep high-bandwidth data local** with shared memory or intra-process communication, and bridge only necessary, decimated topics off-robot.
6. **Isolate robots** by domain ID and namespace, and remap global topics such as `tf` when sharing a domain.
7. **Enable security** with per-enclave permissions in networks that are not physically isolated, and budget for its overhead.
8. **Monitor QoS events and graph changes** to detect incompatibility, deadline misses, and lost peers early.
9. **Keep safety functions off the middleware path**: certified stopping and protective functions should run on dedicated safety hardware, independent of DDS delivery guarantees, which are not certified real-time guarantees by themselves.
10. **Validate under network impairment** with realistic latency, loss, and roaming before deployment.

### Conclusion

ROS 2 separates application code from communication through the client-library, `rcl`, and `rmw` layers, delegating discovery, serialization transport, reliability, and QoS enforcement to a DDS (or alternative) middleware. DDS contributes a data-centric model with domains, participants, topics, and negotiated QoS policies, carried by the RTPS protocol with heartbeat and acknowledgment-based reliability. Practical performance and robustness in AMR fleets depend on choosing and pinning an RMW, matching QoS across endpoints, controlling discovery with unicast or server-based methods, minimizing participants through composition, using shared memory or intra-process paths for large data, securing the graph with SROS 2 where appropriate, and validating latency and fault behavior under realistic network conditions. Behavior and configuration details vary by ROS 2 distribution, middleware vendor, and version, so consult the official documentation for the release in use.

### Related Topics

- RTPS protocol internals: heartbeats, ACKNACK tuning, and flow control
- Fast DDS Discovery Server topologies and redundancy
- Cyclone DDS configuration and iceoryx shared memory
- `rmw_zenoh` architecture and Zenoh router deployment
- Zero-copy transport with loaned messages and type adaptation
- ROS 2 executors, the events executor, and callback group design
- SROS 2 governance, permissions, and keystore management
- Real-time Linux, `ros2_tracing`, and end-to-end latency analysis
- micro-ROS and XRCE-DDS agent architecture
- Multi-robot ROS 2 networking, VPNs, and cloud bridging
- Fleet-level standards and adapters (VDA 5050, Open-RMF)