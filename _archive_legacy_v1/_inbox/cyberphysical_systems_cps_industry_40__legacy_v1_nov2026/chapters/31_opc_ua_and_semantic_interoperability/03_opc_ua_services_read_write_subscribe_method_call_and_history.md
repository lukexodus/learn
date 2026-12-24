## OPC UA Services: Read, Write, Subscribe, Method Call, and History


### Scope and Purpose

OPC UA (Unified Architecture, IEC 62541) Client/Server communication is defined as a set of **services** in Part 4. Each service is a request/response pair that a client sends to a server over a Secure Channel and a Session. This topic covers the five service families most used in industrial integration: **Read** and **Write** (Attribute Service Set), **Subscribe** (Subscription and MonitoredItem Service Sets), **Method Call** (Method Service Set) and **History** (HistoryRead and HistoryUpdate in the Attribute Service Set, with semantics from Part 11 and aggregates from Part 13).

In Cyber-Physical Systems (CPS) and Industry 4.0, these services are the operational interface between a machine's information model and consumers such as SCADA, MES, analytics pipelines and cloud gateways. The Address Space (the graph of nodes a server exposes, connected by typed references) defines *what* can be accessed. The services define *how* it is accessed: on demand, by change notification, by invoking behavior, or by retrieving stored values.

**Key Points**

- Every service call is executed inside a **Session** that runs over a **Secure Channel**. Authorization is evaluated per session, per node and per service, so a successful connection does not imply that a given Read, Write or Call will succeed.
- **Read** and **Write** are on-demand and attribute-oriented. Any attribute of any node can be addressed (Value, DataType, AccessLevel, and others), but Value is the common target.
- **Subscriptions** are the efficient path for continuous data. The server samples **MonitoredItems**, queues notifications, and returns them in response to client-issued **Publish** requests. Data flows on the client-initiated connection, so no callback port is needed.
- **Method Call** invokes behavior defined in the information model, with typed input and output arguments, and per-argument result codes.
- **History** services read and update stored values and events. Support is optional and depends on the server's declared profiles and facets and on whether a node has `Historizing` set.
- Results are reported at two levels: a **ServiceResult** for the whole call and a **StatusCode per operation** inside it. Clients must check both.
- Operations are batched. A single request carries arrays of nodes or items. Servers advertise limits (`OperationLimits`) that clients must respect.
- Behavior, limits and optional features vary by server, so verify against the product's profile and conformance statements.

### Service Architecture

#### Layering

```mermaid
flowchart TD
    A["Application: read, write, subscribe, call, history"] --> B["Service layer: Part 4 request/response messages"]
    B --> C["Session: CreateSession, ActivateSession, authentication token"]
    C --> D["Secure Channel: OpenSecureChannel, signing, encryption, sequence numbers"]
    D --> E["Transport mapping: opc.tcp, HTTPS, WebSockets"]
    E --> F["Network"]
```

| Layer | Responsibility |
| --- | --- |
| Secure Channel | Message integrity, confidentiality (per Security Mode and Policy), replay protection, token renewal |
| Session | Application-level context: user identity, subscriptions, continuation points, diagnostics |
| Service | The request and response structures that carry operations on nodes |

Every request begins with a `RequestHeader` (authentication token, timestamp, `RequestHandle`, `ReturnDiagnostics` bit mask, `TimeoutHint`) and every response with a `ResponseHeader` (timestamp, `RequestHandle`, `ServiceResult`, optional diagnostics). The `RequestHandle` lets a client match asynchronous responses to requests, and `TimeoutHint` tells the server how long the client will wait.

#### Service Sets Relevant to This Topic

| Service set | Services | Purpose |
| --- | --- | --- |
| Attribute | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Access attributes and history |
| Method | `Call` | Invoke methods |
| MonitoredItem | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetMonitoringMode`, `SetTriggering`, `DeleteMonitoredItems` | Define what is sampled and how |
| Subscription | `CreateSubscription`, `ModifySubscription`, `SetPublishingMode`, `Publish`, `Republish`, `TransferSubscriptions`, `DeleteSubscriptions` | Define notification delivery |
| View | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes`, `UnregisterNodes` | Navigate and prepare node access |

#### Result Codes

A `StatusCode` is a 32-bit value. The top two bits give severity (Good, Uncertain, Bad), the next bits the specific sub-code, and low bits carry info flags (for example, limit status and historian flags).

| Code (examples) | Meaning |
| --- | --- |
| `Good` | Operation succeeded |
| `GoodNoData` | Success, but no data exists for the request (history) |
| `GoodMoreData` | Success, more data available via continuation point (history) |
| `Uncertain...` | Value usable with caution (for example, sensor out of calibration, last usable value) |
| `BadNodeIdUnknown` | NodeId does not exist |
| `BadAttributeIdInvalid` | Attribute not valid for the node class |
| `BadNotReadable` / `BadNotWritable` | AccessLevel does not allow the operation |
| `BadUserAccessDenied` | The session's user lacks permission |
| `BadTypeMismatch` | Written value has the wrong data type |
| `BadOutOfRange` | Value outside permitted range |
| `BadIndexRangeInvalid` / `BadIndexRangeNoData` | Index range malformed, or the range selects nothing |
| `BadTooManyOperations` | Request exceeds server `OperationLimits` |
| `BadMethodInvalid`, `BadArgumentsMissing`, `BadTooManyArguments`, `BadInvalidArgument` | Method call errors |
| `BadTooManySubscriptions`, `BadTooManyMonitoredItems`, `BadTooManyPublishRequests` | Resource limits |
| `BadSessionIdInvalid`, `BadSecureChannelClosed`, `BadTimeout` | Session or channel failure |
| `BadHistoryOperationUnsupported` | History service not supported on the node |

Exact subcodes are defined in the StatusCode tables of the specification, and servers may return different Bad codes for the same underlying fault. Clients should branch on severity first and use specific codes for diagnostics.

**Rule:** a service can succeed overall (`ServiceResult` Good) while individual operations fail. Always iterate the per-operation `results` array.

### Read Service

#### Request Structure

| Field | Meaning |
| --- | --- |
| `MaxAge` | Maximum acceptable age (ms) of a cached value. `0` forces a fresh read from the source. A very large value (`2^31-1`) asks for the cached value. |
| `TimestampsToReturn` | `Source`, `Server`, `Both` or `Neither` |
| `NodesToRead[]` | Each entry: `NodeId`, `AttributeId`, optional `IndexRange`, optional `DataEncoding` |

The response returns a `DataValue` per entry: `Value`, `StatusCode`, `SourceTimestamp`, `ServerTimestamp` (plus optional picosecond fields).

#### Attributes Commonly Read

| AttributeId | Attribute | Notes |
| --- | --- | --- |
| 13 | `Value` | Variable and VariableType |
| 14 | `DataType` | NodeId of the data type |
| 15 | `ValueRank` | Scalar or array dimensionality |
| 17 | `AccessLevel` | Bit mask of allowed access |
| 18 | `UserAccessLevel` | Access for the current user |
| 20 | `Historizing` | Whether the server stores history for the node |
| 3 / 4 | `BrowseName` / `DisplayName` | Names |
| 1 | `NodeId` | Identifier |

Engineering units and ranges are not attributes. They are Properties (`EngineeringUnits`, `EURange`) and are read through their own `Value` attribute after resolving their NodeIds.

#### Semantics Worth Knowing

- **Index range:** `IndexRange` selects part of an array or string, using syntax such as `5`, `2:4`, or `0:2,1:3` for multi-dimensional arrays. It applies to the `Value` attribute only.
- **Timestamps:** `SourceTimestamp` is when the value was acquired at its source (for example, the PLC or sensor). `ServerTimestamp` is when the server recorded it. Their difference approximates acquisition-to-server latency only if clocks are synchronized.
- **MaxAge:** a client that wants a guaranteed fresh value uses `MaxAge = 0`, understanding that the server may then read from the device. Servers that cannot do this return the cached value and still mark the timestamp, so check `SourceTimestamp` if freshness matters.
- **Quality:** a `Value` with `Uncertain` or `Bad` status may still carry a last-known value. Do not use it for control decisions without handling the status.
- **Batching:** multiple nodes in one Read amortize header and round-trip cost. The server limit is `MaxNodesPerRead` (see Operation Limits).

**Example** (Python, `asyncua`, single and batched reads; API details vary by library version):

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://plc-gw.plant.example:4840"

async def main():
    async with Client(URL) as client:
        idx = await client.get_namespace_index("http://acme.example/Filler/")
        speed = client.get_node(f"ns={idx};s=Filler01.Motor104.ActualSpeed")
        temp = client.get_node(f"ns={idx};s=Filler01.Motor104.BearingTemp")

        # Single read with full DataValue (status and timestamps)
        dv = await speed.read_data_value()
        print(dv.Value.Value, dv.StatusCode.name,
              dv.SourceTimestamp, dv.ServerTimestamp)

        # Batched read: one request, two operations
        values = await client.read_values([speed, temp])
        print(values)

        # Read an attribute other than Value
        access = await speed.read_attribute(ua.AttributeIds.UserAccessLevel)
        print("UserAccessLevel:", access.Value.Value)

asyncio.run(main())
```

### Write Service

#### Request Structure

`Write` takes `NodesToWrite[]`, each with `NodeId`, `AttributeId`, optional `IndexRange` and a `DataValue` carrying the value. The response is an array of `StatusCode`, one per write. A Write may set only the value, or also a status code and timestamps, but servers commonly accept only the value and reject or ignore client-supplied timestamps [Unverified: support for client-written status and timestamps varies by server].

#### Authorization and Validation

A write succeeds only when all of these hold:

1. The node's `AccessLevel` includes `CurrentWrite` (for Value writes).
2. The session's `UserAccessLevel` (and role permissions where implemented) permits it.
3. The attribute is writable according to `WriteMask` and `UserWriteMask` (for attributes other than Value).
4. The value's data type matches or is convertible per the server's rules, and satisfies range checks.

Servers validate on their own. A model's declared `EURange` is informational, and the server should still enforce limits that protect the process.

#### Semantics Worth Knowing

- **Write is not "apply and complete".** A `Good` result means the server accepted the value. It does not guarantee the physical output has changed. For actuators, read back an actual-value variable or use a Method with defined completion behavior.
- **Atomicity:** operations in one request are not transactional. Some writes may succeed while others fail. If a set of values must change together, model it as a Method with structured arguments or a single structured Variable.
- **Concurrency:** UA has no built-in locking for writes. Multiple clients can overwrite each other. Coordinate through the model (for example, an ownership or "mode" variable) or use Methods that enforce state-dependent rules.
- **Partial array writes** use `IndexRange`, and the target range must exist (`BadIndexRangeNoData` if not).
- **Type handling:** write the exact data type. Some servers coerce compatible types, others return `BadTypeMismatch`.
- **Safety:** treat writable Variables as control interfaces. Enforce authentication, `SignAndEncrypt`, and server-side validation. Safety functions should not depend on a UA write.

**Example** (writing a setpoint with type-explicit variant and status check):

```python
import asyncio
from asyncua import Client, ua

async def main():
    async with Client("opc.tcp://plc-gw.plant.example:4840") as client:
        idx = await client.get_namespace_index("http://acme.example/Filler/")
        sp = client.get_node(f"ns={idx};s=Filler01.Motor104.SetpointSpeed")

        try:
            await sp.write_value(ua.DataValue(ua.Variant(1200.0, ua.VariantType.Double)))
        except ua.UaStatusCodeError as err:
            # Per-operation failure surfaces as a status-code exception in this library
            print("Write rejected:", err)
            return

        # Read back the actual value to confirm the process followed
        actual = await client.get_node(
            f"ns={idx};s=Filler01.Motor104.ActualSpeed").read_value()
        print("Actual speed:", actual)

asyncio.run(main())
```

### Subscribe: Subscriptions and MonitoredItems

#### Concept

A **Subscription** is a session-bound container that delivers notifications to a client. It holds **MonitoredItems**, each of which watches an attribute of a node (for data changes) or an event notifier (for events). The server samples the item, applies a filter, places results in a queue, and, at each publishing interval, packages queued notifications into a `NotificationMessage` that it sends in response to an outstanding `Publish` request.

The inversion matters: the **client** sends `Publish` requests ahead of time, and the **server** answers them when it has data. The connection is always client-initiated, which is why UA traverses firewalls more easily than DCOM-based Classic OPC.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="100%" role="img" aria-label="OPC UA subscription pipeline from sampling to publish">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA Subscription Pipeline (svg_diagram)</text>
<rect x="10" y="40" width="780" height="420" rx="8" fill="#ffffff" stroke="#999999" />
<rect x="30" y="70" width="170" height="70" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="115" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Data source</text>
<text x="115" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">PLC / sensor / driver</text>
<line x1="200" y1="105" x2="238" y2="105" stroke="#1a1a1a" stroke-width="2" marker-end="url(#sa)" />
<text x="219" y="97" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">sample</text>
<rect x="240" y="70" width="170" height="70" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="325" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">MonitoredItem</text>
<text x="325" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">sampling interval</text>
<text x="325" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">filter: deadband / trigger</text>
<line x1="410" y1="105" x2="448" y2="105" stroke="#1a1a1a" stroke-width="2" marker-end="url(#sa)" />
<text x="429" y="97" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">enqueue</text>
<rect x="450" y="70" width="150" height="70" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="525" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Item queue</text>
<text x="525" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">queueSize, discardOldest</text>
<text x="525" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">overflow flag on status</text>
<line x1="600" y1="105" x2="638" y2="105" stroke="#1a1a1a" stroke-width="2" marker-end="url(#sa)" />
<text x="619" y="97" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">each cycle</text>
<rect x="640" y="70" width="140" height="70" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="710" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Subscription</text>
<text x="710" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">publishingInterval</text>
<text x="710" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">keep-alive, lifetime</text>
<line x1="710" y1="142" x2="710" y2="228" stroke="#1a1a1a" stroke-width="2" marker-end="url(#sa)" />
<text x="720" y="190" font-family="sans-serif" font-size="11" fill="#1a1a1a">NotificationMessage</text>
<rect x="540" y="230" width="240" height="70" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="660" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Publish response</text>
<text x="660" y="273" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">sequence number, data changes,</text>
<text x="660" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">events, acknowledgements</text>
<line x1="540" y1="265" x2="352" y2="265" stroke="#1a1a1a" stroke-width="2" marker-end="url(#sa)" />
<text x="446" y="257" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1a1a1a">response travels back</text>
<rect x="60" y="230" width="290" height="70" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="205" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Client</text>
<text x="205" y="273" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">keeps several Publish requests outstanding,</text>
<text x="205" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">acknowledges received sequence numbers</text>
<line x1="205" y1="228" x2="205" y2="172" stroke="#1a1a1a" stroke-width="2" stroke-dasharray="5 3" />
<text x="215" y="200" font-family="sans-serif" font-size="11" fill="#1a1a1a">Publish requests (client-initiated)</text>
<text x="400" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Sampling is server-side and independent of publishing: items sample at their own interval.</text>
<text x="400" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Queues absorb bursts between publish cycles. Keep-alives prove liveness when nothing changed.</text>
<text x="400" y="384" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Lifetime expiry deletes the subscription if the client stops sending Publish requests.</text>
<text x="400" y="420" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Note: the dashed Publish path indicates requests; the data travels in the responses.</text>
</svg>

#### Subscription Parameters

| Parameter | Meaning | Guidance |
| --- | --- | --- |
| `RequestedPublishingInterval` | Period (ms) between publish cycles | Match the consumer's need, not the sampling rate. 500–5000 ms is common for supervisory use. The server may revise it. |
| `RequestedLifetimeCount` | Publish cycles without a client `Publish` request before the subscription is deleted | Must be at least 3 times `MaxKeepAliveCount`. |
| `RequestedMaxKeepAliveCount` | Cycles with no data before a keep-alive message is sent | Defines how fast the client notices a dead link. |
| `MaxNotificationsPerPublish` | Cap per message (`0` for no limit) | Limits message size on constrained links. |
| `PublishingEnabled` | Activates delivery | Toggle with `SetPublishingMode`. |
| `Priority` | Relative priority among subscriptions | Servers use it when several are ready. |

Liveness arithmetic: with publishing interval $T_p$ and keep-alive count $K$, the client expects some message (data or keep-alive) at least every:

$$T_{keepalive} = K \cdot T_p$$

and the subscription expires after roughly:

$$T_{expiry} = L \cdot T_p, \qquad L \ge 3K$$

**Example:** $T_p = 1000$ ms, $K = 10$, $L = 30$. The client sees a message at least every 10 s and the server drops the subscription after about 30 s without Publish requests. A client that wants to detect link loss within 5 s should lower $K$ (for example to 5), at the cost of more keep-alive messages.

#### MonitoredItem Parameters

| Parameter | Meaning |
| --- | --- |
| `ItemToMonitor` | NodeId and AttributeId (typically `Value`, or `EventNotifier` for events) |
| `MonitoringMode` | `Disabled`, `Sampling` (sample and queue but do not report), `Reporting` |
| `SamplingInterval` | How often the server samples (ms). `-1` inherits the publishing interval, `0` asks for the fastest possible or exception-based sampling. Constrained by the node's `MinimumSamplingInterval`. |
| `Filter` | `DataChangeFilter` (trigger and deadband) for data, `EventFilter` for events, `AggregateFilter` for server-computed aggregates |
| `QueueSize` | Number of notifications buffered between publishes (`1` means keep only the latest) |
| `DiscardOldest` | Overflow policy: drop the oldest (true) or the newest (false) |
| `ClientHandle` | Client-chosen ID echoed in notifications for matching |

Servers return **revised** values for sampling interval and queue size, which the client must read and honor.

#### Data Change Filter

| Element | Options |
| --- | --- |
| `Trigger` | `Status` (status code change), `StatusValue` (default: status or value change), `StatusValueTimestamp` (also timestamp change) |
| `DeadbandType` | `None`, `Absolute`, `Percent` (percent of `EURange`) |
| `DeadbandValue` | Threshold |

An absolute deadband $\delta$ reports a new sample only when:

$$|x_t - x_{reported}| > \delta$$

where $x_{reported}$ is the last reported value. Percent deadband requires an `EURange` Property on the node, and the effective absolute threshold is:

$$\delta = \frac{p}{100}\,(EU_{high} - EU_{low})$$

**Example:** a temperature with `EURange` 0–200 °C and a 1% deadband yields $\delta = 2$ °C. Without a deadband, noise can produce a notification at every sample.

Deadbands apply to numeric Variables. Percent deadband on a node with no EURange returns `BadFilterNotAllowed`, and deadbands are not meaningful for strings or enumerations.

#### Queueing and Overflow

With sampling interval $T_s$ and publishing interval $T_p$, up to $T_p / T_s$ samples can accumulate per cycle for each fast-changing item. The queue should be at least that large if every change must reach the client:

$$Q \ge \left\lceil \frac{T_p}{T_s} \right\rceil$$

**Example:** sampling at 100 ms with a publishing interval of 1000 ms needs $Q \ge 10$ to avoid loss when every sample passes the filter. If a link outage delays publishing, the queue must also cover the outage, and the server can only retain what its limits allow. When a queue overflows, the server sets the **overflow bit** in the StatusCode info bits of the affected notification, and the client should treat the series as having gaps.

For alarm and event items, queue size should reflect the maximum event burst, because discarding events loses state transitions.

#### Publish Flow, Acknowledgement and Republish

1. The client creates a subscription and monitored items.
2. The client sends several `Publish` requests (commonly 2–5 per session, shared across the session's subscriptions) so the server always has one to answer.
3. At each cycle with data, the server sends a `NotificationMessage` with a **sequence number** (starting at 1, incrementing per message).
4. The client acknowledges received sequence numbers in the `SubscriptionAcknowledgements` of its next `Publish` request.
5. If the client detects a gap in sequence numbers, it calls `Republish` for the missing numbers. The server retains unacknowledged messages for a limited time and a limited count, so `Republish` can fail.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CreateSubscription (publishing interval, keep-alive, lifetime)
    S-->>C: SubscriptionId, revised parameters
    C->>S: CreateMonitoredItems (node, sampling, filter, queue)
    S-->>C: MonitoredItemIds, revised sampling and queue
    C->>S: Publish (no acknowledgements yet)
    C->>S: Publish
    Note over S: Samples items, applies filters, queues changes
    S-->>C: Publish response (seq 1, data changes)
    C->>S: Publish (ack seq 1)
    S-->>C: Publish response (keep-alive, next seq 2)
    Note over C,S: seq 3 lost in transit or not received
    S-->>C: Publish response (seq 4)
    C->>S: Republish (seq 3)
    S-->>C: NotificationMessage seq 3, or BadMessageNotAvailable
    C->>S: DeleteSubscriptions (on shutdown)
```

Because of this design, a client library normally manages the Publish pipeline automatically. Application code supplies callbacks for data changes and status changes.

#### Session Recovery

If the Secure Channel breaks but the Session survives (within its timeout), a client can create a new Secure Channel, call `ActivateSession` to rebind the session and continue publishing. If the Session is lost, subscriptions are lost unless the client uses `TransferSubscriptions` to move them to a new session (server support is optional, and requires the same user identity and a still-existing subscription). Otherwise the client must recreate subscriptions and monitored items. Robust clients implement all three paths: reconnect, transfer, recreate. After recreating, read current values once, because events during the outage are not replayed (data history is available through History services, if supported).

**Example** (Python, `asyncua` subscription with handler, absolute deadband and queue; filter API varies by version):

```python
import asyncio
from asyncua import Client, ua

class Handler:
    def datachange_notification(self, node, val, data):
        mi = data.monitored_item
        print(node, val,
              mi.Value.StatusCode.name,
              mi.Value.SourceTimestamp)

    def event_notification(self, event):
        print("Event:", event)

    def status_change_notification(self, status):
        print("Subscription status change:", status)

async def main():
    async with Client("opc.tcp://plc-gw.plant.example:4840") as client:
        idx = await client.get_namespace_index("http://acme.example/Filler/")
        temp = client.get_node(f"ns={idx};s=Filler01.Motor104.BearingTemp")

        # Publishing interval 1000 ms
        sub = await client.create_subscription(1000, Handler())

        # Subscribe with sampling 250 ms and queue size 5
        handles = await sub.subscribe_data_change(
            [temp],
            queuesize=5,
            sampling_interval=250,
        )
        print("Monitored item handles:", handles)

        await asyncio.sleep(60)
        await sub.delete()

asyncio.run(main())
```

Deadband filters are set through a `DataChangeFilter` on the monitored item request, and the way to set it differs among client libraries. Consult the library documentation.

#### Events Through Subscriptions

Event monitoring uses a MonitoredItem on an Object's `EventNotifier` attribute (value `1` for subscribe-to-events) with an `EventFilter`:

- **Select clauses** choose event fields (for example `EventId`, `EventType`, `SourceName`, `Time`, `Severity`, `Message`, plus custom fields) via `SimpleAttributeOperand`.
- **Where clause** filters events (for example `Severity >= 500` or `OfType` a given EventType).

Events travel in `EventNotificationList` entries in the same Publish responses. Alarm state transitions use Alarms and Conditions (Part 9), which add acknowledgment, confirmation, shelving and `ConditionRefresh` (a method that makes the server resend current condition states, needed after reconnect). Server support for specific alarm types varies by profile.

#### Triggering and Monitoring Modes

`SetTriggering` links a triggering item to linked items that are in `Sampling` mode, so that a change in the trigger releases the linked items' queued values to the client. This is useful for "report the context only when something interesting happens" without paying for continuous reporting. Use is uncommon, and server support varies.

#### Limits That Affect Subscriptions

Servers publish capabilities in `Server.ServerCapabilities`, including `MaxSubscriptionsPerSession` and `MaxMonitoredItemsPerSubscription`, as well as `MinSupportedSampleRate`, `MaxMonitoredItemsQueueSize` and related values (available from the `ServerCapabilities` object and `OperationLimits`) [Unverified: the set of exposed limits varies by server]. Exceeding limits returns `BadTooManySubscriptions` or `BadTooManyMonitoredItems`. Embedded servers may support only tens of monitored items.

### Method Call Service

#### Concept

A **Method** node describes behavior. Its signature is exposed as `InputArguments` and `OutputArguments` Properties, each an array of `Argument` structures (name, data type, value rank, array dimensions, description). The `Call` service invokes a method on a specific **object** (the context) and returns outputs plus per-argument results.

#### Request and Response

| Field | Meaning |
| --- | --- |
| `CallMethodRequest.ObjectId` | NodeId of the Object (or ObjectType) on which the method is invoked |
| `CallMethodRequest.MethodId` | NodeId of the Method |
| `CallMethodRequest.InputArguments[]` | Variant values in signature order |
| `CallMethodResult.StatusCode` | Overall result of this call |
| `CallMethodResult.InputArgumentResults[]` | Per-argument status (populated when the argument check fails) |
| `CallMethodResult.OutputArguments[]` | Returned values |

A Call request may contain several method calls, which the server may execute in any order. Do not rely on ordering within one request.

#### Semantics Worth Knowing

- **Method on the instance:** the `MethodId` may refer to the method declared on the type or the instance. Servers resolve it in the context of `ObjectId`. When unsure, browse the instance for its `HasComponent` method nodes and use those.
- **Argument validation:** the server checks count, type and rank against the signature before executing. Mismatches yield `BadArgumentsMissing`, `BadTooManyArguments`, `BadInvalidArgument` or `BadTypeMismatch` with details in `InputArgumentResults`.
- **Authorization:** the node's `Executable` and `UserExecutable` attributes and role permissions determine whether a caller may invoke it (`BadUserAccessDenied`, `BadNotExecutable`).
- **Duration:** `Call` is synchronous at the protocol level. The response arrives when the method returns. For long-running work, the method should start the operation and return quickly, with progress exposed through Variables, events or a Program/state machine. A client with a `TimeoutHint` shorter than the operation will see `BadTimeout`, and the work may still be running.
- **Idempotence and retries:** if a response is lost, the client does not know whether the method ran. Design methods to be idempotent or to report state so that a client can check before retrying. This matters especially for actions that move equipment.
- **State dependence:** methods should validate that the machine is in a state where the action is allowed and return a defined Bad status (for example `BadInvalidState`) otherwise.
- **Structured arguments:** use structured DataTypes for related parameters that must be set atomically (a recipe, a position set).

**Example** (Python, `asyncua`, calling a method with a status check):

```python
import asyncio
from asyncua import Client, ua

async def main():
    async with Client("opc.tcp://plc-gw.plant.example:4840") as client:
        idx = await client.get_namespace_index("http://acme.example/Filler/")
        filler = client.get_node(f"ns={idx};s=Filler01")

        try:
            # call_method(method_browse_name_or_nodeid, *input_args)
            result = await filler.call_method(f"{idx}:LoadRecipe", "R-1042")
            print("LoadRecipe output:", result)
        except ua.UaStatusCodeError as err:
            # e.g. BadInvalidArgument, BadUserAccessDenied, BadNotExecutable
            print("Method call failed:", err)

asyncio.run(main())
```

The calling convention, the type conversion of Python values to Variants, and error exposure differ by library. If the method has output arguments, the library returns them as a value or a list.

**Method design checklist:**

| Item | Practice |
| --- | --- |
| Naming | Verb-based BrowseName in the model's namespace (`Start`, `LoadRecipe`) |
| Arguments | Typed, named, documented, with engineering units in descriptions |
| Results | Return a result code argument or use the StatusCode, and document each code |
| Preconditions | Document required states and reject invalid calls explicitly |
| Security | Restrict by role, audit invocations, enforce server-side validation |
| Observability | Emit an event or update a state Variable when the action starts and completes |

### History Services

#### Concept

History services let a client retrieve (and optionally modify) stored values and events. Two cases exist:

- **Historical data:** a Variable with `Historizing = true` and `AccessLevel` including `HistoryRead` is stored by the server or by an attached historian.
- **Historical events:** an Object with an event notifier whose events are stored.

Servers may implement history natively, wrap an external historian, or not at all. Support is declared through profiles and facets (for example Historical Access facets), and through `Server.ServerCapabilities.HistoryServerCapabilities` (flags such as `AccessHistoryDataCapability`, `InsertDataCapability`, `ReplaceDataCapability`, `UpdateDataCapability`, `DeleteRawCapability`, and `AggregateFunctions`).

#### HistoryRead

`HistoryRead` carries a `HistoryReadDetails` structure that selects the kind of read, a `TimestampsToReturn`, a `ReleaseContinuationPoints` flag and `NodesToRead[]` (with optional `ContinuationPoint`).

| Details type | Purpose |
| --- | --- |
| `ReadRawModifiedDetails` | Raw values (or modified values) in a time range, optionally bounded in count |
| `ReadProcessedDetails` | Aggregated values (average, min, max, count, and others) over intervals |
| `ReadAtTimeDetails` | Values at specific timestamps, interpolated or stepped per server rules |
| `ReadEventDetails` | Stored events in a time range with an event filter |
| `ReadAnnotationDataDetails` | Annotations (where supported) |

**Raw read parameters** (`ReadRawModifiedDetails`):

| Parameter | Meaning |
| --- | --- |
| `IsReadModified` | `false` for current stored values, `true` to read previous versions of modified values |
| `StartTime`, `EndTime` | Time range. If `StartTime` is later than `EndTime`, data returns in reverse (newest first), a common way to fetch the latest *n* values |
| `NumValuesPerNode` | Maximum values to return per node (`0` for no client limit) |
| `ReturnBounds` | If true, include bounding values just outside the range, with bad status where no bound exists |

A range with start and end can be closed on the start and open on the end (the interval convention is defined in Part 11), so adjacent windows do not duplicate the boundary sample.

#### Continuation Points

When a result exceeds what the server will return in one response (due to `NumValuesPerNode` or server limits), the per-node result has a `ContinuationPoint` and `StatusCode` `GoodMoreData`. The client calls `HistoryRead` again with that continuation point to fetch the next page. Continuation points are held in server memory and expire. A client that abandons a read should release them (`ReleaseContinuationPoints = true`) to free server resources.

```mermaid
flowchart TD
    A["HistoryRead (raw, start, end, NumValuesPerNode)"] --> B{"Result StatusCode"}
    B -- "Good" --> C["Append values, done"]
    B -- "GoodMoreData + ContinuationPoint" --> D["Append values"]
    D --> E["HistoryRead with ContinuationPoint"]
    E --> B
    B -- "GoodNoData" --> F["No values in range, done"]
    B -- "Bad..." --> G["Handle error, release continuation point if held"]
```

#### Processed History and Aggregates

`ReadProcessedDetails` asks the server to compute aggregates over **processing intervals** (`ProcessingInterval` in ms) between start and end, using aggregate functions identified by NodeId (Part 13). Typical aggregates:

| Aggregate | Meaning |
| --- | --- |
| `Average`, `TimeAverage`, `TimeAverage2` | Arithmetic or time-weighted mean |
| `Minimum`, `Maximum`, `MinimumActualTime`, `MaximumActualTime` | Extremes, optionally with the time they occurred |
| `Count`, `Total`, `Start`, `End`, `Delta` | Counts, sums, boundary values and differences |
| `Interpolative` | Value at the interval start by interpolation |
| `DurationGood`, `PercentGood`, `WorstQuality` | Data-quality oriented |

A time-weighted average over an interval $[t_0, t_1]$ for a stepped (zero-order-hold) signal $x(t)$ is:

$$\bar{x} = \frac{1}{t_1 - t_0} \int_{t_0}^{t_1} x(t)\,dt = \frac{1}{t_1-t_0}\sum_i x_i \,\Delta t_i$$

where $x_i$ is the value held for duration $\Delta t_i$. Whether the server uses stepped or sloped interpolation for a Variable is controlled by the `Stepped` property in `HistoricalDataConfigurationType` (where present) and by the aggregate's definition.

**Example:** a valve position held at 20% for 40 min and 80% for 20 min within an hour gives a time-weighted mean of $(20 \times 40 + 80 \times 20)/60 = 40\%$, whereas the simple average of the two samples is 50%. Choosing the wrong aggregate misrepresents the process.

The quality of aggregates is conveyed through the StatusCode (info bits such as `Partial`, `Calculated`, `Interpolated`, `Extra Data`, `MultipleValues`), which indicates whether the result is based on complete data. Check them before using aggregates in reports.

#### Historical Configuration

`HistoricalDataConfigurationType` (a component `HA Configuration` of the historized Variable) can expose `Stepped`, `Definition`, `MaxTimeInterval`, `MinTimeInterval`, `ExceptionDeviation`, `ExceptionDeviationFormat`, `StartOfArchive` and `StartOfOnlineArchive`. These tell a client how the history is stored (for example, exception-based archiving with a deviation threshold), which changes how it should interpret gaps.

Because many historians store on exception, the *absence* of a value in an interval can mean "no change" or "no data". Interpret with the `Stepped` setting and the quality bits, not assumptions.

#### HistoryUpdate

`HistoryUpdate` modifies history through `HistoryUpdateDetails`:

| Details type | Operation |
| --- | --- |
| `UpdateDataDetails` | Insert, replace, insert-or-replace (`PerformInsertReplace`) of values |
| `UpdateStructureDataDetails` | Update structured values |
| `UpdateEventDetails` | Insert, replace or update events |
| `DeleteRawModifiedDetails` | Delete raw values in a range, or modified values |
| `DeleteAtTimeDetails` | Delete values at given timestamps |
| `DeleteEventDetails` | Delete events by EventId |

Governance considerations: history is evidence. Allow `HistoryUpdate` only for narrow roles (for example, a data-quality or import service account), require audit events (the standard `AuditHistory*UpdateEventType` types record who changed what), and prefer **modified** history (`IsReadModified`) so original values remain retrievable. Servers that expose destructive operations without audit are a compliance risk in regulated industries.

**Example** (Python, `asyncua`, reading the last 100 raw values and a processed hourly average; API and aggregate support vary by library and server):

```python
import asyncio
from datetime import datetime, timedelta, timezone
from asyncua import Client, ua

async def main():
    async with Client("opc.tcp://historian.plant.example:4840") as client:
        idx = await client.get_namespace_index("http://acme.example/Filler/")
        temp = client.get_node(f"ns={idx};s=Filler01.Motor104.BearingTemp")

        end = datetime.now(timezone.utc)
        start = end - timedelta(hours=6)

        # Raw read, up to 100 values per call (library handles paging varies)
        raw = await temp.read_raw_history(start, end, numvalues=100)
        for dv in raw[:5]:
            print(dv.SourceTimestamp, dv.Value.Value, dv.StatusCode.name)

        # Raw read in reverse to get the newest values first
        latest = await temp.read_raw_history(end, start, numvalues=10)
        print("Latest sample:", latest[0].SourceTimestamp if latest else None)

        # Processed (aggregate) reads are done with ReadProcessedDetails.
        # In asyncua this is done by building the request manually using the
        # history-read parameter structures. Check the library documentation.

asyncio.run(main())
```

#### Practical History Notes

- **Time zones and clocks:** timestamps are UTC. History quality depends on source clocks, so synchronize with NTP or PTP.
- **Paging:** always handle continuation points, even for "small" queries, since server limits vary.
- **Cost:** wide raw reads load the historian. Use processed reads for dashboards and long ranges.
- **Gaps after outages:** a client that reconnects can backfill a missed interval with `HistoryRead`, but only if the server stored values for it. Combine subscriptions (live) with history (backfill) for loss-tolerant pipelines, deduplicating on `SourceTimestamp` and node.
- **Server-side versus edge history:** many PLC-embedded servers have no history. Use an edge historian or gateway that historizes UA data and exposes History services.

### Operation Limits and Batching

Servers expose `Server.ServerCapabilities.OperationLimits` with caps such as:

| Limit | Applies to |
| --- | --- |
| `MaxNodesPerRead` | Nodes in one `Read` |
| `MaxNodesPerWrite` | Nodes in one `Write` |
| `MaxNodesPerMethodCall` | Calls in one `Call` |
| `MaxNodesPerBrowse` | Nodes in one `Browse` |
| `MaxNodesPerHistoryReadData` / `...Events` | History reads |
| `MaxNodesPerHistoryUpdateData` / `...Events` | History updates |
| `MaxMonitoredItemsPerCall` | Items per `CreateMonitoredItems` and related calls |
| `MaxNodesPerTranslateBrowsePathsToNodeIds`, `MaxNodesPerRegisterNodes`, `MaxNodesPerNodeManagement` | Other services |

A value of `0` means no limit is declared by the server, which does not mean unlimited capacity. Clients should read these values once after connecting and split large jobs into chunks. Also consider the Secure Channel's maximum message size and chunk count, negotiated during connection (`MaxMessageSize`, `MaxChunkCount`), since large responses are split into chunks and a response exceeding the limit is rejected.

**Example** (chunking a large read to respect limits):

```python
def chunked(seq, size):
    for i in range(0, len(seq), size):
        yield seq[i:i + size]

async def read_many(client, nodes, max_per_read=1000):
    results = []
    for batch in chunked(nodes, max_per_read or 1000):
        results.extend(await client.read_values(batch))
    return results
```

### Choosing the Right Service

| Need | Best service | Why | Caution |
| --- | --- | --- | --- |
| One-time value, configuration, diagnostics | `Read` | Simple and on-demand | Polling at high rates is inefficient |
| Continuous process values | Subscription with data-change MonitoredItems | Change-based delivery, deadband, queueing | Parameter tuning and session recovery logic needed |
| Alarms and operational events | Subscription with event items and Alarms and Conditions | State-aware, filtered | `ConditionRefresh` after reconnect |
| Setpoint or parameter change | `Write` | Direct and simple | No atomicity, no completion semantics |
| Action with parameters and result | `Call` | Typed arguments, validation, per-call result | Long operations need a state/progress model |
| Atomic multi-parameter change | `Call` with structured argument | Single validated operation | Requires model support |
| Trend retrieval, backfill, reports | `HistoryRead` (raw or processed) | Server-side storage and aggregation | Optional feature, depends on historian |
| Correcting stored data | `HistoryUpdate` | Controlled modification with audit | Strict authorization needed |
| One-to-many or cloud distribution | PubSub (Part 14) instead | Decoupled, scalable | Different model, not the Client/Server services above |

Polling versus subscription load for $N$ items at interval $T$ was introduced as $R_{poll} = N/T$ reads per second. A subscription transmits only changes, so with a fraction $p$ of items changing per interval the wire load is about $p \cdot N / T_s$ values per second, while the server's internal sampling cost stays near $N / T_s$.

**Example:** 5,000 items sampled every 500 ms ($T_s = 0.5$ s) with 10% changing per sample: internal sampling is 10,000 evaluations per second, and notifications on the wire are about 1,000 values per second, versus 10,000 values per second if the client polled every 500 ms.

### Security and Governance of Services

| Concern | Practice |
| --- | --- |
| Authentication and channel | Use a Security Policy and mode `SignAndEncrypt` for any session that can write or call, with application certificates validated against trust lists. |
| Authorization | Apply role-based permissions per node and per service. Grant read-only roles by default, and require explicit rights for `Write`, `Call` and `HistoryUpdate`. |
| Least exposure | Do not expose writable nodes or methods that clients do not need. Browse access itself reveals structure. |
| Input validation | Validate every written value and every method argument server-side against safe ranges and state. |
| Rate and resource limits | Cap sessions, subscriptions, monitored items, publish requests and continuation points per client to prevent resource exhaustion. |
| Auditing | Enable standard audit events (`AuditWriteUpdateEventType`, `AuditUpdateMethodEventType`, `AuditHistoryUpdateEventType` subtypes, session and certificate audits) and forward them to monitoring. |
| Time and replay | Keep clocks synchronized. The Secure Channel provides replay protection through sequence numbers and request timestamps, which fail on large clock skew. |
| Safety | Do not place safety functions behind UA writes or method calls. Use certified safety mechanisms (OPC UA Safety, where applied, follows its own certification). |
| Segmentation | Treat each cross-zone UA connection as an IEC 62443 conduit with defined endpoints, security policy and an owner. |

### Performance and Reliability Considerations

- **Latency:** a Read or Call costs at least one network round trip plus server processing. Pipelining several requests (the protocol allows multiple outstanding requests) reduces effective latency, within the server's limits.
- **Sampling versus publishing:** sample as fast as the signal needs, and publish as slowly as the consumer tolerates. Fast sampling with a deadband and a modest publishing interval is usually cheaper than a fast publishing interval.
- **Server load:** each monitored item adds sampling work. For servers that read from devices, sampling interval translates into device traffic, so coordinate with the device's capability and the fieldbus load.
- **Encrypted channels:** `SignAndEncrypt` adds CPU cost, noticeable on small embedded targets [Inference: impact depends on hardware crypto support and the chosen policy].
- **Timeouts and keep-alive:** set `TimeoutHint`, session timeout and keep-alive counts so link loss is detected within the process's tolerance, but not so tightly that brief network hiccups cause session churn.
- **Reconnect storms:** after a shared outage, many clients reconnecting and recreating subscriptions can overload a server. Use exponential backoff with jitter.
- **Hard real-time:** Client/Server services are not deterministic. Time-critical cyclic exchange belongs to PubSub over TSN or to a fieldbus, not to Read, Write or Subscribe.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| `BadNodeIdUnknown` on a known node | Wrong NamespaceIndex (index changed), NodeId type mismatch, model not loaded | Re-resolve the index from `NamespaceArray`, browse for the node |
| `BadNotWritable` / `BadUserAccessDenied` | Read-only node, insufficient role, anonymous session | Read `AccessLevel`, `UserAccessLevel`, verify user token and roles |
| `BadTypeMismatch` on Write | Wrong Variant type (for example, Int32 instead of Double) | Read the `DataType` attribute and write the exact type |
| `BadTooManyOperations` | Batch larger than `OperationLimits` | Chunk requests |
| No data changes arriving | Subscription publishing disabled, monitoring mode `Sampling`, deadband too wide, no outstanding Publish requests | Check `PublishingEnabled`, `MonitoringMode`, filter, and publish queue |
| Notifications stop after network blip | Session or subscription expired | Check lifetime and keep-alive settings, implement reconnect and transfer/recreate |
| Missing values in a stream | Queue overflow, sampling slower than the signal, link outage | Check overflow bit, queue size, and backfill with history |
| Duplicate or out-of-order notifications | Republish or reconnect replays | Deduplicate by node, `SourceTimestamp` and sequence number |
| Call returns `BadArgumentsMissing` / `BadInvalidArgument` | Signature mismatch | Read `InputArguments` and match types and order |
| Call times out but action happened | Long-running method with short `TimeoutHint` | Check state variables, make the method asynchronous in the model |
| `HistoryRead` returns `BadHistoryOperationUnsupported` or `BadNoData` | Node not historizing, server lacks the capability, range empty | Read `Historizing`, `HistoryServerCapabilities`, and adjust range |
| History aggregate looks wrong | Wrong aggregate, stepped versus sloped interpolation, partial data | Check aggregate NodeId, `Stepped`, and StatusCode info bits |
| Timestamps appear shifted | Unsynchronized clocks, time zone conversion in the client | Use UTC, check NTP or PTP, compare Source and Server timestamps |

### Design Methodology

1. **Classify access needs.** For each consumer, list whether it needs on-demand values, continuous values, events, actions, or stored data.
2. **Choose the service per need** using the selection table, and prefer subscriptions over polling for continuous data.
3. **Read the server's capabilities.** Check profiles and facets, `OperationLimits`, history capabilities, and subscription limits before designing client behavior.
4. **Tune subscription parameters** from process dynamics: sampling interval from the signal bandwidth, deadband from the instrument accuracy, queue size from burst behavior, publishing interval from the consumer's rate, and keep-alive from the link-loss detection requirement.
5. **Design for recovery.** Implement reconnect, subscription transfer or recreation, `ConditionRefresh`, and history backfill with deduplication.
6. **Secure by default.** Use encrypted sessions, least-privilege roles and audit.
7. **Model actions as Methods with state checks** and make write interfaces explicit and minimal.
8. **Test with failures.** Simulate link loss, certificate expiry, server restart, queue overflow and clock skew in a lab and verify the data pipeline's behavior.
9. **Monitor the integration.** Track session counts, subscription health, publish latency, notification gaps, rejected operations and certificate expiry.

### Common Pitfalls

1. Polling thousands of nodes with `Read` at a fast rate when a subscription would transmit only changes.
2. Ignoring per-operation status codes because the `ServiceResult` was Good.
3. Hard-coding NamespaceIndex values instead of resolving URIs at runtime.
4. Treating a successful `Write` as proof that the physical process changed.
5. Assuming several writes in one request are atomic.
6. Setting a queue size of 1 on items where every change matters, and then losing intermediate values.
7. Using a very short publishing interval with a long sampling interval and expecting fresher data (the data cannot be fresher than the sampling).
8. Setting keep-alive and lifetime counts that do not match the link-loss detection requirement, or violating the lifetime-at-least-three-times-keep-alive rule.
9. Failing to keep `Publish` requests outstanding, so notifications stall.
10. Not handling reconnect: after a restart the client holds dead subscription IDs and silently receives nothing.
11. Forgetting `ConditionRefresh` after reconnecting to an alarm subscription, so active alarms are not visible.
12. Calling long-running methods synchronously with short timeouts, then retrying a non-idempotent action.
13. Reading `Uncertain` or `Bad` values as if they were good.
14. Mixing up `SourceTimestamp` and `ServerTimestamp` in latency and ordering analysis.
15. Reading very large raw history ranges without limits or continuation point handling, or leaving continuation points unreleased.
16. Treating missing history samples as gaps without checking whether the historian stores on exception.
17. Granting `HistoryUpdate` or write permissions broadly, with no audit trail.
18. Using percent deadband on nodes with no `EURange`, or deadband on non-numeric types.
19. Exceeding `OperationLimits` and `MaxMessageSize` with oversized batches.
20. Using Client/Server services for hard real-time control exchange.

### Maturity Roadmap

| Stage | Capabilities | Typical outcome |
| --- | --- | --- |
| 0. Polling | Cyclic `Read` of fixed node lists | Works, but wasteful and fragile |
| 1. Subscriptions | Data-change subscriptions with sensible intervals and queues | Efficient live data |
| 2. Resilient clients | Reconnect, subscription transfer or recreation, republish, quality handling | Loss-tolerant data flow |
| 3. Events and methods | Alarms and Conditions, event filters, Method calls with state checks | Operational interaction, not only monitoring |
| 4. History integration | Backfill, processed history, deduplication, historian exposure through UA | Complete time-series pipeline |
| 5. Governed and observable | Role-based permissions, audit, capacity limits, monitoring of the UA layer itself | Secure, auditable, scalable service layer |

### Standards and References

- IEC 62541 / OPC UA: Part 4 (Services), Part 5 (Information Model, including server capabilities and operation limits), Part 6 (Mappings), Part 7 (Profiles), Part 8 (Data Access), Part 9 (Alarms and Conditions), Part 11 (Historical Access), Part 13 (Aggregates), Part 14 (PubSub)
- OPC UA Part 2 (Security model) and the OPC Foundation's security guidance
- OPC Foundation profiles and facets for Subscription, Method, Historical Access and Alarms and Conditions, and the Compliance Test Tool
- IEC 62443 (zones, conduits, and secure system requirements) for the surrounding architecture
- Documentation of the client and server stacks in use (for example open62541, Eclipse Milo, .NET Standard Stack, asyncua), since API behavior and optional feature support differ

**Conclusion**

The five service families map to five access patterns. Read and Write give on-demand attribute access, and require careful handling of batching, status codes, data types and authorization. Subscriptions turn the server into a change-notification source through MonitoredItems, filters, queues and the client-driven Publish mechanism, and their reliability depends on parameter tuning and on recovery logic that covers reconnect, transfer, republish and recreation. Method Call exposes typed behavior with validation and per-argument results, and works best when actions are modeled with explicit state and idempotent semantics. History services add raw, processed, at-time and event retrieval with continuation points, aggregates and, under strict governance, modification. Using the right service for each need, respecting operation limits, checking both service-level and operation-level results, and securing and auditing every write, call and history update are what make a UA integration efficient and trustworthy. Optional features, limits and library APIs vary by server and stack, so verify them against vendor documentation and conformance results.

**Related Topics**

- OPC UA Alarms and Conditions: acknowledgment, shelving and ConditionRefresh
- OPC UA PubSub (UADP, JSON, MQTT, AMQP) as the alternative to Client/Server subscriptions
- OPC UA information modeling: Methods, state machines and Programs
- OPC UA Historical Access: aggregates, historian integration and annotations
- Session, Secure Channel and reconnect handling in OPC UA client stacks
- OPC UA security policies, certificates and role-based permissions
- OPC UA aggregating servers and gateways for edge-to-cloud pipelines
- Operation limits, capacity planning and performance testing for OPC UA servers
- OPC UA conformance profiles, facets and Compliance Test Tool
- Edge historians and time-series pipelines fed by OPC UA
- Audit event handling and OPC UA monitoring in OT security operations