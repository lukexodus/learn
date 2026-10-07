## OPC UA Subscriptions and Monitored Items


### Overview

An OPC UA (IEC 62541) **Subscription** lets a client receive value changes and events from a server without polling. The client declares what to watch (**MonitoredItems**) and how often to be told (the **publishing interval**). The server samples, filters and queues changes on its own, then pushes them in sequenced, acknowledgeable **NotificationMessages** returned as responses to client-supplied **Publish** requests.

These services are defined in **Part 4 (Services)** of the specification as two service sets:

| Service Set | Services |
| --- | --- |
| Subscription | `CreateSubscription`, `ModifySubscription`, `SetPublishingMode`, `Publish`, `Republish`, `TransferSubscriptions`, `DeleteSubscriptions` |
| MonitoredItem | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetMonitoringMode`, `SetTriggering`, `DeleteMonitoredItems` |

**Refresher, Session and SecureChannel:** Service calls travel inside an authenticated *Session* (created with `CreateSession` and `ActivateSession`) that runs over a *SecureChannel* (negotiated by `OpenSecureChannel`, with a security mode and policy). Subscriptions belong to a session and are normally deleted when it closes, unless they are moved with `TransferSubscriptions`.

**Refresher, DataValue and StatusCode:** A `DataValue` bundles a `Variant` value, a 32-bit `StatusCode` (severity Good, Uncertain or Bad, plus info bits such as `Overflow`), a `sourceTimestamp` and a `serverTimestamp`. Notifications carry `DataValue`s for data changes.

**Refresher, Address Space attributes:** Nodes expose attributes such as `Value` (attribute id 13) on Variables and `EventNotifier` (attribute id 12) on Objects. Monitored items target one of these attributes.

**Terminology note:** The Subscription mechanism here is a *session-based client/server* model with a Publish request/response loop. It is distinct from OPC UA **PubSub** (Part 14), which uses UDP multicast or brokers (MQTT, AMQP) with no sessions.

(svg_diagram) of the monitored item and subscription pipeline:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 340" width="880" height="340" role="img" aria-labelledby="pipe_title">
<title id="pipe_title">Monitored Item to Publish Pipeline (svg_diagram)</title>
<text x="440" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Monitored Item to Publish Pipeline (svg_diagram)</text>
<rect x="10" y="44" width="860" height="126" rx="8" fill="#f1f8e9" stroke="#689f38" />
<text x="24" y="62" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Server side</text>
<rect x="20" y="76" width="130" height="80" rx="6" fill="#ffffff" stroke="#555555" />
<text x="85" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Node attribute</text>
<text x="85" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Variable Value</text>
<text x="85" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Object EventNotifier</text>
<rect x="185" y="76" width="130" height="80" rx="6" fill="#ffffff" stroke="#555555" />
<text x="250" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Sampling</text>
<text x="250" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">interval Ts</text>
<text x="250" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">(0, -1 or ms)</text>
<rect x="350" y="76" width="130" height="80" rx="6" fill="#ffffff" stroke="#555555" />
<text x="415" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Filter</text>
<text x="415" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">DataChange / Aggregate</text>
<text x="415" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">/ Event</text>
<rect x="515" y="76" width="130" height="80" rx="6" fill="#ffffff" stroke="#555555" />
<text x="580" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Queue</text>
<text x="580" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">queueSize</text>
<text x="580" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">discardOldest</text>
<rect x="680" y="76" width="180" height="80" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="770" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Subscription</text>
<text x="770" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">publish timer Tp</text>
<text x="770" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">builds NotificationMessage</text>
<line x1="150" y1="116" x2="183" y2="116" stroke="#333333" stroke-width="2" marker-end="url(#pipeArr)" />
<line x1="315" y1="116" x2="348" y2="116" stroke="#333333" stroke-width="2" marker-end="url(#pipeArr)" />
<line x1="480" y1="116" x2="513" y2="116" stroke="#333333" stroke-width="2" marker-end="url(#pipeArr)" />
<line x1="645" y1="116" x2="678" y2="116" stroke="#333333" stroke-width="2" marker-end="url(#pipeArr)" />
<rect x="440" y="250" width="420" height="64" rx="8" fill="#e8f0fe" stroke="#3367d6" />
<text x="650" y="276" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Client</text>
<text x="650" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Outstanding Publish requests and acknowledgements</text>
<line x1="740" y1="250" x2="740" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#pipeArr)" />
<line x1="800" y1="172" x2="800" y2="248" stroke="#333333" stroke-width="2" marker-end="url(#pipeArr)" />
<text x="732" y="215" text-anchor="end" font-family="sans-serif" font-size="11" fill="#1a1a1a">Publish (acks)</text>
<text x="808" y="215" text-anchor="start" font-family="sans-serif" font-size="11" fill="#1a1a1a">PublishResponse</text>
</svg>

---

### Core Concepts

| Concept | Created By | Scope | Responsibility |
| --- | --- | --- | --- |
| **Subscription** | `CreateSubscription` | Session | Publish timer, keep-alive and lifetime counters, sequence numbers, retransmission queue, priority |
| **MonitoredItem** | `CreateMonitoredItems` | Subscription | Sample one attribute, apply a filter, queue results, report according to its monitoring mode |
| **Publish request** | `Publish` | Session (not bound to one subscription) | Return slot the server fills with a NotificationMessage, plus acknowledgements of earlier messages |
| **NotificationMessage** | Server | Subscription | Sequence-numbered bundle of notifications |

**Key design property:** Sampling and publishing are decoupled. A monitored item samples at its own sampling interval $T_s$, while the subscription reports at its publishing interval $T_p$. Samples that accumulate between publish cycles wait in the item's queue.

---

### Subscription Parameters

`CreateSubscription` request fields:

| Field | Type | Meaning |
| --- | --- | --- |
| `requestedPublishingInterval` | Duration (ms) | Desired time between NotificationMessages |
| `requestedLifetimeCount` | UInt32 | Publishing intervals that may pass without a Publish request being available before the server deletes the subscription |
| `requestedMaxKeepAliveCount` | UInt32 | Publishing intervals with no notifications before the server sends a keep-alive |
| `maxNotificationsPerPublish` | UInt32 | Cap on notifications per message (`0` means no limit) |
| `publishingEnabled` | Boolean | Whether reporting starts enabled |
| `priority` | Byte | Relative priority (higher is served first when several subscriptions are ready and Publish requests are scarce; `0` means unspecified) |

The response returns `subscriptionId` and the **revised** publishing interval, lifetime count and keep-alive count. The server may change any requested value (for example clamp to its minimum publishing interval), so clients must use the revised values in all timeout logic.

#### Timing Relationships

$$T_{keepalive} = T_p \times N_{ka}$$



$$T_{lifetime} = T_p \times N_{life}, \qquad N_{life} \ge 3 \times N_{ka}$$

Here $T_p$ is the publishing interval, $N_{ka}$ the keep-alive count and $N_{life}$ the lifetime count. The lifetime count must be at least three times the keep-alive count so that a few delayed keep-alives do not kill the subscription. Servers revise non-conforming requests.

**Example:** $T_p = 500$ ms, $N_{ka} = 10$, $N_{life} = 60$ gives a keep-alive at least every 5 s when nothing changes, and deletion after 30 s with no usable Publish request.

#### Client-Side Liveness Detection

A client can infer a broken connection when no PublishResponse (data or keep-alive) arrives for longer than the keep-alive period plus margin:

$$T_{detect} \approx k \cdot T_p \cdot N_{ka} + T_{RTT}, \qquad k \approx 1.5\text{ to }2$$

where $T_{RTT}$ is the network round-trip time. [Inference] The factor $k$ is a common engineering margin rather than a value mandated by the specification.

A sensible lifetime should exceed the longest outage the application wants to survive without recreating subscriptions:

$$T_p \times N_{life} > T_{outage}$$



---

### Subscription State Machine

Part 4 describes the subscription through the states CREATING, NORMAL, LATE, KEEPALIVE and CLOSED. The diagram below is a simplified view.

```mermaid
stateDiagram-v2
    [*] --> CREATING
    CREATING --> NORMAL: CreateSubscription succeeds
    NORMAL --> NORMAL: timer fires, notifications ready, Publish request available, send message
    NORMAL --> LATE: timer fires, notifications ready, no Publish request queued
    LATE --> NORMAL: Publish request arrives, send message immediately
    NORMAL --> KEEPALIVE: interval passes with nothing to report
    KEEPALIVE --> NORMAL: notifications become ready and are sent
    KEEPALIVE --> KEEPALIVE: keep-alive sent, counter reset
    KEEPALIVE --> LATE: keep-alive due, no Publish request queued
    LATE --> KEEPALIVE: Publish request arrives, keep-alive sent
    NORMAL --> CLOSED: lifetime expires, DeleteSubscriptions, session closed
    KEEPALIVE --> CLOSED: lifetime expires, DeleteSubscriptions, session closed
    LATE --> CLOSED: lifetime expires, DeleteSubscriptions, session closed
    CLOSED --> [*]
```

**LATE** is the key operational state. Notifications or a keep-alive are due, but the session has no queued Publish request, so the server waits. Once a Publish request arrives, the server answers it immediately. While LATE, the lifetime counter keeps counting down, which is how a client that stops publishing eventually loses its subscription.

---

### The Publish Mechanism

#### Request/Response Pattern

The client keeps several `Publish` requests **outstanding** at the server. Each is a "return slot". When any subscription in the session has something to report, the server consumes one slot and replies. Publish requests are session-level: any queued request may be used by any subscription of that session.

`PublishRequest` carries `subscriptionAcknowledgements[]` (each a `subscriptionId` and `sequenceNumber`) confirming earlier NotificationMessages so the server can drop them from its retransmission queue.

`PublishResponse` fields:

| Field | Meaning |
| --- | --- |
| `subscriptionId` | Subscription that produced the message |
| `availableSequenceNumbers[]` | Sequence numbers still held for retransmission |
| `moreNotifications` | `true` when more notifications are pending (for example truncated by `maxNotificationsPerPublish`) |
| `notificationMessage` | `sequenceNumber`, `publishTime`, `notificationData[]` |
| `results[]` | StatusCode for each acknowledgement in the request |

#### NotificationMessage Content

`notificationData[]` holds `ExtensionObject`s of these types:

| Type | Content |
| --- | --- |
| `DataChangeNotification` | `monitoredItems[]` of `MonitoredItemNotification` (`clientHandle`, `value` as `DataValue`) |
| `EventNotificationList` | `events[]` of `EventFieldList` (`clientHandle`, `eventFields[]`) |
| `StatusChangeNotification` | Subscription-level status (for example `BadTimeout` on lifetime expiry, `GoodSubscriptionTransferred` when moved to another session) |

#### Sequence Numbers, Keep-Alive and Republish

- Sequence numbers start at 1, increment per NotificationMessage and wrap from `UInt32.Max` back to 1 (0 is skipped).
- A **keep-alive** is a PublishResponse with an empty `notificationData`. It carries the sequence number of the *next* message and does **not** consume a sequence number.
- A gap in received sequence numbers indicates a lost message. The client calls `Republish(subscriptionId, retransmitSequenceNumber)`. If the server no longer holds it, the result is `BadMessageNotAvailable`.
- Acknowledging an unknown number yields `BadSequenceNumberUnknown` in `results[]`. This is harmless and the stale acknowledgement can simply be dropped.
- A PublishRequest that cannot be answered before its `timeoutHint` elapses returns a `ServiceFault` with `BadTimeout`. This is normal, and the client should issue a replacement request.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CreateSubscription(Tp=1000, lifetime=30, keepAlive=10)
    S-->>C: subscriptionId=7 and revised values
    C->>S: CreateMonitoredItems(sub 7, items with clientHandles)
    S-->>C: monitoredItemIds and revised Ts, queueSize
    C->>S: Publish (no acks)
    C->>S: Publish (no acks)
    Note over S: Samples, filters, queues
    S-->>C: PublishResponse seq=1 (DataChangeNotification, initial values)
    C->>S: Publish (ack sub 7 seq 1)
    S-->>C: PublishResponse seq=2 (DataChangeNotification)
    Note over S: seq 3 lost in transit
    S-->>C: PublishResponse seq=4 (DataChangeNotification)
    Note over C: Gap detected, seq 3 missing
    C->>S: Republish(sub 7, seq 3)
    S-->>C: NotificationMessage seq=3 from retransmission queue
    Note over S: No changes for keepAlive intervals
    S-->>C: PublishResponse (keep-alive, next seq 5)
    C->>S: DeleteSubscriptions(7)
    S-->>C: results
```

#### Priority and Fairness

If several subscriptions are ready and Publish requests are limited, the server serves higher `priority` subscriptions first and typically rotates among subscriptions of equal priority (exact scheduling is implementation specific).

#### Publishing Disabled

`SetPublishingMode(false)` (or `publishingEnabled = false`) stops notification delivery, but monitored items continue sampling and queueing (queues may overflow) and keep-alives continue to be sent so the subscription does not expire. Re-enabling delivers what remains in the queues.

---

### MonitoredItems

#### What Can Be Monitored

A monitored item watches one attribute of one node, specified by a `ReadValueId`:

| Field | Meaning |
| --- | --- |
| `nodeId` | Node to watch |
| `attributeId` | Usually `Value` (13) for data, or `EventNotifier` (12) for events. Other attributes such as `AccessLevel` or `DisplayName` can also be monitored. |
| `indexRange` | Optional slice of an array or matrix (for example `"0:9"`); only the slice is sampled and compared |
| `dataEncoding` | Optional encoding name for structured values |

#### Monitoring Modes

| Mode | Value | Sampling | Reporting |
| --- | --- | --- | --- |
| `Disabled` | 0 | No | No (queue is cleared) |
| `Sampling` | 1 | Yes, into the queue | Only when released by a triggering item (see **Triggering**) |
| `Reporting` | 2 | Yes | Yes, in each publish cycle |

#### MonitoringParameters

| Field | Meaning |
| --- | --- |
| `clientHandle` | Client-chosen UInt32 echoed in every notification. Use it as an index into a client-side table to avoid lookups by NodeId. |
| `samplingInterval` | Sampling period in ms. `0` requests the fastest practical rate (or change-driven reporting when the node supports it); `-1` means "use the subscription's publishing interval". |
| `filter` | `DataChangeFilter`, `AggregateFilter` or `EventFilter` (as `ExtensionObject`); null for the default |
| `queueSize` | Entries buffered between publish cycles |
| `discardOldest` | Overflow policy (see **Queue Behavior**) |

The response for each item contains `statusCode`, `monitoredItemId`, `revisedSamplingInterval`, `revisedQueueSize` and `filterResult`. The server may revise the sampling interval (bounded by the node's `MinimumSamplingInterval` attribute and the server's minimum supported rate) and the queue size (bounded by server capacity). Clients should always use the revised values.

**Sampling depends on the source:** For nodes backed by fieldbus devices, the real data resolution is bounded by how often the server's back end refreshes the value from the device. A requested $T_s$ smaller than the back-end update rate yields repeated identical samples (which the default filter suppresses) rather than new data. [Inference] Behavior varies by server architecture.

#### Sampling and Reporting Logic

1. At creation, the server takes an **initial sample** and queues it. The client therefore always receives the current value first (for event items there is no initial value).
2. At each $T_s$ the server samples the attribute and compares the sample to the last value *queued* for this item using the filter.
3. If the filter reports a change, the sample is appended to the queue.
4. At each publishing interval of a `Reporting` item, the server moves queued entries into the next NotificationMessage.

#### Queue Behavior

The approximate number of entries per publish cycle for a continuously changing value is:

$$N_{queue} \approx \left\lceil \frac{T_p}{T_s} \right\rceil$$

[Inference] Setting `queueSize` to at least this value avoids overflow for constantly changing values. Real sizing depends on change rates, deadbands and burstiness.

| Setting | Behavior |
| --- | --- |
| `queueSize` 0 or 1 | Only the latest value is kept; intermediate values are lost by design and no `Overflow` flag is set |
| `queueSize` > 1, `discardOldest = true` | On overflow the oldest entry is discarded; the `Overflow` info bit is set on the StatusCode of the oldest remaining entry, which tells the client that earlier values were dropped |
| `queueSize` > 1, `discardOldest = false` | On overflow the newest value replaces the last queue entry (older history is preserved) and the `Overflow` bit marks it |

For **event** items, overflow is signaled by inserting an `EventQueueOverflowEventType` event into the queue (its position depends on `discardOldest`), because events have no StatusCode to flag. Event queues are usually sized for the burst peak, such as an alarm flood.

---

### Filters

#### DataChangeFilter

| Field | Values |
| --- | --- |
| `trigger` | `Status` (0), `StatusValue` (1, **default**), `StatusValueTimestamp` (2) |
| `deadbandType` | `None` (0), `Absolute` (1), `Percent` (2) |
| `deadbandValue` | Threshold (Double) |

`trigger` controls what counts as a change: status only, value or status, or value, status or source timestamp.

Deadband suppresses small fluctuations on numeric values. The comparison is against the last value that was queued for reporting, not the last sampled value.

For `Absolute`, a sample is reported when:

$$\left|V_{new}-V_{last}\right| > \Delta$$

For `Percent`, the node must have an `EURange` property (Part 8 Analog Items) defining $EU_{low}$ and $EU_{high}$, and the threshold $p$ is a percentage of that span:

$$\left|V_{new}-V_{last}\right| > \frac{p}{100}\,\left(EU_{high}-EU_{low}\right)$$

**Example:** A temperature with `EURange` of 0 to 200 and a 1 percent deadband reports only changes larger than $\frac{1}{100}\times(200-0)=2$ degrees. Deadband on non-numeric types, or percent deadband without `EURange`, is rejected with a Bad status (`BadFilterNotAllowed` or `BadDeadbandFilterInvalid`, depending on the server).

Regardless of deadband, a **status change** (for example Good to Bad) is always reported under the default trigger.

#### AggregateFilter

An `AggregateFilter` (`startTime`, `aggregateType`, `processingInterval`, `aggregateConfiguration`) makes the server report a computed aggregate (for example Average, Minimum, Maximum, Count) per processing interval instead of raw samples. It relies on the server's aggregate support from Part 13 and returns revised values in an `AggregateFilterResult`.

#### EventFilter

An `EventFilter` has two parts:

| Part | Purpose |
| --- | --- |
| `selectClauses[]` | `SimpleAttributeOperand` entries (`typeDefinitionId`, `browsePath`, `attributeId`, `indexRange`) naming the fields to return, such as `EventId`, `EventType`, `SourceNode`, `SourceName`, `Time`, `Message`, `Severity` |
| `whereClause` | `ContentFilter` (operator tree with `Equals`, `GreaterThanOrEqual`, `InList`, `OfType`, `And`, `Or`, `Not`, and others) restricting which events are delivered |

Events arrive as an `EventFieldList` whose `eventFields[]` follow the order of the select clauses. The `EventFilterResult` in the creation response reports per-clause validity (`selectClauseResults`, `whereClauseResult`), so a mistyped browse path shows up as a per-clause Bad status rather than a failed call.

**Event propagation:** Events are monitored through the `EventNotifier` attribute of an Object. Events reach an object's monitored items when their source is that object or is reachable through `HasNotifier` and `HasEventSource` references. The standard `Server` object (`i=2253`) aggregates events from across the server, so monitoring it catches everything the server exposes.

**Condition refresh:** Alarms and Conditions (Part 9) are stateful. A new event subscription only sees future transitions. To get the current state of retained conditions, the client calls the `ConditionRefresh` method (taking the `subscriptionId`), and the server replays condition events between `RefreshStartEventType` and `RefreshEndEventType` marker events.

---

### Triggering

`SetTriggering` links a **triggering item** to **linked items**:

- `triggeringItemId`: monitored item that acts as the trigger.
- `linksToAdd[]` / `linksToRemove[]`: monitored item ids to link or unlink.

A linked item in `Sampling` mode samples and queues but does not report. When the triggering item reports a notification, the queued values of its linked items are released into the same publish cycle. Items in `Reporting` mode report normally regardless, and `Disabled` items are unaffected. This pattern captures context (for example recent motor current) only when an event (for example a fault bit) occurs, without constantly publishing the context values.

---

### Reliability, Reconnection and Redundancy

Subscriptions live on the **server** and persist across transport drops until their lifetime expires.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    Note over C,S: Connection lost, subscription 7 still alive on server
    C->>S: OpenSecureChannel (new channel)
    C->>S: ActivateSession (same session, new channel)
    alt Old session still exists
        C->>S: Publish (resume), Republish for gaps
        S-->>C: Missed messages from retransmission queue
    else Old session expired or client restarted
        C->>S: CreateSession, ActivateSession
        C->>S: TransferSubscriptions(ids=[7], sendInitialValues=true)
        S-->>C: results (statusCode, availableSequenceNumbers)
        Note over S: Old session receives StatusChangeNotification GoodSubscriptionTransferred
        C->>S: Publish (resume)
    else Subscription gone
        C->>S: CreateSubscription and CreateMonitoredItems again
    end
```

Key facts:

- **Same-session reconnect:** The client reactivates the session on a new SecureChannel and resumes Publish requests, using `Republish` for missed messages.
- **`TransferSubscriptions`:** Moves subscriptions (and their monitored items) to the current session. Servers generally require the same client identity (user and application) for the transfer. With `sendInitialValues = true`, the server re-sends current values so the client can resynchronize state.
- **Lifetime expiry:** The server sends a `StatusChangeNotification` with `BadTimeout` (if a Publish slot is available), deletes the subscription, and later Publish or Republish calls return `BadSubscriptionIdInvalid`. The client must rebuild.
- **Redundancy:** With *transparent* server redundancy, the failover is invisible and subscriptions are continued by the backup server. With *non-transparent* redundancy, the client monitors `ServerRedundancy` information, connects to the backup and recreates subscriptions there (or keeps parallel subscriptions in a hot configuration). Details depend on the server's redundancy support.

---

### Server Limits and Resource Management

| Resource | Notes |
| --- | --- |
| Max subscriptions per session and per server | Exceeding yields `BadTooManySubscriptions` |
| Max monitored items per subscription and per server | Exceeding yields `BadTooManyMonitoredItems` |
| Max monitored items per call | `OperationLimits.MaxMonitoredItemsPerCall`; larger batches yield `BadTooManyOperations` |
| Max queue size | Revised downward by the server |
| Min publishing interval, min sampling rate | `MinSupportedSampleRate` in `ServerCapabilities` and per-node `MinimumSamplingInterval` |
| Outstanding Publish requests | Excess yields `BadTooManyPublishRequests` |
| Retransmission queue depth | Bounds how far back `Republish` can reach |

Newer editions of Part 5 also define capability nodes under `ServerCapabilities` for maximum sessions, subscriptions, monitored items and queue sizes. Their availability depends on the server's specification version, so a client should read what exists and fall back to conservative defaults.

**Diagnostics:** Servers may expose `SubscriptionDiagnosticsArray` (under `Server.ServerDiagnostics`) with per-subscription counters such as publish request counts, late publish request counts, republish requests, monitored item counts, disabled item counts, and data change and event notification counts. Diagnostics availability and enablement (`EnabledFlag`) are server dependent.

---

### Implementation Examples

#### C Client with open62541

API names follow open62541 1.3/1.4 and can vary between versions.

```c
#include <open62541/client_config_default.h>
#include <open62541/client_highlevel.h>
#include <open62541/client_subscriptions.h>
#include <stdio.h>

static void dataChangeCb(UA_Client *client, UA_UInt32 subId, void *subCtx,
                         UA_UInt32 monId, void *monCtx, UA_DataValue *value) {
    if(UA_Variant_hasScalarType(&value->value, &UA_TYPES[UA_TYPES_DOUBLE])) {
        UA_Double v = *(UA_Double *)value->value.data;
        printf("monId=%u value=%.2f status=%s\n", monId, v,
               UA_StatusCode_name(value->status));
    }
}

static void statusChangeCb(UA_Client *client, UA_UInt32 subId, void *subCtx,
                           UA_StatusChangeNotification *notification) {
    printf("Subscription %u status change: %s\n", subId,
           UA_StatusCode_name(notification->status));
}

static void deleteSubCb(UA_Client *client, UA_UInt32 subId, void *subCtx) {
    printf("Subscription %u deleted\n", subId);
}

int main(void) {
    UA_Client *client = UA_Client_new();
    UA_ClientConfig_setDefault(UA_Client_getConfig(client));
    if(UA_Client_connect(client, "opc.tcp://localhost:4840") != UA_STATUSCODE_GOOD)
        return 1;

    /* Subscription: Tp=1000 ms, keep-alive every 10 intervals, lifetime 30 */
    UA_CreateSubscriptionRequest req = UA_CreateSubscriptionRequest_default();
    req.requestedPublishingInterval = 1000.0;
    req.requestedMaxKeepAliveCount  = 10;
    req.requestedLifetimeCount      = 30;
    UA_CreateSubscriptionResponse resp =
        UA_Client_Subscriptions_create(client, req, NULL, statusChangeCb, deleteSubCb);
    if(resp.responseHeader.serviceResult != UA_STATUSCODE_GOOD)
        return 1;

    /* MonitoredItem: Ts=500 ms, queue of 10, absolute deadband 0.5 */
    UA_MonitoredItemCreateRequest mon =
        UA_MonitoredItemCreateRequest_default(UA_NODEID_STRING(2, "Boiler.Temperature"));
    mon.requestedParameters.samplingInterval = 500.0;
    mon.requestedParameters.queueSize        = 10;
    mon.requestedParameters.discardOldest    = true;

    UA_DataChangeFilter filter;
    UA_DataChangeFilter_init(&filter);
    filter.trigger       = UA_DATACHANGETRIGGER_STATUSVALUE;
    filter.deadbandType  = UA_DEADBANDTYPE_ABSOLUTE;
    filter.deadbandValue = 0.5;
    mon.requestedParameters.filter.encoding = UA_EXTENSIONOBJECT_DECODED;
    mon.requestedParameters.filter.content.decoded.data = &filter;
    mon.requestedParameters.filter.content.decoded.type =
        &UA_TYPES[UA_TYPES_DATACHANGEFILTER];

    UA_MonitoredItemCreateResult res = UA_Client_MonitoredItems_createDataChange(
        client, resp.subscriptionId, UA_TIMESTAMPSTORETURN_BOTH, mon,
        NULL, dataChangeCb, NULL);
    printf("create: %s, revised Ts=%.0f, revised queue=%u\n",
           UA_StatusCode_name(res.statusCode),
           res.revisedSamplingInterval, res.revisedQueueSize);

    /* Drive the client: sends Publish requests and dispatches callbacks */
    for(int i = 0; i < 100; i++)
        UA_Client_run_iterate(client, 100);

    UA_Client_Subscriptions_deleteSingle(client, resp.subscriptionId);
    UA_Client_delete(client);
    return 0;
}
```

**Output** (illustrative):

```text
create: Good, revised Ts=500, revised queue=10
monId=1 value=72.41 status=Good
monId=1 value=73.02 status=Good
monId=1 value=73.60 status=Good
```

#### Python Client with asyncua

API names and signatures may vary between asyncua versions.

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://localhost:4840"


class Handler:
    def datachange_notification(self, node, val, data):
        dv = data.monitored_item.Value
        print(f"[DataChange] {node} = {val} status={dv.StatusCode.name}")

    def event_notification(self, event):
        print(f"[Event] severity={event.Severity} message={event.Message.Text}")

    def status_change_notification(self, status):
        print("[StatusChange]", status)


async def main():
    async with Client(URL) as client:
        temp = client.get_node("ns=2;s=Boiler.Temperature")

        # Publishing interval of 1000 ms; the server may revise it
        sub = await client.create_subscription(1000, Handler())

        data_handle = await sub.subscribe_data_change(temp)
        event_handle = await sub.subscribe_events(client.nodes.server)

        await asyncio.sleep(30)

        await sub.unsubscribe(data_handle)
        await sub.unsubscribe(event_handle)
        await sub.delete()


asyncio.run(main())
```

**Output** (illustrative):

```text
[DataChange] ns=2;s=Boiler.Temperature = 72.41 status=Good
[DataChange] ns=2;s=Boiler.Temperature = 73.02 status=Good
[Event] severity=500 message=Overtemperature alarm
```

#### Illustrative Wire-Level Structures

```json
{
  "CreateSubscriptionRequest": {
    "RequestedPublishingInterval": 1000.0,
    "RequestedLifetimeCount": 30,
    "RequestedMaxKeepAliveCount": 10,
    "MaxNotificationsPerPublish": 0,
    "PublishingEnabled": true,
    "Priority": 0
  },
  "CreateMonitoredItemsRequest": {
    "SubscriptionId": 7,
    "TimestampsToReturn": 2,
    "ItemsToCreate": [
      {
        "ItemToMonitor": { "NodeId": "ns=2;s=Boiler.Temperature", "AttributeId": 13 },
        "MonitoringMode": 2,
        "RequestedParameters": {
          "ClientHandle": 101,
          "SamplingInterval": 500.0,
          "QueueSize": 10,
          "DiscardOldest": true,
          "Filter": { "Type": "DataChangeFilter", "Trigger": 1, "DeadbandType": 1, "DeadbandValue": 0.5 }
        }
      }
    ]
  }
}
```

`MonitoringMode` 2 is `Reporting`, `DeadbandType` 1 is `Absolute`, and `TimestampsToReturn` 2 is `Both`. The JSON layout is illustrative; the normative encodings are defined in Part 6.

---

### Sizing and Tuning

**Worked example:** 200 items, $T_s = 250$ ms, $T_p = 1000$ ms.

$$N_{queue} \approx \left\lceil \frac{1000}{250} \right\rceil = 4$$

With `queueSize` of at least 4 per item, no value is lost even if every sample changes. Approximate notification payload rate, assuming a binary-encoded `Double` `DataValue` with both timestamps (about 30 bytes per `MonitoredItemNotification` including the `clientHandle`):

$$B \approx \sum_{i=1}^{N} f_i \cdot S_i + \frac{S_{hdr}}{T_p}$$

where $f_i$ is the reported-change rate of item $i$ in Hz, $S_i$ is the notification size in bytes and $S_{hdr}$ is the per-message overhead. In the worst case of 200 items changing on every sample, $f_i = 4$ Hz and $S_i \approx 30$ bytes, giving about 24 KB/s of payload. [Inference] These byte sizes are rough estimates and vary with encoding, status codes and timestamp settings. Deadbands and larger sampling intervals reduce this sharply.

**Publish requests outstanding:** Keep at least one request per subscription plus a small margin so that a subscription is never LATE because of network jitter. Too many outstanding requests can trigger `BadTooManyPublishRequests`. Stacks differ in their default, so read the server's behavior and tune empirically.

| Goal | Adjustment |
| --- | --- |
| Lower bandwidth | Larger $T_p$, deadband, `queueSize = 1` for "latest only" |
| Lower latency | Smaller $T_p$, enough outstanding Publish requests |
| No lost history | `queueSize` of at least $\lceil T_p / T_s \rceil$, `discardOldest = true`, monitor the `Overflow` bit |
| Survive short outages | $T_p \times N_{life}$ longer than the outage; use `Republish` and `TransferSubscriptions` |
| Reduce CPU on server | Fewer distinct subscriptions, sampling intervals matched to real data rates |

---

### Security Considerations

- Subscriptions inherit the **session's** identity and the SecureChannel's security policy and mode. Notifications travel in the same signed or encrypted channel, so avoid `None` in production.
- The server evaluates read permission (`AccessLevel`, `UserAccessLevel`, role permissions) when creating monitored items and when sampling. An item can be created for a node the user later loses access to, after which samples report a `BadUserAccessDenied` status (behavior varies by server).
- Event filters can disclose sensitive alarm text, so access to `EventNotifier` nodes should follow the same role-based permissions as data.
- Resource exhaustion: each subscription, monitored item and queue consumes server memory and CPU. Servers enforce limits and clients should not create items speculatively.
- `TransferSubscriptions` is restricted to sessions with the same client identity, which prevents a different user from hijacking a subscription.

---

### Best Practices

- **Use revised values**: always read the revised publishing interval, counts, sampling interval and queue size from the responses.
- **Batch item creation** within `MaxMonitoredItemsPerCall`, and group items with similar timing needs into the same subscription.
- **Separate subscriptions by purpose**: fast control data, slow process data and alarms/events deserve different $T_p$ and priorities.
- **Use `clientHandle` as an array index** for constant-time dispatch of notifications.
- **Keep Publish requests flowing** and acknowledge every received sequence number in the next Publish request.
- **Detect gaps** in sequence numbers and call `Republish` before acknowledging past them.
- **Set `samplingInterval = -1`** when the item should simply follow the publishing interval.
- **Apply deadbands** on noisy analog values instead of filtering in the client.
- **Watch the `Overflow` bit** and `EventQueueOverflowEventType` events to detect data loss.
- **Plan reconnection** with `TransferSubscriptions` and a fallback that recreates the subscription.
- **Re-read `NamespaceArray` after reconnecting** because namespace indexes may change after a server restart.
- **Call `ConditionRefresh`** after creating alarm subscriptions to obtain current condition states.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| `BadSubscriptionIdInvalid` | Subscription expired (lifetime), deleted, or belongs to another session | Recreate or transfer the subscription |
| `BadNoSubscription` | `Publish` sent while the session has no subscriptions | Create a subscription first, then publish |
| `BadTooManyPublishRequests` | More outstanding requests than the server allows | Reduce the outstanding count |
| `BadTooManySubscriptions` / `BadTooManyMonitoredItems` | Server resource limit reached | Consolidate, or delete unused items |
| `BadTooManyOperations` | Batch exceeds `MaxMonitoredItemsPerCall` | Split into smaller calls |
| `BadMonitoredItemFilterInvalid` / `BadMonitoredItemFilterUnsupported` | Filter type or parameters not valid or supported for the node | Check the node's data type and the server's capabilities |
| `BadFilterNotAllowed` / `BadDeadbandFilterInvalid` | Deadband on a non-numeric node or percent deadband without `EURange` | Use absolute deadband or add `EURange` |
| `BadEventFilterInvalid` / `BadContentFilterInvalid` | Malformed select or where clause | Inspect `EventFilterResult` per clause |
| `BadMessageNotAvailable` on `Republish` | Message already dropped from retransmission queue | Accept the loss and resynchronize with `TransferSubscriptions` (`sendInitialValues`) or a `Read` |
| `BadSequenceNumberUnknown` in acknowledgement results | Stale acknowledgement | Drop it |
| Values delayed or bursty | Subscription LATE because no Publish request was queued | Increase outstanding Publish requests |
| Missing intermediate values | Queue overflow (`Overflow` bit) or `queueSize = 1` | Increase `queueSize`, lower $T_s$ or use `discardOldest = false` |
| No notifications although values change | Item in `Disabled` or `Sampling` mode, publishing disabled, or deadband too large | Check monitoring mode, `publishingEnabled` and filter |
| Sampling slower than requested | Revised to `MinimumSamplingInterval` or back-end refresh rate | Read the revised interval and the node's `MinimumSamplingInterval` |
| Subscription vanishes after disconnect | Lifetime shorter than the outage | Raise $N_{life}$ or use `TransferSubscriptions` quickly |
| Alarm state missing after subscribing | Conditions only emit on transitions | Call `ConditionRefresh` |

---

**Key Points**

- A **Subscription** is a server-side container with a publishing interval, keep-alive and lifetime counters, sequence numbers and a retransmission queue; **MonitoredItems** inside it sample attributes or event notifiers and buffer results in queues.
- Sampling ($T_s$) and publishing ($T_p$) are independent. Queues bridge them, and `queueSize`, `discardOldest` and the `Overflow` info bit control and reveal data loss.
- Delivery is driven by client **Publish** requests. The server responds only when notifications or keep-alives are due, so keeping Publish requests outstanding is essential to avoid a LATE subscription.
- Reliability relies on sequence numbers, acknowledgements, `Republish`, keep-alives, the lifetime rule $N_{life} \ge 3 N_{ka}$, and `TransferSubscriptions` for session changes.
- Filters (`DataChangeFilter` with deadband, `AggregateFilter`, `EventFilter`), monitoring modes and `SetTriggering` let clients shape traffic precisely.
- Always use the server's revised parameters and respect its limits.

**Conclusion**

Subscriptions and monitored items are the core of efficient, event-driven OPC UA client applications. They move sampling, change detection, filtering and buffering to the server, and deliver results in an ordered, acknowledged and recoverable stream. A production-grade client combines sensible parameter tuning (intervals, queue sizes, deadbands), disciplined Publish request management, sequence-number gap handling and a tested reconnection strategy built on `Republish` and `TransferSubscriptions`.

**Related Topics**

- OPC UA Services (Browse, Read, Write, Call)
- OPC UA Sessions, SecureChannel and Security Policies
- OPC UA Alarms and Conditions (Part 9) and `ConditionRefresh`
- OPC UA Historical Access (HistoryRead, HistoryUpdate) and Aggregates (Part 13)
- OPC UA Analog Items and `EURange` (Part 8)
- OPC UA Server Redundancy and Client Failover
- OPC UA PubSub (Part 14) with UDP and MQTT
- OPC UA Server Diagnostics and `SubscriptionDiagnosticsArray`
- Client SDK Patterns for Subscriptions (open62541, asyncua, Eclipse Milo, .NET Standard Stack)
- Performance Benchmarking and Capacity Planning for OPC UA Servers