## OPC UA Server and Client Development


### Introduction and Scope

**OPC UA** (IEC 62541) is a platform-independent, service-oriented architecture for industrial data exchange. It combines a transport and security stack, a set of standardized services, and an information-modeling framework. Developing with OPC UA means implementing one or both of two roles:

- **Server**: an application that owns an *address space* (a graph of nodes) and exposes it through the OPC UA services. It can be embedded in a PLC, CNC, or sensor gateway, or run as an edge or cloud application.
- **Client**: an application that discovers servers, opens a secured session, and browses, reads, writes, subscribes, calls methods, or reads history.

This topic covers the practical side of both roles: SDK selection, node and type creation, session handling, subscriptions, methods, events, security, resilience, testing, and deployment. Code examples use Python (`asyncua`), C (`open62541`), and Node.js (`node-opcua`). **API names and signatures can differ between SDK releases, so verify against the documentation of the version you use.**

**Key Points**

- A server's job is to model data well (types, units, quality, timestamps) and serve it efficiently. A client's job is to be resilient (reconnect, resubscribe, handle bad status codes).
- Prefer **subscriptions** over polling. Prefer **browse paths and namespace URIs** over hardcoded NodeIds.
- Security (certificates, trust lists, policies, user authentication) must be designed at the start. Retrofitting it is costly.
- Standardized semantics come from **Companion Specifications** loaded as NodeSet2 files, not from ad hoc variable names.

---

### Core Concepts Refresher

#### Address Space and Nodes

The **address space** is a graph of **nodes** connected by typed **references**. Every node has a `NodeId` and a set of attributes determined by its **node class**.

| Node class | Purpose | Typical use |
| --- | --- | --- |
| `Object` | Structural element with components | A machine, a drive, a folder |
| `Variable` | Holds a value (`DataValue`) | Temperature, part count |
| `Method` | Callable function with input/output arguments | `Reset`, `StartJob` |
| `View` | Subset of the address space | Rarely used |
| `ObjectType` | Template for objects | `PressType`, `MachineToolType` |
| `VariableType` | Template for variables | `AnalogItemType` |
| `ReferenceType` | Defines a relationship kind | `HasComponent`, `Organizes` |
| `DataType` | Defines a value type | `Double`, enumerations, structures |

A **NodeId** is `(namespaceIndex, identifier)`, where the identifier is numeric, string, GUID, or opaque (for example `ns=2;s=Press01.Temperature`). **Namespace indexes are session-local aliases for namespace URIs.** A client must map URIs to indexes at runtime, because the index for the same URI can differ between servers or restarts.

Key attributes of a Variable: `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, `Historizing`. Every node also has `BrowseName`, `DisplayName`, and `Description`.

Common references: `Organizes` (folder-like grouping), `HasComponent` (part-of), `HasProperty` (metadata), `HasTypeDefinition` (instance-of), `HasSubtype`, `HasModellingRule` (type-instantiation rules), and `GeneratesEvent`.

#### Service Sets

| Service set | Representative services | Role |
| --- | --- | --- |
| Discovery | `FindServers`, `GetEndpoints`, `RegisterServer2` | Locate servers and endpoints |
| SecureChannel | `OpenSecureChannel`, `CloseSecureChannel` | Establish message-level security |
| Session | `CreateSession`, `ActivateSession`, `CloseSession` | Authenticate application and user |
| View | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds` | Navigate the address space |
| Attribute | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Access attributes and history |
| Method | `Call` | Invoke methods |
| MonitoredItem | `CreateMonitoredItems`, `ModifyMonitoredItems` | Define what to watch |
| Subscription | `CreateSubscription`, `Publish`, `Republish` | Deliver notifications |
| NodeManagement | `AddNodes`, `AddReferences` | Remote model editing (rarely enabled) |

**Transport mappings.** The most common is `opc.tcp://` (UA-TCP with binary encoding). HTTPS and WebSocket mappings exist, and OPC UA PubSub (UDP, MQTT, AMQP) provides a separate publish/subscribe model for one-to-many distribution.

---

### Architecture and SDK Landscape

(svg_diagram) The diagram below shows the layering of a typical OPC UA client and server and the services between them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA Client and Server Layers (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">OPC UA Client and Server Layers (svg_diagram)</text>
<text x="160" y="62" text-anchor="middle" font-weight="bold" fill="#111111">Client application</text>
<text x="740" y="62" text-anchor="middle" font-weight="bold" fill="#111111">Server application</text>
<rect x="20" y="75" width="280" height="55" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="160" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Application logic</text>
<text x="160" y="116" text-anchor="middle" fill="#111111">MES, SCADA, analytics, UI</text>
<rect x="20" y="145" width="280" height="55" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="160" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Client SDK API</text>
<text x="160" y="186" text-anchor="middle" fill="#111111">browse, read, write, subscribe, call</text>
<rect x="20" y="215" width="280" height="55" rx="8" fill="#e6f4ea" stroke="#2e6b3f" />
<text x="160" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Session and subscription layer</text>
<text x="160" y="256" text-anchor="middle" fill="#111111">keep-alive, publish queue, reconnect</text>
<rect x="20" y="285" width="280" height="55" rx="8" fill="#f3e8f7" stroke="#6c3483" />
<text x="160" y="308" text-anchor="middle" font-weight="bold" fill="#111111">SecureChannel</text>
<text x="160" y="326" text-anchor="middle" fill="#111111">sign, encrypt, certificates</text>
<rect x="20" y="355" width="280" height="55" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="160" y="378" text-anchor="middle" font-weight="bold" fill="#111111">Transport</text>
<text x="160" y="396" text-anchor="middle" fill="#111111">UA-TCP binary, HTTPS, WebSocket</text>
<rect x="600" y="75" width="280" height="55" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="740" y="98" text-anchor="middle" font-weight="bold" fill="#111111">Data sources</text>
<text x="740" y="116" text-anchor="middle" fill="#111111">PLC tags, drivers, DB, simulation</text>
<rect x="600" y="145" width="280" height="55" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="740" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Address space and node manager</text>
<text x="740" y="186" text-anchor="middle" fill="#111111">types, instances, namespaces</text>
<rect x="600" y="215" width="280" height="55" rx="8" fill="#e6f4ea" stroke="#2e6b3f" />
<text x="740" y="238" text-anchor="middle" font-weight="bold" fill="#111111">Session, subscription, sampling engine</text>
<text x="740" y="256" text-anchor="middle" fill="#111111">monitored items, queues, limits</text>
<rect x="600" y="285" width="280" height="55" rx="8" fill="#f3e8f7" stroke="#6c3483" />
<text x="740" y="308" text-anchor="middle" font-weight="bold" fill="#111111">SecureChannel</text>
<text x="740" y="326" text-anchor="middle" fill="#111111">policies, trust list, user auth</text>
<rect x="600" y="355" width="280" height="55" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="740" y="378" text-anchor="middle" font-weight="bold" fill="#111111">Transport</text>
<text x="740" y="396" text-anchor="middle" fill="#111111">opc.tcp listener</text>
<line x1="300" y1="382" x2="598" y2="382" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<line x1="598" y1="392" x2="302" y2="392" stroke="#333333" stroke-width="2" marker-end="url(#arr2)" />
<text x="450" y="350" text-anchor="middle" fill="#333333">Requests and responses</text>
<text x="450" y="368" text-anchor="middle" fill="#333333">Publish notifications</text>
<text x="450" y="440" text-anchor="middle" fill="#333333">Both roles use the same stack layers. Services map to the layers above transport.</text>
</svg>

#### SDK Options

| SDK | Language | Role support | Notes |
| --- | --- | --- | --- |
| **open62541** | C (C99) | Client and server | Small footprint, suited to embedded systems; NodeSet compiler for generating model code; MPL-2.0 |
| **asyncua** | Python (asyncio) | Client and server | Fast prototyping, tooling, test servers; LGPL-3.0 |
| **node-opcua** | Node.js / TypeScript | Client and server | Strong for gateways and web back ends; MIT |
| **Eclipse Milo** | Java | Client and server | JVM integration; EPL-2.0 |
| **UA-.NETStandard** (OPC Foundation) | C# / .NET | Client and server | Reference-quality implementation, includes sample servers and GDS; check current license terms |
| **async-opcua / opcua crates** | Rust | Client and server | Memory safety, edge services [Unverified] maturity varies by crate |
| **gopcua** | Go | Primarily client | Lightweight clients and agents [Unverified] server coverage is limited |
| Commercial SDKs (Unified Automation, Softing, Prosys, Matrikon, etc.) | C++, Java, .NET | Client and server | Certified profiles, support contracts, ready-made modeling tools |

Always confirm license terms and the supported **conformance units and profiles** (for example, Micro Embedded Device Server, Standard UA Server, Historical Access, Alarms and Conditions) against your requirements.

---

### Development Workflow

```mermaid
flowchart TD
    A["Define use cases and consumers"] --> B["Select information model: companion spec or custom"]
    B --> C["Choose SDK and profile"]
    C --> D["Create or import types and namespaces"]
    D --> E["Instantiate objects and bind data sources"]
    E --> F["Configure security: certificates, policies, users"]
    F --> G["Set limits: sessions, subscriptions, monitored items"]
    G --> H["Test with generic client and conformance tools"]
    H --> I["Deploy, monitor, version the model"]
    I -->|"model or spec changes"| D
```

---

### Server Development

A server implementation has five concerns: the **model** (types and instances), the **data binding** (how values reach nodes), the **services** (read, write, methods, events, history), the **security configuration**, and the **operational limits**.

#### A Typed Python Server

This server defines a type with mandatory members, instantiates it, adds a method, and raises a custom event.

**Example**

```python
import asyncio
import random

from asyncua import Server, ua
from asyncua.common.methods import uamethod

NS_URI = "http://example.com/UA/Press/"
APP_URI = "urn:example:opcua:press-server"

state = {"count": 0}


@uamethod
def reset_counter(parent, new_value):
    """`parent` is the NodeId of the owning object; return values map to output arguments."""
    state["count"] = int(new_value)
    return True


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/press")
    server.set_server_name("Press Line Server")
    server.set_application_uri(APP_URI)  # signature varies slightly across releases
    idx = await server.register_namespace(NS_URI)

    # --- Type definition ---
    press_type = await server.nodes.base_object_type.add_object_type(idx, "PressType")
    temp_decl = await press_type.add_variable(idx, "Temperature", 0.0)
    await temp_decl.set_modelling_rule(True)  # Mandatory
    cnt_decl = await press_type.add_variable(
        idx, "PartCount", ua.Variant(0, ua.VariantType.UInt32))
    await cnt_decl.set_modelling_rule(True)

    # --- Instance created from the type ---
    press = await server.nodes.objects.add_object(idx, "Press01", objecttype=press_type)
    temp = await press.get_child([f"{idx}:Temperature"])
    count = await press.get_child([f"{idx}:PartCount"])

    # --- Method ---
    await press.add_method(
        idx, "ResetCounter", reset_counter,
        [ua.VariantType.UInt32], [ua.VariantType.Boolean])

    # --- Custom event type and generator ---
    ev_type = await server.create_custom_event_type(
        idx, "OverTemperatureEventType", ua.ObjectIds.BaseEventType,
        [("CurrentTemperature", ua.VariantType.Double)])
    ev_gen = await server.get_event_generator(ev_type, press)

    async with server:
        print("Server running at opc.tcp://0.0.0.0:4840/press")
        while True:
            await asyncio.sleep(1)
            t = 60.0 + random.uniform(-2.0, 8.0)
            state["count"] += 1
            await temp.write_value(t)
            await count.write_value(ua.Variant(state["count"], ua.VariantType.UInt32))
            if t > 66.0:
                ev_gen.event.Message = ua.LocalizedText(f"Over temperature: {t:.1f}")
                ev_gen.event.Severity = 700
                ev_gen.event.CurrentTemperature = t
                await ev_gen.trigger()


if __name__ == "__main__":
    asyncio.run(main())
```

Notes:

- The `Mandatory` modelling rule causes children to be created automatically when an instance of the type is created.
- Variables are read-only for clients by default. Call `set_writable()` only for nodes that clients are meant to modify.
- Engineering units and ranges belong in properties such as `EngineeringUnits` and `EURange`, typically by using `AnalogItemType` variables. Many companion specifications require this.

#### Enabling Security on the Python Server

```python
await server.load_certificate("certs/server_cert.der")
await server.load_private_key("certs/server_key.pem")
server.set_security_policy([
    ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt,
    ua.SecurityPolicyType.Basic256Sha256_Sign,
])
```

Call these after `init()` and before the server starts. Omit `NoSecurity` from the policy list in production. Trust-list and user-manager hooks are SDK specific, so consult the documentation for your release.

#### A Minimal C Server with open62541

**Example**

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <signal.h>
#include <stdlib.h>

static volatile UA_Boolean running = true;
static void stopHandler(int sig) { (void)sig; running = false; }

static UA_StatusCode
resetCallback(UA_Server *server, const UA_NodeId *sessionId, void *sessionContext,
              const UA_NodeId *methodId, void *methodContext,
              const UA_NodeId *objectId, void *objectContext,
              size_t inputSize, const UA_Variant *input,
              size_t outputSize, UA_Variant *output) {
    if(inputSize != 1 ||
       !UA_Variant_hasScalarType(&input[0], &UA_TYPES[UA_TYPES_UINT32]))
        return UA_STATUSCODE_BADINVALIDARGUMENT;
    UA_UInt32 newValue = *(UA_UInt32 *)input[0].data;
    UA_Boolean ok = true;
    UA_Variant_setScalarCopy(output, &ok, &UA_TYPES[UA_TYPES_BOOLEAN]);
    UA_LOG_INFO(UA_Log_Stdout, UA_LOGCATEGORY_USERLAND,
                "ResetCounter called with %u", (unsigned)newValue);
    return UA_STATUSCODE_GOOD;
}

static void addPress(UA_Server *server, UA_UInt16 ns) {
    /* Object */
    UA_ObjectAttributes oAttr = UA_ObjectAttributes_default;
    oAttr.displayName = UA_LOCALIZEDTEXT("en-US", "Press01");
    UA_Server_addObjectNode(server, UA_NODEID_STRING(ns, "Press01"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_OBJECTSFOLDER),
        UA_NODEID_NUMERIC(0, UA_NS0ID_ORGANIZES),
        UA_QUALIFIEDNAME(ns, "Press01"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEOBJECTTYPE), oAttr, NULL, NULL);

    /* Variable */
    UA_VariableAttributes vAttr = UA_VariableAttributes_default;
    UA_Double temp = 21.5;
    UA_Variant_setScalar(&vAttr.value, &temp, &UA_TYPES[UA_TYPES_DOUBLE]);
    vAttr.displayName = UA_LOCALIZEDTEXT("en-US", "Temperature");
    vAttr.dataType = UA_TYPES[UA_TYPES_DOUBLE].typeId;
    vAttr.accessLevel = UA_ACCESSLEVELMASK_READ;
    UA_Server_addVariableNode(server, UA_NODEID_STRING(ns, "Press01.Temperature"),
        UA_NODEID_STRING(ns, "Press01"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_HASCOMPONENT),
        UA_QUALIFIEDNAME(ns, "Temperature"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEDATAVARIABLETYPE), vAttr, NULL, NULL);

    /* Method */
    UA_Argument inArg;  UA_Argument_init(&inArg);
    inArg.name = UA_STRING("NewValue");
    inArg.description = UA_LOCALIZEDTEXT("en-US", "New counter value");
    inArg.dataType = UA_TYPES[UA_TYPES_UINT32].typeId;
    inArg.valueRank = UA_VALUERANK_SCALAR;

    UA_Argument outArg; UA_Argument_init(&outArg);
    outArg.name = UA_STRING("Success");
    outArg.description = UA_LOCALIZEDTEXT("en-US", "Success flag");
    outArg.dataType = UA_TYPES[UA_TYPES_BOOLEAN].typeId;
    outArg.valueRank = UA_VALUERANK_SCALAR;

    UA_MethodAttributes mAttr = UA_MethodAttributes_default;
    mAttr.displayName = UA_LOCALIZEDTEXT("en-US", "ResetCounter");
    mAttr.executable = true;
    mAttr.userExecutable = true;
    UA_Server_addMethodNode(server, UA_NODEID_STRING(ns, "Press01.ResetCounter"),
        UA_NODEID_STRING(ns, "Press01"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_HASCOMPONENT),
        UA_QUALIFIEDNAME(ns, "ResetCounter"),
        mAttr, &resetCallback, 1, &inArg, 1, &outArg, NULL, NULL);
}

int main(void) {
    signal(SIGINT, stopHandler);
    signal(SIGTERM, stopHandler);

    UA_Server *server = UA_Server_new();
    /* In some releases UA_Server_new() already applies a default configuration;
       the explicit call below is required in others. Check your release. */
    UA_ServerConfig_setDefault(UA_Server_getConfig(server));

    UA_UInt16 ns = UA_Server_addNamespace(server, "http://example.com/UA/Press/");
    addPress(server, ns);

    UA_StatusCode rv = UA_Server_run(server, &running);
    UA_Server_delete(server);
    return rv == UA_STATUSCODE_GOOD ? EXIT_SUCCESS : EXIT_FAILURE;
}
```

**CMake sketch**

```plaintext
cmake_minimum_required(VERSION 3.13)
project(press_server C)
find_package(open62541 REQUIRED)
add_executable(press_server main.c)
target_link_libraries(press_server open62541::open62541)
```

Encryption support is a build option of the library (for example a Mbed TLS or OpenSSL backend), and option names differ between releases. Update the live value from application code with `UA_Server_writeValue()`.

#### Data Binding Patterns

| Pattern | How it works | Use when |
| --- | --- | --- |
| **Push (value cache)** | A background task reads the device and writes values into nodes | Default choice; reads are fast and decoupled from slow devices |
| **Data source (callbacks)** | The SDK calls your read/write callbacks on each access | Value is cheap to compute, or writes must trigger device actions |
| **Mirror and bridge** | A gateway server mirrors another system (MTConnect, Modbus, MQTT, database) | Legacy equipment, protocol translation |
| **Event-driven** | Device changes trigger writes and event generation | Alarm sources, state machines |

Avoid blocking I/O inside read callbacks. A slow callback stalls the sampling engine and can delay every client.

#### Server Limits and Configuration

Servers must bound their resource use. Typical limits (names vary by SDK and are exposed in the `ServerCapabilities` object):

| Limit | Purpose |
| --- | --- |
| Maximum sessions | Prevent session exhaustion |
| Maximum subscriptions per session / total | Bound publish load |
| Maximum monitored items per subscription / total | Bound sampling load |
| Minimum publishing and sampling intervals | Prevent excessive rates |
| `OperationLimits` (`MaxNodesPerRead`, `MaxNodesPerWrite`, `MaxNodesPerBrowse`, `MaxNodesPerMethodCall`) | Bound the cost of a single request |
| Session and secure-channel timeouts | Reclaim abandoned resources |
| Maximum message and chunk sizes | Bound memory per request |

Servers **revise** client-requested parameters (publishing interval, queue size, session timeout), and clients must read back the revised values rather than assume the requested ones.

**Threading.** Server APIs are generally not thread-safe unless the SDK is built and documented for multithreaded use. With asyncio SDKs, keep node updates in the event loop. With C SDKs, consult the documentation on locking or marshal updates into the server's iteration context.

---

### Client Development

#### Session Lifecycle

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: GetEndpoints
    S-->>C: Endpoints, security policies, user token types
    C->>S: OpenSecureChannel
    S-->>C: Channel established
    C->>S: CreateSession
    S-->>C: Session ID, server certificate, revised timeout
    C->>S: ActivateSession with user identity
    S-->>C: Session active
    C->>S: TranslateBrowsePathsToNodeIds
    S-->>C: NodeIds
    C->>S: CreateSubscription
    C->>S: CreateMonitoredItems
    loop Every publishing interval
        C->>S: Publish
        S-->>C: DataChange and Event notifications, acknowledgements
    end
    C->>S: CloseSession and CloseSecureChannel
```

Steps a robust client follows:

1. **Discover** the endpoint (`GetEndpoints`) and select one whose security mode and policy meet your policy.
2. **Validate** the server certificate against the client trust list.
3. **Create and activate** the session with a user identity token.
4. **Resolve namespaces** by URI (`NamespaceArray`) and resolve NodeIds by browse path.
5. **Create subscriptions and monitored items**, then process notifications.
6. **Maintain** the session with keep-alive traffic and re-establish it on failure.

#### A Python Client

**Example**

```python
import asyncio
import os

from asyncua import Client, ua

URL = "opc.tcp://192.168.10.50:4840/press"
NS_URI = "http://example.com/UA/Press/"


class Handler:
    def datachange_notification(self, node, val, data):
        mi = data.monitored_item.Value
        print(f"DATA  {node.nodeid.to_string()} = {val} "
              f"status={mi.StatusCode_.name} src={mi.SourceTimestamp}")

    def event_notification(self, event):
        print(f"EVENT severity={event.Severity} message={event.Message.Text}")

    def status_change_notification(self, status):
        print("Subscription status change:", status)


async def main():
    client = Client(url=URL, timeout=10)
    # Security (omit for an unsecured test server):
    # await client.set_security_string(
    #     "Basic256Sha256,SignAndEncrypt,"
    #     "certs/client_cert.der,certs/client_key.pem,certs/server_cert.der")
    # client.set_user("operator")
    # client.set_password(os.environ["OPCUA_PASSWORD"])

    async with client:
        idx = await client.get_namespace_index(NS_URI)
        press = await client.nodes.objects.get_child([f"{idx}:Press01"])
        temp = await press.get_child([f"{idx}:Temperature"])
        count = await press.get_child([f"{idx}:PartCount"])

        # Read
        print("Temperature:", await temp.read_value())

        # Batch read (a single Read service call)
        values = await client.read_values([temp, count])
        print("Batch:", values)

        # Method call
        ok = await press.call_method(f"{idx}:ResetCounter", 0)
        print("ResetCounter ->", ok)

        # Subscriptions: data changes and events
        sub = await client.create_subscription(500, Handler())
        await sub.subscribe_data_change([temp, count])
        await sub.subscribe_events(press)

        await asyncio.sleep(30)
        await sub.delete()


asyncio.run(main())
```

**Output** (illustrative)

```plaintext
Temperature: 62.4
Batch: [62.4, 118]
ResetCounter -> True
DATA  ns=2;i=2002 = 61.9 status=Good src=2026-01-01 08:30:01.120000
DATA  ns=2;i=2003 = 1 status=Good src=2026-01-01 08:30:01.120000
EVENT severity=700 message=Over temperature: 67.3
```

Read secrets from the environment or a secret store, never from source code.

#### A Node.js Client

**Example**

```javascript
const {
  OPCUAClient, MessageSecurityMode, SecurityPolicy, AttributeIds,
  TimestampsToReturn, ClientSubscription, ClientMonitoredItem,
} = require("node-opcua");

const url = "opc.tcp://192.168.10.50:4840/press";

async function main() {
  const client = OPCUAClient.create({
    applicationName: "PressMonitor",
    connectionStrategy: { initialDelay: 1000, maxRetry: 5 },
    securityMode: MessageSecurityMode.None,        // use SignAndEncrypt in production
    securityPolicy: SecurityPolicy.None,           // for example Basic256Sha256
    endpointMustExist: false,
  });

  try {
    await client.connect(url);
    const session = await client.createSession();

    const dv = await session.read({
      nodeId: "ns=2;s=Press01.Temperature",
      attributeId: AttributeIds.Value,
    });
    console.log("Temperature:", dv.value.value);

    const subscription = ClientSubscription.create(session, {
      requestedPublishingInterval: 1000,
      requestedLifetimeCount: 100,
      requestedMaxKeepAliveCount: 10,
      maxNotificationsPerPublish: 100,
      publishingEnabled: true,
      priority: 10,
    });

    const item = ClientMonitoredItem.create(
      subscription,
      { nodeId: "ns=2;s=Press01.Temperature", attributeId: AttributeIds.Value },
      { samplingInterval: 500, discardOldest: true, queueSize: 10 },
      TimestampsToReturn.Both
    );
    item.on("changed", (d) => console.log("changed:", d.value.value));

    await new Promise((r) => setTimeout(r, 20000));
    await subscription.terminate();
    await session.close();
  } finally {
    await client.disconnect();
  }
}

main().catch((e) => { console.error(e); process.exit(1); });
```

The hardcoded `ns=2` is for illustration only. Production code resolves the namespace index from `NamespaceArray` at runtime.

#### Client API Equivalents in C (open62541)

| Task | Representative function |
| --- | --- |
| Create and configure | `UA_Client_new`, `UA_ClientConfig_setDefault` |
| Connect | `UA_Client_connect` |
| Read / write value | `UA_Client_readValueAttribute`, `UA_Client_writeValueAttribute` |
| Browse | `UA_Client_Service_browse` |
| Call method | `UA_Client_call` |
| Subscribe | `UA_Client_Subscriptions_create`, `UA_Client_MonitoredItems_createDataChange` |
| Drive the event loop | `UA_Client_run_iterate` |
| Cleanup | `UA_Client_delete` |

Function names and signatures differ between releases, so check the headers of your installed version.

#### Resilience and Reconnection

Networks drop, servers restart, and sessions expire. A client should treat connection loss as a normal state.

```mermaid
flowchart TD
    A["Connect and create session"] --> B["Resolve namespaces and NodeIds"]
    B --> C["Create subscriptions and monitored items"]
    C --> D["Process notifications and check connection"]
    D -->|"healthy"| D
    D -->|"error or timeout"| E["Close resources"]
    E --> F["Wait: exponential backoff plus jitter"]
    F --> A
```

Backoff with jitter after $k$ consecutive failures:

$$T_{retry} = \min\left(T_{max},\; T_0 \cdot 2^{k}\right) + J$$

where $T_0$ is the initial delay, $T_{max}$ the cap, and $J$ a random jitter term that prevents many clients from reconnecting at the same instant.

**Example**

```python
import asyncio
import random

from asyncua import Client, ua

URL = "opc.tcp://192.168.10.50:4840/press"


class Handler:
    def datachange_notification(self, node, val, data):
        print(node.nodeid.to_string(), val)


async def run_forever():
    delay = 1.0
    while True:
        try:
            async with Client(url=URL, timeout=10) as client:
                idx = await client.get_namespace_index("http://example.com/UA/Press/")
                temp = await client.nodes.objects.get_child(
                    [f"{idx}:Press01", f"{idx}:Temperature"])
                sub = await client.create_subscription(500, Handler())
                await sub.subscribe_data_change(temp)
                delay = 1.0  # connected: reset backoff
                while True:
                    await asyncio.sleep(2)
                    await client.check_connection()  # raises if the connection is lost
        except (ConnectionError, asyncio.TimeoutError, OSError, ua.UaError) as exc:
            wait = delay + random.uniform(0, delay / 2)
            print(f"Connection problem ({exc!r}); retrying in {wait:.1f}s")
            await asyncio.sleep(wait)
            delay = min(delay * 2, 60.0)


asyncio.run(run_forever())
```

After any reconnect, **recreate the subscription state you need** (or use the SDK's transfer-subscriptions support where available), and re-resolve NodeIds, since a server restart can change namespace indexes.

#### Batching

Per-request overhead dominates for many small calls. Group nodes into one `Read`, `Write`, `Browse`, or `CreateMonitoredItems` call, but stay within the server's `OperationLimits`. For large address spaces, page results with `BrowseNext` and the continuation point.

---

### Information Modeling in Code

#### Types, Instances, and Modelling Rules

| Concept | Purpose |
| --- | --- |
| ObjectType | Reusable structure (for example `PressType`) |
| Modelling rule `Mandatory` | Child is always created with each instance |
| Modelling rule `Optional` | Child may be created |
| Modelling rule `MandatoryPlaceholder` / `OptionalPlaceholder` | Zero or more instances of a family of children |
| `HasTypeDefinition` | Links an instance to its type |
| Subtyping (`HasSubtype`) | Specialization (a `HydraulicPressType` derived from `PressType`) |

Types let clients write generic code ("find all instances of `MachineToolType`") instead of relying on name conventions.

#### Loading Companion Specifications (NodeSet2)

Companion specifications are published as **NodeSet2 XML** files. Servers load them to inherit the standard types, and clients can read the types from the server's address space.

**Example** (`asyncua`)

```python
await server.init()
# Load base dependencies first, then dependent specifications.
await server.import_xml("nodesets/Opc.Ua.Di.NodeSet2.xml")
await server.import_xml("nodesets/Opc.Ua.Machinery.NodeSet2.xml")
await server.load_data_type_definitions()  # generate Python classes for structures and enums
```

For open62541, a **nodeset compiler** converts NodeSet2 XML into C source that creates the nodes at startup. For .NET, the `ModelCompiler` generates classes from a model design file. Load order matters because each NodeSet declares its dependencies by namespace URI.

#### Using Standard Metadata

- Use `AnalogItemType` for analog values with `EURange` and `EngineeringUnits`.
- Use `TwoStateDiscreteType` and `MultiStateDiscreteType` for states with labeled values.
- Use enumeration DataTypes rather than bare integers where the specification provides them.
- Populate vendor identification (manufacturer, model, serial number) through the standard device nameplate types.

---

### Data Types, Quality, and Timestamps

#### Data Model Primitives

| Element | Description |
| --- | --- |
| Built-in types | `Boolean`, `SByte`, `Byte`, `Int16/32/64`, `UInt16/32/64`, `Float`, `Double`, `String`, `DateTime`, `Guid`, `ByteString`, `NodeId`, `LocalizedText`, `QualifiedName`, `StatusCode`, `Variant`, `DataValue`, `ExtensionObject` |
| `ValueRank` | `-1` scalar, `0` one or more dimensions, `1` one-dimensional array, `-2` any, `-3` scalar or one-dimensional |
| `DataValue` | Bundle of `Value`, `StatusCode`, `SourceTimestamp`, `ServerTimestamp` |
| Structures, Unions, Enumerations, OptionSets | User-defined data types described by `DataTypeDefinition` |

`DateTime` is expressed as the number of 100 ns intervals since 1601-01-01 UTC.

#### Status Codes Carry Quality

Every value has a `StatusCode` with a severity of **Good**, **Uncertain**, or **Bad**. A server should set a Bad or Uncertain status when the underlying source is unavailable or unreliable, instead of leaving a stale value marked Good. A client should never treat a value with a Bad status as a valid measurement.

#### Timestamps

- `SourceTimestamp`: when the value was acquired at the source (the device or driver).
- `ServerTimestamp`: when the server produced the value.

Provide the source timestamp whenever you have it. Analytics depends on acquisition time, not on the time the server happened to publish.

**Example** (writing a value with status and source time; keyword names and server-side handling can vary by `asyncua` release)

```python
from datetime import datetime, timezone
from asyncua import ua

dv = ua.DataValue(
    ua.Variant(63.2, ua.VariantType.Double),
    StatusCode_=ua.StatusCode(ua.StatusCodes.Good),
    SourceTimestamp=datetime.now(timezone.utc),
)
await temp.write_value(dv)

bad = ua.DataValue(
    ua.Variant(None, ua.VariantType.Double),
    StatusCode_=ua.StatusCode(ua.StatusCodes.BadSensorFailure),
)
await temp.write_value(bad)
```

---

### Subscriptions and Monitored Items

A **subscription** is a server-side container that periodically sends **notifications** collected by its **monitored items**. Each monitored item samples an attribute (or listens for events), filters the results, queues them, and hands them to the subscription for delivery at the next publishing cycle.

#### Parameters

| Parameter | Level | Meaning |
| --- | --- | --- |
| `PublishingInterval` ($T_p$) | Subscription | How often the server sends a `Publish` response |
| `LifetimeCount` ($N_{life}$) | Subscription | Publishing cycles without a client `Publish` request before the subscription is deleted |
| `MaxKeepAliveCount` ($N_{ka}$) | Subscription | Cycles without data before the server sends a keep-alive |
| `MaxNotificationsPerPublish` | Subscription | Upper bound on notifications per response |
| `Priority` | Subscription | Relative order among subscriptions |
| `SamplingInterval` ($T_s$) | Monitored item | How often the server samples the node |
| `QueueSize` ($Q$), `DiscardOldest` | Monitored item | Buffering between publish cycles and overflow policy |
| `Filter` | Monitored item | Data-change trigger and deadband, or event filter |
| `MonitoringMode` | Monitored item | Disabled, Sampling, or Reporting |

Timing relationships:

$$T_{keepalive} = N_{ka} \cdot T_p \qquad T_{lifetime} = N_{life} \cdot T_p$$

The specification requires the lifetime count to be at least three times the keep-alive count:

$$N_{life} \ge 3 \cdot N_{ka}$$

For example, $T_p = 1000$ ms, $N_{ka} = 10$, and $N_{life} = 30$ gives a keep-alive at most every 10 s and a subscription lifetime of 30 s.

**Queue sizing.** To avoid dropping samples when every sample is a change, size the queue so that all samples between two publish cycles fit:

$$Q \ge \left\lceil \frac{T_p}{T_s} \right\rceil$$

**Server load.** The sampling rate the server must sustain across $N$ monitored items is:

$$R_{sample} = \sum_{i=1}^{N} \frac{1}{T_{s,i}}$$

For instance, 5,000 items sampled every 500 ms require $5000 / 0.5 = 10{,}000$ samples per second.

#### Filters and Deadbands

| Filter setting | Effect |
| --- | --- |
| `DataChangeTrigger = Status` | Report only on status change |
| `DataChangeTrigger = StatusValue` (common default) | Report on status or value change |
| `DataChangeTrigger = StatusValueTimestamp` | Also report when only the timestamp changes |
| Absolute deadband | Suppress changes smaller than a fixed amount |
| Percent deadband | Suppress changes smaller than a percentage of the `EURange` (requires the range to be defined) |

Deadbands reduce traffic for noisy analog signals. Choose them from process knowledge, not arbitrarily.

#### Reliability Mechanisms

- Each notification message has a **sequence number**. The client acknowledges received sequence numbers in its next `Publish` request.
- If a message is lost, the client can call `Republish` for the missing sequence number while the server still retains it.
- Keep a **pool of outstanding `Publish` requests** (SDKs usually manage this) so the server always has a request available to respond to.

---

### Methods and Events

#### Methods

- A method is a node whose `InputArguments` and `OutputArguments` properties describe its signature.
- The `Call` service takes the **object NodeId** and the **method NodeId**, so the same method definition can be invoked on different object instances.
- Validate every input in the server (count, types, ranges). Return specific status codes such as `BadInvalidArgument` or `BadUserAccessDenied`, and use per-argument results for detail.
- Keep methods short-running. For long operations, return immediately and expose progress through a state variable, or use the program-state-machine pattern or a job-object pattern defined by many companion specifications.

#### Events and Alarms

- An **event** is a transient notification of type `BaseEventType` or a subtype, with fields such as `EventId`, `EventType`, `SourceNode`, `SourceName`, `Time`, `Message`, and `Severity`.
- A client subscribes to events on an object with the `EventNotifier` attribute set, supplying an **event filter**: `SelectClauses` choose the fields, and an optional `WhereClause` restricts which events are delivered.
- **Alarms and Conditions** extend events with state: conditions have `Retain`, `EnabledState`, `ActiveState`, `AckedState`, and methods such as `Acknowledge`. After connecting, a client calls `ConditionRefresh` to receive the current state of all retained conditions.

Use events for discrete occurrences (alarms, job completion, state transitions) and data-change subscriptions for continuously sampled values.

---

### History

| Service | Purpose |
| --- | --- |
| `HistoryRead` (raw, processed, at-time, events) | Retrieve historical values or events |
| `HistoryUpdate` | Insert, replace, or delete historical data |

A server must be built to support history (the `Historizing` attribute and the `HistoryRead` access-level bit), usually by connecting to a database or historian. Many projects keep the OPC UA server stateless and use a dedicated time-series store, with the server exposing history only where clients require standard `HistoryRead` access.

**Example** (`asyncua` server-side history; API availability is version dependent)

```python
from asyncua.server.history_sql import HistorySQLite

server.iserver.history_manager.set_storage(HistorySQLite("history.sql"))
await server.historize_node_data_change(temp, period=None, count=1000)
```

---

### Security

#### Security Layers

| Layer | Mechanism |
| --- | --- |
| Message security | `SecurityMode` (`None`, `Sign`, `SignAndEncrypt`) combined with a `SecurityPolicy` |
| Application authentication | X.509 **application instance certificates** with mutual trust |
| User authentication | Anonymous, username/password, X.509 user certificate, or issued token (for example JWT) |
| Authorization | Role-based permissions on nodes and methods (`UserAccessLevel`, `RolePermissions`) |
| Auditing | Audit events for sessions, writes, method calls, certificate operations |

| Policy | Status |
| --- | --- |
| `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss` | Recommended for current deployments |
| `Basic128Rsa15`, `Basic256` | Deprecated; disable |
| `None` | Only for isolated tests |
| ECC-based policies | Defined in recent specification versions [Unverified] SDK support varies |

#### Certificates

An application instance certificate must contain the **ApplicationUri** in its Subject Alternative Name, and that URI must match the application's configured URI. It should also list the DNS names and IP addresses the application is reached by.

**Example** (OpenSSL 1.1.1 or later)

```plaintext
openssl req -x509 -newkey rsa:2048 -nodes -sha256 -days 365 \
  -keyout key.pem -out cert.pem \
  -subj "/CN=PressServer/O=Example" \
  -addext "subjectAltName=URI:urn:example:opcua:press-server,DNS:press-host.local,IP:192.168.10.50" \
  -addext "keyUsage=digitalSignature,nonRepudiation,keyEncipherment,dataEncipherment,keyCertSign" \
  -addext "extendedKeyUsage=serverAuth,clientAuth"

openssl x509 -in cert.pem -outform der -out cert.der
```

Self-signed certificates are acceptable for development. For production fleets, use a **certificate authority** and a **Global Discovery Server (GDS)** with push-based certificate management, so that trust lists and certificate renewals can be managed centrally.

#### Trust Model

- Each side keeps a **trusted** store and a **rejected** store. A new peer certificate normally lands in *rejected* until an administrator moves it to *trusted*.
- Validate the certificate chain, validity period, key usage, and ApplicationUri. Check revocation (CRLs) where a CA is used.
- Never disable certificate validation in production code to "make it connect".

#### Hardening Checklist

- Disable `None` and deprecated policies; disable anonymous access unless explicitly required.
- Run with the least-privileged account; restrict file permissions on private keys.
- Apply role-based write access: read-only roles for monitoring consumers.
- Restrict the listening port with firewalls and network segmentation (zones and conduits in an IEC 62443-style design).
- Set conservative session, subscription, and message-size limits.
- Log session creation, authentication failures, and certificate rejections; forward logs to a central system.

---

### Status Codes and Error Handling

| Status code | Typical meaning | Typical remedy |
| --- | --- | --- |
| `Good` | Success | None |
| `BadNodeIdUnknown` | NodeId not in the address space | Re-resolve by browse path and namespace URI |
| `BadAttributeIdInvalid` | Attribute does not exist for the node class | Check node class |
| `BadTypeMismatch` | Written value type differs from the DataType | Send the correct `Variant` type |
| `BadNotWritable` / `BadUserAccessDenied` | Access level or role forbids the operation | Check `UserAccessLevel` and roles |
| `BadSecurityChecksFailed` / `BadCertificateUntrusted` | Certificate or policy problem | Establish trust, align policy |
| `BadIdentityTokenRejected` | User credentials rejected | Check user, password, token type |
| `BadTooManySessions` / `BadTooManyMonitoredItems` | Server limit reached | Reduce load, raise limit where appropriate |
| `BadSessionIdInvalid` / `BadSessionClosed` | Session expired or closed | Recreate session, resubscribe |
| `BadSecureChannelClosed` / `BadConnectionClosed` | Transport lost | Reconnect with backoff |
| `BadTimeout` | Request exceeded the timeout | Increase timeout or reduce request size |
| `BadSubscriptionIdInvalid` | Subscription expired | Recreate subscription |
| `BadWaitingForInitialData` | Value not yet available | Wait for the first notification |
| `BadNoCommunication` / `BadSensorFailure` | Source unavailable | Treat as no valid measurement |
| `BadTooManyOperations` | Request exceeded `OperationLimits` | Split the request |

Check the **per-operation** `StatusCode` in each result array. A service call can succeed overall while individual items fail.

---

### Testing and Validation

| Tool / method | Purpose |
| --- | --- |
| Generic OPC UA browser clients (for example UaExpert, Prosys OPC UA Browser) | Inspect address space, test subscriptions, call methods |
| Packet capture with an OPC UA dissector | Diagnose handshake and security failures |
| OPC Foundation Compliance Test Tool (CTT) | Check profile conformance |
| NodeSet2 validation | Verify model files before loading |
| Simulation servers | Test clients without hardware |
| Automated integration tests | Start a server in-process and exercise a client against it |

**Example** (automated round-trip test with `pytest-asyncio`)

```python
import pytest
import pytest_asyncio
from asyncua import Client, Server

URL = "opc.tcp://127.0.0.1:48400"


@pytest_asyncio.fixture
async def running_server():
    server = Server()
    await server.init()
    server.set_endpoint(URL)
    idx = await server.register_namespace("urn:test")
    var = await server.nodes.objects.add_variable(idx, "V", 1.0)
    await var.set_writable()
    async with server:
        yield var


@pytest.mark.asyncio
async def test_write_read_roundtrip(running_server):
    async with Client(URL) as client:
        node = client.get_node(running_server.nodeid)
        await node.write_value(2.5)
        assert await node.read_value() == 2.5
```

Also test failure paths: server restart during a subscription, certificate rejection, a write to a read-only node, and a request exceeding `OperationLimits`.

---

### Performance, Deployment, and Observability

#### Performance Guidelines

- Use subscriptions with appropriate sampling intervals and deadbands instead of polling.
- Batch operations. Avoid one `Read` call per node.
- Browse once, cache NodeIds, and invalidate on reconnect or model-change events.
- Keep structure sizes and string lengths reasonable; very large `ExtensionObject` values and arrays increase chunking and CPU cost.
- For one-to-many distribution at high rates, consider **OPC UA PubSub** (UADP or JSON over UDP or MQTT) rather than many client-server sessions.
- [Inference] Throughput and latency depend heavily on the SDK, hardware, encryption policy, and network, so benchmark with representative loads rather than relying on published figures.

#### Deployment Patterns

| Scenario | Pattern |
| --- | --- |
| Embedded in a device | Compact C server with a minimal profile; static model compiled from NodeSet |
| Edge gateway | Server or client application on an industrial PC, bridging fieldbus or other protocols to OPC UA |
| Aggregation | An aggregating server exposes the address spaces of many underlying servers through one endpoint |
| Containerized services | Run clients and servers as containers; mount certificate stores as volumes or secrets; expose only the OPC UA port |
| Discovery | A Local Discovery Server (LDS), optionally with multicast discovery, lets clients find servers |

#### Observability

Expose and monitor: active sessions, subscriptions, monitored items, publish queue depth, notification latency, rejected certificates, authentication failures, reconnect counts, and the server's `ServerStatus` and `ServerDiagnostics` nodes. Log certificate thumbprints and ApplicationUris when trust decisions are made.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Hardcoded namespace indexes or numeric NodeIds | Breaks after restart or against another server | Resolve by namespace URI and browse path |
| Polling with short intervals | High load, missed transient states | Use subscriptions |
| Ignoring `UncertainXxx` and `BadXxx` statuses | Corrupted analytics | Check status on every value |
| Queue size smaller than $\lceil T_p / T_s \rceil$ | Dropped samples | Size queues from the formula |
| Mismatch between certificate SAN URI and ApplicationUri | `BadCertificateUriInvalid` | Generate certificates with the correct URI |
| Leaving `None` security enabled in production | Unauthenticated access | Disable and test |
| Blocking calls in server callbacks | Stalled sampling and publishing | Move I/O to background tasks |
| Not recreating subscriptions after reconnect | Silent data loss | Rebuild or transfer subscriptions on reconnect |
| Treating requested parameters as granted | Wrong timing assumptions | Read back revised values |
| Free-form variable names instead of standard types | No semantic interoperability | Use companion specification types |
| Unbounded `Browse` of large trees | Memory and time spikes | Browse selectively, page with continuation points |
| Different clock bases | Inconsistent timestamps | Synchronize time (NTP or PTP) |

---

### Design Guidance

1. **Model first.** Decide which companion specification (or custom type hierarchy) represents your asset, and derive the code from it.
2. **Keep the server thin.** Acquisition, buffering, and heavy logic belong in separate tasks. The server maps data to nodes.
3. **Make quality explicit.** Set status codes and source timestamps from the real data source.
4. **Design for failure.** Implement backoff, resubscription, and idempotent startup on both sides.
5. **Secure by default.** Provision certificates, trust lists, and roles before connecting production systems.
6. **Version the model.** Track namespace URIs and publication dates, and manage compatibility when types change.
7. **Test with independent tools.** Validate against a generic client and, where required, the conformance test tool.

**Conclusion**

OPC UA server and client development combines a small set of well-defined concepts (nodes, references, services, sessions, subscriptions, security) with a larger set of practical engineering decisions: choosing an SDK and profile, designing typed information models, binding live data with correct quality and timestamps, tuning subscriptions, and operating securely over unreliable networks. Servers should expose standardized types and bounded, observable behavior. Clients should resolve everything by URI and browse path, rely on subscriptions, validate status codes, and recover automatically. Following these practices produces interoperable, maintainable components for Cyber-Physical Systems and Industry 4.0 architectures.

**Related Topics**

- OPC UA information modeling: ObjectTypes, VariableTypes, DataTypes, and the UA ModelCompiler
- NodeSet2 XML authoring, validation, and companion specification dependencies
- OPC UA Alarms and Conditions, `ConditionRefresh`, and alarm state machines
- OPC UA PubSub (UADP, JSON, MQTT) and the Unified Namespace pattern
- Global Discovery Server, certificate lifecycle, and push-based trust-list management
- OPC UA aggregation servers and gateways to MTConnect, Modbus, and MQTT
- OPC UA over TSN and real-time field-level communication
- OPC UA Safety, role-based permissions, and audit event handling
- Profiles, facets, and conformance testing with the OPC Foundation Compliance Test Tool
- Performance engineering: sampling-engine tuning, message chunking, and large-scale subscription management