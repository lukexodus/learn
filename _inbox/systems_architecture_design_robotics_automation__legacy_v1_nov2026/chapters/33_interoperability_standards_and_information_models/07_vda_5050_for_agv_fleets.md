## VDA 5050 for AGV Fleets


### Purpose and Scope

**VDA 5050** is a vendor-neutral communication interface between a **master control** (fleet manager, traffic and dispatch system) and individual **automated guided vehicles (AGVs)** or **autonomous mobile robots (AMRs)**. It is maintained jointly by the German Association of the Automotive Industry (VDA) and the VDMA Materials Handling and Intralogistics association, with technical lead at the Institute for Material Handling and Logistics (KIT-IFL), and it is developed openly on GitHub.

It addresses a classic integration problem. Every AGV vendor historically shipped a proprietary control protocol, so a mixed fleet needed one custom integration per vendor. VDA 5050 standardizes the content of the interface, so one master control can drive any compliant vehicle.

**Key Points**

- Message transport is **MQTT**, with **JSON** payloads validated against published JSON Schemas.
- The vehicle describes itself through a **factsheet**, which lets the master control adapt to heterogeneous hardware.
- The master control plans routes and manages traffic. The vehicle executes the route and handles local navigation, safety, and actions.
- The interface is intentionally narrow. The following are **out of scope**:
  - Vehicle-internal control, such as motion control and localization algorithms
  - Functional safety certification (for example ISO 3691-4)
  - The upstream interface to WMS/ERP/MES
  - Map content and format (only map *distribution* is covered, from 2.1 on)
  - Fleet-level optimization algorithms

Behavior and field support vary by vendor implementation and spec version. Always consult the vehicle's factsheet and the exact spec version it claims.

### Standard Lineage and Versions

- Versions 1.x defined the initial order and state exchange. Version 2.0.0 became the baseline against which most fielded fleets were built.
- Version 2.1.0 added corridors, map distribution, error hints in the AGV state, and vehicle configuration in the factsheet. It was released in August 2024. [github](https://github.com/VDA5050/VDA5050/releases)[flywei](https://flywei.co.uk/software/m4/vda-5050/)
- VDMA and VDA formally adopted version 3.0.0 on 17 February 2026. It was published on 18 March 2026. [idealworks](https://idealworks.com/de/news/vda5050-300-release-march-2026)[flywei](https://flywei.co.uk/software/m4/vda-5050/)
- Version 3.0.0's major themes are support for freely navigating mobile robots (planned-path sharing and a zone concept), reworked operating modes, blocking types and action states, and a complete restructuring of the document. [github](https://github.com/VDA5050/VDA5050/releases)
- The maintainers plan 3.0.1 for typo-level fixes and 3.1.0 for non-breaking additions. A breaking 4.0.0 is currently not planned. [github](https://github.com/VTM1601/VDA5050)

Because the major version appears in the MQTT topic prefix, vehicles on different major versions can coexist on one broker. The master control then needs one protocol adapter per major version.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" font-family="sans-serif" font-size="13">
<title>VDA 5050 Fleet Integration Layers (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">VDA 5050 Fleet Integration Layers (svg_diagram)</text>
<rect x="40" y="40" width="680" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="380" y="70" text-anchor="middle" fill="currentColor">ERP / WMS / MES: transport requests, priorities, inventory</text>
<rect x="40" y="120" width="680" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="380" y="144" text-anchor="middle" fill="currentColor" font-weight="bold">Master Control (Fleet Manager)</text>
<text x="380" y="164" text-anchor="middle" fill="currentColor">routing, traffic management, dispatch, charging, state mirror</text>
<rect x="40" y="210" width="680" height="44" rx="6" fill="none" stroke="currentColor" />
<text x="380" y="230" text-anchor="middle" fill="currentColor" font-weight="bold">MQTT Broker</text>
<text x="380" y="246" text-anchor="middle" fill="currentColor" font-size="11">order | instantActions | state | visualization | connection | factsheet</text>
<rect x="40" y="290" width="210" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="145" y="316" text-anchor="middle" fill="currentColor">Vendor A: line-guided AGV</text>
<text x="145" y="334" text-anchor="middle" fill="currentColor" font-size="11">VDA 5050 client</text>
<rect x="275" y="290" width="210" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="380" y="316" text-anchor="middle" fill="currentColor">Vendor B: AMR</text>
<text x="380" y="334" text-anchor="middle" fill="currentColor" font-size="11">VDA 5050 client</text>
<rect x="510" y="290" width="210" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="615" y="316" text-anchor="middle" fill="currentColor">Vendor C: forklift AGV</text>
<text x="615" y="334" text-anchor="middle" fill="currentColor" font-size="11">VDA 5050 client</text>
<line x1="380" y1="90" x2="380" y2="120" stroke="currentColor" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="392" y="110" fill="currentColor" font-size="11">out of scope (REST, OPC UA, vendor API)</text>
<line x1="380" y1="180" x2="380" y2="210" stroke="currentColor" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="392" y="200" fill="currentColor" font-size="11">VDA 5050 over MQTT (JSON)</text>
<line x1="145" y1="254" x2="145" y2="290" stroke="currentColor" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="380" y1="254" x2="380" y2="290" stroke="currentColor" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="615" y1="254" x2="615" y2="290" stroke="currentColor" marker-start="url(#arr)" marker-end="url(#arr)" />
</svg>

The division of responsibility in the standard:

- **Master control**
  - Plans routes as sequences of nodes and edges.
  - Decides which parts of a route a vehicle may traverse, by *releasing* them.
  - Avoids deadlocks and conflicts at the fleet level.
  - Assigns charging, parking, and load-handling actions.
- **Vehicle**
  - Validates and executes orders.
  - Navigates locally between nodes, within the limits the edges define.
  - Handles obstacle avoidance and safety.
  - Reports state continuously.

### Transport and Topic Model

**MQTT** is a publish/subscribe protocol with a central broker. Topics are hierarchical strings, and `+` and `#` are single-level and multi-level wildcards. VDA 5050 uses one topic set per vehicle, addressed by manufacturer and serial number.



```
<interfaceName>/<majorVersion>/<manufacturer>/<serialNumber>/<topic>
```

Version 2.x examples use `uagv/v2/...`. Version 3.0 moves the example prefix to `vda5050/v3/...`. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)

| Topic | Direction | Purpose |
| --- | --- | --- |
| `order` | master → vehicle | Route (nodes and edges) plus actions |
| `instantActions` | master → vehicle | Actions to run immediately, outside any order |
| `state` | vehicle → master | Full vehicle and order state |
| `visualization` | vehicle → any | High-frequency position and velocity (optional) |
| `connection` | vehicle → master | Online/offline presence (retained, last will) |
| `factsheet` | vehicle → master | Static capabilities and parameters |

- Version 3.0 adds two optional topics: `zoneSet`, which shares zone definitions between fleet controller and freely navigating robots, and `responses`, a dedicated channel for acknowledging instant actions. [novushitech](https://novushitech.com/vda-5050-explained-or-vda-5050-amr-fleet-standard/)
- The standard asks for QoS 0 on order, instantActions, state, factsheet, and visualization, and QoS 1 only on connection. Because QoS 0 can silently drop messages, the application layer (`headerId`, `orderUpdateId`, periodic state) must provide resilience. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- The state message is published whenever something changes and at least every 30 seconds. [flywei](https://flywei.co.uk/software/m4/vda-5050/)
- The `connection` message is published `ONLINE` on connect and registered as the MQTT **last will** with the value `CONNECTIONBROKEN`, so the broker announces an ungraceful disconnect. A clean shutdown publishes `OFFLINE`.
- The connection topic says nothing about a robot that is still connected but stuck, faulted, or off course. Watch `errors`, `operatingMode`, and `safetyState` in `state` for that. [novushitech](https://novushitech.com/vda-5050-explained-or-vda-5050-amr-fleet-standard/)

**Message header** (present in every message):

| Field | Meaning |
| --- | --- |
| `headerId` | Per-topic counter, incremented with each message sent, used to detect loss or reordering |
| `timestamp` | ISO 8601 UTC |
| `version` | Protocol version, such as `2.1.0` |
| `manufacturer`, `serialNumber` | Vehicle identity, matching the topic path |

### Information Model

#### Order

An **order** is a directed path graph that a single vehicle executes. Key fields:

- `orderId`: identifies the task. It is stable across updates.
- `orderUpdateId`: increments with each update of the same `orderId`.
- `zoneSetId` (2.1): the zone or map set the order assumes.
- `nodes[]` and `edges[]`: the route, as an alternating chain.

#### Nodes and Edges

- A **node** is a position the vehicle must reach and pass. Its fields:
  - `nodeId`
  - `sequenceId`
  - `released`
  - `nodePosition`: `x`, `y`, `theta`, `allowedDeviationXY`, `allowedDeviationTheta`, `mapId`
  - `actions[]`
- An **edge** is the path between consecutive nodes. Its fields:
  - `edgeId`
  - `sequenceId`
  - `released`
  - `startNodeId` and `endNodeId` (2.x)
  - `maxSpeed`
  - `maxHeight` and `minHeight`
  - `orientation` and `orientationType`
  - `direction`
  - `rotationAllowed` and `maxRotationSpeed`
  - `length`
  - `trajectory`: a **NURBS** curve (non-uniform rational B-spline) for vehicles that follow a defined curve
  - `corridor` (2.1)
  - `actions[]`
- **Sequence IDs** form one strictly increasing chain across the whole order. In practice nodes carry even IDs and edges carry odd IDs, so `N0(0) – E(1) – N1(2) – E(3) – N2(4)`. The count relation is `|nodes| = |edges| + 1`.
- In version 3.0, edges drop `startNodeId` and `endNodeId`, and position in the sequence alone says which nodes an edge connects. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)

#### Base and Horizon

Every node and edge carries `released: true|false`.

- The **base** is the contiguous released prefix. The vehicle may drive it and must stop at the last base node unless the base is extended.
- The **horizon** is the unreleased tail. It tells the vehicle where it is probably heading, so it can pre-plan speed, but it must not enter it.
- The master control **extends the base** by sending an order update with the same `orderId`, a higher `orderUpdateId`, and more nodes released. The first node of an update is the last base node of the previous version of the order (**stitching**).
- When the vehicle needs more base, it can signal `newBaseRequest: true` in its state.

This mechanism is the core of fleet-level traffic control. Releasing a node is granting right-of-way. Withholding release makes the vehicle wait.

#### Actions and Blocking Types

An **action** has `actionType`, `actionId` (unique), optional `actionDescription`, `blockingType`, and `actionParameters` (key/value). Actions attach to nodes (executed on arrival), edges (executed during traversal), or are sent as instant actions.

Predefined action types include `pick`, `drop`, `detectObject`, `finePositioning`, `waitForTrigger`, `initPosition`, `stateRequest`, `factsheetRequest`, `startPause`, `stopPause`, `startCharging`, `stopCharging`, `cancelOrder`, and `logReport`. Version 2.1 adds map actions (`downloadMap`, `enableMap`, `deleteMap`). Vendors may define **custom action types** and declare them in the factsheet.

| `blockingType` | Driving allowed | Other actions allowed |
| --- | --- | --- |
| `NONE` | yes | yes |
| `SOFT` | no | yes |
| `HARD` | no | no |

Version 3.0 adds a fourth blocking type, `SINGLE`. The exact exclusion semantics of `SINGLE` should be read from the 3.0 specification text. [Unverified] [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)

#### State

The `state` message mirrors the vehicle's view of the world:

- **Order progress**
  - `orderId`, `orderUpdateId`, `zoneSetId`
  - `lastNodeId`, `lastNodeSequenceId`
  - `nodeStates[]` and `edgeStates[]`: the remaining, not-yet-traversed items with their release flags
  - `distanceSinceLastNode`
- **Motion**
  - `driving`, `paused`, `newBaseRequest`
  - `agvPosition`: `x`, `y`, `theta`, `mapId`, `positionInitialized`, `localizationScore`, `deviationRange`
  - `velocity`
- **Actions and load**
  - `actionStates[]`: `actionId`, `actionType`, `actionStatus`, `resultDescription`
  - `loads[]`
- **Energy**
  - `batteryState`: `batteryCharge`, `batteryVoltage`, `charging`, `reach`
- **Errors and safety**
  - `errors[]`: `errorType`, `errorLevel`, `errorReferences`, `errorDescription`
  - `information[]`
  - `safetyState`: `eStop`, `fieldViolation`
- **Mode**
  - `operatingMode`: `AUTOMATIC`, `SEMIAUTOMATIC`, `MANUAL`, `SERVICE`, `TEACHIN` in 2.x
  - `maps[]` (2.1)

#### Instant Actions

Instant actions are sent on `instantActions` and take effect immediately.

- `cancelOrder` aborts the current order.
- `startPause` and `stopPause` pause and resume the vehicle.
- `initPosition` (carrying `x`, `y`, `theta`, `mapId`, `lastNodeId`) sets a start pose.
- `stateRequest` forces a state publish.
- `factsheetRequest` forces a factsheet publish.
- In version 3.0, every robot must support `startPause`, `stopPause`, and `cancelOrder`. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)

#### Factsheet

The factsheet is the vehicle's self-description, so the master control can adapt without per-vendor code.

- `typeSpecification`
  - `agvKinematic`: `DIFF`, `OMNI`, `THREEWHEEL`
  - `agvClass`: `FORKLIFT`, `CONVEYOR`, `TUGGER`, `CARRIER`
  - `localizationTypes` and `navigationTypes`: `PHYSICAL_LINE_GUIDED`, `VIRTUAL_LINE_GUIDED`, `AUTONOMOUS`
  - `maxLoadMass`
- `physicalParameters`
  - speed and acceleration limits
  - `width`, `length`, `heightMin`, `heightMax`
- `protocolLimits`
  - maximum string and array lengths
  - timing, such as minimum order and state intervals
- `protocolFeatures`
  - `optionalParameters`
  - `agvActions`, with `actionScopes` of `INSTANT`, `NODE`, or `EDGE`
- `agvGeometry`: wheel definitions and 2D/3D envelopes
- `loadSpecification`: load sets and dimensions
- `vehicleConfig` (2.1): software and network configuration data

**Key Points**

- The master control should *read the factsheet before dispatching* and enforce `protocolLimits` (for example, a maximum number of nodes per order) when it builds orders.
- In 3.0, the factsheet was reworked to common polygon naming conventions because zones now use polygons. [github](https://github.com/VDA5050/VDA5050/releases)

#### Visualization and Connection

- `visualization` carries position and velocity at a higher rate than `state`, and is intended for displays and monitoring. Version 3.0 widens its job so it also carries the planned path, which lets traffic control read it. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- `connection` carries presence only. See the transport section for its QoS and last-will behavior.

### Order Lifecycle

```mermaid
sequenceDiagram
    participant WMS
    participant MC as Master Control
    participant B as MQTT Broker
    participant V as Vehicle
    WMS->>MC: Transport request
    MC->>MC: Plan route and reserve resources
    MC->>B: order (orderUpdateId 0, base N1..N3, horizon N4..N6)
    B->>V: order
    V->>V: Validate schema, route, start position
    V->>B: state (new orderId, nodeStates, edgeStates)
    loop while order active
        V->>B: state (lastNodeId, driving, actionStates)
        V->>B: visualization (position)
        MC->>MC: Check reservations for next nodes
        MC->>B: order update (orderUpdateId + 1, base extended)
    end
    V->>B: state (nodeStates empty, actions FINISHED)
    MC->>WMS: Transport completed
```

**Order acceptance rules** (summarized; verify against the spec version in use):

- A **new `orderId`** is accepted only when the vehicle has no active order, because the previous one is complete or cancelled. Its first node must be at the vehicle's current position, within the allowed deviation.
- An **update to the same `orderId`** must carry a higher `orderUpdateId` and must stitch at the last base node.
- Rejected orders produce an entry in `state.errors` with a reference to the offending order. Representative 2.x error types are `orderError`, `orderUpdateError`, `noRouteError`, and `validationError`.
- Duplicates and stale updates (same or lower `orderUpdateId`) are discarded or rejected.
- `cancelOrder` clears the order. The vehicle then reports its state with no order and finishes or fails running actions per its own safety logic.

### Action State Machine

```mermaid
stateDiagram-v2
    [*] --> WAITING
    WAITING --> INITIALIZING
    INITIALIZING --> RUNNING
    INITIALIZING --> FAILED
    RUNNING --> PAUSED
    PAUSED --> RUNNING
    RUNNING --> FINISHED
    RUNNING --> FAILED
    PAUSED --> FAILED
    FINISHED --> [*]
    FAILED --> [*]
```

This is the 2.x action lifecycle. Version 3.0 reworks and extends action states. It also splits `actionStates` into `actionStates`, `instantActionStates`, and `zoneActionStates`, each cleared by its own instant action. [github](https://github.com/VDA5050/VDA5050/releases)[flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)

### Fleet Orchestration Patterns

#### Traffic Management by Release

A common master-control pattern is **resource reservation on the path graph**.

1. Each node, edge, and optional zone is a lockable resource.
2. For each vehicle, find the longest prefix of its remaining route whose resources are free or already owned by this vehicle.
3. Extend the base by that prefix (an order update). Keep the rest as horizon.
4. When state reports progress (`lastNodeSequenceId` advances), release resources behind the vehicle.
5. Detect cycles in the wait-for graph and break them by replanning one vehicle or waiting.

```text
function extend_base(vehicle, order, graph, locks):
    k = index of last released node in order
    while next_node(k) exists:
        r = resources(next_node(k), edge(k, k + 1))
        if locks.try_acquire(vehicle, r): k += 1
        else: break
    if k > previous_k: send_order_update(order, release_up_to = k)
```

#### Release Lookahead

Vehicles stop at the end of the base, so the base must stay far enough ahead that they never stop unintentionally. A design heuristic, [Inference] and not mandated by the standard:

$$L_{base} \ge v_{max}\,(t_{rtt} + t_{cycle} + t_{agv}) + \frac{v_{max}^2}{2\,a_{brake}}$$

where $t_{rtt}$ is the broker round trip, $t_{cycle}$ is the master-control planning cycle, and $t_{agv}$ is the vehicle's order-processing latency.

**Example:** with $v_{max} = 1.5$ m/s, $t_{rtt} + t_{cycle} + t_{agv} = 0.8$ s, and $a_{brake} = 0.5$ m/s², the base must stay at least $1.2 + 2.25 = 3.45$ m ahead. A longer base reduces stop-and-go but holds resources longer and lowers throughput in congested areas.

#### Broker Load Estimate

Fleet-level state traffic scales as $B \approx N \cdot S_{state} / T_{state}$. For $N = 200$ vehicles, a 4 kB state message, and a 1 s state interval, this is about 800 kB/s, or roughly 6.4 Mbit/s. [Inference: real message sizes depend on route length and vendor content.] Keep orders short (a horizon of a few nodes) to keep state messages small, because `nodeStates` and `edgeStates` echo the whole remaining order.

#### Multi-Vendor Integration

- **Native clients**: the vehicle's controller speaks VDA 5050 directly.
- **Adapter or gateway**: a sidecar service translates VDA 5050 to a legacy vendor API and back. It should publish a truthful factsheet and `connection` state on the vehicle's behalf.
- **Version bridging**: run one parser per major version on the same broker, selected by the topic prefix.
- **Broker topology**: one broker per site is typical. For multiple sites, bridge selected topics rather than all of them, and keep each site able to run on its own if the WAN fails.
- **Time**: sync clocks (NTP or PTP). Timestamps are used for diagnostics, and drift makes logs hard to correlate.

### Errors, Safety, and Recovery

- Errors carry `errorType`, `errorLevel`, optional `errorReferences`, and `errorDescription`.
- In 2.x the levels are `WARNING` (the vehicle continues, and the master may need to react) and `FATAL` (the vehicle cannot continue, and intervention is needed).
- Version 3.0 introduces the new error levels `CRITICAL` and `URGENT`, and turns `errorType` into an extensible enum with more precise definitions. [github](https://github.com/VDA5050/VDA5050/releases)
- Safety functions (emergency stop, protective fields) are reported in `safetyState`, but VDA 5050 does not define or certify them.
- In 3.0 a blocked zone forces a robot that ends up inside one it should not be in to stop and raise a critical error. [novushitech](https://novushitech.com/vda-5050-explained-or-vda-5050-amr-fleet-standard/)

**Recovery patterns for the master control:**

- On `CONNECTIONBROKEN` or a missing state for longer than a threshold, mark the vehicle unavailable and release its non-physical reservations. Keep reservations for the area it physically occupies.
- After reconnect, send `stateRequest`, compare `orderId`, `orderUpdateId`, and `lastNodeSequenceId` with the master's own record, and resend the current order version if they differ.
- On `FATAL` errors, send `cancelOrder` and replan from the vehicle's actual position.
- Treat every command as potentially lost. Idempotent re-sends are safe because stale or duplicate `orderUpdateId` values are rejected.

### Zones and Freely Navigating Robots (3.0)

Classic VDA 5050 assumed vehicles follow a track-like graph. Version 3.0 widens the model to robots that plan their own paths:

- Two zone types exist: contour-based zones, which cover things like blocked areas and speed limits, and kinematic-center-based zones, which handle priority and directional rules. [novushitech](https://novushitech.com/vda-5050-explained-or-vda-5050-amr-fleet-standard/)
- Zones are distributed on the `zoneSet` topic and referenced by `zoneSetId`. Zone actions have their own `zoneActionStates`.
- The `INTERVENED` operating mode lets a person interrupt a freely navigating robot without clearing the order, and `STARTUP` represents a robot that is connected to the broker but not yet ready for orders. [github](https://github.com/VDA5050/VDA5050/releases)
- Planned-path sharing through `visualization` lets the fleet controller anticipate conflicts without owning the robot's local planner.

### Version 3.0 Migration Checklist

- `agvPosition` becomes `mobileRobotPosition`. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- `batteryState` becomes `powerSupply`, and `batteryCharge` becomes `stateOfCharge`. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- `positionInitialized` becomes `localized`. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- `safetyState.eStop` becomes `activeEmergencyStop`, and the `AUTOACK` value is gone. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- Timestamps use millisecond resolution, and the wording changes from "AGV" to "mobile robot" throughout. [flowfuse](https://flowfuse.com/blog/2026/08/connect-agvs-vda-5050-mqtt/)
- Topic prefix, `version` string, and the added topics (`zoneSet`, `responses`) need adapter changes.
- Edges lose `startNodeId` and `endNodeId`, so graph validation must rely on sequence order.
- Action-state handling must cover the three split arrays.

Because 3.0 is a breaking major version, a fleet usually needs a dual-stack master control for a transition period.

### Practical Examples

**Example: order (2.1 field names)**

```json
{
  "headerId": 42,
  "timestamp": "2026-10-05T08:15:30.123Z",
  "version": "2.1.0",
  "manufacturer": "AcmeRobotics",
  "serialNumber": "AGV-007",
  "orderId": "ord-20261005-0042",
  "orderUpdateId": 0,
  "nodes": [
    {
      "nodeId": "N1", "sequenceId": 0, "released": true,
      "nodePosition": { "x": 10.0, "y": 5.0, "theta": 0.0, "allowedDeviationXY": 0.5, "mapId": "hall-A" },
      "actions": []
    },
    {
      "nodeId": "N2", "sequenceId": 2, "released": true,
      "nodePosition": { "x": 25.0, "y": 5.0, "mapId": "hall-A" },
      "actions": [
        {
          "actionType": "pick", "actionId": "act-001", "blockingType": "HARD",
          "actionParameters": [
            { "key": "stationType", "value": "floor" },
            { "key": "loadType", "value": "EPAL" }
          ]
        }
      ]
    },
    {
      "nodeId": "N3", "sequenceId": 4, "released": false,
      "nodePosition": { "x": 25.0, "y": 20.0, "mapId": "hall-A" },
      "actions": []
    }
  ],
  "edges": [
    { "edgeId": "E1", "sequenceId": 1, "released": true,  "startNodeId": "N1", "endNodeId": "N2", "maxSpeed": 1.2, "actions": [] },
    { "edgeId": "E2", "sequenceId": 3, "released": false, "startNodeId": "N2", "endNodeId": "N3", "maxSpeed": 1.0, "actions": [] }
  ]
}
```

**Output** (state excerpt after reaching N2, with the pick running)

```json
{
  "headerId": 311,
  "timestamp": "2026-10-05T08:15:41.480Z",
  "version": "2.1.0",
  "manufacturer": "AcmeRobotics",
  "serialNumber": "AGV-007",
  "orderId": "ord-20261005-0042",
  "orderUpdateId": 0,
  "lastNodeId": "N2",
  "lastNodeSequenceId": 2,
  "driving": false,
  "paused": false,
  "newBaseRequest": true,
  "operatingMode": "AUTOMATIC",
  "nodeStates": [ { "nodeId": "N3", "sequenceId": 4, "released": false } ],
  "edgeStates": [ { "edgeId": "E2", "sequenceId": 3, "released": false } ],
  "actionStates": [ { "actionId": "act-001", "actionType": "pick", "actionStatus": "RUNNING" } ],
  "batteryState": { "batteryCharge": 78.0, "charging": false },
  "errors": [],
  "safetyState": { "eStop": "NONE", "fieldViolation": false }
}
```

The master control sees `newBaseRequest: true`. It checks whether the resources for E2 and N3 are free, then sends an order update with `orderUpdateId` 1 and E2 and N3 released.

**Example: instant action and presence messages**

```json
{
  "headerId": 7,
  "timestamp": "2026-10-05T08:16:02.000Z",
  "version": "2.1.0",
  "manufacturer": "AcmeRobotics",
  "serialNumber": "AGV-007",
  "actions": [ { "actionType": "cancelOrder", "actionId": "ia-001", "blockingType": "HARD" } ]
}
```

```json
{
  "headerId": 1,
  "timestamp": "2026-10-05T08:00:00.000Z",
  "version": "2.1.0",
  "manufacturer": "AcmeRobotics",
  "serialNumber": "AGV-007",
  "connectionState": "ONLINE"
}
```

The vehicle publishes the second message retained on `.../connection` and registers a last-will copy with `connectionState: "CONNECTIONBROKEN"`.

### Reference Implementation: TypeScript Fleet Controller

A minimal master-control skeleton using `mqtt` (mqtt.js). It validates order structure, tracks vehicle state, and extends the base when a vehicle asks for more.

```ts
import mqtt, { MqttClient } from "mqtt";

type Blocking = "NONE" | "SOFT" | "HARD";

interface Action {
  actionType: string;
  actionId: string;
  blockingType: Blocking;
  actionParameters?: { key: string; value: unknown }[];
}
interface VdaNode {
  nodeId: string;
  sequenceId: number;
  released: boolean;
  nodePosition?: { x: number; y: number; theta?: number; allowedDeviationXY?: number; mapId: string };
  actions: Action[];
}
interface VdaEdge {
  edgeId: string;
  sequenceId: number;
  released: boolean;
  startNodeId: string;
  endNodeId: string;
  maxSpeed?: number;
  actions: Action[];
}
interface Order {
  orderId: string;
  orderUpdateId: number;
  nodes: VdaNode[];
  edges: VdaEdge[];
}
interface AgvState {
  orderId: string;
  orderUpdateId: number;
  lastNodeSequenceId: number;
  driving: boolean;
  newBaseRequest?: boolean;
  operatingMode: string;
  errors: { errorType: string; errorLevel: string }[];
}

/** Structural validation of the node/edge chain (2.x field names). */
export function validateOrder(o: Order): string[] {
  const problems: string[] = [];
  if (o.nodes.length !== o.edges.length + 1) problems.push("nodes must equal edges + 1");
  o.nodes.forEach((n, i) => {
    if (i > 0 && n.sequenceId !== o.nodes[i - 1].sequenceId + 2) problems.push(`node ${n.nodeId}: sequenceId gap`);
  });
  o.edges.forEach((e, i) => {
    const a = o.nodes[i], b = o.nodes[i + 1];
    if (!a || !b) return;
    if (e.sequenceId !== a.sequenceId + 1) problems.push(`edge ${e.edgeId}: sequenceId`);
    if (e.startNodeId !== a.nodeId || e.endNodeId !== b.nodeId) problems.push(`edge ${e.edgeId}: endpoints`);
  });
  // base must be a contiguous released prefix
  const all = [...o.nodes, ...o.edges].sort((x, y) => x.sequenceId - y.sequenceId);
  let seenHorizon = false;
  for (const item of all) {
    if (!item.released) seenHorizon = true;
    else if (seenHorizon) { problems.push("released item after horizon start"); break; }
  }
  return problems;
}

/** Build an update that stitches at the last base node and releases `extra` more nodes. */
export function extendBase(order: Order, extra: number): Order {
  let lastBase = -1;
  order.nodes.forEach((n, i) => { if (n.released) lastBase = i; });
  if (lastBase < 0) throw new Error("order has no released base");
  const nodes = order.nodes.slice(lastBase).map((n, i) => ({ ...n, released: i <= extra }));
  const edges = order.edges.slice(lastBase).map((e, i) => ({ ...e, released: i < extra }));
  // Keep actionIds stable across updates so the vehicle can recognize repeats.
  return { ...order, orderUpdateId: order.orderUpdateId + 1, nodes, edges };
}

export class FleetController {
  private client: MqttClient;
  private headerIds = new Map<string, number>();
  private states = new Map<string, AgvState>();
  private online = new Set<string>();
  onNewBaseRequest?: (vehicleKey: string, state: AgvState) => void;

  constructor(url: string, private iface = "uagv", private major = "v2", private version = "2.1.0") {
    this.client = mqtt.connect(url, { clientId: "master-control-1", clean: true, reconnectPeriod: 2000 });
    this.client.on("connect", () => {
      this.client.subscribe(`${iface}/${major}/+/+/state`, { qos: 0 });
      this.client.subscribe(`${iface}/${major}/+/+/connection`, { qos: 1 });
      this.client.subscribe(`${iface}/${major}/+/+/factsheet`, { qos: 0 });
    });
    this.client.on("message", (topic, payload) => this.handle(topic, payload.toString()));
  }

  private nextHeaderId(key: string, kind: string): number {
    const k = `${key}/${kind}`;
    const n = (this.headerIds.get(k) ?? 0) + 1;
    this.headerIds.set(k, n);
    return n;
  }

  private handle(topic: string, body: string): void {
    const [, , manufacturer, serial, kind] = topic.split("/");
    const key = `${manufacturer}/${serial}`;
    const msg = JSON.parse(body);
    if (kind === "connection") {
      if (msg.connectionState === "ONLINE") this.online.add(key);
      else this.online.delete(key);
    } else if (kind === "state") {
      const state = msg as AgvState;
      this.states.set(key, state);
      if (state.newBaseRequest) this.onNewBaseRequest?.(key, state);
    }
  }

  sendOrder(manufacturer: string, serial: string, order: Order): void {
    const problems = validateOrder(order);
    if (problems.length) throw new Error(`invalid order: ${problems.join("; ")}`);
    const key = `${manufacturer}/${serial}`;
    const message = {
      headerId: this.nextHeaderId(key, "order"),
      timestamp: new Date().toISOString(),
      version: this.version,
      manufacturer,
      serialNumber: serial,
      ...order,
    };
    this.client.publish(`${this.iface}/${this.major}/${key}/order`, JSON.stringify(message), { qos: 0 });
  }

  cancelOrder(manufacturer: string, serial: string): void {
    const key = `${manufacturer}/${serial}`;
    const message = {
      headerId: this.nextHeaderId(key, "instantActions"),
      timestamp: new Date().toISOString(),
      version: this.version,
      manufacturer,
      serialNumber: serial,
      actions: [{ actionType: "cancelOrder", actionId: `ia-${Date.now()}`, blockingType: "HARD" }],
    };
    this.client.publish(`${this.iface}/${this.major}/${key}/instantActions`, JSON.stringify(message), { qos: 0 });
  }
}
```

**Key Points**

- The `headerId` counter is kept per vehicle and per topic.
- State, not acknowledgements, drives progress. The controller reacts to `newBaseRequest` and `lastNodeSequenceId`.
- The sample omits persistence, reservation locking, retry timers, and v3 field mapping. A production controller needs all four.

### Broker Hardening

- Use TLS for all connections, plus per-vehicle credentials. Restrict each vehicle to its own topic subtree.
- Example Mosquitto ACL fragment:



```
# vehicle identity
user acme-agv-007
topic read  uagv/v2/AcmeRobotics/AGV-007/order
topic read  uagv/v2/AcmeRobotics/AGV-007/instantActions
topic write uagv/v2/AcmeRobotics/AGV-007/state
topic write uagv/v2/AcmeRobotics/AGV-007/visualization
topic write uagv/v2/AcmeRobotics/AGV-007/connection
topic write uagv/v2/AcmeRobotics/AGV-007/factsheet

# master control
user master-control
topic write uagv/v2/+/+/order
topic write uagv/v2/+/+/instantActions
topic read  uagv/v2/#
```

- Keep `visualization` consumers read-only.
- Rate-limit and size-limit publishers, since a misbehaving vehicle publishing at high frequency can degrade the whole broker.
- Treat the factsheet and `information` fields as untrusted input before showing them in UIs.

### Testing and Conformance

- **Schema validation**: the specification repository publishes JSON Schemas. If the schemas on GitHub differ from the document the VDA publishes, the published PDF is the valid one. Validate every inbound and outbound message in CI. [github](https://github.com/VTM1601/VDA5050)
- **Open-source building blocks**: the `vda-5050-lib` Node.js/TypeScript library and the C++ `libVDA5050++` library (an Open Logistics Foundation project) provide client and master-control building blocks. Verify which spec version each release targets.
- **Simulation**: run virtual vehicles (a simulated vehicle that publishes state and obeys orders) against the master control before touching hardware.
- **Scenario matrix**:
  - Order stitching and rejection
  - Cancel during an action
  - Broker restart and vehicle reconnect
  - Message loss and duplication
  - Mixed spec versions
  - `FATAL` error recovery
  - Blocking-type behavior
- **Interoperability review**: compare factsheets of all vendors for supported actions and `protocolLimits`. Two vehicles that both claim compliance can still differ in optional features.

### Comparison with Adjacent Standards

| Standard | Focus | Relation to VDA 5050 |
| --- | --- | --- |
| VDA 5050 | Fleet controller to vehicle (orders, state) | Subject of this item |
| OPC UA Robotics companion specs | Robot and machine information models, structured nodes | Often at the factory-integration layer, sometimes used above or beside fleet control |
| MassRobotics interoperability standard | Status reporting from AMRs to common monitoring | Lightweight, status-oriented, not order-oriented |
| Open-RMF | Open-source multi-fleet coordination framework with vendor adapters | Can sit above fleet adapters, and could use VDA 5050 on the vehicle side |
| ISO 3691-4 / ANSI R15.08 | Driverless truck and mobile robot safety | Orthogonal: safety is outside VDA 5050 |

### Common Pitfalls

- **Treating QoS 0 as reliable.** Plan for lost orders and states, and use periodic `stateRequest` and idempotent resends.
- **Long horizons with big payloads.** State messages echo the remaining route, so they grow with horizon length.
- **Releasing too late.** Vehicles stop at the end of the base. Use the lookahead heuristic and watch `newBaseRequest`.
- **Releasing too early.** Over-released bases starve other vehicles and can cause deadlocks.
- **Reusing `actionId` values.** They must be unique, and stable across updates of the same action.
- **Ignoring `allowedDeviationXY`.** A start position outside tolerance gets the order rejected.
- **Assuming all vendors support all actions.** Read the factsheet and gate dispatch on `agvActions`.
- **Mixing spec versions silently.** v2.x and v3 field names differ, so key adapters on the topic's major version and the message's `version`.
- **Skipping `headerId` handling.** Reordering and gaps are the only built-in hint of lost messages.

**Conclusion**

VDA 5050 gives a fleet one contract for dispatching and supervising heterogeneous vehicles: JSON messages over MQTT, orders as released node/edge chains, and state as the single source of truth. Its strength is the separation of concerns. The master control owns routing and traffic through release, and the vehicle owns local motion and safety. Version 3.0 extends that contract to freely navigating mobile robots with zones and path sharing, at the cost of a breaking change that fleets must plan for.

**Related Topics**

- MQTT 5 features (shared subscriptions, session expiry) for large fleet brokers
- JSON Schema validation pipelines for protocol conformance
- Multi-agent path finding and deadlock avoidance (conflict-based search, resource-allocation graphs)
- Traffic management and zone design for AMRs
- Open-RMF fleet adapters and ROS 2 bridges
- OPC UA companion specifications for robotics and intralogistics
- Map management and distribution across mixed fleets
- Functional safety for AGVs and AMRs (ISO 3691-4, ISO 13849)
- Digital twin and state-mirroring architectures for fleet control
- Simulation and virtual commissioning of VDA 5050 fleets