## AGVs and Autonomous Mobile Robots


### Overview

An **Automated Guided Vehicle (AGV)** is a driverless mobile platform that follows a fixed, infrastructure-defined path (magnetic tape, wire, painted line, reflectors, or a pre-surveyed virtual route). An **Autonomous Mobile Robot (AMR)** is a driverless mobile platform that localizes itself against a map using onboard sensors and plans its own path around obstacles. The boundary is not sharp. Many modern products combine fixed-route behavior with on-board navigation, and vendors use the terms inconsistently.

A **PLC** (Programmable Logic Controller) usually does not drive the vehicle. The vehicle has its own onboard controller and safety system, and a fleet manager (or master controller) assigns missions. The PLC integrates the mobile robot into the **surrounding machine and process**: it signals that a station is ready for pickup or delivery, controls doors, lifts, conveyors, and interlocks, and exchanges handshakes with the vehicle or fleet manager at each handover point.

Integration covers six coordinated concerns:

1. **Architecture**: which system owns missions, traffic, and station logic.
2. **Communication**: how the PLC, fleet manager, and vehicles exchange commands and status.
3. **Station handshakes**: how a load is transferred safely and unambiguously.
4. **Infrastructure interlocks**: doors, elevators, conveyors, charging, and shared zones.
5. **Safety**: vehicle safety functions, zone coordination, and application risk assessment.
6. **Lifecycle**: commissioning, diagnostics, wireless quality, cybersecurity, and maintenance.

**Key Points**

- The vehicle is its own machine with its own safety system. The PLC supervises the **interface**, not the vehicle's motion or its personnel-protection functions.
- Most field failures come from **handover ambiguity** (who owns the load, who may move) and **wireless or timing problems**, not from navigation algorithms.
- Behavior, signal names, protocols, and limits vary by vendor, model, and firmware. Treat the signal tables and code in this reference as illustrative, and confirm against the manufacturer's documentation.

### AGV versus AMR

| Attribute | AGV (classic) | AMR |
| --- | --- | --- |
| Navigation | Follows fixed guidance: magnetic tape or spots, wire, line, reflectors, or a fixed surveyed route | Localizes on a map using sensors and plans its own route |
| Obstacle handling | Stops and waits, or follows a pre-defined detour | Re-plans around obstacles within configured limits |
| Layout changes | Physical rework of guidance (tape, reflectors) | Re-map or edit the map and zones in software |
| Typical deployment effort | Higher infrastructure effort, predictable behavior | Lower infrastructure effort, behavior depends on environment |
| Traffic control | Centralized, segment-based (block) control is common | Fleet manager with zones, one-way lanes, and reservations |
| Typical payloads | Heavy loads, tuggers, unit-load carriers, forklifts | Light to heavy; carts, totes, pallets, mobile manipulators |
| Strength | Repeatable, deterministic paths in structured settings | Flexible in dynamic or changing layouts |

### Vehicle Types and Load Handling

| Type | Description | Typical use |
| --- | --- | --- |
| Unit-load carrier with roller or chain top | Transfers a pallet or tote to and from a conveyor | Station-to-station transfer |
| Lift or forklift AGV/AMR | Forks pick and place pallets | Warehouse, pallet transport |
| Tugger or tow vehicle | Pulls carts or trains | Line feeding, milk runs |
| Under-ride or cart-lifting vehicle | Drives beneath a cart and lifts it | Hospital, assembly, intralogistics |
| Platform / shelf-lifting vehicle | Carries shelves or racks | Goods-to-person picking |
| Assembly-line vehicle | Carries the product through assembly stations | Automotive and heavy assembly |
| Mobile manipulator | AMR base with a robot arm (often a cobot) | Machine tending, picking at multiple stations |
| Towing AMR with hitch | Couples to wheeled carts automatically | Flexible line supply |

### Navigation Technologies

| Technology | Principle | Strengths | Limitations (typical) |
| --- | --- | --- | --- |
| Magnetic tape or spots | Sensor follows tape; spots mark positions | Simple, robust, low cost | Fixed route; tape wear; limited flexibility |
| Inductive wire | Vehicle follows a buried wire | Very robust, precise | High installation cost; floor work |
| Optical line / color tape | Camera or sensor follows a painted line | Low cost | Floor contamination degrades it |
| Reflector-based laser navigation | Rotating laser measures bearings to mounted reflectors | High accuracy, proven in large sites | Reflectors must be installed and kept visible |
| Natural-feature (SLAM-based) laser navigation | Laser scanner matches the environment to a map | No added infrastructure | Needs stable, distinctive features; changing environments may degrade localization |
| Visual (camera-based) navigation | Cameras recognize landmarks or ceiling features | Rich information, low-cost sensors | Lighting dependence, computing load |
| Fiducial or floor-code navigation | Vehicle reads codes (for example QR or Data Matrix) on the floor | Accurate absolute reference points | Floor wear and cleanliness |
| Inertial and wheel odometry (dead reckoning) | Integrates wheel encoders and gyros | Short-term, always available | Drift; requires periodic correction |
| GNSS (outdoor) | Satellite positioning | Large outdoor areas | Poor indoors; accuracy depends on correction service |

Real vehicles **fuse** several sources (odometry, laser, floor codes, inertial sensors) to produce a pose estimate, typically with a probabilistic filter.

#### Localization Fundamentals

A planar vehicle pose is described by position and heading:

$$\mathbf{p} = \begin{bmatrix} x \\ y \\ \theta \end{bmatrix}$$

For a **differential-drive** vehicle with wheel speeds $v_L$ and $v_R$ and wheel separation $b$, the body velocity and yaw rate are:

$$v = \frac{v_R + v_L}{2}, \qquad \omega = \frac{v_R - v_L}{b}$$

and the pose is updated over a small interval $\Delta t$ (dead reckoning):

$$x_{k+1} = x_k + v \cos\theta_k \, \Delta t, \quad y_{k+1} = y_k + v \sin\theta_k \, \Delta t, \quad \theta_{k+1} = \theta_k + \omega \, \Delta t$$

Dead reckoning accumulates error without bound, so vehicles correct it with external references (laser features, reflectors, floor codes). Positioning accuracy at a station depends on the combined navigation and docking method, and must be confirmed against the vendor specification and measured on site.

**Example**

A vehicle has $b = 0.60$ m, $v_L = 0.80$ m/s, and $v_R = 1.00$ m/s.

$$v = \frac{1.00 + 0.80}{2} = 0.90 \text{ m/s}$$



$$\omega = \frac{1.00 - 0.80}{0.60} = 0.333 \text{ rad/s}$$

**Output**

The vehicle moves at 0.90 m/s while turning at about 0.333 rad/s (about 19 degrees per second), so it follows a curve of radius $v/\omega = 2.7$ m.

### System Architecture

```mermaid
flowchart TD
    A[ERP / WMS / MES] --> B[Fleet manager / master controller]
    B --> C[Vehicle 1: onboard controller and safety]
    B --> D[Vehicle 2: onboard controller and safety]
    B --> E[Vehicle N]
    F[Cell or line PLC] <--> B
    F <--> G[Station I/O: sensors, conveyors, lifts]
    F <--> H[Infrastructure: doors, elevators, chargers]
    C <-.-> F
    I[Wireless network] --- B
    I --- C
    I --- D
    J[Safety PLC / zone safety] --> G
    J --> H
```

| Layer | Responsibility |
| --- | --- |
| Enterprise (ERP, WMS, MES) | Orders, inventory, work orders |
| Fleet manager / master controller | Mission assignment, routing, traffic management, charging strategy, map and zone management |
| Vehicle onboard controller | Localization, path following, local obstacle avoidance, docking, load handling |
| Vehicle safety system | Safety-rated scanners, bumpers, emergency stop, speed and field switching |
| Cell or line PLC | Station readiness, conveyors, lifts, fixtures, doors, local sequence, interlocks |
| Safety PLC / zone safety | Safeguarding of shared areas, door and gate safety, guard-locking coordination |

#### Integration Topologies

| Topology | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| PLC to fleet manager (most common) | The PLC requests missions and reports station status to the fleet manager over a network protocol | Central traffic control; vehicle-agnostic PLC logic | Depends on the fleet manager's interface |
| PLC direct to vehicle (peer) | The PLC handshakes directly with the vehicle over wireless I/O or a fieldbus gateway | Low latency at the station; simple for one vehicle type | Wireless dependency; per-vehicle configuration |
| Hybrid | Missions via the fleet manager; load-transfer handshake directly or via local sensors | Combines central orchestration and local determinism | More interfaces to maintain |
| PLC as the mission source | The PLC generates mission requests from machine states (for example "tote full") | Process-driven transport | Needs clear ownership of the mission state |
| Hardwired station interlock | Dedicated I/O between the PLC and a station beacon or reader that identifies the vehicle | Robust fallback | Limited data |

### Communication Interfaces

| Interface | Typical use | Timing | Notes (vary by product) |
| --- | --- | --- | --- |
| Wireless discrete or fieldbus I/O gateway (for example PROFINET or EtherNet/IP over Wi-Fi) | Station handshake signals | Depends on wireless quality | Needs watchdogs; real-time guarantees are weaker than wired |
| TCP/IP sockets with vendor messages | Mission requests, status, events | Event-driven | Flexible; the PLC must frame, parse, and time out |
| REST / HTTP API | Create and monitor missions, read vehicle state | Request-response | Common for modern fleet managers; not for fast interlocks |
| MQTT | Event streams, telemetry | Asynchronous | Good for status and analytics; define quality-of-service and reconnect behavior |
| OPC UA (including the OPC UA for AutoID and robotics-related companion work, and VDA 5050-style data via gateways) | Supervisory exchange of mission and state data | Not hard real-time | Support level varies by vendor |
| VDA 5050 (MQTT-based master-to-vehicle interface standard) | Interoperability between a master control and AGVs of different vendors | Event-driven | Defines orders, instant actions, and state messages [Inference: version and feature coverage differ by vendor; verify the supported version] |
| MassRobotics interoperability standard | Status and telemetry exchange between robots and fleet systems | Event-driven | Newer and narrower than VDA 5050; support varies |
| Hardwired I/O | Station-ready, vehicle-present, safety-related interlocks (through a safety device) | Hardware-fast | Robust fallback; not scalable |

**Key Points**

- Use **wired or safety-rated paths** for anything that affects personal safety. Do not rely on Wi-Fi alone for a function whose failure creates a hazard.
- Use **handshaked, acknowledged messages** for mission and station exchange; never assume a message was delivered.
- Standardized interfaces such as VDA 5050 reduce vendor lock-in for fleet interoperability, but the PLC often interacts with the **fleet manager's API**, not with the vehicle protocol directly.

### Mission and Station Model

A **mission** is a unit of work, for example "move load from Station A to Station B". A mission typically passes through well-defined states.

```mermaid
stateDiagram-v2
    [*] --> Created
    Created --> Queued: Accepted by fleet manager
    Queued --> Assigned: Vehicle selected
    Assigned --> ToPickup: Vehicle travels
    ToPickup --> AtPickup: Arrived and docked
    AtPickup --> Loading: Handshake started
    Loading --> ToDropoff: Load confirmed
    ToDropoff --> AtDropoff: Arrived and docked
    AtDropoff --> Unloading: Handshake started
    Unloading --> Completed: Unload confirmed
    Created --> Rejected: Invalid request
    Queued --> Cancelled: Cancelled by PLC or operator
    ToPickup --> Failed: Blocked or fault
    ToDropoff --> Failed: Blocked or fault
    Loading --> Failed: Handshake timeout
    Unloading --> Failed: Handshake timeout
    Failed --> Queued: Retry policy
    Completed --> [*]
```

#### Mission Request Data (PLC to Fleet Manager)

| Field | Type | Purpose |
| --- | --- | --- |
| MissionId | UDINT | Unique identifier generated by the PLC or fleet manager |
| SourceStation | INT | Pickup location identifier |
| DestStation | INT | Delivery location identifier |
| LoadType | INT | Pallet, tote, cart type, required fork or top module |
| Priority | INT | Dispatch priority |
| Deadline (optional) | TIME or timestamp | Latest completion time |
| Execute / Cancel | BOOL | Request or abort |

#### Mission Status Data (Fleet Manager to PLC)

| Field | Type | Purpose |
| --- | --- | --- |
| MissionId | UDINT | Echo of the request |
| MissionState | INT | Enumeration of states above |
| VehicleId | INT | Assigned vehicle |
| ErrorCode | INT | Failure reason |
| ETA | INT | Estimated seconds to arrival |

**Key Points**

- The PLC or fleet manager must generate **unique mission IDs** and the status must echo them, so late or duplicated messages are detected.
- Define **who owns retry and cancellation** policy. A mission re-issued by both sides creates duplicates.
- Missions are **idempotent by ID**: receiving the same request twice must not create two vehicle trips.

### Station Handover Handshake

The point where a load changes ownership between a vehicle and a machine (conveyor, lift, fixture) is the most failure-prone interface. A **four-phase handshake** makes ownership explicit and tolerates timing differences: request, acknowledge, complete, acknowledge.

#### Load Transfer to a Conveyor Station (Delivery)

```mermaid
sequenceDiagram
    participant V as Vehicle
    participant P as Station PLC
    V->>P: ArrivedAtStation = 1 (docked)
    P->>P: Check station free and conveyor ready
    P->>V: StationReady = 1 (OK to unload)
    V->>P: Unloading = 1 (conveyor running)
    P->>P: Load detected on conveyor end sensor
    P->>V: LoadReceived = 1
    V->>P: Unloading = 0, ArrivedAtStation = 0
    P->>V: StationReady = 0, LoadReceived = 0
    V->>V: Depart
```

**Signal interpretation**

| Signal | Direction | Meaning |
| --- | --- | --- |
| ArrivedAtStation | Vehicle to PLC | Vehicle is docked at the expected pose; request to transfer |
| StationReady | PLC to vehicle | Station is clear, conveyor ready, doors/guards in the required state |
| Loading / Unloading | Vehicle to PLC | Transfer is in progress; the PLC must not alter station state |
| LoadPresent | PLC internal | Sensor confirms a load on the station |
| LoadReceived / LoadReleased | PLC to vehicle | Station confirms the load has been taken or delivered |
| Fault / Abort | Either | Handshake aborted; both sides return to a defined state |
| Heartbeat | Both | Detects wireless or controller loss |

#### Structured Text: Station Handshake Controller (Delivery Side)

**Example**

The following IEC 61131-3 Structured Text implements a station that receives a load from a vehicle. The vehicle signals are assumed to arrive from a wireless gateway or fleet-manager interface. Mapping to physical I/O or protocol fields is platform-specific.

```pascal
TYPE E_StnState :
(
    SS_IDLE := 0,
    SS_CHECK_FREE := 10,
    SS_READY := 20,
    SS_TRANSFER := 30,
    SS_CONFIRM := 40,
    SS_RELEASE := 50,
    SS_FAULT := 99
);
END_TYPE

TYPE E_StnFault :
(
    SF_NONE := 0,
    SF_STATION_BLOCKED := 1,
    SF_READY_TIMEOUT := 2,
    SF_TRANSFER_TIMEOUT := 3,
    SF_LOAD_NOT_DETECTED := 4,
    SF_COMM_LOST := 5,
    SF_VEHICLE_ABORT := 6,
    SF_RELEASE_TIMEOUT := 7
);
END_TYPE

TYPE ST_VehicleToStation :
STRUCT
    bArrived      : BOOL;    // vehicle docked, requesting transfer
    bTransferring : BOOL;    // vehicle is unloading
    bAbort        : BOOL;    // vehicle aborted the handshake
    bHeartbeat    : BOOL;
    udiMissionId  : UDINT;
END_STRUCT
END_TYPE

TYPE ST_StationToVehicle :
STRUCT
    bStationReady  : BOOL;   // OK to transfer
    bLoadReceived  : BOOL;   // load confirmed
    bFault         : BOOL;
    bHeartbeat     : BOOL;
    udiMissionId   : UDINT;  // echo
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_StationReceive
VAR_INPUT
    bEnable          : BOOL;
    bStationFree     : BOOL;   // conveyor empty and no pending load
    bConveyorReady   : BOOL;   // drive healthy, no alarm
    bAccessSafe      : BOOL;   // guards/doors in state that allows vehicle entry
    bLoadAtEnd       : BOOL;   // sensor: load detected at conveyor end
    bCommOk          : BOOL;   // from heartbeat watchdog
    tReadyTimeout    : TIME := T#30S;
    tTransferTimeout : TIME := T#60S;
    tReleaseTimeout  : TIME := T#10S;
END_VAR
VAR_IN_OUT
    stIn  : ST_VehicleToStation;
    stOut : ST_StationToVehicle;
END_VAR
VAR_OUTPUT
    bBusy        : BOOL;
    bLoadDone    : BOOL;     // one-scan pulse when a load was received
    bConveyorRun : BOOL;     // command to the station conveyor
    eState       : E_StnState := SS_IDLE;
    eFault       : E_StnFault;
END_VAR
VAR
    tonReady    : TON;
    tonTransfer : TON;
    tonRelease  : TON;
    rtLoad      : R_TRIG;
END_VAR

tonReady(IN := (eState = SS_READY), PT := tReadyTimeout);
tonTransfer(IN := (eState = SS_TRANSFER), PT := tTransferTimeout);
tonRelease(IN := (eState = SS_RELEASE), PT := tReleaseTimeout);
rtLoad(CLK := bLoadAtEnd);
bLoadDone := FALSE;

// Global supervision while a handshake is active
IF eState <> SS_IDLE AND eState <> SS_FAULT THEN
    IF NOT bCommOk THEN
        eFault := SF_COMM_LOST;
        eState := SS_FAULT;
    ELSIF stIn.bAbort THEN
        eFault := SF_VEHICLE_ABORT;
        eState := SS_FAULT;
    ELSIF NOT bConveyorReady OR NOT bAccessSafe THEN
        // Station conditions lost during the handshake
        eFault := SF_STATION_BLOCKED;
        eState := SS_FAULT;
    END_IF
END_IF

CASE eState OF

    SS_IDLE:
        stOut.bStationReady := FALSE;
        stOut.bLoadReceived := FALSE;
        stOut.bFault        := FALSE;
        bBusy := FALSE;
        bConveyorRun := FALSE;
        IF bEnable AND stIn.bArrived AND NOT stIn.bAbort THEN
            stOut.udiMissionId := stIn.udiMissionId;   // echo
            bBusy := TRUE;
            eFault := SF_NONE;
            eState := SS_CHECK_FREE;
        END_IF

    SS_CHECK_FREE:
        IF bStationFree AND bConveyorReady AND bAccessSafe AND bCommOk THEN
            eState := SS_READY;
        ELSE
            eFault := SF_STATION_BLOCKED;
            eState := SS_FAULT;
        END_IF

    SS_READY:
        // Offer the station to the vehicle; the conveyor starts on transfer request
        stOut.bStationReady := TRUE;
        IF stIn.bTransferring THEN
            bConveyorRun := TRUE;
            eState := SS_TRANSFER;
        ELSIF tonReady.Q THEN
            eFault := SF_READY_TIMEOUT;
            eState := SS_FAULT;
        END_IF

    SS_TRANSFER:
        // Wait for the load to reach the end sensor
        IF rtLoad.Q THEN
            bConveyorRun := FALSE;
            eState := SS_CONFIRM;
        ELSIF tonTransfer.Q THEN
            bConveyorRun := FALSE;
            eFault := SF_TRANSFER_TIMEOUT;
            eState := SS_FAULT;
        END_IF

    SS_CONFIRM:
        // Confirm only when the load is still present and the vehicle has stopped transferring
        IF bLoadAtEnd AND NOT stIn.bTransferring THEN
            stOut.bLoadReceived := TRUE;
            bLoadDone := TRUE;
            eState := SS_RELEASE;
        ELSIF NOT bLoadAtEnd AND NOT stIn.bTransferring THEN
            eFault := SF_LOAD_NOT_DETECTED;
            eState := SS_FAULT;
        END_IF

    SS_RELEASE:
        // Wait until the vehicle drops Arrived, then release all signals
        IF NOT stIn.bArrived THEN
            stOut.bStationReady := FALSE;
            stOut.bLoadReceived := FALSE;
            eState := SS_IDLE;
        ELSIF tonRelease.Q THEN
            stOut.bStationReady := FALSE;
            eFault := SF_RELEASE_TIMEOUT;
            eState := SS_FAULT;
        END_IF

    SS_FAULT:
        bConveyorRun        := FALSE;
        stOut.bStationReady := FALSE;
        stOut.bFault        := TRUE;
        bBusy               := FALSE;
        // Recovery: vehicle has left and the supervising logic has acknowledged
        IF NOT stIn.bArrived AND NOT stIn.bTransferring AND NOT bEnable THEN
            stOut.bFault := FALSE;
            eState := SS_IDLE;
        END_IF

END_CASE
```

```pascal
FUNCTION_BLOCK FB_AmrHeartbeat
VAR_INPUT
    bPeerHeartbeat : BOOL;
    tToggle  : TIME := T#500MS;
    tTimeout : TIME := T#3S;
END_VAR
VAR_OUTPUT
    bHeartbeat : BOOL;
    bCommOk    : BOOL;
END_VAR
VAR
    tonToggle : TON;
    tonWatch  : TON;
    bPrev     : BOOL;
    bChanged  : BOOL;
END_VAR

// Generate a toggling heartbeat
tonToggle(IN := NOT tonToggle.Q, PT := tToggle);
IF tonToggle.Q THEN
    bHeartbeat := NOT bHeartbeat;
END_IF

// Watchdog: the peer heartbeat must change at least once per tTimeout
bChanged := (bPeerHeartbeat <> bPrev);
bPrev    := bPeerHeartbeat;
tonWatch(IN := NOT bChanged, PT := tTimeout);
bCommOk := NOT tonWatch.Q;
```

**Key Points**

- The conveyor **starts only after** the vehicle asks to transfer and the station has declared itself ready, so a vehicle that has not yet docked never feeds a running conveyor.
- `bLoadReceived` is asserted only when the **load sensor confirms presence** and the vehicle has stopped transferring.
- Both sides **release** signals only after the partner has released its own, which prevents a stale "ready" from authorizing the next vehicle.
- A **fault** drops `StationReady` so a vehicle cannot continue to unload into a station that has lost its conditions [Inference: the safest recovery policy (retry, divert, call an operator) depends on the process and the hazard analysis].
- Mission ID echo lets the station and fleet manager detect that a handshake belongs to the expected mission.

### Fleet Manager Interface Pattern

When the PLC talks to a fleet manager, a **request-and-confirm** pattern over a message interface is typical. Structured Text below shows a mission requester that sends a mission once, tracks the state, and handles timeouts. The message transport (TCP, REST, or MQTT function blocks) is platform-specific, so the interface is expressed through input and output structures that a communication layer maps.

**Example**

```pascal
TYPE E_MissionState :
(
    MS_NONE := 0,
    MS_QUEUED := 1,
    MS_ASSIGNED := 2,
    MS_TO_PICKUP := 3,
    MS_AT_PICKUP := 4,
    MS_TO_DROPOFF := 5,
    MS_AT_DROPOFF := 6,
    MS_COMPLETED := 7,
    MS_FAILED := 8,
    MS_CANCELLED := 9,
    MS_REJECTED := 10
);
END_TYPE

TYPE E_ReqErr :
(
    RQ_NONE := 0,
    RQ_NO_CONFIRM := 1,
    RQ_REJECTED := 2,
    RQ_MISSION_FAILED := 3,
    RQ_MISSION_TIMEOUT := 4,
    RQ_ID_MISMATCH := 5,
    RQ_COMM_LOST := 6
);
END_TYPE

TYPE ST_MissionReq :
STRUCT
    bSend         : BOOL;      // level: request present and to be sent
    bCancel       : BOOL;
    udiMissionId  : UDINT;
    iSource       : INT;
    iDest         : INT;
    iLoadType     : INT;
    iPriority     : INT;
END_STRUCT
END_TYPE

TYPE ST_MissionSts :
STRUCT
    bConfirmed    : BOOL;      // fleet manager accepted the request
    udiMissionId  : UDINT;     // echo
    eState        : E_MissionState;
    iVehicleId    : INT;
    iErrorCode    : INT;
    iEtaSec       : INT;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_MissionRequester
VAR_INPUT
    bExecute        : BOOL;
    udiMissionId    : UDINT;
    iSource         : INT;
    iDest           : INT;
    iLoadType       : INT;
    iPriority       : INT;
    bCommOk         : BOOL;
    tConfirmTimeout : TIME := T#5S;
    tMissionTimeout : TIME := T#10M;
END_VAR
VAR_IN_OUT
    stReq : ST_MissionReq;
    stSts : ST_MissionSts;
END_VAR
VAR_OUTPUT
    bBusy      : BOOL;
    bDone      : BOOL;
    bError     : BOOL;
    eError     : E_ReqErr;
    eState     : E_MissionState;
    iVehicleId : INT;
END_VAR
VAR
    iStep       : INT := 0;
    rtExec      : R_TRIG;
    tonConfirm  : TON;
    tonMission  : TON;
END_VAR

rtExec(CLK := bExecute);
tonConfirm(IN := (iStep = 20), PT := tConfirmTimeout);
tonMission(IN := (iStep = 30), PT := tMissionTimeout);

// Release the block after Execute drops following completion or error
IF NOT bExecute AND (iStep = 90 OR iStep = 99) THEN
    bDone  := FALSE;
    bError := FALSE;
    eError := RQ_NONE;
    stReq.bSend   := FALSE;
    stReq.bCancel := FALSE;
    iStep  := 0;
END_IF

// Communication supervision while a mission is being tracked
IF bBusy AND NOT bCommOk THEN
    // The mission may still be running in the fleet manager; report and let the caller decide
    eError := RQ_COMM_LOST;
    bError := TRUE;
    bBusy  := FALSE;
    iStep  := 99;
END_IF

CASE iStep OF

    0:  // Idle
        IF rtExec.Q THEN
            bDone := FALSE; bError := FALSE; eError := RQ_NONE;
            // Write data first; the send flag follows in a later scan
            stReq.udiMissionId := udiMissionId;
            stReq.iSource      := iSource;
            stReq.iDest        := iDest;
            stReq.iLoadType    := iLoadType;
            stReq.iPriority    := iPriority;
            bBusy := TRUE;
            iStep := 10;
        END_IF

    10: // Send the request
        stReq.bSend := TRUE;
        iStep := 20;

    20: // Wait for confirmation that echoes this mission ID
        IF stSts.bConfirmed AND (stSts.udiMissionId = udiMissionId) THEN
            IF stSts.eState = MS_REJECTED THEN
                eError := RQ_REJECTED;
                bError := TRUE;
                bBusy  := FALSE;
                stReq.bSend := FALSE;
                iStep  := 99;
            ELSE
                stReq.bSend := FALSE;    // request accepted; stop sending
                iStep := 30;
            END_IF
        ELSIF stSts.bConfirmed THEN
            eError := RQ_ID_MISMATCH;
            bError := TRUE;
            bBusy  := FALSE;
            stReq.bSend := FALSE;
            iStep  := 99;
        ELSIF tonConfirm.Q THEN
            eError := RQ_NO_CONFIRM;
            bError := TRUE;
            bBusy  := FALSE;
            stReq.bSend := FALSE;
            iStep  := 99;
        END_IF

    30: // Track the mission to completion
        eState     := stSts.eState;
        iVehicleId := stSts.iVehicleId;
        IF stSts.udiMissionId <> udiMissionId THEN
            ; // ignore status for other missions
        ELSIF stSts.eState = MS_COMPLETED THEN
            bDone := TRUE;
            bBusy := FALSE;
            iStep := 90;
        ELSIF stSts.eState = MS_FAILED OR stSts.eState = MS_CANCELLED THEN
            eError := RQ_MISSION_FAILED;
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        ELSIF tonMission.Q THEN
            // Overall supervision; whether to cancel is a caller policy
            eError := RQ_MISSION_TIMEOUT;
            bError := TRUE;
            bBusy  := FALSE;
            iStep  := 99;
        END_IF

    90: ;  // Done: wait for Execute to drop
    99: ;  // Error: wait for Execute to drop; cancellation handled by the caller

END_CASE
```

**Key Points**

- The block sends the request **once**, waits for a confirmation echoing the mission ID, and then stops sending. Repeating a request on every scan risks duplicate missions.
- A communication loss does not prove the mission stopped. The fleet manager may still execute it. The caller must reconcile mission state after the link returns (for example by querying by mission ID) [Inference: reconciliation methods depend on the fleet manager's API].
- The timeout is a **supervision** value, not a cancellation. Cancellation is a deliberate action by the caller.

### Infrastructure Integration

#### Automatic Doors, Gates, and Rolling Shutters

| Concern | Practice |
| --- | --- |
| Door request | The vehicle or fleet manager requests opening before arrival; the PLC opens and confirms |
| Confirmation | PLC returns "door fully open and safe" from a position sensor, not merely "open command issued" |
| Vehicle clearance | The door stays open until the vehicle reports clear of the doorway (or a sensor confirms it) |
| Fire doors and compartmentation | Fire and smoke rules take precedence; the vehicle must handle a door that closes or fails to open |
| Safety | Guard devices on powered doors are part of the door's own safety design; the PLC handshake does not replace them |
| Fallback | If a door fails to open, the vehicle holds or reroutes; define time-outs and alarms |

#### Elevators

- Integrate through the elevator controller's certified interface, or an installer-supplied vehicle interface, rather than driving the elevator's safety circuits.
- Handshake: call elevator, door open at floor, vehicle enters, vehicle in position confirmation, floor selection, travel, door open at destination, vehicle exits.
- Define occupancy rules: whether people may share the car with a vehicle is a risk assessment decision.
- Track the **floor and map change**: the vehicle must load the correct map for each floor before leaving the car.

#### Conveyors and Lifts

- Match **speed, height, and stop positions** between vehicle top module and station conveyor. Verify with a measured sample, not from drawings alone.
- Confirm **load presence at both ends** (vehicle and station sensors) before releasing ownership.
- Provide **jam and overhang detection** so a partly transferred load does not start vehicle motion.

#### Charging

| Strategy | Description | Considerations |
| --- | --- | --- |
| Opportunity charging | Short charges at stations or queues during the shift | Higher availability; contacts or inductive pads at stations |
| Dedicated charging station | Vehicle returns when the battery is low | Simple; reduces fleet availability if not scheduled |
| Battery swap | Replace a depleted battery with a charged one | Fast turnaround; handling and safety procedures |
| Inductive (wireless) charging | Charge via a floor or station pad | Alignment and efficiency considerations |

A simple **energy and availability estimate** helps size the fleet.

Battery run time at average power draw $P_{avg}$ with usable capacity $E_{use}$:

$$t_{run} = \frac{E_{use}}{P_{avg}}$$

Usable capacity accounts for depth-of-discharge limits and aging, for example $E_{use} = E_{nom} \cdot DoD \cdot SoH$, where $DoD$ is the allowed depth of discharge and $SoH$ is the state of health.

**Example**

$E_{nom} = 2.4$ kWh, $DoD = 0.8$, $SoH = 0.9$, $P_{avg} = 0.45$ kW.

$$E_{use} = 2.4 \cdot 0.8 \cdot 0.9 = 1.728 \text{ kWh}$$



$$t_{run} = \frac{1.728}{0.45} \approx 3.84 \text{ h}$$

**Output**

The vehicle runs about 3.8 hours between charges under these assumptions. Real consumption varies with load, floor, speed, acceleration, and temperature, and must be measured on site.

#### Interface to Machine Tools and Cells

For machine tending or workcell loading, the PLC at the machine acts as the **station owner**:

- Confirms the fixture or pallet position is empty or occupied.
- Closes or opens the machine door and confirms state.
- Releases the vehicle only after the load is detected as seated.
- Starts the machine cycle only after the vehicle has retreated beyond a defined clear zone.

### Fleet Sizing and Throughput

The number of vehicles needed depends on the required transport rate, cycle time, and availability.

Cycle time for one mission:

$$T_{cycle} = T_{travel,empty} + T_{load} + T_{travel,loaded} + T_{unload} + T_{wait}$$

where $T_{wait}$ includes traffic delays, queueing, door and elevator waits, and handshake overhead.

Number of vehicles for a mission rate $\lambda$ (missions per hour):

$$N = \left\lceil \frac{\lambda \cdot T_{cycle}}{3600 \cdot \eta} \right\rceil$$

where $T_{cycle}$ is in seconds and $\eta$ is the **vehicle availability factor** (the fraction of time a vehicle is available for missions after charging, maintenance, and idle gaps).

**Example**

Required rate $\lambda = 60$ missions per hour, with $T_{travel,empty} = 40$ s, $T_{load} = 20$ s, $T_{travel,loaded} = 50$ s, $T_{unload} = 20$ s, $T_{wait} = 20$ s, and availability $\eta = 0.80$.

$$T_{cycle} = 40 + 20 + 50 + 20 + 20 = 150 \text{ s}$$



$$N = \left\lceil \frac{60 \cdot 150}{3600 \cdot 0.80} \right\rceil = \left\lceil \frac{9000}{2880} \right\rceil = \lceil 3.125 \rceil = 4$$

**Output**

Four vehicles are needed under these assumptions. Congestion at shared points can reduce the effective rate as fleet size grows, so simulation or a pilot is recommended for dense layouts [Inference: the scaling of congestion with fleet size is layout-dependent].

#### Travel Time Estimate

For travel distance $d$, maximum speed $v_{max}$, and acceleration/deceleration $a$, the trapezoidal profile time is:

$$T = \frac{d}{v_{max}} + \frac{v_{max}}{a} \quad \text{if } d \ge \frac{v_{max}^2}{a}$$



$$T = 2\sqrt{\frac{d}{a}} \quad \text{if } d < \frac{v_{max}^2}{a}$$

**Example**

$d = 30$ m, $v_{max} = 1.2$ m/s, $a = 0.4$ m/s².

$$\frac{v_{max}^2}{a} = \frac{1.44}{0.4} = 3.6 \text{ m} \le 30 \text{ m}$$



$$T = \frac{30}{1.2} + \frac{1.2}{0.4} = 25 + 3 = 28 \text{ s}$$

**Output**

The ideal travel time is 28 s. Real runs are longer because of slow zones near people, turns, docking, and traffic.

### Traffic Management

| Concept | Description |
| --- | --- |
| Zones and reservations | The fleet manager grants exclusive access to a segment or intersection; other vehicles wait |
| One-way lanes | Reduce head-on conflicts in narrow aisles |
| Speed zones | Limit speed near people, doors, or sensitive equipment |
| Priority rules | Loaded vehicles or high-priority missions pass first |
| Deadlock detection | Detect circular waits (vehicles each blocking the other) and resolve by reroute or yield |
| Parking and staging | Defined idle locations to keep aisles clear |
| Dynamic obstacle response | Local avoidance by the vehicle within its configured limits |

**Key Points**

- Traffic and deadlock handling live in the **fleet manager** and vehicle controllers. The PLC contributes **zone occupancy information** (for example "crossing occupied by a forklift") when the PLC owns equipment in a shared area.
- A PLC-controlled crossing (for example a conveyor crossing a vehicle lane) should be treated as a **reserved resource** with explicit request, grant, and release signals.

#### Shared Crossing Example (PLC-Owned Resource)

```mermaid
sequenceDiagram
    participant V as Vehicle / Fleet manager
    participant P as PLC (crossing owner)
    V->>P: RequestCrossing = 1
    P->>P: Stop conveyor, confirm lane clear, lock guard
    P->>V: GrantCrossing = 1
    V->>V: Traverse crossing
    V->>P: ClearOfCrossing = 1
    P->>P: Release lock, resume conveyor
    P->>V: GrantCrossing = 0
    V->>P: RequestCrossing = 0, ClearOfCrossing = 0
```

### Safety Integration

#### Responsibility Split

| Safety function | Typical owner |
| --- | --- |
| Personnel detection around the vehicle (safety laser scanner fields) | Vehicle safety controller |
| Vehicle emergency stop and bumper | Vehicle safety controller |
| Speed limiting and field switching | Vehicle safety controller |
| Safe stop on load-handling hazards (lift, fork, conveyor top) | Vehicle safety controller |
| Safeguarding of fixed machines at stations (guards, light curtains, interlocks) | Machine or cell safety PLC |
| Safeguarding of crossings, doors, and gates in shared zones | Cell or building safety system |
| Fleet-wide emergency stop (wireless or wired) | Safety-rated system per risk assessment |

Standard PLC logic **must not** be the only means of stopping a vehicle or protecting a person.

#### Standards (Overview)

| Standard | Relevance |
| --- | --- |
| ISO 3691-4 | Safety requirements and verification for driverless industrial trucks and their systems |
| ANSI/RIA R15.08 | Safety standard for industrial mobile robots (North America) |
| ISO 13849-1 and IEC 62061 | Functional safety design of safety-related control functions |
| ISO 12100 | Risk assessment and risk reduction |
| ISO 13855 and ISO 13857 | Positioning of protective devices and safety distances |
| IEC 60204-1 | Electrical equipment of machines, including emergency stop |
| IEC 62443 | Industrial cybersecurity |
| IEC 61496 | Electro-sensitive protective equipment (light curtains, scanners) |
| IEC 60825-1 / IEC 62471 | Laser and photobiological safety for sensors |

Confirm the editions and regional requirements applicable to your project and jurisdiction. Conformity is established for the **complete application** (vehicle, load, route, stations, and operating rules), not for the vehicle alone.

#### Protective Field Sizing

A vehicle's safety scanner uses a protective field whose depth must cover the **stopping distance** plus uncertainties. A simplified form is:

$$S = v \cdot (T_{r} + T_{s}) + \frac{v^2}{2a} + Z_{d} + Z_{r} + C$$

where $v$ is vehicle speed, $T_r$ is the safety system reaction time, $T_s$ is the brake and drive response time, $a$ is the achievable deceleration (conservative, including load and floor conditions), $Z_d$ is the sensor measurement tolerance, $Z_r$ is the reflectivity or measurement uncertainty term, and $C$ is the additional distance for intrusion or body-part reach as required by the applicable standard.

**Example**

Illustrative values only (not for design use): $v = 1.5$ m/s, $T_r = 0.10$ s, $T_s = 0.15$ s, $a = 1.0$ m/s², $Z_d = 0.10$ m, $Z_r = 0.05$ m, $C = 0.20$ m.

$$S = 1.5 \cdot (0.10 + 0.15) + \frac{1.5^2}{2 \cdot 1.0} + 0.10 + 0.05 + 0.20$$



$$S = 0.375 + 1.125 + 0.35 = 1.85 \text{ m}$$

**Output**

The protective field must reach at least about 1.85 m ahead of the vehicle under these assumptions. Real values come from measured stopping data, the scanner's certified specification, and the standard edition in use. Vehicles typically switch to shorter fields at lower speed or in confined areas, which is why **speed-dependent field switching** is a safety-rated function.

**Key Points**

- Stopping distance grows with the **square of speed**, so reducing speed in shared zones reduces the required protective field quickly.
- Load, floor friction, ramp slope, and battery condition change the stopping distance. Validate with the heaviest load and worst-case floor [Inference: the worst-case combination is application-specific].
- Loads that extend past the vehicle outline (overhang, tall racks, forks) can leave the scanner blind to hazards. Treat load geometry as part of the risk assessment.

#### Zone Coordination Between PLC and Vehicle

| Zone | Condition | PLC action | Vehicle action |
| --- | --- | --- | --- |
| Station approach | Station not ready | Hold `StationReady = 0` | Hold at the approach point |
| Station active | Vehicle docked and transferring | Keep guards, conveyors, and robots in a safe state | Transfer with reduced speed |
| Shared machine area | Machine in automatic | Interlock access via safety-rated devices | Remain outside until granted |
| Pedestrian crossing | People detected or crossing active | Safety system signals a restricted speed or stop | Reduce speed or stop |
| Maintenance | Station in manual or lockout | Declare the station out of service | Reroute or wait |

### Wireless Network Design

Wireless quality determines the reliability of fleet communication and direct handshakes.

| Topic | Practice |
| --- | --- |
| Site survey | Perform a survey (coverage, interference, roaming) before commissioning, and re-survey after layout changes |
| Roaming | Use fast-roaming mechanisms (for example 802.11r/k/v, if supported by clients and access points) and validate handoff times on the vehicle's actual route |
| Channel planning | Avoid co-channel interference; consider 5 GHz or 6 GHz bands where supported, noting shorter range |
| Dedicated SSID or VLAN | Separate vehicle traffic from guest and office traffic |
| Quality of service | Prioritize control traffic |
| Coverage in elevators, metal racks, and cold storage | Needs special attention; steel shelving and doors attenuate signals |
| Private 5G | An option for large sites; verify vehicle support and latency [Inference: suitability depends on vendor support and coverage design] |
| Fallback behavior | Define what the vehicle does when the link is lost: continue the current mission, stop safely, or return |

**Link-loss tolerance.** A heartbeat watchdog of $T_{wd}$ and a vehicle speed $v$ means the vehicle may travel up to:

$$d_{blind} = v \cdot T_{wd}$$

before the PLC detects the loss.

**Example**

$v = 1.5$ m/s and $T_{wd} = 3$ s.

$$d_{blind} = 1.5 \cdot 3 = 4.5 \text{ m}$$

**Output**

A vehicle can move 4.5 m before the watchdog reports link loss. Wireless loss therefore must **never** be the mechanism that protects people. Safety functions run on the vehicle's own safety system, and the PLC watchdog supports process-level recovery.

### Process Data Layout (Illustrative Direct Handshake)

When a direct signal exchange is used between the PLC and the vehicle (through a gateway or wireless I/O), a small fixed layout is typical.

Vehicle to PLC (inputs):

| Offset | Type | Signal | Notes |
| --- | --- | --- | --- |
| 0.0 | BOOL | Arrived | Docked at the station |
| 0.1 | BOOL | Transferring | Load transfer in progress |
| 0.2 | BOOL | Abort | Vehicle aborted the handshake |
| 0.3 | BOOL | Heartbeat | Toggled by the vehicle |
| 0.4 | BOOL | LoadOnBoard | Vehicle load sensor |
| 0.5 | BOOL | Charging | Vehicle is at a charging position |
| 2 to 5 | UDINT | MissionId | Active mission |
| 6 to 7 | INT | VehicleId | Vehicle identifier |
| 8 to 9 | INT | BatteryPercent | State of charge |
| 10 to 11 | INT | ErrorCode | Vehicle diagnostic |

PLC to vehicle (outputs):

| Offset | Type | Signal | Notes |
| --- | --- | --- | --- |
| 0.0 | BOOL | StationReady | OK to transfer |
| 0.1 | BOOL | LoadReceived | Load confirmed at the station |
| 0.2 | BOOL | LoadAvailable | Load ready for pickup |
| 0.3 | BOOL | Heartbeat | Toggled by the PLC |
| 0.4 | BOOL | StationFault | Station not usable |
| 0.5 | BOOL | StationOutOfService | Maintenance or lockout |
| 2 to 5 | UDINT | MissionIdEcho | Mirror of the active mission |

**Key Points**

- Use **scaled integers and fixed-size types**; avoid free-form strings in cyclic data.
- Keep status and control **separate** from safety-rated signals. Safety signals use a certified safety path.
- Define the **default state** on link loss (outputs hold or reset) and confirm that the vehicle interprets it as "not ready".

### Mobile Manipulators

A **mobile manipulator** combines an AMR base with a robot arm. It performs machine tending, picking, or inspection at several stations.

| Topic | Integration practice |
| --- | --- |
| Positioning accuracy | The vehicle docking accuracy is usually lower than a fixed robot's repeatability, so the arm typically uses **vision or fiducials at each station** to correct the pose |
| Frame handling | Define the station frame, vehicle frame, and robot base frame; document the transformations |
| Safety | The vehicle and the arm each have safety functions; the combined system needs an overall risk assessment, because arm motion changes the reachable hazard area |
| Handshake | Vehicle arrival, arm release for work, work complete, arm in travel pose, vehicle release to depart |
| Travel pose | The arm must return to a defined safe travel pose before the base moves |
| Power and payload | Arm payload and motion change vehicle stability and stopping distance |
| Station signals | Machine door, part ready, cycle complete, program select, exchanged with the station PLC |

A common correction applies the vision-measured offset between the **expected** and **observed** station pose to the arm's taught path. For the planar case:

$$\Delta \mathbf{p} = \mathbf{p}_{observed} - \mathbf{p}_{taught}$$

where $\mathbf{p}$ is $(x, y, \theta)$ of the station fiducial in the robot frame. Rotate the offset about the work point rather than the frame origin when the work point lies away from the fiducial.

### Diagnostics and Fault Handling

| Mechanism | Purpose |
| --- | --- |
| Bidirectional heartbeat | Detect loss of the vehicle, fleet manager, or PLC |
| Mission and handshake timeouts | Detect stuck states |
| Mission and event log | Reconstruct events after a fault (with timestamps) |
| Error code mapping | Translate vehicle and fleet error codes into operator-readable alarms |
| Station availability flags | Show whether each station is usable, blocked, or in maintenance |
| Wireless metrics | Signal strength, roaming events, packet loss on vehicle links |
| Battery and charging data | State of charge, charge cycles, health trend |
| Localization quality | Confidence value from the vehicle; falling values warn of an environment change |
| Utilization and blockage statistics | Idle time, waiting time, blocked time per zone |

**Common recovery cases**

| Situation | Typical policy (define per site) |
| --- | --- |
| Vehicle stopped by an obstacle in the path | Wait, retry, reroute, then alert if the delay exceeds a limit |
| Handshake timeout at a station | Return signals to the idle state, mark the mission failed, alert; the load state must be verified by sensors before retry |
| Link lost during a transfer | Vehicle and station both stop transfer and hold; verify load position before continuing |
| Vehicle lost localization | Vehicle stops and requests assistance; the operator or recovery procedure re-localizes it |
| Station fault while a vehicle waits | Fleet manager reroutes the mission or holds the vehicle at a defined waiting point |
| Battery critical | Vehicle completes or aborts the current action safely and proceeds to charge |

### Commissioning Workflow

1. **Risk assessment first.** Identify routes, shared zones, load hazards, pedestrian interaction, and operating modes.
2. **Define the interface specification.** Signals, ownership, handshake sequence, timeouts, default states, and station naming in a written document.
3. **Site survey and map.** Map the environment (for AMRs), define zones, speed limits, one-way lanes, and parking positions; perform the wireless survey.
4. **Network configuration.** Addressing, VLANs, access point settings, and fleet manager connectivity.
5. **Process image or API verification.** Force every signal in both directions; verify byte order, mission ID echo, and defaults on link loss.
6. **Station tests.** Verify docking accuracy, load transfer height and alignment, and sensor confirmation at each station.
7. **Handshake tests.** Normal operation, then fault injection: abort mid-transfer, wireless drop, station fault, wrong mission ID, duplicate request.
8. **Infrastructure tests.** Doors, elevators, charging, and crossings, with failure conditions (door fails to open, elevator out of service).
9. **Safety function verification.** Scanner fields at each speed and load, emergency stops, field switching, load overhang cases, and safeguarding of shared zones.
10. **Throughput trial.** Run at the target mission rate, measure cycle times, waiting times, and utilization; compare with the sizing estimate.
11. **Restart and recovery tests.** PLC stop and start, fleet manager restart, vehicle power cycle, and power loss, ensuring a defined state each time.
12. **Document and back up.** Map files, zone definitions, fleet configuration, PLC code, safety validation records, and the interface specification.

### Validation Test Plan

| Test | Method | Acceptance (example, project specific) |
| --- | --- | --- |
| Docking repeatability | Repeated arrivals at each station, measured offset | Within the station's tolerance with margin |
| Handshake integrity | Fault injection across all phases | Defined state reached; no load drop or collision |
| Mission duplication | Send the same mission ID repeatedly | One trip only |
| Link-loss behavior | Disable the wireless link during a transfer | Safe hold; recovery without manual file edits |
| Door and elevator failure | Fail the door or elevator on purpose | Vehicle holds or reroutes; alarms raised |
| Safety fields | Measure stopping distance at each speed and load | Fields cover the measured distance with margin |
| Throughput | Run at the maximum mission rate | Cycle time and queue lengths within limits |
| Charging | Run until the battery trigger | Vehicle charges and resumes without intervention |
| Localization robustness | Move objects, change the environment, vary lighting | Vehicle localizes or stops safely |
| Restart | Restart each subsystem in turn | Defined state; no unintended motion |

### Cybersecurity

- Segment vehicle, fleet manager, and control networks; use firewalls between them.
- Disable unused services; change default credentials; use authenticated and encrypted channels (for example TLS for MQTT or HTTPS APIs, and secured OPC UA).
- Restrict who can **change maps, zones, speed limits, and safety parameters**; log all changes. A modified map or zone can alter vehicle behavior in ways that affect safety.
- Protect the wireless network with strong authentication and certificate-based methods where supported.
- Apply a defined patch and backup procedure. Firmware updates can change navigation and handshake behavior, so re-test after updates.
- Follow IEC 62443 for zones and conduits between the fleet, control, and enterprise networks.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the PLC as responsible for vehicle safety | Unsafe system or non-compliant design | Keep personnel protection in the vehicle's and the cell's safety systems |
| Level-triggered station signals with no handshake | Load dropped or double transfer | Use a four-phase handshake with ownership rules |
| No mission ID | Duplicated or mismatched missions | Unique IDs echoed in every status message |
| Relying on Wi-Fi for a hazard-related interlock | Hazard on link loss | Use wired or safety-rated paths |
| Station declared ready before conditions are confirmed | Vehicle unloads into an occupied or unsafe station | Compute readiness from sensors and safe states |
| Vehicle departs before load ownership is confirmed | Load left half transferred | Confirm load presence on both sides before release |
| Ignoring the load geometry in the safety design | Blind zones, collisions | Include the load in the risk assessment and scanner field design |
| No defined behavior on link loss | Inconsistent recovery | Specify and test hold, continue, or return behavior |
| Fleet sizing from ideal travel time only | Throughput shortfall | Include waiting, charging, and congestion; simulate or pilot |
| Door or elevator signals that report "commanded" instead of "confirmed" | Vehicle collides with a closed door | Use position-sensor confirmation |
| Map or zone edits without change control | Unexpected behavior | Version and approve changes; re-validate affected areas |
| No re-survey after layout changes | Coverage gaps and roaming failures | Re-survey after racking or layout changes |
| Both PLC and fleet manager retrying a mission | Duplicate trips | Assign a single owner for retry policy |

### Conclusion

Integrating AGVs and AMRs with PLCs is the engineering of **clear ownership and reliable handovers**. The vehicle navigates and protects people through its own safety system, the fleet manager orchestrates missions and traffic, and the PLC owns the stations, conveyors, doors, and process conditions around them. Dependable systems use unique mission IDs, four-phase station handshakes with sensor-confirmed load transfer, heartbeat supervision, wireless networks designed and surveyed for the route, explicit zone and crossing reservations, and safety functions that never depend on a wireless link or on standard PLC logic. Quantitative checks (fleet size, travel and cycle time, battery run time, protective field length, and blind distance on link loss) make the design verifiable, and fault-injection testing confirms it behaves as intended. Behavior, interfaces, and standards editions vary by vendor, product, and jurisdiction, so confirm specifics against current documentation and validate on the actual site.

**Related Topics**

- VDA 5050 interface for AGV and AMR interoperability
- Fleet management, traffic control, and deadlock resolution
- SLAM, sensor fusion, and localization for mobile robots
- Safety laser scanners, field switching, and ISO 3691-4 validation
- ANSI/RIA R15.08 industrial mobile robot safety
- Mobile manipulator integration and vision-based station correction
- Industrial wireless design, roaming, and private 5G
- Battery systems, charging infrastructure, and energy management
- Elevator, door, and building-system integration
- Warehouse management and MES integration for intralogistics
- Simulation and digital twins for fleet sizing
- Industrial network segmentation and IEC 62443 security