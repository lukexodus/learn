## Request and Acknowledge Handshake Patterns


### Overview

A PLC program rarely works alone. It exchanges commands, data, and status with other parts of the system: other PLC tasks, other controllers, drives, robots, HMI and SCADA clients, MES and database systems, vision systems, and barcode or label-printing devices. These parties run **asynchronously**: they have different cycle times, they are scheduled at different moments, and they may be connected through links that delay, duplicate, or lose updates. A **handshake** is a defined exchange of signals in which one party (the **requester**, also called the master, client, or producer) asks for an action and another party (the **responder**, also called the slave, server, or consumer) signals that it has seen, accepted, and completed the action. Each step in the exchange is confirmed by the other party, so neither side has to guess whether the other saw its signal.

Without a handshake, typical failures include:

- A one-scan pulse sent to a slower task is never seen.
- A command bit held TRUE is executed repeatedly, or again after a restart.
- A new setpoint is read while it is only half written (some words old, some new).
- A requester starts the next job while the responder still works on the previous one.
- A result is read before it is valid.

**Key Points**

- A handshake turns an unreliable "signal" into a reliable "transaction" with a defined beginning, acceptance, completion, and release.
- The core rule is that **a signal is held until the other side confirms it, and the confirmation is held until the original signal is withdrawn**. This is the *four-phase* (return-to-zero) handshake.
- Each shared variable should have **one writer**. The requester writes request-side variables, the responder writes response-side variables.
- Data must be valid **before** the request is raised and must stay unchanged **until** the responder has accepted it.
- Every handshake needs a **timeout** and a defined **abort/recovery** path, because the other party can fail, restart, or be disconnected in the middle of an exchange.
- Every handshake needs defined **startup and restart behavior**, so that stale request bits are not misinterpreted as new commands.
- A handshake provides *coordination*, not *safety*. Safety-related functions must use certified safety protocols and hard-wired or safety-rated paths, not a standard handshake alone.
- Code samples use IEC 61131-3 Structured Text in CODESYS-style syntax. Function names, edge-detection instructions, task behavior, and atomicity guarantees vary by platform and version, so verify against your vendor documentation.

---

### 1. Fundamentals

#### 1.1 Why Handshakes Are Needed in a Scan-Based System

A PLC samples and updates signals once per scan. Two programs with scan times $T_{A}$ and $T_{B}$ see each other's variables only at their own sampling instants. A pulse of duration $t_{p}$ written by program A is guaranteed to be seen by program B only if it lasts longer than B's worst-case sampling interval:

$$t_{p} > T_{B,max} + T_{transport}$$

where $T_{transport}$ is the delay of any link (fieldbus, network, OPC UA, gateway) in between. A handshake removes this timing dependency: the request is held until it is acknowledged, regardless of how long that takes.

#### 1.2 Signal Roles

| Signal | Written By | Meaning | Typical Name |
| --- | --- | --- | --- |
| Request | Requester | "Please perform an action" | `Req`, `Execute`, `Start`, `Command` |
| Acknowledge | Responder | "Request seen and accepted" | `Ack`, `Accepted`, `Busy` |
| Done | Responder | "Action completed successfully" | `Done`, `Complete` |
| Error | Responder | "Action failed" | `Error`, `Fault`, `ErrorId` |
| Busy | Responder | "Action in progress" | `Busy`, `Active` |
| Ready | Responder | "Able to accept a new request" | `Ready`, `Idle` |
| Data | Requester (command data) or Responder (result data) | Payload | `Data`, `Param`, `Result` |

#### 1.3 Level, Edge, and Toggle Semantics

| Style | Request Is Recognized By | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Level** (held) | Request is TRUE | Simple, self-holding, easy to monitor | Can be re-executed if not cleared; a stuck TRUE blocks new requests |
| **Edge** (rising) | False-to-true transition | Executes once per transition | Edge can be missed if the responder runs slower than the pulse; needs a stored previous value |
| **Toggle** (change) | Request bit differs from its previous value | Every change is a new request, no return-to-zero needed | If two toggles occur between samples, one request is lost |
| **Counter** (sequence) | Request counter differs from acknowledge counter | Tolerates rate differences, detects multiple pending requests | Needs a counter wrap policy and one counter per direction |

#### 1.4 Notation Used in Timing Diagrams

In the timing sequences below, `Req` is written by the requester, `Ack` by the responder. A rising edge is written ↑ and a falling edge ↓.

---

### 2. Basic Handshake Patterns

#### 2.1 Two-Phase (Pulse Request)

The simplest exchange: the requester sends a request, and the responder sends back one acknowledgment.

Sequence: `Req` ↑ → responder acts → `Ack` ↑. No defined release exists, so the requester has to decide on its own when the exchange is over.

This pattern is acceptable only when both sides execute in the same task and in a known order. Between independent tasks, controllers, or network clients it is fragile.

#### 2.2 Four-Phase (Return-to-Zero) Handshake

The robust level-based pattern. Each side withdraws its signal only after the other side has responded.

```mermaid
sequenceDiagram
    participant R as Requester
    participant S as Responder
    R->>S: 1. Req = TRUE (data valid)
    S->>R: 2. Ack = TRUE (request accepted, data copied)
    R->>S: 3. Req = FALSE (request withdrawn)
    S->>R: 4. Ack = FALSE (ready for next request)
    Note over R,S: Next request may start only after step 4
```

Timing of one complete cycle:

| Step | Requester Writes | Responder Writes | Meaning |
| --- | --- | --- | --- |
| 0 | `Req = 0` | `Ack = 0` | Idle |
| 1 | `Req = 1` | `Ack = 0` | Request raised, data valid |
| 2 | `Req = 1` | `Ack = 1` | Responder accepted |
| 3 | `Req = 0` | `Ack = 1` | Requester saw the acknowledge, releases |
| 4 | `Req = 0` | `Ack = 0` | Responder saw the release, ready |

**Key Points**

- The pair (`Req`, `Ack`) passes through four states in a fixed order. Any other combination, such as `Req = 0` with `Ack = 1` that appears while the requester has not yet sent anything, indicates a fault or a restart.
- The responder must clear `Ack` only **after** it sees `Req` cleared. Otherwise, a quick requester could see `Ack` drop before it has noticed it.
- The requester must not raise `Req` again until it sees `Ack = 0`. This prevents it from mistaking the previous acknowledgment for a new one.

**Example**

Requester side (state machine):

```pascal
TYPE E_ReqState : (Idle := 0, Raised, Released) UINT; END_TYPE
```

```pascal
FUNCTION_BLOCK FB_Requester
VAR_INPUT
    bTrigger  : BOOL;               // application wants to send (level, any duration)
    bAck      : BOOL;               // from the responder
    tTimeout  : TIME := T#2S;
END_VAR
VAR_OUTPUT
    bReq      : BOOL;               // to the responder
    bDone     : BOOL;               // one-scan pulse: transaction completed
    bTimedOut : BOOL;               // one-scan pulse: no acknowledge in time
    bBusy     : BOOL;
END_VAR
VAR
    eState : E_ReqState := E_ReqState.Idle;
    rtTrg  : R_TRIG;
    tonAck : TON;
    tonRel : TON;
END_VAR

rtTrg(CLK := bTrigger);
bDone := FALSE;
bTimedOut := FALSE;

tonAck(IN := (eState = E_ReqState.Raised), PT := tTimeout);
tonRel(IN := (eState = E_ReqState.Released), PT := tTimeout);

CASE eState OF
    E_ReqState.Idle:
        bReq := FALSE;
        IF rtTrg.Q AND NOT bAck THEN       // only start when the responder is idle
            bReq := TRUE;                  // data must already be valid
            eState := E_ReqState.Raised;
        END_IF

    E_ReqState.Raised:
        IF bAck THEN
            bReq := FALSE;                 // withdraw the request
            eState := E_ReqState.Released;
        ELSIF tonAck.Q THEN
            bReq := FALSE;                 // abandon: no acknowledge in time
            bTimedOut := TRUE;
            eState := E_ReqState.Idle;
        END_IF

    E_ReqState.Released:
        IF NOT bAck THEN
            bDone := TRUE;                 // handshake fully closed
            eState := E_ReqState.Idle;
        ELSIF tonRel.Q THEN
            bTimedOut := TRUE;             // responder never released
            eState := E_ReqState.Idle;
        END_IF
END_CASE

bBusy := (eState <> E_ReqState.Idle);
```

Responder side:

```pascal
FUNCTION_BLOCK FB_Responder
VAR_INPUT
    bReq       : BOOL;               // from the requester
    bReady     : BOOL;               // application can accept now (not busy, no fault)
END_VAR
VAR_OUTPUT
    bAck       : BOOL;               // to the requester
    bAccepted  : BOOL;               // one-scan pulse: take the data now
END_VAR

bAccepted := FALSE;

IF bReq AND NOT bAck AND bReady THEN
    bAccepted := TRUE;               // copy the data in this scan
    bAck := TRUE;
ELSIF NOT bReq AND bAck THEN
    bAck := FALSE;                   // requester released, close the handshake
END_IF
```

**Output**: one transaction, scan by scan (both sides in the same task, requester executed first).

| Scan | `bTrigger` | `bReq` | `bAck` | `bAccepted` | Requester State |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | 1 | 0 | 0 | Raised |
| 2 | 0 | 1 | 1 | 1 | Raised → Released (sees `bAck` next call) |
| 3 | 0 | 0 | 1 | 0 | Released |
| 4 | 0 | 0 | 0 | 0 | Released → Idle, `bDone` pulses |

The exact scan numbers depend on the execution order of the two blocks and on any task or network delay. The sequence of states does not.

#### 2.3 Request/Acknowledge/Done (Three-Level Command Handshake)

When the action takes noticeable time (a move, a print job, a recipe load), separating *acceptance* from *completion* lets the requester know that the command was taken while the work continues. PLCopen motion function blocks follow this style with `Execute`, `Busy`, `Done`, `Error`, `CommandAborted`.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Requested: Req rises and Ready
    Requested --> Busy: Ack set, data copied
    Busy --> Done: Action finished
    Busy --> Error: Action failed
    Done --> Idle: Req falls, Done cleared
    Error --> Idle: Req falls, Error cleared
```

Behavioral rules (PLCopen-style, an established convention but still application-defined):

- The command is triggered by the **rising edge** of `Execute`. Parameters are sampled on that edge.
- `Busy` is TRUE from acceptance until `Done` or `Error`.
- `Done` and `Error` stay TRUE until `Execute` is set FALSE, and are then reset. If `Execute` was reset before completion, `Done`/`Error` pulse for at least one scan.
- Changing parameters while `Busy` has no effect on the running command. A new rising edge is needed to apply new parameters.

**Example**

```pascal
FUNCTION_BLOCK FB_Command
VAR_INPUT
    bExecute : BOOL;
    diParam  : DINT;
    bAbort   : BOOL;
END_VAR
VAR_OUTPUT
    bBusy    : BOOL;
    bDone    : BOOL;
    bError   : BOOL;
    wErrorId : WORD;
END_VAR
VAR
    rtExec   : R_TRIG;
    diActive : DINT;                // parameter copy used during execution
    tonWork  : TON;                 // stands in for the real action
END_VAR

rtExec(CLK := bExecute);

IF rtExec.Q AND NOT bBusy THEN
    diActive := diParam;            // sample the parameter on the edge
    bBusy := TRUE;
    bDone := FALSE;
    bError := FALSE;
    wErrorId := 0;
END_IF

tonWork(IN := bBusy, PT := T#3S);   // placeholder for the actual work

IF bBusy THEN
    IF bAbort THEN
        bBusy := FALSE;
        bError := TRUE;
        wErrorId := 16#0001;        // aborted
    ELSIF tonWork.Q THEN
        bBusy := FALSE;
        bDone := TRUE;
    END_IF
END_IF

IF NOT bExecute AND NOT bBusy THEN  // release: clear the final status
    bDone := FALSE;
    bError := FALSE;
END_IF
```

Note: a command that finishes in the same scan in which `bExecute` falls would have `bDone` cleared immediately, so the requester would not see it. A production implementation must keep `bDone` or `bError` TRUE for at least one scan after completion, which requires an extra state. The shortened logic above illustrates only the principle.

#### 2.4 Comparing the Basic Patterns

| Property | Two-Phase Pulse | Four-Phase | Request/Ack/Done | Toggle | Counter |
| --- | --- | --- | --- | --- | --- |
| Tolerates different task rates | No | Yes | Yes | Mostly | Yes |
| Detects lost acknowledge | No | Yes (timeout) | Yes (timeout) | Limited | Yes |
| Handles back-to-back requests | Poor | One at a time | One at a time | One at a time | Multiple pending |
| Restart ambiguity | High | Low (both bits known) | Low | High (both values valid) | Medium (needs sync) |
| Complexity | Very low | Low | Medium | Low | Medium |

---

### 3. Data Transfer with Handshake

#### 3.1 The Data-Valid Rule

A handshake protects data only if the order of operations is right. For a requester writing a record to a responder:

1. The requester **writes all data words**.
2. Only then does it **raise `Req`**.
3. The data must not change while `Req` is TRUE or `Ack` is TRUE.
4. The responder **copies** the data when it accepts (when it raises `Ack`).
5. The requester may change the data only after the exchange has fully closed (`Ack` is FALSE again).

Violating step 1 or step 3 allows the responder to read a mix of old and new values (a *torn read*). Order of execution within a scan matters: the data assignment and the request assignment must run in the correct sequence, and when the data is carried over a network, all words must be delivered in a consistent update (consistent I/O area, block transfer, or a single message), not as individually timed variables.

```mermaid
sequenceDiagram
    participant R as Requester
    participant S as Responder
    R->>R: Write Data (all words)
    R->>S: Req = TRUE
    S->>S: Copy Data to local buffer
    S->>R: Ack = TRUE
    R->>S: Req = FALSE
    S->>R: Ack = FALSE
    R->>R: Data may now be changed
```

**Example**: send a recipe record using a four-phase handshake (same PLC, two tasks or two program sections).

```pascal
TYPE ST_Recipe :
STRUCT
    iNumber    : INT;
    diSetpoint : DINT;
    diRamp     : DINT;
END_STRUCT
END_TYPE
```

```pascal
// Requester section
IF bSend AND NOT bReq AND NOT bAck THEN
    stMailbox := stRecipeToSend;      // 1. fill the mailbox completely
    bReq := TRUE;                     // 2. then raise the request
END_IF
IF bReq AND bAck THEN
    bReq := FALSE;                    // 3. responder has the data
END_IF
```

```pascal
// Responder section
IF bReq AND NOT bAck THEN
    stRecipeActive := stMailbox;      // copy first
    bAck := TRUE;                     // then acknowledge
ELSIF NOT bReq AND bAck THEN
    bAck := FALSE;
END_IF
```

#### 3.2 Valid Flags for Result Data

For data returned from the responder (a measurement, a read result), use a **valid** or **done** flag with the same discipline: the data is written first, the flag is raised last, and the flag is cleared when a new request begins or when the requester releases.

#### 3.3 Mailbox with Request and Acknowledge Counters

A counter-based mailbox is the preferred pattern for **external clients** such as SCADA, HMI, MES, or OPC UA, because those clients write asynchronously, possibly several tags in separate operations.

$$new\_request = (req\_counter \ne ack\_counter)$$

Rules:

- The client writes the payload first, then **increments** `req_counter`.
- The PLC detects `req_counter <> ack_counter`, copies the payload, processes it, and then sets `ack_counter := req_counter`.
- The client may submit the next request only when `ack_counter = req_counter`.
- Only the client writes `req_counter`. Only the PLC writes `ack_counter`. This is the single-writer rule.

```pascal
FUNCTION_BLOCK FB_Mailbox
VAR_INPUT
    udReqCounter : UDINT;              // written by the client
    stPayload    : ST_Recipe;          // written by the client BEFORE the counter
    bCanAccept   : BOOL;               // application is ready
END_VAR
VAR_OUTPUT
    udAckCounter : UDINT;              // written only here
    stAccepted   : ST_Recipe;          // snapshot of the accepted payload
    bNewRequest  : BOOL;               // one-scan pulse: stAccepted is new
    bBusy        : BOOL;               // request pending but not yet accepted
END_VAR
VAR
    bPending : BOOL;
END_VAR

bNewRequest := FALSE;
bPending := (udReqCounter <> udAckCounter);

IF bPending AND bCanAccept THEN
    stAccepted := stPayload;           // copy first
    bNewRequest := TRUE;
    udAckCounter := udReqCounter;      // then acknowledge
END_IF

bBusy := bPending AND NOT bNewRequest;
```

**Key Points**

- The client must increment the counter and must **not** write the same value twice. With 32-bit unsigned counters, wrap-around is harmless as long as only equality is compared.
- If the client writes the payload and the counter in different network transactions, the PLC could read the new counter with the old payload. To prevent this, deliver both in one write, use a **checksum or sequence field inside the payload**, or add a "payload complete" word that is written last.
- If the PLC rejects the request (invalid data), it should still acknowledge, but return a **result code** in a separate response field, so the client does not wait until it times out.
- The comparison uses inequality, so a request is not lost even if the PLC samples it many scans later.

#### 3.4 Toggle Handshake

In a toggle handshake the requester inverts a bit to signal a new request, and the responder copies that bit into its acknowledge bit after accepting.

$$new\_request = (req\_toggle \ne ack\_toggle)$$

It is a one-bit variant of the counter mailbox. It needs no return-to-zero phase, which halves the number of signal changes, but it cannot represent two pending requests. On startup, both bits must be initialized to the same value. If one side restarts and re-initializes its bit alone, a phantom request is created or a real request is lost, so a resynchronization rule is needed (for example, the responder sets `ack_toggle := req_toggle` on startup).

---

### 4. Handshake Failure Modes and Their Remedies

```mermaid
flowchart TD
    A[Requester raises Req] --> B{Ack within timeout?}
    B -- Yes --> C[Requester releases Req]
    B -- No --> D[Requester drops Req and flags timeout]
    D --> E[Retry counter below limit?]
    E -- Yes --> A
    E -- No --> F[Raise communication or device fault]
    C --> G{Ack released within timeout?}
    G -- Yes --> H[Transaction complete]
    G -- No --> I[Responder stuck: raise fault, force reset]
```

| Failure | Observable Symptom | Remedy |
| --- | --- | --- |
| Responder never acknowledges | `Req` stays TRUE | Timeout in the requester, drop the request, retry a limited number of times, then fault |
| Responder acknowledges but never releases | `Ack` stays TRUE after `Req` falls | Release timeout, responder watchdog, forced reset of the handshake pair |
| Requester withdraws `Req` before `Ack` | `Ack` appears after `Req` fell | Responder must ignore an acknowledge for a request that no longer exists (requires a latched "accepted" check against current `Req`) |
| Duplicate request | Responder executes twice | Sequence number or request ID, ignore the same ID twice |
| Lost request | No effect observed | Timeout and retry with the same ID |
| Lost acknowledge | Requester retries, responder sees a second request | Idempotent handling: responder recognizes the repeated ID and returns the previous result without re-executing |
| Responder restarts mid-transaction | `Ack` false while requester still waits | Requester timeout and re-send, responder cold-start clears its handshake bits |
| Requester restarts mid-transaction | `Ack` TRUE with `Req` false at startup | Responder clears `Ack` when `Req` is FALSE; requester waits for `Ack = FALSE` before raising a new request |
| Both sides restart | All bits FALSE | Normal idle; no action |
| Stale request after restart | Command executes unexpectedly after power-up | Clear request bits on startup; require a fresh edge or counter change to execute |
| Torn data | Mixed old/new values | Data first, request last; consistent block transfer; sequence field or checksum |
| Link failure | Both sides frozen with last values | Heartbeat monitoring; treat a stopped heartbeat as a link fault and reset the handshake |

**Key Points**

- A timeout is not optional. Without it, a single lost signal can block a machine sequence permanently.
- Make operations **idempotent** where possible, so that a retry after a lost acknowledge does not repeat a physical action such as dispensing twice. Use a request ID and have the responder remember the last ID it completed.
- On a retry, resend the **same** request ID. Use a **new** ID only for a new logical request.

---

### 5. Request IDs, Sequence Numbers, and Idempotence

A level handshake guarantees a single transfer per handshake cycle but cannot distinguish "the same request again" from "a new request with identical content". Adding a **request ID** (a counter or sequence number) allows the responder to:

- Detect **duplicates** (same ID as the last completed request) and return the stored result.
- Detect **gaps** (ID jumped by more than one), which indicates lost requests.
- Match **responses to requests** when several requests are outstanding.

```pascal
FUNCTION_BLOCK FB_IdempotentResponder
VAR_INPUT
    bReq       : BOOL;
    uiReqId    : UINT;                // requester increments per new logical request
    bBusyApp   : BOOL;                // application is executing something
    bAppDone   : BOOL;                // application finished the accepted job
    diAppResult: DINT;
END_VAR
VAR_OUTPUT
    bAck       : BOOL;
    uiAckId    : UINT;                // ID of the request this Ack/Done refers to
    bDone      : BOOL;
    diResult   : DINT;
    bStartApp  : BOOL;                // one-scan pulse: start the application job
    udDuplicates : UDINT;
END_VAR
VAR
    uiLastId   : UINT;
    bHaveLast  : BOOL;
    bActive    : BOOL;
END_VAR

bStartApp := FALSE;

IF bReq AND NOT bAck THEN
    IF bHaveLast AND (uiReqId = uiLastId) THEN
        // Duplicate: already executed or executing. Re-acknowledge, do not start again
        udDuplicates := udDuplicates + 1;
        uiAckId := uiLastId;
        bAck := TRUE;
    ELSIF NOT bBusyApp AND NOT bActive THEN
        uiLastId := uiReqId;
        bHaveLast := TRUE;
        uiAckId := uiReqId;
        bDone := FALSE;
        bActive := TRUE;
        bStartApp := TRUE;
        bAck := TRUE;
    END_IF
ELSIF NOT bReq AND bAck THEN
    bAck := FALSE;
END_IF

IF bActive AND bAppDone THEN
    diResult := diAppResult;
    bDone := TRUE;                    // Done holds until the next accepted request clears it
    bActive := FALSE;
END_IF
```

The requester treats `bDone` as valid only when `uiAckId` equals the ID it sent. A late result for an abandoned older request is then discarded instead of being applied to the new one.

| ID Size | Range | Wrap Behavior |
| --- | --- | --- |
| `USINT` | 256 | Wraps quickly; duplicates detection window is small |
| `UINT` | 65,536 | Adequate for most machine-level exchanges |
| `UDINT` | about 4.29 billion | Practically unique; wrap handled by comparing for equality only |

---

### 6. Handshakes Between Tasks and Controllers

#### 6.1 Within One Task

If both parts of the program run in one task, a handshake can complete in a few scans and the order of execution is known. Document the order (requester before responder, or the reverse) because each ordering changes the number of scans per exchange by one.

#### 6.2 Between Tasks on One Controller

Different tasks can be preempted at arbitrary points. For each handshake variable:

- Assign **one writer**. The requester writes `Req` and the request data; the responder writes `Ack`, `Done`, and result data.
- Do not use read-modify-write operations on bits that are packed into the same word and written by both tasks (for example, setting one bit in a status word from task A while task B clears another bit in the same word). Whether such a bit write is atomic is platform-dependent [Unverified for any specific controller]. Prefer separate `BOOL` variables for each direction.
- Copy multi-word data **inside the handshake window** (while `Req` is TRUE and before `Ack` is raised), so the other task cannot change it during the copy.
- Where the platform provides semaphores, atomic operations, or a defined data exchange point between tasks, use them in preference to hand-built tricks.

#### 6.3 Between Controllers over a Network

Network exchange adds delay, jitter, and loss. Additional measures:

| Measure | Purpose |
| --- | --- |
| Request ID | Duplicate and late-response detection |
| Per-transaction timeout | Detect loss |
| Retry limit | Avoid infinite retry loops |
| Heartbeat counter | Detect stalled partner or dead link |
| Consistent block transfer | Avoid torn reads of multi-word data |
| Connection supervision | Distinguish "no response" from "link lost" |
| Defined behavior on link loss | Safe state, hold state, or abort the transaction |

Common transport mechanisms are produced/consumed tags, cyclic fieldbus I/O data, client/server messaging (Modbus, OPC UA, vendor protocols), and publish/subscribe messaging. Their delivery guarantees (ordering, atomicity of multi-word updates, update rate) differ and are documented by the protocol and the vendor.

#### 6.4 Cyclic I/O Handshake with a Device

Many drives, robots, and vision systems exchange a **control word and status word** through cyclic I/O data. These use the same handshake principle with defined bits. The pattern commonly seen in industrial devices is:

- A **new command** or **trigger** bit toggled or raised by the PLC.
- A **command-acknowledge** bit mirrored by the device.
- Separate **ready**, **busy**, **done**, and **error** status bits.
- A **command ID** or sequence number to pair requests with responses.

The exact bit names, edge behavior, and timing rules are device-specific. Follow the device documentation, and implement the handshake as a state machine that enforces the documented order.

---

### 7. Worked Example: Printer Label Request

**Requirement.** A PLC sends label data to a label printer controller over a network link. The printer exposes a request/acknowledge/done interface through a data block in cyclic exchange.

- The PLC writes the label record (`LabelNo`, `Quantity`, `ProductCode`), then raises `PrintReq`.
- The printer sets `PrintAck` when it has taken the record, and `PrintBusy` while printing.
- When finished, the printer sets `PrintDone` (or `PrintError` with an error code).
- The PLC releases `PrintReq` after the acknowledge. The printer clears `PrintAck` after the release. `PrintDone` and `PrintError` are cleared by the printer at the next accepted request.
- The PLC must time out if no acknowledge arrives in 2 s or no done arrives in 30 s. It retries once on an acknowledge timeout (with the same request ID), then raises a fault.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> LoadData: Print trigger and printer Ready
    LoadData --> RaiseReq: Record written
    RaiseReq --> WaitAck: PrintReq = TRUE
    WaitAck --> WaitDone: PrintAck seen, PrintReq = FALSE
    WaitAck --> RaiseReq: Ack timeout and retries left
    WaitAck --> Fault: Ack timeout and no retries left
    WaitDone --> WaitRelease: PrintDone = TRUE
    WaitDone --> Fault: PrintError or done timeout
    WaitRelease --> Idle: PrintAck = FALSE
    WaitRelease --> Fault: Release timeout
    Fault --> Idle: Operator reset
```

```pascal
TYPE E_PrnState :
(
    Idle := 0,
    LoadData,
    RaiseReq,
    WaitAck,
    WaitDone,
    WaitRelease,
    Fault
) UINT;
END_TYPE
```

```pascal
TYPE ST_Label :
STRUCT
    iLabelNo    : INT;
    iQuantity   : INT;
    sProduct    : STRING(16);
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_LabelPrint
VAR_INPUT
    bTrigger   : BOOL;               // print request from the application
    stLabel    : ST_Label;
    bReset     : BOOL;               // operator fault reset
    // from the printer
    bPrnReady  : BOOL;
    bPrnAck    : BOOL;
    bPrnDone   : BOOL;
    bPrnError  : BOOL;
    wPrnErrId  : WORD;
    uiPrnAckId : UINT;               // ID the printer is answering
END_VAR
VAR_OUTPUT
    // to the printer
    bPrintReq  : BOOL;
    stPrnData  : ST_Label;
    uiPrnReqId : UINT;
    // to the application
    bBusy      : BOOL;
    bJobDone   : BOOL;               // one-scan pulse
    bFault     : BOOL;
    iFaultCode : INT;                // 1 ack timeout, 2 done timeout, 3 printer error, 4 release timeout
    eState     : E_PrnState;
END_VAR
VAR CONSTANT
    C_MAX_RETRY : INT := 1;
END_VAR
VAR
    rtTrg    : R_TRIG;
    tonAck   : TON;
    tonDone  : TON;
    tonRel   : TON;
    iRetry   : INT;
END_VAR

rtTrg(CLK := bTrigger);
bJobDone := FALSE;

tonAck(IN  := (eState = E_PrnState.WaitAck),     PT := T#2S);
tonDone(IN := (eState = E_PrnState.WaitDone),    PT := T#30S);
tonRel(IN  := (eState = E_PrnState.WaitRelease), PT := T#2S);

CASE eState OF
    E_PrnState.Idle:
        bPrintReq := FALSE;
        IF rtTrg.Q AND bPrnReady AND NOT bPrnAck THEN
            eState := E_PrnState.LoadData;
        END_IF

    E_PrnState.LoadData:
        stPrnData := stLabel;                    // 1. all data first
        uiPrnReqId := uiPrnReqId + 1;            // new logical request
        iRetry := 0;
        eState := E_PrnState.RaiseReq;

    E_PrnState.RaiseReq:
        bPrintReq := TRUE;                       // 2. request last (a scan after the data)
        eState := E_PrnState.WaitAck;

    E_PrnState.WaitAck:
        IF bPrnAck AND (uiPrnAckId = uiPrnReqId) THEN
            bPrintReq := FALSE;
            eState := E_PrnState.WaitDone;
        ELSIF tonAck.Q THEN
            bPrintReq := FALSE;
            IF iRetry < C_MAX_RETRY THEN
                iRetry := iRetry + 1;
                eState := E_PrnState.RaiseReq;   // same ID: printer treats it as duplicate
            ELSE
                iFaultCode := 1;
                eState := E_PrnState.Fault;
            END_IF
        END_IF

    E_PrnState.WaitDone:
        IF bPrnError THEN
            iFaultCode := 3;
            eState := E_PrnState.Fault;
        ELSIF bPrnDone AND (uiPrnAckId = uiPrnReqId) THEN
            eState := E_PrnState.WaitRelease;
        ELSIF tonDone.Q THEN
            iFaultCode := 2;
            eState := E_PrnState.Fault;
        END_IF

    E_PrnState.WaitRelease:
        IF NOT bPrnAck THEN
            bJobDone := TRUE;
            eState := E_PrnState.Idle;
        ELSIF tonRel.Q THEN
            iFaultCode := 4;
            eState := E_PrnState.Fault;
        END_IF

    E_PrnState.Fault:
        bPrintReq := FALSE;
        IF bReset THEN
            iFaultCode := 0;
            eState := E_PrnState.Idle;
        END_IF
END_CASE

bBusy  := (eState <> E_PrnState.Idle) AND (eState <> E_PrnState.Fault);
bFault := (eState = E_PrnState.Fault);
```

**Output**: a normal job and a lost-acknowledge job (times illustrative).

| Time | Event | State | `bPrintReq` | `bPrnAck` | Notes |
| --- | --- | --- | --- | --- | --- |
| 0.00 s | Trigger | LoadData → RaiseReq | 0 → 1 | 0 | Data written before the request |
| 0.15 s | Printer accepts | WaitAck → WaitDone | 1 → 0 | 1 | ID matches, request withdrawn |
| 4.20 s | Printer finishes | WaitDone → WaitRelease | 0 | 1 | `PrintDone` seen |
| 4.35 s | Printer clears Ack | WaitRelease → Idle | 0 | 0 | `bJobDone` pulses |
| 10.00 s | Next trigger | RaiseReq | 1 | 0 | New ID |
| 12.00 s | No acknowledge | WaitAck → RaiseReq | 0 → 1 | 0 | Retry with the same ID |
| 14.00 s | Second timeout | Fault | 0 | 0 | `iFaultCode = 1` |

**Key Points**

- The data record is written in `LoadData`, one scan **before** `PrintReq` is raised, which guarantees data-first ordering even if the record is transferred in a separate I/O update. If the record is delivered by a different mechanism than the request bit, add enough delay or a consistent-transfer mechanism, because ordering across independent channels is not guaranteed.
- A retry reuses the request ID, so a printer that saw the first request but whose acknowledge was lost recognizes the duplicate rather than printing twice. This relies on the printer's implementation of idempotent handling, which must be confirmed with the device documentation.
- Every state that waits has a timeout, and every path ends in `Idle` or `Fault`. The request bit is explicitly cleared in `Idle` and `Fault`.

---

### 8. Handshakes with HMI and SCADA Clients

HMI and SCADA clients are asynchronous, may write a command at any time, and may disconnect. Recommended patterns:

| Interaction | Recommended Pattern |
| --- | --- |
| Momentary command (Start, Stop, Reset) | The client sets a command bit; the PLC detects the rising edge, acts, and **clears the bit itself** (PLC-owned reset) or the HMI uses a momentary action with a PLC-side edge detector and a minimum pulse supervision |
| Parameter or recipe download | Counter mailbox (Section 3.3) with payload written first |
| Operator acknowledgment of an alarm | Acknowledge bit with a PLC-side edge, cleared by the PLC after processing |
| Data request (for example, report generation) | Request counter, busy flag, done flag, result code |
| Confirmation of a dangerous action | Two-step: request, PLC displays a prompt and waits for a separate confirm, with a timeout |

**Key Points**

- A command bit that the HMI sets and the PLC clears has **two writers**. Behavior depends on the HMI tag update rate and write mechanism, and a simultaneous HMI write and PLC clear can lose or reapply a command. A counter mailbox (single writer per variable) avoids this.
- Never rely on a held "Start" bit from an HMI as a status. Use a dedicated status tag that the PLC writes.
- On communication loss, define what happens to pending requests. Typical rules: abort a pending parameter transfer, keep a running process in its current state, and require a new request after reconnection.
- Do not let an external client's request directly drive an output. Validate the request in the PLC (mode, interlocks, range) and report the result.

---

### 9. Startup, Restart, and Initialization

| Situation | Risk | Rule |
| --- | --- | --- |
| Cold start | Undefined request bits | Initialize all handshake variables to the idle state |
| Warm restart with retentive bits | A retained `Req` triggers an action after power-up | Do **not** retain request bits; clear them on startup. Retain only data that must survive, and re-validate |
| Requester restarts with `Ack = TRUE` | Requester misreads an old acknowledge | Requester waits for `Ack = FALSE` before raising a request |
| Responder restarts with `Req = TRUE` | Old request executed again | Responder requires a fresh edge or a counter difference after startup; or it initializes `ack_counter := req_counter` |
| Counter mailbox after download | Counters differ at start-up | On first scan: `udAckCounter := udReqCounter`, so no phantom request exists |
| Online change or program download | Mid-transaction state lost | Abort pending transactions, return to idle, require a new request |
| Partner reports "restarted" (boot counter or heartbeat reset) | Orphaned transaction | Abort and resynchronize |

```pascal
IF bFirstScan THEN
    bReq := FALSE;
    bAck := FALSE;
    udAckCounter := udReqCounter;     // accept the client's current value as "already seen"
    bFirstScan := FALSE;
END_IF
```

The mailbox resynchronization above discards one request that the client may have submitted just before the restart. The client detects this through its own timeout and resubmits, which is the correct behavior for an unreliable link.

---

### 10. Interlocking and Resource Arbitration

When several requesters share one responder (a robot, a printer, a shared data channel), the handshake must prevent two requesters from using it at once. Options:

| Method | Description | Notes |
| --- | --- | --- |
| **Single-owner flag** | The responder grants the resource to one requester and stores its ID | Others wait for `Ready` |
| **Request queue** | Requests are queued and served in order | See queue patterns; needs overflow handling |
| **Priority scheme** | Higher-priority requesters are served first | Add aging to avoid starvation |
| **Token passing** | A token circulates between requesters | Token loss needs recovery logic |
| **Lock with timeout** | The requester holds a lock; it expires if the requester stops responding | Prevents a dead requester from blocking others |

```pascal
// Simple arbitration: the first requester to be seen wins; ties resolved by fixed order
IF NOT bLocked THEN
    IF bReqA THEN
        iOwner := 1; bLocked := TRUE;
    ELSIF bReqB THEN
        iOwner := 2; bLocked := TRUE;
    END_IF
END_IF

IF bLocked AND (iOwner = 1) AND NOT bReqA THEN   // owner released
    bLocked := FALSE; iOwner := 0;
END_IF
IF bLocked AND (iOwner = 2) AND NOT bReqB THEN
    bLocked := FALSE; iOwner := 0;
END_IF
```

Fixed ordering makes requester A win whenever both arrive in the same scan, and A can starve B if it re-requests immediately. Use rotating priority or a queue if fairness matters.

---

### 11. Timing and Throughput

A four-phase handshake needs the signals to change in four consecutive steps. If the requester and responder run in the same task and each reacts within one scan, one transaction needs about

$$T_{txn} \approx 4\,T_{cycle}$$

For two sides with different cycle times and a link delay, a conservative estimate is

$$T_{txn} \approx 2\,(T_{req} + T_{resp}) + 2\,T_{link}$$

where $T_{req}$ and $T_{resp}$ are the worst-case scan (or sampling) intervals of each side, and $T_{link}$ is the one-way link delay. The maximum sustainable transaction rate is the inverse of this time:

$$f_{max} \approx \frac{1}{T_{txn}}$$

Treat these as first-order estimates, and measure on the real system.

**Example**: with $T_{req} = T_{resp} = 10\ \text{ms}$ and $T_{link} = 5\ \text{ms}$:

$$T_{txn} \approx 2\,(10 + 10) + 2 \cdot 5 = 50\ \text{ms}$$

so at most about 20 transactions per second can be completed. If higher throughput is needed:

- Use a **counter or queue-based** interface so several requests can be pending.
- Use a **two-phase toggle** exchange, which needs half the signal changes.
- Group several items into a **single block transfer** per handshake.
- Reduce task cycle times or use event-triggered tasks (see the platform notes in Section 12).

**Timeout selection.** A timeout should exceed the worst-case transaction time with margin, but not by so much that real faults are detected slowly:

$$T_{timeout} \ge k \cdot T_{txn,max}, \quad k \approx 2\ \text{to}\ 5$$

The factor is a design heuristic [Inference]; choose it from the consequences of a late fault detection and of a false timeout.

---

### 12. Platform Notes

| Platform | Typical Handshake-Related Facilities |
| --- | --- |
| **CODESYS / TwinCAT** | `R_TRIG`/`F_TRIG`, PLCopen-style function blocks with `Execute`/`Busy`/`Done`/`Error`, and system libraries with semaphores or atomic operations. Interfaces and methods can encapsulate a handshake. |
| **Siemens S7-1200/1500** | `R_TRIG`/`F_TRIG` with instance data, optimized or non-optimized data blocks. Communication blocks (for example, `TSEND_C`, `TRCV_C`, `MB_CLIENT`) use the `REQ`, `DONE`, `BUSY`, `ERROR`, `STATUS` interface: the job starts on a **rising edge of `REQ`**, and `DONE`/`ERROR` are valid for one call after completion. PLC-to-PLC exchange can use consistent data areas and PUT/GET or other mechanisms, according to the CPU configuration. |
| **Rockwell Logix 5000** | `ONS`/`OSR`/`OSF` one-shots with their own storage bits, produced/consumed tags, `MSG` instruction with `EN`, `DN`, `ER`, `ST` bits (the message is triggered on a rung transition and its status bits must be handled before the next trigger). Event tasks can handle fast triggers. |
| **Mitsubishi / Omron / others** | Link-relay and link-register areas with vendor-defined handshake bits, and dedicated communication instructions with completion and error flags. |

For communication instructions with a `REQ`/`DONE`/`BUSY`/`ERROR` interface, the same rules apply as for a hand-built handshake: the call must be made every scan (so the block can track its state), the request must be a clean edge, the parameters must be valid when the edge occurs, and the next job must not start before `BUSY` is cleared. Check the exact status semantics for the firmware version in use.

---

### 13. Testing and Validation

Build a test harness that can simulate a **misbehaving partner**. For each handshake, verify:

| Test | Method | Expected Result |
| --- | --- | --- |
| Normal cycle | Responder behaves ideally | Four-phase sequence in order, `Done` pulse, no timeouts |
| Responder never acknowledges | Hold `Ack` FALSE | Requester times out, drops `Req`, retries, then faults |
| Responder never releases | Hold `Ack` TRUE after `Req` falls | Release timeout, fault |
| Acknowledge arrives late (just under and just over the timeout) | Delay `Ack` | Accepted before the limit, timeout after it |
| Duplicate acknowledge | Pulse `Ack` twice | Second pulse ignored |
| Spurious acknowledge when idle | Raise `Ack` with no request | Ignored or flagged, no state change |
| Requester drops `Req` early | Withdraw before `Ack` | Responder ignores, returns to idle without executing, or completes safely according to the specification |
| Restart of either side mid-transaction | Cold and warm restart at every state | Both sides return to idle, no unwanted execution |
| Stale request at power-up | Power-cycle with `Req` or counter difference present | No execution without a fresh request |
| Data changes while `Req` is TRUE | Modify the payload | Detected (checksum or sequence mismatch) or has no effect, depending on design |
| Back-to-back requests | Trigger immediately after `Done` | Second request only starts after the first has fully closed |
| Different scan rates | Slow the responder task | Handshake still completes, throughput decreases as predicted |
| Link interruption | Disconnect during each phase | Heartbeat or timeout fault, safe recovery |
| Fuzz | Random signal changes for a long period | No deadlock, no invalid state, no unexpected action |

**Invariants worth asserting at runtime:**

- `Ack` and `Done` are never TRUE while the responder is in the idle state with no accepted request.
- The number of accepted requests never exceeds the number of raised requests: $N_{accepted} \le N_{requested}$.
- For counter mailboxes, $ack\_counter$ never advances beyond $req\_counter$: $(req - ack) \bmod 2^{32}$ is small and non-negative.
- A state-machine timeout always leads to a defined state.

Log the **handshake trace** (state, timestamp, request ID, signal values) in a ring buffer so that field problems can be reconstructed.

---

### 14. Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Command executed twice | `Req` held TRUE without edge detection, or `Req` not cleared after acknowledge | Use edge detection or the four-phase release; request ID for idempotence |
| Command never executed | Pulse shorter than the responder's sampling interval | Hold `Req` until `Ack`; use level, counter, or toggle handshake |
| Handshake hangs permanently | Missing timeout, or responder crashed holding `Ack` | Add timeouts in every waiting state; add a forced-reset path |
| Occasional wrong data | Data written after `Req`, or torn multi-word transfer | Write data first; use consistent block transfer, checksum, or sequence field |
| Action happens at power-up | Retained request bit, or counters differ after restart | Clear request bits at startup; resynchronize counters |
| Requests lost under load | Single-slot interface with a fast requester | Use a queue or counter mailbox; apply back-pressure with a `Ready` signal |
| Wrong response applied to a new request | Late response from an older transaction | Include request ID and match it before accepting a response |
| Works in simulation, fails on hardware | Different scan order, task rates, or network delay | Test with realistic delays; remove reliance on scan order |
| HMI command sometimes ignored | Momentary HMI write shorter than PLC sampling, or two writers on the same bit | Counter mailbox; or latch in the PLC and confirm through a status tag |
| `Done` never seen by requester | `Done` cleared in the same scan it was set | Hold `Done` at least one full scan after completion, until the requester releases |
| Retry causes a double physical action | Responder not idempotent | Reuse the request ID on retry; responder returns the stored result for a repeated ID |
| Deadlock between two controllers | Both wait for the other to release first | Define a strict ownership rule and order of release; add timeouts |

---

**Conclusion**

A request/acknowledge handshake converts an informal signal into a controlled transaction between asynchronous parties. The four-phase return-to-zero pattern is the dependable foundation: data first, then the request; acknowledge only after accepting; release only after seeing the acknowledge; clear the acknowledge only after seeing the release. Extending it with a separate completion signal, request IDs, and a counter mailbox covers long-running actions, retries without duplicated effects, and asynchronous external clients. A robust implementation always includes single-writer variables, consistent data transfer, timeouts and retry limits, defined startup and restart behavior, and tests that simulate a misbehaving partner. Handshakes coordinate normal functions, and they do not replace certified safety communication or hard-wired safety circuits. Because scan behavior, task preemption, atomicity guarantees, and communication-block semantics differ between platforms, each implementation must be verified against the vendor documentation and on the target hardware.

**Related Topics**

- Event-driven programming patterns and event queues
- Queues and buffer management
- State machine design and sequencing
- Producer/consumer data exchange between tasks
- PLCopen function block conventions (`Execute`, `Busy`, `Done`, `Error`)
- Communication function blocks (TCP/UDP, Modbus, OPC UA client/server)
- Checksums and CRC calculations for message integrity
- Heartbeat and watchdog supervision of communication links
- Cyclic I/O control words and status words for drives and robots
- Task configuration, priorities, and consistent data access
- Recipe management and data transfer between PLC and MES
- Fault handling, diagnostics, and retry strategies