## Batch Server and Controller Integration


### Overview

A **batch server** (also called a batch engine, batch manager, or the batch execution layer of an MES) coordinates the production of batches. It holds recipes, schedules and allocates equipment, sequences procedures, collects records, and interacts with operators and business systems. A **controller** (a PLC or other process controller) executes the real-time logic that operates the equipment: valves, pumps, agitators, heaters, and the measurements that support them.

**Batch server and controller integration** is the design of the interface between these two layers. It defines which layer owns which logic, how commands and parameters travel from the server to the controller, how state, exceptions, and results travel back, and what happens when either side or the network between them fails. A well-designed integration keeps the process safe and consistent when the server restarts, the network drops, or the controller loses power mid-batch.

This topic covers integration models, architecture, communication options, the phase interface contract, command and parameter handshakes, equipment arbitration and ownership, record upload, communication supervision, recovery and resynchronization, security, redundancy, versioning, diagnostics, failure handling, and validation.

### Foundational Concepts

#### ISA-88 Refresher

ISA-88 (IEC 61512) is the batch control standard. It describes a process using two models:

- **Physical model:** Enterprise, Site, Area, Process Cell, Unit, Equipment Module, Control Module.
- **Procedural model:** Procedure, Unit Procedure, Operation, Phase.

A **phase** is the lowest procedural element that accomplishes a process-oriented task (for example, "Charge Material" or "Heat"). A **recipe** is the set of information that defines the manufacturing requirements for a product. A **master recipe** is approved for a class of equipment, and a **control recipe** is the batch-specific copy that is executed for one batch. A phase is normally implemented in controller code and follows a state model with states such as Idle, Running, Holding, Held, Restarting, Stopping, Stopped, Aborting, Aborted, and Complete.

ISA-88 describes a separation between **recipe procedure** (what to do, owned by the batch layer) and **equipment control** (how the equipment does it, owned by the controller). The **phase** is the standard boundary between them. The server tells the phase what to do and with what parameters, and the phase reports state and results back.

#### Key Terms

| Term | Meaning |
| --- | --- |
| Batch server | Software that executes control recipes, arbitrates equipment, and records batch data |
| Phase interface | The defined set of controller data items through which the server commands and monitors a phase |
| Command | A request from the server to a phase (Start, Hold, Restart, Stop, Abort, Reset) |
| Phase parameters | Values passed to a phase: **input** (setpoints, targets), **output** (values returned for use by later steps), **report** (values captured for the batch record) |
| Handshake | A defined exchange of request and acknowledgment signals that guarantees both sides agree an action occurred |
| Heartbeat | A counter or toggle updated periodically to prove a participant is alive |
| Ownership | The identity (batch, manual, or none) that currently has the right to command a phase or equipment |
| Equipment arbitration | The server function that allocates units and equipment modules to batches and prevents conflicts |
| Late binding | Choosing the actual unit or equipment for a recipe at execution time |
| Idempotent | An operation that has the same effect whether it is applied once or several times |
| Store-and-forward | Records are held in controller memory until the server acknowledges receipt |
| Authoritative source | The system whose data wins when two systems disagree |

#### Who Owns What

| Responsibility | Batch Server | Controller |
| --- | --- | --- |
| Recipe storage, versioning, approval | Owns | Does not hold the master recipe |
| Scheduling and unit allocation | Owns | Enforces ownership flags |
| Procedure sequencing above the phase | Owns | Not involved |
| Phase logic and sequencing inside the phase | Commands it | Owns |
| Equipment interlocks and permissives | Does not replace them | Owns |
| Safe-state behavior | Requests holds | Owns and enforces |
| Physical equipment state | Observes | Authoritative |
| Batch procedural state and history | Authoritative | Does not hold the full history |
| Time stamps of process events | Stores | Creates at the source |
| Operator authorization and signatures | Owns | Receives the result only |
| Safety functions | Not involved | Independent safety system, outside batch logic |

**Key Points**

- The controller is **authoritative for physical state**, and the server is **authoritative for procedural state and history**. Recovery logic depends on this split.
- Safety interlocks and safety instrumented functions must not depend on the batch server or the network. The server requests; the controller enforces.
- The phase is the only supported control boundary. Having the server write directly to valves, pumps, or setpoints bypasses the phase's interlocks and state model.

### Integration Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Server-sequenced, controller-phased (standard ISA-88) | Server executes the recipe procedure down to the phase; the controller runs phases | Clear separation, flexible recipes, full genealogy at the server | Depends on communication for transitions between phases |
| Controller-resident sequencing | A controller sequencer executes step tables or recipe data held in the controller | Runs without a server; small systems | Limited recipe management, weaker records and arbitration |
| Vendor-native phase management | Controller firmware or libraries provide the phase state machine and a vendor-defined interface to the vendor's batch server | Less custom code, tested interface | Vendor specific; terminology and capabilities differ |
| Modular plant orchestration | An orchestration layer calls standardized **services** on modular process units, each with its own controller and a standard state machine | Plug-and-produce modules | Requires module descriptions and standard service interfaces [Unverified: details and maturity vary by standard version and vendor] |
| Message-based integration | Commands and events are exchanged as messages over a broker or web services | Loose coupling, IT friendly | Real-time guarantees and determinism must be engineered separately |

[Unverified] Product names, API details, and interface behavior of commercial batch packages differ by vendor and version. Consult the documentation for the platform in use. The rest of this topic describes a vendor-neutral, tag-based phase interface that maps onto most of these models.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-label="Batch Server and Controller Layers (svg_diagram)">
<title>Batch Server and Controller Layers (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Batch Server and Controller Layers (svg_diagram)</text>
<rect x="40" y="44" width="680" height="110" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="60" y="66" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Batch Server / MES</text>
<rect x="56" y="78" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="116" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Recipe Management</text>
<rect x="186" y="78" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="246" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Scheduler</text>
<rect x="316" y="78" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="376" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Arbitration</text>
<rect x="446" y="78" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="506" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Execution Engine</text>
<rect x="576" y="78" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="636" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Journal and Database</text>
<line x1="380" y1="154" x2="380" y2="184" stroke="currentColor" stroke-width="2" marker-start="url(#arrowInt)" marker-end="url(#arrowInt)" />
<rect x="40" y="186" width="680" height="56" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="60" y="208" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Communication Layer: OPC UA or vendor driver</text>
<text x="60" y="228" font-family="sans-serif" font-size="11" fill="currentColor">Commands, parameters, state, reports, heartbeat, acknowledgments</text>
<line x1="380" y1="242" x2="380" y2="272" stroke="currentColor" stroke-width="2" marker-start="url(#arrowInt)" marker-end="url(#arrowInt)" />
<rect x="40" y="274" width="680" height="110" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="60" y="296" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">PLC / Controller</text>
<rect x="56" y="308" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="116" y="342" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Phase Interface</text>
<rect x="186" y="308" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="246" y="342" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Phase Logic</text>
<rect x="316" y="308" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="376" y="342" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Equipment Modules</text>
<rect x="446" y="308" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="506" y="342" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Control Modules</text>
<rect x="576" y="308" width="120" height="60" rx="6" fill="none" stroke="currentColor" />
<text x="636" y="342" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Record Queue</text>
<line x1="380" y1="384" x2="380" y2="410" stroke="currentColor" stroke-width="2" marker-end="url(#arrowInt)" />
<rect x="40" y="410" width="680" height="30" rx="6" fill="none" stroke="currentColor" />
<text x="380" y="430" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Field devices: valves, pumps, scales, transmitters</text>
</svg>

#### Component Responsibilities

| Component | Responsibility |
| --- | --- |
| Recipe management | Master recipes, versions, approvals, formula and parameter definitions |
| Scheduler | Orders batches, assigns units, triggers cleaning and changeover |
| Arbitration | Reserves units, equipment modules, and shared resources for batches |
| Execution engine | Creates control recipes, steps through procedures, issues phase commands, reacts to phase state |
| Journal and database | Stores events, parameters, commands, reports, and signatures |
| Communication layer | Moves data reliably between server and controller; handles quality, security, reconnection |
| Phase interface | Validates commands, enforces ownership, exposes status, copies parameters, supervises heartbeat |
| Phase logic | Executes the process action with its state model |
| Equipment and control modules | Operate devices, enforce interlocks, provide fail-safe behavior |
| Record queue | Holds time-stamped records until the server acknowledges them |

### Communication Layer

#### Transport Options

| Option | Typical Use | Notes |
| --- | --- | --- |
| OPC UA client-server | Current standard approach for structured, secure data exchange | Supports subscriptions, structured types, certificates, and status codes |
| OPC Classic (DA, and the OPC Batch interface) | Legacy installations | Windows COM/DCOM based; maintenance and security concerns; often replaced during modernization |
| Vendor-native driver or protocol | Tight integration with a vendor's batch product | Performance and features are product specific |
| Fieldbus or industrial Ethernet protocols from the server | Direct tag access | Usually mediated by a driver; check protocol access to structured data |
| Message broker (for example, MQTT) | Events and telemetry; sometimes commands | Delivery guarantees, ordering, and retained messages need explicit design; do not assume command semantics |
| Web services or REST | Business-level exchange with MES/ERP | Not intended for real-time phase control |

#### OPC UA Considerations

- **Status codes:** every value carries a quality. A value with Bad or Uncertain quality must be treated as **unknown**, never as zero or FALSE.
- **Subscriptions** deliver changes with a sampling and publishing interval. They reduce load compared with polling, but a notification can be delayed by the publishing interval and can be coalesced when a value changes faster than the sampling interval. [Inference] Fast pulses between samples can be missed, so handshakes must use **held values and counters**, not short pulses.
- **Structured types:** exposing a phase interface as a structure gives consistent naming, but support for structure reads and writes varies by controller and server. Whether a structure write is atomic must be verified on the actual platform. If it is not, design the handshake so the **last item written** (the command identifier) validates the rest.
- **Session loss:** the client must detect it (keep-alive), reconnect, recreate subscriptions, and re-read state. Do not assume that subscriptions survive a reconnect.
- **Time stamps:** use the source time stamp from the controller for process events, not the time at which the server received the value.

#### Tag Namespace Design

A consistent namespace that mirrors the ISA-88 physical model makes configuration systematic.

| Level | Example Node Name |
| --- | --- |
| Site/Area | `Plant1.AreaA` |
| Process cell | `Plant1.AreaA.Cell01` |
| Unit | `Plant1.AreaA.Cell01.MixTank02` |
| Phase | `Plant1.AreaA.Cell01.MixTank02.PhChargeSugar` |
| Interface groups | `.Cmd`, `.Staged`, `.Active`, `.Status`, `.Report` |

A **phase class** (for example, charge by weight) should define one interface type reused by every instance. This keeps server configuration data-driven.

#### Timing and Load Estimates

An approximate time for a command to be accepted and acknowledged is the sum of the network and server write time, the controller's scan, and the time to publish the acknowledgment back to the server:

$$T_{\text{ack}} \approx T_{\text{write}} + T_{\text{scan}} + T_{\text{pub}}$$

where $T_{\text{write}}$ is the write latency including network and server processing, $T_{\text{scan}}$ is the controller scan time, and $T_{\text{pub}}$ is the subscription publishing interval (or the poll period). [Inference] The worst case is longer than the typical case, so command timeouts should be set from measured worst-case values plus margin, not the typical latency.

The load of polling is approximately:

$$R_{\text{read}} = N_{\text{tags}} \cdot f_{\text{poll}}, \qquad N_{\text{tags}} = N_{\text{units}} \cdot N_{\text{phases}} \cdot N_{\text{tags/phase}}$$

For example, 20 units with 10 phases each and 40 tags per phase give 8000 tags. Polling at 2 Hz is 16,000 item reads per second. Subscriptions transmit only changes, and grouping tags into structures or reading blocks reduces the item count. Use the vendor's sizing guidance to confirm that the server and controller can support the load.

**Key Points**

- Use **held values with counters**, not momentary bits, for anything that crosses the network.
- Check **quality** on every value. A bad-quality state or ownership flag must not be interpreted as a valid FALSE.
- Make the interface **data-driven** from phase class definitions so adding a phase does not require new server code.
- Measure latency and load during factory acceptance testing, and set timeouts from measurements.

### Phase Interface Contract

#### Contents of the Interface

| Group | Items | Direction |
| --- | --- | --- |
| Command block | Command identifier (counter), command code, batch owner ID, operator ID, parameter set ID, server heartbeat | Server to controller |
| Staged parameters | Input parameters and a set ID, written ahead of Start | Server to controller |
| Active parameters | Copy of the parameters in effect for the running phase | Controller to server (read-only) |
| Status block | Interface version, state, exception code, owner, owner batch echo, command acknowledgment ID, command result, reject reason, parameter set acknowledgment, restart counter, controller heartbeat | Controller to server |
| Report parameters | Actual values produced by the phase | Controller to server |
| Record queue | Time-stamped event and material records with sequence numbers | Controller to server, with acknowledgment back |

#### Command Handshake Rules

1. The server increments a **command identifier** for every new command and writes it **last**, after the other command fields.
2. The controller acts only when the command identifier **differs from the last one it processed**, so a command left in place is never executed twice.
3. The controller writes the **result and reject reason first** and the **acknowledged identifier last**, so a server that sees the acknowledgment can trust the result.
4. The server waits for the acknowledgment with a timeout. On timeout, it **re-reads the state** before deciding whether to resend, because the command may have been executed.
5. Commands are **validated** against state, owner, parameters, and permissives. Rejected commands return a reason code.
6. The command identifier counter is **persisted** by the server (write-ahead) so a restart does not reuse a previous value.

```mermaid
sequenceDiagram
    participant BS as Batch Server
    participant PI as PLC Phase Interface
    participant PH as Phase Logic
    BS->>PI: Write staged parameters and SetId
    BS->>PI: Read back staged parameters
    BS->>PI: Write OwnerBatch, ParamSetId, Cmd Start, then CmdId n last
    PI->>PI: Validate state, owner, SetId, limits
    PI->>PH: Strobe Start with active parameters
    PI-->>BS: CmdResult Accepted, then CmdIdAck n written last
    PH-->>BS: State Running published by subscription
    PH-->>BS: Report parameters and queued records with sequence numbers
    BS->>PI: Write acknowledged sequence number
```

#### Interface Data Types

Data types, string handling, and retentive declarations vary by platform and version. Adapt the code to your controller documentation.

**Example**

```iecst
TYPE ST_PhaseCmdBlock :
STRUCT
    CmdId       : UDINT;          // Incremented by the server for each new command; written last
    Cmd         : INT;            // 1=Start 2=Hold 3=Restart 4=Stop 5=Abort 6=Reset
    OwnerBatch  : STRING[24];
    OperatorId  : STRING[16];     // Identity of the person who initiated the action at the server
    ParamSetId  : UDINT;          // Must match Staged.SetId for Start
    HbServer    : UDINT;          // Server heartbeat counter
END_STRUCT
END_TYPE

TYPE ST_ChargeParams :
STRUCT
    SetId        : UDINT;
    MaterialCode : STRING[24];
    Target_kg    : REAL;
    SlowPoint_kg : REAL;
    CutOff_kg    : REAL;
    TolPct       : REAL;
END_STRUCT
END_TYPE

TYPE ST_PhaseStatusBlock :
STRUCT
    IfVersion      : UINT;         // Interface definition version
    State          : INT;          // 0=Idle 1=Running 2=Complete 3=Holding 4=Held
                                   // 5=Restarting 6=Stopping 7=Stopped 8=Aborting 9=Aborted
    ExcCode        : INT;
    Owner          : INT;          // 0=None 1=Batch 2=Manual
    OwnerBatchEcho : STRING[24];
    CmdIdAck       : UDINT;        // Written last
    CmdResult      : INT;          // 0=Pending 1=Accepted 2=Rejected
    RejectReason   : INT;          // 0=None 1=InvalidInState 2=SetIdMismatch 3=NotOwner 4=ParamRange
    ParamSetIdAck  : UDINT;
    RestartCount   : UINT;         // Increments after every controller restart
    HbPlc          : UDINT;
END_STRUCT
END_TYPE
```

#### Phase Interface Function Block

The block validates commands, enforces ownership, copies staged parameters to an active copy on an accepted Start, supervises the server heartbeat, and mirrors status. It passes accepted commands to the phase logic as a one-scan strobe.

**Example**

```iecst
FUNCTION_BLOCK FB_PhaseInterface
VAR_INPUT
    CmdBlk       : ST_PhaseCmdBlock;
    Staged       : ST_ChargeParams;
    PhaseState   : INT;            // From the phase logic, using the state codes listed above
    PhaseExcCode : INT;
    ManualMode   : BOOL;           // Local operator has taken control of the equipment
    CommPolicy   : INT;            // On server comm loss while Running: 0=Continue 1=Hold 2=Abort
    CommTimeout  : TIME;
    RestartFlag  : BOOL;           // TRUE for one scan after a controller restart (platform specific)
END_VAR
VAR_OUTPUT
    Status       : ST_PhaseStatusBlock;
    Active       : ST_ChargeParams;
    CmdStrobe    : BOOL;           // One-scan pulse to the phase logic
    CmdToPhase   : INT;
    CommLoss     : BOOL;
    CommHoldReq  : BOOL;
    CommAbortReq : BOOL;
END_VAR
VAR CONSTANT
    CMD_START : INT := 1;  CMD_HOLD : INT := 2;  CMD_RESTART : INT := 3;
    CMD_STOP  : INT := 4;  CMD_ABORT : INT := 5; CMD_RESET : INT := 6;
    S_IDLE : INT := 0;  S_RUNNING : INT := 1;  S_COMPLETE : INT := 2;  S_HOLDING : INT := 3;
    S_HELD : INT := 4;  S_STOPPED : INT := 7;  S_ABORTED : INT := 9;
END_VAR
VAR RETAIN
    LastCmdId  : UDINT;            // Prevents re-execution of a processed command after power loss
    OwnerKind  : INT;              // 0=None 1=Batch 2=Manual
    OwnerBatch : STRING[24];
    RestartCnt : UINT;
END_VAR
VAR
    LastHb    : UDINT;
    hbChanged : BOOL;
    tHb       : TON;
    tTick     : TON;
    rLoss     : R_TRIG;
    allowed   : BOOL;
    reason    : INT;
END_VAR

CmdStrobe    := FALSE;
CommHoldReq  := FALSE;
CommAbortReq := FALSE;

IF RestartFlag THEN
    RestartCnt := RestartCnt + 1;
END_IF;

// 1. Server heartbeat supervision
hbChanged := (CmdBlk.HbServer <> LastHb);
LastHb    := CmdBlk.HbServer;
tHb(IN := NOT hbChanged, PT := CommTimeout);
CommLoss  := tHb.Q;
rLoss(CLK := CommLoss);
IF rLoss.Q AND PhaseState = S_RUNNING THEN
    IF CommPolicy = 1 THEN
        CommHoldReq := TRUE;
    ELSIF CommPolicy = 2 THEN
        CommAbortReq := TRUE;
    END_IF;
END_IF;

// 2. Controller heartbeat (increments once per second)
tTick(IN := NOT tTick.Q, PT := T#1S);
IF tTick.Q THEN
    Status.HbPlc := Status.HbPlc + 1;
END_IF;

// 3. Ownership follows local mode while the phase is idle
IF ManualMode AND PhaseState = S_IDLE AND OwnerKind = 0 THEN
    OwnerKind := 2;
ELSIF NOT ManualMode AND OwnerKind = 2 THEN
    OwnerKind := 0;
END_IF;

// 4. Command processing: act only on a changed, non-zero CmdId
IF CmdBlk.CmdId <> LastCmdId AND CmdBlk.CmdId <> 0 THEN
    LastCmdId := CmdBlk.CmdId;
    reason    := 0;

    IF CmdBlk.Cmd = CMD_START THEN
        IF ManualMode OR OwnerKind = 2 THEN
            reason := 3;
        ELSIF PhaseState <> S_IDLE OR OwnerKind <> 0 THEN
            reason := 1;
        ELSIF Staged.SetId <> CmdBlk.ParamSetId THEN
            reason := 2;
        ELSIF NOT (Staged.Target_kg > 0.0
                   AND Staged.SlowPoint_kg <= Staged.CutOff_kg
                   AND Staged.CutOff_kg <= Staged.Target_kg
                   AND Staged.TolPct >= 0.0) THEN
            reason := 4;
        END_IF;
        IF reason = 0 THEN
            Active     := Staged;                 // Later edits to Staged cannot affect the running phase
            OwnerKind  := 1;
            OwnerBatch := CmdBlk.OwnerBatch;
            Status.ParamSetIdAck := CmdBlk.ParamSetId;
            CmdToPhase := CMD_START;
            CmdStrobe  := TRUE;
        END_IF;
    ELSE
        IF OwnerKind <> 1 OR CmdBlk.OwnerBatch <> OwnerBatch THEN
            reason := 3;
        ELSE
            allowed := FALSE;
            CASE CmdBlk.Cmd OF
                CMD_HOLD:    allowed := (PhaseState = S_RUNNING);
                CMD_RESTART: allowed := (PhaseState = S_HELD);
                CMD_STOP:    allowed := (PhaseState = S_RUNNING OR PhaseState = S_HOLDING OR PhaseState = S_HELD);
                CMD_ABORT:   allowed := (PhaseState <> S_IDLE AND PhaseState <> S_ABORTED);
                CMD_RESET:   allowed := (PhaseState = S_COMPLETE OR PhaseState = S_STOPPED OR PhaseState = S_ABORTED);
            END_CASE;
            IF allowed THEN
                CmdToPhase := CmdBlk.Cmd;
                CmdStrobe  := TRUE;
                IF CmdBlk.Cmd = CMD_RESET THEN
                    OwnerKind  := 0;
                    OwnerBatch := '';
                END_IF;
            ELSE
                reason := 1;
            END_IF;
        END_IF;
    END_IF;

    // Result first, acknowledgment last
    IF reason = 0 THEN
        Status.CmdResult := 1;
    ELSE
        Status.CmdResult := 2;
    END_IF;
    Status.RejectReason := reason;
    Status.CmdIdAck     := CmdBlk.CmdId;
END_IF;

// 5. Status mirror
Status.IfVersion      := 2;
Status.State          := PhaseState;
Status.ExcCode        := PhaseExcCode;
Status.Owner          := OwnerKind;
Status.OwnerBatchEcho := OwnerBatch;
Status.RestartCount   := RestartCnt;
```

**Key Points**

- The block **ignores a repeated command identifier**, which makes resending safe. The retained `LastCmdId` prevents re-execution after a power cycle.
- **Active parameters are copied at Start**, so edits to staged data during a run cannot change a running phase.
- **Ownership** is checked on every command except Start, so a command from a different batch, or a late command from a finished batch, is rejected.
- A **manual mode** selection blocks server commands (reject reason 3), so local operation cannot be silently overridden.
- The **result is written before the acknowledgment**. Whether the combined update is seen consistently by the server depends on the platform and driver, so the server must treat the acknowledgment identifier as the validity indicator and re-read if the result looks inconsistent.
- The heartbeat timeout must be longer than the longest expected pause of the server, including failover (see the supervision section).
- A rejected `Reset` immediately followed by a new `Start` may be rejected with reason 1 because the phase logic has not yet reached Idle. The server should retry after the state is observed to be Idle.
- Real implementations add parameter checks specific to each phase class, a unit-level mode check, and event records for every rejected command.

### Server-Side Command Sequencing

The server side performs the mirror of the controller's checks: confirm readiness, stage and verify parameters, issue the command, wait for the acknowledgment, and react to state changes.

#### Two-Phase Parameter Commit

Parameters are written to the staged area, **read back and compared**, and only then is Start sent with the matching set ID. This protects against partial writes and typed-value mismatches. Some platforms provide atomic structure writes or checksums as an alternative.

**Example**

```python
import asyncio
import math
from asyncua import Client, ua   # asyncua is one open-source OPC UA client; APIs vary by version

class PhaseClient:
    def __init__(self, client, base, ns=3):
        self.c, self.base, self.ns = client, base, ns
        self.cmd_id = 0                     # In production, persist this value before sending

    def node(self, tag):
        return self.c.get_node(f"ns={self.ns};s={self.base}.{tag}")

    async def stage_params(self, params, set_id):
        # params: {tag: (value, VariantType)}
        for tag, (val, vtype) in params.items():
            await self.node(f"Staged.{tag}").write_value(val, vtype)
        await self.node("Staged.SetId").write_value(set_id, ua.VariantType.UInt32)
        for tag, (val, _) in params.items():            # Read back and compare
            back = await self.node(f"Staged.{tag}").read_value()
            same = (back == val) if isinstance(val, str) else math.isclose(back, val, rel_tol=1e-6)
            if not same:
                raise RuntimeError(f"Read-back mismatch on {tag}: sent {val}, got {back}")

    async def send(self, cmd, owner, operator, set_id=0, timeout=5.0):
        self.cmd_id += 1
        await self.node("Cmd.OwnerBatch").write_value(owner, ua.VariantType.String)
        await self.node("Cmd.OperatorId").write_value(operator, ua.VariantType.String)
        await self.node("Cmd.ParamSetId").write_value(set_id, ua.VariantType.UInt32)
        await self.node("Cmd.Cmd").write_value(cmd, ua.VariantType.Int16)
        await self.node("Cmd.CmdId").write_value(self.cmd_id, ua.VariantType.UInt32)  # Written last
        loop = asyncio.get_running_loop()
        deadline = loop.time() + timeout
        while loop.time() < deadline:
            ack = await self.node("Status.CmdIdAck").read_value()
            if ack == self.cmd_id:
                result = await self.node("Status.CmdResult").read_value()
                reason = await self.node("Status.RejectReason").read_value()
                return result, reason
            await asyncio.sleep(0.1)
        # Do not blindly resend: read the state first, because the command may have executed
        raise TimeoutError(f"No acknowledgment for command id {self.cmd_id}")

class StateHandler:
    def datachange_notification(self, node, val, data):
        # Queue the event for the execution engine; keep this callback short
        print(f"State change on {node}: {val}")

async def start_charge(url, base):
    async with Client(url=url) as client:
        ph = PhaseClient(client, base)
        sub = await client.create_subscription(500, StateHandler())     # 500 ms publishing interval
        await sub.subscribe_data_change(ph.node("Status.State"))
        params = {
            "MaterialCode": ("PRD-1042-SUGAR", ua.VariantType.String),
            "Target_kg":    (500.0, ua.VariantType.Float),
            "SlowPoint_kg": (480.0, ua.VariantType.Float),
            "CutOff_kg":    (498.5, ua.VariantType.Float),
            "TolPct":       (1.0,   ua.VariantType.Float),
        }
        await ph.stage_params(params, set_id=77)
        result, reason = await ph.send(cmd=1, owner="B-2026-0431", operator="jdoe", set_id=77)
        print("ACCEPTED" if result == 1 else f"REJECTED reason={reason}")
        await asyncio.sleep(30)                                         # Observe state changes
```

The mapping of IEC data types to OPC UA types is: `INT` to Int16, `UDINT` to UInt32, `REAL` to Float, `STRING` to String. A mismatch between the written type and the node type is a common cause of rejected writes.

#### Server-Side Records

**Example**

```sql
CREATE TABLE phase_instance (
    phase_inst_id       BIGSERIAL PRIMARY KEY,
    batch_id            VARCHAR(32) NOT NULL,
    unit_id             VARCHAR(32) NOT NULL,
    phase_name          VARCHAR(32) NOT NULL,
    phase_class         VARCHAR(32) NOT NULL,
    phase_class_version VARCHAR(16) NOT NULL,
    param_set_id        BIGINT      NOT NULL,
    expected_state      VARCHAR(12) NOT NULL,   -- What the server believes
    controller_state    VARCHAR(12),            -- Last state read from the controller
    last_update_utc     TIMESTAMP   NOT NULL
);

CREATE TABLE phase_command_log (
    cmd_log_id    BIGSERIAL PRIMARY KEY,
    batch_id      VARCHAR(32) NOT NULL,
    unit_id       VARCHAR(32) NOT NULL,
    phase_name    VARCHAR(32) NOT NULL,
    cmd_id        BIGINT      NOT NULL,
    cmd           VARCHAR(8)  NOT NULL,
    operator_id   VARCHAR(16),
    sent_utc      TIMESTAMP   NOT NULL,
    ack_utc       TIMESTAMP,
    result        VARCHAR(10) CHECK (result IN ('ACCEPTED','REJECTED','TIMEOUT')),
    reject_reason INTEGER,
    UNIQUE (unit_id, phase_name, cmd_id)
);
```

A query to find phases where the server and controller disagree:

```sql
SELECT batch_id, unit_id, phase_name, expected_state, controller_state, last_update_utc
FROM phase_instance
WHERE controller_state IS NOT NULL
  AND expected_state <> controller_state
ORDER BY last_update_utc;
```

**Output**

```text
06:02:10.112Z  B-2026-0431  CHARGE_SUGAR  STAGE  SetId=77  Target=500.0 kg  readback OK
06:02:10.151Z  B-2026-0431  CHARGE_SUGAR  CMD    id=412 START  operator=jdoe
06:02:10.203Z  B-2026-0431  CHARGE_SUGAR  ACK    id=412 result=ACCEPTED
06:02:10.260Z  B-2026-0431  CHARGE_SUGAR  STATE  IDLE -> RUNNING
06:04:31.870Z  B-2026-0431  CHARGE_SUGAR  STATE  RUNNING -> HELD  exc=1  (controller initiated)
06:04:31.905Z  B-2026-0431  AGITATE       CMD    id=118 HOLD  (propagation rule H-12)
06:06:12.400Z  B-2026-0431  CHARGE_SUGAR  CMD    id=413 RESTART operator=asmith  ACCEPTED
06:09:40.020Z  B-2026-0431  CHARGE_SUGAR  RECORD seq=1893 type=MATERIAL actual=500.3 kg  ACKED
```

**Key Points**

- The server **persists the command before sending it** (write-ahead). After a restart it can tell which commands were sent but never acknowledged, and it resolves them by reading the phase state rather than resending.
- The unique key `(unit_id, phase_name, cmd_id)` supports idempotent logging.
- A **timeout on acknowledgment** is not a failure of the phase. The correct next step is to read the state and ownership and then decide.
- Keep subscription callbacks short and move work to a queue, so a slow handler does not delay other notifications.

### Parameters and Recipe Data Flow

#### Flow of Recipe Information

1. The master recipe (versioned and approved) is held on the server.
2. When a batch is created, the server creates a **control recipe** for that batch, binds the equipment (late binding), and resolves formula values and scaling.
3. When each phase is about to start, the server resolves its parameters (including actual material lots, from point-of-use verification) and writes them to the phase's staged area.
4. The phase interface validates the values and copies them to the active area when Start is accepted.
5. During and after the phase, report parameters (actual quantities, times, maximum values) flow back and are stored in the batch record.
6. Output parameters can feed later phases as inputs.

#### Parameter Categories

| Category | Direction | Examples |
| --- | --- | --- |
| Input | Server to phase | Target quantity, setpoint, timer value, material code, lot ID |
| Output | Phase to server (used downstream) | Final weight used to adjust the next addition |
| Report | Phase to server (record only) | Actual duration, max temperature, scale ID |
| Process variable limits | Server to phase | Deviation limit, timeout |

**Key Points**

- Keep material codes, quantities, and limits as **parameters**, not hard-coded values in controller logic, so recipes can change without changing and revalidating controller code.
- The controller should still validate **ranges and relationships** (for example, slow-down point not above cut-off). The server's recipe check does not replace the controller's last-line check.
- Pass **units of measure explicitly**, or fix them in the phase class definition. Unit mismatches between server and controller are a classic integration defect.
- Include a **parameter set ID** so the batch record can prove which values were in force.

#### Phase Class Definition

A machine-readable phase class definition lets the server configure the interface automatically and lets validation compare the definition against the controller.

**Example**

```json
{
  "phaseClass": "CHARGE_BY_WEIGHT",
  "classVersion": "1.3",
  "interfaceVersion": 2,
  "parameters": [
    {"name": "MaterialCode", "type": "STRING", "direction": "IN"},
    {"name": "Target_kg",    "type": "REAL", "direction": "IN", "unit": "kg", "min": 0.001, "max": 5000.0},
    {"name": "SlowPoint_kg", "type": "REAL", "direction": "IN", "unit": "kg", "min": 0.0,   "max": 5000.0},
    {"name": "CutOff_kg",    "type": "REAL", "direction": "IN", "unit": "kg", "min": 0.0,   "max": 5000.0},
    {"name": "TolPct",       "type": "REAL", "direction": "IN", "unit": "%",  "min": 0.0,   "max": 10.0}
  ],
  "reports": [
    {"name": "Actual_kg", "type": "REAL", "unit": "kg"},
    {"name": "Duration_s", "type": "REAL", "unit": "s"}
  ],
  "exceptions": [
    {"code": 1, "text": "Scale bad quality",     "severity": "RECOVERABLE", "restartAllowed": true},
    {"code": 2, "text": "Valve feedback fault",  "severity": "RECOVERABLE", "restartAllowed": true},
    {"code": 3, "text": "Step timeout",          "severity": "RECOVERABLE", "restartAllowed": true}
  ],
  "commPolicy": "HOLD",
  "restartPolicy": "RESUME"
}
```

### Equipment Arbitration and Ownership

When several batches compete for the same units, equipment modules, lines, or utilities, someone must decide who may use what. The server performs **arbitration** and the controller enforces it through ownership.

#### Allocation Types

| Type | Meaning | Example |
| --- | --- | --- |
| Exclusive | One batch at a time | Reactor, weigh vessel |
| Shared with limit | Up to a maximum number of concurrent users | Shared transfer line with a defined capacity |
| Shared, non-conflicting | Concurrent use by different batches is acceptable | Utility header |
| Unit-bound | The equipment is acquired along with a unit | Agitator module inside a tank unit |

#### Acquisition Rules

- **Acquire all required equipment together** (all or nothing) before a procedure starts, or in a defined global order. Piecemeal acquisition in differing orders can deadlock two batches.
- Include a **timeout and escalation** when a request is blocked, and consider priority with aging so low-priority batches do not wait forever.
- **Release** equipment when the procedure ends, including when it is stopped or aborted. Leaked reservations are a frequent cause of "unit busy" faults.
- Check **equipment readiness** at allocation: cleaning status, calibration status, and operating mode.
- After a server restart, **rebuild reservations** from the database and the controllers' ownership flags before allowing new allocations.

#### Ownership States

| Owner | Meaning | Commands from server |
| --- | --- | --- |
| None | Free; phase idle | Start allowed |
| Batch | Controlled by a batch (the batch ID is echoed) | Allowed if the batch ID matches |
| Manual | Operator has taken local control | Rejected |

Operator takeover (switching to manual) requires rules: the server must be told, the batch should be held or the current phase completed, and returning to automatic must be an explicit, recorded action.

**Key Points**

- Both layers hold ownership information: the **server decides**, and the **controller enforces and reports**. A discrepancy is an exception to resolve, not to overwrite silently.
- Never let two batches share an exclusive unit because one reservation was lost. The controller's owner echo is the final safeguard.
- Record manual interventions with operator identity so the batch record shows which steps were manual.

### Event and Report Upload

Batch records need time-stamped events and results that arrive **complete, in order, and exactly once**, even when communication is interrupted. The standard approach is **store-and-forward**: the controller places each record, with a sequence number and a source time stamp, into a retentive queue, and removes it only after the server acknowledges that sequence number.

| Record Content | Examples |
| --- | --- |
| Phase events | State transitions with reason codes |
| Material records | Material code, lot, planned and actual quantity, scale ID |
| Parameter snapshots | Maximum temperature, final pressure |
| Operator actions in manual mode | Manual valve operation, local setpoint changes, with operator ID |
| Interface events | Rejected commands, heartbeat loss and restoration, restart events |

Upload rules:

1. The controller assigns a **monotonic sequence number** and a **UTC source time stamp** at the moment of the event.
2. The server reads the head record, stores it with a **unique key** on `(source_id, sequence)`, and then writes the acknowledged sequence number.
3. A record read twice is harmless because of the unique key.
4. A **queue overflow** raises an alarm. Silent overwriting destroys the record's completeness.
5. After a reconnection, the server resumes from the last acknowledged sequence number and checks for **gaps**.

[Inference] A queue depth that allows for the longest planned or expected communication outage is appropriate, but the actual depth depends on the event rate and the outage assumption. Size it from those figures.

### Supervision, Heartbeat, and Communication Loss

#### Heartbeat Design

Each side increments a counter at a fixed period and watches the other side's counter. A counter that stops changing for longer than a timeout indicates a stalled participant, a dead link, or a frozen process. A counter is better than a toggled bit because a counter shows that new values are arriving, and it works with subscriptions that report changes.

The timeout should be several heartbeat periods, and it must also exceed the longest legitimate pause of the other side, such as a server failover:

$$T_{\text{hb,timeout}} \ge k \cdot T_{\text{hb,period}}, \qquad T_{\text{hb,timeout}} > T_{\text{failover}}$$

A factor of $k$ of 3 or more is common. [Inference] A timeout that is too short creates nuisance communication-loss events, and one that is too long delays the response to a real loss. Choose the value from measured link and failover behavior.

#### Communication-Loss Policy

The correct response to a lost server depends on what the phase is doing. The policy is defined per phase class from the hazard and quality assessment.

| Policy | Behavior | Suitable When |
| --- | --- | --- |
| Continue | The phase runs to its natural end; no new commands are accepted; results are queued | Short phases with a safe, self-contained completion |
| Hold | The phase moves to Holding and then Held | Phases where unsupervised continuation risks quality |
| Abort | The phase aborts to a safe state | Rare; where unsupervised continuation is unsafe |
| Safe-state specific | Run a defined shutdown sequence | Exothermic or hazardous processes |

```mermaid
stateDiagram-v2
    [*] --> CommOK
    CommOK --> CommLost : Heartbeat timeout
    CommLost --> PolicyContinue : Policy Continue
    CommLost --> PolicyHold : Policy Hold
    CommLost --> PolicyAbort : Policy Abort
    PolicyContinue --> Waiting : Phase completes, new commands refused
    PolicyHold --> Waiting : Phase held
    PolicyAbort --> Waiting : Phase aborted
    Waiting --> Resync : Heartbeat restored
    Resync --> CommOK : Server reconciles state, ownership, record queue
```

**Key Points**

- Communication loss is **logged as an event** in both layers, with times.
- After communication returns, the system enters a **resynchronization** step. Commands are not accepted until the server has reconciled the state.
- Interlocks and safety functions continue to operate throughout a loss because they never depend on the server.
- Do not let a degraded mode continue silently. It should be visible to operators and recorded in the batch record.

### Synchronization and Recovery

#### Server Restart or Failover

After a server restart, the database holds the server's belief about each batch and phase, and the controllers hold the physical truth. The server reconciles them before it resumes control.

1. Reconnect, re-create subscriptions, and read every phase's status block.
2. Compare the controller state, owner, and parameter set ID with the database.
3. Resolve each mismatch using the rules below, and log every resolution.
4. Read the record queues from the last acknowledged sequence number and acknowledge them.
5. Resolve commands that were sent but never acknowledged by reading the state.
6. Rebuild equipment reservations from the controllers' owner flags and the database.
7. Resume scheduling and execution only after reconciliation is complete.

| Situation | Typical Resolution |
| --- | --- |
| Server expects Running, controller shows Running, same owner | Adopt and continue |
| Server expects Running, controller shows Complete | Record completion and report data, then advance the procedure |
| Server expects Running, controller shows Held with an exception | Accept the controller's state, notify the operator, apply the hold rules |
| Server expects Idle, controller shows Running with a known batch owner | Adopt the phase into the batch (a command was executed but not recorded) and flag it for review |
| Controller owner is unknown or not in the database | Raise an exception for the operator and supervisor; do not command |
| Controller owner is Manual | Show the manual status; do not command until released |
| Controller parameter set ID differs from the database | Flag a possible parameter inconsistency for quality review |

#### Controller Restart

A restart of the controller in mid-batch is detected through the restart counter in the status block (and a restart event in the record queue). On the controller side, phases that were active come up in a **Held** state and are not resumed automatically. The server detects the counter change and treats the affected phases as held by exception. Restart then requires re-verification of conditions and explicit authorization. Retention capacity and behavior and the state of the outputs after a restart vary by controller platform and configuration, so verify them and test them on the actual system.

#### Network Interruption

Both sides continue as dictated by their policies. On reconnection the server performs the same reconciliation as after a restart, and the controller uploads the queued records. Duplicate delivery is handled by unique keys.

**Key Points**

- **Never resume automatically** into process-active states after a restart without reconciliation and, where required, operator authorization.
- When the server and controller disagree about **physical state**, trust the controller. When they disagree about **procedural intent or history**, trust the server's database, then investigate.
- Every automatic resolution is a **recorded event**. Reviewers must be able to see that a reconciliation happened.

### Controller-Initiated State Changes and Batch-Level Coordination

Phases can change state without a server command: an exception moves a phase to Held, a safety function aborts it, or an operator operates it locally. The server **subscribes** to the status block and reacts to these changes.

| Controller Event | Typical Server Reaction |
| --- | --- |
| Phase goes to Held with an exception code | Notify the operator; log the cause; apply batch rules, for example, hold dependent phases |
| Phase goes to Aborted | Mark the step failed; hold the procedure; prompt for disposition |
| Phase completes | Read report parameters; advance the procedure; release equipment if the unit procedure ended |
| Owner changes to Manual | Hold the batch step; show manual status; record the operator |
| Controller restart counter changes | Treat active phases as held; start reconciliation |

Rules for **propagating a hold** (for example, holding a heating phase if an agitation phase holds) can be implemented at the server for cross-unit dependencies and in the controller for tightly coupled equipment in the same unit. Tight couplings that affect safety or quality belong in the controller so they work even without the server.

### Security and Access Control

| Measure | Purpose |
| --- | --- |
| Authenticated and encrypted sessions (for example, OPC UA with signed and encrypted messages and certificate trust lists) | Prevent unauthorized access and tampering |
| Least-privilege write access | The server can write only the command and staged areas, and nothing else |
| Read-only exposure of status and report data | Prevent accidental modification |
| Network segmentation between enterprise, server, and control networks | Limit the attack surface and the effect of failures [Unverified: follow the site's security standards and applicable guidance such as IEC 62443] |
| Separate service accounts per server instance | Attribute actions and support revocation |
| Operator attribution at the server, passed in the command block | The record shows which person initiated a command, although the controller sees only the server identity |
| Command auditing | Every command, acknowledgment, and rejection is logged |
| Time synchronization (for example, NTP) | Consistent time stamps across systems |
| Controlled changes to the interface | Configuration changes follow change control |

**Key Points**

- A compromised or misconfigured server must not be able to bypass controller interlocks. Ensure the interface offers only commands to the phase, never direct output forcing.
- The authenticated user is verified at the server (login, authority level, electronic signature). The controller trusts the authenticated server session and the ownership rules.
- Certificate expiry is an operational hazard. Track expiry dates and renew before they lapse, since an expired certificate can cause a loss of communication.

### Redundancy and Scalability

| Topic | Practice |
| --- | --- |
| Server redundancy | Active and standby servers sharing a database; the standby takes over by reconciling state as for a restart; commands are idempotent |
| Controller redundancy | A redundant controller pair appears as one device to the server; verify that retained data, queue contents, and command identifiers survive a switchover |
| Network redundancy | Redundant paths; heartbeat timeouts that allow for switchover time |
| Database availability | Replication or clustering; the server must tolerate a short database outage by buffering |
| Scaling | Group tags into structures or blocks, use subscriptions, separate high-frequency trend data from phase handshakes, and size servers per vendor guidance |
| Standard templates | A phase class library with one interface definition per class, instantiated by configuration rather than copied code |

### Versioning and Configuration Management

- Give the interface a **version number** (`IfVersion`), and have the server check it at connection time. A mismatch should block batch start for the affected units.
- Version **phase classes** and record the class version in the batch record with each phase instance.
- Keep the **server configuration** (phase class definitions, equipment mappings, reason codes) and the **controller program** under version control with coordinated releases.
- Treat changes to commands, states, parameters, or exception codes as **controlled changes** that need impact assessment and regression testing.
- Maintain a **compatibility matrix** of server version, interface version, and phase class versions.
- Prefer **adding** parameters with defaults over changing existing meanings, and deprecate old interface versions deliberately.

### Diagnostics and Observability

| Diagnostic | Use |
| --- | --- |
| Heartbeat status and age | Detect stalled participants |
| Session and subscription status | Detect session loss and failed re-subscription |
| Command latency (send to acknowledgment) | Track performance and set timeouts |
| Rejected command counts by reason | Reveal configuration or logic problems |
| Record queue depth and oldest age | Detect upload problems before overflow |
| Sequence gap detection | Detect lost records |
| State mismatch list (expected vs. controller state) | Highlight inconsistency |
| Restart counters | Reveal unplanned controller restarts |
| Interface version per unit | Confirm compatibility |
| Time-sync status | Detect drift that damages record ordering |

Surface these on an engineering diagnostic display and as alarms with appropriate priority, so a degrading interface is detected before it affects a batch.

### Failure Handling

| Failure Scenario | Recommended Design |
| --- | --- |
| Server unavailable | Controllers follow the per-phase policy; records queue locally; the server reconciles on return |
| Network outage | Same as above; both sides log the loss and restoration |
| Command written but no acknowledgment | Read state and ownership; resend only if the command is shown not to have been executed |
| Duplicate command delivery | Controller ignores an unchanged command identifier |
| Command identifier reused after a server restart | Persist the counter with write-ahead; a different value is treated as new, an identical one as a duplicate |
| Partial parameter write | Read-back verification and a matching set ID before Start |
| Wrong data type written | Typed writes and a write-result check; fail the start and log |
| Stale status (subscription stopped) | Staleness check on update time or the controller heartbeat; treat as unknown |
| Bad-quality status value | Treat as unknown; block commands that depend on it |
| Controller restart mid-phase | Phases come up Held; the server detects the restart counter and requires re-verification |
| Server and controller disagree on state | Reconcile with the rules above; flag for review |
| Two servers commanding the same phase | Ownership and batch ID checks reject the second; use a single active server |
| Record queue overflow | Alarm; consider inhibiting new batch starts until cleared |
| Clock jump or drift | UTC source time stamps plus sequence numbers preserve ordering; log clock changes |
| Certificate expiry or revocation | Monitoring and early renewal; clear alarms for session failures |
| Interface version mismatch | Block start; require alignment of versions |
| Manual takeover during a batch | Controller owner switches to Manual; the server holds the batch step and records the takeover |

### Design Procedure

1. **Decide the integration model** and the location of each piece of logic, using the responsibility split above.
2. **Define phase classes** with their parameters, reports, exceptions, restart rules, and communication policy.
3. **Specify the interface contract**: data items, types, units, handshakes, reason codes, and versioning.
4. **Choose transport and security** (protocol, session security, segmentation, accounts) and size the load.
5. **Design the namespace** to mirror the physical model, and generate configuration from phase class definitions.
6. **Define arbitration rules** (allocation types, acquisition order, release, readiness checks).
7. **Design record upload** with sequence numbers, source time stamps, acknowledgment, and queue sizing.
8. **Define supervision**: heartbeat periods, timeouts, and communication-loss policy per phase class.
9. **Define recovery**: server restart, failover, controller restart, and network loss reconciliation rules.
10. **Implement using templates** for the phase interface block and server-side clients.
11. **Test** each handshake, failure mode, and recovery path, including concurrent faults.
12. **Validate and control changes**, and review diagnostics after go-live.

### Validation and Testing

| Test Case | Expected Result |
| --- | --- |
| Normal Start, run, and completion | Command accepted, state changes published, report parameters stored |
| Start with mismatched parameter set ID | Rejected with the set ID reason; the phase stays Idle |
| Start with parameters out of range | Rejected with the range reason |
| Start while another batch owns the phase | Rejected with the ownership reason |
| Command with the wrong batch ID | Rejected; no state change |
| Same command identifier written twice | Executed once; no repeated action |
| Command acknowledgment delayed beyond timeout | Server reads state before resending; no double execution |
| Staged parameters edited during a run | Running phase unaffected (active copy) |
| Hold, Restart, Stop, and Abort in each allowed state | Transitions follow the state model |
| Command not valid in the current state | Rejected with the state reason |
| Controller-initiated hold due to an exception | Server shows the cause, logs it, applies batch hold rules |
| Server heartbeat stops (policy Hold) | Phase holds; event logged on both sides |
| Server heartbeat stops (policy Continue) | Phase completes; new commands refused; records queue |
| Server heartbeat restored | Resynchronization; commands accepted only after reconciliation |
| Server restart mid-batch | State reconciled from the controller; no lost or duplicated commands |
| Server failover | Standby adopts state; commands remain idempotent |
| Controller power cycle during Running | Phase returns Held; restart counter increments; no unattended resume |
| Network outage for N minutes | Records queue and arrive complete and in order |
| Record read twice | One database row (unique key) |
| Queue overflow | Alarm raised; overflow visible in the batch record |
| Manual mode selected locally | Server commands rejected; owner shown as Manual |
| Bad-quality status value | Treated as unknown; dependent commands blocked |
| Interface version mismatch | Batch start blocked |
| Unauthorized write attempt on a read-only item | Denied and logged |
| Certificate expiry simulation | Session loss detected, alarm raised, controller policy applied |
| Latency and load at full tag count | Meets the timing and throughput requirements with margin |

### Best Practices and Common Pitfalls

**Best Practices**

- Use the **phase** as the control boundary, and keep the server out of direct device control.
- Give every command a **unique, monotonically increasing identifier**, written last, and acknowledged by an echo written last.
- Make every cross-network exchange **idempotent**, and design for repeated, lost, and delayed messages.
- Use **held values and counters**, not momentary bits, and check data **quality** on every read.
- **Stage, verify, and commit** parameters, and copy them to an active area at Start.
- Enforce **ownership** in the controller, and echo it so the server can verify it.
- Define the **communication-loss policy per phase class** from the hazard and quality assessment.
- Treat the controller as authoritative for **physical state** and the server for **procedural history**, and implement an explicit reconciliation procedure.
- Use **store-and-forward records** with sequence numbers and source time stamps in UTC.
- Generate server configuration from **phase class definitions**, and keep interface versions explicit.
- Secure the interface with authenticated, encrypted sessions and least-privilege writes.
- Monitor **latency, queue depth, heartbeat, and mismatches**, and alarm on degradation.
- Test **failure and recovery paths** as deliberately as normal operation.

**Common Pitfalls**

- Letting the server write directly to equipment outputs or setpoints and bypassing the phase.
- Using one-scan pulses for commands that cross a network, so they are missed by subscriptions.
- Treating a Bad-quality value as zero or FALSE.
- Resending a command after an acknowledgment timeout without checking whether it executed.
- Reusing command identifiers after a server restart.
- Assuming a structure write is atomic without verifying it on the platform.
- Editing parameters in a shared area that a running phase reads.
- Allowing automatic resumption into Running after a controller restart.
- Losing equipment reservations at a server restart and double-allocating a unit.
- Letting communication loss pass without a defined, tested response.
- Hard-coding material codes, quantities, or limits in controller logic.
- Mismatched units, data types, or byte layouts between server and controller.
- Timeouts taken from typical latency rather than measured worst case.
- Altering interface definitions without versioning and regression testing.
- Relying on the server for interlocks or safety functions.
- Ignoring certificate expiry until a session fails during production.

**Conclusion**

Batch server and controller integration succeeds when responsibilities are cleanly split and every exchange is designed for failure. The server owns recipes, scheduling, arbitration, procedural sequencing, and history. The controller owns the phase logic, interlocks, and physical safe states. The phase interface connects them with validated, idempotent handshakes, verified parameters, enforced ownership, supervised heartbeats, and store-and-forward records. Defined communication-loss policies and explicit reconciliation after server or controller restarts keep the system consistent through outages. Versioned interface definitions, secure sessions, diagnostics, and thorough testing of the failure paths are what allow the integration to be trusted in production.

**Related Topics**

- ISA-88 Phase State Model and Phase Logic Design
- Batch Exceptions and Hold Logic
- Batch Reports and Traceability
- Material and Ingredient Tracking
- Equipment Modules, Control Modules, and Interlock Design
- Equipment Arbitration and Resource Allocation in Batch Systems
- OPC UA Information Modeling, Subscriptions, and Security
- ISA-95 and MES Integration with ERP and LIMS
- Recipe Management, Versioning, and Change Control
- Store-and-Forward Data Buffering and Idempotent Messaging
- Server and Controller Redundancy and Failover Design
- Modular Process Automation and Service-Based Orchestration
- Industrial Network Segmentation and IEC 62443 Security
- Computerized System Validation and Interface Testing