## Implementing OPC UA Servers and Clients


### Overview

**OPC UA (OPC Unified Architecture)** is a platform-independent, service-oriented architecture for industrial data exchange, standardized as IEC 62541 and maintained by the OPC Foundation. It combines a secure transport, a rich **information model** (typed nodes, references, and semantics), and a set of **services** (browse, read, write, call, subscribe, history) in one framework. Two communication patterns are defined: **client/server** (request-response with subscriptions) and **PubSub** (publisher/subscriber, optionally over UDP multicast, Ethernet layer 2 with TSN, MQTT, or AMQP).

Unlike fieldbus protocols that expose fixed process images, OPC UA exposes a **browsable address space**. A client can discover what a server offers, read the metadata (data types, engineering units, ranges), and subscribe to changes, without a device description file prepared in advance. This makes implementation effort different in character: much of the work lies in modeling the address space and managing sessions, security, and subscriptions, rather than in frame timing.

This reference covers:

- Architecture, services, and the address space
- Information modeling and companion specifications
- Transports, security, and certificate handling
- Server and client implementation: structure, resource sizing, and code examples
- Subscriptions and monitored items
- Methods, events, alarms, and history
- PubSub and OPC UA over TSN
- Embedded profiles and footprint
- Testing, interoperability, and common pitfalls

**Key Points**

- An OPC UA server is mostly a **data model plus a service engine**: the quality of the node design determines usability for every client.
- OPC UA security (signing, encryption, authentication, authorization) is built into the protocol, but it is only effective when certificates, trust lists, and user credentials are managed correctly. The default "None" security policy is for development only.
- Embedded servers must plan RAM for sessions, subscriptions, monitored items, and message buffers; these dominate resource use.
- OPC UA does not by itself provide hard real-time cyclic behavior over client/server. Deterministic exchange uses **PubSub over TSN** or a fieldbus beneath it [Inference: reflects the typical architecture split in industrial deployments].
- API names and signatures in the code samples follow the public open62541 v1.x style and differ between releases; confirm against the version in use [Unverified: API details vary by version].

---

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA Server and Client Architecture (svg_diagram)</text>
<rect x="40" y="50" width="320" height="330" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="200" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">OPC UA Server</text>
<rect x="60" y="92" width="280" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="200" y="119" text-anchor="middle" fill="#1a1a1a">Address space (nodes, references)</text>
<rect x="60" y="146" width="280" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="200" y="173" text-anchor="middle" fill="#1a1a1a">Service sets (Browse, Read, Write, Call...)</text>
<rect x="60" y="200" width="280" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="200" y="227" text-anchor="middle" fill="#1a1a1a">Subscriptions / monitored items</text>
<rect x="60" y="254" width="280" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="200" y="281" text-anchor="middle" fill="#1a1a1a">Sessions, security, access control</text>
<rect x="60" y="308" width="280" height="56" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="200" y="332" text-anchor="middle" fill="#1a1a1a">Data sources: sensors, PLC variables,</text>
<text x="200" y="350" text-anchor="middle" fill="#1a1a1a">fieldbus stacks, databases</text>
<rect x="420" y="50" width="320" height="330" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="580" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">OPC UA Client</text>
<rect x="440" y="92" width="280" height="44" rx="6" fill="#ffffff" stroke="#15803d" />
<text x="580" y="119" text-anchor="middle" fill="#1a1a1a">Endpoint discovery and selection</text>
<rect x="440" y="146" width="280" height="44" rx="6" fill="#ffffff" stroke="#15803d" />
<text x="580" y="173" text-anchor="middle" fill="#1a1a1a">Secure channel and session</text>
<rect x="440" y="200" width="280" height="44" rx="6" fill="#ffffff" stroke="#15803d" />
<text x="580" y="227" text-anchor="middle" fill="#1a1a1a">Browse, read, write, call</text>
<rect x="440" y="254" width="280" height="44" rx="6" fill="#ffffff" stroke="#15803d" />
<text x="580" y="281" text-anchor="middle" fill="#1a1a1a">Subscriptions and publish loop</text>
<rect x="440" y="308" width="280" height="56" rx="6" fill="#ffffff" stroke="#15803d" />
<text x="580" y="332" text-anchor="middle" fill="#1a1a1a">Application: HMI, MES/SCADA, gateway,</text>
<text x="580" y="350" text-anchor="middle" fill="#1a1a1a">analytics, historian</text>
<line x1="360" y1="200" x2="420" y2="200" stroke="#b91c1c" stroke-width="3" />
<polygon points="420,200 408,193 408,207" fill="#b91c1c" />
<polygon points="360,200 372,193 372,207" fill="#b91c1c" />
<text x="390" y="186" text-anchor="middle" fill="#1a1a1a">UA TCP</text>
<text x="390" y="224" text-anchor="middle" fill="#1a1a1a">binary</text>
<text x="390" y="410" text-anchor="middle" fill="#1a1a1a">Transport: opc.tcp (UA Secure Conversation), HTTPS, WebSockets</text>
<text x="390" y="432" text-anchor="middle" fill="#1a1a1a">PubSub (UDP, Ethernet L2/TSN, MQTT, AMQP) bypasses sessions and uses publisher/subscriber</text>
</svg>

#### Core Concepts

| Concept | Description |
| --- | --- |
| **Node** | Basic element of the address space; each has a NodeId, NodeClass, BrowseName, DisplayName, and attributes |
| **NodeId** | Identifier of the form `ns=<namespaceIndex>;<type>=<value>`, with numeric (`i`), string (`s`), GUID (`g`), or opaque (`b`) identifiers |
| **Namespace** | Partition of NodeIds; namespace 0 is the OPC UA base namespace, others are server or companion-specific |
| **Reference** | Typed, directed relationship between nodes (for example `Organizes`, `HasComponent`, `HasProperty`, `HasTypeDefinition`, `HasSubtype`) |
| **Attribute** | Property of a node, such as Value, DataType, AccessLevel, ValueRank, MinimumSamplingInterval |
| **Session** | Authenticated application-level context above a secure channel |
| **Secure channel** | Transport-level security context (signing and encryption keys, token lifetime) |
| **Subscription** | Server-side container delivering notifications for monitored items to a client |
| **Endpoint** | Combination of URL, security mode, security policy, and accepted user token types |

#### Node Classes

| NodeClass | Purpose |
| --- | --- |
| Object | Represents a structured entity (a device, a machine, a folder) |
| Variable | Holds a value (with DataType and ValueRank) |
| Method | Callable function with input and output arguments |
| ObjectType | Type definition for objects (instance templates, mandatory/optional components) |
| VariableType | Type definition for variables |
| ReferenceType | Defines a kind of reference |
| DataType | Defines a data type (built-in, enumeration, structure) |
| View | Subset of the address space |

#### Service Sets

| Service set | Main services | Typical use |
| --- | --- | --- |
| Discovery | FindServers, GetEndpoints, RegisterServer | Locate servers and read their security configuration |
| SecureChannel | OpenSecureChannel, CloseSecureChannel | Establish secure transport |
| Session | CreateSession, ActivateSession, CloseSession | Authenticate user and bind the session |
| View | Browse, BrowseNext, TranslateBrowsePathsToNodeIds | Navigate the address space |
| Attribute | Read, Write, HistoryRead, HistoryUpdate | Access values and history |
| Method | Call | Invoke functions |
| MonitoredItem | CreateMonitoredItems, ModifyMonitoredItems, DeleteMonitoredItems | Define what is watched |
| Subscription | CreateSubscription, Publish, Republish, ModifySubscription | Deliver notifications |
| NodeManagement | AddNodes, DeleteNodes, AddReferences | Change the address space at runtime (often restricted) |
| Query | QueryFirst, QueryNext | Rarely implemented |

---

### Transports and Encodings

| Mapping | Encoding | Notes |
| --- | --- | --- |
| **UA-TCP (`opc.tcp://host:4840`)** with UA Secure Conversation | UA Binary | Most common; efficient, smallest footprint; default port 4840 |
| HTTPS (`https://`) | UA Binary or JSON | Useful through firewalls and web infrastructure |
| WebSockets (`opc.wss://`) | UA Binary or JSON | Browser-based clients |
| PubSub over UDP (UADP) | UADP binary | Multicast or unicast, no sessions |
| PubSub over Ethernet (layer 2) | UADP | Pairs with TSN for deterministic delivery |
| PubSub over MQTT / AMQP | UADP or JSON | Broker-based; cloud-friendly |

Embedded servers usually implement only **UA-TCP with UA Binary**, because that combination has the lowest memory and CPU cost.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP connect (port 4840), Hello (buffer sizes)
    S->>C: Acknowledge (negotiated buffer sizes)
    C->>S: OpenSecureChannel (security mode, policy, client nonce, certificate)
    S->>C: OpenSecureChannel response (token, server nonce, lifetime)
    C->>S: GetEndpoints (optional discovery)
    S->>C: Endpoint list
    C->>S: CreateSession (client certificate, nonce)
    S->>C: Session response (server certificate, session id, server nonce signature)
    C->>S: ActivateSession (user identity token, client signature)
    S->>C: Session activated
    C->>S: CreateSubscription / CreateMonitoredItems
    loop Publish loop
        C->>S: Publish request (with acknowledgements)
        S->>C: Publish response (notifications) when data changes or keep-alive
    end
    C->>S: CloseSession, CloseSecureChannel
```

The client sends several **Publish requests** ahead of time; the server holds them and answers when notifications are available. This arrangement lets the server push data without an unsolicited message.

---

### Information Modeling

#### Modeling Principles

| Principle | Guidance |
| --- | --- |
| Use types, not just instances | Define an `ObjectType` for each device class and instantiate it, so clients can recognize the structure |
| Reuse standard types | Prefer base types (`AnalogItemType`, `TwoStateDiscreteType`), the **Device Integration (DI)** model, and **companion specifications** before inventing new ones |
| Meaningful BrowseNames | The BrowseName (with namespace) is part of the contract; DisplayName is only for humans |
| Engineering units and ranges | Use `AnalogItemType` with `EURange` and `EngineeringUnits` properties so clients can scale and display values correctly |
| Stable NodeIds | Choose NodeIds that persist across restarts and firmware versions, since clients store them |
| Namespace management | Register your own namespace URI and let clients map indices through the server's namespace array |
| Read-only by default | Expose write access only where necessary and enforce it via AccessLevel and user role permissions |
| Timestamps and quality | Provide `SourceTimestamp` and `StatusCode` with values, since clients rely on quality information |

#### Companion Specifications

Companion specifications define standard information models for industries and device classes. Examples include:

| Specification | Domain |
| --- | --- |
| OPC UA for Devices (DI, IEC 62541-100) | Generic device model: identification, parameters, firmware update |
| OPC UA for Machinery | Machine identification, state, and monitoring building blocks |
| PackML | Packaging machine state model |
| PLCopen | IEC 61131-3 PLC function blocks and motion |
| ISA-95 / MES | Manufacturing operations data |
| Robotics | Industrial robot data |
| Machine Vision, Weihenstephan, Plastics and Rubber (Euromap), CNC (Umati) | Domain-specific models |
| AutoID, IO-Link, PROFINET, EtherCAT, CC-Link | Fieldbus integration models |
| MTConnect, FDI, AutomationML | Mappings to other standards and engineering formats |

[Unverified: the list of companion specifications grows continuously; consult the OPC Foundation's current catalog.]

#### NodeSet2 XML

Information models are distributed as **NodeSet2.xml** files that describe types, nodes, and references. Typical workflow:

1. Design or obtain the model (UA Modeler, UaModeler, or a hand-authored XML).
2. Validate and export it as NodeSet2.xml.
3. Generate code (for example with the open62541 `nodeset_compiler`) or load it at startup.
4. Bind the variables in the model to live data sources.

#### Example Address-Space Layout

```plaintext
Root
└── Objects
    ├── Server (ns=0)
    └── ConveyorController (ns=2, ObjectType: ConveyorControllerType)
        ├── Identification
        │   ├── Manufacturer         (Property, String)
        │   ├── SerialNumber         (Property, String)
        │   └── SoftwareRevision     (Property, String)
        ├── Motor
        │   ├── Speed                (AnalogItemType, Double, EU: rpm, EURange 0..3000)
        │   ├── Temperature          (AnalogItemType, Double, EU: degC)
        │   └── Running              (TwoStateDiscreteType, Boolean)
        ├── Alarms
        │   └── OverTemperatureAlarm (AlarmConditionType)
        └── Methods
            ├── Start()
            └── SetSpeed(InputArguments: Double target)
```

---

### Security

#### Security Layers

| Layer | Mechanism |
| --- | --- |
| **Application authentication** | X.509 application instance certificates exchanged during OpenSecureChannel and CreateSession |
| **Secure channel** | Message signing and optionally encryption, using the selected security policy |
| **User authentication** | Anonymous, username/password, X.509 user certificate, or issued token (for example JWT) |
| **Authorization** | Role-based permissions and access levels on nodes (OPC UA role model from Part 18) |
| **Auditing** | Audit events for security-relevant actions |

#### Security Modes and Policies

| Security mode | Effect |
| --- | --- |
| None | No signing, no encryption (development only) |
| Sign | Messages signed; integrity and authenticity |
| SignAndEncrypt | Signed and encrypted; confidentiality as well |

| Security policy | Notes |
| --- | --- |
| `None` | No security |
| `Basic128Rsa15`, `Basic256` | Deprecated; avoid |
| `Basic256Sha256` | Widely supported; RSA with SHA-256 |
| `Aes128_Sha256_RsaOaep` | Current recommended baseline |
| `Aes256_Sha256_RsaPss` | Current recommended, stronger |
| ECC-based policies (for example `ECC_nistP256`, `ECC_curve25519`) | Newer additions in recent specification versions; support varies [Unverified: confirm in the current Part 7 profile list and the stack documentation] |

Production servers should disable deprecated policies and the `None` mode unless a documented exception applies.

#### Certificate Management

| Item | Description |
| --- | --- |
| Application instance certificate | Per-application X.509 certificate with a URI SAN equal to the application URI, DNS/IP SANs for the host, and appropriate key usage |
| Trust list | Set of trusted certificates or CAs; the server rejects clients not in the list unless it accepts them via a manual approval step |
| Rejected list | Folder of untrusted certificates a client presented, which an administrator can promote to trusted |
| Certificate revocation | CRL checks or other revocation handling |
| Key storage | Protect private keys in secure storage (secure element, TPM, filesystem permissions) |
| Renewal | Plan expiry and replacement; OPC UA Part 12 defines **GDS (Global Discovery Server) and certificate push/pull management** |

**Practical guidance**

- Generate certificates with the correct **application URI** in the Subject Alternative Name; a mismatch between the URI in the certificate and in the ApplicationDescription causes connection failures.
- Use at least 2048-bit RSA (3072 for longer lifetimes) or an ECC policy where supported.
- Do not auto-trust unknown client certificates in production.
- Provide a documented path to provision the trust list at commissioning, such as GDS push management or an offline procedure.

#### User Authentication and Authorization

```c
/* Pattern: username/password check and role assignment (open62541-style callback) */
#include <open62541/server.h>
#include <string.h>

static UA_StatusCode
activateSession(UA_Server *server, UA_AccessControl *ac,
                const UA_EndpointDescription *endpoint,
                const UA_ByteString *secureChannelRemoteCertificate,
                const UA_NodeId *sessionId,
                const UA_ExtensionObject *userIdentityToken,
                void **sessionContext)
{
    /* Inspect the identity token: anonymous, username, or certificate.
       Validate credentials against a hashed password store.
       Set *sessionContext to a role descriptor for later access checks. */
    return UA_STATUSCODE_GOOD;
}
```

Passwords sent in a username identity token are encrypted with the server's certificate **only if the endpoint uses an appropriate security policy**; on an endpoint with security mode None the password is transmitted in a weakly protected form, so username tokens should be offered only on secured endpoints [Unverified: behavior depends on the user token policy configuration; confirm in the stack documentation].

---

### Implementing a Server

#### Server Implementation Steps

1. **Define the use case and model**: which data, methods, and events the server exposes; which companion specifications apply.
2. **Choose the stack**: for example open62541 (C, MPL-2.0), a commercial embedded SDK, or an IEC 61131-3 runtime with an integrated server.
3. **Select the profile**: embedded or nano embedded profiles for constrained devices, standard or higher for gateways and controllers.
4. **Load or build the address space**: generated from NodeSet2.xml or created in code.
5. **Bind variables to data sources**: either by updating stored values periodically (push) or by providing a read callback (pull).
6. **Configure endpoints and security**: policies, user token types, certificates, trust lists.
7. **Size resources**: sessions, subscriptions, monitored items, message sizes, queue lengths.
8. **Implement methods and events** where required.
9. **Add diagnostics**: server status, server diagnostics summary, and logging.
10. **Test and run conformance tests** with the OPC Foundation Compliance Test Tool (CTT) and interoperability tests.

#### Minimal Server with a Typed Variable and Value Callback (open62541)

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <signal.h>
#include <stdlib.h>
#include <math.h>

static volatile UA_Boolean running = true;
static void onSignal(int sig) { (void)sig; running = false; }

/* Data source read callback: called when a client reads or a monitored item samples */
static UA_StatusCode
readSpeed(UA_Server *server, const UA_NodeId *sessionId, void *sessionContext,
          const UA_NodeId *nodeId, void *nodeContext, UA_Boolean includeSourceTimeStamp,
          const UA_NumericRange *range, UA_DataValue *value)
{
    (void)server; (void)sessionId; (void)sessionContext; (void)nodeId;
    (void)nodeContext; (void)range;

    UA_Double speed = 1500.0;                      /* replace with a hardware read */
    UA_Variant_setScalarCopy(&value->value, &speed, &UA_TYPES[UA_TYPES_DOUBLE]);
    value->hasValue = true;
    if (includeSourceTimeStamp) {
        value->sourceTimestamp = UA_DateTime_now();
        value->hasSourceTimestamp = true;
    }
    value->hasStatus = true;
    value->status = UA_STATUSCODE_GOOD;
    return UA_STATUSCODE_GOOD;
}

int main(void)
{
    signal(SIGINT, onSignal);
    signal(SIGTERM, onSignal);

    UA_Server *server = UA_Server_new();
    UA_ServerConfig *config = UA_Server_getConfig(server);
    UA_ServerConfig_setDefault(config);            /* port 4840, no security: development only */

    /* Register an application namespace */
    UA_UInt16 ns = UA_Server_addNamespace(server, "urn:example:conveyor");

    /* Add an Object */
    UA_NodeId controllerId;
    UA_ObjectAttributes oAttr = UA_ObjectAttributes_default;
    oAttr.displayName = UA_LOCALIZEDTEXT("en-US", "ConveyorController");
    UA_Server_addObjectNode(server, UA_NODEID_STRING(ns, "ConveyorController"),
                            UA_NODEID_NUMERIC(0, UA_NS0ID_OBJECTSFOLDER),
                            UA_NODEID_NUMERIC(0, UA_NS0ID_ORGANIZES),
                            UA_QUALIFIEDNAME(ns, "ConveyorController"),
                            UA_NODEID_NUMERIC(0, UA_NS0ID_BASEOBJECTTYPE),
                            oAttr, NULL, &controllerId);

    /* Add a Double variable backed by a data source */
    UA_VariableAttributes vAttr = UA_VariableAttributes_default;
    vAttr.displayName = UA_LOCALIZEDTEXT("en-US", "MotorSpeed");
    vAttr.dataType    = UA_TYPES[UA_TYPES_DOUBLE].typeId;
    vAttr.accessLevel = UA_ACCESSLEVELMASK_READ;

    UA_DataSource ds;
    ds.read  = readSpeed;
    ds.write = NULL;
    UA_Server_addDataSourceVariableNode(server, UA_NODEID_STRING(ns, "MotorSpeed"),
                            controllerId,
                            UA_NODEID_NUMERIC(0, UA_NS0ID_HASCOMPONENT),
                            UA_QUALIFIEDNAME(ns, "MotorSpeed"),
                            UA_NODEID_NUMERIC(0, UA_NS0ID_BASEDATAVARIABLETYPE),
                            vAttr, ds, NULL, NULL);

    UA_StatusCode rc = UA_Server_run(server, &running);
    UA_Server_delete(server);
    return rc == UA_STATUSCODE_GOOD ? EXIT_SUCCESS : EXIT_FAILURE;
}
```

**Key Points**

- A **data source variable** (read callback) fetches the current value on demand, so no polling thread is required; a **stored-value variable** holds the value in the node and must be updated by the application with `UA_Server_writeValue`.
- With monitored items, the server calls the read callback at each sampling interval. A slow callback therefore degrades the whole server; callbacks should return cached values rather than perform blocking I/O.
- `UA_ServerConfig_setDefault` creates an unsecured endpoint. Production code configures encryption policies, a certificate, trust list, and user tokens.

#### Secure Server Configuration (Pattern)

```c
#include <open62541/server_config_default.h>
#include <open62541/plugin/securitypolicy.h>

/* certificate, privateKey: DER-encoded buffers loaded from secure storage
   trustList / issuerList / revocationList: arrays of trusted certificates */
UA_StatusCode setupSecureServer(UA_Server *server,
                                const UA_ByteString *certificate,
                                const UA_ByteString *privateKey,
                                const UA_ByteString *trustList, size_t trustSize,
                                const UA_ByteString *issuerList, size_t issuerSize,
                                const UA_ByteString *revocationList, size_t revSize)
{
    UA_ServerConfig *config = UA_Server_getConfig(server);
    /* Creates endpoints for the supported encrypted policies, with certificate verification
       against the trust list. Exact function name and signature differ between releases. */
    return UA_ServerConfig_setDefaultWithSecurityPolicies(
        config, 4840, certificate, privateKey,
        trustList, trustSize, issuerList, issuerSize, revocationList, revSize);
}
```

[Unverified: the helper name and parameter order differ across open62541 versions, and some versions expose a separate "encryption" configuration module. Check the version's headers.]

#### Variables Bound to Application Data (Stored-Value Pattern)

When the application owns the data in a task or ISR context, it publishes values to the address space at a controlled rate:

```c
#include <open62541/server.h>

/* Called from the server thread (for example from a repeated callback) to publish new data */
static void publishSpeed(UA_Server *server, void *data)
{
    (void)data;
    extern double latest_speed;                     /* updated by the control task */

    UA_Variant v;
    UA_Variant_setScalar(&v, &latest_speed, &UA_TYPES[UA_TYPES_DOUBLE]);
    UA_Server_writeValue(server, UA_NODEID_STRING(2, "MotorSpeed"), v);
}

void schedulePublisher(UA_Server *server)
{
    UA_UInt64 callbackId;
    UA_Server_addRepeatedCallback(server, publishSpeed, NULL, 100.0, &callbackId);  /* every 100 ms */
}
```

**Concurrency rules**

- Most embedded servers run the OPC UA stack in a single thread (or a dedicated task) and are **not** thread-safe against application writes. Hand data over through a lock-protected snapshot, a queue, or by calling server APIs only from the server's own context (repeated callbacks, or the library's lock-guarded API where provided).
- Keep the control loop independent: a client request or a subscription flood should never delay the real-time task. Run the OPC UA stack at a lower priority than control and communication tasks.

#### Method Implementation

```c
#include <open62541/server.h>

/* Method: SetSpeed(Double target) -> Boolean accepted */
static UA_StatusCode
setSpeedMethod(UA_Server *server, const UA_NodeId *sessionId, void *sessionContext,
               const UA_NodeId *methodId, void *methodContext,
               const UA_NodeId *objectId, void *objectContext,
               size_t inputSize, const UA_Variant *input,
               size_t outputSize, UA_Variant *output)
{
    (void)server; (void)sessionId; (void)sessionContext; (void)methodId;
    (void)methodContext; (void)objectId; (void)objectContext; (void)outputSize;

    if (inputSize != 1 || !UA_Variant_hasScalarType(&input[0], &UA_TYPES[UA_TYPES_DOUBLE]))
        return UA_STATUSCODE_BADINVALIDARGUMENT;

    UA_Double target = *(UA_Double *)input[0].data;
    UA_Boolean accepted = (target >= 0.0 && target <= 3000.0);
    if (accepted) { /* request the new setpoint through the application's command path */ }

    UA_Variant_setScalarCopy(output, &accepted, &UA_TYPES[UA_TYPES_BOOLEAN]);
    return UA_STATUSCODE_GOOD;
}

void addSetSpeedMethod(UA_Server *server, UA_UInt16 ns, UA_NodeId parent)
{
    UA_Argument in;  UA_Argument_init(&in);
    in.description = UA_LOCALIZEDTEXT("en-US", "Target speed in rpm");
    in.name = UA_STRING("target");
    in.dataType = UA_TYPES[UA_TYPES_DOUBLE].typeId;
    in.valueRank = UA_VALUERANK_SCALAR;

    UA_Argument out; UA_Argument_init(&out);
    out.description = UA_LOCALIZEDTEXT("en-US", "True if the request was accepted");
    out.name = UA_STRING("accepted");
    out.dataType = UA_TYPES[UA_TYPES_BOOLEAN].typeId;
    out.valueRank = UA_VALUERANK_SCALAR;

    UA_MethodAttributes mAttr = UA_MethodAttributes_default;
    mAttr.displayName = UA_LOCALIZEDTEXT("en-US", "SetSpeed");
    mAttr.executable = true;
    mAttr.userExecutable = true;

    UA_Server_addMethodNode(server, UA_NODEID_STRING(ns, "SetSpeed"), parent,
                            UA_NODEID_NUMERIC(0, UA_NS0ID_HASCOMPONENT),
                            UA_QUALIFIEDNAME(ns, "SetSpeed"),
                            mAttr, &setSpeedMethod, 1, &in, 1, &out, NULL, NULL);
}
```

**Key Points**

- Methods that change process behavior should check the **session's role and permissions** and the device state (for example refuse commands while in a fault state), returning `Bad_UserAccessDenied` or `Bad_InvalidState` as appropriate.
- Long-running operations should return quickly and report completion through a status variable or event instead of blocking the server thread.

---

### Subscriptions and Monitored Items

Subscriptions are the efficient way for a client to track changing values: the server samples items, applies a filter, queues notifications, and delivers them in publish responses.

#### Parameters

| Parameter | Level | Meaning |
| --- | --- | --- |
| Publishing interval | Subscription | How often the server may send a publish response (ms) |
| Lifetime count | Subscription | Number of publishing intervals without a Publish request before the subscription is deleted |
| Max keep-alive count | Subscription | Publishing intervals without data before an empty keep-alive is sent |
| Max notifications per publish | Subscription | Limits message size |
| Priority | Subscription | Relative priority among subscriptions |
| Sampling interval | Monitored item | How often the server samples the source (ms) |
| Queue size | Monitored item | Number of notifications buffered between publishes |
| Discard oldest | Monitored item | Whether the oldest or newest entry is dropped when the queue overflows |
| Filter | Monitored item | **DataChangeFilter** (trigger on status, value, or timestamp; deadband) or **EventFilter** |
| Deadband | Filter | Minimum change (absolute or percent of EURange) required to report |

#### Data Change Filter

A **deadband** reduces traffic from noisy analog values. With an absolute deadband $\Delta$ and the last reported value $v_{last}$, a new sample $v$ is reported if:

$$|v - v_{last}| > \Delta$$

A percent deadband is evaluated relative to the variable's engineering range:

$$|v - v_{last}| > \frac{p}{100}\,(EU_{high} - EU_{low})$$

**Example**

A temperature variable with EURange 0 to 200 °C and a 0.5 percent deadband:

- Threshold: $0.005 \times (200 - 0) = 1.0$ °C
- If the last reported value is 80.0 °C, a sample of 80.8 °C is suppressed; a sample of 81.2 °C is reported.

**Output**

| Sample (°C) | Difference from last reported | Reported |
| --- | --- | --- |
| 80.8 | 0.8 | No |
| 81.2 | 1.2 | Yes (new last value 81.2) |

#### Sizing Notification Traffic

An approximate upper bound on the notification rate of a subscription with $N$ monitored items, each changing at rate $r_i$ (changes per second after filtering) and a publishing interval $T_p$:

$$R_{notif} \le \sum_{i=1}^{N} r_i$$

while the number of publish responses is bounded by $1/T_p$ per second. A larger publishing interval batches several changes into one response, so network overhead falls but latency rises by up to $T_p$.

**Example**

200 monitored items, each changing twice per second, publishing interval 500 ms:

- Notification rate: up to $200 \times 2 = 400$ notifications per second
- Publish responses: 2 per second, each carrying about 200 notifications
- Worst-case added latency: about 500 ms

**Output**

| Quantity | Value |
| --- | --- |
| Notifications per second | up to 400 |
| Publish responses per second | 2 |
| Added latency | up to about 500 ms |

For embedded servers, the queue memory is roughly the number of monitored items times the queue size times the size of a value record, so large queues on many items are costly.

#### Server-Side Resource Limits

An embedded server should cap each of the following, and reject over-limit requests with `Bad_TooManySessions`, `Bad_TooManySubscriptions`, or `Bad_TooManyMonitoredItems`:

| Limit | Typical consideration |
| --- | --- |
| Concurrent sessions | Each holds buffers and security state |
| Subscriptions per session | Controls CPU and memory |
| Monitored items per subscription and per server | Dominant RAM driver |
| Queue size per item | Memory multiplier |
| Maximum message size and chunk size | Buffer allocation |
| Minimum publishing and sampling intervals | Protects CPU |
| Browse continuation points | Memory for large browse results |

---

### Implementing a Client

#### Client Implementation Steps

1. **Discover** the server: use `FindServers` through a discovery server, or a configured endpoint URL.
2. **Select an endpoint** with `GetEndpoints`: choose the security mode and policy, verify the server certificate against the trust list.
3. **Open a secure channel and create a session** with the chosen user token.
4. **Browse or resolve** nodes: either browse from `Objects`, or translate known browse paths to NodeIds, and read the namespace array to map namespace indices.
5. **Read or write attributes**, call methods, or create subscriptions.
6. **Run the publish loop**: process notifications and acknowledge sequence numbers.
7. **Handle reconnection**: on a connection loss, re-establish the channel and session, and recreate or transfer subscriptions.
8. **Close the session** on shutdown.

#### Client Read, Write, Browse, and Subscribe (open62541)

```c
#include <open62541/client.h>
#include <open62541/client_config_default.h>
#include <open62541/client_highlevel.h>
#include <open62541/client_subscriptions.h>
#include <stdio.h>

/* Callback for data change notifications */
static void
onDataChange(UA_Client *client, UA_UInt32 subId, void *subContext,
             UA_UInt32 monId, void *monContext, UA_DataValue *value)
{
    (void)client; (void)subId; (void)subContext; (void)monId; (void)monContext;
    if (UA_Variant_hasScalarType(&value->value, &UA_TYPES[UA_TYPES_DOUBLE]) &&
        UA_StatusCode_isGood(value->status)) {
        UA_Double v = *(UA_Double *)value->value.data;
        printf("MotorSpeed changed: %.2f\n", v);
    }
}

int main(void)
{
    UA_Client *client = UA_Client_new();
    UA_ClientConfig_setDefault(UA_Client_getConfig(client));   /* unsecured: development only */

    UA_StatusCode rc = UA_Client_connect(client, "opc.tcp://localhost:4840");
    if (rc != UA_STATUSCODE_GOOD) {
        UA_Client_delete(client);
        return 1;
    }

    /* Resolve the application namespace index from its URI */
    size_t nsIndex = 0;
    UA_Client_NamespaceGetIndex(client, &(UA_String){ .length = 21,
                                .data = (UA_Byte *)"urn:example:conveyor" }, &nsIndex);

    UA_NodeId speedId = UA_NODEID_STRING((UA_UInt16)nsIndex, "MotorSpeed");

    /* Read */
    UA_Variant val; UA_Variant_init(&val);
    if (UA_Client_readValueAttribute(client, speedId, &val) == UA_STATUSCODE_GOOD &&
        UA_Variant_hasScalarType(&val, &UA_TYPES[UA_TYPES_DOUBLE])) {
        printf("Speed = %.2f\n", *(UA_Double *)val.data);
    }
    UA_Variant_clear(&val);

    /* Create a subscription and a monitored item */
    UA_CreateSubscriptionRequest sreq = UA_CreateSubscriptionRequest_default();
    sreq.requestedPublishingInterval = 500.0;
    UA_CreateSubscriptionResponse sresp =
        UA_Client_Subscriptions_create(client, sreq, NULL, NULL, NULL);

    if (sresp.responseHeader.serviceResult == UA_STATUSCODE_GOOD) {
        UA_MonitoredItemCreateRequest mreq =
            UA_MonitoredItemCreateRequest_default(speedId);
        mreq.requestedParameters.samplingInterval = 100.0;
        mreq.requestedParameters.queueSize = 5;
        UA_Client_MonitoredItems_createDataChange(client, sresp.subscriptionId,
            UA_TIMESTAMPSTORETURN_BOTH, mreq, NULL, onDataChange, NULL);
    }

    /* Run the client loop (processes publish responses and keep-alives) */
    for (int i = 0; i < 100; i++) UA_Client_run_iterate(client, 100);

    UA_Client_delete(client);
    return 0;
}
```

**Key Points**

- The client library must keep sending **Publish requests**; calling the iterate function regularly is what keeps subscriptions alive. If the client stops iterating for longer than the lifetime count times the publishing interval, the server deletes the subscription.
- A good client checks `StatusCode` on every value and treats `Uncertain` and `Bad` quality as different from `Good`.
- Always resolve namespace indices through the namespace array; indices can change between servers and between restarts.

#### Reconnection and Subscription Recovery

| Event | Recommended handling |
| --- | --- |
| Secure channel renewal | Renew the token before it expires (typically at 75 percent of the lifetime) |
| Network interruption | Reconnect with backoff; try to reactivate the existing session first |
| Session lost | Create a new session; attempt `TransferSubscriptions` to retain existing subscriptions, otherwise recreate them |
| Server restart | Re-read the namespace array and re-resolve NodeIds that depend on indices |
| Sequence gap in notifications | Use `Republish` to retrieve missed messages when still available |
| Certificate change | Re-validate the server certificate and update the trust list handling |

#### Python Client for Test and Integration (asyncua)

```python
import asyncio
from asyncua import Client

class Handler:
    def datachange_notification(self, node, val, data):
        print("Data change:", node, val)

async def main():
    async with Client(url="opc.tcp://localhost:4840") as client:
        idx = await client.get_namespace_index("urn:example:conveyor")
        obj = await client.nodes.objects.get_child([f"{idx}:ConveyorController"])
        speed = await obj.get_child([f"{idx}:MotorSpeed"])

        print("Speed:", await speed.read_value())

        sub = await client.create_subscription(500, Handler())
        await sub.subscribe_data_change(speed)
        await asyncio.sleep(10)

asyncio.run(main())
```

[Unverified: asyncua call signatures and security-configuration helpers vary between versions.]

---

### Events, Alarms, and Conditions, and History

#### Events

An **Event** is a transient notification generated by an object (the `EventNotifier` attribute set on the object). Clients create a monitored item on the notifier with an **EventFilter** that selects fields (select clauses) and conditions (where clause).

| Event field | Meaning |
| --- | --- |
| EventId | Unique identifier |
| EventType | Type of event |
| SourceNode, SourceName | Origin |
| Time | When the event occurred |
| ReceiveTime | When the server received it |
| Message | Localized text |
| Severity | 1 to 1000 |

#### Alarms and Conditions

**Conditions** (for example `AlarmConditionType`, `LimitAlarmType`, `ExclusiveLevelAlarmType`) are stateful: they have enabled, active, acknowledged, and confirmed states, retained until cleared, and a client can request a **ConditionRefresh** to retrieve the current alarm state after connecting.

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> ActiveUnacked: Condition becomes true (event)
    ActiveUnacked --> ActiveAcked: Acknowledge method
    ActiveUnacked --> InactiveUnacked: Condition clears
    ActiveAcked --> InactiveAcked: Condition clears
    InactiveUnacked --> InactiveAcked: Acknowledge method
    InactiveAcked --> [*]: Retain flag cleared
```

**Implementation notes**

- Alarm logic (limits, hysteresis, shelving, suppression) belongs in the application, with the OPC UA layer reflecting state and handling Acknowledge, Confirm, Enable, Disable, and Shelve methods.
- Many embedded SDKs implement only simple events and a subset of the alarm model; verify the supported profile and facets before committing to alarm-based requirements.

#### Historical Access

`HistoryRead` returns stored values or events for a time range. Few embedded servers implement history locally; a more common design is for the device to expose live data and for an edge gateway or historian to store it. When local history is needed, a ring buffer of timestamped samples in RAM or flash with a defined retention policy is a typical design, with `HistoryRead` returning continuation points for long ranges.

---

### Data Types and Encoding

| Built-in type | Size and notes |
| --- | --- |
| Boolean, SByte, Byte | 1 byte |
| Int16, UInt16 | 2 bytes, little-endian on the wire |
| Int32, UInt32, Float | 4 bytes |
| Int64, UInt64, Double, DateTime | 8 bytes |
| String, ByteString | Int32 length prefix (-1 for null) followed by bytes (UTF-8 for String) |
| DateTime | 100 ns ticks since 1601-01-01 UTC |
| Guid | 16 bytes |
| NodeId, ExpandedNodeId | Variable encoding with an encoding-byte prefix |
| StatusCode | UInt32 |
| QualifiedName, LocalizedText | Composite types with optional-field masks |
| ExtensionObject | Container for structures; carries a type id and an encoding |
| Variant | Type tag plus scalar or array (optionally multi-dimensional) |
| DataValue | Value, status, source and server timestamps, with a mask indicating which fields are present |

UA Binary encoding is **little-endian** for numeric values. Custom structures and enumerations are described through DataType nodes (and the `DataTypeDefinition` attribute in current specifications), allowing clients to decode them dynamically without compiled-in knowledge of the type.

#### Status Codes

| Severity (top two bits) | Meaning |
| --- | --- |
| `00` Good | Value valid |
| `01` Uncertain | Value may be inaccurate (for example sensor out of calibration) |
| `10` Bad | Value not usable |

| Common code | Meaning |
| --- | --- |
| `Good` (0x00000000) | Success |
| `Bad_NodeIdUnknown` (0x80340000) | NodeId not in the address space |
| `Bad_AttributeIdInvalid` (0x80350000) | Attribute not supported by the node |
| `Bad_UserAccessDenied` (0x801F0000) | User lacks permission |
| `Bad_TypeMismatch` (0x80740000) | Written value has the wrong type |
| `Bad_OutOfRange` (0x803C0000) | Value outside the allowed range |
| `Bad_TooManyMonitoredItems` (0x80DB0000) | Resource limit |
| `Bad_SecurityChecksFailed` (0x80130000) | Security validation failed |
| `Bad_CertificateUntrusted` (0x801A0000) | Certificate not trusted |
| `Bad_SessionIdInvalid` (0x80250000) | Session unknown or expired |

[Unverified: confirm numeric status code values against the current OPC UA Part 6 / StatusCodes CSV before relying on them in code.]

---

### PubSub and OPC UA over TSN

PubSub decouples data producers and consumers: a **Publisher** sends **DataSetMessages** inside **NetworkMessages** to a transport address; **Subscribers** receive them with no session and no request-response.

| Element | Description |
| --- | --- |
| PublishedDataSet | Set of fields selected from the address space and published together |
| DataSetWriter | Encodes a dataset into a message at a defined interval |
| WriterGroup | Groups writers that share a publishing interval, transport settings, and message mapping |
| PubSubConnection | Transport binding (UDP multicast address, Ethernet layer-2 address, MQTT broker) |
| DataSetReader / ReaderGroup | Subscriber-side counterparts that filter by publisher ID, writer group, and dataset |
| Message mapping | **UADP** (compact binary) or **JSON** |
| Security | Message signing and encryption through a **Security Key Service (SKS)** that distributes group keys |

```mermaid
flowchart LR
    subgraph PUB["Publisher device"]
        AS1[(Address space variables)] --> PDS[PublishedDataSet]
        PDS --> DSW[DataSetWriter]
        DSW --> WG[WriterGroup: interval, mapping]
        WG --> PC1[PubSubConnection: UDP / L2 / MQTT]
    end
    PC1 -->|NetworkMessage| NET((Network or broker))
    NET --> PC2
    subgraph SUB["Subscriber device"]
        PC2[PubSubConnection] --> RG[ReaderGroup]
        RG --> DSR[DataSetReader: filter by publisher ID and writer ID]
        DSR --> TDS[TargetVariables]
        TDS --> AS2[(Application / address space)]
    end
```

#### Real-Time Operation

For deterministic PubSub, the publisher's send cycle must be tightly scheduled:

- The publishing task runs at a **high priority** on an RTOS or a real-time Linux thread, with a periodic absolute-time loop.
- On Ethernet layer 2, frames are marked with an 802.1Q VLAN priority and sent through hardware queues governed by **IEEE 802.1Qbv** (time-aware shaper), with clocks synchronized by **IEEE 802.1AS (gPTP)**.
- The publisher prepares the NetworkMessage **ahead of time** (pre-encoded template with the changing fields patched in place) so that the send path is a short copy and a hardware-queue submit.
- Subscribers use receive timeouts per DataSetReader to detect missing messages, with a configured fail-safe action.

The **OPC UA FX (Field eXchange)** initiative builds controller-to-controller and controller-to-device communication on PubSub with TSN and a standard connection-management model [Unverified: scope and maturity of FX profiles evolve; consult the OPC Foundation's current documentation].

#### Minimal PubSub Publisher (open62541 Pattern)

The structure below shows the general sequence for a UDP-UADP publisher. The PubSub API is more version-dependent than the client/server API, and in some releases it is behind a build option, so use it as a pattern and check the project's examples [Unverified: PubSub API differs by version].

```c
/* Pattern for a UDP UADP publisher with one WriterGroup and one DataSetWriter */
#include <open62541/server.h>
#include <open62541/server_pubsub.h>

void setupPublisher(UA_Server *server, UA_NodeId variableToPublish)
{
    /* 1. Add a PubSubConnection (transport profile UDP-UADP, multicast address 224.0.0.22:4840) */
    /* UA_Server_addPubSubConnection(server, &connectionConfig, &connectionId); */

    /* 2. Add a PublishedDataSet and a DataSetField referencing the variable */
    /* UA_Server_addPublishedDataSet(server, &pdsConfig, &pdsId);
       UA_Server_addDataSetField(server, pdsId, &fieldConfig, &fieldId); */

    /* 3. Add a WriterGroup (publishing interval, e.g., 100 ms) */
    /* UA_Server_addWriterGroup(server, connectionId, &wgConfig, &wgId); */

    /* 4. Add a DataSetWriter linking the group to the dataset */
    /* UA_Server_addDataSetWriter(server, wgId, pdsId, &dswConfig, &dswId); */

    /* 5. Enable the group (commonly with a freeze step to lock the configuration for RT use) */
    /* UA_Server_enableWriterGroup(server, wgId); */
    (void)server; (void)variableToPublish;
}
```

---

### Embedded Implementation Considerations

#### Profiles and Footprint

| Profile level | Typical target | Capabilities |
| --- | --- | --- |
| Nano Embedded Device Server | Very small MCUs | Minimal services: read, write, browse subset; limited security |
| Micro Embedded Device Server | Small MCUs | Adds subscriptions, secure channel, and basic security policies |
| Embedded 2017 Server | Embedded Linux, RTOS-based controllers | Fuller services, methods, events, higher resource use |
| Standard Server profiles | PLC, edge gateways, PCs | Complete feature set including history, alarms, and full security |

| Aspect | Typical consideration (indicative) |
| --- | --- |
| ROM | From well under 100 KB for minimal servers to several MB for full-featured stacks, dependent on features and compiler |
| RAM | Driven by buffers (receive/send chunk sizes), sessions, and monitored items; from tens of KB to MB |
| Crypto | RSA and AES operations are expensive on MCUs without accelerators; consider hardware crypto and session-establishment latency (RSA private-key operations can take hundreds of ms on small MCUs) |
| TLS or mbedTLS library | Often a major portion of the footprint |

[Unverified: footprint figures depend on the stack, configuration, compiler, and architecture; measure on the target.]

#### Threading and Timing

| Design | Description |
| --- | --- |
| Single-threaded event loop | The server iterates in one task; simple and small, but a slow callback stalls all clients |
| Dedicated server task | The OPC UA stack runs at low priority in its own RTOS task; real-time tasks are not affected |
| Multi-threaded workers | A thread pool processes services; needs thread-safe address space access |
| Linux process separation | OPC UA runs as a separate process; control exchanges data through shared memory or a local IPC with defined snapshot semantics |

**Design points**

- The address-space update path should copy a **consistent snapshot** of related variables, so that clients do not read mixed old and new values of values that belong together.
- Avoid dynamic allocation in steady state where feasible: pre-allocate pools for sessions, subscriptions, and message buffers, and monitor high-water marks.
- Use a **monotonic clock** for sampling and keep-alive timers, and UTC time (synchronized by NTP or PTP) for timestamps. Wrong device time produces misleading `SourceTimestamp` values and can cause certificate validity failures.

#### Gateway Pattern: OPC UA Over Fieldbus Data

A common embedded use is exposing fieldbus data through an OPC UA server:

```mermaid
flowchart LR
    PLC[PLC / Controller] -->|PROFINET / EtherNet/IP / EtherCAT / Modbus| GW
    subgraph GW["Edge gateway"]
        FB[Fieldbus stack] --> IMG[(Process image + tag database)]
        IMG --> MAP[Mapping layer: scaling, types, quality]
        MAP --> SRV[OPC UA server]
    end
    SRV -->|opc.tcp, signed + encrypted| SCADA[SCADA / MES / Historian]
    SRV -->|PubSub over MQTT| CLOUD[Cloud / broker]
```

- Keep a **tag database** that holds value, quality, timestamp, scaling, and engineering unit; the OPC UA layer is a view onto it.
- Translate fieldbus diagnostics (link loss, module faults) into `StatusCode` quality on the values and, where useful, into events.
- Update OPC UA values at a rate matched to what clients need, and not at the fieldbus cycle rate, to avoid burdening the server.

---

### Testing and Interoperability

| Activity | Tools and methods |
| --- | --- |
| Client exploration | UaExpert, Prosys OPC UA Browser, open-source clients; browse, read, write, call, subscribe |
| Conformance | OPC Foundation **Compliance Test Tool (CTT)**; certification through an OPC Foundation test lab |
| Protocol capture | Wireshark with the OPC UA dissector; with encryption enabled, the payload is opaque, so for debugging use a temporary None-mode endpoint in a lab only |
| Security testing | Invalid and expired certificates, untrusted CAs, wrong application URI, replayed messages, policy downgrade attempts |
| Robustness | Malformed messages and fuzzing of the UA Binary decoder, oversized requests, deep-nested structures, excessive browse and subscription requests |
| Load testing | Many clients and monitored items at fast sampling; measure CPU, RAM, and latency |
| Soak and resilience | Long-running tests with network drops, clock changes, and certificate renewal |
| Model validation | NodeSet2 validation tools; check against companion specification conformance units |
| Time and clock | Verify behavior across time sync steps and certificate validity boundaries |

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Leaving the `None` policy enabled in production | Unauthenticated, unencrypted access | Disable it; offer only current signed and encrypted policies |
| Auto-accepting all client certificates | Defeats application authentication | Use a trust list and an explicit approval or GDS workflow |
| Application URI mismatch in certificate | Connection refused by peers | Generate the certificate with the exact URI in the SAN |
| Wrong device time | Certificate validity errors and misleading timestamps | Synchronize time before enabling security; keep a reliable clock |
| Hard-coded namespace indices on the client | Breaks when the server's namespace order changes | Resolve indices from the namespace array at connect time |
| Unstable NodeIds across firmware versions | Clients lose subscriptions and configurations | Treat NodeIds as part of the public interface |
| Flat address space with no types | Hard for clients to interpret or reuse | Use ObjectTypes and companion specification types |
| Blocking I/O inside read callbacks | Server stalls and clients time out | Return cached values; refresh them in a separate task |
| Unbounded subscriptions or monitored items | Memory exhaustion and denial of service | Enforce server limits and return resource error codes |
| Not sending Publish requests (client) | Subscriptions expire | Keep the client's iterate/publish loop running |
| Not checking StatusCode (client) | Bad or uncertain values treated as good | Evaluate quality on every value |
| Sharing application data with the server without synchronization | Torn reads, race conditions | Use snapshots, queues, or the library's locking API |
| Running the OPC UA stack at control-loop priority | Control jitter from client load | Run at lower priority or in a separate process |
| Sending passwords on an insecure endpoint | Credential exposure | Offer username tokens only on encrypted endpoints |
| Ignoring certificate expiry | Sudden outages | Monitor and automate renewal (GDS push or scripted) |
| Overstating profile support | Interoperability failures | Document supported facets and verify with the CTT |
| Large browse results without continuation points | Memory spikes | Limit references per browse and implement continuation points |
| Treating client/server OPC UA as hard real-time | Missed deadlines | Use PubSub over TSN or a fieldbus for deterministic exchange |

---

### Conclusion

Implementing OPC UA servers and clients is as much a modeling and security task as a communications task. A solid server starts from a typed information model (reusing companion specifications where they exist), binds that model to real data through cached values or lightweight callbacks, enforces resource limits, and runs the stack at a priority that cannot disturb real-time control. A solid client discovers and validates endpoints, resolves nodes through namespace URIs and browse paths, keeps its publish loop alive, evaluates status codes, and recovers from disconnections. Security depends on correct certificates, trust-list management, current policies, and role-based authorization, and deterministic needs call for PubSub over TSN rather than the session-based model. Validation with the Compliance Test Tool, interoperability checks with third-party clients, fault injection, and load testing close the gap between a working prototype and a dependable product.

**Next Steps**

- Define the information model: choose the companion specifications, create ObjectTypes, and generate or author the NodeSet2 file.
- Select the stack and profile, size the resource limits (sessions, subscriptions, monitored items, buffers), and measure footprint on the target.
- Implement the data binding with a snapshot-based hand-off between the real-time application and the OPC UA task.
- Set up the security architecture: certificates, trust lists, enabled policies, user roles, and certificate renewal.
- Add methods, events, and alarms as required, and test with the Compliance Test Tool and multiple third-party clients.
- Evaluate PubSub (UADP over UDP, Ethernet/TSN, or MQTT) where deterministic or broker-based distribution is needed.

**Related Topics**

- IEC 62541 specification parts and OPC UA profiles
- OPC UA information modeling and NodeSet2 authoring tools
- Companion specifications (DI, Machinery, PackML, PLCopen, fieldbus integrations)
- OPC UA security, X.509 certificates, and Global Discovery Server (GDS)
- OPC UA PubSub, UADP and JSON mappings, and Security Key Service
- Time-Sensitive Networking (802.1AS, 802.1Qbv) and OPC UA FX
- open62541, Eclipse Milo, asyncua, and commercial OPC UA SDKs
- Industrial gateways and protocol translation (Modbus, PROFINET, EtherNet/IP, EtherCAT to OPC UA)
- MQTT and Sparkplug for IIoT data distribution
- Real-time operating systems for industrial communication
- IEC 62443 secure development lifecycle for embedded devices
- Conformance testing and the OPC Foundation certification program