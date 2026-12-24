## Coordinating Robots and PLCs in a Work Cell


### Overview

A **robotic work cell** is a bounded production area in which one or more industrial robots, a PLC, safety devices, and peripheral equipment (conveyors, feeders, fixtures, vision systems, tooling, and process equipment) operate together to perform a defined manufacturing task. **Coordination** is the disciplined division of authority, sequencing, data exchange, and fault handling between the PLC (the cell master) and the robot controller(s) so that the cell behaves as one predictable machine.

**Key Points**

- The PLC typically owns **cell-level sequencing, mode management, interlocks, peripherals, recipes, operator interaction, and alarm handling**. The robot controller owns **kinematics, trajectory generation, servo control, and execution of motion programs**.
- Coordination rests on four pillars: **clear ownership** (who controls what), **explicit state machines**, **handshaked communication with timeouts**, and **independent safety**.
- A well-coordinated cell is deterministic in its sequence, diagnosable when it stops, and recoverable after any interruption without manual guesswork.
- Behavior, signal names, and start conditions differ between robot brands and firmware versions. Verify against vendor documentation.
- Safety functions (emergency stop, safeguarding, safe speed, safe zones) are implemented in certified safety systems, not through standard data bits.

---

### Cell Architecture

```mermaid
flowchart TB
    subgraph Sup["Supervisory"]
        MES[MES / SCADA / Edge]
    end
    subgraph Ctl["Cell Control"]
        PLC[PLC: Cell Master<br/>Sequencing, Modes, Alarms, Recipes]
        HMI[HMI / Operator Panel]
        SAFE[Safety PLC / Safety Relay<br/>E-Stop, Guards, Light Curtains, Zones]
    end
    subgraph Rob["Robots"]
        R1[Robot 1 Controller]
        R2[Robot 2 Controller]
    end
    subgraph Per["Peripherals"]
        CONV[Conveyors / Feeders]
        FIX[Fixtures / Clamps]
        VIS[Vision System]
        PROC[Process Equipment<br/>Welder, Dispenser, Press, CNC]
        GRIP[Tooling / Grippers]
    end
    MES <--> PLC
    HMI <--> PLC
    PLC <-->|Fieldbus: cyclic + acyclic| R1
    PLC <-->|Fieldbus: cyclic + acyclic| R2
    PLC <--> CONV
    PLC <--> FIX
    PLC <--> PROC
    VIS -->|Results| PLC
    SAFE <-->|Safety I/O or safety protocol| R1
    SAFE <-->|Safety I/O or safety protocol| R2
    SAFE <--> PLC
    R1 --> GRIP
```

#### Roles and Responsibilities

| Function | PLC | Robot Controller |
| --- | --- | --- |
| Cell modes (auto, manual, setup, maintenance) | Owns and distributes | Follows; reports actual mode |
| Sequence of operations | Owns cell-level sequence | Executes commanded jobs |
| Motion and kinematics | None | Owns |
| Peripheral devices (conveyors, clamps, feeders) | Owns | Receives status signals |
| Gripper or tool actuation | One designated owner (document it) | One designated owner (document it) |
| Shared-zone arbitration | Arbitrates and grants | Requests and releases |
| Recipes and part data | Owns, sends indices and parameters | Holds taught positions and patterns |
| Alarm management and HMI | Owns cell alarms | Reports fault codes |
| Safety | Coordinates with safety PLC | Safety controller and safe motion monitoring |
| Production data and traceability | Owns and reports upward | Supplies cycle and fault data |

---

### Coordination Models

| Model | Description | Best Fit | Trade-offs |
| --- | --- | --- | --- |
| PLC-centric (job dispatch) | PLC selects and starts robot jobs, robot returns done or fault | Most discrete cells, multi-station machines | Clear authority; requires a well-defined job catalog |
| Robot-centric | Robot program is the master; PLC serves peripherals on request | Simple, robot-dominant cells | Harder to scale; cell logic hidden in robot code |
| Peer coordination | Both exchange state and negotiate (produced/consumed tags, OPC UA) | Multi-robot lines, distributed cells | More complex ownership and testing |
| PLC-integrated motion | Robot kinematics runs inside the PLC runtime | Delta, SCARA, gantry, tightly synchronized machines | Requires robotics function libraries and real-time resources |
| Supervisory dispatch | MES or edge assigns work to the cell PLC | Flexible, high-mix production | Adds an interface layer and latency |

**Key Points**

- Choose **one dominant model per cell** and document it. Mixed authority (both controllers deciding sequence) is a frequent source of deadlocks and race conditions.
- The PLC-centric job dispatch model is the most common and maintainable, since production logic resides in one readable place.

---

### Cell State and Mode Management

#### Cell-Level State Machine

The PLC maintains a cell state that governs what the robot and peripherals are allowed to do. A commonly used structure follows PackML-style states (for example, Stopped, Starting, Idle, Execute, Held, Aborted).

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting: Start command and permissives OK
    Starting --> Idle: Robot ready, peripherals initialized
    Idle --> Execute: Production start, material present
    Execute --> Held: Hold or upstream/downstream blocked
    Held --> Execute: Resume, conditions restored
    Execute --> Completing: Order or batch complete
    Completing --> Idle: Cell emptied
    Idle --> Stopping: Stop command
    Execute --> Stopping: Stop command
    Held --> Stopping: Stop command
    Stopping --> Stopped: Motion ended, outputs safe
    Execute --> Aborting: Fault
    Held --> Aborting: Fault
    Aborting --> Aborted: Controlled stop complete
    Aborted --> Clearing: Reset after cause removed
    Clearing --> Stopped: Cell cleared and verified
```

#### Operating Modes

| Mode | Purpose | Typical Constraints |
| --- | --- | --- |
| Automatic | Production | All guards closed; robot in external/auto mode; PLC commands jobs |
| Manual / teach | Programming and setup | Reduced speed; enabling device; PLC inhibits automatic starts |
| Setup / changeover | Tooling and recipe changes | Restricted functions; guided procedures |
| Maintenance / service | Diagnostics and repair | Lockout, controlled access, limited motion |
| Dry run / simulation | Test without product | Outputs to process equipment inhibited as configured |

**Key Points**

- The PLC should **verify the robot's actual mode** before issuing automatic commands, and must not assume the robot is in automatic simply because it was commanded to be.
- Mode changes should be **explicit and acknowledged**, with interlocks that prevent automatic starts while any manual or teach condition exists.

---

### Sequencing Strategies

#### Job Catalog Approach

Define a finite list of robot jobs (routines) identified by number. The PLC sequences jobs; the robot executes each job as a self-contained motion routine with defined entry and exit conditions.

| Job ID | Description | Precondition | Postcondition |
| --- | --- | --- | --- |
| 1 | Go home | Any safe state | Robot at home |
| 10 | Pick from infeed | Part present, gripper open, zone permitted | Part gripped, robot clear of infeed |
| 20 | Place in fixture | Part gripped, fixture open | Part placed, robot clear of fixture |
| 30 | Unload finished part | Process complete, fixture unclamped | Part removed, gripper holding |
| 40 | Place on outfeed | Part held, outfeed ready | Part released, robot clear |
| 90 | Tool change | Tool rack free | New tool attached |

**Key Points**

- Each job should **begin and end in a defined, safe pose** so that the PLC can sequence any job after any other without collisions.
- Jobs should be **restartable** (or provide a defined recovery job) so that an interruption does not require manual repositioning in most cases.
- Send **identifiers and indices** (job number, pallet slot, part type), not streaming coordinates, wherever possible. Taught positions remain in the robot.

#### Step Sequencer Pattern

A cell sequence is often implemented as an explicit step table (a state machine or SFC) in the PLC:

```mermaid
flowchart TD
    S0[Idle: Wait for part at infeed] --> S1[Request zone: Infeed]
    S1 --> S2[Command Job 10: Pick]
    S2 --> S3{Robot done?}
    S3 -->|Yes| S4[Release zone: Infeed]
    S3 -->|Fault or timeout| F[Fault handler]
    S4 --> S5[Request zone: Fixture]
    S5 --> S6[Command Job 20: Place in fixture]
    S6 --> S7{Robot done?}
    S7 -->|Yes| S8[Clamp fixture, start process]
    S7 -->|Fault or timeout| F
    S8 --> S9[Wait for process complete]
    S9 --> S10[Unclamp fixture]
    S10 --> S11[Command Job 30: Unload]
    S11 --> S12[Command Job 40: Place on outfeed]
    S12 --> S13[Increment count, log cycle]
    S13 --> S0
    F --> R[Recovery sequence or operator action]
```

#### Overlapping (Pipelined) Operations

To reduce cycle time, the PLC can overlap robot motion with process activities (for example, the robot picks the next part while the process runs on the current one). This requires:

- **Independent step chains** with clearly defined synchronization points.
- **Buffer and ownership tracking** of parts (which part is where).
- **Zone arbitration** so overlapping activities do not collide.

---

### Handshaking and Signal Design

#### Handshake Types

| Handshake | Purpose |
| --- | --- |
| Command/acknowledge (four-phase) | Reliable job selection and start without lost or duplicated commands |
| Zone request/grant/release | Shared-space arbitration |
| Part-transfer handshake | Hand-off of a part between the robot and equipment |
| Heartbeat/watchdog | Detect communication or controller failure |
| Done/acknowledge | Confirm completion so status bits can be cleared safely |

#### Part-Transfer Handshake Example (Robot Loads a Fixture)

1. Robot arrives at the fixture entry pose and signals **Robot_AtFixture**.
2. PLC verifies fixture is **open, empty, and clear** and sets **Fixture_ReadyToLoad**.
3. Robot places the part and signals **Part_Placed**.
4. PLC closes the clamp and confirms **Clamped** (sensor feedback).
5. PLC sets **Release_Robot**; the robot opens the gripper and retreats.
6. Robot signals **Robot_Clear**; the PLC starts the process.

```mermaid
sequenceDiagram
    participant R as Robot
    participant P as PLC
    participant F as Fixture
    R->>P: AtFixture = 1
    P->>F: Verify open, empty, clear
    P->>R: ReadyToLoad = 1
    R->>F: Place part
    R->>P: PartPlaced = 1
    P->>F: Close clamp
    F-->>P: Clamped sensor = 1
    P->>R: ReleaseRobot = 1
    R->>R: Open gripper, retreat
    R->>P: RobotClear = 1
    P->>P: Start process
    P->>R: ReadyToLoad = 0, ReleaseRobot = 0
    R->>P: AtFixture = 0, PartPlaced = 0
```

**Key Points**

- **Never release a part or clamp until the peer confirms**. Each transition is conditioned on **sensor feedback**, not merely on the elapsed time.
- Every wait has a **timeout** that leads to a defined fault state.
- Clear handshake bits in a **defined order** to avoid re-triggering.

---

### Shared-Zone Arbitration

When robots, machines, or people share space, the PLC (or a dedicated zone manager) arbitrates access.

#### Zone Manager Logic

- Each zone has a state: **Free, Reserved (by X), Occupied (by X)**.
- A requester asks for the zone; the manager grants it only if the zone is Free (and the equipment that could conflict is in a safe state).
- On grant, the requester may enter; upon exit, it signals **Released**.
- Timeouts on both waiting and occupancy detect deadlocks and stuck states.

#### Deadlock Avoidance

With two robots and two zones, deadlock can occur if Robot 1 holds Zone A while waiting for Zone B, and Robot 2 holds Zone B while waiting for Zone A. Mitigations:

- **Acquire zones in a fixed global order** (for example, always A before B).
- **Request all required zones atomically** or none at all.
- **Use timeouts and priority rules** so one requester retreats and retries.
- **Design jobs** so a robot does not hold one zone while waiting for another wherever possible.

**Key Points**

- Zone arbitration prevents collisions in normal operation. It is **not a safety function**. Where a person or hazardous energy is involved, safety-rated zone monitoring (safe zones, safety scanners, light curtains, interlocked doors) is required.

---

### Multi-Robot Coordination

| Pattern | Description | Example |
| --- | --- | --- |
| Independent with shared zones | Each robot runs its own jobs; arbitration protects overlap areas | Two robots loading different machines |
| Master-slave sequencing | One robot's completion triggers the other | Robot 1 loads, Robot 2 unloads |
| Synchronized motion | Robots move in coordinated fashion (handover, cooperative handling) | Usually requires vendor multi-robot motion options |
| Load balancing | PLC assigns the next part to the available robot | Two robots picking from one conveyor |

For **conveyor tracking and picking**, an encoder value is shared so the position of each part is known:

$$x_{\text{part}}(t) = x_0 + \frac{\Delta n_{\text{enc}}}{k_{\text{enc}}}$$

where $x_0$ is the part position at detection, $\Delta n_{\text{enc}}$ is the encoder count change since detection, and $k_{\text{enc}}$ is the encoder resolution (counts per unit distance). A part is assigned to a robot whose working window contains its predicted position at the moment of pick, with margin for robot motion time.

**Key Points**

- Decide who **owns the part queue** (usually the PLC) and how tracking data is shared with the robot(s).
- For time-critical synchronization, a shared **time base** (for example, PTP or a shared encoder) is important. [Unverified] Achievable synchronization accuracy depends on the vendor's options and network.

---

### Vision and Sensor Integration in the Cell

A typical vision-guided pick cycle:

1. PLC triggers the camera (deterministic hardware or fieldbus signal).
2. Vision system returns part position and orientation (plus a validity flag and confidence).
3. PLC validates the result (range checks, sequence number, timestamp).
4. PLC forwards offsets or a part index to the robot with the pick job.
5. Robot applies offsets in the agreed **coordinate frame** and performs its own limit checks.

**Key Points**

- Agree on the **coordinate frame** (base, tool, user, or world) and units for all transferred positions.
- Handle **no-part, bad-read, and low-confidence** cases with defined behavior (retry, skip, alarm).
- Where robot-mounted cameras are used, communicate the robot pose at the moment of image capture. [Inference] Latency between capture and pose logging can add error at higher speeds.

---

### Timing and Performance

#### Cycle Time Decomposition

$$T_{\text{cycle}} = \sum_i T_{\text{motion},i} + \sum_j T_{\text{handshake},j} + \sum_k T_{\text{process},k} + T_{\text{wait}}$$

Where handshakes and waits are not overlapped with motion or process time, they add directly to the cycle. Reducing cycle time usually comes from **overlapping operations**, **shortening handshakes**, and **eliminating unnecessary waiting**, rather than from faster motion alone.

#### Handshake Response Estimate

$$T_{\text{resp}} \le 2\,T_{\text{scan,PLC}} + 2\,T_{\text{net}} + T_{\text{update,robot}}$$

This reflects command issuance, robot detection and reaction, and PLC detection of the response. Real values depend on task priorities, network configuration, and robot internals, and should be measured on the target system.

#### Throughput and Utilization

For a cell with cycle time $T_{\text{cycle}}$:

$$\text{Throughput} = \frac{3600}{T_{\text{cycle}}} \ \text{parts per hour}, \qquad U_{\text{robot}} = \frac{T_{\text{busy}}}{T_{\text{cycle}}}$$

Idle robot time (waiting for the PLC or process) indicates the potential for a pipelined sequence or a better balance between stations.

**Key Points**

- Use the **PLC trace and robot logs** to timestamp each handshake step and identify where time is lost.
- Move latency-critical coordination (for example, fast hand-offs) into **hardwired signals or high-priority cyclic data** rather than acyclic messages.

---

### Fault Handling and Recovery

#### Fault Categories

| Category | Examples | Typical Response |
| --- | --- | --- |
| Communication | Heartbeat loss, network fault | Inhibit starts, controlled stop, alarm |
| Robot | Servo fault, collision, program error | Stop cell sequence, present fault code, guided recovery |
| Process | Clamp fail, sensor mismatch, part missing | Hold or abort, alarm, operator action |
| Handshake | Acknowledge or done timeout | Fault with step identification |
| Material | Part jam, empty infeed, full outfeed | Hold or wait state, notify upstream |
| Safety | E-stop, guard open, light curtain trip | Handled by safety system; PLC responds to status |
| Data | Invalid vision result, recipe error | Reject or retry with logging |

#### Recovery Principles

- **Know the state at the moment of the stop:** Record the active step, robot job, part locations, and gripper state (retentive memory).
- **Return to a known pose:** Provide a **recovery or "return to home" job** designed to move safely from arbitrary positions (often with operator confirmation and reduced speed).
- **Reconcile part presence:** After an abort, verify which stations contain parts (sensors, operator confirmation) before restarting the sequence.
- **Resume versus restart:** Decide whether the cell resumes mid-cycle or restarts from a clean state. Resumption requires reliable tracking of partial progress.
- **Guided operator recovery:** HMI screens should show the fault cause, affected step, and the allowed recovery actions.

```mermaid
flowchart TD
    A[Fault Detected] --> B[Controlled Stop of Sequence]
    B --> C[Snapshot: Step, Job, Part Map, Gripper State]
    C --> D[Alarm and HMI Guidance]
    D --> E{Cause Removed?}
    E -->|No| D
    E -->|Yes| F[Operator Reset]
    F --> G[Verify Safe Conditions and Part Presence]
    G --> H{Robot in Safe Pose?}
    H -->|No| I[Execute Recovery Job at Reduced Speed]
    H -->|Yes| J[Reconcile Part Map]
    I --> J
    J --> K{Resume Possible?}
    K -->|Yes| L[Resume at Recorded Step]
    K -->|No| M[Clear Cell and Restart Sequence]
```

---

### Practical Examples

#### Example 1: Cell Interface Data Structures (Structured Text)

```iecst
TYPE E_CellState :
(
    Stopped   := 0,
    Starting  := 1,
    Idle      := 2,
    Execute   := 3,
    Held      := 4,
    Stopping  := 5,
    Aborting  := 6,
    Aborted   := 7,
    Clearing  := 8
);
END_TYPE

TYPE ST_ZoneCtrl :
STRUCT
    bRequest    : BOOL;   // Requester asks for the zone
    bGranted    : BOOL;   // Manager grants
    bReleased   : BOOL;   // Requester signals exit
    iOwner      : INT;    // 0 = free, 1..n = requester id
END_STRUCT
END_TYPE

TYPE ST_PartTrack :
STRUCT
    bPresent    : BOOL;
    iPartType   : INT;
    udiPartId   : UDINT;   // Unique id for traceability
    iLocation   : INT;     // 1=infeed, 2=robot, 3=fixture, 4=outfeed
END_STRUCT
END_TYPE
```

**Output**

Common types for cell state, zone arbitration, and part tracking that can be shared by the sequencer, the HMI, and the robot interface function blocks.

#### Example 2: Zone Manager (Structured Text)

Arbitrates one shared zone between two requesters with a timeout so a stuck occupant is detected.

```iecst
FUNCTION_BLOCK FB_ZoneManager
VAR_INPUT
    bReq1        : BOOL;
    bRel1        : BOOL;
    bReq2        : BOOL;
    bRel2        : BOOL;
    bZoneClear   : BOOL;   // Independent sensing that the zone is physically free (if available)
    tOccupyMax   : TIME := T#30S;
END_VAR
VAR_OUTPUT
    bGrant1      : BOOL;
    bGrant2      : BOOL;
    bTimeout     : BOOL;
END_VAR
VAR
    iOwner       : INT := 0;    // 0 free, 1 or 2 owner
    tonOccupy    : TON;
    iLastWinner  : INT := 2;    // Fairness: alternate when both request
END_VAR

CASE iOwner OF
    0: // Free
        bTimeout := FALSE;
        IF bZoneClear THEN
            IF bReq1 AND (NOT bReq2 OR iLastWinner = 2) THEN
                iOwner := 1; iLastWinner := 1;
            ELSIF bReq2 THEN
                iOwner := 2; iLastWinner := 2;
            END_IF
        END_IF

    1: // Owned by requester 1
        IF bRel1 OR NOT bReq1 THEN
            iOwner := 0;
        END_IF

    2: // Owned by requester 2
        IF bRel2 OR NOT bReq2 THEN
            iOwner := 0;
        END_IF
END_CASE

bGrant1 := (iOwner = 1);
bGrant2 := (iOwner = 2);

tonOccupy(IN := (iOwner <> 0), PT := tOccupyMax);
IF tonOccupy.Q THEN
    bTimeout := TRUE;   // Raise alarm; recovery is a cell-level decision
END_IF
```

**Output**

`bGrant1` and `bGrant2` are mutually exclusive. The zone is granted only when it is free and (if a sensor is available) physically clear. `bTimeout` flags an occupant that never released. Simplified illustration: real implementations add fault latching, reset behavior, and additional interlocks. This logic provides coordination, not safety.

#### Example 3: Cell Sequencer Using a Job Catalog (Structured Text)

```iecst
FUNCTION_BLOCK FB_CellSequence
VAR_INPUT
    bAutoRun      : BOOL;          // Cell in Execute state
    bPartAtInfeed : BOOL;
    bProcessDone  : BOOL;
    bClamped      : BOOL;
    bOutfeedFree  : BOOL;
    stRobSts      : ST_RobotSts;   // Robot status image
    tStepTimeout  : TIME := T#90S;
END_VAR
VAR_IN_OUT
    fbJob         : FB_RobotJob;   // Job handshake block (see robot interface pattern)
END_VAR
VAR_OUTPUT
    bClampCmd     : BOOL;
    bProcessStart : BOOL;
    iStep         : INT;
    bFault        : BOOL;
    iFaultStep    : INT;
END_VAR
VAR
    tonStep       : TON;
    bExecJob      : BOOL;
    iJobId        : INT;
END_VAR

// Step supervision
tonStep(IN := (iStep <> 0) AND NOT bFault, PT := tStepTimeout);
IF tonStep.Q THEN
    bFault := TRUE; iFaultStep := iStep;
END_IF

fbJob(bExecute := bExecJob, iJob := iJobId, stSts := stRobSts);
bExecJob := FALSE;

CASE iStep OF
    0: // Idle
        IF bAutoRun AND bPartAtInfeed AND NOT bFault THEN
            iJobId := 10; bExecJob := TRUE; iStep := 10;   // Pick
        END_IF

    10: // Wait for pick
        IF fbJob.bDone THEN iStep := 20; END_IF
        IF fbJob.bError THEN bFault := TRUE; iFaultStep := iStep; END_IF

    20: // Place in fixture
        iJobId := 20; bExecJob := TRUE; iStep := 30;

    30:
        IF fbJob.bDone THEN
            bClampCmd := TRUE; iStep := 40;
        END_IF
        IF fbJob.bError THEN bFault := TRUE; iFaultStep := iStep; END_IF

    40: // Confirm clamp by sensor, then start process
        IF bClamped THEN
            bProcessStart := TRUE; iStep := 50;
        END_IF

    50: // Wait for process complete
        IF bProcessDone THEN
            bProcessStart := FALSE; bClampCmd := FALSE; iStep := 60;
        END_IF

    60: // Unload and place on outfeed
        IF NOT bClamped AND bOutfeedFree THEN
            iJobId := 30; bExecJob := TRUE; iStep := 70;
        END_IF

    70:
        IF fbJob.bDone THEN
            iJobId := 40; bExecJob := TRUE; iStep := 80;
        END_IF
        IF fbJob.bError THEN bFault := TRUE; iFaultStep := iStep; END_IF

    80:
        IF fbJob.bDone THEN iStep := 0; END_IF
        IF fbJob.bError THEN bFault := TRUE; iFaultStep := iStep; END_IF
END_CASE
```

**Output**

The sequencer commands one robot job at a time, waits for completion, and confirms peripheral state by sensor before continuing. Every step has a supervision timeout, and any job error or timeout records the failed step in `iFaultStep`. This is a compact illustration: production code adds zone requests, part tracking, manual and recovery paths, and explicit fault reset handling. The `FB_RobotJob` block, its outputs, and start semantics are vendor and project specific.

#### Example 4: Pallet Index Calculation Sent to the Robot

Rather than streaming coordinates, the PLC sends a slot index; the robot computes or looks up the pose.

```iecst
FUNCTION_BLOCK FB_PalletIndex
VAR_INPUT
    bPlaced      : BOOL;      // Pulse when a part has been placed
    bReset       : BOOL;      // Pallet changed
    iCols        : INT := 4;
    iRows        : INT := 3;
    iLayers      : INT := 5;
END_VAR
VAR_OUTPUT
    iSlot        : INT;       // 1-based slot within layer
    iLayer       : INT;       // 1-based layer
    bPalletFull  : BOOL;
END_VAR
VAR
    fbPlaced     : R_TRIG;
    iCount       : INT;       // Parts placed so far
    iPerLayer    : INT;
END_VAR

iPerLayer := iCols * iRows;
fbPlaced(CLK := bPlaced);

IF bReset THEN
    iCount := 0; bPalletFull := FALSE;
ELSIF fbPlaced.Q AND NOT bPalletFull THEN
    iCount := iCount + 1;
    IF iCount >= iPerLayer * iLayers THEN
        bPalletFull := TRUE;
    END_IF
END_IF

IF NOT bPalletFull THEN
    iLayer := iCount / iPerLayer + 1;
    iSlot  := (iCount MOD iPerLayer) + 1;
END_IF
```

**Output**

`iSlot` and `iLayer` identify the next placement location. The counter should reside in **retentive memory** so a power cycle does not lose pallet progress, and operator correction functions should exist for miscounts.

#### Example 5: Robot-Side Coordination Pseudocode

Robot languages are vendor specific. The structure below shows a generic job-dispatch loop with zone handling and validation.



```
PROGRAM Main
  LOOP
    WAIT UNTIL PLC_JobRequest = TRUE AND PLC_Heartbeat_OK
    job := PLC_JobNumber
    SET Robot_JobAck
    WAIT UNTIL PLC_JobRequest = FALSE
    RESET Robot_JobAck

    WAIT UNTIL PLC_Start = TRUE
    SET Robot_Running

    SELECT job
      CASE 10:
        CALL RequestZone("Infeed")        // sets Robot_ZoneReq_Infeed, waits for grant
        CALL PickFromInfeed(PLC_SlotOrOffsets)
        CALL ReleaseZone("Infeed")
      CASE 20:
        CALL RequestZone("Fixture")
        CALL PlaceInFixture()
        CALL ReleaseZone("Fixture")
      CASE 1:
        CALL GoHome
      DEFAULT:
        SET Robot_Fault (code = 101)      // invalid job
    END SELECT

    RESET Robot_Running
    SET Robot_Done
    WAIT UNTIL PLC_DoneAck = TRUE
    RESET Robot_Done
  END LOOP
END PROGRAM
```

**Key Points**

- Zone requests are made **inside** the job that needs them and released as soon as the robot is clear.
- The robot validates job numbers and parameters, and responds with explicit fault codes.
- Waits in robot code should include timeouts that raise faults instead of blocking indefinitely.

---

### Safety Integration in the Work Cell

- **Cell safeguarding** (fences, interlocked gates, light curtains, scanners) connects to a **safety PLC or safety relays**, which in turn control the robot's safety inputs or communicate over a safety protocol (PROFIsafe, CIP Safety, FSoE).
- **Safe modes and zones** (safe speed, safety-rated position limits, tool orientation limits) are configured in the robot's safety controller, not in the standard PLC program.
- **Access procedures:** A request-to-enter sequence brings the cell to a safe, held state, confirms robot standstill, and only then unlocks the door. Restart after entry requires a deliberate reset outside the guarded area.
- **Standard logic cooperates but never substitutes:** The PLC reads safety status (guards closed, E-stop OK) to sequence starts and recoveries, while the safety system independently removes hazardous energy.
- **Collaborative operation** (power and force limiting, speed and separation monitoring) requires a documented risk assessment covering the entire application, including tooling and workpieces, and not just the robot.
- Relevant standards commonly include ISO 10218-1 and ISO 10218-2 (industrial robots and robot systems), ISO/TS 15066 (collaborative robots), ISO 13849-1 and IEC 62061 (safety control performance), and IEC 61508. Applicable requirements depend on jurisdiction and application.

**Key Points**

- A lost heartbeat or a standard-logic fault is handled by controlled stop in standard logic, while any hazard-related condition is handled by the safety system regardless of PLC state.
- Treat any change to the cell (tooling, layout, speeds, guarding, recipes affecting robot motion) as a change requiring safety re-evaluation.

---

### Operator Interaction and HMI

Effective HMI design supports coordination and recovery:

- **Cell overview:** State, mode, current step, active robot job, part map, cycle count.
- **Alarm display:** Prioritized, timestamped, with cause, location, and recommended action.
- **Manual operation screens:** Jog-like or step commands for peripherals, and job-level manual commands for the robot (only in permitted modes).
- **Recovery wizards:** Stepwise guidance for returning to a known state.
- **Recipe management:** Part type selection, pallet patterns, process parameters, with validation and access levels.
- **Diagnostics:** Interface bit viewers, heartbeat status, communication health, and timing statistics.

---

### Data, Traceability, and Integration

- **Cycle data:** Time stamps for each step, robot job durations, waiting and blocked times.
- **Traceability:** Part identifiers linked to process parameters, fixture used, robot job, and result (for example, torque or weld data).
- **OEE inputs:** Availability, performance, and quality data derived from cell states, cycle counts, and rejects.
- **Upward integration:** OPC UA or MQTT to MES, historians, and edge analytics. The cell PLC typically aggregates data from robots and peripherals into a consistent model.
- **Time synchronization:** NTP or PTP across PLC, robot, and vision so events and measurements align.

---

### Commissioning and Validation

```mermaid
flowchart LR
    A[Cell Design and Interface Spec] --> B[Offline Simulation<br/>Robot Sim + PLC Sim]
    B --> C[I/O Checkout<br/>Bit-by-bit, Signal Mapping]
    C --> D[Manual Mode Tests<br/>Each Job Individually]
    D --> E[Handshake and Timeout Tests]
    E --> F[Automatic Dry Run<br/>Reduced Speed, No Product]
    F --> G[Fault Injection<br/>Comms Loss, Sensor Fail, E-Stop Recovery]
    G --> H[Safety Validation<br/>Independent of Functional Tests]
    H --> I[Production Trial<br/>Full Speed, Product]
    I --> J[Acceptance and Documentation]
```

**Key Points**

- **Virtual commissioning** (robot offline simulators or digital twins connected to a PLC simulator) can reveal logic errors, reachability problems, and cycle-time issues before hardware is available. [Inference] Simulated timing and collision behavior may differ from the real cell, so on-site verification remains necessary.
- Test **every job individually** in reduced speed before combining them.
- Test **failure modes deliberately:** unplug the network cable, power-cycle each device, stop the PLC, trigger sensor faults, and interrupt at each step of the sequence to verify recovery.
- Validate safety functions **separately**, following the applicable standards, and document results.
- Back up PLC projects, robot programs, network configurations, and the interface specification, with version identifiers that match.

---

### Design Guidelines and Best Practices

1. **Define ownership explicitly.** Document which controller owns each device, zone, mode, and state, and avoid dual control of any output.
2. **Make the PLC the single source of cell truth.** Keep production sequence, recipes, and alarms in one place, with the robot executing self-contained jobs.
3. **Design jobs as safe, restartable units** beginning and ending in defined poses.
4. **Use handshakes with sensor confirmation and timeouts** for every hand-off. Avoid time-based assumptions.
5. **Send identifiers, not raw motion data,** where possible, and range-check all parameters on both sides.
6. **Arbitrate shared zones deterministically** with a fixed acquisition order and timeouts, and keep this logic separate from safety.
7. **Keep safety independent** and never rely on standard communication bits for hazard protection.
8. **Track parts explicitly** (location, type, identifier) so recovery and traceability are reliable.
9. **Store critical state in retentive memory** (step, part map, counters) to support restart after power loss.
10. **Design recovery from day one:** include recovery jobs, guided HMI procedures, and clear resume-or-restart rules.
11. **Supervise communication** with heartbeats and define behavior on loss for both controllers.
12. **Optimize cycle time through overlap** of motion, process, and handling steps, and measure before tuning.
13. **Standardize with templates:** reusable function blocks for robot interface, zone management, and step sequencing reduce errors across cells.
14. **Instrument for diagnostics:** step timing, waiting reasons, and interface status visible on the HMI.
15. **Manage versions together:** PLC code, robot programs, interface specification, safety configuration, and firmware.
16. **Segment and secure the cell network** per IEC 62443 zone-and-conduit principles, and restrict engineering access.

---

### Common Challenges

- **Ambiguous ownership** of grippers, clamps, or zones leading to conflicting commands or collisions.
- **Hidden logic in robot code** that duplicates or contradicts PLC sequencing, making troubleshooting difficult.
- **Deadlocks** in multi-robot or multi-zone cells due to inconsistent zone acquisition.
- **Race conditions** from short pulses missed by scan cycles, or bits cleared in the wrong order.
- **Inadequate recovery design,** leaving operators to improvise after aborts and creating risk of crashes at restart.
- **Part tracking errors,** where the software's view of part locations diverges from reality after faults.
- **Time-based instead of sensor-based sequencing,** which fails when equipment speed or conditions change.
- **Vision and coordinate frame mismatches** producing systematic pick errors.
- **Cycle time shortfalls** discovered late because handshake and wait times were not budgeted.
- **Vendor-specific quirks** in modes, start conditions, and error handling across robot brands and generations.
- **Change management gaps,** where a program or configuration update on one controller breaks the interface with the other.

---

### Implementation Roadmap

1. **Define the cell process and layout,** including material flow, equipment, and operator interaction points.
2. **Assign responsibilities** between PLC and robot(s) and choose the coordination model.
3. **Define the robot job catalog** with preconditions, postconditions, and safe poses.
4. **Write the interface and signal specification,** including handshakes, data types, units, frames, and fail-safe states.
5. **Design the safety concept** and risk assessment in parallel, and define access and restart procedures.
6. **Design the cell state machine, modes, and fault and recovery strategy.**
7. **Develop PLC logic** (sequencer, zone manager, part tracking, robot interface blocks, HMI) and robot programs.
8. **Simulate offline** for reachability, collisions, cycle time, and logic verification.
9. **Commission in stages:** I/O, individual jobs, handshakes, dry run, fault injection, and production trial.
10. **Validate safety functions** independently and document the results.
11. **Train operators and maintenance staff,** including recovery procedures.
12. **Operate and improve:** Analyze cycle data, refine overlap and buffering, and manage changes under version control.

---

### Illustration: Work Cell Coordination Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" font-family="Arial, sans-serif" font-size="13">
<title>Work Cell Coordination Layers (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-weight="bold">Work Cell Coordination Layers (svg_diagram)</text>
<rect x="30" y="45" width="760" height="55" rx="8" fill="#e8f0fe" stroke="#3b5998" />
<text x="410" y="68" text-anchor="middle" font-weight="bold">Supervisory: MES / SCADA / Edge</text>
<text x="410" y="88" text-anchor="middle" font-size="12">Orders, recipes, production data, traceability</text>
<rect x="30" y="120" width="760" height="95" rx="8" fill="#e6f4ea" stroke="#2e7d32" />
<text x="410" y="142" text-anchor="middle" font-weight="bold">Cell Control: PLC (Cell Master)</text>
<rect x="50" y="155" width="150" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="125" y="182" text-anchor="middle" font-size="12">State and mode mgmt</text>
<rect x="215" y="155" width="150" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="290" y="182" text-anchor="middle" font-size="12">Step sequencer</text>
<rect x="380" y="155" width="150" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="455" y="182" text-anchor="middle" font-size="12">Zone arbitration</text>
<rect x="545" y="155" width="115" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="602" y="182" text-anchor="middle" font-size="12">Part tracking</text>
<rect x="675" y="155" width="100" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="725" y="182" text-anchor="middle" font-size="12">Alarms / HMI</text>
<rect x="30" y="245" width="360" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="210" y="268" text-anchor="middle" font-weight="bold">Robot Controller(s)</text>
<text x="210" y="288" text-anchor="middle" font-size="12">Jobs, kinematics, motion, tool control</text>
<rect x="410" y="245" width="380" height="60" rx="8" fill="#fff4e5" stroke="#ef6c00" />
<text x="600" y="268" text-anchor="middle" font-weight="bold">Peripherals</text>
<text x="600" y="288" text-anchor="middle" font-size="12">Conveyors, fixtures, vision, process equipment</text>
<line x1="210" y1="215" x2="210" y2="245" stroke="#333" stroke-width="2" marker-end="url(#wcArrow)" />
<line x1="600" y1="215" x2="600" y2="245" stroke="#333" stroke-width="2" marker-end="url(#wcArrow)" />
<line x1="410" y1="100" x2="410" y2="120" stroke="#333" stroke-width="2" marker-end="url(#wcArrow)" />
<rect x="30" y="318" width="760" height="30" rx="6" fill="#fde7e9" stroke="#c62828" />
<text x="410" y="338" text-anchor="middle" font-size="12">Independent safety layer: safety PLC / relays, E-stop, guards, safe zones and speeds</text>
</svg>

---

### Summary

**Conclusion**

Coordinating robots and PLCs in a work cell depends on a clear division of authority: the PLC acts as the cell master for modes, sequencing, peripherals, recipes, alarms, and part tracking, while each robot controller executes self-contained, restartable jobs and reports status and faults. Reliable coordination combines explicit cell and robot state machines, command/acknowledge and part-transfer handshakes confirmed by sensors, deterministic arbitration of shared zones, heartbeat supervision, and validated data exchange in agreed units and coordinate frames. Recovery is designed from the start through retained state, part tracking, recovery jobs, and guided operator procedures. Cycle time is improved chiefly by overlapping operations and minimizing handshake and wait time, verified by measurement. Safety remains independent, implemented in certified safety systems and validated under the applicable standards, while the coordination logic cooperates with but never replaces it. Vendor behavior, options, and firmware differ, so verify details against current documentation and validate the complete cell, including failure modes and recovery, on the target equipment.

**Related Topics**

- PLC-to-robot controller communication (fieldbus, handshakes, data mapping)
- Functional safety for robot cells (ISO 10218, ISO/TS 15066, PROFIsafe, CIP Safety, FSoE)
- PackML and ISA-88 state models for cell and machine control
- Machine vision integration and coordinate frame calibration
- Conveyor tracking and moving-part picking
- Multi-robot coordination, synchronized motion, and collision avoidance
- Virtual commissioning and offline simulation of robot cells
- Palletizing, depalletizing, and pattern management
- Fault recovery, restart strategies, and part-tracking design
- HMI design for robotic cells and guided recovery
- OEE, cycle-time analysis, and cell performance optimization
- Collaborative robot integration with PLCs
- Cybersecurity for robot cells under IEC 62443
- AMR/AGV and mobile manipulator integration into work cells