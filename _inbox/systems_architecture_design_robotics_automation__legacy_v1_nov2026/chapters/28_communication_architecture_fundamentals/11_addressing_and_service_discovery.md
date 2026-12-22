## Addressing and Service Discovery


### Introduction

**Addressing** is the set of schemes that identify and locate communication endpoints: MAC and IP addresses, ports, fieldbus node IDs, topic names, and URIs. **Service discovery** is the set of mechanisms by which participants learn at runtime which endpoints exist, where they are reachable, what they offer, and whether they are still alive.

In robotics and automation these concerns are harder than in typical IT systems because:

- Participants span heterogeneous media (CAN, EtherCAT, Wi-Fi, Ethernet, cloud links).
- Robots join and leave networks while moving (roaming Wi-Fi, docking, tethering).
- Cells mix deterministic hard real-time traffic with best-effort traffic.
- Safety and commissioning workflows often require predictable, auditable topology.

> Behavior described here varies by middleware vendor, version, OS, and network equipment. Vendor defaults (timers, ports, flags) change between releases, so validate in your own environment.

**Key Points**

- Separate *identity* (who), *name* (what, semantically), and *locator* (where, physically). Robust architectures bind them late.
- Discovery is a lifecycle (announce, match, monitor, withdraw), not a one-time lookup.
- The discovery mechanism is an architectural decision with consequences for scalability, determinism, security, and failure behavior.

---

### Core Concepts

#### Address, Name, Identity, and Locator

| Concept | Definition | Robotics Example | Stability |
| --- | --- | --- | --- |
| Identity | Unique, persistent identifier of an entity | DDS GUID, UUID of a robot, X.509 certificate subject | Very stable |
| Name | Human/semantic handle, often hierarchical | `/cell1/arm2/joint_states`, `_robot-arm._tcp` | Stable, designed |
| Address / Locator | Network-reachable coordinates | `10.10.1.21:7411`, CAN node ID 5 | Volatile |
| Endpoint | A communicating role bound to a locator | A DDS DataWriter, an OPC UA endpoint URL | Lifecycle-bound |
| Service | A capability offered via one or more endpoints | `/plan_path` service, a gripper action server | Lifecycle-bound |

**Late binding** is the principle that clients resolve name to locator as late as practical (at connection time or per request) so that relocation, failover, and re-addressing do not require reconfiguring clients.

#### Communication Models and Address Types

- **Unicast**: one sender to one receiver (TCP sessions, DDS reliable endpoint exchange).
- **Multicast**: one sender to a group of receivers that joined a group address. IPv4 multicast occupies `224.0.0.0/4`, and administratively scoped addresses are in `239.0.0.0/8`. IPv6 uses `ff00::/8`. Hosts join groups with IGMP (IPv4) or MLD (IPv6).
- **Broadcast**: one sender to all hosts on a segment (IPv4 only, and Layer 2 broadcast frames used by some industrial protocols).
- **Anycast**: one sender to the "nearest" member of a group (used mostly in cloud and DNS infrastructure, rarely on the plant floor).

---

### Addressing Layers in Robotic Systems

| Layer | Address Form | Assigned By | Typical Scope |
| --- | --- | --- | --- |
| L2 | 48-bit MAC (`aa:bb:cc:dd:ee:ff`) | Manufacturer / admin override | Single broadcast domain |
| L3 | IPv4 / IPv6 | Static config, DHCP, SLAAC, link-local | Subnet / site |
| L4 | UDP/TCP port | Protocol standard, middleware formula, app | Host |
| Middleware | Domain ID, participant ID, GUID, topic, partition | Middleware | Logical network |
| Application | Node name, namespace, service name, key expression, URI | Developer / deployment manifest | System-wide |

#### IP Addressing for Cells and Fleets

Common practices:

- **Static addressing with documented plan** for controllers, PLCs, drives, and safety devices. Determinism and auditability matter more than convenience.
- **DHCP with reservations** (MAC-to-IP binding) for devices that must be reconfigurable centrally, such as cameras and HMIs.
- **Dynamic DHCP pools** for transient devices (laptops, AMRs on Wi-Fi), in a separate VLAN or range.
- **Link-local addressing** (`169.254.0.0/16` for IPv4, `fe80::/10` for IPv6) for zero-configuration point-to-point links, such as a laptop connected directly to a robot controller. IPv6 link-local addresses require an interface zone ID (for example `fe80::1%eth0`).
- **Private ranges** (RFC 1918): `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`.

**Example address plan convention (illustrative, not a standard):**

| Range (per cell, VLAN `10.<site>.<cell>.0/24`) | Purpose |
| --- | --- |
| `.1` | Default gateway / cell firewall |
| `.2 – .9` | Infrastructure (switches, time server, discovery server, broker) |
| `.10 – .49` | Robot controllers, PLCs, drives |
| `.50 – .99` | Sensors, cameras, vision controllers |
| `.100 – .199` | DHCP pool (maintenance laptops, transient devices) |
| `.200 – .254` | Reserved / spare |

#### Fieldbus and Industrial Addressing

Fieldbuses use compact, protocol-specific addressing rather than IP.

| Protocol | Addressing | Discovery / Assignment Notes |
| --- | --- | --- |
| Raw CAN | 11-bit or 29-bit *message identifier* (content and priority, not a node address) | No built-in discovery |
| CANopen | Node ID 1–127 | Node ID set via DIP switches, stored parameters, or LSS (Layer Setting Services). Nodes emit a boot-up message at COB-ID `0x700 + NodeID`. Heartbeat uses the same COB-ID range. |
| SAE J1939 | 8-bit source address (0–253 usable) plus 64-bit NAME | Address Claim procedure (PGN 60928) arbitrates conflicts by NAME priority |
| Modbus RTU | Unit/slave address 1–247 (0 = broadcast) | Manual configuration; scanning by probing addresses |
| Modbus TCP | IP + TCP port 502 + unit ID | Manual configuration |
| EtherCAT | Auto-increment addressing (position in ring) and fixed station addresses assigned by the master | Master scans topology at startup and compares to configuration. Explicit device identification is supported. |
| PROFINET | MAC + IP + *station name* | DCP (Discovery and Configuration Protocol) over Layer 2 multicast (EtherType `0x8892`) identifies devices by name and assigns names/IPs |
| EtherNet/IP (CIP) | IP + CIP object paths | CIP *List Identity* on port 44818 (UDP/TCP) |
| OPC UA | Endpoint URL, for example `opc.tcp://host:4840` | Discovery servers (see below) |

#### Logical Names: Topics, Namespaces, Key Expressions

Hierarchical naming provides location transparency and scoping.

- **ROS 2 names**: topics, services, and nodes use `/`-separated hierarchical names. Valid characters are alphanumerics, underscores, and forward slashes (plus `~` and `{}` substitutions in some contexts), and names must not end with `/`. Names resolve as *relative*, *absolute* (`/foo/bar`), or *private* (`~/bar`). Remapping and namespacing let the same node binary run multiple times without collision.
- **MQTT topics**: UTF-8 strings with `/` levels. `+` matches one level and `#` matches the remainder.
- **Zenoh key expressions**: slash-separated chunks supporting wildcards `*` (one chunk) and `**` (any number of chunks).
- **DNS-SD service types**: `_<service>._tcp` or `_udp`, where the service name is 1–15 characters of letters, digits, and hyphens.

**Recommended naming convention (illustrative):**



```
/<site>/<cell>/<robot>/<subsystem>/<signal>
/plantA/cell3/arm2/gripper/state
```

**Key Points**

- Put environment scoping (site, cell, robot instance) in namespaces rather than baking it into node code.
- Avoid names that embed IP addresses or hostnames.
- Reserve a shared vocabulary of *service types* so that clients can query by capability rather than by instance.

#### DDS/RTPS Port Mapping

The RTPS wire protocol (used by DDS and therefore by ROS 2) derives default UDP ports from the *domain ID* $d$ and *participant ID* $p$:

$$P_{disc\_mc} = PB + DG \cdot d + d_0$$



$$P_{user\_mc} = PB + DG \cdot d + d_2$$



$$P_{disc\_uc} = PB + DG \cdot d + d_1 + PG \cdot p$$



$$P_{user\_uc} = PB + DG \cdot d + d_3 + PG \cdot p$$

With the standard defaults $PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$, $d_2 = 1$, $d_3 = 11$:

| Domain ID $d$ | Discovery multicast port | First participant ($p=0$) discovery unicast | First participant user unicast |
| --- | --- | --- | --- |
| 0 | 7400 | 7410 | 7411 |
| 1 | 7650 | 7660 | 7661 |
| 42 | 17900 | 17910 | 17911 |

Practical consequences:

- Each participant on a host consumes ports, so many processes per host increase port usage.
- Domain IDs should stay within the range recommended by your distribution's documentation (ROS 2 docs advise a conservative range, commonly 0–101, to avoid collisions with the OS ephemeral port range). Verify against your distribution.
- Firewalls must permit these UDP ranges (and the multicast group) between robot and peers.

---

### Service Discovery Fundamentals

#### The Discovery Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Discovered: announcement received
    Discovered --> Matched: type and QoS compatible
    Discovered --> Incompatible: type or QoS mismatch
    Matched --> Alive: data or heartbeat observed
    Alive --> Alive: lease renewed
    Alive --> Expired: lease timeout
    Expired --> Removed: cleanup
    Removed --> Unknown
```

1. **Bootstrap**: find *any* peer or registry (multicast group, well-known address, configured peer list, DNS name).
2. **Announcement / query**: advertise capabilities (push) or ask for them (pull).
3. **Matching**: verify compatibility (topic name, data type, QoS, protocol version, security policy).
4. **Monitoring**: liveness detection through heartbeats, leases, TCP keepalives, or session loss.
5. **Withdrawal**: explicit goodbye or implicit lease expiry. Stale entries must be cleaned up.

#### Taxonomy of Discovery Approaches

| Approach | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Static configuration | IPs/names in config or manifest | Deterministic, auditable, no discovery traffic | Inflexible, manual updates |
| Distributed multicast | Peers announce on a group | Zero-configuration, no single point of failure | Needs multicast support, chatty at scale, poor on Wi-Fi/WAN |
| Gossip / peer list | Seed peers share known peers | Works without multicast | Convergence delays, seed dependency |
| Central registry / directory | Participants register and query | Simple, scalable lookups, global view | Single point of failure unless replicated |
| Broker-mediated | Pub/sub broker routes by topic | NAT-friendly, simple clients | Broker is a bottleneck/SPOF, indirection |
| Router/server-mediated (hybrid) | Routers aggregate discovery for clients | Reduces traffic, crosses subnets | Extra infrastructure |

#### Quantitative Reasoning

For a fully meshed multicast discovery protocol with $N$ participants, each announcing every $T_a$ seconds:

$$R_{announce} = \frac{N(N-1)}{T_a}\ \text{receptions per second}$$

and endpoint-matching state grows with pairs of participants, so total matching sessions are on the order of $\frac{N(N-1)}{2}$, with per-pair work proportional to the number of endpoints. This quadratic growth is the root cause of discovery storms in large, flat deployments.

A simplified model of late-joiner discovery latency, assuming the joiner passively waits for an existing participant's periodic announcement with uniformly random phase:

$$E[T_{disc}] \approx \frac{T_a}{2} + T_{handshake}$$

Many protocols shorten this by having the joiner send an initial announcement burst that triggers immediate replies.

Failure detection with lease duration $L$ and announcement period $T_a$:

$$T_{detect} \le L + T_{check}$$

A common design rule of thumb is $L \ge 3 \cdot T_a$ so that a few lost announcements do not cause false expiry. Shorter leases detect failure faster but raise the risk of flapping on lossy links. [Inference: the factor of 3 is a heuristic, not a standardized requirement.]

---

### Discovery Mechanisms in Depth

#### DDS / RTPS Discovery (SPDP and SEDP)

DDS (Data Distribution Service) is a data-centric publish-subscribe standard, and RTPS is its interoperable wire protocol. It performs discovery in two phases:

- **SPDP (Simple Participant Discovery Protocol)**: each *DomainParticipant* periodically announces itself (GUID prefix, locators, lease duration, builtin endpoint capabilities) to a well-known multicast address and/or configured unicast peers using best-effort messages.
- **SEDP (Simple Endpoint Discovery Protocol)**: once participants know each other, they exchange descriptions of their DataWriters and DataReaders (topic name, type name, QoS) over built-in reliable topics (`DCPSPublication`, `DCPSSubscription`, `DCPSTopic`). Endpoints match when topic, type, and QoS are compatible.

```mermaid
sequenceDiagram
    participant A as Participant A, new
    participant M as Multicast group
    participant B as Participant B, existing
    A->>M: SPDP announcement with locators, GUID prefix, lease
    M-->>B: deliver announcement
    B->>A: SPDP announcement, unicast reply
    A->>B: SEDP endpoint descriptions, reliable
    B->>A: SEDP endpoint descriptions, reliable
    Note over A,B: Match by topic name, type, QoS compatibility
    A->>B: User data
    loop every announcement period
        A->>M: SPDP keep-alive
    end
```

Vendor timer defaults differ. For instance, Fast DDS has used a lease on the order of tens of seconds with an announcement period of a few seconds, whereas Cyclone DDS defaults to a longer SPDP interval. [Unverified: exact defaults change across versions; consult your vendor's documentation.]

**Discovery variants used in practice:**

- **Simple (multicast) discovery**: default, zero-configuration.
- **Initial peers / static peers**: unicast SPDP to configured addresses when multicast is unavailable.
- **Static endpoint discovery**: endpoints are described in configuration, and SEDP is skipped (reduces traffic and startup time, but couples configuration).
- **Discovery Server (client-server)**: clients talk only to one or more servers, which relay discovery information (Fast DDS provides this; details differ by vendor).
- **Router-based**: a DDS Router (for example eProsima DDS Router) bridges domains, networks, or WANs.

#### ROS 2 Graph Discovery

ROS 2 delegates discovery to the RMW (ROS Middleware) layer, which sits on a DDS implementation (Fast DDS, Cyclone DDS, Connext) or on alternatives such as `rmw_zenoh`.

- Nodes, topics, services, and actions are all discovered through the middleware. ROS 2 maps nodes to participants and publishes this mapping (DDS-based RMWs use a `ros_discovery_info` topic) so that tools can reconstruct the *node graph*.
- A service is implemented as a pair of topics (request and reply). A client is only able to call a service once its request writer and reply reader have matched the server's endpoints, which is why `wait_for_service()` exists.
- `ros2 daemon` caches the graph for CLI tools to speed up queries. A stale daemon can show outdated graph state after environment-variable changes, so restart it (`ros2 daemon stop`).

**Environment controls (distribution-dependent, verify for your release):**

| Variable | Effect |
| --- | --- |
| `ROS_DOMAIN_ID` | Selects the DDS domain (logical isolation, port range) |
| `ROS_AUTOMATIC_DISCOVERY_RANGE` | `SUBNET` (default), `LOCALHOST`, `OFF`, `SYSTEM_DEFAULT` (introduced around the Iron release) |
| `ROS_STATIC_PEERS` | Semicolon-separated list of peers to contact explicitly |
| `ROS_LOCALHOST_ONLY` | Older flag, deprecated in favor of the discovery range variable |
| `ROS_DISCOVERY_SERVER` | Fast DDS discovery server address(es), `ip:port` separated by `;` (position = server ID) |
| `ROS_SUPER_CLIENT` | Run CLI tools as a Fast DDS *super client* to see the full graph |

**First-message loss pattern:** a publisher may emit messages before the matching subscription is discovered, so the messages are dropped. Mitigations:

- Wait until `publisher.get_subscription_count() > 0` before critical sends.
- Use *transient local* durability for state-like data so late joiners receive the last values.
- Use services/actions with `wait_for_service` / `wait_for_server` for command channels.

#### ROS 1 Master (Legacy Centralized Registry)

ROS 1 used a central **ROS Master** (default port 11311, XML-RPC) as a name registry. Nodes register publishers/subscribers with the master, which hands back peer addresses so nodes can then connect directly (TCPROS/UDPROS). Configuration relied on `ROS_MASTER_URI` and `ROS_IP` / `ROS_HOSTNAME`. This is simple and works without multicast, but the master is a single point of failure and a start-order dependency. It illustrates the **registry pattern** that ROS 2 deliberately moved away from.

#### mDNS and DNS-SD (Zero-Configuration)

- **mDNS** (RFC 6762) resolves names in the `.local` domain by sending DNS-format queries to multicast group `224.0.0.251` (IPv4) or `ff02::fb` (IPv6) on UDP port 5353. Packets use IP TTL/hop limit 255 so that receivers can reject off-link traffic.
- **DNS-SD** (RFC 6763) layers service enumeration on DNS records:
  - `PTR`: service type to instance names.
  - `SRV`: instance to host and port.
  - `TXT`: key=value metadata (model, firmware, capabilities).
  - `A`/`AAAA`: host to address.
- **Instance naming**: `<Instance>._<service>._tcp.local`.
- **Protocol behaviors**: probing (conflict detection), announcing, known-answer suppression (reduces redundant replies), and *goodbye* packets (TTL 0) for graceful withdrawal. RFC 6762 recommends 120 seconds for records tied to a hostname and 75 minutes for other records.
- **Implementations**: Avahi (Linux), Bonjour (Apple/Windows), `systemd-resolved`, and libraries such as Python `zeroconf`.
- **Scope**: link-local. Crossing subnets requires a proxy or hybrid approach (for example, DNS-SD Discovery Proxy, RFC 8766).

#### SSDP / UPnP and WS-Discovery

- **SSDP** (UPnP) uses multicast `239.255.255.250:1900` with `M-SEARCH` queries and `NOTIFY` announcements.
- **WS-Discovery** uses multicast `239.255.255.250:3702` with `Probe`/`Resolve` messages and is used by ONVIF IP cameras, which are common in vision-guided automation.

#### OPC UA Discovery

OPC UA (a platform-independent industrial interoperability standard) defines discovery services:

- **FindServers / GetEndpoints**: a client queries a server (or Discovery Server) for server descriptions and endpoint URLs, security modes, and policies.
- **Local Discovery Server (LDS)**: a per-host service (conventionally at port 4840) where OPC UA servers register through `RegisterServer2`, so clients have one well-known entry point per machine.
- **LDS-ME (Multicast Extension)**: uses mDNS to find discovery servers and servers across the local network via `FindServersOnNetwork`.
- **Global Discovery Server (GDS)**: central directory plus certificate management for plant-wide deployments.

Connect to the endpoint selected by security policy (Sign, SignAndEncrypt), not merely the first one returned.

#### Industrial Ethernet and Fieldbus Discovery

- **PROFINET DCP**: Layer 2 multicast identify requests (destination MAC `01:0E:CF:00:00:00`) elicit responses with station name, IP, vendor and device IDs. Controllers resolve configured *station names* to devices and can assign IP parameters at commissioning.
- **EtherNet/IP List Identity**: broadcast/unicast request returning identity objects (vendor, product, serial number, IP).
- **EtherCAT**: the master enumerates slaves by ring position, reads each slave's identity (vendor ID, product code, revision), and compares against the configured topology. Mismatch typically blocks transition to operational state (policies vary by master).
- **CANopen**: NMT boot-up messages and heartbeats provide presence and liveness. LSS lets a master assign node IDs and baud rates to unconfigured nodes.
- **J1939 Address Claim**: devices announce a preferred address with their 64-bit NAME. The device with the numerically lower (higher-priority) NAME wins conflicts, and the loser must claim another address or go silent.

**Key Points**

- On the plant floor, discovery is often a *commissioning-time* activity (scan, compare to engineering project, lock configuration) rather than continuous runtime discovery.
- Identity checks (vendor ID, product code, serial number) guard against swapped or mis-cabled devices.

#### MQTT and Sparkplug B (Broker-Mediated)

MQTT is a lightweight broker-based publish/subscribe protocol (default ports 1883 plain, 8883 TLS). Discovery here means *discovering the broker* (static config, DNS, mDNS) and then *discovering devices through topic conventions*:

- **Retained messages** store last-known status and capability documents per topic so new subscribers get them immediately.
- **Last Will and Testament (LWT)**: the broker publishes a configured message if a client disconnects ungracefully, which provides presence detection.
- **Wildcard subscriptions** (for example `fleet/+/status`) enumerate all devices.
- **Sparkplug B** is a specification on top of MQTT that standardizes industrial namespaces and state management: `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]` with message types such as `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`. Birth certificates announce the full metric set, and death certificates are delivered via LWT.

#### Zenoh (Router/Peer Scouting)

Zenoh is a pub/sub/query protocol that supports peers, clients, and routers.

- **Scouting**: nodes find each other by sending `hello` messages over UDP multicast (default group `224.0.0.224:7446`) and/or by connecting to configured endpoints. Multicast scouting can be disabled in favor of explicit `connect` endpoints.
- **Key expressions and queryables**: resources are addressed by key expression, and *queryables* answer queries (request/response style).
- **ROS 2 integration**: `rmw_zenoh` is a ROS 2 middleware implementation that uses a Zenoh router to relay discovery information, which scales better than flat multicast and works across subnets. Availability and support tier depend on the ROS 2 distribution. [Unverified: confirm tier and configuration for your distribution.]
- `zenoh-bridge-ros2dds` bridges DDS-based ROS 2 graphs over Zenoh links, for example robot-to-cloud.

#### SOME/IP Service Discovery (Automotive and Mobile Robotics)

SOME/IP-SD is used in automotive-grade networks and some mobile platforms built on automotive stacks.

- Services are identified by *Service ID* and *Instance ID*. Servers send `OfferService` entries, and clients send `FindService` and `SubscribeEventgroup`.
- Typically carried over UDP multicast (commonly `224.244.224.245`, port `30490`) with TTL-based offer lifetimes. [Unverified: addresses are configurable and deployment-specific.]

#### DNS, Kubernetes, and Service Registries (Fleet and Cloud Robotics)

- **DNS A/AAAA/SRV records** provide stable names for cloud services and edge gateways. Low TTLs allow failover but increase query load.
- **Kubernetes Services**: a `ClusterIP` Service gives a stable virtual IP and a DNS name (`<svc>.<namespace>.svc.cluster.local`) through CoreDNS. A *headless* Service (`clusterIP: None`) returns individual pod IPs, which suits stateful or client-side load-balanced backends. At the edge, lightweight distributions (such as K3s) bring the same mechanism to on-robot or on-premises clusters.
- **Registries** (Consul, etcd, ZooKeeper): key-value stores with health checks and leases, used for service registration and lookup.
- **gRPC**: supports DNS-based resolution and pluggable resolvers and load balancers (including xDS-based control planes).

---

### Architecture Patterns and Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="sans-serif" font-size="13">
<title>Discovery Topologies (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Discovery Topologies (svg_diagram)</text>

<g stroke="#555555" stroke-width="1.5">
<line x1="80" y1="130" x2="230" y2="130" />
<line x1="80" y1="130" x2="80" y2="260" />
<line x1="80" y1="130" x2="230" y2="260" />
<line x1="230" y1="130" x2="80" y2="260" />
<line x1="230" y1="130" x2="230" y2="260" />
<line x1="80" y1="260" x2="230" y2="260" />
</g>
<g fill="#dbeafe" stroke="#1d4ed8" stroke-width="2">
<circle cx="80" cy="130" r="22" />
<circle cx="230" cy="130" r="22" />
<circle cx="80" cy="260" r="22" />
<circle cx="230" cy="260" r="22" />
</g>
<g fill="#111111" text-anchor="middle">
<text x="80" y="135">P1</text>
<text x="230" y="135">P2</text>
<text x="80" y="265">P3</text>
<text x="230" y="265">P4</text>
<text x="155" y="318" font-weight="bold">A. Peer mesh (multicast)</text>
<text x="155" y="338">links grow as N(N-1)/2</text>
</g>

<g stroke="#555555" stroke-width="1.5">
<line x1="350" y1="110" x2="450" y2="190" />
<line x1="550" y1="110" x2="450" y2="190" />
<line x1="350" y1="270" x2="450" y2="190" />
<line x1="550" y1="270" x2="450" y2="190" />
</g>
<rect x="400" y="170" width="100" height="40" rx="6" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<g fill="#dbeafe" stroke="#1d4ed8" stroke-width="2">
<circle cx="350" cy="110" r="22" />
<circle cx="550" cy="110" r="22" />
<circle cx="350" cy="270" r="22" />
<circle cx="550" cy="270" r="22" />
</g>
<g fill="#111111" text-anchor="middle">
<text x="450" y="195">Registry</text>
<text x="350" y="115">C1</text>
<text x="550" y="115">C2</text>
<text x="350" y="275">C3</text>
<text x="550" y="275">C4</text>
<text x="450" y="318" font-weight="bold">B. Central registry / broker</text>
<text x="450" y="338">links grow as N, single point of failure</text>
</g>

<g stroke="#555555" stroke-width="1.5">
<line x1="735" y1="137" x2="765" y2="137" stroke-dasharray="5,4" />
<line x1="660" y1="260" x2="680" y2="154" />
<line x1="720" y1="260" x2="700" y2="154" />
<line x1="780" y1="260" x2="800" y2="154" />
<line x1="840" y1="260" x2="820" y2="154" />
</g>
<g fill="#fde68a" stroke="#b45309" stroke-width="2">
<rect x="655" y="120" width="80" height="34" rx="6" />
<rect x="765" y="120" width="80" height="34" rx="6" />
</g>
<g fill="#dbeafe" stroke="#1d4ed8" stroke-width="2">
<circle cx="660" cy="260" r="20" />
<circle cx="720" cy="260" r="20" />
<circle cx="780" cy="260" r="20" />
<circle cx="840" cy="260" r="20" />
</g>
<g fill="#111111" text-anchor="middle">
<text x="695" y="142">Server A</text>
<text x="805" y="142">Server B</text>
<text x="660" y="265">C1</text>
<text x="720" y="265">C2</text>
<text x="780" y="265">C3</text>
<text x="840" y="265">C4</text>
<text x="750" y="318" font-weight="bold">C. Discovery servers (redundant)</text>
<text x="750" y="338">clients keep few sessions, servers sync</text>
</g>
</svg>

| Pattern | Typical Technologies | Scalability | Fault Tolerance | Needs Multicast | Best For |
| --- | --- | --- | --- | --- | --- |
| Peer mesh | DDS simple discovery, mDNS | Low–medium | High (no central node) | Usually | Small cells, lab, development |
| Static peers | DDS initial peers, `ROS_STATIC_PEERS` | Medium | High | No | Wi-Fi, VPN, known topologies |
| Central registry | ROS 1 Master, Consul, etcd | High (lookups) | Needs replication | No | Service meshes, fleet services |
| Broker | MQTT, AMQP | High | Needs broker HA | No | Telemetry, cloud links, IoT |
| Discovery server / router | Fast DDS Discovery Server, Zenoh router, DDS Router | High | Redundant servers | Optional | Large fleets, multi-subnet |
| Static configuration | PROFINET project, EtherCAT ENI, SOME/IP static | N/A | Deterministic | No | Safety-critical, hard real-time |

```mermaid
flowchart TD
    A[Start: choose discovery strategy] --> B{Safety-rated or hard real-time cell?}
    B -- Yes --> S[Static configuration at commissioning]
    B -- No --> C{Multicast reliable on this network?}
    C -- Yes --> D{Participant count small?}
    D -- Yes --> E[Peer-to-peer multicast discovery]
    D -- No --> F[Discovery server or router-based discovery]
    C -- No --> G{Crossing WAN or NAT?}
    G -- Yes --> H[Broker or router with gateway bridges]
    G -- No --> I[Static peer list or discovery server]
```

[Inference: Deployments with dozens of participants or more commonly outgrow flat multicast discovery. The threshold depends on endpoint counts, timers, and network quality.]

#### Hybrid Boundary Pattern

A common production design uses **local multicast inside each robot or cell** and a **router or gateway at the boundary** that exposes only selected names (a whitelist) to the fleet network or cloud. This limits discovery traffic, reduces attack surface, and isolates failures.

---

### Network Infrastructure Considerations

- **IGMP snooping and querier**: switches with IGMP snooping forward multicast only to ports that joined the group. Without an active IGMP querier on the VLAN, memberships time out and discovery silently breaks. With snooping disabled, multicast is flooded to all ports.
- **Wi-Fi**: multicast and broadcast frames are typically sent at low basic data rates without per-frame acknowledgment, and some access points rate-limit or filter them. This is a frequent cause of flaky ROS 2 and DDS discovery over Wi-Fi. Prefer unicast peers or a discovery server on wireless links.
- **Containers**: Docker's default bridge network does not forward multicast between host and containers. Use `--network host`, `macvlan`/`ipvlan`, or unicast peer configuration. Kubernetes CNI plugins often do not support multicast by default.
- **VPNs and tunnels**: many do not forward multicast. Use unicast peer lists, a router/bridge, or an overlay that supports multicast.
- **Multiple NICs**: middleware may pick the wrong interface, so pin the interface in middleware configuration to avoid announcing unreachable locators.
- **Subnet boundaries**: multicast is not routed by default. TTL/hop limits and multicast routing (PIM) are required to cross subnets.
- **Time-sensitive traffic**: discovery bursts can interfere with deterministic traffic. Place discovery-heavy traffic in separate VLANs or traffic classes (for example with TSN or QoS marking).
- **IPv6**: link-local addresses need zone identifiers. Verify that your middleware and tools support your IPv6 plan before depending on it.

---

### Security Considerations

Discovery is an attractive attack surface because it is often unauthenticated by default.

| Threat | Description | Mitigation |
| --- | --- | --- |
| Enumeration / reconnaissance | Attacker learns topology, names, and types | Network segmentation, discovery scoping, protected discovery |
| Spoofed announcements | Rogue participant impersonates a service | Mutual authentication (PKI), signed discovery |
| Registry poisoning | Malicious registration of fake instances | Authenticated, authorized registration, ACLs |
| Discovery flooding / DoS | Spam of announcements exhausts resources | Rate limits, participant limits, filtering |
| mDNS exposure | Information leaks beyond intended link | Keep mDNS link-local, filter at boundaries |
| Stale-entry hijack | Lease expiry lets attacker claim identity | Identity bound to credentials rather than address |

**Specific controls:**

- **SROS 2 / DDS-Security**: provides authentication (X.509 certificates), access control (signed permissions), and cryptographic protection. DDS-Security governance documents can specify discovery protection (for example `SIGN` or `ENCRYPT` for discovery messages), which hides endpoint names and types from unauthorized listeners. ROS 2 enables it through environment variables such as `ROS_SECURITY_ENABLE`, `ROS_SECURITY_STRATEGY`, and `ROS_SECURITY_KEYSTORE`.
- **OPC UA**: application instance certificates and secure channels. Verify discovery results against trust lists before connecting.
- **MQTT**: TLS (8883), client certificates or credentials, and topic-level ACLs. Restrict who can publish to status and birth/death topics.
- **Network controls**: VLAN isolation, firewall rules limited to required UDP ranges and multicast groups, and 802.1X where available.

---

### Practical Examples

#### Example 1: ROS 2 Domain Isolation and Discovery Range

```bash
# Terminal 1 (robot)
export ROS_DOMAIN_ID=42
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
ros2 run demo_nodes_cpp talker

# Terminal 2 (operator laptop on same subnet)
export ROS_DOMAIN_ID=42
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
ros2 run demo_nodes_cpp listener
```

**Output**



```
[INFO] [talker]: Publishing: 'Hello World: 1'
[INFO] [listener]: I heard: [Hello World: 1]
```

Changing `ROS_DOMAIN_ID` on one side stops communication, since the two processes then use different discovery ports and are logically isolated. Setting `ROS_AUTOMATIC_DISCOVERY_RANGE=LOCALHOST` limits discovery to the local machine.

#### Example 2: Static Peers When Multicast Is Unavailable

```bash
export ROS_DOMAIN_ID=42
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
export ROS_STATIC_PEERS="192.168.1.20;192.168.1.21"
ros2 run demo_nodes_cpp listener
```

Behavior and support depend on the ROS 2 distribution and RMW implementation.

#### Example 3: Fast DDS Discovery Server

```bash
# On the server host (server ID 0, default port 11811)
fastdds discovery --server-id 0

# On each robot or client machine
export ROS_DISCOVERY_SERVER=192.168.1.10:11811
ros2 run demo_nodes_cpp talker

# For CLI introspection, run the tool as a super client
export ROS_SUPER_CLIENT=true
ros2 daemon stop
ros2 topic list
```

Clients maintain sessions only with the server, which relays endpoint information, so the discovery traffic no longer grows quadratically with the number of clients. Redundant servers can be listed as `ROS_DISCOVERY_SERVER="192.168.1.10:11811;192.168.1.11:11811"`, where the list position corresponds to the server ID.

#### Example 4: Cyclone DDS Unicast Peer Configuration

Set `CYCLONEDDS_URI` to a file containing:

```xml
<CycloneDDS>
  <Domain Id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="eth0"/>
      </Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <Peers>
        <Peer Address="192.168.1.10"/>
        <Peer Address="192.168.1.11"/>
      </Peers>
    </Discovery>
  </Domain>
</CycloneDDS>
```

The configuration schema differs across Cyclone DDS versions (element names, attribute capitalization). Check the reference for the version you deploy.

#### Example 5: Programmatic Graph Introspection with rclpy

```python
import rclpy
from rclpy.node import Node


class GraphWatcher(Node):
    def __init__(self):
        super().__init__("graph_watcher")
        self.create_timer(2.0, self.tick)

    def tick(self):
        nodes = self.get_node_names_and_namespaces()
        topics = self.get_topic_names_and_types()
        services = self.get_service_names_and_types()
        self.get_logger().info(f"nodes={len(nodes)} topics={len(topics)} services={len(services)}")

        for info in self.get_publishers_info_by_topic("/chatter"):
            self.get_logger().info(
                f"publisher: {info.node_namespace}/{info.node_name} "
                f"type={info.topic_type} reliability={info.qos_profile.reliability.name}"
            )


def main():
    rclpy.init()
    rclpy.spin(GraphWatcher())


if __name__ == "__main__":
    main()
```

**Output**



```
[INFO] [graph_watcher]: nodes=3 topics=4 services=22
[INFO] [graph_watcher]: publisher: //talker type=std_msgs/msg/String reliability=RELIABLE
```

#### Example 6: Waiting for Service Availability (Avoiding Startup Races)

```python
import rclpy
from rclpy.node import Node
from example_interfaces.srv import AddTwoInts


class Client(Node):
    def __init__(self):
        super().__init__("add_client")
        self.cli = self.create_client(AddTwoInts, "add_two_ints")

    def call(self, a, b):
        while not self.cli.wait_for_service(timeout_sec=1.0):
            self.get_logger().info("service not discovered yet, waiting...")
        req = AddTwoInts.Request()
        req.a, req.b = a, b
        future = self.cli.call_async(req)
        rclpy.spin_until_future_complete(self, future)
        return future.result().sum


def main():
    rclpy.init()
    node = Client()
    print(node.call(2, 3))
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

`wait_for_service` returns only after the client's endpoints have been matched with a server, so the request is not sent into a void.

#### Example 7: mDNS / DNS-SD Publishing and Browsing with Avahi

```bash
# Advertise a robot arm controller (service type _robot-arm._tcp, port 5020)
avahi-publish -s "Arm Controller 01" _robot-arm._tcp 5020 model=ur5e fw=1.4.2

# Browse from another host on the same link
avahi-browse -rt _robot-arm._tcp
```

**Output** (formatting varies by Avahi version)



```
+ eth0 IPv4 Arm Controller 01   _robot-arm._tcp   local
= eth0 IPv4 Arm Controller 01   _robot-arm._tcp   local
   hostname = [cell1-arm.local]
   address = [192.168.10.21]
   port = [5020]
   txt = ["fw=1.4.2" "model=ur5e"]
```

#### Example 8: DNS-SD in Python with the `zeroconf` Library

```python
import socket
from zeroconf import Zeroconf, ServiceInfo, ServiceBrowser, ServiceListener

TYPE = "_robot-arm._tcp.local."

# --- Service side ---
zc_pub = Zeroconf()
info = ServiceInfo(
    TYPE,
    "Arm Controller 01._robot-arm._tcp.local.",
    addresses=[socket.inet_aton("192.168.10.21")],
    port=5020,
    properties={"model": "ur5e", "fw": "1.4.2"},
    server="cell1-arm.local.",
)
zc_pub.register_service(info)


# --- Client side ---
class Listener(ServiceListener):
    def add_service(self, zc, type_, name):
        i = zc.get_service_info(type_, name)
        if i:
            print("added:", name, i.parsed_addresses(), i.port, i.properties)

    def update_service(self, zc, type_, name):
        print("updated:", name)

    def remove_service(self, zc, type_, name):
        print("removed:", name)


zc_cli = Zeroconf()
browser = ServiceBrowser(zc_cli, TYPE, Listener())

input("Press Enter to stop...\n")
zc_pub.unregister_service(info)  # sends goodbye (TTL 0)
zc_pub.close()
zc_cli.close()
```

Publishing and browsing are normally done on different hosts. Both are shown together here to keep the example compact.

#### Example 9: MQTT Presence and Capability Discovery (LWT + Retained Messages)

```python
# robot side (paho-mqtt 2.x)
import paho.mqtt.client as mqtt

ROBOT_ID = "amr-07"
STATUS = f"fleet/{ROBOT_ID}/status"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=ROBOT_ID)
client.will_set(STATUS, payload="offline", qos=1, retain=True)


def on_connect(client, userdata, flags, reason_code, properties):
    client.publish(STATUS, "online", qos=1, retain=True)
    client.publish(
        f"fleet/{ROBOT_ID}/capabilities",
        '{"payload_kg": 150, "nav": "amcl", "fw": "2.3.1"}',
        qos=1,
        retain=True,
    )


client.on_connect = on_connect
client.connect("broker.plant.local", 1883, keepalive=15)
client.loop_forever()
```

```python
# fleet manager side: discover all robots and their liveness
import paho.mqtt.client as mqtt


def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("fleet/+/status", qos=1)
    client.subscribe("fleet/+/capabilities", qos=1)


def on_message(client, userdata, msg):
    print(msg.topic, msg.payload.decode())


mgr = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="fleet-manager")
mgr.on_connect = on_connect
mgr.on_message = on_message
mgr.connect("broker.plant.local", 1883)
mgr.loop_forever()
```

**Output**



```
fleet/amr-07/status online
fleet/amr-07/capabilities {"payload_kg": 150, "nav": "amcl", "fw": "2.3.1"}
```

If the robot loses power, the broker publishes `offline` on `fleet/amr-07/status` once the keepalive window expires.

#### Example 10: Minimal Lease-Based Service Registry

```python
import threading
import time
from dataclasses import dataclass, field


@dataclass
class ServiceRecord:
    name: str
    instance_id: str
    endpoint: str
    metadata: dict = field(default_factory=dict)
    lease_s: float = 10.0
    expires_at: float = 0.0


class Registry:
    def __init__(self):
        self._records = {}
        self._lock = threading.Lock()

    def register(self, rec: ServiceRecord):
        rec.expires_at = time.monotonic() + rec.lease_s
        with self._lock:
            self._records[(rec.name, rec.instance_id)] = rec

    def heartbeat(self, name: str, instance_id: str) -> bool:
        with self._lock:
            rec = self._records.get((name, instance_id))
            if rec is None:
                return False  # caller must re-register
            rec.expires_at = time.monotonic() + rec.lease_s
            return True

    def deregister(self, name: str, instance_id: str):
        with self._lock:
            self._records.pop((name, instance_id), None)

    def lookup(self, name: str):
        now = time.monotonic()
        with self._lock:
            return [r for (n, _), r in self._records.items()
                    if n == name and r.expires_at > now]

    def reap(self):
        now = time.monotonic()
        with self._lock:
            dead = [k for k, r in self._records.items() if r.expires_at <= now]
            for k in dead:
                del self._records[k]
        return dead


if __name__ == "__main__":
    reg = Registry()
    reg.register(ServiceRecord("grasp-planner", "a1", "tcp://10.10.1.21:7000", lease_s=1.0))
    print([(r.name, r.instance_id, r.endpoint) for r in reg.lookup("grasp-planner")])
    time.sleep(1.2)  # no heartbeat, lease expires
    print(reg.lookup("grasp-planner"))
    print(reg.reap())
```

**Output**



```
[('grasp-planner', 'a1', 'tcp://10.10.1.21:7000')]
[]
[('grasp-planner', 'a1')]
```

This demonstrates the register / heartbeat / lookup / expire cycle. A production registry adds network transport, authentication, persistence, and replication (typically by using etcd or Consul).

#### Example 11: Kubernetes Headless Service for a Fleet Backend

```yaml
apiVersion: v1
kind: Service
metadata:
  name: fleet-manager
  namespace: robotics
spec:
  clusterIP: None        # headless: DNS returns pod IPs
  selector:
    app: fleet-manager
  ports:
    - name: grpc
      port: 50051
```

Clients resolve `fleet-manager.robotics.svc.cluster.local` and receive the addresses of the ready pods, enabling client-side load balancing (for example with gRPC's DNS resolver).

---

### Testing and Troubleshooting

| Symptom | Likely Cause | Diagnostic |
| --- | --- | --- |
| Nodes visible on one host but not another | Different `ROS_DOMAIN_ID`, multicast blocked, firewall, wrong NIC | `printenv |
| Works on Ethernet, fails on Wi-Fi | Multicast filtered or sent at low rate | Switch to static peers or a discovery server |
| Discovery works briefly, then drops | Missing IGMP querier, lease too short, lossy link | `cat /proc/net/igmp`, check switch querier, increase lease |
| Topics listed but no data flows | Discovery succeeded, data-plane ports blocked, or QoS incompatibility | `ros2 topic info -v <topic>`, firewall review, compare QoS |
| Stale nodes in `ros2 node list` | Cached daemon, lease not yet expired | `ros2 daemon stop`, wait for lease timeout |
| Container cannot see host nodes | Bridge networking without multicast | Use host networking or unicast peers |
| Startup slow with many nodes | Discovery storm | Discovery server, static endpoints, reduced announce rate |
| mDNS name not resolving | `.local` resolution disabled, firewall on UDP 5353, other subnet | `avahi-browse -a`, `resolvectl status`, packet capture |

**Useful tools:**

- `tcpdump -i eth0 'udp port 7400'` or Wireshark with the `rtps` display filter to observe SPDP/SEDP.
- `ip maddr` and `cat /proc/net/igmp` to inspect multicast group membership.
- `ss -ulpn` to see which UDP ports processes have bound.
- `ros2 doctor --report` for a summary of network and middleware configuration.
- `avahi-browse -art` for a complete mDNS service listing.

---

### Design Guidelines and Anti-Patterns

**Guidelines**

1. **Decide per network segment**: multicast inside a wired cell, unicast or server-based discovery on wireless, brokers or routers toward the cloud.
2. **Name by role, not by address**: use hierarchical namespaces for robots, cells, and subsystems, and avoid hostnames or IPs in application code.
3. **Use leases with explicit tuning**: choose announcement periods and lease durations from your acceptable failure-detection time and network loss characteristics.
4. **Prefer static configuration where safety or determinism demands it**: scan and verify identities at commissioning, then lock.
5. **Scope discovery**: use domain IDs, namespaces, VLANs, and discovery ranges to limit who sees what.
6. **Protect discovery**: enable authenticated, signed discovery traffic in production.
7. **Handle the race**: design for discovery latency (wait for matches, durable QoS for late joiners, retry with backoff).
8. **Make liveness observable**: expose heartbeat/health information to operators, and log discovery events (join, leave, mismatch).
9. **Plan addresses early**: reserve ranges per role, document them, and keep a single source of truth (an IPAM tool or repository).
10. **Test failure modes**: unplug cables, kill the registry, partition the network, roam Wi-Fi, and observe behavior.

**Anti-Patterns**

- Hard-coded IP addresses scattered in code and launch files.
- Relying on multicast across Wi-Fi, VPNs, or containers without verification.
- A single non-redundant registry, broker, or discovery server for safety-relevant functions.
- Identical node or robot names across units (name collisions cause ambiguous graphs).
- Default domain ID 0 on shared networks, which leads to accidental cross-talk between teams or robots.
- Treating discovery success as proof of compatibility (QoS and type mismatches can still block data).
- Leaving discovery unauthenticated on production networks.

---

**Conclusion**

Addressing and service discovery determine how a robotic system is wired together at runtime. Addressing supplies stable identities, meaningful names, and reachable locators across layers from CAN node IDs to DDS topic names. Discovery turns those names into live, verified connections and tracks their health. Peer-to-peer multicast offers zero-configuration convenience for small wired systems. Discovery servers, routers, brokers, and registries scale to large fleets and heterogeneous networks. Static, commissioned configurations provide determinism where safety and real-time guarantees are required. Sound architectures combine these patterns per network segment and secure, observe, and test them deliberately.

**Related Topics**

- DDS QoS policies and compatibility rules (reliability, durability, liveliness, deadline)
- DDS-Security and SROS 2 (keystores, governance, permissions)
- ROS 2 middleware (RMW) selection and tuning (Fast DDS, Cyclone DDS, Zenoh)
- DDS Router, domain bridges, and zenoh-bridge for multi-network systems
- OPC UA information modeling, security policies, and GDS certificate management
- Time-Sensitive Networking (TSN) and traffic shaping for mixed-criticality networks
- Industrial network segmentation (IEC 62443 zones and conduits)
- Fleet management and Open-RMF-style multi-robot coordination
- Kubernetes/K3s at the edge and service mesh patterns for robotics backends
- Sparkplug B state management and MQTT high-availability brokers
- Network observability: packet capture, graph monitoring, and health dashboards