## OPC UA Services (Browse, Read, Write, Call, Subscribe)


### Overview

OPC UA (IEC 62541) exposes server functionality through an abstract, service-oriented interface defined in **Part 4 (Services)**. The five operations covered here are the ones used most in day-to-day client/server work:

| Operation | Service Set | Key Services | Purpose |
| --- | --- | --- | --- |
| Browse | View | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes` | Discover nodes and references in the address space |
| Read | Attribute | `Read`, `HistoryRead` | Fetch attribute values (current or historical) |
| Write | Attribute | `Write`, `HistoryUpdate` | Modify attribute values |
| Call | Method | `Call` | Invoke server-side methods with arguments |
| Subscribe | Subscription and MonitoredItem | `CreateSubscription`, `CreateMonitoredItems`, `Publish`, `Republish`, etc. | Receive data changes and events without polling |

Other service sets exist and are outside the scope of this item: Discovery (`FindServers`, `GetEndpoints`), SecureChannel (`OpenSecureChannel`), Session (`CreateSession`, `ActivateSession`), NodeManagement (`AddNodes`, `DeleteNodes`) and Query (`QueryFirst`).

**Refresher, Address Space:** An OPC UA server organizes its data as a graph of *Nodes*. Each node has a `NodeId` (for example `ns=2;s=Boiler.Temperature` or `i=85`), a `NodeClass` (Object, Variable, Method, ObjectType, VariableType, ReferenceType, DataType, View), a set of *Attributes* (for example `Value`, `DataType`, `AccessLevel`), and typed *References* to other nodes (for example `Organizes`, `HasComponent`, `HasProperty`, `HasTypeDefinition`).

**Refresher, Session and SecureChannel:** Service requests (except discovery and channel setup) are sent over a *SecureChannel* (a signed/encrypted connection negotiated by `OpenSecureChannel`) and within an authenticated *Session* (created by `CreateSession` and authenticated by `ActivateSession`). The `authenticationToken` in every request header binds the request to its session.

**Note on terminology:** The `Subscribe` service set in Part 4 is a *client/server* notification mechanism with a Publish request/response cycle. It is distinct from OPC UA **PubSub** (Part 14), a broker or UDP multicast publisher/subscriber model with no sessions.

(svg_diagram) of the service interaction model:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-labelledby="svc_title">
<title id="svc_title">OPC UA Service Interaction Model (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA Service Interaction Model (svg_diagram)</text>
<rect x="20" y="60" width="150" height="290" rx="8" fill="#e8f0fe" stroke="#3367d6" />
<text x="95" y="90" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OPC UA Client</text>
<text x="95" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Application</text>
<text x="95" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Client stack</text>
<text x="95" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Request handles</text>
<text x="95" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Publish queue</text>
<rect x="200" y="60" width="400" height="290" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="400" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Session over SecureChannel</text>
<rect x="225" y="100" width="350" height="38" rx="5" fill="#ffffff" stroke="#888888" />
<text x="400" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Browse / BrowseNext / TranslateBrowsePaths</text>
<rect x="225" y="148" width="350" height="38" rx="5" fill="#ffffff" stroke="#888888" />
<text x="400" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Read / Write (Attribute service set)</text>
<rect x="225" y="196" width="350" height="38" rx="5" fill="#ffffff" stroke="#888888" />
<text x="400" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Call (Method service set)</text>
<rect x="225" y="244" width="350" height="38" rx="5" fill="#ffffff" stroke="#888888" />
<text x="400" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">CreateSubscription / CreateMonitoredItems</text>
<rect x="225" y="292" width="350" height="38" rx="5" fill="#ffffff" stroke="#888888" />
<text x="400" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Publish / Republish (notifications flow back)</text>
<rect x="630" y="60" width="150" height="290" rx="8" fill="#e6f4ea" stroke="#188038" />
<text x="705" y="90" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OPC UA Server</text>
<text x="705" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Address Space</text>
<rect x="645" y="130" width="120" height="30" rx="4" fill="#ffffff" stroke="#888888" />
<text x="705" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Objects (i=85)</text>
<rect x="645" y="170" width="120" height="30" rx="4" fill="#ffffff" stroke="#888888" />
<text x="705" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Variables</text>
<rect x="645" y="210" width="120" height="30" rx="4" fill="#ffffff" stroke="#888888" />
<text x="705" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Methods</text>
<rect x="645" y="250" width="120" height="30" rx="4" fill="#ffffff" stroke="#888888" />
<text x="705" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Events</text>
<line x1="172" y1="205" x2="198" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#arrE)" marker-start="url(#arrS)" />
<line x1="602" y1="205" x2="628" y2="205" stroke="#333333" stroke-width="2" marker-end="url(#arrE)" marker-start="url(#arrS)" />
</svg>

---

### Common Service Mechanics

#### Request and Response Headers

Every service request carries a `RequestHeader`, and every response carries a `ResponseHeader`.

| Field | Direction | Meaning |
| --- | --- | --- |
| `authenticationToken` | Request | Identifies the session (an opaque NodeId issued by `CreateSession`) |
| `timestamp` | Both | Time the message was created |
| `requestHandle` | Both | Client-chosen ID echoed in the response, used to correlate requests and responses |
| `returnDiagnostics` | Request | Bit mask that requests diagnostic detail (service-level, operation-level) |
| `timeoutHint` | Request | Maximum time in ms the client will wait; the server may abandon work after this |
| `serviceResult` | Response | `StatusCode` for the whole call (for example `BadSessionIdInvalid`) |
| `serviceDiagnostics`, `stringTable` | Response | Optional diagnostic data |

If a request fails as a whole, the server returns a `ServiceFault` containing only a response header with a `Bad` `serviceResult`. If the request itself is valid, `serviceResult` is `Good` and **per-operation results** are returned in arrays.

#### Batch Semantics

Most services operate on arrays (`nodesToRead[]`, `nodesToWrite[]`, `nodesToBrowse[]`, `methodsToCall[]`, `itemsToCreate[]`). Key rules:

- Results arrays have the **same length and order** as the request array.
- A failure for one element does not fail the others (each has its own `StatusCode`). Batches are not transactional.
- An empty array yields `BadNothingToDo`. Exceeding server limits yields `BadTooManyOperations`.
- Server limits are published under `Server.ServerCapabilities.OperationLimits` (for example `MaxNodesPerRead`, `MaxNodesPerWrite`, `MaxNodesPerBrowse`, `MaxNodesPerMethodCall`, `MaxMonitoredItemsPerCall`). Clients should read these and chunk their batches accordingly.

#### StatusCode Structure

A `StatusCode` is a 32-bit value. The top two bits encode severity: `00` Good, `01` Uncertain, `10` Bad. The remaining bits encode the sub-code, structure/limit info bits and the overflow flag. Frequently encountered codes:

| Name | Value | Typical service |
| --- | --- | --- |
| `Good` | `0x00000000` | All |
| `BadNothingToDo` | `0x800F0000` | All batch services |
| `BadTooManyOperations` | `0x80100000` | All batch services |
| `BadTimeout` | `0x800A0000` | All |
| `BadUserAccessDenied` | `0x801F0000` | Read, Write, Call, Browse |
| `BadSessionIdInvalid` | `0x80250000` | All |
| `BadSessionNotActivated` | `0x80270000` | All |
| `BadSubscriptionIdInvalid` | `0x80280000` | Subscription services |
| `BadNodeIdUnknown` | `0x80340000` | Read, Write, Browse, Call |
| `BadAttributeIdInvalid` | `0x80350000` | Read, Write |
| `BadNotReadable` | `0x803A0000` | Read |
| `BadNotWritable` | `0x803B0000` | Write |
| `BadOutOfRange` | `0x803C0000` | Write |
| `BadContinuationPointInvalid` | `0x804A0000` | BrowseNext |
| `BadTypeMismatch` | `0x80740000` | Write, Call |
| `BadMethodInvalid` | `0x80750000` | Call |
| `BadArgumentsMissing` | `0x80760000` | Call |
| `BadTooManyPublishRequests` | `0x80780000` | Publish |
| `BadNoSubscription` | `0x80790000` | Publish |
| `BadSequenceNumberUnknown` | `0x807A0000` | Republish, Publish acknowledgements |
| `BadMessageNotAvailable` | `0x807B0000` | Republish |
| `BadInvalidArgument` | `0x80AB0000` | Various |

#### Service Identifiers (UA Binary Encoding)

In UA Binary encoding every message body is prefixed with the NodeId of its *DefaultBinary* encoding object:

| Message | Encoding NodeId |
| --- | --- |
| `BrowseRequest` / `BrowseResponse` | `i=527` / `i=530` |
| `ReadRequest` / `ReadResponse` | `i=631` / `i=634` |
| `WriteRequest` / `WriteResponse` | `i=673` / `i=676` |
| `CallRequest` / `CallResponse` | `i=712` / `i=715` |
| `CreateSubscriptionRequest` / `Response` | `i=787` / `i=790` |
| `CreateMonitoredItemsRequest` / `Response` | `i=751` / `i=754` |
| `PublishRequest` / `PublishResponse` | `i=826` / `i=829` |

**Key Points**

- Always batch related operations into a single request to reduce round trips.
- Always inspect both `serviceResult` and every per-operation `StatusCode`.
- Respect `OperationLimits`; do not assume a server accepts arbitrarily large arrays.

---

### Browse Services

#### Purpose

Browse navigates the references between nodes. It is how a client discovers what exists on an unfamiliar server, finds the children of an object, finds the type definition of an instance, and locates methods and variables.

#### Well-Known Starting Nodes

| Node | NodeId | Description |
| --- | --- | --- |
| `RootFolder` | `i=84` | Root of the address space |
| `ObjectsFolder` | `i=85` | Container for instance objects (the usual starting point) |
| `TypesFolder` | `i=86` | Container for type definitions |
| `ViewsFolder` | `i=87` | Container for views |
| `Server` | `i=2253` | Server object (diagnostics, capabilities) |
| `Server_ServerArray` | `i=2254` | Server URIs |
| `Server_NamespaceArray` | `i=2255` | Namespace URI table used to map `ns=` indexes |
| `Server_ServerStatus` | `i=2256` | Server state and build info |
| `Server_ServerStatus_CurrentTime` | `i=2258` | Current server time |

Common reference types: `References` (`i=31`, abstract root), `HierarchicalReferences` (`i=33`), `Organizes` (`i=35`), `HasChild` (`i=34`), `HasSubtype` (`i=45`), `HasProperty` (`i=46`), `HasComponent` (`i=47`), `HasTypeDefinition` (`i=40`).

#### Browse Request Structure

`BrowseRequest` parameters:

- `view`: `ViewDescription` (`viewId`, `timestamp`, `viewVersion`). A null `viewId` means the entire address space.
- `requestedMaxReferencesPerNode`: limits references returned per node per call. `0` means no client limit, but the server may still apply its own.
- `nodesToBrowse[]`: array of `BrowseDescription`:

| Field | Meaning |
| --- | --- |
| `nodeId` | Node to start from |
| `browseDirection` | `Forward` (0), `Inverse` (1) or `Both` (2) |
| `referenceTypeId` | Reference type to follow (null returns all) |
| `includeSubtypes` | Whether subtypes of `referenceTypeId` also match |
| `nodeClassMask` | Bit mask restricting target node classes (0 means all) |
| `resultMask` | Bit mask selecting which fields to return in each reference |

`nodeClassMask` bits: Object `1`, Variable `2`, Method `4`, ObjectType `8`, VariableType `16`, ReferenceType `32`, DataType `64`, View `128`.

`resultMask` bits: ReferenceType `1`, IsForward `2`, NodeClass `4`, BrowseName `8`, DisplayName `16`, TypeDefinition `32`. A value of `63` (`0x3F`) returns all fields.

#### Browse Response Structure

Each `BrowseResult` contains a `statusCode`, an optional `continuationPoint` (a ByteString) and a `references[]` array of `ReferenceDescription`: `referenceTypeId`, `isForward`, `nodeId` (an `ExpandedNodeId`), `browseName` (a `QualifiedName` such as `2:Temperature`), `displayName` (a `LocalizedText`), `nodeClass` and `typeDefinition`.

#### Continuation Points and BrowseNext

If a node has more references than the server will return in one response, the server returns a non-empty `continuationPoint`. The client calls `BrowseNext` with it to get the next page. Continuation points are scarce server resources (limited by `MaxBrowseContinuationPoints`). Clients must either consume them fully or release them by calling `BrowseNext` with `releaseContinuationPoints = true`.

```mermaid
flowchart TD
    A[Browse with nodesToBrowse] --> B{continuationPoint present?}
    B -- No --> C[Process references]
    B -- Yes --> D[Process references so far]
    D --> E{More data needed?}
    E -- Yes --> F[BrowseNext with continuationPoint]
    F --> B
    E -- No --> G[BrowseNext with releaseContinuationPoints true]
    C --> H[Done]
    G --> H
```

#### TranslateBrowsePathsToNodeIds

Given a starting node and a `RelativePath` of `BrowseName` elements, the server resolves the path directly to `NodeId`s in a single call. This replaces a chain of Browse calls, and is the standard way to locate members of a known type independent of namespace-specific `NodeId`s.

Example path from `ObjectsFolder`: `/2:Boiler/2:Temperature`. Each `RelativePathElement` contains `referenceTypeId` (for example `HierarchicalReferences`), `isInverse`, `includeSubtypes` and `targetName` (a `QualifiedName`).

#### RegisterNodes and UnregisterNodes

`RegisterNodes` is an optimization hint. The client asks the server to prepare nodes for repeated access, and the server may return alias `NodeId`s that are faster to resolve. Servers may simply return the same IDs.

**Example**

Browse the children of `ObjectsFolder` (illustrative structure; field names follow Part 4, and exact JSON or binary encodings follow Part 6):

```json
{
  "RequestHeader": { "RequestHandle": 7, "TimeoutHint": 10000 },
  "View": { "ViewId": "i=0" },
  "RequestedMaxReferencesPerNode": 100,
  "NodesToBrowse": [
    {
      "NodeId": "i=85",
      "BrowseDirection": 0,
      "ReferenceTypeId": "i=33",
      "IncludeSubtypes": true,
      "NodeClassMask": 0,
      "ResultMask": 63
    }
  ]
}
```

**Output** (illustrative):

```text
Results[0].StatusCode = Good
Results[0].ContinuationPoint = <null>
  Organizes    Object   2:Boiler       (ns=2;s=Boiler)        Type: BoilerType
  Organizes    Object   0:Server       (i=2253)               Type: ServerType
  HasComponent Object   3:DeviceSet    (ns=3;i=5001)          Type: FolderType
```

---

### Read Service

#### Purpose

`Read` fetches the current value of one or more attributes of one or more nodes. It is synchronous and request/response based, and is suited to one-off reads, configuration values and on-demand snapshots.

#### Request Structure

| Field | Meaning |
| --- | --- |
| `maxAge` | Maximum acceptable age (ms) of the value. `0` forces a fresh read from the source. A very large value (up to `Int32.Max`) means a cached value is acceptable. |
| `timestampsToReturn` | `Source` (0), `Server` (1), `Both` (2) or `Neither` (3) |
| `nodesToRead[]` | Array of `ReadValueId` |

`ReadValueId` fields:

- `nodeId`: which node.
- `attributeId`: which attribute (see table below).
- `indexRange`: optional subset of an array or matrix value (for example `"2:5"` for elements 2 through 5, `"0,1"` for a cell in a 2-D array, `"1:2,0:3"` for a sub-matrix).
- `dataEncoding`: optional `QualifiedName` (for example `Default Binary`) for structured values.

#### Attribute IDs

| ID | Attribute | ID | Attribute |
| --- | --- | --- | --- |
| 1 | NodeId | 15 | ValueRank |
| 2 | NodeClass | 16 | ArrayDimensions |
| 3 | BrowseName | 17 | AccessLevel |
| 4 | DisplayName | 18 | UserAccessLevel |
| 5 | Description | 19 | MinimumSamplingInterval |
| 6 | WriteMask | 20 | Historizing |
| 7 | UserWriteMask | 21 | Executable |
| 8 | IsAbstract | 22 | UserExecutable |
| 9 | Symmetric | 23 | DataTypeDefinition |
| 10 | InverseName | 24 | RolePermissions |
| 11 | ContainsNoLoops | 25 | UserRolePermissions |
| 12 | EventNotifier | 26 | AccessRestrictions |
| 13 | **Value** | 27 | AccessLevelEx |
| 14 | DataType |  |  |

Not every attribute applies to every node class. For example, `Value` exists only on Variable and VariableType nodes, and `Executable` only on Method nodes. Reading an attribute that does not apply returns `BadAttributeIdInvalid`.

#### Response Structure: DataValue

Each result is a `DataValue`:

| Field | Meaning |
| --- | --- |
| `value` | A `Variant` holding a built-in type (Boolean, Int32, Double, String, DateTime, ExtensionObject, arrays, and so on) |
| `statusCode` | Quality of the value (`Good`, `Uncertain*`, `Bad*`) |
| `sourceTimestamp` | When the data source produced or sampled the value |
| `serverTimestamp` | When the server obtained the value |
| `sourcePicoseconds`, `serverPicoseconds` | Sub-100 ns resolution extension |

A `Bad` `statusCode` on the `DataValue` may indicate that the node exists but the underlying source is unavailable (for example `BadCommunicationError`, `BadSensorFailure`). This is different from an operation-level failure such as `BadNodeIdUnknown`.

#### Access Control During Read

The `AccessLevel` attribute (a bit mask) controls what operations the server supports on a Variable's value. `UserAccessLevel` is the effective level for the current session user. A `Value` read requires the `CurrentRead` bit (bit 0). If it is not set, the result is `BadNotReadable`. If the user lacks permission, the result is `BadUserAccessDenied`.

**Example**

Read `Value` and `DataType` of `ns=2;s=Boiler.Temperature` (illustrative):

```json
{
  "MaxAge": 0,
  "TimestampsToReturn": 2,
  "NodesToRead": [
    { "NodeId": "ns=2;s=Boiler.Temperature", "AttributeId": 13 },
    { "NodeId": "ns=2;s=Boiler.Temperature", "AttributeId": 14 }
  ]
}
```

**Output** (illustrative):

```text
Results[0]: Value=Double 72.41  Status=Good  SourceTimestamp=2026-10-01T05:12:33.120Z  ServerTimestamp=2026-10-01T05:12:33.125Z
Results[1]: Value=NodeId i=11 (Double)  Status=Good
```

#### HistoryRead (Brief)

`HistoryRead` retrieves historical data (raw, processed/aggregated, at-time) and historical events from nodes whose `Historizing` attribute is true and that support history. It uses continuation points for large results. Support depends on the server's history profiles.

---

### Write Service

#### Purpose

`Write` modifies attribute values, most often the `Value` attribute of a Variable (setpoints, commands, parameters).

#### Request Structure

`nodesToWrite[]` holds `WriteValue` entries:

| Field | Meaning |
| --- | --- |
| `nodeId` | Target node |
| `attributeId` | Attribute to write (normally 13, `Value`) |
| `indexRange` | Optional partial write of an array element range |
| `value` | A `DataValue` (`value` Variant, optional `statusCode`, optional timestamps) |

#### Response

`results[]` is an array of `StatusCode`, one per `WriteValue`, with the same ordering. There is no return value other than status.

#### Validation and Permission Rules

A server checks several conditions per write, each producing a distinct status:

| Check | Failure Code |
| --- | --- |
| Node exists | `BadNodeIdUnknown` |
| Attribute valid for node class | `BadAttributeIdInvalid` |
| Attribute is writable (`WriteMask` for non-Value attributes; `AccessLevel` bit `CurrentWrite` = 2 for `Value`) | `BadNotWritable` |
| User is permitted (`UserAccessLevel`, role permissions) | `BadUserAccessDenied` |
| Variant type matches the node's `DataType` (and `ValueRank`/`ArrayDimensions`) | `BadTypeMismatch` |
| Value within allowed range (server-enforced) | `BadOutOfRange` |
| Index range syntax valid | `BadIndexRangeInvalid` |
| Timestamp or status supplied but not writable | `BadWriteNotSupported` |

`AccessLevel` bits: `CurrentRead` 1, `CurrentWrite` 2, `HistoryRead` 4, `HistoryWrite` 8, `SemanticChange` 16, `StatusWrite` 32, `TimestampWrite` 64.

Clients should normally write only the `Variant` value and leave the status code and timestamps unset, because many servers do not support writing them (behavior varies by server).

#### Semantics

- The call returns once the server has accepted or rejected the write. Whether the new value has physically reached a field device (for example a PLC register) is server and device specific. A `Good` status can mean "accepted by the server" or "applied to the device" depending on implementation. Verify critical writes by reading back or by monitoring the value.
- Each `WriteValue` in a batch is independent. Partial success is possible.
- Writing a value that does not match the node's `DataType` exactly (for example sending `Int32` to a `Double` node) may be rejected or implicitly converted, depending on the server. Sending the exact type is the portable choice.

**Example**

```json
{
  "NodesToWrite": [
    {
      "NodeId": "ns=2;s=Boiler.Setpoint",
      "AttributeId": 13,
      "Value": { "Value": { "Type": 11, "Body": 75.0 } }
    }
  ]
}
```

(`Type` 11 is the built-in type id for `Double`.)

**Output** (illustrative):

```text
ServiceResult = Good
Results[0] = Good
```

---

### Call Service

#### Purpose

`Call` invokes one or more **Methods** on Object nodes. Methods represent actions or procedures rather than data (start a batch, reset an alarm, calibrate a sensor, generate a key). The service takes input arguments and returns output arguments.

#### Method Node Model

- A Method node (NodeClass Method) is attached to an Object (or ObjectType) with a `HasComponent` reference.
- Its signature is described by two optional Property children: `InputArguments` and `OutputArguments`, each an array of `Argument` structures (`name`, `dataType`, `valueRank`, `arrayDimensions`, `description`).
- The `Executable` attribute states whether the method can be called at all. `UserExecutable` states whether the current user may call it.

A method is always invoked **in the context of an Object**: `objectId` identifies the object instance and `methodId` identifies the method node. In the usual case the method node is a component of the instance, or of the instance's type (in which case the type's method is passed as `methodId`).

#### Request and Response

`CallRequest.methodsToCall[]` holds `CallMethodRequest`:

| Field | Meaning |
| --- | --- |
| `objectId` | The Object that provides the context for the call |
| `methodId` | The Method node to call |
| `inputArguments[]` | Array of `Variant` values matching `InputArguments` |

`CallResponse.results[]` holds `CallMethodResult`:

| Field | Meaning |
| --- | --- |
| `statusCode` | Overall result of this method call |
| `inputArgumentResults[]` | Per-argument `StatusCode`s (populated when argument validation fails) |
| `inputArgumentDiagnosticInfos[]` | Optional diagnostics |
| `outputArguments[]` | Output values as `Variant`s |

#### Error Semantics

| Situation | Status |
| --- | --- |
| `objectId` not found | `BadNodeIdUnknown` |
| Method not found or not a member of that object | `BadMethodInvalid` |
| Too few arguments | `BadArgumentsMissing` |
| Too many arguments | `BadTooManyArguments` |
| Argument type or shape mismatch | `BadInvalidArgument`, with `inputArgumentResults` holding `BadTypeMismatch` for the offending argument |
| User not permitted | `BadUserAccessDenied` |
| Method not executable | `BadNotExecutable` |

#### Usage Notes

- From the protocol perspective, `Call` is a request/response operation. Long-running actions are typically modeled by returning quickly, then exposing progress via a status Variable, an Event, or a state machine (for example the Programs model). Design around `timeoutHint` and server-side timeouts.
- Methods with side effects are not automatically idempotent. Retrying after a timeout can cause duplicate execution, so confirm the state before retrying.
- Method calls are auditable: servers can emit `AuditUpdateMethodEventType` events for calls.

**Example**

Discover the signature by reading the `InputArguments` property of the method, then call it:

```json
{
  "MethodsToCall": [
    {
      "ObjectId": "ns=2;s=Boiler",
      "MethodId": "ns=2;s=Boiler.StartBurner",
      "InputArguments": [ { "Type": 11, "Body": 50.0 } ]
    }
  ]
}
```

**Output** (illustrative):

```text
Results[0].StatusCode = Good
Results[0].InputArgumentResults = []
Results[0].OutputArguments = [ Boolean true, String "Burner started at 50.0 percent" ]
```

---

### Subscribe Services

#### Why Subscriptions

Polling with `Read` wastes bandwidth and can miss short-lived changes. The Subscription mechanism lets the server sample nodes itself and push only relevant changes to the client, batched and with guaranteed ordering, sequence numbers and retransmission.

#### Three Nested Concepts

| Concept | Created By | Role |
| --- | --- | --- |
| **Subscription** | `CreateSubscription` | Container with a publishing interval, keep-alive and lifetime counters. Bundles notifications into `NotificationMessage`s. |
| **MonitoredItem** | `CreateMonitoredItems` | Watches one attribute (for example a Variable `Value`) or an object's `EventNotifier` and samples it, filters it and queues changes. |
| **Publish** request | `Publish` | Client-supplied "return slots" that the server uses to send notifications. |

#### Subscription Parameters

`CreateSubscription` request fields:

| Field | Meaning |
| --- | --- |
| `requestedPublishingInterval` | How often (ms) the subscription may send a notification message |
| `requestedLifetimeCount` | Publishing intervals without a Publish request before the server deletes the subscription |
| `requestedMaxKeepAliveCount` | Publishing intervals without notifications before the server sends a keep-alive |
| `maxNotificationsPerPublish` | Cap on notifications per message (`0` means unlimited) |
| `publishingEnabled` | Whether publishing starts enabled |
| `priority` | Relative priority among subscriptions |

The server replies with `subscriptionId` and the **revised** values. The server may adjust any requested parameter, so clients must use the revised values.

The timing relationships are:

$$T_{keepalive} = T_p \times N_{ka}$$



$$T_{lifetime} = T_p \times N_{life}, \qquad N_{life} \ge 3 \times N_{ka}$$

where $T_p$ is the publishing interval, $N_{ka}$ is the keep-alive count and $N_{life}$ is the lifetime count. The lifetime count must be at least three times the keep-alive count so that a few missed keep-alives do not expire the subscription.

For example, with $T_p = 1000$ ms, $N_{ka} = 10$ and $N_{life} = 30$, the server sends a keep-alive every 10 s if nothing changed, and deletes the subscription after 30 s without client Publish requests being available.

#### MonitoredItem Creation

`CreateMonitoredItems` takes `subscriptionId`, `timestampsToReturn` and `itemsToCreate[]`. Each `MonitoredItemCreateRequest` contains:

- `itemToMonitor`: a `ReadValueId` (node, attribute, index range). For events, use attribute `EventNotifier` (12) of an Object such as `Server` (`i=2253`).
- `monitoringMode`: `Disabled` (no sampling, no reporting), `Sampling` (sample and queue, but report only when triggered by `SetTriggering`) or `Reporting` (sample and report).
- `requestedParameters` (`MonitoringParameters`):

| Field | Meaning |
| --- | --- |
| `clientHandle` | Client-chosen ID echoed in every notification, so that the client can map values to its own objects without a lookup |
| `samplingInterval` | Sampling period in ms. `0` means fastest practical rate; `-1` means use the publishing interval. |
| `filter` | `DataChangeFilter`, `AggregateFilter` or `EventFilter` (as an `ExtensionObject`) |
| `queueSize` | Number of samples or events to buffer between publishes |
| `discardOldest` | On queue overflow, drop the oldest (true) or newest (false) entry |

The response contains per-item `monitoredItemId` and revised `samplingInterval` and `queueSize`.

#### DataChangeFilter and Deadband

A `DataChangeFilter` has:

- `trigger`: `Status`, `StatusValue` (default) or `StatusValueTimestamp`.
- `deadbandType`: `None`, `Absolute` or `Percent`.
- `deadbandValue`: the threshold.

For `Absolute`, a change is reported only if $|V_{new}-V_{last}| > \Delta$. For `Percent`, the threshold is relative to the variable's engineering-unit range (the `EURange` property):

$$\left|V_{new}-V_{last}\right| > \frac{p}{100}\,\left(EU_{high}-EU_{low}\right)$$

Percent deadband requires the node to have an `EURange` property and to be numeric. Servers reject unsupported combinations with a Bad status.

#### EventFilter

For event monitoring, the `EventFilter` has:

- `selectClauses[]`: `SimpleAttributeOperand` entries naming fields to return (`typeDefinitionId`, `browsePath`, `attributeId`). Typical selections: `EventId`, `EventType`, `SourceNode`, `SourceName`, `Time`, `Message`, `Severity`.
- `whereClause`: a `ContentFilter` that restricts which events are delivered (for example `Severity >= 500` or `OfType(AlarmConditionType)`).

Event notifications arrive as an `EventFieldList` with the `clientHandle` and the selected fields in the order of the select clauses.

#### Queueing Behavior

A monitored item samples at $T_s$, while notifications are sent each $T_p$. For a continuously changing value, the number of samples that accumulate between publishes is approximately:

$$N_{queue} \approx \left\lceil \frac{T_p}{T_s} \right\rceil$$

[Inference] Choosing `queueSize` at least this large avoids overflow for constantly changing values, but the right size depends on change rates and deadbands.

With `queueSize = 1` the client receives only the latest value per publish. When a queue overflows, the affected entry is marked with the `Overflow` info bit in its `StatusCode` so the client can detect lost intermediate values.

#### Publish Mechanism

The client keeps several `Publish` requests outstanding at the server. Each request may carry `subscriptionAcknowledgements[]` (each holding `subscriptionId` and `sequenceNumber`) to acknowledge previously received messages. The server answers a `Publish` request when a subscription has something to report.

`PublishResponse` contains:

| Field | Meaning |
| --- | --- |
| `subscriptionId` | Which subscription produced the message |
| `availableSequenceNumbers[]` | Sequence numbers still in the server's retransmission queue |
| `moreNotifications` | True if more notifications are pending for this subscription |
| `notificationMessage` | `sequenceNumber`, `publishTime`, and `notificationData[]` |
| `results[]` | Status of each acknowledgement sent in the request |

`notificationData[]` entries are one of:

- `DataChangeNotification`: list of `MonitoredItemNotification` (`clientHandle`, `value` as `DataValue`).
- `EventNotificationList`: list of `EventFieldList`.
- `StatusChangeNotification`: subscription-level status change (for example `BadTimeout` when the subscription expires).

**Keep-alive:** When nothing has changed for $N_{ka}$ intervals, the server answers with a `PublishResponse` containing an empty `notificationData` and the *next* sequence number. It does not consume a sequence number.

**Republish:** If the client detects a gap in sequence numbers, it calls `Republish(subscriptionId, retransmitSequenceNumber)` to fetch a message from the server's retransmission queue. If the message is no longer available, the response is `BadMessageNotAvailable`.

**Publish queue starvation:** If a notification is ready but no `Publish` request is queued, the subscription becomes *late* and waits. Keeping too few outstanding requests harms latency, while too many yields `BadTooManyPublishRequests`. The number of outstanding requests a server tolerates varies by server (commonly related to the number of subscriptions).

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CreateSubscription(publishingInterval, lifetimeCount, keepAliveCount)
    S-->>C: subscriptionId and revised parameters
    C->>S: CreateMonitoredItems(subscriptionId, itemsToCreate)
    S-->>C: monitoredItemIds and revised samplingInterval, queueSize
    C->>S: Publish(no acks)
    C->>S: Publish(no acks)
    Note over S: Samples items, queues changes
    S-->>C: PublishResponse(seq 1, DataChangeNotification)
    C->>S: Publish(ack seq 1)
    Note over S: No changes for keepAliveCount intervals
    S-->>C: PublishResponse(keep-alive, next seq 2)
    Note over C,S: Client sees a gap in sequence numbers
    C->>S: Republish(subscriptionId, retransmitSequenceNumber)
    S-->>C: NotificationMessage from retransmission queue
    C->>S: DeleteSubscriptions(subscriptionId)
    S-->>C: results
```

#### Other Subscription Services

| Service | Purpose |
| --- | --- |
| `ModifySubscription` | Change publishing interval, counts, priority |
| `SetPublishingMode` | Enable or disable publishing for one or more subscriptions |
| `ModifyMonitoredItems` | Change sampling interval, filter, queue size |
| `SetMonitoringMode` | Switch items between Disabled, Sampling and Reporting |
| `SetTriggering` | Make a *triggering item* cause *linked items* (in Sampling mode) to report their queued values |
| `DeleteMonitoredItems` | Remove items |
| `DeleteSubscriptions` | Remove subscriptions and their items |
| `TransferSubscriptions` | Move subscriptions from a previous session to the current one (used for reconnect and redundancy) |

#### Reconnection Strategy

When the transport or session breaks, subscriptions survive on the server until their lifetime expires. A robust client:

1. Re-establishes the SecureChannel (or creates a new one).
2. Re-activates the old session if it still exists, or creates a new session and calls `TransferSubscriptions` with `sendInitialValues` as needed.
3. Resumes `Publish` requests and uses `Republish` to recover missed messages where possible.
4. Falls back to recreating subscriptions and monitored items if the server no longer has them.

**Example**

Subscribe to data changes with a 1 s publishing interval, a 500 ms sampling interval, a queue of 10, and an absolute deadband of 0.5 (illustrative structure):

```json
{
  "SubscriptionId": 1,
  "TimestampsToReturn": 2,
  "ItemsToCreate": [
    {
      "ItemToMonitor": { "NodeId": "ns=2;s=Boiler.Temperature", "AttributeId": 13 },
      "MonitoringMode": 2,
      "RequestedParameters": {
        "ClientHandle": 101,
        "SamplingInterval": 500,
        "QueueSize": 10,
        "DiscardOldest": true,
        "Filter": {
          "Type": "DataChangeFilter",
          "Trigger": 1,
          "DeadbandType": 1,
          "DeadbandValue": 0.5
        }
      }
    }
  ]
}
```

(`MonitoringMode` 2 is `Reporting`; `DeadbandType` 1 is `Absolute`.)

**Output** (illustrative):

```text
CreateMonitoredItems: Results[0] = Good, MonitoredItemId=1, RevisedSamplingInterval=500, RevisedQueueSize=10
PublishResponse: Seq=1, PublishTime=2026-10-01T05:12:35Z
  MonitoredItemNotification: ClientHandle=101, Value=72.41 (Good)   <- initial value
PublishResponse: Seq=2
  MonitoredItemNotification: ClientHandle=101, Value=73.02 (Good)
```

---

### End-to-End Client Example

The following Python example uses the open-source `asyncua` library to exercise Browse, Read, Write, Call and Subscribe. API names and behavior may vary between library versions and servers, so verify against the installed version's documentation.

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://localhost:4840/freeopcua/server/"
NS_URI = "urn:example:boiler"


class SubHandler:
    """Receives callbacks from the Publish loop."""

    def datachange_notification(self, node, val, data):
        item = data.monitored_item.Value
        print(f"[DataChange] {node} = {val}  status={item.StatusCode.name}  src={item.SourceTimestamp}")

    def event_notification(self, event):
        print("[Event]", event)

    def status_change_notification(self, status):
        print("[StatusChange]", status)


async def main():
    async with Client(URL) as client:
        ns = await client.get_namespace_index(NS_URI)

        # ---- Browse ----
        boiler = await client.nodes.objects.get_child([f"{ns}:Boiler"])
        for ref in await boiler.get_children_descriptions():
            print("Browse:", ref.NodeClass.name, ref.BrowseName.to_string(), ref.NodeId)

        # ---- Read (Value, DataType, AccessLevel) ----
        temp = await boiler.get_child([f"{ns}:Temperature"])
        dv = await temp.read_data_value()
        print("Read Value:", dv.Value.Value, dv.StatusCode.name, dv.SourceTimestamp)
        print("Read DataType:", await temp.read_data_type())
        print("Read AccessLevel:", await temp.read_attribute(ua.AttributeIds.AccessLevel))

        # ---- Write (send only the Variant; let the server set timestamps) ----
        setpoint = await boiler.get_child([f"{ns}:Setpoint"])
        await setpoint.write_value(ua.Variant(75.0, ua.VariantType.Double))

        # ---- Call ----
        result = await boiler.call_method(f"{ns}:StartBurner", 50.0)
        print("Call output:", result)

        # ---- Subscribe ----
        sub = await client.create_subscription(1000, SubHandler())
        handle = await sub.subscribe_data_change(temp)
        await asyncio.sleep(10)
        await sub.unsubscribe(handle)
        await sub.delete()


asyncio.run(main())
```

**Output** (illustrative):

```text
Browse: Variable 2:Temperature ns=2;s=Boiler.Temperature
Browse: Variable 2:Setpoint ns=2;s=Boiler.Setpoint
Browse: Method 2:StartBurner ns=2;s=Boiler.StartBurner
Read Value: 72.41 Good 2026-10-01 05:12:33.120000
Read DataType: i=11
Call output: [True, 'Burner started at 50.0 percent']
[DataChange] ns=2;s=Boiler.Temperature = 72.41  status=Good  src=2026-10-01 05:12:35.002000
[DataChange] ns=2;s=Boiler.Temperature = 73.02  status=Good  src=2026-10-01 05:12:37.004000
```

---

### Choosing the Right Service

| Need | Service | Reason |
| --- | --- | --- |
| Discover unknown structure | Browse, BrowseNext | Walks references, supports paging |
| Resolve a known path | TranslateBrowsePathsToNodeIds | One round trip instead of many browses |
| Get a configuration value once | Read | Simple, synchronous |
| Continuously track process values | Subscribe (DataChange) | Server-side sampling, deadband, batching |
| React to alarms and state transitions | Subscribe (EventFilter) | Delivers discrete events with selected fields |
| Change a setpoint or parameter | Write | Direct attribute modification |
| Trigger an action with arguments and results | Call | Typed input and output arguments |
| Retrieve past values | HistoryRead | Requires a historizing node |
| High-rate many-to-many distribution without sessions | PubSub (Part 14) | Not a Part 4 service; brokered or multicast |

---

### Security and Authorization

- All services run inside a session on a SecureChannel. The channel security mode (`None`, `Sign`, `SignAndEncrypt`) and security policy (for example `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss`) are chosen at `OpenSecureChannel` from the server's advertised endpoints. Production systems should avoid `None`.
- The user is authenticated in `ActivateSession` with a `UserIdentityToken` (Anonymous, UserName, X509Certificate or IssuedToken).
- Authorization is enforced per service and per node through `AccessLevel`/`UserAccessLevel`, `WriteMask`/`UserWriteMask`, `Executable`/`UserExecutable`, `RolePermissions`/`UserRolePermissions` and `AccessRestrictions` (for example `SigningRequired`, `EncryptionRequired`).
- Browse results may omit nodes the user cannot see, so two users can legitimately observe different address spaces.
- Servers can raise audit events for writes (`AuditWriteUpdateEventType`) and method calls (`AuditUpdateMethodEventType`), which matters for traceability in regulated environments.

---

### Performance and Design Best Practices

- **Batch and chunk:** combine operations per request but stay within `OperationLimits`.
- **Prefer subscriptions to polling** for values that change. Use `Read` for occasional or on-demand values.
- **Tune sampling and publishing independently:** sample fast enough to capture changes, publish at the rate the application can consume.
- **Use deadbands** to cut noise on analog signals, and size `queueSize` based on $T_p/T_s$.
- **Set `clientHandle`** to an index into a client-side table so notifications are dispatched without string lookups.
- **Keep several Publish requests outstanding** per session and acknowledge every received sequence number.
- **Release continuation points** you do not intend to finish.
- **Cache resolved `NodeId`s** and namespace indexes. Re-read `NamespaceArray` after reconnection because `ns=` indexes can change between server restarts.
- **Verify critical writes** by reading back or subscribing, since a `Good` write status does not always mean the field device has acted.
- **Do not retry `Call` blindly** after a timeout, since methods may not be idempotent.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| `BadNodeIdUnknown` | Wrong namespace index or identifier | Re-read `NamespaceArray`, re-resolve with `TranslateBrowsePathsToNodeIds` |
| `BadAttributeIdInvalid` | Attribute not valid for the node class | Check `NodeClass` first |
| `BadNotWritable` | `CurrentWrite` bit not set in `AccessLevel` | Read `AccessLevel` and `UserAccessLevel` |
| `BadUserAccessDenied` | Insufficient user role or permissions | Check the user identity and `RolePermissions` |
| `BadTypeMismatch` on write | Variant type differs from the node's `DataType` | Read `DataType` and send the exact built-in type |
| `BadTooManyOperations` | Batch exceeds `OperationLimits` | Split into smaller requests |
| `BadContinuationPointInvalid` | Continuation point expired or was released | Restart the browse |
| `BadMethodInvalid` or `BadArgumentsMissing` | Wrong `objectId`/`methodId` or argument count | Read `InputArguments` of the method |
| `BadTooManyPublishRequests` | Too many outstanding Publish requests | Reduce the outstanding count |
| `BadNoSubscription` | Publish issued when the session has no subscriptions | Create a subscription before sending Publish |
| `BadSubscriptionIdInvalid` | Subscription expired (lifetime elapsed) or deleted | Recreate or transfer the subscription |
| `BadSequenceNumberUnknown` | Acknowledging a sequence number the server does not know | Drop the stale acknowledgement |
| Missing intermediate values | Queue overflow (`Overflow` info bit set) | Increase `queueSize` or reduce the sampling rate |
| Notifications delayed | Subscription *late* due to an empty Publish queue | Queue more Publish requests |

---

**Key Points**

- OPC UA services are request/response operations over a session on a SecureChannel, with array-based batching and per-operation `StatusCode`s.
- **Browse** navigates references (use continuation points and `TranslateBrowsePathsToNodeIds`), **Read** and **Write** operate on attributes, **Call** invokes methods with typed arguments, and **Subscribe** pushes data changes and events using a Publish queue with sequence numbers, keep-alives and retransmission.
- Server-imposed limits (`OperationLimits`, continuation points, revised subscription parameters) shape correct client behavior. Always use the revised values returned by the server.
- Access control spans `AccessLevel`, `UserAccessLevel`, role permissions and method executability, and the effective result depends on the authenticated user.

**Conclusion**

Mastering these five service families gives a client complete control over an OPC UA address space: discovering it (Browse), inspecting and changing state (Read, Write), triggering actions (Call) and observing live behavior efficiently (Subscribe). Correct handling of batching, status codes, continuation points, publish queues and reconnection is what separates a demo client from a production-grade one.

**Related Topics**

- OPC UA Address Space Modeling (Nodes, References, Type Definitions)
- OPC UA SecureChannel, Sessions and Security Policies
- OPC UA HistoryRead and HistoryUpdate (Raw, Processed and Event History)
- OPC UA Alarms and Conditions
- OPC UA PubSub (Part 14) with MQTT and UDP Transports
- OPC UA Information Models and Companion Specifications
- OPC UA Discovery (`FindServers`, `GetEndpoints`, LDS)
- OPC UA Node Management, Query and Views
- Client Reconnection, Redundancy and `TransferSubscriptions`
- OPC UA Server and Client SDKs (open62541, asyncua, Eclipse Milo, .NET Standard Stack)