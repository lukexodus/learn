## Lightweight and Proprietary Middleware Alternatives


### Overview

Not every robotics or automation system adopts ROS2's DDS-based middleware — a substantial class of production systems, particularly in industrial automation, embedded control, and latency-critical domains, rely on lighter-weight or vendor-proprietary middleware instead. Understanding these alternatives, and the tradeoffs that drive teams toward or away from ROS2, is necessary for evaluating middleware fit rather than defaulting to ROS2 by convention.

### Motivations for Alternatives to ROS2/DDS

**Key Points**

- **Resource footprint**: full DDS implementations (Fast DDS, Cyclone DDS) carry discovery protocol overhead, dynamic memory use, and binary size unsuitable for the smallest embedded targets — this is the same pressure that motivated micro-ROS's constrained rmw layer, but some systems opt out of the ROS2 stack entirely rather than adopting a constrained variant of it
- **Determinism and real-time guarantees**: DDS discovery (SPDP/SEDP) and QoS negotiation introduce non-deterministic startup and reconfiguration latency that some hard real-time control loops cannot tolerate
- **Licensing and vendor lock-in requirements**: some industrial contexts require a middleware stack backed by a single vendor with formal support contracts and certification (e.g., IEC 61508 functional safety) rather than an open, multi-vendor DDS ecosystem
- **Simplicity for constrained scopes**: a system with a small, fixed set of point-to-point links may not need DDS's dynamic discovery and many-to-many pub/sub model at all

### Landscape Overview

```mermaid
flowchart TD
    A[Middleware Selection] --> B[Full DDS: ROS2 default]
    A --> C[Lightweight Pub/Sub]
    A --> D[Proprietary Industrial Buses]
    A --> E[Message Queue Brokers]

    C --> C1[ZeroMQ]
    C --> C2[Zenoh]
    C --> C3[Nanomsg / NNG]

    D --> D1[EtherCAT]
    D --> D2[PROFINET / PROFIBUS]
    D --> D3[Vendor RTOS IPC — e.g. proprietary robot controllers]

    E --> E1[MQTT]
    E --> E2[RabbitMQ / AMQP]
    E --> E3[Kafka — high-throughput streaming]
```

### Lightweight Pub/Sub and Messaging Libraries

**ZeroMQ (ØMQ)**

ZeroMQ is a brokerless socket library implementing common messaging patterns (pub/sub, request/reply, push/pull) directly at the transport layer, without a central broker process or a discovery protocol.

```python
# Publisher
import zmq
context = zmq.Context()
socket = context.socket(zmq.PUB)
socket.bind("tcp://*:5556")
socket.send_string("sensor_data 42.0")

# Subscriber
context = zmq.Context()
socket = context.socket(zmq.SUB)
socket.connect("tcp://localhost:5556")
socket.setsockopt_string(zmq.SUBSCRIBE, "sensor_data")
message = socket.recv_string()
```

**Key Points**

- No discovery service: endpoints must know each other's addresses ahead of time (or resolve them via an external mechanism), trading DDS's dynamic discovery for simplicity and lower startup overhead
- Extremely low per-message latency and a small binary footprint make it common in latency-sensitive internal pipelines and as a transport layer underneath higher-level frameworks
- Lacks built-in QoS policies, serialization standards, or a type system — these must be layered on manually (e.g., with Protocol Buffers or MessagePack for serialization)

**Eclipse Zenoh**

Zenoh is a newer pub/sub/query protocol designed to unify data-in-motion and data-at-rest access, explicitly positioned as an alternative transport and discovery layer that can also serve as a drop-in `rmw` implementation for ROS2 (`rmw_zenoh`).

**Key Points**

- Unlike DDS, Zenoh's discovery and routing model scales more predictably across WAN and constrained-link scenarios (low-bandwidth radio, satellite links), which is a known weak point of default DDS discovery at scale
- Its dual role — usable standalone or as an ROS2 `rmw` backend — makes it a migration path rather than a strict alternative: teams can adopt Zenoh's transport benefits while keeping ROS2's node/topic/service abstractions unchanged
- [Inference] Maturity and ecosystem tooling remain smaller than the established Fast DDS/Cyclone DDS options, so adoption is typically driven by a specific pain point (WAN bridging, constrained bandwidth) rather than as a default choice

**nanomsg / NNG (nanomsg-next-generation)**

**Key Points**

- Similar scope to ZeroMQ — brokerless, pattern-based messaging (pub/sub, pipeline, survey/respond) — with NNG being the actively maintained successor to the original nanomsg library
- Smaller community and ecosystem than ZeroMQ; typically chosen when NNG's specific pattern set (e.g., the survey pattern for one-to-many polling) maps cleanly onto an application's communication needs

### Proprietary and Industrial Fieldbus Middleware

**EtherCAT**

EtherCAT is a real-time Ethernet-based fieldbus protocol widely used for motor control and I/O in industrial automation, where cyclic, deterministic, sub-millisecond communication to many distributed slave devices is required.

**Key Points**

- Operates on a master/slave model with a single Ethernet frame passing through all slave devices in a logical ring, each slave reading/writing its designated frame segment on the fly — this achieves microsecond-level jitter unattainable with standard DDS/TCP-IP stacks
- Requires dedicated master stack software (open-source options include SOEM and IgH EtherCAT Master; proprietary master stacks are also common from automation vendors) and, in some implementations, dedicated NIC hardware or real-time OS patches on the master side
- Commonly bridged into ROS2 systems via `ros2_control` hardware interface plugins, where the EtherCAT bus handles the deterministic actuator/sensor I/O loop while ROS2 handles higher-level planning and non-real-time coordination — this hybrid pattern is standard practice rather than a full ROS2-vs-EtherCAT either/or choice

**PROFINET / PROFIBUS**

**Key Points**

- Siemens-originated industrial communication standards, widely deployed in existing factory automation infrastructure (PLCs, drives, sensors) predating widespread ROS2 adoption in industrial settings
- Integration into a ROS2-based system typically occurs via a gateway node bridging PROFINET/PROFIBUS traffic into ROS2 topics/services, rather than running ROS2 nodes natively on the fieldbus
- Selection is frequently driven by existing plant infrastructure and vendor ecosystem commitments rather than new-system technical merit — a legacy-compatibility consideration rather than a performance one [Inference]

**Vendor-Proprietary Robot Controller Middleware**

**Key Points**

- Major industrial robot arm vendors (e.g., certain Fanuc, KUKA, ABB controller families) ship proprietary real-time control middleware internal to their controllers, exposing a narrower, vendor-defined API (often over a proprietary Ethernet protocol or a vendor SDK) rather than a general-purpose pub/sub middleware
- Integration with ROS2 for these controllers typically occurs through a vendor-provided or community-maintained driver package that translates between the proprietary protocol and standard ROS2 topics/actions (e.g., `FollowJointTrajectory` action interfaces), isolating the proprietary middleware behind a translation boundary
- The proprietary layer is generally retained for the safety-certified, hard real-time motion control loop, while ROS2 handles supervisory, planning, and integration concerns above that boundary — mirroring the same "certified deterministic core + flexible supervisory layer" pattern seen with EtherCAT integration

### Message Queue / Broker-Based Middleware

**MQTT**

**Key Points**

- Lightweight publish/subscribe protocol over TCP, built around a central broker (e.g., Mosquitto, EMQX) rather than DDS's brokerless peer discovery
- Well suited to low-bandwidth, high-latency-tolerant links (cellular/IoT telemetry) and to bridging robotics systems into broader IoT/cloud infrastructure, but the broker introduces a single point of failure and additional network hop compared to DDS's direct peer-to-peer data path
- Commonly used for telemetry/monitoring and remote command channels layered alongside a robot's primary control middleware, rather than as the primary control-loop transport

**AMQP (RabbitMQ) and Kafka**

**Key Points**

- AMQP brokers add message durability, complex routing (exchanges, queues), and delivery guarantees, useful for integrating robotics telemetry into enterprise systems that already speak AMQP
- Kafka's log-based architecture suits high-throughput data pipelines (e.g., archiving sensor streams for offline analysis, fleet-wide event streaming) rather than real-time control, given its higher per-message latency profile relative to DDS or ZeroMQ

### Decision Framework

**Example**

| Requirement | Likely Fit |
| --- | --- |
| General-purpose robotics stack, rich tooling, multi-vendor ecosystem | ROS2 (DDS) |
| MCU-class device joining a ROS2 graph | micro-ROS (DDS-XRCE) |
| Ultra-low-latency internal IPC, small footprint, no need for discovery | ZeroMQ / NNG |
| WAN/constrained-bandwidth bridging while keeping ROS2 abstractions | Zenoh (`rmw_zenoh`) |
| Sub-millisecond deterministic motor/I-O control | EtherCAT |
| Existing plant fieldbus infrastructure | PROFINET/PROFIBUS gateway |
| Vendor-certified arm motion control | Vendor-proprietary controller + ROS2 driver bridge |
| Cloud/IoT telemetry, intermittent connectivity | MQTT |
| Enterprise system integration, durable delivery | AMQP |
| High-throughput offline data pipeline | Kafka |

[Inference] In practice, many production robotics systems are heterogeneous rather than single-middleware: a deterministic fieldbus or proprietary controller protocol typically handles the innermost real-time control loop, while ROS2 or a lightweight pub/sub layer handles supervisory coordination, planning, and external integration — the architectural question is usually where to draw that boundary, not which single middleware to adopt system-wide.

---

**Related Topics**

- `ros2_control` hardware interface architecture and its role in bridging deterministic fieldbuses into ROS2
- Real-time Linux patching (`PREEMPT_RT`) as a prerequisite for deterministic middleware on general-purpose compute
- DDS QoS policy tuning as an alternative to switching middleware entirely
- Time-Sensitive Networking (TSN) as an emerging convergence layer for deterministic Ethernet
- Middleware security models (DDS-Security, TLS-wrapped MQTT/AMQP) for networked industrial deployments