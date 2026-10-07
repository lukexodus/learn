## OPC UA Historical Access, Alarms, and Conditions


### Overview

OPC UA (IEC 62541) covers two related capabilities that go beyond live process values:

| Capability | Specification Part | Purpose |
| --- | --- | --- |
| **Historical Access (HA)** | Part 11 (Historical Access), Part 13 (Aggregates), Part 4 (HistoryRead/HistoryUpdate services) | Read, write, update and delete time-series data and historical events stored by a server or historian |
| **Alarms and Conditions (A&C)** | Part 9 (Alarms and Conditions), with event infrastructure in Part 3 and Part 5 | Model stateful, acknowledgeable process situations (alarms) as server-side objects that raise events |

The two meet in one place: alarm and condition events can themselves be historized and retrieved with `HistoryRead` for events, which supports audit, reporting and root-cause analysis.

**Refresher, Address Space:** An OPC UA server exposes its data as a graph of *Nodes* identified by `NodeId`s and linked by typed *References*. Variables hold values (attribute `Value`, id 13), and Objects can emit events (attribute `EventNotifier`, id 12).

**Refresher, Subscriptions and MonitoredItems:** A *Subscription* is a server-side container that pushes sequence-numbered NotificationMessages to the client in response to client-supplied `Publish` requests. A *MonitoredItem* watches one attribute (data change) or an object's `EventNotifier` (events), applies a filter and queues results between publish cycles.

**Refresher, Event Model:** An *Event* is a transient occurrence represented by an instance of an `EventType` (a subtype of `BaseEventType`), carrying fields such as `EventId`, `EventType`, `SourceNode`, `SourceName`, `Time`, `ReceiveTime`, `Message` and `Severity`. Clients receive events by monitoring an Object's `EventNotifier` with an `EventFilter` (select clauses choose fields, a where clause restricts delivery).

(svg_diagram) of how history and alarms relate to the live address space:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 360" width="860" height="360" role="img" aria-labelledby="ha_title">
<title id="ha_title">Historical Access and Alarms Architecture (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Historical Access and Alarms Architecture (svg_diagram)</text>
<rect x="10" y="50" width="170" height="290" rx="8" fill="#e8f0fe" stroke="#3367d6" />
<text x="95" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OPC UA Client</text>
<text x="95" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HistoryRead</text>
<text x="95" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HistoryUpdate</text>
<text x="95" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Subscribe (events)</text>
<text x="95" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Call (Acknowledge,</text>
<text x="95" y="184" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Confirm, Comment)</text>
<rect x="230" y="50" width="620" height="290" rx="8" fill="#e6f4ea" stroke="#188038" />
<text x="540" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OPC UA Server</text>
<rect x="250" y="95" width="180" height="90" rx="6" fill="#ffffff" stroke="#555555" />
<text x="340" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Variable (Historizing)</text>
<text x="340" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Value, AccessLevel</text>
<text x="340" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HistoryRead bit</text>
<rect x="470" y="95" width="180" height="90" rx="6" fill="#ffffff" stroke="#555555" />
<text x="560" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Condition instance</text>
<text x="560" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">State machines</text>
<text x="560" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Retain, Methods</text>
<rect x="690" y="95" width="145" height="90" rx="6" fill="#ffffff" stroke="#555555" />
<text x="762" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Event notifier</text>
<text x="762" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasNotifier</text>
<text x="762" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasEventSource</text>
<rect x="250" y="240" width="585" height="80" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="542" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Historian back end (database or time-series store)</text>
<text x="542" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Raw values, modified values, aggregates, historical events</text>
<line x1="182" y1="140" x2="228" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#haArr)" />
<line x1="340" y1="187" x2="340" y2="238" stroke="#333333" stroke-width="2" marker-end="url(#haArr)" />
<line x1="560" y1="187" x2="560" y2="238" stroke="#333333" stroke-width="2" marker-end="url(#haArr)" />
<line x1="652" y1="140" x2="688" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#haArr)" />
</svg>

---

## Part A: Historical Access

### Concepts

Historical Access lets a client retrieve and manage time-stamped data that the server (or a historian behind it) has stored. Two kinds of history exist:

| History Kind | Source Node | Content |
| --- | --- | --- |
| **Historical Data** | Variable with `Historizing = true` (and `AccessLevel` `HistoryRead`/`HistoryWrite` bits) | Time series of `DataValue`s (value, status, timestamps) |
| **Historical Events** | Object whose `EventNotifier` has the `HistoryRead`/`HistoryWrite` bits set | Stored event occurrences with selected fields |

**Key attributes and properties**

| Element | Meaning |
| --- | --- |
| `Historizing` attribute (id 20) | `true` when the server is currently collecting history for the Variable (may be changed by the server or, where supported, by clients) |
| `AccessLevel` bits | `HistoryRead` (4), `HistoryWrite` (8) indicate history capability |
| `EventNotifier` bits | `SubscribeToEvents` (1), `HistoryRead` (4), `HistoryWrite` (8) |
| `HistoryConfiguration` object (`HA Configuration`) | Per-node description of stored range and behavior: `StartOfArchive`, `StartOfOnlineArchive`, `EndOfArchive`, `Stepped`, `MinTimeInterval`, `MaxTimeInterval`, `ExceptionDeviation`, `ExceptionDeviationFormat`, `Definition` |
| `HistoricalDataConfigurationType` | Type of the configuration object for data history |
| `HistoryServerCapabilities` object (under `Server.ServerCapabilities`) | Declares support such as `AccessHistoryDataCapability`, `AccessHistoryEventsCapability`, `InsertDataCapability`, `ReplaceDataCapability`, `UpdateDataCapability`, `DeleteRawCapability`, `DeleteAtTimeCapability`, `MaxReturnDataValues`, `MaxReturnEventValues`, and the list of supported `AggregateFunctions` |

Clients should read `HistoryServerCapabilities` first to learn what the server supports and its return limits.

### HistoryRead Service

`HistoryRead` is one service with a polymorphic `historyReadDetails` parameter (an `ExtensionObject`) that selects the operation:

| Details Type | Returns | Typical Use |
| --- | --- | --- |
| `ReadRawModifiedDetails` (`isReadModified = false`) | Raw stored `DataValue`s in a time range | Trends, exports |
| `ReadRawModifiedDetails` (`isReadModified = true`) | Modified (edited or deleted) values with modification info | Audit of data edits |
| `ReadProcessedDetails` | Aggregates per processing interval | Hourly averages, min/max |
| `ReadAtTimeDetails` | Values at specific timestamps (interpolated as needed) | Alignment to a fixed time grid |
| `ReadEventDetails` | Historical events with an `EventFilter` | Alarm journals |
| `ReadAnnotationDataDetails` | Annotations (comments) attached to history | Operator notes |

**Request parameters**

| Field | Meaning |
| --- | --- |
| `historyReadDetails` | The operation details (above) |
| `timestampsToReturn` | `Source`, `Server`, `Both` or `Neither` |
| `releaseContinuationPoints` | When `true`, releases continuation points instead of reading |
| `nodesToRead[]` | Array of `HistoryReadValueId` (`nodeId`, `indexRange`, `dataEncoding`, `continuationPoint`) |

**Response:** `results[]` of `HistoryReadResult`, each with `statusCode`, `continuationPoint` and `historyData` (an `ExtensionObject` holding `HistoryData` with `dataValues[]`, `HistoryModifiedData` with `modificationInfos[]`, or `HistoryEvent` with `events[]`).

#### ReadRawModifiedDetails

| Field | Meaning |
| --- | --- |
| `isReadModified` | `false` for raw values, `true` for modification history |
| `startTime`, `endTime` | Time range. If `startTime` is later than `endTime`, values are returned in **reverse** (newest first) order. |
| `numValuesPerNode` | Maximum values per node per call (`0` means no client limit; the server still applies its own limit) |
| `returnBounds` | When `true`, includes the bounding values just outside the range (boundary samples, possibly with `Bad` status where no value exists) |

Rules worth remembering:

- Time range semantics: the start is inclusive and the end is exclusive unless the start equals the end (specification Part 11 defines the exact boundary behavior, and servers may differ in edge cases).
- If `startTime` and `endTime` are both given, results are limited by `numValuesPerNode` and the server limit, and a `continuationPoint` is returned when more data exists.
- If only one time is given, `numValuesPerNode` must be set and determines the window.
- A node with no data in range returns `Good` with an empty list, or `GoodNoData` depending on the server.

#### Continuation Points

When a response is truncated, the result has a non-empty `continuationPoint`. The client calls `HistoryRead` again with the same details and the `continuationPoint` in each `HistoryReadValueId` to retrieve the next page. Clients that stop early must release continuation points by sending `releaseContinuationPoints = true`, because servers limit them (`BadNoContinuationPoints`, `BadContinuationPointInvalid`).

```mermaid
flowchart TD
    A[HistoryRead ReadRawModifiedDetails] --> B{continuationPoint present?}
    B -- No --> C[Append dataValues and finish]
    B -- Yes --> D[Append dataValues]
    D --> E{More data needed?}
    E -- Yes --> F[HistoryRead with continuationPoint]
    F --> B
    E -- No --> G[HistoryRead with releaseContinuationPoints true]
    G --> C
```

#### ReadProcessedDetails and Aggregates

`ReadProcessedDetails` asks the server to compute aggregates over consecutive processing intervals. Fields: `startTime`, `endTime`, `processingInterval` (ms), `aggregateType[]` (NodeIds of aggregate functions, one per node) and `aggregateConfiguration` (treatment of uncertain/bad data, percent thresholds, `UseSlopedExtrapolation`, `UseServerCapabilitiesDefaults`).

Standard aggregate functions come from Part 13 and live under the `Server.ServerCapabilities.AggregateFunctions` folder. Common ones:

| Aggregate | Description |
| --- | --- |
| `Interpolative` | Value at the interval start, interpolated |
| `Average` | Time-weighted average (with `TimeAverage`/`TimeAverage2` variants) |
| `Total` | Integral over the interval (`Total2` variant) |
| `Minimum`, `Maximum`, `MinimumActualTime`, `MaximumActualTime`, `Range` | Extremes and their timestamps, and range |
| `Count` | Number of raw values |
| `Start`, `End`, `Delta` | First value, last value, and their difference |
| `DurationGood`, `DurationBad`, `PercentGood`, `PercentBad`, `WorstQuality` | Data-quality statistics |
| `StandardDeviationSample`, `VarianceSample`, `StandardDeviationPopulation`, `VariancePopulation` | Statistics |
| `AnnotationCount` | Count of annotations |

The time-weighted average for an interval $[t_0, t_1]$ over a stepped (held) signal $v(t)$ is:

$$\bar{V} = \frac{1}{t_1 - t_0}\int_{t_0}^{t_1} v(t)\,dt \approx \frac{1}{t_1 - t_0}\sum_{i} v_i\,(t_{i+1} - t_i)$$

For a stepped variable (`Stepped = true`) each value is held until the next sample. For a non-stepped variable, servers use linear interpolation between samples, in which case the trapezoid form applies:

$$\bar{V} \approx \frac{1}{t_1 - t_0}\sum_{i}\frac{v_i + v_{i+1}}{2}\,(t_{i+1} - t_i)$$

The `Total` aggregate is the integral itself, scaled to the variable's engineering unit convention as defined by Part 13. Each aggregate value also carries a StatusCode with *aggregate bits* (`Calculated`, `Interpolated`, `Partial`, `Raw`) in the info bits, and the quality is derived from the percentage of Good data in the interval relative to the configured `PercentDataGood`/`PercentDataBad` thresholds.

#### ReadAtTimeDetails

`reqTimes[]` lists exact timestamps and `useSimpleBounds` controls whether the nearest bounding value is used when interpolation is not possible. The response contains one `DataValue` per requested time, with the `Interpolated` info bit when the value was computed.

#### ReadEventDetails

| Field | Meaning |
| --- | --- |
| `numValuesPerNode` | Maximum events per node per call |
| `startTime`, `endTime` | Time range over the event `Time` field |
| `filter` | `EventFilter` (select clauses and where clause) |

The response is `HistoryEvent` with `events[]` of `HistoryEventFieldList` (`eventFields[]` in select-clause order). Query targets are Objects with the event `HistoryRead` bit set, for example the `Server` object for server-wide alarm history, or an area/equipment Object.

### HistoryUpdate Service

`HistoryUpdate` modifies history and uses polymorphic details as well:

| Details Type | Operation |
| --- | --- |
| `UpdateDataDetails` | `performInsertReplace`: `Insert`, `Replace`, `Update` (insert or replace) or `Remove` |
| `UpdateStructureDataDetails` | Same for structured data |
| `UpdateEventDetails` | Insert, replace or update historical events |
| `DeleteRawModifiedDetails` | Delete raw values in a range (or delete the modification record) |
| `DeleteAtTimeDetails` | Delete values at specific timestamps |
| `DeleteEventDetails` | Delete events by `EventId` |

Each result is a `HistoryUpdateResult` with `statusCode` and `operationResults[]` (per-value status such as `GoodEntryInserted`, `GoodEntryReplaced`, `BadEntryExists`, `BadNoEntryExists`).

Important behaviors:

- History edits are usually captured in the **modification history** (who, when, what was edited) so that `isReadModified = true` can reveal them. This matters for regulated or audited environments.
- Write capability is advertised by `HistoryServerCapabilities` (for example `InsertDataCapability`, `ReplaceDataCapability`, `DeleteRawCapability`). Unsupported operations return `BadHistoryOperationUnsupported`.
- Permissions are checked through the `HistoryWrite` access bits and role permissions (`InsertHistory`, `ModifyHistory`, `DeleteHistory`, `ReadHistory`).

### How Servers Populate History

OPC UA does not dictate how history is collected. Common architectures:

| Architecture | Description |
| --- | --- |
| Embedded historian | The server stores samples in its own ring buffer or database |
| Gateway to a historian | The server translates `HistoryRead` into queries against an external time-series database or process historian |
| Client-fed historian | A collector subscribes to live data and writes into the store (and may expose it with `HistoryUpdate` inserts) |

A collector typically subscribes with `samplingInterval` and deadband settings that match the desired storage resolution. The server-side `MinTimeInterval`, `MaxTimeInterval` and `ExceptionDeviation` properties in `HistoricalDataConfigurationType` describe this compression behavior, so a client can judge how complete the stored data is.

### Example: Reading Raw and Processed History

Illustrative request structures (field names follow Part 4 and Part 11, and the normative encodings are in Part 6):

```json
{
  "HistoryReadDetails": {
    "Type": "ReadRawModifiedDetails",
    "IsReadModified": false,
    "StartTime": "2026-09-30T00:00:00Z",
    "EndTime": "2026-10-01T00:00:00Z",
    "NumValuesPerNode": 1000,
    "ReturnBounds": true
  },
  "TimestampsToReturn": 0,
  "ReleaseContinuationPoints": false,
  "NodesToRead": [
    { "NodeId": "ns=2;s=Boiler.Temperature" }
  ]
}
```

```json
{
  "HistoryReadDetails": {
    "Type": "ReadProcessedDetails",
    "StartTime": "2026-09-30T00:00:00Z",
    "EndTime": "2026-10-01T00:00:00Z",
    "ProcessingInterval": 3600000,
    "AggregateType": [ "i=2342" ]
  },
  "TimestampsToReturn": 0,
  "NodesToRead": [
    { "NodeId": "ns=2;s=Boiler.Temperature" }
  ]
}
```

(The aggregate NodeId `i=2342` is shown for illustration. Read the `AggregateFunctions` folder on the target server to obtain the correct identifiers, and compare `BrowseName`s such as `Average`.)

**Output** (illustrative):

```text
Raw: 1000 values returned, ContinuationPoint present
  2026-09-30T00:00:00.000Z  71.8  Good
  2026-09-30T00:00:05.250Z  71.9  Good
  ...
Processed (hourly Average):
  00:00  72.04  Good|Calculated
  01:00  72.61  Good|Calculated
  02:00  71.97  GoodNoData|Calculated (partial data)
```

### Example: Python Client with asyncua

API names and signatures may vary between asyncua versions. Verify against the installed version's documentation.

```python
import asyncio
from datetime import datetime, timedelta, timezone
from asyncua import Client, ua

URL = "opc.tcp://localhost:4840"


async def main():
    async with Client(URL) as client:
        temp = client.get_node("ns=2;s=Boiler.Temperature")

        end = datetime.now(timezone.utc)
        start = end - timedelta(hours=1)

        # Raw history, up to 500 values
        values = await temp.read_raw_history(start, end, numvalues=500)
        print(f"Raw history: {len(values)} values")
        for dv in values[:5]:
            print(dv.SourceTimestamp, dv.Value.Value, dv.StatusCode.name)

        # Historical events from the Server object (alarm journal)
        server_node = client.nodes.server
        events = await server_node.read_event_history(
            start, end, evfilter=None, numvalues=100
        )
        print(f"Historical events: {len(events)}")


asyncio.run(main())
```

**Output** (illustrative):

```text
Raw history: 500 values
2026-10-01 04:12:33.120000+00:00 72.41 Good
2026-10-01 04:12:38.125000+00:00 72.44 Good
Historical events: 12
```

### Design Guidance for Historical Access

- Read `HistoryServerCapabilities` and `HistoricalDataConfiguration` before building queries.
- Page large queries using `numValuesPerNode` and continuation points, and always release unused continuation points.
- Prefer `ReadProcessedDetails` for long ranges to reduce transferred data.
- Align the time base: request UTC timestamps and understand whether `sourceTimestamp` or `serverTimestamp` is returned (`timestampsToReturn`).
- Treat `Bad` and `Uncertain` status codes as data, not errors. Gaps, sensor failures and interpolation appear as status bits.
- Use `isReadModified = true` to audit edits in regulated environments.
- Plan capacity: $N_{samples} = \dfrac{T_{range}}{T_{sample}}$ per node, and the payload grows linearly with the number of nodes per request.

---

## Part B: Alarms and Conditions

### Concepts

A **Condition** is a *stateful* object in the Address Space that represents the current status of some system element (a tank level, a device, an operator-acknowledgeable situation). Conditions differ from plain events in a key way:

| Plain Event | Condition |
| --- | --- |
| A one-time, stateless occurrence | A persistent Object instance whose state persists and changes over time |
| Cannot be queried for current state | Current state is held in the Address Space and can be re-delivered with `ConditionRefresh` |
| No lifecycle | Has an `EnabledState`, `Retain` flag, acknowledgment and confirmation lifecycle |

Each **state change** of a Condition generates an event notification containing the condition's fields at that moment. The `ConditionId` is the `NodeId` of the Condition instance and is included as a field so that clients can correlate notifications to the same condition.

### Type Hierarchy

```mermaid
classDiagram
    BaseEventType <|-- ConditionType
    ConditionType <|-- DialogConditionType
    ConditionType <|-- AcknowledgeableConditionType
    AcknowledgeableConditionType <|-- AlarmConditionType
    AlarmConditionType <|-- LimitAlarmType
    AlarmConditionType <|-- DiscreteAlarmType
    LimitAlarmType <|-- ExclusiveLimitAlarmType
    LimitAlarmType <|-- NonExclusiveLimitAlarmType
    ExclusiveLimitAlarmType <|-- ExclusiveLevelAlarmType
    ExclusiveLimitAlarmType <|-- ExclusiveDeviationAlarmType
    ExclusiveLimitAlarmType <|-- ExclusiveRateOfChangeAlarmType
    NonExclusiveLimitAlarmType <|-- NonExclusiveLevelAlarmType
    NonExclusiveLimitAlarmType <|-- NonExclusiveDeviationAlarmType
    NonExclusiveLimitAlarmType <|-- NonExclusiveRateOfChangeAlarmType
    DiscreteAlarmType <|-- OffNormalAlarmType
    OffNormalAlarmType <|-- SystemOffNormalAlarmType
    OffNormalAlarmType <|-- TripAlarmType
    OffNormalAlarmType <|-- InstrumentDiagnosticAlarmType
    OffNormalAlarmType <|-- SystemDiagnosticAlarmType
    AlarmConditionType <|-- CertificateExpirationAlarmType
    class ConditionType {
        ConditionId
        ConditionName
        BranchId
        Retain
        EnabledState
        Quality
        LastSeverity
        Comment
        ClientUserId
    }
    class AcknowledgeableConditionType {
        AckedState
        ConfirmedState
        Acknowledge()
        Confirm()
    }
    class AlarmConditionType {
        ActiveState
        SuppressedState
        ShelvingState
        InputNode
        SuppressedOrShelved
        MaxTimeShelved
    }
```

| Type | Purpose |
| --- | --- |
| `ConditionType` | Base type: enable/disable, comment, severity, quality, retain flag |
| `DialogConditionType` | Request for operator input (prompt with response options), answered with `Respond` |
| `AcknowledgeableConditionType` | Adds `AckedState` and optionally `ConfirmedState` with `Acknowledge` and `Confirm` methods |
| `AlarmConditionType` | Adds `ActiveState`, shelving, suppression and out-of-service handling |
| `LimitAlarmType` and subtypes | Alarms for crossing limits `HighHighLimit`, `HighLimit`, `LowLimit`, `LowLowLimit` |
| `ExclusiveLimitAlarmType` | Only one limit state (HighHigh, High, Low, LowLow) is active at a time (`LimitState` state machine) |
| `NonExclusiveLimitAlarmType` | Each limit has an independent two-state variable (`HighHighState`, `HighState`, `LowState`, `LowLowState`), so several may be active at once |
| `DiscreteAlarmType` / `OffNormalAlarmType` | Discrete value differs from its normal state (`NormalState` property) |
| `TripAlarmType` | Device or process trip |

Newer editions of Part 9 add further types (for example the `*RateOfChangeAlarmType` and `DiscrepancyAlarmType`). Availability depends on the specification edition the server implements.

### Condition State Machines and Two-State Variables

Conditions use **TwoStateVariableType** variables. Each has a `Value` of Boolean, an `Id` (the Boolean state), optional `TransitionTime`, `EffectiveTransitionTime`, `TrueState` and `FalseState` (text such as "Active" and "Inactive"). The key states:

| State Variable | True Means | False Means |
| --- | --- | --- |
| `EnabledState` | Condition is enabled and evaluating | Disabled (no alarms raised) |
| `ActiveState` | Alarm condition is currently active | Returned to normal |
| `AckedState` | Acknowledged by an operator | Unacknowledged |
| `ConfirmedState` | Confirmed (action taken) | Not confirmed |
| `SuppressedState` | Suppressed by the system (for example by design logic) | Not suppressed |
| `ShelvingState` (state machine) | Shelved by an operator | Unshelved |
| `OutOfServiceState` | Removed from service for maintenance | In service |

The standard operator-visible alarm lifecycle:

```mermaid
stateDiagram-v2
    [*] --> Inactive_Acked
    Inactive_Acked --> Active_Unacked: process goes out of limits
    Active_Unacked --> Active_Acked: operator Acknowledge
    Active_Unacked --> Inactive_Unacked: process returns to normal
    Active_Acked --> Inactive_Acked: process returns to normal
    Inactive_Unacked --> Inactive_Acked: operator Acknowledge
    Active_Acked --> Active_Unacked: re-alarm or new limit crossed
    Inactive_Acked --> [*]: Retain becomes false, condition leaves refresh set
```

If `ConfirmedState` is supported, `Confirm` is an additional step after acknowledgment, used where a separate confirmation of corrective action is required.

### Retain and Branches

- **`Retain`** is a Boolean on every Condition. It is `true` when the condition is of interest to clients (for example still active, or inactive but unacknowledged). When it becomes `false`, the condition is no longer included in `ConditionRefresh` results. The "Retain" logic is a server decision tied to the alarm lifecycle.
- **`BranchId`**: Some situations require remembering a previous state that still needs operator action. For example an alarm that went Active, then Inactive before acknowledgment and then Active again. Servers that support **branches** keep the earlier unacknowledged state as a separate *branch* with its own `BranchId`, while the current state has a null `BranchId`. Branch support is optional (`ConditionType` `BranchId` is always present in events, and null means the current state).

### Condition Methods

Methods are invoked with the `Call` service on the Condition instance (the `objectId`), or on the `ConditionType` method for some calls. Key methods:

| Method | Defined On | Input Arguments | Effect |
| --- | --- | --- | --- |
| `Enable` / `Disable` | `ConditionType` | none | Turn condition evaluation on or off |
| `AddComment` | `ConditionType` | `EventId` (ByteString), `Comment` (LocalizedText) | Attach an operator comment to the event instance identified by `EventId` |
| `Acknowledge` | `AcknowledgeableConditionType` | `EventId`, `Comment` | Acknowledge the specific event occurrence |
| `Confirm` | `AcknowledgeableConditionType` | `EventId`, `Comment` | Confirm the event |
| `Respond` | `DialogConditionType` | `SelectedResponse` (Int32) | Answer a dialog |
| `TimedShelve` | `ShelvedStateMachineType` | `ShelvingTime` (Duration) | Shelve for a duration |
| `OneShotShelve` | `ShelvedStateMachineType` | none | Shelve until the alarm returns to normal |
| `Unshelve` | `ShelvedStateMachineType` | none | End shelving |
| `ConditionRefresh` | `ConditionType` (static, called on the `ConditionType` node) | `SubscriptionId` | Re-deliver all retained conditions for the subscription |
| `ConditionRefresh2` | `ConditionType` | `SubscriptionId`, `MonitoredItemId` | Refresh a single monitored item |

**Acknowledgment uses `EventId`.** `Acknowledge` targets one *event instance*, identified by its `EventId` field (an opaque ByteString generated by the server for every notification). The client must echo the exact `EventId` from the notification it is acknowledging. If the `EventId` is stale or unknown the result is `BadEventIdUnknown`. If the condition is already acknowledged, the result is `BadConditionAlreadyAcked`. Similarly `BadConditionAlreadyConfirmed`, `BadConditionAlreadyShelved`, `BadConditionAlreadyEnabled`, `BadConditionAlreadyDisabled` and `BadConditionNotShelved` indicate state mismatches. A disabled condition rejects most operations with `BadConditionDisabled`.

### Alarm Severity, Priority and Fields

| Field | Meaning |
| --- | --- |
| `Severity` | UInt16 from 1 to 1000 (higher is more severe). Part 9 suggests typical bands: Low 1 to 200, Medium Low 201 to 400, Medium 401 to 600, Medium High 601 to 800, High 801 to 1000. [Inference] Bands are guidance and sites define their own mapping. |
| `LastSeverity` | Previous severity, useful for escalation detection |
| `ConditionClassId` / `ConditionClassName` | Broad category such as `ProcessConditionClassType`, `MaintenanceConditionClassType`, `SystemConditionClassType`, `SafetyConditionClassType` (newer editions add more classes) |
| `ConditionSubClassId` / `ConditionSubClassName` | Finer classification |
| `Message` | LocalizedText describing the current state |
| `Quality` | StatusCode of the source input, so the alarm's reliability is visible |
| `InputNode` | NodeId of the Variable that the alarm evaluates |
| `Comment`, `ClientUserId` | Last comment and user who performed the last method call |

### Limit Alarms

For a `LimitAlarmType`, the limits are Properties: `HighHighLimit`, `HighLimit`, `LowLimit`, `LowLowLimit` (Double), and in newer editions `BaseHighHighLimit` and related properties for setpoint-relative alarming. Let $V$ be the input value and $L_{HH} > L_H > L_L > L_{LL}$ the limits. The exclusive alarm's `LimitState` is:

$$\text{LimitState}(V) =
\begin{cases}
\text{HighHigh} & V \ge L_{HH} \\
\text{High} & L_{H} \le V < L_{HH} \\
\text{Low} & L_{LL} < V \le L_{L} \\
\text{LowLow} & V \le L_{LL} \\
\text{(inactive)} & L_L < V < L_H
\end{cases}$$

The boundary inclusivity (whether equality triggers the alarm) is implementation-defined in practice, so servers and vendor documentation should be consulted.

**Deadband (hysteresis)** prevents chattering. With hysteresis $h$, an alarm that activated at $V \ge L_H$ clears only when $V < L_H - h$ (and symmetrically for low limits):

$$\text{clear}_{H}: \quad V < L_H - h \qquad\qquad \text{clear}_{L}: \quad V > L_L + h$$

OPC UA itself does not standardize a deadband property on alarm types in all editions. Hysteresis is typically implemented by the server logic or by a deadband property in newer editions of Part 9 (for example via `HighDeadband`/`LowDeadband` style properties where present). [Inference] Check the specific server's type definition to see which is available.

For a deviation alarm with setpoint $SP$ and process value $PV$:

$$e = PV - SP, \qquad \text{alarm if } |e| \ge L_{dev}$$

### Receiving Alarms: Subscription with EventFilter

Clients subscribe to the `EventNotifier` of an Object (typically `Server`, `i=2253`, or an area/equipment Object) using an `EventFilter`.

**Typical select clauses for an alarm viewer**

| Field (BrowsePath) | From Type | Why |
| --- | --- | --- |
| `EventId` | `BaseEventType` | Required for `Acknowledge`, `Confirm`, `AddComment` |
| `EventType` | `BaseEventType` | Which alarm type |
| `SourceNode`, `SourceName` | `BaseEventType` | Where it came from |
| `Time`, `ReceiveTime` | `BaseEventType` | When it happened |
| `Message`, `Severity` | `BaseEventType` | Presentation |
| `ConditionId` (select the `NodeId` of the condition using the special `SimpleAttributeOperand` with an empty browse path and `attributeId = NodeId` on `ConditionType`) | `ConditionType` | Identify the condition instance |
| `ConditionName`, `BranchId`, `Retain` | `ConditionType` | Lifecycle |
| `EnabledState/Id`, `ActiveState/Id`, `AckedState/Id`, `ConfirmedState/Id` | Condition types | State flags |
| `LimitState/CurrentState`, `HighLimit`, `LowLimit` | Limit alarm types | Limit detail |
| `InputNode` | `AlarmConditionType` | Linked process variable |

**Typical where clause:** `OfType(AlarmConditionType) AND Severity >= 200`, with `OfType` using the NodeId of the desired `EventType` (and, per the ContentFilter rules, matching subtypes).

#### ConditionRefresh

A new subscription only receives *future* transitions. To display current alarm state, the client calls `ConditionRefresh` right after creating the event monitored items:

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CreateSubscription
    C->>S: CreateMonitoredItems (EventNotifier of Server, EventFilter)
    C->>S: Call ConditionRefresh(SubscriptionId)
    S-->>C: Notification: RefreshStartEventType
    S-->>C: Notification: retained condition 1 (current state)
    S-->>C: Notification: retained condition 2 (current state)
    S-->>C: Notification: RefreshEndEventType
    Note over C,S: Live transitions continue normally
    S-->>C: Notification: condition 1 goes Inactive
    C->>S: Call Acknowledge(EventId, Comment) on condition 2
    S-->>C: Notification: condition 2 AckedState true
```

Between `RefreshStartEventType` and `RefreshEndEventType` the server replays every condition with `Retain = true`. Refreshed events carry the fields selected by the client's filter. The client should treat them as a snapshot and update its alarm list accordingly. `ConditionRefresh2` targets a single monitored item, which is useful when several event items exist in one subscription. Refresh events are delivered only to the requesting subscription (not to other clients).

### Acknowledging, Confirming and Commenting with Call

```json
{
  "MethodsToCall": [
    {
      "ObjectId": "ns=2;s=Boiler.TempHighAlarm",
      "MethodId": "i=9111",
      "InputArguments": [
        { "Type": "ByteString", "Body": "<EventId from the notification>" },
        { "Type": "LocalizedText", "Body": { "Locale": "en", "Text": "Checked burner, reducing load" } }
      ]
    }
  ]
}
```

(`i=9111` is shown for illustration as the `AcknowledgeableConditionType.Acknowledge` method. In practice the method is found by browsing or by using `TranslateBrowsePathsToNodeIds` for the `Acknowledge` BrowseName on the condition instance, and the exact NodeId should be verified on the target server.)

**Output** (illustrative):

```text
Results[0].StatusCode = Good
Notification: ConditionId=ns=2;s=Boiler.TempHighAlarm  AckedState=true  Comment="Checked burner, reducing load"  ClientUserId=operator1
```

### Shelving, Suppression and Out of Service

Nuisance and flood management is a core part of alarm handling (for example as described in alarm-management standards such as ISA-18.2 and IEC 62682). OPC UA Part 9 provides mechanisms for it:

| Mechanism | Who Decides | Behavior |
| --- | --- | --- |
| **Shelving** | Operator | Temporarily hides an alarm from the active list. `TimedShelve(duration)` auto-unshelves after the time (limited by `MaxTimeShelved`), `OneShotShelve` unshelves when the alarm returns to normal, `Unshelve` ends it manually. The `ShelvingState` state machine has states `Unshelved`, `TimedShelved`, `OneShotShelved`. |
| **Suppression** | System / design logic | `SuppressedState` is set by logic (for example suppress downstream alarms while a pump is stopped). Not directly controllable by the operator. |
| **Out of service** | Maintenance | `OutOfServiceState` marks the alarm source as removed from service. |
| **Disable** | Engineer | `Disable` method stops evaluation entirely and the condition reports `EnabledState = false`. |
| **Latching / First-out** | Design | Part 9 supports latched and "first out" style behavior through types and properties in newer editions. [Unverified] Coverage differs between server implementations. |

The summary property `SuppressedOrShelved` is `true` if the alarm is either suppressed or shelved, so a simple alarm list filter can exclude hidden alarms.

### Audit Events

Part 5 defines audit event types so that operator actions are traceable:

| Audit Event Type | Generated When |
| --- | --- |
| `AuditConditionEnableEventType` | `Enable` / `Disable` |
| `AuditConditionCommentEventType` | `AddComment` |
| `AuditConditionAcknowledgeEventType` | `Acknowledge` |
| `AuditConditionConfirmEventType` | `Confirm` |
| `AuditConditionShelvingEventType` | Shelving operations |
| `AuditConditionRespondEventType` | Dialog response |
| `AuditUpdateMethodEventType` | Any method call (generic) |
| `AuditWriteUpdateEventType` | Attribute writes |

Audit events carry the user identity (`ClientUserId`), the client audit entry ID and the action time, and are themselves events that can be subscribed to and historized.

### Combining Alarms with Historical Access

Because Conditions generate events, a server can store them and expose them via `HistoryRead` with `ReadEventDetails` on an event-history-enabled Object (the `Server` object or an area):

- Use an `EventFilter` whose select clauses match the fields needed for the alarm journal (`EventId`, `Time`, `SourceName`, `ConditionName`, `Message`, `Severity`, `AckedState/Id`, `ActiveState/Id`, `ClientUserId`, `Comment`).
- Each state transition is a separate historical event, so the life of one alarm appears as a chain of events sharing the same `ConditionId`. Group and sort by `ConditionId` and `Time`.
- Commonly computed alarm KPIs from history include alarm rate per operator per 10 minutes, time-in-alarm, acknowledgment latency, standing alarms and chattering alarms (repeated activation). The acknowledgment latency is:

$$\Delta t_{ack} = t_{\text{Acked}} - t_{\text{Active}}$$

and the alarm rate over a window $W$ is:

$$R = \frac{N_{\text{alarms}}}{W}$$

These reporting concepts align with alarm-management practice (for example ISA-18.2 suggests reviewing rates against benchmarks). [Inference] Benchmark thresholds are guidance that sites tune to their processes.

- Use `ReadEventDetails` for the event journal and `ReadRawModifiedDetails` on the `InputNode` variable to get the process values around an alarm for root-cause analysis.

### Example: Python Alarm Client with asyncua

API names and signatures may vary between asyncua versions.

```python
import asyncio
from asyncua import Client, ua


class AlarmHandler:
    def event_notification(self, event):
        active = getattr(event, "ActiveState", None)
        acked = getattr(event, "AckedState", None)
        print(
            f"[ALARM] {event.SourceName} sev={event.Severity} "
            f"msg={event.Message.Text} "
            f"active={getattr(active, 'Text', active)} "
            f"acked={getattr(acked, 'Text', acked)}"
        )


async def main():
    async with Client("opc.tcp://localhost:4840") as client:
        handler = AlarmHandler()
        sub = await client.create_subscription(500, handler)

        # Subscribe to events from the Server object
        # (optionally pass a specific AlarmConditionType as the event type)
        await sub.subscribe_events(client.nodes.server)

        await asyncio.sleep(60)
        await sub.delete()


asyncio.run(main())
```

**Output** (illustrative):

```text
[ALARM] Boiler sev=700 msg=Temperature high-high active=Active acked=Unacknowledged
[ALARM] Boiler sev=700 msg=Temperature high-high active=Active acked=Acknowledged
[ALARM] Boiler sev=700 msg=Temperature back to normal active=Inactive acked=Acknowledged
```

### Example: Server-Side Alarm Definition with open62541 Concepts

Conceptually, a server author defines a limit alarm like this. Function names differ between open62541 versions and the A&C support is an experimental/optional module there, so this is a structural outline rather than a drop-in program:

```text
1. Choose the input Variable (for example Boiler.Temperature) and its EURange.
2. Instantiate an ExclusiveLimitAlarmType (or NonExclusiveLimitAlarmType) under the Boiler object.
3. Set properties: InputNode, HighHighLimit, HighLimit, LowLimit, LowLowLimit, Severity, ConditionName.
4. Link event propagation: Boiler HasEventSource Alarm; Boiler is reachable from the Server object via HasNotifier/Organizes.
5. In the application loop, evaluate the input against limits (with hysteresis), set ActiveState and LimitState, then trigger the condition event.
6. Implement Acknowledge/Confirm callbacks to update AckedState/ConfirmedState and trigger a new event.
7. Set Retain = true while the alarm is active or unacknowledged.
```

### Security Considerations

- Method calls such as `Acknowledge`, `Disable`, `TimedShelve`, `AddComment` and `Respond` change operational state. Restrict them with `UserExecutable`/`RolePermissions` so that only appropriate roles (for example operator versus engineer) can use them.
- Use signed and encrypted channels (`SignAndEncrypt`) in production, and authenticate named users so that `ClientUserId` and audit events identify the real operator.
- History write operations (`HistoryUpdate`) can alter records. Limit `ModifyHistory` and `DeleteHistory` permissions and rely on modification history plus audit events for traceability.
- Event subscriptions can expose sensitive plant information. Apply permissions to `EventNotifier` nodes and to the condition instances.

### Best Practices

- Read `HistoryServerCapabilities` before querying history, and honor `MaxReturnDataValues` and `MaxReturnEventValues`.
- Page with continuation points, and release them when finished.
- Use aggregates for overview trends and raw reads for detail windows.
- For alarm viewers, always select `EventId`, `ConditionId`, `BranchId`, `Retain`, `ActiveState/Id`, `AckedState/Id` and `Severity`.
- Call `ConditionRefresh` (or `ConditionRefresh2`) after creating or recreating event subscriptions, and after reconnection.
- Acknowledge using the `EventId` of the most recent notification for that condition, and handle `BadEventIdUnknown` by refreshing and retrying with the current `EventId`.
- Size event queues (`queueSize`) for alarm floods, and watch for `EventQueueOverflowEventType` events that signal lost events.
- Track condition state by `ConditionId` (and `BranchId`) rather than by `EventId`, since `EventId` changes with every notification.
- Keep the alarm list limited to conditions with `Retain = true`, and remove entries when `Retain` becomes `false`.
- Implement shelving and suppression according to a documented alarm philosophy, and log all operator actions through audit events.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| `BadHistoryOperationUnsupported` | Server does not support the requested history operation or details type | Check `HistoryServerCapabilities` |
| `BadNoContinuationPoints` | Too many open continuation points | Release unused points; finish or abandon pagination cleanly |
| `BadContinuationPointInvalid` | Continuation point expired or was released | Restart the query from the last received timestamp |
| `BadNodeIdUnknown` / `BadNotSupported` on history | Node not historized or `HistoryRead` access bit not set | Read `Historizing` and `AccessLevel` |
| Empty raw history | Time range outside the archive (`StartOfArchive`/`EndOfArchive`) or node not collected | Check `HistoricalDataConfiguration` |
| Aggregate value with `Bad` or `Uncertain` status | Insufficient good data in the interval | Check `aggregateConfiguration` percent thresholds and the `Partial` bit |
| `BadAggregateNotSupported` or `BadAggregateListMismatch` | Aggregate NodeId not offered by server for the node | Browse `AggregateFunctions` and the node's supported aggregates |
| No alarms after subscribing | Subscribed after the alarm activated, and no refresh | Call `ConditionRefresh` |
| `BadEventIdUnknown` on `Acknowledge` | Stale `EventId` (condition changed since the notification) | Use the latest `EventId` from a fresh notification or refresh |
| `BadConditionAlreadyAcked` | Alarm already acknowledged | Treat as success and update the UI |
| `BadConditionDisabled` | Condition is disabled | Enable it first (permissions permitting) |
| `BadUserAccessDenied` on method | Role lacks permission | Adjust roles or use an authorized user |
| Missing fields in event notifications (null values) | Select clause browse path not valid for that event type | Inspect `EventFilterResult` per clause and fix the `typeDefinitionId` and path |
| Alarm list grows without bound | Not removing entries when `Retain` is `false` | Drop entries on `Retain = false` |
| Alarm flood and lost events | Event queue too small or publish interval too large | Increase `queueSize`, reduce `publishingInterval`, review alarm rationalization |
| Duplicate alarms after reconnect | Both refreshed snapshot and stale local cache merged | Rebuild the alarm list from the refresh keyed by `ConditionId` and `BranchId` |

---

**Key Points**

- **Historical Access** exposes stored time series and stored events through `HistoryRead` (raw, modified, processed, at-time, events, annotations) and `HistoryUpdate` (insert, replace, update, delete), governed by `Historizing`, access bits, `HistoryConfiguration` and `HistoryServerCapabilities`.
- Large queries use `numValuesPerNode`, server return limits and **continuation points**, which must be released when abandoned. Processed reads use standard **aggregates** (Part 13) with status-code aggregate bits.
- **Conditions** are stateful Address Space objects whose state changes emit events. **Alarms** (`AlarmConditionType` and subtypes) add `ActiveState`, limits, shelving, suppression and out-of-service handling on top of enable, acknowledge and confirm lifecycles.
- Clients receive alarms through event subscriptions with an `EventFilter`, bootstrap current state with **`ConditionRefresh`**, and act on alarms with `Acknowledge`, `Confirm`, `AddComment`, shelving and `Respond` methods using the notification's **`EventId`**.
- `Retain`, `ConditionId` and `BranchId` define which conditions are current and how they are tracked. Audit events and modification history provide traceability.
- Historized alarm events plus historized process values enable alarm KPIs and root-cause analysis.

**Conclusion**

Historical Access and Alarms and Conditions turn OPC UA from a live-data protocol into a complete operational information platform. History gives analytics, reporting and audit a standardized way to query past values, aggregates and events, while Alarms and Conditions give operators a standardized, stateful and auditable alarm model with acknowledgment, shelving and refresh semantics. A robust implementation combines capability discovery, careful paging and aggregation, disciplined event subscription with `ConditionRefresh`, role-based control of state-changing methods, and historization of both process data and alarm events.

**Related Topics**

- OPC UA Subscriptions and Monitored Items (event filters, queues, `Republish`)
- OPC UA Aggregates (Part 13) and Interpolation Rules
- OPC UA Programs and State Machines (Part 10)
- OPC UA Audit Events and Security Logging
- Alarm Management Standards (ISA-18.2, IEC 62682) and Alarm Rationalization
- OPC UA Roles, Permissions and User Authorization
- OPC UA Server Capabilities and Diagnostics (`ServerCapabilities`, `HistoryServerCapabilities`)
- Historian Integration (time-series databases and process historians behind OPC UA)
- OPC UA Information Models and Companion Specifications (alarm-related types in domain models)
- Client SDK Patterns for History and Alarms (open62541, asyncua, Eclipse Milo, .NET Standard Stack)