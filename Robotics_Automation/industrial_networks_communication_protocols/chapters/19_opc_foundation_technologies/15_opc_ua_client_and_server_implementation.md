## OPC UA Client and Server Implementation


### Overview

Implementing an **OPC UA Client** or **Server** means building (or integrating an SDK for) the protocol stack, the information-model layer, the service layer, and the security layer defined across the **IEC 62541** series (Parts 1-14, 18, and Companion Specifications). A typical implementation exposes or consumes an **Address Space** of Nodes over one or more transport mappings, secured by SecurityPolicies and user authentication.

**Key Points**

- **Server**: hosts an Address Space (Nodes, References, Attributes), serves Browse/Read/Write/Call/Subscription services, enforces security, and optionally publishes PubSub data.
- **Client**: discovers endpoints, opens a SecureChannel, creates and activates a Session, and consumes services (browse, read, write, call methods, subscribe).
- Implementations rarely build the stack from scratch. They use an SDK and concentrate effort on the **information model**, **data source integration**, **security configuration**, and **operational robustness**.
- The stack is split into layers: transport, SecureChannel, services, and address space. Each layer has its own failure modes and tuning parameters.

### Implementation Landscape

| SDK / Stack | Language | License Model | Typical Use |
| --- | --- | --- | --- |
| **open62541** | C (C99) | MPL 2.0 (open source) | Embedded devices, PLCs, gateways |
| **OPC Foundation .NET Standard Stack / UA-.NETStandard** | C# | Open source (RCL / MIT variants per release) [Unverified: current license terms] | Windows/Linux servers, enterprise clients |
| **Eclipse Milo** | Java | EPL 2.0 | JVM services, gateways, SCADA integration |
| **node-opcua** | TypeScript/JavaScript | MIT (core) | Node.js services, edge gateways |
| **asyncua (python-opcua successor)** | Python | LGPL | Prototyping, data pipelines, test tools |
| **Unified Automation SDKs** | C++, .NET, ANSI C | Commercial | Commercial products |
| **Softing, Prosys, Matrikon, Kepware (PTC)** | Various | Commercial | Products and toolkits |
| **Rust crates (e.g., `opcua`)** | Rust | MPL/MIT variants | Memory-safe services [Unverified: maintenance status] |

Selection criteria: target hardware (RAM/flash), supported profiles/facets, PubSub and Security Policy coverage, certification status, license, and long-term maintenance.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA Client/Server Implementation Layers (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">Client/Server Implementation Layers (svg_diagram)</text>
<rect x="30" y="45" width="320" height="60" fill="#e8f0fe" stroke="#1a56db" />
<text x="190" y="68" text-anchor="middle" font-weight="bold">Client Application</text>
<text x="190" y="90" text-anchor="middle">Business logic, HMI, historian, gateway</text>
<rect x="410" y="45" width="320" height="60" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="570" y="68" text-anchor="middle" font-weight="bold">Server Application</text>
<text x="570" y="90" text-anchor="middle">Device/PLC/process data sources</text>
<rect x="30" y="115" width="320" height="55" fill="#fff4e5" stroke="#c77700" />
<text x="190" y="138" text-anchor="middle" font-weight="bold">Client API</text>
<text x="190" y="158" text-anchor="middle">Session, Subscription, MonitoredItem wrappers</text>
<rect x="410" y="115" width="320" height="55" fill="#fff4e5" stroke="#c77700" />
<text x="570" y="138" text-anchor="middle" font-weight="bold">Address Space + Node Managers</text>
<text x="570" y="158" text-anchor="middle">Nodes, References, Type system, data bindings</text>
<rect x="30" y="180" width="700" height="55" fill="#f3e8fd" stroke="#7b1fa2" />
<text x="380" y="203" text-anchor="middle" font-weight="bold">Service Layer (Part 4)</text>
<text x="380" y="223" text-anchor="middle">Discovery, SecureChannel, Session, View, Attribute, Method, Subscription, NodeManagement, Query</text>
<rect x="30" y="245" width="700" height="55" fill="#fce8e6" stroke="#d93025" />
<text x="380" y="268" text-anchor="middle" font-weight="bold">Security Layer</text>
<text x="380" y="288" text-anchor="middle">Certificates, SecurityPolicy, sign/encrypt, user tokens, roles, audit</text>
<rect x="30" y="310" width="700" height="55" fill="#e8eaed" stroke="#3c4043" />
<text x="380" y="333" text-anchor="middle" font-weight="bold">Encoding and Transport Mapping (Part 6)</text>
<text x="380" y="353" text-anchor="middle">UA Binary / JSON / XML over opc.tcp, HTTPS, WebSockets</text>
<rect x="30" y="375" width="700" height="55" fill="#f1f3f4" stroke="#5f6368" />
<text x="380" y="398" text-anchor="middle" font-weight="bold">OS / Network / Hardware</text>
<text x="380" y="418" text-anchor="middle">TCP/IP stack, threads, timers, crypto library (OpenSSL / mbedTLS), PKI storage</text>
</svg>

### Core Concepts for Implementers

#### Address Space Model

| Concept | Description |
| --- | --- |
| **Node** | Basic element; identified by a **NodeId** (`ns=<index>;i=<number>` / `s=<string>` / `g=<guid>` / `b=<opaque>`) |
| **NodeClass** | `Object`, `Variable`, `Method`, `ObjectType`, `VariableType`, `ReferenceType`, `DataType`, `View` |
| **Attribute** | Properties of a node (`NodeId`, `BrowseName`, `DisplayName`, `Value`, `DataType`, `AccessLevel`, etc.) |
| **Reference** | Typed, directed link (for example `HasComponent`, `Organizes`, `HasTypeDefinition`, `HasSubtype`) |
| **Namespace** | URI-identified partition; clients map namespace URIs to local indexes through the `NamespaceArray` |
| **Type system** | Object and Variable types that define the instance structure and enable interoperability |

Namespace index 0 is the OPC UA base namespace; index 1 is typically the local server namespace. Custom models use higher indexes that **can differ between servers and between restarts**, so clients must resolve nodes by namespace URI rather than hard-coded index. [Inference: behavior of index stability depends on the server implementation]

#### Service Sets

| Service Set | Key Services | Purpose |
| --- | --- | --- |
| **Discovery** | `FindServers`, `GetEndpoints`, `RegisterServer2` | Find applications and endpoints |
| **SecureChannel** | `OpenSecureChannel`, `CloseSecureChannel` | Secure association |
| **Session** | `CreateSession`, `ActivateSession`, `CloseSession`, `Cancel` | User context |
| **NodeManagement** | `AddNodes`, `DeleteNodes`, `AddReferences`, `DeleteReferences` | Modify address space (often restricted) |
| **View** | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes` | Navigate |
| **Attribute** | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Data access |
| **Method** | `Call` | Invoke methods |
| **MonitoredItem** | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetMonitoringMode`, `DeleteMonitoredItems` | Sampling and filters |
| **Subscription** | `CreateSubscription`, `Publish`, `Republish`, `ModifySubscription`, `TransferSubscriptions` | Change notifications |

### Connection and Session Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Discovering: connect(url)
    Discovering --> SecureChannelOpen: GetEndpoints + OpenSecureChannel
    SecureChannelOpen --> SessionCreated: CreateSession
    SessionCreated --> SessionActive: ActivateSession (user identity)
    SessionActive --> SessionActive: Read / Write / Call / Publish
    SessionActive --> Reconnecting: network loss or channel error
    Reconnecting --> SecureChannelOpen: reopen channel
    SecureChannelOpen --> SessionActive: ActivateSession on existing session (if not timed out)
    Reconnecting --> Disconnected: give up / backoff exhausted
    SessionActive --> Disconnected: CloseSession + CloseSecureChannel
```

### Server Implementation

#### Responsibilities

1. Bind endpoints (URL, transport profile, SecurityPolicies, SecurityModes, UserTokenPolicies).
2. Load the **Application Instance Certificate** and private key; maintain trust lists.
3. Build the **Address Space**: base types, Companion Specification models, and application nodes.
4. Connect nodes to **data sources** (PLC tags, fieldbus values, databases).
5. Serve Attribute, View, Method, Subscription, and History services.
6. Enforce authorization (access levels, roles, permissions).
7. Manage resources: sessions, channels, subscriptions, monitored items, queue sizes, message limits.
8. Emit audit events and diagnostics.
9. Optionally register with an LDS/GDS and expose PubSub configuration.

#### Data Source Binding Strategies

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Static value store** | Node holds its own value; application writes it | Simplest; application must push updates |
| **Data source callbacks** | Stack invokes application read/write callbacks on demand | Always-fresh data; callback latency affects response time |
| **Periodic sampling thread** | Application samples hardware and updates node values | Decouples I/O from client load |
| **Event-driven push** | Application updates node values on change, stack notifies subscribers | Most efficient for slow-changing data |
| **Proxy / aggregator** | Server forwards to downstream servers or protocols | Adds latency; requires namespace mapping |

#### Example: Minimal Server (C, open62541)

The example shows the general pattern. API names and signatures vary between open62541 versions.

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <signal.h>

static volatile UA_Boolean running = true;
static void stopHandler(int sig) { running = false; }

/* Data source: read callback returning a live value */
static UA_StatusCode
readTemperature(UA_Server *server, const UA_NodeId *sessionId, void *sessionCtx,
                const UA_NodeId *nodeId, void *nodeCtx, UA_Boolean includeSource,
                const UA_NumericRange *range, UA_DataValue *value) {
    UA_Double temp = 21.5;  /* replace with a real sensor read */
    UA_Variant_setScalarCopy(&value->value, &temp, &UA_TYPES[UA_TYPES_DOUBLE]);
    value->hasValue = true;
    return UA_STATUSCODE_GOOD;
}

int main(void) {
    signal(SIGINT, stopHandler);
    signal(SIGTERM, stopHandler);

    UA_Server *server = UA_Server_new();
    UA_ServerConfig *config = UA_Server_getConfig(server);
    UA_ServerConfig_setDefault(config);   /* port 4840, SecurityPolicy None */

    /* Register a custom namespace and keep its index */
    UA_UInt16 ns = UA_Server_addNamespace(server, "urn:example:plant");

    /* Add an Object "Pump1" under the Objects folder */
    UA_NodeId pumpId;
    UA_ObjectAttributes oAttr = UA_ObjectAttributes_default;
    oAttr.displayName = UA_LOCALIZEDTEXT("en-US", "Pump1");
    UA_Server_addObjectNode(server, UA_NODEID_STRING(ns, "Pump1"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_OBJECTSFOLDER),
        UA_NODEID_NUMERIC(0, UA_NS0ID_ORGANIZES),
        UA_QUALIFIEDNAME(ns, "Pump1"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEOBJECTTYPE),
        oAttr, NULL, &pumpId);

    /* Add a Variable "Temperature" with a data source */
    UA_VariableAttributes vAttr = UA_VariableAttributes_default;
    vAttr.displayName = UA_LOCALIZEDTEXT("en-US", "Temperature");
    vAttr.dataType = UA_TYPES[UA_TYPES_DOUBLE].typeId;
    vAttr.accessLevel = UA_ACCESSLEVELMASK_READ;
    UA_DataSource ds;
    ds.read = readTemperature;
    ds.write = NULL;
    UA_Server_addDataSourceVariableNode(server, UA_NODEID_STRING(ns, "Pump1.Temperature"),
        pumpId, UA_NODEID_NUMERIC(0, UA_NS0ID_HASCOMPONENT),
        UA_QUALIFIEDNAME(ns, "Temperature"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEDATAVARIABLETYPE),
        vAttr, ds, NULL, NULL);

    UA_StatusCode rc = UA_Server_run(server, &running);
    UA_Server_delete(server);
    return rc == UA_STATUSCODE_GOOD ? 0 : 1;
}
```

**Output** (conceptual): Server listens on `opc.tcp://<host>:4840`. Browsing `Objects > Pump1 > Temperature` and reading the value returns `21.5` (Double) with `Good` status. The default configuration in this sample exposes an unsecured endpoint and is for development only.

#### Securing the Server (open62541 pattern)

```c
UA_ByteString cert = loadFile("pki/own/certs/server_cert.der");
UA_ByteString key  = loadFile("pki/own/private/server_key.der");

/* Trust list: trusted certs, issuer certs, CRLs (empty here) */
size_t trustSize = 1;
UA_ByteString trustList[1];
trustList[0] = loadFile("pki/trusted/certs/client_cert.der");

UA_ServerConfig_setDefaultWithSecurityPolicies(
    config, 4840, &cert, &key,
    trustList, trustSize,   /* trusted */
    NULL, 0,                /* issuers */
    NULL, 0);               /* CRLs */
```

The function name, parameters, and required build flags (for example, an encryption backend such as mbedTLS or OpenSSL) differ by version. Confirm against the library's release notes.

#### Example: Server in Python (asyncua) with Methods and Events

```python
import asyncio
from asyncua import Server, ua
from asyncua.common.methods import uamethod

@uamethod
def start_pump(parent, speed_rpm: float):
    if speed_rpm < 0 or speed_rpm > 3000:
        return ua.StatusCode(ua.StatusCodes.BadOutOfRange)
    return True

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/plant/")
    server.set_server_name("Plant Demo Server")

    idx = await server.register_namespace("urn:example:plant")
    objects = server.nodes.objects

    pump = await objects.add_object(idx, "Pump1")
    temperature = await pump.add_variable(idx, "Temperature", 20.0)
    setpoint = await pump.add_variable(idx, "Setpoint", 1500.0)
    await setpoint.set_writable()
    await pump.add_method(
        idx, "Start", start_pump,
        [ua.VariantType.Double], [ua.VariantType.Boolean],
    )

    # Custom event type and emitter
    etype = await server.create_custom_event_type(
        idx, "OverTempEvent", ua.ObjectIds.BaseEventType,
        [("Limit", ua.VariantType.Double)],
    )
    evgen = await server.get_event_generator(etype, pump)

    async with server:
        value = 20.0
        while True:
            await asyncio.sleep(1)
            value += 0.5
            await temperature.write_value(value)
            if value > 25.0:
                evgen.event.Message = ua.LocalizedText("Over temperature")
                evgen.event.Severity = 700
                evgen.event.Limit = 25.0
                await evgen.trigger()
                value = 20.0

asyncio.run(main())
```

#### Server Resource Limits

| Limit | Purpose | Typical Consideration |
| --- | --- | --- |
| Max SecureChannels | Bound open channels | Protect against connection floods |
| Max Sessions | Bound user sessions | Memory and CPU |
| Max Subscriptions per session | Bound notification load | Client behavior control |
| Max MonitoredItems (per subscription / total) | Bound sampling work | Main CPU driver |
| Min publishing / sampling interval | Prevent overly aggressive polling | Match hardware capability |
| Max queue size per MonitoredItem | Bound buffering | Memory |
| Max message size / chunk count | Reduce DoS and memory spikes | Must fit largest legitimate Browse/Read |
| Session timeout and channel lifetime | Reclaim stale resources | Affects reconnection behavior |
| Max BrowseContinuationPoints / HistoryContinuationPoints | Bound paging state | Memory |

Embedded servers commonly support a small fixed number of sessions and monitored items, and the `ServerCapabilities` object advertises these limits to clients.

### Client Implementation

#### Responsibilities

1. **Discover** and select an endpoint matching security requirements.
2. **Validate** the server certificate against the trust list.
3. **Establish** SecureChannel and Session with appropriate user identity.
4. **Resolve namespaces** using the server's `NamespaceArray`.
5. **Browse / translate paths** to locate nodes.
6. **Read / write / call** for on-demand access.
7. **Subscribe** for efficient change notification.
8. **Handle faults**: timeouts, channel renewal, reconnection, subscription transfer.
9. **Manage resources**: release continuation points, delete unused subscriptions.

#### Polling vs. Subscription

| Approach | Mechanism | Suitable For | Drawback |
| --- | --- | --- | --- |
| **Read polling** | Repeated `Read` calls | Infrequent, on-demand values | High overhead at scale; no change semantics |
| **Subscription + MonitoredItem** | Server samples and sends only changes | Continuous monitoring, HMI, historian feed | Needs tuning of intervals, queues, deadbands |
| **Events** | Event subscription with filters | Alarms, state transitions | Requires event-capable server model |
| **History read** | `HistoryRead` for time ranges | Trending, backfill after disconnect | Server must support historizing |

#### Subscription Parameters

| Parameter | Meaning |
| --- | --- |
| `RequestedPublishingInterval` | Desired period between Publish responses (ms) |
| `RequestedLifetimeCount` | Publishing cycles without a Publish request before the subscription expires |
| `RequestedMaxKeepAliveCount` | Cycles without data before a keep-alive is sent |
| `MaxNotificationsPerPublish` | Cap per response |
| `Priority` | Relative subscription priority |
| **MonitoredItem** `SamplingInterval` | Server-side sampling period |
| **MonitoredItem** `QueueSize` / `DiscardOldest` | Buffering for values between publishes |
| **DataChangeFilter** (`Trigger`, `DeadbandType`, `DeadbandValue`) | Suppress insignificant changes |

The server "revises" requested values and reports the revised values; clients must use the revised values in timeout logic. The constraint commonly required is:

$$\text{LifetimeCount} \geq 3 \times \text{MaxKeepAliveCount}$$

#### Example: Client in Python (asyncua) with Subscription

```python
import asyncio
from asyncua import Client, ua

class Handler:
    def datachange_notification(self, node, val, data):
        print(f"[change] {node} = {val}")

    def event_notification(self, event):
        print(f"[event] {event.Message.Text} severity={event.Severity}")

async def main():
    url = "opc.tcp://localhost:4840/plant/"
    async with Client(url=url, timeout=10) as client:
        # Resolve namespace index by URI, not by hard-coded number
        idx = await client.get_namespace_index("urn:example:plant")

        pump = await client.nodes.objects.get_child([f"{idx}:Pump1"])
        temp = await pump.get_child([f"{idx}:Temperature"])
        setp = await pump.get_child([f"{idx}:Setpoint"])

        # On-demand read and write
        print("Temperature:", await temp.read_value())
        await setp.write_value(ua.DataValue(ua.Variant(1800.0, ua.VariantType.Double)))

        # Call a method
        result = await pump.call_method(f"{idx}:Start", 1800.0)
        print("Start result:", result)

        # Subscribe to data changes (500 ms publishing interval)
        handler = Handler()
        sub = await client.create_subscription(500, handler)
        await sub.subscribe_data_change(temp)

        await asyncio.sleep(30)
        await sub.delete()

asyncio.run(main())
```

**Output** (conceptual): Prints the current temperature, writes the setpoint, invokes `Start` and prints `True` when accepted, then prints a `[change]` line whenever the temperature value changes during the 30-second window.

#### Example: Client in C# (.NET Standard Stack), Conceptual Structure

```csharp
// Structure only; class names follow the OPC Foundation .NET Standard stack.
var config = new ApplicationConfiguration {
    ApplicationName = "PlantClient",
    ApplicationType = ApplicationType.Client,
    ApplicationUri  = "urn:example:plantclient",
    SecurityConfiguration = new SecurityConfiguration {
        ApplicationCertificate = new CertificateIdentifier {
            StoreType = "Directory",
            StorePath = "pki/own",
            SubjectName = "CN=PlantClient"
        },
        TrustedPeerCertificates = new CertificateTrustList {
            StoreType = "Directory", StorePath = "pki/trusted"
        },
        RejectedCertificateStore = new CertificateTrustList {
            StoreType = "Directory", StorePath = "pki/rejected"
        },
        AutoAcceptUntrustedCertificates = false   // never true in production
    },
    ClientConfiguration = new ClientConfiguration { DefaultSessionTimeout = 60000 }
};

var endpointDesc = CoreClientUtils.SelectEndpoint(config, "opc.tcp://plc01:4840", useSecurity: true);
var endpoint = new ConfiguredEndpoint(null, endpointDesc, EndpointConfiguration.Create(config));

using var session = await Session.Create(
    config, endpoint, updateBeforeConnect: false, "PlantClientSession",
    60000, new UserIdentity("operator", "password"), null);

var value = await session.ReadValueAsync(new NodeId("ns=2;s=Pump1.Temperature"));
```

Class and method signatures change across stack versions; treat this as a structural outline.

### Browsing and Node Resolution

| Technique | Use | Note |
| --- | --- | --- |
| **Browse** from a known root | Interactive exploration | Handle `ContinuationPoint` and `BrowseNext` |
| **TranslateBrowsePathsToNodeIds** | Resolve a path such as `Objects/Pump1/Temperature` to a NodeId | Efficient, one round trip for many paths |
| **Cache NodeIds** | Avoid repeated resolution | Invalidate on model change or server restart |
| **RegisterNodes** | Hint to server that nodes will be accessed repeatedly | Server may return optimized aliases |
| **Type-based discovery** | Find all instances of a type through `HasTypeDefinition` | Enables generic clients for Companion Specifications |

### Error Handling and StatusCodes

OPC UA uses 32-bit **StatusCodes** where the top two bits indicate severity (Good, Uncertain, Bad).

| Class | Example Codes | Typical Action |
| --- | --- | --- |
| Good | `Good`, `GoodSubscriptionTransferred` | Proceed |
| Uncertain | `UncertainSensorNotAccurate`, `UncertainLastUsableValue` | Use with caution, flag in UI |
| Bad (service) | `BadServiceUnsupported`, `BadTooManyOperations`, `BadTimeout` | Reduce batch size, retry with backoff |
| Bad (security) | `BadSecurityChecksFailed`, `BadCertificateUntrusted`, `BadIdentityTokenRejected`, `BadUserAccessDenied` | Fix trust/credentials; do not retry blindly |
| Bad (node) | `BadNodeIdUnknown`, `BadAttributeIdInvalid`, `BadNotReadable`, `BadNotWritable`, `BadTypeMismatch` | Re-resolve nodes; check model |
| Bad (session) | `BadSessionIdInvalid`, `BadSessionClosed`, `BadSecureChannelIdInvalid` | Reconnect and recreate session |
| Bad (subscription) | `BadSubscriptionIdInvalid`, `BadSequenceNumberUnknown` | Recreate or transfer subscription, use `Republish` |

### Reconnection and Resilience

```mermaid
flowchart TD
    A[Connection lost / Publish timeout] --> B[Mark all values Bad_NoCommunication in client cache]
    B --> C[Try reopen SecureChannel]
    C -->|success| D[Try ActivateSession on existing session]
    D -->|success| E[Republish missed notifications if needed]
    D -->|BadSessionIdInvalid| F[CreateSession + ActivateSession]
    C -->|fail| G[Exponential backoff with jitter]
    G --> C
    F --> H[TransferSubscriptions old session to new session]
    H -->|success| E
    H -->|fail| I[Recreate subscriptions and monitored items]
    I --> E
    E --> J[Normal operation]
```

**Key Points**

- Use **exponential backoff with jitter** to avoid reconnection storms when many clients lose the same server.
- Preserve subscriptions via `TransferSubscriptions` where supported; otherwise recreate monitored items from a client-side definition.
- After reconnecting, re-validate cached namespace indexes by rereading `NamespaceArray`.
- Use **keep-alive** and **publish timeout** detection to identify silent failures, since TCP may not report them promptly.

### Performance Considerations

| Area | Guidance |
| --- | --- |
| **Batching** | Combine many node reads/writes in one service call, within `MaxNodesPerRead` / `MaxNodesPerWrite` from `OperationLimits` |
| **Subscriptions over polling** | Reduces bandwidth and CPU for slowly changing values |
| **Deadbands** | Absolute or percent deadband prevents noise-driven traffic |
| **Publishing interval** | Match process need; values below the real sampling capability waste resources |
| **Queue sizing** | Size `QueueSize` for the worst gap between publishes to avoid losing values |
| **Chunking** | Tune `MaxMessageSize`, `MaxChunkCount`, buffer sizes for large Browse or History responses |
| **Threading** | Separate I/O, sampling, and service-handling threads; avoid blocking in callbacks |
| **Encoding** | UA Binary is more compact and faster than JSON/XML; JSON suits HTTPS/WebSocket gateways |
| **Address space size** | Lazy-load large type trees or use on-demand node managers for large models |

Throughput and latency figures depend on hardware, stack, and model size; benchmark in the target environment. [Inference]

Approximate polling load can be estimated as:

$$R_{req} = \frac{N_{items}}{B \cdot T_{poll}}$$

where $N_{items}$ is the number of nodes, $B$ is the batch size per `Read`, and $T_{poll}$ is the poll period. Subscriptions replace this steady request rate with server-driven notifications.

### Modeling with Companion Specifications and NodeSet Files

| Element | Description |
| --- | --- |
| **NodeSet2.xml** | XML representation of a model (types, instances) that servers import |
| **UA ModelCompiler** | OPC Foundation tool to generate code and NodeSet files from a model design |
| **Companion Specification** | Domain model (for example DI, PADIM, Machinery, Robotics, PackML, PLCopen) |
| **Information Model Reuse** | Import required NodeSets, then extend types instead of redefining |

Typical workflow: design types in a modeling tool, generate a NodeSet2.xml, load it in the server at startup (most SDKs provide an importer), then bind instances to live data.

### Conformance, Profiles, and Testing

| Activity | Tool / Approach |
| --- | --- |
| **Profile selection** | Pick Facets and Profiles from Part 7 that match the product class (for example Micro Embedded Device Server, Standard UA Server, Nano Embedded Device Server) |
| **Compliance testing** | OPC Foundation **Compliance Test Tool (CTT)** |
| **Interoperability** | Test with multiple third-party clients and servers (UaExpert, Prosys OPC UA Browser, Eclipse Milo, open62541 tools) |
| **Security testing** | Certificate edge cases, expired/revoked certificates, malformed messages, fuzzing of the decoder |
| **Load testing** | Many sessions and monitored items, long-duration soak tests |
| **Regression** | Automate connect/browse/read/subscribe scripts in CI |

### Deployment Patterns

| Pattern | Description | Consideration |
| --- | --- | --- |
| **Embedded server in device** | Device exposes its own data | Limited resources; choose a small-footprint stack |
| **Gateway / protocol bridge** | Server maps Modbus/S7/EtherNet/IP/etc. to OPC UA | Keep polling of legacy protocol separate from client load |
| **Aggregating server** | One server exposes many downstream servers | Namespace remapping, session multiplexing |
| **Edge server with cloud uplink** | Local server plus MQTT/PubSub to cloud | Buffer during outages |
| **Containerized server** | Server deployed in Docker/Kubernetes | Stable hostname in certificate, persistent PKI volume, advertised endpoint URL |
| **Redundant pair** | Hot/warm server redundancy | `ServerRedundancy` model, client failover handling |

### Observability and Diagnostics

| Mechanism | Use |
| --- | --- |
| **Server Diagnostics** (`ServerDiagnosticsSummary`, `SessionDiagnosticsArray`, `SubscriptionDiagnosticsArray`) | Inspect live sessions, rates, and errors through OPC UA itself |
| **Audit events** | Security and change tracking |
| **Stack logging** | Enable at debug level during commissioning, reduce in production |
| **Metrics export** | Expose session count, publish latency, queue overflows to Prometheus/OpenTelemetry [Inference: requires custom integration in most SDKs] |
| **Packet capture** | Wireshark includes an OPC UA dissector; encrypted traffic shows headers only |

### Implementation Checklist

**Server**

1. Choose SDK and target Profile/Facets.
2. Define namespace URI(s) and model (NodeSet2 or code).
3. Bind nodes to data sources with bounded, non-blocking callbacks.
4. Configure secure endpoints only, with a managed certificate and trust list.
5. Configure user authentication and role-based permissions.
6. Set resource limits and publish `OperationLimits`.
7. Register with an LDS/GDS if used.
8. Enable audit, diagnostics, and logging.
9. Run CTT and interoperability tests.

**Client**

1. Discover endpoints and choose by security policy/mode, not by position in the list.
2. Validate server certificates; never auto-accept in production.
3. Resolve namespaces by URI.
4. Prefer subscriptions; batch reads/writes within operation limits.
5. Implement reconnection with backoff and subscription recovery.
6. Handle StatusCode severity (Good/Uncertain/Bad) for each value.
7. Release continuation points and delete unused subscriptions.
8. Test against servers with limited resources and slow responses.

### Common Pitfalls

**Key Points**

- **Hard-coded namespace indexes** break when the server restarts or another server is used.
- **Ignoring revised subscription parameters** causes false timeouts or unexpected keep-alive behavior.
- **Blocking inside data-change or read callbacks** stalls the stack's service thread.
- **Unbounded monitored item queues** and oversized subscriptions exhaust memory on embedded servers.
- **Polling at high rates** instead of subscribing overloads both client and server.
- **Shipping with `SecurityPolicy=None` and anonymous write access** enabled from development defaults.
- **Auto-accepting untrusted certificates** in clients removes server authentication.
- **Ignoring `Uncertain` and `Bad` quality** and using the value as if it were good.
- **Not handling `BadTooManyOperations`** when requesting more nodes than `OperationLimits` allow.
- **Leaking sessions, subscriptions, or continuation points** by not closing them on exit or error.
- **Wrong `AccessLevel` vs `UserAccessLevel`**: a node may be writable in principle but denied for the current user.
- **Mismatched endpoint hostnames in containers/NAT**, which fail certificate hostname validation.
- **Time zone and timestamp confusion**: OPC UA `DateTime` is UTC; use `SourceTimestamp` from the device and `ServerTimestamp` from the server correctly.

### Comparison: OPC UA Client/Server vs. Other Integration Approaches

| Aspect | OPC UA Client/Server | Modbus TCP | MQTT | REST/HTTP |
| --- | --- | --- | --- | --- |
| Data model | Rich typed Address Space | Flat registers | Topics/payloads (unstructured) | Resource-defined |
| Discovery/browse | Built in | None | Topic wildcard | API docs / OpenAPI |
| Security | Built in (certificates, policies, roles) | None | TLS, broker ACLs | TLS, tokens |
| Subscriptions | Built in, with filters | Polling only | Native pub/sub | Polling / webhooks / SSE |
| Methods / RPC | Yes (`Call`) | Function codes only | Not native | Yes (endpoints) |
| Footprint | Moderate to large; small profiles exist | Very small | Small | Small to moderate |
| Interoperability semantics | Companion Specifications | Vendor-defined maps | Vendor-defined | Vendor-defined |

### Conclusion

A robust OPC UA client or server implementation rests on four pillars: a well-designed **information model**, correct **service and subscription handling**, a **secure configuration** (certificates, policies, user authentication, roles), and **operational resilience** (resource limits, reconnection, diagnostics). SDK choice should follow target platform, profile coverage, and lifecycle needs. Testing with the Compliance Test Tool and multiple third-party peers is the most reliable way to confirm interoperability before deployment.

**Related Topics**

- OPC UA Information Modeling and NodeSet2 files
- OPC UA Subscriptions, MonitoredItems, and Events in depth
- OPC UA Historical Access and Aggregates
- OPC UA Methods, Programs, and State Machines
- OPC UA Security Model and Global Discovery Server
- OPC UA PubSub implementation (UADP, MQTT, JSON)
- OPC UA Profiles, Facets, and Compliance Test Tool
- Building OPC UA gateways for Modbus, S7, and EtherNet/IP
- OPC UA server redundancy and failover design
- Embedded OPC UA on microcontrollers and real-time operating systems