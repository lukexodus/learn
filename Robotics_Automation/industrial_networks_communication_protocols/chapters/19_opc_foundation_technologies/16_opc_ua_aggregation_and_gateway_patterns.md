## OPC UA Aggregation and Gateway Patterns


### Overview

**Aggregation** and **gateway** patterns are architectural approaches for combining, bridging, and exposing multiple data sources through OPC UA. They address a recurring problem in industrial systems: a consumer (SCADA, MES, historian, cloud platform) needs a single, consistent view of many downstream servers, devices, or protocols, but connecting to each one directly is impractical because of network topology, security zones, resource limits, or protocol diversity.

The OPC Foundation's **OPC UA Part 1 (Overview and Concepts)** and **Part 4 (Services)** describe aggregation and gateway concepts. **Part 12 (Discovery)** defines `GatewayServerUri` for gateway-based discovery. **Part 13 (Aggregates)** defines data aggregation functions (average, min, max, and so on), which is a different meaning of the word "aggregate" and is covered separately below to avoid confusion.

**Key Points**

- An **Aggregating Server** is an OPC UA server that also acts as an OPC UA client to other servers, re-exposing their nodes in its own Address Space.
- A **Gateway** bridges between OPC UA and another protocol (Modbus, S7, EtherNet/IP, MQTT, REST, databases), or between OPC UA security zones.
- A **Proxy** forwards requests to a downstream server with little or no modeling of its own.
- The patterns trade simplicity and consolidation against added latency, a larger failure blast radius, and namespace-mapping complexity.
- Word "aggregation" has three distinct meanings in OPC UA contexts: **server aggregation** (this topic), **data aggregates** (Part 13 statistical functions), and **Aggregate Server profile** facets. Keep them separate.

### Terminology

| Term | Meaning |
| --- | --- |
| **Aggregating Server** | A server whose Address Space is assembled from nodes of other servers, accessed through client connections |
| **Downstream / Underlying Server** | A server being aggregated (also called source server) |
| **Upstream Client** | A client consuming the aggregating server |
| **Gateway Server** | A server that presents one or more non-OPC UA systems, or a remote OPC UA server, through a single endpoint |
| **Protocol Gateway / Bridge** | A server or service mapping a non-UA protocol into an OPC UA Address Space |
| **Transparent Proxy / Reverse Proxy** | Forwards connections with minimal interpretation |
| **Namespace Remapping** | Translating downstream NamespaceIndexes and NodeIds to unique values in the aggregating server |
| **Data Aggregate (Part 13)** | A statistical function over historical data (Average, Count, Minimum, and so on) |
| **Edge Gateway** | A gateway deployed near the machines, often combining protocol translation, buffering, and cloud uplink |
| **Concentrator** | Informal term for an aggregating server that reduces connection count to many devices |

### Why Aggregate or Use a Gateway

| Driver | Explanation |
| --- | --- |
| **Connection concentration** | Embedded devices support few sessions; an aggregator lets many clients share one upstream session per device |
| **Single point of access** | Clients configure one endpoint and one trust relationship instead of hundreds |
| **Network segmentation** | Only the aggregator crosses the boundary between OT and IT zones (for example a DMZ placement) |
| **Protocol heterogeneity** | Legacy assets speak Modbus, S7, or proprietary protocols and need OPC UA exposure |
| **Semantic harmonization** | Map vendor-specific tags to a Companion Specification model |
| **Central security policy** | Enforce uniform SecurityPolicies, roles, and auditing at one point |
| **Reduced device load** | Aggregator samples once; many upstream clients subscribe to the aggregator |
| **Plant-wide namespace** | Provide a unified, hierarchical view (enterprise, site, area, line, cell) |
| **Protocol translation to cloud** | Bridge OPC UA to MQTT, AMQP, or REST for analytics platforms |

### Pattern Catalog

| Pattern | Core Idea | Typical Location |
| --- | --- | --- |
| **Aggregating Server** | One server composes many downstream servers into one namespace | Plant or line level |
| **Hierarchical Aggregation** | Aggregators aggregate other aggregators (cell, line, site, enterprise) | Multi-tier architectures |
| **Protocol Gateway (Southbound)** | Non-UA device protocol mapped into OPC UA | Edge, next to devices |
| **Protocol Gateway (Northbound)** | OPC UA data published to MQTT/AMQP/REST/DB | Edge or DMZ |
| **Transparent Proxy** | Forward UA traffic across a boundary | DMZ, reverse proxy |
| **Reverse Connect Gateway** | Server initiates the connection to client or gateway (firewall-friendly) | Zone boundaries with inbound-deny rules |
| **Federation / Mesh** | Peer servers expose each other's subsets | Multi-site |
| **Facade / Mapping Server** | Re-models raw device data into a standardized Companion Specification | Brownfield integration |
| **Store-and-Forward Edge** | Gateway buffers data during uplink loss | Remote sites, cloud integration |
| **Sidecar Gateway** | Container deployed beside an application to add OPC UA interface | Containerized edge |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 500" width="780" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Aggregation and Gateway Reference Architecture (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold">Aggregation and Gateway Reference Architecture (svg_diagram)</text>
<rect x="40" y="45" width="700" height="60" fill="#e8f0fe" stroke="#1a56db" />
<text x="390" y="70" text-anchor="middle" font-weight="bold">Enterprise / Cloud: MES, Historian, Analytics, Dashboards</text>
<text x="390" y="92" text-anchor="middle">OPC UA Client/Server, MQTT, AMQP, REST</text>
<rect x="40" y="125" width="700" height="60" fill="#fce8e6" stroke="#d93025" />
<text x="390" y="150" text-anchor="middle" font-weight="bold">DMZ: Plant Aggregating Server / Northbound Gateway</text>
<text x="390" y="172" text-anchor="middle">Single endpoint, central security, namespace remapping, rate limiting</text>
<rect x="40" y="205" width="330" height="60" fill="#fff4e5" stroke="#c77700" />
<text x="205" y="230" text-anchor="middle" font-weight="bold">Line Aggregator A</text>
<text x="205" y="252" text-anchor="middle">Cell servers 1..N</text>
<rect x="410" y="205" width="330" height="60" fill="#fff4e5" stroke="#c77700" />
<text x="575" y="230" text-anchor="middle" font-weight="bold">Line Aggregator B</text>
<text x="575" y="252" text-anchor="middle">Cell servers 1..M</text>
<rect x="40" y="290" width="150" height="70" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="115" y="315" text-anchor="middle" font-weight="bold">UA Server</text>
<text x="115" y="335" text-anchor="middle">PLC 1</text>
<rect x="210" y="290" width="160" height="70" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="290" y="315" text-anchor="middle" font-weight="bold">UA Server</text>
<text x="290" y="335" text-anchor="middle">Robot Controller</text>
<rect x="410" y="290" width="150" height="70" fill="#f3e8fd" stroke="#7b1fa2" />
<text x="485" y="315" text-anchor="middle" font-weight="bold">Protocol Gateway</text>
<text x="485" y="335" text-anchor="middle">Modbus / S7</text>
<rect x="580" y="290" width="160" height="70" fill="#f3e8fd" stroke="#7b1fa2" />
<text x="660" y="315" text-anchor="middle" font-weight="bold">Protocol Gateway</text>
<text x="660" y="335" text-anchor="middle">EtherNet/IP</text>
<rect x="40" y="385" width="700" height="55" fill="#f1f3f4" stroke="#5f6368" />
<text x="390" y="410" text-anchor="middle" font-weight="bold">Field Level</text>
<text x="390" y="430" text-anchor="middle">Devices, drives, I/O, sensors, legacy controllers</text>
<line x1="390" y1="125" x2="390" y2="105" stroke="#3c4043" stroke-width="2" />
<line x1="205" y1="205" x2="300" y2="185" stroke="#3c4043" stroke-width="2" />
<line x1="575" y1="205" x2="480" y2="185" stroke="#3c4043" stroke-width="2" />
<line x1="115" y1="290" x2="160" y2="265" stroke="#3c4043" stroke-width="2" />
<line x1="290" y1="290" x2="250" y2="265" stroke="#3c4043" stroke-width="2" />
<line x1="485" y1="290" x2="520" y2="265" stroke="#3c4043" stroke-width="2" />
<line x1="660" y1="290" x2="630" y2="265" stroke="#3c4043" stroke-width="2" />
</svg>

### Aggregating Server in Detail

#### Internal Structure

An aggregating server contains three cooperating parts:

| Component | Role |
| --- | --- |
| **Client Layer** | Maintains one SecureChannel and Session per downstream server, with subscriptions and reconnection logic |
| **Mapping Layer** | Translates NodeIds, namespace indexes, BrowseNames, references, and StatusCodes between downstream and upstream views |
| **Server Layer** | Exposes the combined Address Space and handles upstream sessions, security, and subscriptions |

#### Request Flow

```mermaid
sequenceDiagram
    participant U as Upstream Client
    participant A as Aggregating Server
    participant D1 as Downstream Server 1
    participant D2 as Downstream Server 2
    Note over A,D2: Startup: aggregator connects and browses downstream servers
    A->>D1: CreateSession, Browse, CreateSubscription (mirror nodes)
    A->>D2: CreateSession, Browse, CreateSubscription (mirror nodes)
    U->>A: Browse Objects folder
    A-->>U: Combined children (folders per downstream server)
    U->>A: CreateSubscription + MonitoredItem (node from D1)
    A->>A: Map upstream NodeId to downstream NodeId
    A-->>U: Revised subscription parameters
    D1-->>A: DataChange notification (cached by aggregator)
    A-->>U: Publish response (mapped NodeId, value, status)
    U->>A: Write (node from D2)
    A->>D2: Write (mapped NodeId)
    D2-->>A: StatusCode
    A-->>U: StatusCode (mapped)
```

#### Aggregation Strategies

| Strategy | Description | Latency | Load on Downstream | Freshness |
| --- | --- | --- | --- | --- |
| **Pass-through (proxy)** | Each upstream request is forwarded immediately | Adds one hop | Scales with upstream clients | Live |
| **Cached mirror** | Aggregator subscribes once and serves values from its cache | Low | Constant, independent of upstream count | As fresh as the subscription |
| **Hybrid** | Mirror hot nodes, pass-through for the rest | Mixed | Mixed | Mixed |
| **On-demand browse, static mirror of structure** | Structure cached at startup; values live | Low for browse | Moderate | Live values |

The cached mirror strategy is the standard way to protect resource-constrained devices from client fan-out.

#### Address Space Composition

Common layouts for the combined Address Space:

| Layout | Description | Trade-off |
| --- | --- | --- |
| **Folder per downstream server** | `Objects/Aggregated/ServerA/...`, `Objects/Aggregated/ServerB/...` | Simple, clear provenance, verbose paths |
| **Merged by type/function** | Instances grouped by type (all pumps together) regardless of source | Better for clients, requires consistent types |
| **Enterprise hierarchy** | Models such as site, area, line, cell (ISA-95 style) | Matches plant structure, requires mapping configuration |
| **Flat with references** | All nodes under one folder with `Organizes` references | Hard to navigate at scale |

#### NodeId and Namespace Mapping

Downstream servers may use overlapping namespace indexes and identical NodeIds. The aggregator must avoid collisions.

| Technique | Description |
| --- | --- |
| **Namespace URI preservation** | Register each downstream namespace URI in the aggregator's `NamespaceArray` and map indexes; identical URIs from different servers collide and need disambiguation |
| **Prefix / offset remapping** | Prefix string NodeIds with a server alias (for example `ServerA/ns=2;s=Pump1`) |
| **Generated NodeIds** | Aggregator allocates new NodeIds and keeps a lookup table |
| **Shared type namespaces** | Shared Companion Specification namespaces (for example DI) are kept as common and not duplicated |

A robust mapping function maintains a bijection between upstream and downstream identifiers:

$$f: (S_i, n_i, id_i) \rightarrow (n_u, id_u), \quad f^{-1}(n_u, id_u) = (S_i, n_i, id_i)$$

where $S_i$ is the downstream server, $n_i$ the downstream namespace index, $id_i$ the downstream identifier, and $(n_u, id_u)$ the upstream namespace index and identifier. The mapping must be stable across restarts if upstream clients persist NodeIds. [Inference: persistence requirements depend on the client]

#### Type System Handling

| Issue | Approach |
| --- | --- |
| Downstream custom types unknown to the aggregator | Import the downstream NodeSet or browse type nodes dynamically and mirror them |
| Structured DataTypes | The aggregator needs DataTypeDefinitions to encode/decode `ExtensionObject` values; otherwise values pass as opaque bytes |
| Same type name, different definitions | Namespace separation; do not merge automatically |
| Method arguments | Mirror `InputArguments` / `OutputArguments` properties exactly |

#### Attribute, Service, and Quality Mapping

| Element | Consideration |
| --- | --- |
| **StatusCode** | Preserve downstream codes; add aggregator-originated codes (for example `BadCommunicationError`, `BadNoCommunication`) when the downstream is unreachable |
| **SourceTimestamp** | Preserve the downstream value; do not overwrite with the aggregator clock |
| **ServerTimestamp** | Set by the aggregator |
| **AccessLevel / UserAccessLevel** | Aggregator applies the stricter of its own permission model and the downstream's |
| **Subscriptions** | Aggregator revises intervals to be no faster than its downstream sampling |
| **History** | Forward `HistoryRead` downstream or serve from a local historian |
| **Events** | Forward event subscriptions and preserve `SourceNode` mapping |
| **Methods** | Forward `Call` with mapped ObjectId and MethodId |

### Gateway Server and Discovery

#### GatewayServerUri

Part 12 and Part 4 define a mechanism for **Gateway Servers**: a gateway advertises itself in discovery results with a `GatewayServerUri` so clients can locate a target server *through* the gateway.

| Field | Usage |
| --- | --- |
| `ApplicationDescription.GatewayServerUri` | Identifies the gateway through which the described server is reached |
| `EndpointUrl` | Points to the gateway's endpoint |
| `ApplicationUri` | Identifies the target (downstream) server, not the gateway |
| `Server.ServerUri` | Used in requests to specify which underlying server is addressed |

The exact addressing and endpoint-selection rules are specified in the normative text and support in SDKs varies. [Unverified: level of GatewayServerUri support in individual stacks]

#### Gateway Modes

| Mode | Behavior |
| --- | --- |
| **Transparent forwarding** | Gateway relays messages; end-to-end security between client and target is not generally possible through a message-inspecting gateway unless a tunnel mode is used |
| **Terminating gateway** | Gateway terminates the client SecureChannel and opens a new one to the target (two security contexts) |
| **Protocol-translating gateway** | Gateway converts non-UA protocol to UA; security on the legacy side depends on that protocol |

**Key Points**

- A terminating gateway or aggregator becomes a **trusted intermediary**: it sees plaintext data and its compromise exposes everything passing through it.
- Two security contexts exist (client to gateway, gateway to target), so certificates, trust lists, and user-identity mapping must be managed for both.

### Protocol Gateways (Southbound)

A southbound gateway exposes non-OPC UA devices as OPC UA nodes.

| Source Protocol | Mapping Approach | Considerations |
| --- | --- | --- |
| **Modbus TCP/RTU** | Registers/coils mapped to Variables with scaling and data type conversion | Flat address model; word/byte order; polling only |
| **Siemens S7 (ISO-on-TCP)** | DB offsets mapped to typed Variables | Optimized block reads; access protection settings |
| **EtherNet/IP (CIP)** | Tag names mapped to Variables | Symbolic or implicit I/O mapping |
| **PROFINET / PROFIBUS** | Through controller or gateway hardware | Usually via PLC rather than direct |
| **BACnet / KNX** | Object/property to Variable | Building automation integrations |
| **SQL / files / REST** | Query results mapped to Variables or Methods | Polling semantics, schema changes |
| **Serial / proprietary** | Custom driver | Driver quality decides reliability |

#### Mapping Table Pattern

Gateways typically use a declarative **tag map** linking a source address to an OPC UA node.

```yaml
# Conceptual gateway mapping (not a normative schema)
device:
  name: Pump_PLC_01
  protocol: modbus-tcp
  host: 192.168.10.21
  port: 502
  unit_id: 1
  poll_interval_ms: 500
  word_order: big

nodes:
  - browse_path: "Plant/Pumps/Pump1/Temperature"
    source: { type: holding_register, address: 40001, count: 1 }
    datatype: Double
    scale: { raw_min: 0, raw_max: 65535, eng_min: -20.0, eng_max: 150.0 }
    access: read
  - browse_path: "Plant/Pumps/Pump1/Setpoint"
    source: { type: holding_register, address: 40010, count: 1 }
    datatype: UInt16
    access: readwrite
    write_limits: { min: 0, max: 3000 }
  - browse_path: "Plant/Pumps/Pump1/Running"
    source: { type: coil, address: 1 }
    datatype: Boolean
    access: read
```

Linear scaling from raw to engineering units:

$$V_{eng} = V_{eng,min} + \frac{V_{raw} - V_{raw,min}}{V_{raw,max} - V_{raw,min}} \cdot (V_{eng,max} - V_{eng,min})$$

#### Quality Mapping for Southbound Protocols

| Source Condition | Suggested OPC UA StatusCode |
| --- | --- |
| Successful read | `Good` |
| Read timeout / device unreachable | `BadNoCommunication` or `BadCommunicationError` |
| Device reports sensor fault | `BadSensorFailure` |
| Stale value beyond poll limit | `UncertainLastUsableValue` |
| Value out of engineering range | `UncertainEngineeringUnitsExceeded` or `BadOutOfRange` |
| Configuration or mapping error | `BadConfigurationError` |
| Write rejected by device | `BadUserAccessDenied`, `BadOutOfRange`, or `BadInternalError` |

The aggregator or gateway must never silently present stale data as `Good`.

### Northbound Gateways (OPC UA to Other Systems)

| Target | Mechanism | Notes |
| --- | --- | --- |
| **MQTT / Sparkplug B** | Client-side subscriptions mapped to topic publishing, or OPC UA PubSub over MQTT | Sparkplug defines its own payload and state model |
| **OPC UA PubSub (UADP/JSON)** | Native publisher | Broker-based or brokerless |
| **AMQP / Kafka** | Connector publishes changes to topics | Buffering and ordering semantics differ by broker |
| **REST / WebSocket** | Gateway exposes HTTP API for dashboards | Stateless polling or push through WebSocket |
| **Time-series DB / historian** | Subscriptions written to storage | Retention, batching, and timestamp policy matter |
| **Cloud IoT platforms** | Vendor connectors (for example Azure IoT Operations / OPC Publisher, AWS IoT SiteWise connector) | Product specifics change over time [Unverified] |

#### Store-and-Forward Behavior

```mermaid
flowchart TD
    A[Subscription data change] --> B{Uplink available?}
    B -->|Yes| C[Publish to broker / cloud]
    B -->|No| D[Write to local durable queue]
    D --> E{Queue size or age limit reached?}
    E -->|No| F[Wait for uplink]
    E -->|Yes| G[Apply policy: drop oldest / drop newest / downsample]
    F --> B
    G --> B
    C --> H{Acknowledged?}
    H -->|Yes| I[Remove from queue]
    H -->|No| D
```

Durable buffering needs an explicit policy for overflow. The choice (drop oldest, drop newest, or aggregate) depends on whether the use case values completeness or recency.

### Reverse Connect

**Reverse Connect** (defined in Part 6) lets a **server initiate** the TCP connection to a client, after which normal OPC UA protocol proceeds over that connection. It suits environments where firewalls allow outbound but not inbound connections from the OT zone.

| Aspect | Description |
| --- | --- |
| **Initiation** | Server sends a `ReverseHello` message to the client's listening address |
| **Client role** | Client listens on a port and responds by starting the SecureChannel handshake over the accepted connection |
| **Security** | Same SecurityPolicies and certificate validation apply |
| **Use cases** | Zone-crossing from secure OT to DMZ; devices behind NAT |
| **Benefit** | Firewall rule can be outbound-only from the secure zone |
| **Consideration** | The listener (client) becomes an exposed service and needs hardening |

```mermaid
sequenceDiagram
    participant S as Server (OT zone)
    participant FW as Firewall (outbound only)
    participant C as Client / Aggregator (DMZ)
    S->>FW: TCP connect to C:4841
    FW->>C: Forward connection
    S->>C: ReverseHello (ServerUri, EndpointUrl)
    C->>S: Hello (over same TCP connection)
    S-->>C: Acknowledge
    C->>S: OpenSecureChannel
    Note over S,C: Normal OPC UA session proceeds
```

### Hierarchical and Multi-Tier Aggregation

| Tier | Role | Typical Scale |
| --- | --- | --- |
| **Device / Cell** | Embedded servers, gateways to single machines | Tens to hundreds of nodes each |
| **Line / Area Aggregator** | Combines cell servers in one production line | Thousands of nodes |
| **Site Aggregator** | Combines line aggregators, exposes site view | Tens of thousands of nodes |
| **Enterprise Aggregator** | Combines sites, exposes selected data to enterprise systems | Filtered and curated subset |

**Design principle:** as data moves up tiers, **reduce** volume using filtering, deadbands, and aggregation rather than forwarding everything. The enterprise tier usually needs selected KPIs and state, not raw high-frequency signals.

#### Load Estimation

Expected notification rate at an aggregator:

$$R_{notif} = \sum_{i=1}^{N} \frac{n_i}{T_i} \cdot p_{change,i}$$

where $n_i$ is the number of monitored items on downstream $i$, $T_i$ the sampling interval, and $p_{change,i}$ the probability that a sample differs enough (beyond deadband) to trigger a notification. The aggregator's CPU, memory, and network capacity must cover this rate plus the upstream fan-out:

$$R_{out} = R_{notif} \cdot C_{avg}$$

where $C_{avg}$ is the average number of upstream clients that subscribe to each item. [Inference: real load depends on stack efficiency and encoding]

### Security Architecture

#### Trust and Identity Across Hops

| Concern | Guidance |
| --- | --- |
| **Two certificate domains** | Aggregator has its own Application Instance Certificate used toward both sides; downstream servers must trust it, upstream clients must trust it |
| **User identity propagation** | Aggregator either uses a fixed service identity downstream (simple, but loses per-user audit) or impersonates/maps upstream users (needs downstream support) [Inference: impersonation support varies] |
| **Authorization** | Enforce roles at the aggregator; apply least privilege for the aggregator's downstream account |
| **Write protection** | Consider read-only exposure by default; enable writes per node or per role |
| **Audit** | Log upstream user, mapped downstream operation, and outcome at the aggregator |
| **Security mode parity** | Do not downgrade: if upstream requires `SignAndEncrypt`, downstream hops should also be encrypted |
| **Rate limiting** | Protect downstream devices from upstream client bursts |
| **Network placement** | Place the aggregator in a DMZ or zone-boundary conduit per IEC 62443 |
| **Credential storage** | Downstream credentials and private keys stored in a protected secret store or HSM |

**Key Points**

- An aggregator concentrates trust. Its compromise may allow reads and writes across every downstream server, so it requires hardening, patching, and monitoring at a higher level than a single device.
- **Confused deputy risk:** if the aggregator uses a privileged service account downstream and does not enforce upstream authorization, low-privilege upstream users can reach privileged operations.

### Availability and Redundancy

| Concern | Approach |
| --- | --- |
| **Aggregator failure** | Redundant aggregator pair (hot/warm) using the `ServerRedundancy` model; clients fail over using `RedundantServerArray` |
| **Downstream failure** | Mark affected subtree values `BadNoCommunication`; expose connection state as a diagnostic Variable; retry with backoff |
| **Session loss** | `TransferSubscriptions` or recreate subscriptions from configuration |
| **Partial availability** | Continue serving healthy subtrees; do not fail the whole aggregator |
| **Startup ordering** | Aggregator starts even if downstream servers are offline; nodes appear when connections succeed, or placeholders remain with Bad quality |
| **Model changes** | Subscribe to `GeneralModelChangeEvent` or `ModelChangeEvent` downstream and refresh the mirrored structure |

#### Connection State Model

```mermaid
stateDiagram-v2
    [*] --> Configured
    Configured --> Connecting: start
    Connecting --> Browsing: session active
    Browsing --> Mirroring: address space imported
    Mirroring --> Online: subscriptions created
    Online --> Degraded: downstream slow or partial errors
    Degraded --> Online: recovered
    Online --> Offline: connection lost
    Degraded --> Offline: connection lost
    Offline --> Connecting: backoff timer
    Offline --> Configured: disabled by admin
```

### Example: Aggregator Skeleton in Python (asyncua)

The example shows the conceptual pattern of mirroring one downstream server into a local namespace with cached values. It is a simplified outline, not a production implementation. API details vary by library version.

```python
import asyncio
from asyncua import Client, Server, ua

DOWNSTREAMS = {
    "LineA_PLC": "opc.tcp://192.168.10.21:4840",
    "LineB_PLC": "opc.tcp://192.168.10.22:4840",
}
# Nodes to mirror: (downstream namespace URI, browse path)
MIRROR = [
    ("urn:example:plant", ["Pump1", "Temperature"]),
    ("urn:example:plant", ["Pump1", "Setpoint"]),
]

class DataChangeRelay:
    """Receives downstream changes and updates the local mirrored variable."""
    def __init__(self, local_var_map):
        self.local = local_var_map

    async def datachange_notification(self, node, val, data):
        local_var = self.local.get(node.nodeid)
        if local_var is None:
            return
        dv = data.monitored_item.Value  # preserves status and source timestamp
        await local_var.write_value(dv)

async def connect_downstream(name, url, agg_server, agg_idx, folder):
    local_vars = {}
    while True:  # reconnect loop with simple backoff
        try:
            async with Client(url=url, timeout=10) as client:
                sub = await client.create_subscription(500, DataChangeRelay(local_vars))
                for ns_uri, path in MIRROR:
                    idx = await client.get_namespace_index(ns_uri)
                    remote = await client.nodes.objects.get_child(
                        [f"{idx}:{p}" for p in path])
                    local = await folder.add_variable(
                        agg_idx, f"{name}.{'.'.join(path)}", 0.0)
                    if await remote.get_access_level() & ua.AccessLevel.CurrentWrite:
                        await local.set_writable()
                    local_vars[remote.nodeid] = local
                    await sub.subscribe_data_change(remote)
                while True:
                    await asyncio.sleep(1)
        except Exception as exc:
            print(f"[{name}] downstream error: {exc}; retrying in 5 s")
            # Mark cached values as bad here in a real implementation
            await asyncio.sleep(5)

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4850/aggregator/")
    agg_idx = await server.register_namespace("urn:example:aggregator")
    root = await server.nodes.objects.add_folder(agg_idx, "Aggregated")

    tasks = []
    for name, url in DOWNSTREAMS.items():
        folder = await root.add_folder(agg_idx, name)
        tasks.append(asyncio.create_task(
            connect_downstream(name, url, server, agg_idx, folder)))

    async with server:
        await asyncio.gather(*tasks)

asyncio.run(main())
```

Notes:

- Writes from upstream clients to mirrored variables do not reach the downstream device in this skeleton. A real aggregator installs a write callback or a data-source binding that forwards the write and returns the downstream `StatusCode`.
- Quality and timestamps: the example writes the full `DataValue` to preserve status and source timestamp where the library permits; behavior varies by version.
- Production aggregators need security configuration on both sides, resource limits, structure refresh, and audit logging.

**Output** (conceptual): Upstream clients browsing `Objects/Aggregated/LineA_PLC` and `Objects/Aggregated/LineB_PLC` see mirrored variables whose values update as downstream subscriptions deliver changes. If a downstream drops, the reconnect loop retries every 5 seconds.

### Example: Gateway Configuration (Container Deployment, Conceptual)

```yaml
# docker-compose style sketch; image and option names are illustrative
services:
  opcua-gateway:
    image: example/opcua-gateway:1.0
    restart: unless-stopped
    ports:
      - "4840:4840"            # northbound OPC UA endpoint
    volumes:
      - ./pki:/app/pki          # persistent certificates and trust lists
      - ./config:/app/config
    environment:
      ADVERTISED_ENDPOINT: "opc.tcp://gateway.plant.local:4840"
      SECURITY_POLICIES: "Aes256_Sha256_RsaPss,Basic256Sha256"
      SECURITY_MODE: "SignAndEncrypt"
      ALLOW_ANONYMOUS: "false"
      MAX_SESSIONS: "50"
      MAX_MONITORED_ITEMS: "20000"
    networks:
      - ot_zone
      - dmz
```

**Key deployment considerations:** persist the PKI volume so the certificate survives restarts; set the advertised endpoint hostname to match the certificate SAN; apply resource limits; and expose only the required ports.

### Comparison of Patterns

| Criterion | Aggregating Server | Transparent Proxy | Protocol Gateway | Federation / Mesh |
| --- | --- | --- | --- | --- |
| **Main purpose** | Single namespace over many servers | Cross-zone forwarding | Legacy protocol to OPC UA | Peer sharing between sites |
| **Modeling effort** | Medium to high (remapping) | Low | Medium (tag mapping) | High (coordination) |
| **Downstream load** | Low (cached) | Scales with clients | Fixed polling | Varies |
| **Latency added** | Low to moderate | Low | Polling interval | Moderate |
| **Security boundary** | Terminating | Depends on mode | Terminating | Per peer |
| **Failure impact** | Broad (if single) | Broad | Per device group | Partitioned |
| **Semantic harmonization** | Possible | None | Essential | Limited |
| **Typical tooling** | SDK-built or commercial aggregators | Reverse proxy, UA gateway products | Driver-based gateways | Custom |

### Aggregates Clarification (Part 13)

Part 13 **Aggregates** are historical data processing functions a server applies on read of history.

| Aggregate (examples) | Meaning |
| --- | --- |
| `Average` | Mean of values over the processing interval |
| `Minimum` / `Maximum` | Extremes in the interval |
| `Count` | Number of samples |
| `Interpolative` | Value interpolated at interval boundaries |
| `TimeAverage` | Time-weighted average |
| `StartBound` / `EndBound` | Boundary values |
| `DurationGood` / `PercentGood` | Quality-based measures |

Time-weighted average over interval $[t_0, t_1]$ for a piecewise-constant signal:

$$\bar{x}_{tw} = \frac{1}{t_1 - t_0}\sum_{k} x_k \cdot (t_{k+1} - t_k)$$

Aggregating servers that also provide history must decide whether to recompute aggregates locally, forward `HistoryRead` with `ReadProcessedDetails` downstream, or rely on a central historian. Consistent results require consistent bounds and quality handling. [Inference: results can differ between implementations unless behavior is verified]

### Design Checklist

1. **Define the goal**: connection concentration, protocol bridging, zone crossing, semantic harmonization, or cloud export.
2. **Choose the pattern**: aggregating server, protocol gateway, proxy, reverse connect, or a combination.
3. **Design the namespace**: folder-per-source versus enterprise hierarchy; define a stable NodeId mapping scheme.
4. **Decide caching**: cached mirror for constrained devices, pass-through for rarely used nodes.
5. **Plan type handling**: import NodeSets and DataType definitions for all downstream types.
6. **Define quality semantics**: propagate StatusCodes and timestamps; never mask stale data as Good.
7. **Secure both hops**: separate trust lists, strong policies, no downgrade, least-privilege service identity.
8. **Plan identity and audit**: choose service identity versus user impersonation and log accordingly.
9. **Set limits**: sessions, monitored items, queue sizes, rate limits per upstream client.
10. **Plan resilience**: redundancy, reconnection, subscription recovery, partial availability.
11. **Place in the network**: DMZ or conduit, firewall rules, reverse connect when inbound is denied.
12. **Test**: fault injection (downstream offline, slow, restarting), load tests, CTT and interoperability checks.
13. **Monitor**: downstream connection state, notification rate, queue overflows, certificate expiry.

### Common Pitfalls

**Key Points**

- **Namespace index collisions** when several downstream servers use the same indexes or identical NodeIds for different nodes.
- **Unstable NodeIds** across aggregator restarts, which break clients that persisted NodeIds.
- **Masking quality**: replacing downstream Bad or Uncertain status with Good, or overwriting `SourceTimestamp`.
- **Write forwarding omissions**: nodes appear writable but writes do not propagate, or succeed locally without reaching the device.
- **Privilege escalation via a shared service account** with no upstream authorization enforcement.
- **Fan-out overload**: each upstream subscription creating a downstream subscription, instead of sharing one downstream monitored item.
- **Stale structure**: downstream model changes are not detected, so the aggregator exposes removed or outdated nodes.
- **Single aggregator as a single point of failure** without redundancy.
- **Certificate hostname mismatch** when clients reach the aggregator through a DNS alias, load balancer, or container name not listed in the SAN.
- **Breaking end-to-end security expectations**: a terminating aggregator decrypts traffic, so compliance requirements that assume end-to-end encryption may not be met.
- **Polling too aggressively in southbound gateways**, overloading legacy devices or serial links.
- **Confusing Part 13 aggregates with server aggregation** during requirements discussions.
- **Unbounded store-and-forward queues** filling disk on long uplink outages.

### Conclusion

Aggregation and gateway patterns let OPC UA scale from individual devices to plant-wide and enterprise systems while protecting constrained devices, bridging legacy protocols, and respecting network security zones. Aggregating servers provide a unified namespace through client-side connections, namespace remapping, and cached mirroring. Protocol gateways bring non-UA assets into the same information model, northbound gateways push data to cloud and messaging systems, and reverse connect supports zone-crossing under outbound-only firewall rules. Because these components concentrate trust and traffic, successful designs emphasize stable NodeId mapping, faithful quality and timestamp propagation, strict two-sided security, resource limits, and resilience to partial failure.

**Related Topics**

- OPC UA Discovery, LDS, and Global Discovery Server (`GatewayServerUri`, registration)
- OPC UA Server Redundancy and failover models
- OPC UA Part 13 Aggregates and Historical Access
- OPC UA Information Modeling, NodeSet2 import, and Companion Specifications
- OPC UA PubSub over MQTT and Sparkplug B interoperability
- Unified Namespace (UNS) architectures with OPC UA
- IEC 62443 zones, conduits, and DMZ design for OT gateways
- Reverse Connect (Part 6) configuration and firewall design
- Edge computing platforms and containerized OPC UA deployments
- Protocol driver design for Modbus, S7, and EtherNet/IP gateways