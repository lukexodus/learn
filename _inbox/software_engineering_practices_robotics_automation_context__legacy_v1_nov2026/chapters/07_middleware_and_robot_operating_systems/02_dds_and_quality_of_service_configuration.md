## DDS and Quality of Service Configuration


### Overview and Scope

The **Data Distribution Service (DDS)** is an Object Management Group (OMG) standard for data-centric publish/subscribe communication. It is the default middleware layer beneath ROS 2 (through the `rmw` abstraction), and it is also used directly in defense, aerospace, automotive, medical, and industrial systems. DDS provides:

- **Decentralized discovery.** Participants find each other without a central broker (though centralized discovery options exist).
- **Typed, data-centric messaging.** Data is exchanged as strongly typed topics rather than opaque byte streams.
- **A rich set of Quality of Service (QoS) policies.** Reliability, durability, timing, resource limits, and ownership are declared per endpoint and negotiated at match time.
- **Pluggable transports.** UDP (unicast and multicast), TCP, shared memory, and in some implementations serial or custom transports.
- **Interoperability on the wire** through the DDSI-RTPS protocol (Real-Time Publish-Subscribe).
- **Security** through the DDS Security specification (authentication, access control, cryptography).

**QoS configuration** is the practice of selecting, tuning, and validating these policies so that data flows with the reliability, latency, throughput, and resource behavior the application needs, and so that publishers and subscribers actually connect.

**Key Points**

- QoS is declared on **each endpoint** (publisher/DataWriter, subscriber/DataReader, and sometimes topic or participant), and compatibility is evaluated **per writer-reader pair** at discovery. Incompatible pairs silently fail to communicate, other than a QoS-incompatibility event.
- Many policies follow a **request/offer (RxO)** model: the writer *offers* a level of service and the reader *requests* one. They match only if the offer is at least as strong as the request.
- Wrong QoS is one of the most common causes of "my subscriber receives nothing" in ROS 2.
- Defaults are chosen for general use. Robotics workloads (sensor streams, latched maps, command topics, large images) each usually need deliberately chosen profiles.
- Behavior depends on the DDS vendor, version, transport, network, and configuration, so validate on the target system.

### Terminology

| Term | Meaning |
| --- | --- |
| DDS | Data Distribution Service: OMG data-centric pub/sub standard |
| DDSI-RTPS | Wire protocol used by DDS implementations to interoperate |
| Domain | An isolated communication space identified by a domain ID |
| DomainParticipant | An application's entry point into a DDS domain |
| Topic | A named, typed data channel |
| DataWriter / DataReader | Endpoints that publish and subscribe topic samples |
| Publisher / Subscriber | Groupings of writers / readers that share some QoS |
| Sample | One instance of data written to a topic |
| Instance | A unique key value within a keyed topic |
| QoS policy | A named parameter set governing endpoint behavior |
| RxO | Requested/Offered compatibility model between reader and writer |
| SPDP / SEDP | Simple Participant / Endpoint Discovery Protocols in RTPS |
| Discovery server | Centralized discovery alternative to multicast peer-to-peer discovery |
| History | The set of samples kept in an endpoint's cache |
| Lifespan | How long a sample remains valid |
| Liveliness | A mechanism to detect whether a writer is still alive |
| Deadline | Maximum expected interval between samples |
| RMW | ROS Middleware Interface, the layer that binds ROS 2 to a DDS (or other) implementation |
| ROS_DOMAIN_ID | Environment variable selecting the DDS domain in ROS 2 |

### DDS Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="sans-serif" font-size="13">
<title>DDS Architecture and Entity Model (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">DDS Architecture and Entity Model (svg_diagram)</text>
<rect x="20" y="44" width="740" height="60" fill="#eef4ff" stroke="#3b6fd4" rx="8" />
<text x="390" y="70" text-anchor="middle" font-weight="bold">Application Layer (ROS 2 nodes, or native DDS applications)</text>
<text x="390" y="90" text-anchor="middle" font-size="12">Typed data: sensor_msgs/Image, geometry_msgs/Twist, custom IDL types</text>
<rect x="20" y="118" width="740" height="150" fill="#eefaf0" stroke="#2e9a4d" rx="8" />
<text x="34" y="138" font-weight="bold">DDS Domain (Domain ID N)</text>
<rect x="40" y="150" width="330" height="106" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="205" y="170" text-anchor="middle" font-weight="bold">DomainParticipant A</text>
<rect x="55" y="182" width="140" height="62" fill="#eef4ff" stroke="#3b6fd4" rx="3" />
<text x="125" y="204" text-anchor="middle" font-size="12">Publisher</text>
<text x="125" y="224" text-anchor="middle" font-size="12">DataWriter (QoS)</text>
<rect x="210" y="182" width="145" height="62" fill="#eef4ff" stroke="#3b6fd4" rx="3" />
<text x="282" y="204" text-anchor="middle" font-size="12">Subscriber</text>
<text x="282" y="224" text-anchor="middle" font-size="12">DataReader (QoS)</text>
<rect x="410" y="150" width="330" height="106" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="575" y="170" text-anchor="middle" font-weight="bold">DomainParticipant B</text>
<rect x="425" y="182" width="140" height="62" fill="#eef4ff" stroke="#3b6fd4" rx="3" />
<text x="495" y="204" text-anchor="middle" font-size="12">Subscriber</text>
<text x="495" y="224" text-anchor="middle" font-size="12">DataReader (QoS)</text>
<rect x="580" y="182" width="145" height="62" fill="#eef4ff" stroke="#3b6fd4" rx="3" />
<text x="652" y="204" text-anchor="middle" font-size="12">Publisher</text>
<text x="652" y="224" text-anchor="middle" font-size="12">DataWriter (QoS)</text>
<rect x="20" y="282" width="740" height="60" fill="#fff6ea" stroke="#d98a1f" rx="8" />
<text x="390" y="308" text-anchor="middle" font-weight="bold">DDSI-RTPS Protocol</text>
<text x="390" y="328" text-anchor="middle" font-size="12">Discovery (SPDP/SEDP), reliability (heartbeats, ACK/NACK), fragmentation, data submessages</text>
<rect x="20" y="356" width="740" height="60" fill="#f8eefa" stroke="#9a3dbd" rx="8" />
<text x="390" y="382" text-anchor="middle" font-weight="bold">Transports</text>
<text x="390" y="402" text-anchor="middle" font-size="12">UDP unicast/multicast, TCP, shared memory, (vendor-specific options)</text>
<text x="390" y="446" text-anchor="middle" font-size="12">Writers and readers on the same topic match only if types and QoS are compatible</text>
</svg>

**Entities**

1. **Domain.** Participants only communicate within the same domain ID. ROS 2 uses `ROS_DOMAIN_ID` to select it, and the domain ID also maps to UDP port numbers, so very high IDs and many co-located domains can collide with ephemeral port ranges (consult the ROS 2 documentation for the safe range on your platform).
2. **DomainParticipant.** Owns discovery state, transports, and threads. In ROS 2, the mapping between nodes and participants depends on the ROS 2 distribution and RMW (older distributions used one participant per node, newer ones share a participant per context).
3. **Topic.** Name plus type. Two endpoints must agree on both.
4. **Publisher/DataWriter and Subscriber/DataReader.** Writers produce samples and readers consume them. Each carries its own QoS.

### Discovery and Matching

Discovery has two stages under RTPS:

- **Participant discovery (SPDP).** Participants announce themselves, by default over multicast, to a well-known port derived from the domain ID.
- **Endpoint discovery (SEDP).** Once participants know each other, they exchange their writers and readers along with each endpoint's topic name, type name, and QoS.

For each writer-reader pair with the same topic name and type, the implementation checks QoS compatibility. A compatible pair becomes **matched** and data flows. An incompatible pair raises an **offered/requested incompatible QoS** status on both sides, and no data flows.

```mermaid
sequenceDiagram
    participant W as DataWriter (Participant A)
    participant R as DataReader (Participant B)
    W->>R: SPDP participant announcement (multicast or peer list)
    R->>W: SPDP participant announcement
    W->>R: SEDP writer info (topic, type, QoS offered)
    R->>W: SEDP reader info (topic, type, QoS requested)
    alt QoS compatible
        W-->>R: Matched (status: publication/subscription matched)
        loop Data flow
            W->>R: DATA submessage
            R-->>W: ACKNACK (if RELIABLE)
        end
    else QoS incompatible
        W--xR: Not matched (status: offered/requested incompatible QoS)
    end
    Note over W,R: Same domain ID, topic name, and type are prerequisites
```

**Discovery deployment options**

| Mode | Description | Trade-offs |
| --- | --- | --- |
| Multicast peer-to-peer (default) | Every participant multicasts announcements | Zero configuration, but discovery traffic grows with participant count, and multicast is often unreliable or blocked on Wi-Fi and across routers |
| Unicast initial peers | Participants are given a list of peer addresses | Works without multicast, and requires configuration |
| Discovery server (for example Fast DDS Discovery Server) | Clients register with one or more servers | Much less discovery traffic, but the server is an availability concern unless redundant |
| Localhost only | Restrict to the local machine (in ROS 2, `ROS_LOCALHOST_ONLY` or `ROS_AUTOMATIC_DISCOVERY_RANGE`, depending on the distribution) | Isolates development machines from each other |

### QoS Policies Reference

Each policy is listed with its purpose, key parameters, and RxO behavior. Names follow the DDS specification, and vendors expose them through XML, API calls, or, in ROS 2, through `rclcpp::QoS` / `rclpy` `QoSProfile`.

| Policy | Purpose | Key Parameters | RxO |
| --- | --- | --- | --- |
| RELIABILITY | Delivery guarantee | `BEST_EFFORT`, `RELIABLE` (with `max_blocking_time` in DDS) | Yes |
| DURABILITY | Whether late joiners receive old samples | `VOLATILE`, `TRANSIENT_LOCAL`, `TRANSIENT`, `PERSISTENT` | Yes |
| HISTORY | How many samples the cache retains | `KEEP_LAST(depth)`, `KEEP_ALL` | No |
| RESOURCE_LIMITS | Bounds on memory | `max_samples`, `max_instances`, `max_samples_per_instance` | No |
| DEADLINE | Expected maximum period between samples | duration | Yes |
| LIFESPAN | Validity duration of a sample | duration | No |
| LIVELINESS | Detects writer liveness | `AUTOMATIC`, `MANUAL_BY_PARTICIPANT`, `MANUAL_BY_TOPIC`, `lease_duration` | Yes |
| OWNERSHIP | Single versus shared writers per instance | `SHARED`, `EXCLUSIVE` (with `OWNERSHIP_STRENGTH`) | Yes |
| DESTINATION_ORDER | Ordering of samples | `BY_RECEPTION_TIMESTAMP`, `BY_SOURCE_TIMESTAMP` | Yes |
| PRESENTATION | Coherence and ordering across writers | access scope, coherent, ordered | Yes |
| PARTITION | Logical grouping of endpoints | list of strings | Matching by string overlap |
| TIME_BASED_FILTER | Reader-side rate limiting | `minimum_separation` | No |
| LATENCY_BUDGET | Hint for acceptable delivery delay | duration | Yes (hint) |
| TRANSPORT_PRIORITY | Hint for transport priority | integer | No |
| WRITER_DATA_LIFECYCLE | Auto-dispose behavior | `autodispose_unregistered_instances` | No |
| READER_DATA_LIFECYCLE | Purge delay for no-writers / disposed instances | durations | No |
| USER_DATA / TOPIC_DATA / GROUP_DATA | Opaque application metadata | bytes | No |
| ENTITY_FACTORY | Auto-enable behavior of created entities | boolean | No |

In ROS 2, the commonly exposed subset is **history, depth, reliability, durability, deadline, lifespan, liveliness, and liveliness lease duration**. Some QoS policies (partition, ownership, and others) are available only through vendor-specific configuration files.

### Core Policies in Depth

#### RELIABILITY

- **`BEST_EFFORT`.** Samples are sent once with no acknowledgment or retransmission. Lower latency and overhead, and samples may be lost. Suited to high-rate sensor streams where a newer sample supersedes an older one.
- **`RELIABLE`.** The writer tracks reader acknowledgments and retransmits lost samples (RTPS heartbeats and ACK/NACK). Samples are delivered in order per writer, subject to the history and resource limits. Suited to commands, events, parameters, and configuration.

**Compatibility (offered → requested)**

| Writer offers \ Reader requests | BEST_EFFORT | RELIABLE |
| --- | --- | --- |
| BEST_EFFORT | Compatible | **Incompatible** |
| RELIABLE | Compatible | Compatible |

A reliable reader requires a reliable writer. A reliable writer can serve either kind of reader.

**Trade-off note.** Reliable delivery over lossy links (Wi-Fi) with large samples can stall or delay newer data while retransmissions occur. Under sustained loss, reliable streaming of high-rate data can build latency, which is why camera and LiDAR topics often use best-effort.

#### DURABILITY

- **`VOLATILE`.** Samples are delivered only to readers that exist at write time.
- **`TRANSIENT_LOCAL`.** The writer keeps recent samples (bounded by history) and delivers them to late-joining readers. This is the DDS mechanism behind "latched" topics in ROS 2 (for example maps, static transforms, and configuration).
- **`TRANSIENT` / `PERSISTENT`.** Data outlives the writer through a durability service or storage. Support varies, and ROS 2 RMW layers generally expose only `VOLATILE` and `TRANSIENT_LOCAL`.

**Compatibility (offered → requested)**

| Writer offers \ Reader requests | VOLATILE | TRANSIENT_LOCAL |
| --- | --- | --- |
| VOLATILE | Compatible | **Incompatible** |
| TRANSIENT_LOCAL | Compatible | Compatible |

The ordering of strength is `VOLATILE < TRANSIENT_LOCAL < TRANSIENT < PERSISTENT`. The writer's offer must be at least as strong as the reader's request.

`TRANSIENT_LOCAL` delivers old samples only as far as the writer's **history depth** allows, so a depth of 1 retains just the latest sample. It combines with `RELIABLE` for guaranteed late-joiner delivery (behavior with `BEST_EFFORT` varies).

#### HISTORY and RESOURCE_LIMITS

- **`KEEP_LAST(depth)`.** Retain at most `depth` samples per instance, discarding the oldest. Typical choice for streaming data.
- **`KEEP_ALL`.** Retain every sample until delivered, bounded by `RESOURCE_LIMITS`. With reliable delivery, a full cache can **block the writer** (up to `max_blocking_time`) or reject writes, providing backpressure.

Depth acts as a buffer against bursts and slow readers. For reliable communication, the writer's history also determines how much can be retransmitted. Memory use scales roughly as

$$M \approx \text{depth} \times \text{sample size} \times N_{\text{endpoints}}$$

so large messages with large depth across many endpoints can consume significant memory. Implementations may preallocate to avoid allocation in the critical path, which raises baseline memory.

History is **not** part of RxO matching, but depth mismatches change effective behavior (for example a reader with depth 1 keeps only the latest sample, whatever the writer retains).

#### DEADLINE

The writer promises to publish each instance at least once per deadline period. The reader expects to receive at least one sample per period. When violated, a **deadline missed** status fires, which the application can use for fault detection.

- Compatibility: the writer's offered deadline must be **less than or equal to** the reader's requested deadline.
- The deadline is a monitoring mechanism. It does not force publishing or retransmission.

#### LIFESPAN

A sample expires after the lifespan duration measured from its source timestamp, and expired samples are removed from caches and not delivered. It prevents stale commands from executing after a delay, for example after a network stall. Effectiveness depends on clock synchronization between machines, because expiry uses timestamps.

#### LIVELINESS

Lets readers detect a failed writer.

| Kind | Meaning |
| --- | --- |
| `AUTOMATIC` | The middleware asserts liveliness on the writer's behalf while the participant is alive |
| `MANUAL_BY_PARTICIPANT` | The application must assert liveliness (or write) on some entity in the participant |
| `MANUAL_BY_TOPIC` | The application must assert liveliness or write on that specific writer |

`lease_duration` is the maximum silence before the writer is considered not alive. Compatibility requires the writer's kind to be at least as strong as the reader's request (`AUTOMATIC < MANUAL_BY_PARTICIPANT < MANUAL_BY_TOPIC`) and the writer's lease duration to be **less than or equal to** the reader's.

`AUTOMATIC` liveliness detects a crashed process or lost network but not a hung application thread, while manual kinds detect a stuck application, at the cost of explicit assertion code.

#### OWNERSHIP

- **`SHARED`.** Multiple writers may update the same instance, and readers see all samples.
- **`EXCLUSIVE`.** Only the writer with the highest `OWNERSHIP_STRENGTH` (that is alive and meeting its deadline) is delivered to readers, and lower-strength writers take over on failure. This enables **hot-standby redundancy**, for example a primary and backup localization node publishing the same topic.

Ownership requires matching kinds on both sides, and it relies on liveliness and deadline to detect failure of the owner. ROS 2 does not expose this policy through its standard QoS API.

#### PARTITION

A partition is a set of name strings that logically groups endpoints. Writers and readers on the same topic communicate only if their partition sets overlap (wildcards are supported). It provides namespace-like isolation without separate topics or domains.

### QoS Compatibility Rules

| Policy | Rule (offered by writer, requested by reader) |
| --- | --- |
| RELIABILITY | offered ≥ requested (`RELIABLE` ≥ `BEST_EFFORT`) |
| DURABILITY | offered ≥ requested (`TRANSIENT_LOCAL` ≥ `VOLATILE`) |
| DEADLINE | offered period ≤ requested period |
| LIVELINESS | offered kind ≥ requested kind, and offered lease ≤ requested lease |
| OWNERSHIP | kinds must be equal |
| DESTINATION_ORDER | offered kind ≥ requested kind |
| PRESENTATION | offered scope ≥ requested scope, and requested coherent/ordered flags are offered |
| LATENCY_BUDGET | offered ≤ requested |
| PARTITION | at least one matching name (not an RxO rule, but affects matching) |

Non-RxO policies (history, resource limits, lifespan, and others) never prevent matching, but they influence runtime behavior.

**Example: Compatibility Checker**

```python
from dataclasses import dataclass

RELIABILITY_RANK = {"BEST_EFFORT": 0, "RELIABLE": 1}
DURABILITY_RANK = {"VOLATILE": 0, "TRANSIENT_LOCAL": 1, "TRANSIENT": 2, "PERSISTENT": 3}
LIVELINESS_RANK = {"AUTOMATIC": 0, "MANUAL_BY_PARTICIPANT": 1, "MANUAL_BY_TOPIC": 2}

@dataclass
class Qos:
    reliability: str = "RELIABLE"
    durability: str = "VOLATILE"
    deadline_s: float = float("inf")
    liveliness: str = "AUTOMATIC"
    lease_s: float = float("inf")

def incompatibilities(offered: Qos, requested: Qos) -> list[str]:
    """Return the list of policies that prevent a writer/reader match."""
    problems = []
    if RELIABILITY_RANK[offered.reliability] < RELIABILITY_RANK[requested.reliability]:
        problems.append("RELIABILITY")
    if DURABILITY_RANK[offered.durability] < DURABILITY_RANK[requested.durability]:
        problems.append("DURABILITY")
    if offered.deadline_s > requested.deadline_s:
        problems.append("DEADLINE")
    if (LIVELINESS_RANK[offered.liveliness] < LIVELINESS_RANK[requested.liveliness]
            or offered.lease_s > requested.lease_s):
        problems.append("LIVELINESS")
    return problems

writer = Qos(reliability="BEST_EFFORT", durability="VOLATILE")
reader = Qos(reliability="RELIABLE", durability="TRANSIENT_LOCAL")
print(incompatibilities(writer, reader))
```

**Output**



```
['RELIABILITY', 'DURABILITY']
```

### DDS QoS in ROS 2

ROS 2 wraps DDS QoS in `rmw_qos_profile_t` and language-level `QoS` / `QoSProfile` objects. Exposed policies are: **history** (`KEEP_LAST` / `KEEP_ALL`), **depth**, **reliability**, **durability** (volatile and transient local), **deadline**, **lifespan**, **liveliness** (kind and lease duration), and **avoid ROS namespace conventions**.

**Predefined profiles (names from rclcpp/rclpy; exact values are defined in the ROS 2 source and can change between releases)**

| Profile | Reliability | Durability | History / Depth | Intended Use |
| --- | --- | --- | --- | --- |
| Default (`rmw_qos_profile_default`) | Reliable | Volatile | Keep last, depth 10 | General topics |
| Sensor data (`rmw_qos_profile_sensor_data`) | Best effort | Volatile | Keep last, small depth (5) | High-rate sensor streams |
| Services (`rmw_qos_profile_services_default`) | Reliable | Volatile | Keep last, depth 10 | Service requests and responses |
| Parameters (`rmw_qos_profile_parameters`) | Reliable | Volatile | Keep last, large depth | Parameter services and events |
| System default | Underlying DDS defaults | Underlying DDS defaults | Underlying DDS defaults | Defer to vendor settings |

Common named helpers include `SensorDataQoS`, `SystemDefaultsQoS`, `ParametersQoS`, and `ServicesQoS`. Confirm the exact values against the documentation for your ROS 2 distribution.

**Typical robotics topic choices**

| Topic type | Reliability | Durability | History | Reason |
| --- | --- | --- | --- | --- |
| LiDAR, camera, IMU | Best effort | Volatile | Keep last, 1 to 10 | Freshness matters more than completeness |
| Velocity commands (`cmd_vel`) | Reliable, or best effort with a short lifespan | Volatile | Keep last, 1 to 10 | A missed command may matter, but stale commands are dangerous |
| Odometry, TF | Reliable, or best effort at high rate | Volatile | Keep last, moderate depth | Depends on rate and consumers |
| Static TF (`/tf_static`) | Reliable | Transient local | Keep last | Late joiners must receive it |
| Map (`/map`) | Reliable | Transient local | Keep last, 1 | Latched-map behavior |
| Goals, mission events | Reliable | Volatile or transient local | Keep last or keep all | Must not be lost |
| Diagnostics, logs | Reliable or best effort | Volatile | Keep last, larger depth | Bursty, non-critical |
| Emergency stop or watchdog signals | Reliable | Volatile | Keep last, 1 | With deadline and liveliness monitoring |

**Example: Publishers and Subscribers with Explicit QoS (rclpy)**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import (
    QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy,
    LivelinessPolicy,
)
from rclpy.duration import Duration
from sensor_msgs.msg import LaserScan
from nav_msgs.msg import OccupancyGrid
from geometry_msgs.msg import Twist

class QosDemo(Node):
    def __init__(self):
        super().__init__("qos_demo")

        # High-rate sensor stream: freshness over completeness
        scan_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=5,
            reliability=ReliabilityPolicy.BEST_EFFORT,
            durability=DurabilityPolicy.VOLATILE,
        )
        self.create_subscription(LaserScan, "scan", self.on_scan, scan_qos)

        # Latched map: late joiners must receive the last map
        map_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
        )
        self.map_pub = self.create_publisher(OccupancyGrid, "map", map_qos)

        # Command stream with staleness protection and monitoring
        cmd_qos = QoSProfile(
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.VOLATILE,
            deadline=Duration(seconds=0, nanoseconds=200_000_000),   # expect >= 5 Hz
            lifespan=Duration(seconds=0, nanoseconds=500_000_000),   # drop stale commands
            liveliness=LivelinessPolicy.AUTOMATIC,
            liveliness_lease_duration=Duration(seconds=1),
        )
        self.cmd_pub = self.create_publisher(Twist, "cmd_vel", cmd_qos)

    def on_scan(self, msg: LaserScan):
        pass

def main():
    rclpy.init()
    rclpy.spin(QosDemo())

if __name__ == "__main__":
    main()
```

**Example: Detecting QoS Incompatibility and Deadline Events (rclpy)**

```python
from rclpy.qos_event import SubscriptionEventCallbacks  # rclpy.event_handler in newer distributions

def on_incompatible(event):
    # event.total_count, event.last_policy_kind identify the offending policy
    node.get_logger().warn(
        f"Incompatible QoS: policy kind {event.last_policy_kind}, "
        f"total {event.total_count}"
    )

def on_deadline_missed(event):
    node.get_logger().error(f"Deadline missed, total {event.total_count}")

callbacks = SubscriptionEventCallbacks(
    incompatible_qos=on_incompatible,
    deadline=on_deadline_missed,
)
node.create_subscription(Twist, "cmd_vel", handler, cmd_qos, event_callbacks=callbacks)
```

Module paths and class names for event callbacks changed across ROS 2 distributions (`rclpy.qos_event` in older ones, `rclpy.event_handler` in newer), so check the version in use.

**Example: Inspecting and Overriding QoS from the Command Line**

```bash
# See the QoS of every publisher and subscriber on a topic
ros2 topic info /scan --verbose

# Echo with a QoS profile that matches the publisher
ros2 topic echo /scan --qos-reliability best_effort --qos-durability volatile

# Latched-topic check
ros2 topic echo /map --qos-durability transient_local --qos-reliability reliable
```

**Example: QoS Overrides via Parameters**

A node can allow QoS to be overridden at launch time by declaring which topics accept overrides:

```python
from rclpy.qos_overriding_options import QoSOverridingOptions

self.create_subscription(
    LaserScan, "scan", self.on_scan, scan_qos,
    qos_overriding_options=QoSOverridingOptions.with_default_policies(),
)
```

```yaml
# params.yaml
qos_demo:
  ros__parameters:
    qos_overrides:
      /scan:
        subscription:
          reliability: reliable
          depth: 20
```

Note that overrides can only change the QoS at creation time, and the resulting profile must still be compatible with the other endpoints.

**Example: C++ (rclcpp)**

```cpp
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/laser_scan.hpp>
#include <nav_msgs/msg/occupancy_grid.hpp>

class QosDemo : public rclcpp::Node {
public:
  QosDemo() : Node("qos_demo") {
    // Preset for sensor streams (best effort, volatile, small depth)
    scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
        "scan", rclcpp::SensorDataQoS(),
        [this](sensor_msgs::msg::LaserScan::ConstSharedPtr) {});

    // Latched map: reliable and transient local
    map_pub_ = create_publisher<nav_msgs::msg::OccupancyGrid>(
        "map", rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local());
  }

private:
  rclcpp::Subscription<sensor_msgs::msg::LaserScan>::SharedPtr scan_sub_;
  rclcpp::Publisher<nav_msgs::msg::OccupancyGrid>::SharedPtr map_pub_;
};
```

### Vendor Configuration Beyond the ROS 2 API

Many important tunables are **not** in the ROS 2 QoS API. They are set through vendor XML/YAML files or environment variables. Common ROS 2 RMW implementations and their configuration entry points:

| RMW / Vendor | Configuration Mechanism |
| --- | --- |
| `rmw_fastrtps_cpp` (eProsima Fast DDS) | XML profiles via `FASTRTPS_DEFAULT_PROFILES_FILE` |
| `rmw_cyclonedds_cpp` (Eclipse Cyclone DDS) | XML file via `CYCLONEDDS_URI` |
| `rmw_connextdds` (RTI Connext DDS) | XML QoS profiles and `NDDS_QOS_PROFILES` |
| `rmw_zenoh_cpp` (Zenoh-based, non-DDS) | Zenoh router and session configuration files (a different protocol, not DDS, and noted here because it is used as an alternative RMW) |

Select the implementation at runtime with `RMW_IMPLEMENTATION=rmw_cyclonedds_cpp` (and so on). Which RMWs are packaged, supported, or the default varies by ROS 2 distribution.

**Example: Cyclone DDS Configuration (Unicast Peers, Network Interface)**

```xml
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="eth0" priority="default" multicast="default"/>
      </Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <Peers>
        <Peer address="192.168.10.11"/>
        <Peer address="192.168.10.12"/>
      </Peers>
      <ParticipantIndex>auto</ParticipantIndex>
    </Discovery>
    <Internal>
      <SocketReceiveBufferSize min="10MB"/>
    </Internal>
  </Domain>
</CycloneDDS>
```

Element names and structure vary between Cyclone DDS releases, so validate against the schema for the installed version.

**Example: Fast DDS XML Profile (Synchronous Publishing, Large Data)**

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com/XMLSchemas/fastRTPS_Profiles">
  <participant profile_name="default_participant" is_default_profile="true">
    <rtps>
      <builtin>
        <discovery_config>
          <leaseDuration>
            <sec>20</sec>
          </leaseDuration>
        </discovery_config>
      </builtin>
    </rtps>
  </participant>

  <publisher profile_name="large_data_publisher">
    <qos>
      <publishMode>
        <kind>ASYNCHRONOUS</kind>
      </publishMode>
    </qos>
    <historyMemoryPolicy>PREALLOCATED_WITH_REALLOC</historyMemoryPolicy>
  </publisher>
</profiles>
```

Profile handling with ROS 2 (in particular for publishers and subscribers created through the RMW) depends on the distribution and the `rmw_fastrtps` settings, so verify how profiles are applied in the version in use.

**Example: Setting the Environment**

```bash
export ROS_DOMAIN_ID=42
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
ros2 run demo_nodes_cpp talker
```

### Transport and Network Tuning

QoS policies interact with the transport. Frequent tuning targets:

| Concern | Technique |
| --- | --- |
| Large messages (images, point clouds) over UDP | DDS fragments samples into datagram-sized pieces, and losing any fragment loses the whole sample under best-effort. Increase socket buffer sizes, and consider compressed transports, smaller messages, or shared memory |
| Kernel socket buffer limits | Raise `net.core.rmem_max` and `net.core.wmem_max` (Linux), and set the DDS socket buffer size to match |
| IP fragmentation | Tune the maximum message (datagram) size to avoid heavy IP-level fragmentation. Tune the fragment reassembly parameters (`net.ipv4.ipfrag_*`) on receiving hosts if needed |
| Multicast unreliability (Wi-Fi, switches with IGMP snooping problems) | Disable multicast, use unicast peers or a discovery server |
| Same-host communication | Use shared memory transport (available in several DDS implementations, sometimes needing extra configuration) or ROS 2 intra-process communication, which avoids serialization for nodes in the same process |
| Zero-copy | Some implementations support loaned messages for fixed-size types, avoiding copies between the application and the middleware |
| Traffic prioritization | Use DSCP marking and VLAN/QoS on the network (a network-level concern separate from DDS QoS), and `TRANSPORT_PRIORITY` where supported |
| Time-critical wired links | TSN with scheduled traffic, on hardware that supports it |

**Example: Linux Socket Buffer Tuning**

```bash
# Allow larger UDP receive/send buffers (values are examples, tune for the workload)
sudo sysctl -w net.core.rmem_max=26214400
sudo sysctl -w net.core.rmem_default=26214400
sudo sysctl -w net.core.wmem_max=26214400

# Persist across reboots
echo "net.core.rmem_max=26214400" | sudo tee -a /etc/sysctl.d/10-dds.conf
```

### Reliability Mechanics: What Actually Happens

For a `RELIABLE` writer and reader under RTPS:

1. The writer stores each sample in its history cache.
2. The writer periodically sends **HEARTBEAT** submessages describing the range of sequence numbers it holds.
3. The reader replies with **ACKNACK** listing which sequence numbers it has received and which it is missing.
4. The writer retransmits missing samples that are still in its cache.
5. Samples evicted from the history (`KEEP_LAST` overflow) before they are acknowledged **cannot be retransmitted**, so reliable delivery is bounded by history depth. A writer with depth 1 that publishes faster than the reader can acknowledge may effectively drop samples even though the QoS is "reliable."

Timing parameters (heartbeat period, NACK response delay, and others) are vendor-specific and influence the trade-off between recovery latency and network overhead.

**Consequences**

- For `RELIABLE` with `KEEP_LAST`, the depth defines the recovery window. For guaranteed delivery of every sample, use `KEEP_ALL` with adequate resource limits, and accept backpressure.
- Slow readers can throttle a reliable writer (when history is full), coupling the producer's timing to the slowest reliable consumer. This is a common source of unexpected latency, and separating slow consumers onto best-effort or filtered subscriptions is a mitigation.
- One reliable reader on a lossy link can generate retransmission traffic that affects all readers on that writer.

### Choosing and Validating QoS

**Decision procedure**

1. **Classify the data.** Is it a stream (newest matters), an event (each one matters), or state (the last value matters to late joiners)?
2. **Choose reliability.** Streams typically use best effort, and events and commands use reliable.
3. **Choose durability.** State that late joiners need uses transient local, and everything else volatile.
4. **Set history and depth.** Streams use small depth. Events that may burst use larger depth or keep all. State uses depth 1.
5. **Add monitoring policies** where failure detection matters: deadline for rate, liveliness for crashes, and lifespan for staleness.
6. **Check compatibility** across all planned publishers and subscribers of the topic, including tools (`rosbag2`, RViz, `ros2 topic echo`) that also subscribe.
7. **Test under stress:** packet loss, latency, slow consumers, and late joiners.

**Example: Injecting Network Impairment for Testing (Linux tc/netem)**

```bash
# Add 50 ms delay with 10 ms jitter and 2% loss on eth0
sudo tc qdisc add dev eth0 root netem delay 50ms 10ms loss 2%

# Remove the impairment
sudo tc qdisc del dev eth0 root
```

Use this on a test network only. Observe how latency, message rate, and recovery behave for each QoS profile, and measure at the receiver.

**Example: Measuring Latency and Loss on a Topic**

```python
import time
from rclpy.node import Node
from std_msgs.msg import Header

class LatencyProbe(Node):
    """Requires publisher and subscriber clocks to be synchronized (for example PTP or NTP)."""

    def __init__(self, qos):
        super().__init__("latency_probe")
        self.expected_seq = None
        self.lost = 0
        self.latencies = []
        self.create_subscription(Header, "probe", self.on_msg, qos)

    def on_msg(self, msg: Header):
        now = self.get_clock().now().nanoseconds
        sent = msg.stamp.sec * 1_000_000_000 + msg.stamp.nanosec
        self.latencies.append((now - sent) / 1e6)  # ms
        seq = int(msg.frame_id)  # sequence carried in frame_id for this probe
        if self.expected_seq is not None and seq > self.expected_seq:
            self.lost += seq - self.expected_seq
        self.expected_seq = seq + 1

    def summary(self):
        xs = sorted(self.latencies)
        if not xs:
            return {}
        p = lambda q: xs[min(len(xs) - 1, int(q * len(xs)))]
        return {"n": len(xs), "lost": self.lost,
                "p50_ms": p(0.50), "p99_ms": p(0.99), "max_ms": xs[-1]}
```

Report percentiles and the maximum, not just the mean, because deadlines are broken by tail latency.

### Diagnosing Common Problems

| Symptom | Likely Cause | Checks and Fixes |
| --- | --- | --- |
| Subscriber receives nothing, publisher exists | QoS incompatibility (for example best-effort publisher with reliable subscriber), or type or topic name mismatch, or different domain ID | `ros2 topic info -v`, incompatible-QoS event/warning, match `ROS_DOMAIN_ID` and RMW |
| Late-joining node misses the latest map or config | Volatile durability | Use `TRANSIENT_LOCAL` with `RELIABLE` on both sides, depth ≥ 1 |
| Camera or point cloud topic stutters or drops frames | Large samples, UDP fragment loss, small socket buffers, Wi-Fi | Best effort, larger socket buffers, compress, reduce resolution, shared memory locally |
| Latency grows steadily under reliable QoS | Slow reader or lossy link causing retransmit backlog | Best effort for streams, smaller depth, fix the network, separate slow consumers |
| Discovery slow or floods the network | Multicast discovery with many participants | Discovery server, unicast peers, domain partitioning, `ROS_AUTOMATIC_DISCOVERY_RANGE` (or equivalent) |
| Nodes on different machines cannot see each other | Multicast blocked, firewall, different domain, different RMW vendors with incompatible defaults or settings | Check firewall and IGMP, use unicast peers, align RMW and domain settings |
| Works on one machine, fails across the network | Multicast or interface selection | Set the network interface explicitly, and test with `ros2 multicast receive/send` |
| Deadline missed events | Publisher slower than the deadline, or high load or scheduling jitter | Fix the rate, relax the deadline, tune scheduling, or check CPU starvation |
| Old commands executed after a stall | No lifespan, deep history | Set a lifespan, small depth, and validate timestamps in the receiver |
| High CPU with many participants or endpoints | Discovery and heartbeat load | Fewer participants, discovery server, tune periods, aggregate topics |

### Security (DDS Security and SROS2)

The DDS Security specification adds five plug-in areas:

1. **Authentication.** Verifies participant identity (X.509 certificates).
2. **Access control.** Signed permissions documents restrict which topics each identity may publish or subscribe to.
3. **Cryptography.** Encryption, signing, and message authentication at the data, submessage, or RTPS message level.
4. **Logging.** Security event logging.
5. **Data tagging.** Metadata to support access decisions.

**SROS2** is the ROS 2 tooling layer that generates keys, certificates, and policies and configures the RMW to use DDS Security.

```bash
# Create a keystore, an identity for a node, and a policy-driven permission set
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /robot/navigation

# Enable security and enforce it
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run my_pkg my_node --ros-args --enclave /robot/navigation
```

Command details and environment variables have changed across ROS 2 distributions, so check the documentation for the version in use. Security adds CPU overhead, increases discovery and handshake time, and interacts with QoS and transports, so measure the impact. Access-control policy should follow least privilege, granting each enclave only the topics it needs.

### Scaling and Deployment Guidance

- **Limit participants and endpoints.** Each adds discovery state and heartbeat traffic. Consolidate nodes into composed containers where practical, and avoid unnecessary topics.
- **Use domains and partitions for isolation.** Give separate robots or test rigs distinct domain IDs, or use partitions or namespaces.
- **Prefer a discovery server or static peers** on wireless and large-fleet networks.
- **Bridge across networks deliberately.** For WAN or multi-site links, use bridges or routers (for example Zenoh bridges or DDS routers) with restricted, explicitly chosen topics instead of extending the raw DDS domain over the WAN.
- **Standardize QoS profiles** in a shared library or configuration so every node uses the same intended settings for the same topic type. Document them as interface contracts alongside the message definitions.
- **Pin versions.** Keep the ROS 2 distribution, RMW implementation, and vendor configuration consistent across the fleet, because cross-vendor and cross-version interoperability has edge cases.
- **Monitor.** Track matched-endpoint counts, incompatible-QoS events, deadline misses, retransmission counts, and latency percentiles in production.

**Example: A Central QoS Profile Module**

```python
# robot_qos.py -- one source of truth for the fleet's QoS conventions
from rclpy.qos import (
    QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy,
)
from rclpy.duration import Duration

SENSOR_STREAM = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=5,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    durability=DurabilityPolicy.VOLATILE,
)

LATCHED_STATE = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
)

CONTROL_COMMAND = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
    deadline=Duration(nanoseconds=200_000_000),
    lifespan=Duration(nanoseconds=500_000_000),
)

EVENT_STREAM = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=100,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
)
```

### DDS Compared with Other Middleware

| Aspect | DDS | MQTT | Zenoh | gRPC |
| --- | --- | --- | --- | --- |
| Architecture | Brokerless, peer-to-peer (optionally with discovery servers) | Broker-based pub/sub | Peer, client, and router modes | Client/server RPC and streaming |
| Data model | Typed, data-centric topics with instances | Topic strings with opaque payloads | Key expressions with opaque payloads | Protobuf services and messages |
| QoS | Rich, standardized policy set | Three delivery levels, plus retained messages | Reliability and congestion control options | Deadlines, flow control, and retries |
| Discovery | Built-in | Broker address is configured | Built-in scouting and routers | Address or name-resolution configured |
| Typical role | Robot-internal and site-local real-time data | Telemetry, cloud and IoT connectivity | WAN bridging, constrained networks, alternative ROS 2 RMW | Cloud and service APIs |

### Common Pitfalls

1. **Assuming `RELIABLE` means guaranteed delivery.** Reliable delivery is bounded by history depth, resource limits, and writer and reader liveness.
2. **Best-effort publisher with reliable subscriber.** This is the classic incompatibility and yields no data. Watch for it when using tools such as `rosbag2` or `ros2 topic echo`, whose defaults may differ from the publisher's.
3. **Latched data with the wrong durability on one side.** Both writer and reader need `TRANSIENT_LOCAL` for the reader to get historical samples, and the writer's history must retain the sample.
4. **Large history depth on large messages.** Memory grows with depth, message size, and endpoint count.
5. **Relying on multicast over Wi-Fi.** Discovery and data loss follow. Prefer unicast peers or a discovery server.
6. **Ignoring clock synchronization.** Lifespan, latency measurements, and source-timestamp ordering rely on consistent clocks.
7. **Tuning only averages.** Deadlines and control loops are broken by worst-case latency, so measure percentiles.
8. **Mixed RMW vendors without testing.** DDSI-RTPS is interoperable in principle, but QoS defaults, discovery settings, and large-message handling differ. Validate combinations.
9. **Putting hard real-time control on the default DDS path.** Standard OS scheduling, shared networks, and reliable retransmission do not give hard guarantees. Keep hard real-time and safety functions on-robot, on dedicated hardware or buses.
10. **Undocumented QoS.** When a topic's intended QoS is not recorded, each node picks its own and mismatches appear late. Publish profiles as part of the interface definition.
11. **Silent incompatibility.** Not subscribing to incompatible-QoS events hides misconfiguration. Log them.
12. **Too many participants and topics.** Discovery and heartbeat load scales with entity counts, so consolidate where you can.

**Conclusion**

DDS provides a data-centric, brokerless communication substrate whose behavior is defined by a per-endpoint set of QoS policies negotiated at discovery time. Reliability, durability, history, deadline, lifespan, and liveliness cover the needs of most robotic data flows: best-effort volatile streams for sensors, reliable transient-local state for maps and configuration, and reliable commands with lifespan and deadline for control. Correct configuration comes from classifying each topic, choosing compatible policies for every publisher and subscriber, tuning the transport and discovery for the actual network, monitoring incompatibility and deadline events, and validating under loss, latency, and load. Because vendor behavior, defaults, and ROS 2 APIs vary between distributions and implementations, results should always be verified on the target hardware and network.

**Related Topics**

- ROS 2 RMW layer and switching DDS implementations
- Fast DDS Discovery Server and Cyclone DDS tuning
- Zenoh and rmw_zenoh as an alternative to DDS
- Shared memory transport, loaned messages, and zero-copy communication
- ROS 2 intra-process communication and component composition
- SROS2 and DDS Security policy design
- Time-Sensitive Networking and deterministic transports
- Executors, callback groups, and real-time scheduling in ROS 2
- rosbag2 recording QoS and message serialization formats
- DDS Router and multi-site bridging