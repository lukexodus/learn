## Middleware Selection (Fast DDS, Cyclone DDS, Connext, Zenoh)


### Scope and Motivation

The middleware is the layer that discovers peers, serializes messages, moves bytes between processes and machines, and enforces Quality of Service (QoS). In ROS 2 it is a pluggable component. The same application code can run on different middleware implementations, but latency, CPU use, discovery behavior, network robustness, tooling, security, licensing, and support differ substantially between them.

Because the choice is made through configuration rather than code, it is easy to postpone. That is risky: robots deployed on shared Wi-Fi, in containers, or in multi-robot fleets are often the first to expose discovery storms, fragmentation loss, or QoS mismatches.

This reference covers:

- How ROS 2 abstracts the middleware (`rmw`) and which implementations are supported
- Profiles of Fast DDS, Cyclone DDS, RTI Connext DDS, and Zenoh
- Architectural differences between brokerless DDS and router-based Zenoh
- Selection criteria, a decision framework, and a weighted-scoring method
- Configuration, benchmarking, and troubleshooting techniques
- Writing middleware-agnostic code and testing across implementations
- Anti-patterns and a review checklist

Support tiers, default settings, version numbers, and configuration keys change between ROS 2 distributions and middleware releases. Verify against the documentation for the distribution you deploy. Performance statements are workload-dependent, so measure on your own hardware and network.

### Core Terminology

| Term | Definition |
| --- | --- |
| RMW | ROS Middleware interface, the C API (`rmw`) that `rcl` and `rclcpp`/`rclpy` call. Each middleware provides an RMW implementation package. |
| DDS | Data Distribution Service, an OMG standard for data-centric publish/subscribe with a rich QoS model. |
| RTPS | Real-Time Publish-Subscribe protocol, the DDS interoperability wire protocol. |
| Participant | A DDS entity representing a communicating context, typically one per ROS 2 context (process). |
| SPDP / SEDP | Simple Participant Discovery Protocol and Simple Endpoint Discovery Protocol, the default DDS discovery mechanisms (multicast announcements plus unicast endpoint exchange). |
| Discovery Server | A centralized discovery mode (notably in Fast DDS) in which participants contact a server instead of announcing to everyone. |
| Zenoh | A non-DDS protocol and implementation unifying pub/sub, queries, and storage, with routers and peers. |
| Zenoh router (`zenohd`) | A Zenoh node that forwards traffic and gossips discovery information. In `rmw_zenoh`, it provides discovery between nodes. |
| Key expression | The Zenoh namespace string that topics and services are mapped onto. |
| Shared memory (SHM) | Same-host transport that avoids copying data through the network stack. |
| Loaned message | An API that lends a middleware-owned buffer to the publisher to enable zero-copy on supporting RMW implementations. |
| Plain (fixed-size) type | A message type with no strings or variable-length sequences, usually a requirement for zero-copy paths. |
| QoS profile | Reliability, durability, history, depth, deadline, lifespan, and liveliness settings that a publisher and subscriber must make compatible. |
| Support tier | The ROS 2 designation (Tier 1 to 3) describing the level of testing and maintenance commitment for a platform or middleware. |

### The ROS 2 Middleware Stack

```mermaid
flowchart TD
    APP["Application nodes: rclcpp, rclpy"] --> RCL["rcl: client library core"]
    RCL --> RMW["rmw: middleware abstraction API"]
    RMW --> FRTPS["rmw_fastrtps_cpp"]
    RMW --> CYC["rmw_cyclonedds_cpp"]
    RMW --> CON["rmw_connextdds"]
    RMW --> ZEN["rmw_zenoh_cpp"]
    FRTPS --> FDDS["eProsima Fast DDS"]
    CYC --> CDDS["Eclipse Cyclone DDS"]
    CON --> RTI["RTI Connext DDS"]
    ZEN --> ZC["Zenoh via zenoh-cpp and zenoh-c"]
    FDDS --> NET["UDP, TCP, shared memory"]
    CDDS --> NET
    RTI --> NET
    ZC --> NET2["TCP, UDP, QUIC, shared memory"]
```

Selection is made by the `RMW_IMPLEMENTATION` environment variable (a package name such as `rmw_cyclonedds_cpp`). It is read per process, so different processes in one workspace can use different implementations. Mixing them in one system requires care (see the interoperability section).

### Support Status and Defaults

- In ROS 2 Lyrical Luth (released May 2026), the default middleware is `rmw_fastrtps_cpp`. The default middleware in ROS Lyrical is rmw_fastrtps_cpp, and a Tier 1 middleware on a Tier 2 platform only receives Tier 2 support. [ros](https://docs.ros.org/en/jazzy/Releases/lyrical/supported-platforms.html)
- Lyrical lists rmw_fastrtps_cpp, rmw_connextdds (all architectures except arm64), rmw_cyclonedds_cpp, and rmw_zenoh_cpp as Tier 1, while rmw_fastrtps_dynamic_cpp is Tier 2. [ros](https://docs.ros.org/en/jazzy/Releases/lyrical/supported-platforms.html)
- The versions listed at release were Connext 7.7.0, Cyclone DDS 11.0.x, Fast DDS 3.6.x, and Zenoh 1.8.0. The documentation notes that these capture the first-release versions and are not updated as dependencies move forward. [ros](https://docs.ros.org/en/jazzy/Releases/lyrical/supported-platforms.html)
- If several RMW packages are installed, Fast DDS is chosen as the default when present. Otherwise the selection follows alphabetical order of package identifiers, so rmw_connextdds would win over rmw_cyclonedds_cpp. Always set `RMW_IMPLEMENTATION` explicitly in deployments so installing an extra package never changes behavior silently. [ros](https://docs.ros.org/en/kilted/Concepts/Intermediate/About-Different-Middleware-Vendors.html)
- Binary releases ship Fast DDS ready to use, while Cyclone DDS, Connext, and GurumDDS are enabled by installing additional packages without rebuilding. Connext also requires a separate Connext installation and license acceptance [Unverified: exact installation flow depends on distribution and package source]. [ros](https://docs.ros.org/en/kilted/Concepts/Intermediate/About-Different-Middleware-Vendors.html)
- Zenoh is supported as a non-DDS RMW implementation. [ros](https://docs.ros.org/en/rolling/Installation/RMW-Implementations.html)
- Earlier distributions have different tiers and available versions. Consult REP 2000 and the platform support page for the distribution you target.

### Candidate Profiles

#### eProsima Fast DDS (`rmw_fastrtps_cpp`)

| Aspect | Notes |
| --- | --- |
| Role in ROS 2 | The default RMW for many releases. Lyrical continues this and adds Native Buffers support to the Fast DDS RMW, aimed at efficient accelerated-memory and GPU workflows. |
| License | Apache 2.0 [Inference: from upstream project licensing; verify for your version]. |
| Discovery | Simple (multicast) discovery by default, plus Discovery Server and static-peer options. |
| Local transport | Built-in shared-memory transport and a data-sharing mechanism for plain types; UDP and TCP for networking. |
| Configuration | XML profiles referenced by environment variable. The variable was `FASTRTPS_DEFAULT_PROFILES_FILE` in 2.x and `FASTDDS_DEFAULT_PROFILES_FILE` in 3.x [Unverified: confirm for your version]. `RMW_FASTRTPS_USE_QOS_FROM_XML` lets XML QoS override ROS QoS. |
| Variants | `rmw_fastrtps_cpp` uses compile-time type support. `rmw_fastrtps_dynamic_cpp` (Tier 2 in Lyrical) uses runtime type introspection. |
| Strengths | Default and broadest user base, mature Discovery Server for large systems, extensive documentation, commercial support available from the vendor. |
| Typical pain points | Configuration surface is large, behavior with default SHM and UDP on constrained or containerized hosts needs attention, and some settings changed between major versions. [openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-and-11-years-of-fast-dds-as-ros-2-default-middleware/55062) |

#### Eclipse Cyclone DDS (`rmw_cyclonedds_cpp`)

| Aspect | Notes |
| --- | --- |
| Role | Lightweight DDS implementation maintained under the Eclipse Foundation. Eclipse offers both Cyclone DDS and Zenoh. |
| License | Eclipse Public License 2.0 / Eclipse Distribution License 1.0 [Inference: from upstream project licensing]. |
| Discovery | Standard SPDP/SEDP, with optional unicast peer lists when multicast is unavailable. |
| Local transport | UDP loopback by default; shared memory is available through an iceoryx-based integration that needs extra setup and whose requirements depend on the version [Unverified]. |
| Configuration | A single XML document supplied inline or by path through `CYCLONEDDS_URI`. |
| Strengths | Compact configuration, small footprint, predictable behavior, and frequent adoption as the alternative RMW when Fast DDS misbehaves on a given network. |
| Typical pain points | Large messages may require OS socket-buffer tuning, and some QoS or introspection features have lagged other implementations at times [Unverified: check the current QoS support matrix]. [ros](https://docs.ros.org/en/kilted/Concepts/Intermediate/About-Different-Middleware-Vendors.html) |

#### RTI Connext DDS (`rmw_connextdds`)

| Aspect | Notes |
| --- | --- |
| Role | Commercial DDS implementation from RTI, with a long record in aerospace, defense, medical, and automotive systems. |
| License | Commercial product with its own licensing terms. The RMW package is open source but depends on the Connext installation. Confirm current terms with RTI. |
| Support | Tier 1 in Lyrical on all architectures except arm64. |
| Discovery | Standard DDS discovery plus RTI services for scaling and for WAN or cloud scenarios, sold or distributed separately [Unverified: product packaging varies]. |
| Local transport | Shared-memory transport, plus zero-copy features for plain or flat data types in the commercial product [Unverified: confirm support in the ROS RMW layer for your version]. |
| Configuration | XML QoS profiles, with `NDDS_QOS_PROFILES` as the typical variable. |
| Strengths | Commercial support with SLAs, advanced tooling (monitoring, administration, recording), broad QoS coverage, and a path to safety-certified products. |
| Typical pain points | Licensing and installation overhead, an arm64 Tier 1 gap in Lyrical, and a smaller community use in typical open ROS projects. [ros](https://docs.ros.org/en/jazzy/Releases/lyrical/supported-platforms.html) |

A safety-certified Connext product line exists, but it is a distinct product from the professional edition that `rmw_connextdds` uses [Unverified: verify certification scope, standards, and ROS integration directly with RTI]. Treat any claim of "certified ROS 2 middleware" as requiring a documented evidence package.

#### Eclipse Zenoh (`rmw_zenoh_cpp`)

| Aspect | Notes |
| --- | --- |
| Role | A non-DDS protocol designed for efficient pub/sub, queries, and storage across devices, edge, and cloud. `rmw_zenoh` maps ROS 2 graph concepts onto Zenoh key expressions and liveliness information. |
| License | Dual EPL 2.0 / Apache 2.0 [Inference: from upstream project licensing]. |
| Support | Tier 1 in Lyrical on all architectures. |
| Discovery | A Zenoh router must be running for nodes to discover each other, because multicast discovery is disabled by default in the node session config. Start it with `ros2 run rmw_zenoh_cpp rmw_zenohd`. |
| Local transport | Zenoh shared memory applies implicitly to messages passing through, not only those built with the loaned message API, and falls back to network transport if a shared-memory write fails. |
| Configuration | JSON5 session and router configs. Environment variables `ZENOH_SESSION_CONFIG_URI`, `ZENOH_ROUTER_CONFIG_URI`, and `ZENOH_CONFIG_OVERRIDE` apply. Pointing a URI variable at a file replaces the default configuration, so start from a copy of the default file to keep recommended values. |
| Security | `zenoh_security_tools` generates per-node Zenoh configs from an `sros2` keystore and a router configuration. Zenoh uses TLS-based transports and access-control rules rather than DDS-Security. |
| Strengths | Routed topology suits Wi-Fi, WAN, NAT traversal, and cloud connectivity without multicast. Router-mediated discovery avoids the participant-to-participant discovery traffic of DDS. |
| Typical pain points | An extra process (the router) to deploy, supervise, and secure. QoS coverage and some DDS-style features differ from DDS vendors [Unverified: check the RMW's QoS support list]. It does not natively interoperate with DDS nodes, so bridging is needed in mixed systems. SHM and remote subscribers have had reported issues in some configurations, such as the report titled "Remote topic echo fails with default config when shared memory is enabled" in the `rmw_zenoh` issue tracker, so test that combination explicitly. [Lyrical Luth Supported Platforms — ROS 2 Documentation: Jazzy documentation +4](https://docs.ros.org/en/jazzy/Releases/lyrical/supported-platforms.html) |

### Architecture: Brokerless DDS versus Routed Zenoh

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img" aria-label="DDS peer-to-peer versus Zenoh routed topology (svg_diagram)">
<title>DDS Peer-to-Peer versus Zenoh Routed Topology (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">DDS Peer-to-Peer versus Zenoh Routed Topology (svg_diagram)</text>
<rect x="20" y="44" width="360" height="270" rx="8" fill="#eff6ff" stroke="#1e40af" />
<text x="200" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">DDS: brokerless, discovery between peers</text>
<circle cx="90" cy="130" r="26" fill="#bfdbfe" stroke="#1e40af" />
<text x="90" y="134" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node A</text>
<circle cx="310" cy="130" r="26" fill="#bfdbfe" stroke="#1e40af" />
<text x="310" y="134" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node B</text>
<circle cx="90" cy="250" r="26" fill="#bfdbfe" stroke="#1e40af" />
<text x="90" y="254" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node C</text>
<circle cx="310" cy="250" r="26" fill="#bfdbfe" stroke="#1e40af" />
<text x="310" y="254" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node D</text>
<line x1="116" y1="130" x2="284" y2="130" stroke="#374151" stroke-width="1.5" />
<line x1="116" y1="250" x2="284" y2="250" stroke="#374151" stroke-width="1.5" />
<line x1="90" y1="156" x2="90" y2="224" stroke="#374151" stroke-width="1.5" />
<line x1="310" y1="156" x2="310" y2="224" stroke="#374151" stroke-width="1.5" />
<line x1="110" y1="150" x2="290" y2="232" stroke="#374151" stroke-width="1.5" />
<line x1="290" y1="150" x2="110" y2="232" stroke="#374151" stroke-width="1.5" />
<text x="200" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">N participants give N(N-1)/2 discovery pairs</text>
<rect x="420" y="44" width="360" height="270" rx="8" fill="#f0fdf4" stroke="#166534" />
<text x="600" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Zenoh: nodes connect to a router</text>
<rect x="540" y="150" width="120" height="50" rx="8" fill="#bbf7d0" stroke="#166534" />
<text x="600" y="171" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Zenoh router</text>
<text x="600" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">(rmw_zenohd)</text>
<circle cx="480" cy="110" r="24" fill="#d1fae5" stroke="#166534" />
<text x="480" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node A</text>
<circle cx="720" cy="110" r="24" fill="#d1fae5" stroke="#166534" />
<text x="720" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node B</text>
<circle cx="480" cy="260" r="24" fill="#d1fae5" stroke="#166534" />
<text x="480" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node C</text>
<circle cx="720" cy="260" r="24" fill="#d1fae5" stroke="#166534" />
<text x="720" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Node D</text>
<line x1="500" y1="124" x2="545" y2="152" stroke="#374151" stroke-width="1.5" />
<line x1="700" y1="124" x2="655" y2="152" stroke="#374151" stroke-width="1.5" />
<line x1="500" y1="246" x2="545" y2="198" stroke="#374151" stroke-width="1.5" />
<line x1="700" y1="246" x2="655" y2="198" stroke="#374151" stroke-width="1.5" />
<text x="600" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">N sessions give N router links (peer links optional)</text>
<text x="400" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Data paths may still be direct or shared-memory depending on configuration</text>
</svg>

#### Discovery Scaling

With default DDS discovery, each participant announces itself and endpoint information is exchanged pairwise. The number of participant pairs for $N$ participants is:

$$P(N) = \frac{N(N-1)}{2}$$

**Example**

A robot runs 30 ROS processes (one participant each), giving $P(30) = 435$ pairs. A fleet of five such robots on one shared network and domain gives $N = 150$ participants and $P(150) = 11{,}175$ pairs. Each pair exchanges endpoint descriptions for every publisher and subscriber.

**Output**

The cost grows quadratically with participants, which is why unconstrained multicast discovery on a shared Wi-Fi network degrades as fleets grow. Mitigations include distinct `ROS_DOMAIN_ID` values per robot, restricting discovery to localhost or subnet, a Discovery Server, unicast peers, or a routed middleware. A routed design reduces the cross-product but moves load and risk to the router, so the router must be sized and supervised.

### Comparison Matrix

| Criterion | Fast DDS | Cyclone DDS | Connext | Zenoh |
| --- | --- | --- | --- | --- |
| ROS RMW package | `rmw_fastrtps_cpp` | `rmw_cyclonedds_cpp` | `rmw_connextdds` | `rmw_zenoh_cpp` |
| Protocol family | DDS/RTPS | DDS/RTPS | DDS/RTPS | Zenoh protocol |
| Lyrical support | Tier 1, default | Tier 1 | Tier 1 (not arm64) | Tier 1 |
| License model | Open source | Open source | Commercial | Open source |
| Default discovery | Multicast SPDP/SEDP | Multicast SPDP/SEDP | Multicast SPDP/SEDP | Router and gossip |
| Discovery at scale | Discovery Server, static peers | Unicast peers | RTI discovery services | Router topology |
| Same-host zero-copy path | SHM and data sharing | iceoryx integration | SHMEM, zero-copy features | Zenoh SHM |
| WAN or NAT friendliness | Needs TCP, server, or tunnels | Needs peers or tunnels | Needs additional services | Designed for routed links |
| Config format | XML profiles | XML | XML QoS profiles | JSON5 |
| Security model | DDS-Security via SROS2 | DDS-Security via SROS2 | DDS-Security via SROS2 | TLS and access control via tooling |
| Commercial support | Available from vendor | Available from vendor ecosystem | Core business model | Available from vendor ecosystem |
| Native DDS interop | Yes (RTPS) | Yes (RTPS) | Yes (RTPS) | No (bridge needed) |

The table summarizes tendencies, not guarantees. Capabilities depend on the specific middleware and ROS version, and DDS security support in each RMW depends on how the binaries were built [Unverified].

### Selection Criteria

#### Network Topology and Discovery

- **Single machine or wired LAN:** all four work. Prefer the one with the most operational familiarity, and prioritize SHM behavior and local latency.
- **Wi-Fi and lossy links:** large UDP messages fragment, and multicast over Wi-Fi is often rate-limited by access points. Evaluate reliability tuning, TCP options, or a routed design.
- **Multi-robot fleets on one network:** isolate with `ROS_DOMAIN_ID`, restrict discovery range, use a Discovery Server or unicast peers, or use routers.
- **WAN, VPN, NAT, cloud dashboards:** a router-based design is the most natural fit. DDS deployments typically add a tunnel, a bridge, or vendor routing services.
- **Containers:** multicast across container networks and shared memory across container boundaries need explicit setup. For Zenoh shared memory, run containers with the host IPC namespace, which removes isolation from host processes also using shared memory. Fast DDS and other SHM-capable stacks have analogous requirements for sharing `/dev/shm`. [github](https://github.com/ros2/rmw_zenoh)

Related ROS 2 discovery controls (available in recent distributions for DDS-based RMW implementations):

| Variable | Effect |
| --- | --- |
| `ROS_DOMAIN_ID` | Partitions the graph. Values 0 to 101 are the commonly recommended portable range. |
| `ROS_AUTOMATIC_DISCOVERY_RANGE` | `SUBNET`, `LOCALHOST`, `OFF`, or `SYSTEM_DEFAULT` |
| `ROS_STATIC_PEERS` | Semicolon-separated list of peer addresses to contact when automatic discovery is off or limited |

These replaced the older `ROS_LOCALHOST_ONLY`. Whether and how each RMW honors them varies, and `rmw_zenoh` uses its own router configuration [Unverified: confirm per RMW].

#### Performance and Resource Use

Relevant metrics:

- **Latency percentiles** (p50, p99, p99.9), not just the mean. Control loops care about the tail.
- **Throughput** for large payloads (images, point clouds, maps).
- **CPU and memory** per process and per participant, especially on small embedded computers.
- **Discovery time** after startup and after reconnect.
- **Behavior under loss and jitter** (packet loss, Wi-Fi roaming).

A first-order bandwidth estimate for unicast delivery is:

$$B = f \cdot S \cdot N_{\text{sub}}$$

where $f$ is the publish rate, $S$ the serialized message size, and $N_{\text{sub}}$ the number of remote subscribers. Multicast, routing fan-out, and shared memory change this relationship.

**Example**

A 2 MB point cloud at 10 Hz with 3 remote subscribers gives $B = 2\times10^6 \cdot 10 \cdot 3 = 60$ MB/s, or 480 Mbit/s before protocol overhead.

**Output**

That load can exceed what a typical Wi-Fi link sustains. No middleware choice fixes it. Reduce the payload (downsample, crop, compress), subscribe on the robot, or share data through an aggregating node.

Another practical bound is how long a subscriber can stall before a keep-last queue of depth $d$ overflows at rate $f$:

$$t_{\text{stall}} = \frac{d}{f}$$

For $d = 10$ and $f = 100$ Hz, this is 0.1 s. Longer stalls drop samples under keep-last history, even with reliable QoS.

To estimate a quantile $q$ with reasonable confidence, collect enough samples that the tail holds several observations. A rough rule is $n \geq 10/(1-q)$, so p99.9 needs on the order of $10{,}000$ samples.

#### QoS Coverage

ROS 2 expresses reliability, durability, history, depth, deadline, lifespan, liveliness, and related policies. DDS implementations map them natively. Non-DDS implementations emulate or omit some of them.

- List the QoS policies and QoS events your system uses (for example `transient_local` for latched data, deadline events for stale-sensor detection, liveliness for watchdogs).
- Verify that each is implemented, tested, and behaves compatibly in the candidate RMW. Do not assume parity.
- Write explicit QoS in code and check compatibility with `ros2 topic info --verbose`, which prints the QoS of each endpoint.

#### Local Transport: Shared Memory and Zero-Copy

- Same-host large-message traffic benefits from shared memory. The exact path varies: Fast DDS offers SHM and data sharing, Cyclone DDS integrates with iceoryx, Connext offers its own SHMEM and zero-copy features, and Zenoh uses its SHM subsystem.
- Zero-copy through loaned messages usually requires plain fixed-size types. Variable-length messages generally take a serialization path.
- `rmw_zenoh` allocates a shared-memory segment per node when SHM is enabled. Enable it with the `transport/shared_memory/enabled` key on all sessions and the router. The default segment is 48 MiB per node, adjustable with `ZENOH_SHM_ALLOC_SIZE`, and the memory is pre-committed at startup, so insufficient `/dev/shm` makes a process fail. [github](https://github.com/ros2/rmw_zenoh/tree/jazzy)
- Check `/dev/shm` size in containers, and watch for stale segments after crashes.

#### Real-Time Behavior

- No ROS 2 RMW is a hard real-time transport by default. Dynamic allocation, internal threads, and general-purpose OS scheduling all contribute jitter.
- For soft real-time control loops, isolate the loop in one process, avoid middleware calls in the critical section, preallocate, lock memory, set thread priorities and CPU affinity, and keep control-loop data off the network.
- Look for configuration of middleware thread priorities (available in some Fast DDS 3.x settings and similar knobs elsewhere) and bounded or fixed-size message types [Unverified: confirm settings for your version].
- Where hard guarantees are required, the control path should live outside ROS 2 entirely.

#### Security

| Mechanism | Used by | Notes |
| --- | --- | --- |
| DDS-Security (SROS2) | Fast DDS, Cyclone DDS, Connext | Authentication, access control, and encryption configured through keystores. Support in a given binary depends on build options and vendor plugins. |
| TLS and ACL via Zenoh | `rmw_zenoh_cpp` | Router and session configs with certificates and access-control rules. Tooling generates per-node configs from a keystore, as noted above. |
| Network-level controls | All | VPNs, segmentation, firewalls, and restricting discovery |

Security configuration multiplies the testing burden, so test the secured configuration, not just the open one. A router in a Zenoh deployment is a security-relevant component that needs its own hardening.

#### Support, Licensing, and Safety

- Decide whether commercial support with SLAs is required. All four ecosystems have vendors, but Connext is built around that model.
- Licensing of Connext differs from the open-source options. Check redistribution rights for products you ship.
- For safety-related products, the ROS 2 stack and its middleware are not certified safety software by default, so protective functions belong in certified safety-rated components, with the middleware used for non-safety communication.

#### Platform, Architecture, and Distribution Fit

- Check the target distribution's tier list for each middleware on your OS and CPU architecture. Lyrical shows Connext without Tier 1 support on arm64. [ros](https://docs.ros.org/en/jazzy/Releases/lyrical/supported-platforms.html)
- Match middleware versions to what the distribution packages. Overriding with a custom build adds a maintenance burden.
- LTS strategy matters: pick the middleware that your chosen distribution supports through its support window.

#### Tooling and Debuggability

| Need | Common tools |
| --- | --- |
| Graph and QoS inspection | `ros2 topic info --verbose`, `ros2 node info`, `ros2 doctor --report` |
| Network packet analysis | Wireshark (RTPS dissector for DDS), `tcpdump` |
| Discovery debugging | Vendor tools, `ros2 multicast send/receive`, logging flags |
| Vendor GUIs | RTI Admin Console and Monitor, Fast DDS Monitor, Zenoh admin space and tooling |
| Tracing | `ros2_tracing` (LTTng) |

Tool maturity and the team's existing expertise are legitimate selection criteria.

#### Interoperability and Mixed Deployments

- DDS implementations speak RTPS, so cross-vendor communication often works for basic topics. Differences in QoS defaults, extensions, large-message handling, and type-hash handling can break specific cases, so test the exact topology.
- Zenoh nodes do not talk directly to DDS nodes. A bridge process is required if both appear in one system [Unverified: verify the current bridge project and its ROS 2 distribution support].
- A single process uses one RMW. Plan boundaries between sub-systems that use different middleware as explicit gateway nodes or bridges with clear ownership.
- Fleet-wide consistency usually beats per-node optimization. Choose one default and justify any exceptions.

### Decision Framework

#### Flow

```mermaid
flowchart TD
    A["Collect requirements: topology, QoS, latency, security, support, platform"] --> B{"Hard constraints?"}
    B -->|"commercial SLA or certified product path"| C["Shortlist Connext, validate with RTI"]
    B -->|"no multicast, WAN, NAT, cloud links"| D["Shortlist Zenoh, or DDS plus tunnel or bridge"]
    B -->|"constrained CPU or simple config priority"| E["Shortlist Cyclone DDS and Fast DDS"]
    B -->|"none"| F["Start with the distribution default Fast DDS"]
    C --> G["Weighted scoring of shortlist"]
    D --> G
    E --> G
    F --> G
    G --> H["Benchmark on target hardware and network"]
    H --> I{"Meets requirements?"}
    I -->|"no"| J["Tune, or move to next candidate"]
    J --> H
    I -->|"yes"| K["Pin versions, set RMW_IMPLEMENTATION explicitly, add CI matrix"]
```

#### Weighted Scoring

Gate on hard requirements first (platform support, licensing, required QoS, security model). Then score the survivors. With weights $w_i$ for criteria $i$ and scores $s_{ij}$ for candidate $j$:

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}, \qquad \sum_{i=1}^{n} w_i = 1$$

Test sensitivity by perturbing weights and scores. If small changes flip the ranking, the decision is not yet supported by the evidence and the measured benchmark should decide.

**Example**

A fleet of mobile robots runs onboard compute and streams telemetry over Wi-Fi to a cloud dashboard. The team assigns weights: network robustness 0.30, local latency and CPU 0.20, QoS coverage 0.10, tooling and support 0.15, operational simplicity 0.15, security 0.10. Illustrative scores from 1 to 5 (opinions, not measurements):

| Criterion (weight) | Fast DDS | Cyclone DDS | Connext | Zenoh |
| --- | --- | --- | --- | --- |
| Network robustness (0.30) | 3 | 3 | 3 | 5 |
| Local latency and CPU (0.20) | 4 | 4 | 4 | 4 |
| QoS coverage (0.10) | 5 | 4 | 5 | 3 |
| Tooling and support (0.15) | 4 | 4 | 5 | 3 |
| Operational simplicity (0.15) | 4 | 4 | 2 | 3 |
| Security (0.10) | 4 | 4 | 4 | 4 |

**Output**

| Candidate | Weighted score |
| --- | --- |
| Zenoh | 3.90 |
| Fast DDS | 3.80 |
| Cyclone DDS | 3.70 |
| Connext | 3.65 |

The spread is 0.25 points, well within the uncertainty of the scores. The result tells the team to benchmark Zenoh and Fast DDS (with Discovery Server or static peers) on the real Wi-Fi network, and to check that required QoS policies work in `rmw_zenoh`, before committing.

### Configuration Reference

#### Installing and Selecting an RMW

```bash
# Install alternatives (package names follow ros-<distro>-<package>)
sudo apt install ros-<distro>-rmw-cyclonedds-cpp
sudo apt install ros-<distro>-rmw-zenoh-cpp
sudo apt install ros-<distro>-rmw-connextdds   # needs a Connext installation

# Select per shell or per process
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

# After changing implementation, stop the old daemon and verify
ros2 daemon stop
ros2 doctor --report | grep -i middleware
```

Set the variable in a launch file, service unit, container environment, or deployment configuration, not in individual developers' shell profiles.

```python
# launch snippet: force a middleware for the launched processes
from launch import LaunchDescription
from launch.actions import SetEnvironmentVariable

def generate_launch_description():
    return LaunchDescription([
        SetEnvironmentVariable("RMW_IMPLEMENTATION", "rmw_cyclonedds_cpp"),
        # ... nodes ...
    ])
```

#### Environment Variable Summary

| Variable | Applies to | Purpose |
| --- | --- | --- |
| `RMW_IMPLEMENTATION` | All | Select the RMW package |
| `ROS_DOMAIN_ID` | DDS RMW implementations | Partition the graph [Unverified: confirm domain mapping for `rmw_zenoh`] |
| `ROS_AUTOMATIC_DISCOVERY_RANGE`, `ROS_STATIC_PEERS` | DDS RMW implementations | Limit and seed discovery |
| `FASTDDS_DEFAULT_PROFILES_FILE` (3.x) or `FASTRTPS_DEFAULT_PROFILES_FILE` (2.x) | Fast DDS | XML profile path |
| `RMW_FASTRTPS_USE_QOS_FROM_XML` | `rmw_fastrtps_cpp` | Prefer XML QoS over ROS QoS |
| `RMW_FASTRTPS_PUBLICATION_MODE` | `rmw_fastrtps_cpp` | Synchronous or asynchronous publication. The default depends on version. |
| `ROS_DISCOVERY_SERVER` | Fast DDS | Server address list for Discovery Server mode |
| `CYCLONEDDS_URI` | Cyclone DDS | XML configuration, inline or file path |
| `NDDS_QOS_PROFILES` | Connext | XML QoS profile file list |
| `ZENOH_ROUTER_CONFIG_URI`, `ZENOH_SESSION_CONFIG_URI` | `rmw_zenoh_cpp` | Replace router or session config |
| `ZENOH_CONFIG_OVERRIDE` | `rmw_zenoh_cpp` | Override individual config keys, applied after the config URI |
| `ZENOH_SHM_ALLOC_SIZE` | `rmw_zenoh_cpp` | Per-node shared-memory segment size |
| `ZENOH_ROUTER_CHECK_ATTEMPTS` | `rmw_zenoh_cpp` | How many times to check for a router at startup. Unset or 0 waits indefinitely, and a negative value skips the check. |

#### Fast DDS: Unicast Peers Without Built-in Transports

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<profiles xmlns="http://www.eprosima.com">
  <transport_descriptors>
    <transport_descriptor>
      <transport_id>udp_only</transport_id>
      <type>UDPv4</type>
    </transport_descriptor>
  </transport_descriptors>

  <participant profile_name="udp_unicast" is_default_profile="true">
    <rtps>
      <useBuiltinTransports>false</useBuiltinTransports>
      <userTransports>
        <transport_id>udp_only</transport_id>
      </userTransports>
      <builtin>
        <initialPeersList>
          <locator>
            <udpv4><address>192.168.1.20</address></udpv4>
          </locator>
        </initialPeersList>
      </builtin>
    </rtps>
  </participant>
</profiles>
```

Disabling built-in transports also removes shared memory, which is useful as a diagnostic step but costs same-host performance. Element names and defaults may vary across Fast DDS major versions.

#### Fast DDS: Discovery Server

```bash
# Server host
fastdds discovery --server-id 0

# Clients (ROS 2 nodes)
export ROS_DISCOVERY_SERVER=192.168.1.10:11811
ros2 run demo_nodes_cpp talker
```

Use a redundant server arrangement for availability, and note that command-line flags and variable names vary by version.

#### Cyclone DDS: Interface, Peers, and Buffers

```xml
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="eth0"/>
      </Interfaces>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <ParticipantIndex>auto</ParticipantIndex>
      <Peers>
        <Peer address="192.168.1.20"/>
      </Peers>
    </Discovery>
    <Internal>
      <SocketReceiveBufferSize min="10MB"/>
    </Internal>
  </Domain>
</CycloneDDS>
```

```bash
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
```

Element names have changed across Cyclone DDS releases (for example the interface selection syntax), so validate against the version you ship.

#### Linux Kernel Settings for Large UDP Messages

Large messages over UDP are fragmented by IP. Undersized buffers cause drops.

```bash
# Example only: tune values for your workload and memory
sudo sysctl -w net.core.rmem_max=2147483647
sudo sysctl -w net.core.rmem_default=2147483647
sudo sysctl -w net.ipv4.ipfrag_time=3
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728
```

Persist settings in `/etc/sysctl.d/`. Excessively large buffers consume memory and can hide problems.

#### Zenoh: Router and Cross-Host Link

```bash
# On every host that runs ROS 2 nodes
export RMW_IMPLEMENTATION=rmw_zenoh_cpp
ros2 run rmw_zenoh_cpp rmw_zenohd

# On a workstation router, connect to the robot's router
export ZENOH_CONFIG_OVERRIDE='connect/endpoints=["tcp/192.168.1.10:7447"]'
ros2 run rmw_zenoh_cpp rmw_zenohd
```

Behavior notes:

- Without the router, nodes cannot discover each other, since multicast discovery is turned off in the default node session configuration and discovery relies on the router's gossip. [github](https://github.com/ros2/rmw_zenoh)
- Supervise the router (systemd unit or container) and start it before nodes, or use the router-check variable to control startup behavior.
- Enable shared memory consistently on the router and all sessions, then validate remote subscribers separately.
- After changing configuration, stop the ROS 2 daemon and stale routers so old state is not reused.

#### Containers

```yaml
# docker-compose fragment: share IPC for shared-memory transports
services:
  perception:
    image: acme/perception:latest
    network_mode: host      # simplest for DDS multicast discovery
    ipc: host               # shares /dev/shm domain; reduces isolation
    environment:
      RMW_IMPLEMENTATION: rmw_cyclonedds_cpp
```

Prefer shared IPC only for containers in the same trust domain, because it removes isolation. Bridge networks need explicit unicast peers or router configuration.

### Benchmark Methodology

Principles:

1. **Use target hardware and network.** Laptop results do not transfer to embedded CPUs or Wi-Fi.
2. **Match real workloads.** Use your message types, sizes, rates, QoS, and subscriber counts.
3. **Test topologies separately.** Single process, multi-process same host, same-LAN hosts, Wi-Fi, WAN-like impairments.
4. **Report distributions.** p50, p99, p99.9, and max, with sample counts, not only means.
5. **Control the environment.** Fix CPU governor, isolate cores where relevant, disable power saving, and warm up before sampling.
6. **Repeat across runs** and across startup order, because discovery timing varies.
7. **Test impairments.** Emulate delay, jitter, and loss.
8. **Record versions.** Middleware version, ROS distribution, kernel, configuration files, and message types.

Network impairment example:

```bash
# Add 20 ms delay with 5 ms jitter and 1% loss on eth0 (needs root)
sudo tc qdisc add dev eth0 root netem delay 20ms 5ms loss 1%
# ... run the benchmark ...
sudo tc qdisc del dev eth0 root
```

#### Round-Trip Latency Probe

A Python probe is crude, because interpreter overhead adds noise, but it is useful for relative comparison with your own message sizes. For production-grade measurements prefer compiled benchmarks such as the `performance_test` tool (command-line options vary by version).

```python
#!/usr/bin/env python3
"""rtt_probe.py: crude round-trip latency probe for comparing RMW implementations.
Usage: python3 rtt_probe.py echo
       python3 rtt_probe.py ping --ros-args -p payload_bytes:=65536 -p rate_hz:=100.0 -p samples:=5000
"""
import struct
import sys
import time

import rclpy
from rclpy.node import Node
from rclpy.qos import HistoryPolicy, QoSProfile, ReliabilityPolicy
from rclpy.utilities import remove_ros_args
from std_msgs.msg import UInt8MultiArray

QOS = QoSProfile(history=HistoryPolicy.KEEP_LAST, depth=10,
                 reliability=ReliabilityPolicy.RELIABLE)


class Echo(Node):
    def __init__(self):
        super().__init__("rtt_echo")
        self._pub = self.create_publisher(UInt8MultiArray, "pong", QOS)
        self.create_subscription(UInt8MultiArray, "ping", self._pub.publish, QOS)


class Ping(Node):
    WARMUP = 100

    def __init__(self):
        super().__init__("rtt_ping")
        self.declare_parameter("payload_bytes", 1024)
        self.declare_parameter("rate_hz", 100.0)
        self.declare_parameter("samples", 5000)
        self._size = max(8, int(self.get_parameter("payload_bytes").value))
        self._total = int(self.get_parameter("samples").value) + self.WARMUP
        self._pub = self.create_publisher(UInt8MultiArray, "ping", QOS)
        self.create_subscription(UInt8MultiArray, "pong", self._on_pong, QOS)
        self._sent = 0
        self._rtts_us = []
        self.done = False
        period = 1.0 / float(self.get_parameter("rate_hz").value)
        self.create_timer(period, self._send)

    def _send(self):
        if self._sent >= self._total:
            return
        msg = UInt8MultiArray()
        msg.data = struct.pack("<Q", time.monotonic_ns()) + bytes(self._size - 8)
        self._sent += 1
        self._pub.publish(msg)

    def _on_pong(self, msg):
        t0 = struct.unpack("<Q", bytes(msg.data[:8]))[0]
        self._rtts_us.append((time.monotonic_ns() - t0) / 1e3)
        if len(self._rtts_us) >= self._total:
            self.done = True

    def report(self):
        xs = sorted(self._rtts_us[self.WARMUP:])
        if not xs:
            print("no samples (check discovery and QoS compatibility)")
            return
        q = lambda p: xs[min(len(xs) - 1, int(p * len(xs)))]
        print(f"n={len(xs)} p50={q(0.50):.0f}us p99={q(0.99):.0f}us "
              f"p99.9={q(0.999):.0f}us max={xs[-1]:.0f}us")


def main():
    rclpy.init()
    role = remove_ros_args(sys.argv)[1] if len(remove_ros_args(sys.argv)) > 1 else "ping"
    node = Echo() if role == "echo" else Ping()
    try:
        if role == "echo":
            rclpy.spin(node)
        else:
            while rclpy.ok() and not node.done:
                rclpy.spin_once(node, timeout_sec=0.1)
            node.report()
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.try_shutdown()


if __name__ == "__main__":
    main()
```

Harness that cycles through implementations on one host:

```bash
#!/usr/bin/env bash
set -uo pipefail
for rmw in rmw_fastrtps_cpp rmw_cyclonedds_cpp rmw_zenoh_cpp; do
  export RMW_IMPLEMENTATION="$rmw"
  ros2 daemon stop >/dev/null 2>&1 || true
  router_pid=""
  if [[ "$rmw" == "rmw_zenoh_cpp" ]]; then
    ros2 run rmw_zenoh_cpp rmw_zenohd & router_pid=$!
    sleep 2
  fi
  python3 rtt_probe.py echo & echo_pid=$!
  sleep 3   # allow discovery to settle
  echo "== $rmw =="
  python3 rtt_probe.py ping --ros-args -p payload_bytes:=65536 -p rate_hz:=100.0 -p samples:=5000
  kill "$echo_pid" 2>/dev/null || true
  [[ -n "$router_pid" ]] && kill "$router_pid" 2>/dev/null || true
  wait 2>/dev/null || true
done
```

Run the same harness across hosts (echo on one machine, ping on another) and under `tc netem` to evaluate network behavior. Same-host results say little about network behavior.

### Writing Middleware-Agnostic Code

Keep application code portable so the selection can change late without rewrites.

- **Declare QoS explicitly** instead of relying on defaults, which differ across middleware and versions.
- **Use only the RMW API surface** (`rclcpp`, `rclpy`). Avoid including vendor headers or calling vendor APIs in application nodes.
- **Keep vendor configuration out of code.** Store XML and JSON5 files with deployment configuration and select them with environment variables.
- **Do not depend on discovery timing.** Handle late-joining subscribers, and wait for matches using endpoint counts or service availability checks instead of sleeps.
- **Design messages for transport limits.** Keep high-rate payloads compact, and prefer plain types where zero-copy matters.
- **Test with QoS events** where available, and handle unsupported events gracefully.

```cpp
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/point_cloud2.hpp>
#include <std_msgs/msg/string.hpp>

// High-rate sensor stream: freshness over completeness.
auto sensor_qos = rclcpp::SensorDataQoS().keep_last(5);

// Latest-value status for late joiners.
auto status_qos = rclcpp::QoS(rclcpp::KeepLast(1)).reliable().transient_local();

auto cloud_pub  = node->create_publisher<sensor_msgs::msg::PointCloud2>("cloud", sensor_qos);
auto status_pub = node->create_publisher<std_msgs::msg::String>("status", status_qos);
```

Endpoint checks while debugging:

```bash
ros2 topic info /status --verbose   # QoS and endpoint details per publisher/subscriber
ros2 topic hz /cloud                # observed rate
ros2 doctor --report                # middleware and environment summary
```

### Continuous Integration and Rollout

Run the test suite under each middleware you may ship, because discovery, QoS handling, and timing bugs are middleware-specific.

```yaml
jobs:
  test-rmw:
    runs-on: ubuntu-latest
    container: ros:${{ matrix.ros_distro }}-ros-base
    strategy:
      fail-fast: false
      matrix:
        ros_distro: [jazzy]          # set to your target distribution(s)
        rmw: [rmw_fastrtps_cpp, rmw_cyclonedds_cpp, rmw_zenoh_cpp]
    steps:
      - uses: actions/checkout@v4
        with: { path: ws/src/app }
      - name: Install dependencies
        working-directory: ws
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths src --ignore-src -y --rosdistro ${{ matrix.ros_distro }}
          apt-get install -y ros-${{ matrix.ros_distro }}-rmw-cyclonedds-cpp ros-${{ matrix.ros_distro }}-rmw-zenoh-cpp
      - name: Build
        working-directory: ws
        shell: bash
        run: source /opt/ros/${{ matrix.ros_distro }}/setup.bash && colcon build
      - name: Test with selected RMW
        working-directory: ws
        shell: bash
        run: |
          source /opt/ros/${{ matrix.ros_distro }}/setup.bash
          source install/setup.bash
          export RMW_IMPLEMENTATION=${{ matrix.rmw }}
          if [ "$RMW_IMPLEMENTATION" = "rmw_zenoh_cpp" ]; then
            ros2 run rmw_zenoh_cpp rmw_zenohd &
            sleep 2
          fi
          colcon test --event-handlers console_direct+
          colcon test-result --verbose
```

Rollout practices:

1. **Pin versions** of the ROS distribution, middleware packages, and configuration files in release manifests.
2. **Canary first.** Roll the change to a single robot or test cell and compare metrics (latency percentiles, CPU, dropped messages, reconnect time).
3. **Keep a rollback path.** Because the selection is an environment variable plus configuration files, rollback can be a configuration revert.
4. **Document the contract.** Record the chosen RMW, the QoS expectations, ports and firewall rules, router or server addresses, SHM requirements, and kernel settings for each deployment.
5. **Monitor in production.** Track discovery failures, QoS incompatibility events, message drops, and router health.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Nodes cannot see each other | Different `RMW_IMPLEMENTATION`, different domain ID, multicast blocked, firewall, missing Zenoh router | `ros2 doctor --report`, compare environments, `ros2 multicast`, start `rmw_zenohd`, check ports |
| Topics visible but no data | QoS incompatibility, SHM not shared across containers, discovery asymmetry | `ros2 topic info --verbose`, QoS events, container IPC and network mode |
| Works on one host, fails across hosts | Multicast or interface selection, firewall, MTU or fragmentation | Interface settings, unicast peers, packet capture |
| Large messages dropped | UDP fragmentation loss, small socket buffers | sysctl buffers, reliable QoS, reduce payload, compress |
| Very slow discovery or CPU spikes at startup | Large participant count, shared network, multicast storms | Separate domains, restrict discovery, Discovery Server, routed design |
| `ros2` CLI shows stale or odd graph | Old daemon from a different RMW or config | `ros2 daemon stop`, restart with the correct environment |
| Zenoh nodes stall at startup | No router reachable | Start and supervise `rmw_zenohd`, review router-check settings |
| Zenoh SHM failures at startup | Pre-committed segment too large for `/dev/shm` | Reduce `ZENOH_SHM_ALLOC_SIZE`, enlarge `/dev/shm`, share IPC in containers |
| Only remote consumers fail with SHM enabled | Known class of issue in some configurations | Test SHM on and off, review the RMW's issue tracker and release notes |

### Worked Example: Selecting for a Warehouse Fleet

**Example**

Context: 40 mobile robots operate in a warehouse. Each robot runs about 35 ROS 2 processes on an arm64 computer. Robots stream telemetry and compressed camera previews over Wi-Fi to a fleet server, and operators teleoperate over the same network. The team requires open-source licensing, TLS-protected links, and no changes to application message types.

Steps:

1. **Gate.** Arm64 Tier 1 support excludes Connext for Lyrical (per the platform table), and licensing prefers open source. Candidates: Fast DDS, Cyclone DDS, Zenoh.
2. **Identify the dominant risk.** Shared Wi-Fi with 40 robots × 35 processes is 1,400 potential participants if unpartitioned. $P(1400) = 979{,}300$ pairs, which is untenable. Isolation is mandatory regardless of choice.
3. **Design topology.** Each robot is a closed local graph (unique `ROS_DOMAIN_ID` or localhost-only discovery for DDS options, or an onboard router for Zenoh). Cross-network traffic goes through a defined gateway or router to the fleet server.
4. **Shortlist candidates and write test plans.**
   - Fast DDS: localhost discovery onboard plus a Discovery Server or static peers to the server; test SHM for onboard camera traffic.
   - Zenoh: onboard router, uplink router connection to the fleet server over TLS; test SHM, QoS-event behavior, and reconnect after Wi-Fi roaming.
   - Cyclone DDS: unicast peers to the server; test large-message behavior.
5. **Benchmark** on a robot and a representative Wi-Fi network with `tc netem` impairments: latency percentiles for teleoperation commands, telemetry loss, preview stream behavior, reconnect time, CPU and memory.
6. **Decide** using weighted scoring and measured results, then pin versions and publish the deployment configuration.
7. **Operationalize.** Add the CI matrix, deploy a canary robot, and monitor.

**Output**

The decision record would capture:

```text
Decision: rmw_zenoh_cpp for robot-to-server links; onboard traffic uses SHM within each robot
Gates:     arm64 Tier 1 required; open-source licensing; TLS required
Rationale: measured reconnect time and loss on Wi-Fi under netem were better than
           alternatives; routed topology removes cross-robot discovery
Risks:     router is an added component; QoS coverage must be verified for the
           policies used; mitigations: supervised router units, QoS test suite in CI
Fallback:  rmw_fastrtps_cpp with static peers and per-robot domain IDs
Pins:      ROS distribution, rmw_zenoh_cpp and Zenoh versions, config file hashes
Re-evaluate: on ROS distribution upgrade or fleet size change
```

The numbers and conclusion are illustrative and depend entirely on measured results in the real environment.

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| Accepting the default without testing | Hidden mismatch with network, load, or platform | Benchmark on the target setup and record the decision |
| Leaving `RMW_IMPLEMENTATION` unset in deployments | Installing another RMW package can silently change the selection | Set it explicitly in launch or service configuration |
| Selecting based on vendor benchmarks | Different hardware, messages, QoS, and topologies | Benchmark with your workload |
| Reporting only mean latency | Control behavior depends on the tail | Report percentiles and sample counts |
| One flat domain for a whole fleet | Quadratic discovery cost, accidental cross-talk | Partition domains, restrict discovery, use servers or routers |
| Relying on multicast over Wi-Fi | Rate limiting and drops | Unicast peers, discovery server, or routed middleware |
| Mixing RMW implementations ad hoc | Subtle QoS and discovery differences | Standardize, or define explicit bridges |
| Hard-coding vendor APIs in application nodes | Locks in the middleware | Keep to the RMW API, put tuning in configuration |
| Using default QoS everywhere | Defaults differ and hide incompatibilities | Define explicit QoS per topic |
| Sending huge messages over Wi-Fi | Saturates the link regardless of middleware | Compress, downsample, or process onboard |
| Ignoring SHM prerequisites in containers | Silent fallback or startup failures | Plan IPC, `/dev/shm`, and sizing |
| Forgetting router supervision with Zenoh | Discovery outage if the router stops | Run the router as a managed service and monitor it |
| Testing only the open (insecure) configuration | Security settings change behavior | Test the secured configuration in CI and staging |
| Treating the middleware as safety-certified by default | Protective functions depend on it incorrectly | Keep safety functions in certified components |
| No rollback plan | Outages during upgrades | Version and pin configuration, keep prior config deployable |

### Selection Checklist

- Have hard constraints (platform and architecture tier, licensing, required QoS, security model, support terms) been written down and applied as gates?
- Is the target ROS 2 distribution's support tier for each candidate confirmed?
- Has the topology (single host, LAN, Wi-Fi, WAN, containers, fleet size) been described, with discovery cost estimated?
- Have required QoS policies and events been listed and verified in each candidate?
- Have same-host paths (SHM, loaned messages, plain types) been evaluated for large payloads?
- Has a benchmark with real messages, rates, and subscribers been run on target hardware, with percentiles and impairments?
- Is the security configuration defined and tested for the chosen middleware?
- Is `RMW_IMPLEMENTATION` set explicitly, with configuration files under version control?
- Are versions pinned and a CI matrix covering the shipped middleware and its alternatives in place?
- Is code free of vendor-specific APIs, with explicit QoS declarations?
- Are mixed-middleware boundaries, if any, identified and handled with explicit bridges?
- Are monitoring, router or server supervision, and rollback procedures defined?
- Is there a re-evaluation trigger (ROS distribution upgrade, fleet growth, new transport requirements)?

**Key Points**

- ROS 2 isolates applications from the middleware through the RMW interface, and the choice is made by configuration (`RMW_IMPLEMENTATION`), but its impact on discovery, latency, robustness, and operations is large.
- In Lyrical, Fast DDS remains the default, and Fast DDS, Cyclone DDS, Connext (not on arm64), and Zenoh are all listed as Tier 1.
- DDS implementations share the RTPS wire protocol and typically interoperate for basic cases. Zenoh is a different protocol with a router-based topology and needs bridges to talk to DDS nodes.
- Discovery cost grows as $N(N-1)/2$ in brokerless DDS, so partition domains, restrict discovery, or use a server or routed design in large or shared networks.
- Gate on hard requirements first, then compare candidates with weighted scoring, and treat close scores as a reason to measure.
- Benchmark with your workload on target hardware and network, report percentiles, and test under loss and jitter.
- Keep application code middleware-agnostic with explicit QoS, keep vendor tuning in deployment configuration, set the RMW explicitly, and test every shipped middleware in CI.
- Shared memory and zero-copy paths depend on message types, container setup, and middleware configuration, so verify them explicitly.
- No default ROS 2 middleware provides hard real-time or safety certification. Keep critical loops and protective functions out of the general data plane.

**Conclusion**

Middleware selection is an engineering decision grounded in requirements and measurements rather than preference. Fast DDS offers the default path and broad tooling, Cyclone DDS offers compact configuration and predictable behavior, Connext offers commercial support and a safety-oriented ecosystem, and Zenoh offers a routed architecture suited to wireless, WAN, and cloud-connected robots. The right answer depends on topology, QoS needs, platform constraints, security, and support obligations. Teams that gate on hard constraints, benchmark on the target network, keep application code portable, pin versions, and test across implementations in CI can change middleware as requirements evolve without rewriting their software.

**Related Topics**

- QoS profile design and compatibility debugging
- DDS discovery tuning, Discovery Server, and static-peer configuration
- Zenoh router topologies, access control, and the DDS bridge
- Shared memory, loaned messages, and zero-copy for plain types
- SROS2 keystores, DDS-Security, and Zenoh TLS and ACL configuration
- `ros2_tracing` and latency analysis for executors and middleware
- Multi-robot fleet communication architectures and domain partitioning
- Real-time executors, thread priorities, and memory locking
- Network tuning for ROS 2 (kernel buffers, fragmentation, Wi-Fi behavior)
- Containerized ROS 2 deployments and IPC namespaces
- Native Buffers and accelerator-memory transport
- Interface and message design for bandwidth-constrained links