## Data Consistency and Handshaking

### Overview

**Data consistency** means that a block of related values read by one device is a coherent snapshot, and not a mixture of old and new values caused by the transfer being interrupted by a writer. **Handshaking** is a control protocol of request and acknowledge signals that coordinates who may write and who may read a shared block, so that data is only consumed when it is complete and valid.

In PLC communication, consistency problems appear because:

- A multi-word value (a `DINT`, `REAL`, `LREAL`, `STRUCT`, or array) is moved in several machine operations or network transactions.
- The sender and receiver run in different tasks with different scan times and priorities.
- A protocol transfers data in fragments (for example, Modbus register limits per request, or message instructions with a maximum payload).
- Interrupts or higher-priority tasks preempt a copy operation.
- Network updates arrive asynchronously to the scan cycle.

**Key Points**

- A single scan-cycle update is not automatically atomic across tasks, across devices, or across multiple network requests.
- Atomicity is guaranteed only within the unit the platform documents (typically a single word or a single block transferred by one dedicated instruction). Confirm this in the vendor documentation.
- Handshaking converts an unsafe asynchronous transfer into a controlled, sequenced one.
- Every handshake needs a defined **timeout**, **error path**, and **reset behavior** to avoid deadlock.
- Consistency of data and liveness of a link are separate concerns. A heartbeat proves the sender is alive, and consistency mechanisms prove that the data is a coherent set.

### Types of Data Inconsistency

| Problem | Cause | Symptom |
| --- | --- | --- |
| **Torn read** | Reader copies a multi-word value while the writer changes it | A `DINT` or `REAL` has a high word from the new value and a low word from the old one |
| **Torn write** | Writer is interrupted or the transfer is split, so the block is partially updated | Receiver sees half-new, half-old structure |
| **Skewed snapshot** | Related values are sampled at different times | A flow and a total do not match, or a position and a status disagree |
| **Lost update** | Two writers write the same location, and one overwrites the other | A command disappears, or a counter misses increments |
| **Stale data** | The receiver reads a block that was not refreshed | Process acts on old values with no error shown |
| **Duplicate processing** | Receiver processes the same message twice | A command or batch is executed twice |
| **Out-of-order arrival** | Fragments or messages arrive in a different order than sent | Corrupted reassembly |
| **Byte or word order mismatch** | Different endianness or register order between devices | Values look plausible but are wrong by large factors |

### Illustration of a Torn Read

A 32-bit value moves from `0x0000FFFF` to `0x00010000`, which flips many bits at once. If the reader copies the low word before the update and the high word after it, the reader obtains `0x0001FFFF`, a value that never existed.

$$V_{read} = (H_{new} \ll 16) \;|\; L_{old}$$



$$0x0001FFFF = (0x0001 \ll 16) \;|\; 0xFFFF$$

The error magnitude can be large when the change crosses a word boundary, which is why a torn read of a position, a setpoint, or a totalizer can cause sudden jumps.

### Where Inconsistency Occurs

```mermaid
flowchart LR
    A[Producer Task] -->|writes block| B[Shared Memory or Network Buffer]
    B -->|reads block| C[Consumer Task]
    D[Higher-Priority Interrupt] -.preempts copy.-> A
    D -.preempts copy.-> C
    E[Network Fragmentation] -.splits transfer.-> B
    F[Different Scan Times] -.asynchronous access.-> B
```

### Consistency Techniques

#### 1. Single Atomic Unit

Keep the value within the largest unit the platform guarantees atomic. A `BOOL`, `WORD`, or single register is commonly atomic. [Inference] Whether a `DINT` or `REAL` transfer is atomic depends on the CPU architecture, the memory access width, and the runtime, so verify it in the product documentation before relying on it.

Where a value must be larger than the atomic unit, use one of the techniques below.

#### 2. Single-Writer Rule

Assign exactly one writer to each data block. The other devices only read. This removes lost updates and simplifies the consistency analysis. When two devices need to send information to each other, use two separate blocks, one in each direction.

#### 3. Double Buffering

The producer writes into an inactive buffer and then switches an index. The consumer always reads from the active buffer, which the producer is not modifying.

```pascal
VAR
    arrBuffer   : ARRAY[0..1] OF ST_Data;   // Two copies of the data block
    iWriteIdx   : INT := 0;                  // Buffer the producer writes to
    iActiveIdx  : INT := 0;                  // Buffer the consumer reads from (single atomic word)
END_VAR

// Producer
arrBuffer[iWriteIdx] := stNewData;           // Write the full block to the inactive buffer
iActiveIdx := iWriteIdx;                     // Publish by switching the index (one atomic word)
iWriteIdx  := 1 - iWriteIdx;                 // Next write goes to the other buffer

// Consumer
stLocal := arrBuffer[iActiveIdx];            // Reads the block that is not being written
```

This works when the index switch is atomic and when the consumer finishes copying before the producer writes the same buffer again. If the consumer is slower than two producer cycles, add a sequence-counter check (below).

#### 4. Sequence Counter (Seqlock Pattern)

The producer increments a counter before and after writing the block. The consumer reads the counter before and after copying and accepts the copy only if both counter values are equal and even.

```pascal
// Producer
uiSeq := uiSeq + 1;          // Becomes odd: write in progress
stShared := stNewData;       // Update the block
uiSeq := uiSeq + 1;          // Becomes even: write complete

// Consumer
REPEAT
    uiSeqStart := uiSeq;
    stLocal    := stShared;
    uiSeqEnd   := uiSeq;
UNTIL (uiSeqStart = uiSeqEnd) AND ((uiSeqStart MOD 2) = 0)
END_REPEAT
```

Note that a loop with a retry count limit is preferable in a PLC, because an unbounded `REPEAT` can extend the scan time and trigger a watchdog fault. A common approach is to try up to 3 times and flag a consistency fault afterwards. The seqlock pattern also depends on the compiler and runtime not reordering the reads and writes. Behavior varies by platform.

#### 5. Checksum or CRC Validation

The producer appends a checksum computed over the payload. The consumer recomputes it and accepts the block only if the values match. This detects torn reads and transmission corruption without any handshake, at the cost of computation.

$$C = \left( \sum_{i=0}^{N-1} D_i \right) \bmod 2^{16}$$

A simple sum catches many torn blocks but is weak against some error patterns. A CRC-16 or CRC-32 gives much stronger detection. A checksum detects inconsistency but does not recover the correct data, so the consumer must either retry or keep the last valid block.

#### 6. Handshake-Gated Transfer

The producer holds the block stable while a "data valid" flag is set. The consumer reads only while the flag is set, then acknowledges. This is the main technique covered in the remainder of this reference.

#### 7. Dedicated Platform Mechanisms

Many platforms provide features for consistent transfer, for example consistent-data I/O modules, consistent-data transfer instructions, or global data blocks with a specified consistency length. [Unverified] Exact names and the maximum consistent length vary by vendor and CPU model, so check the manufacturer's documentation for the platform in use.

### Handshaking Fundamentals

A handshake uses at least two signals:

- **Request (REQ)** or **Data Valid**: set by the sender to say "the block is ready."
- **Acknowledge (ACK)** or **Done**: set by the receiver to say "I have taken the block."

#### Two-Phase (Four-Edge) Handshake

The most common and robust form is the four-phase, full-handshake sequence:

1. Sender writes the data, then sets **REQ = 1**.
2. Receiver sees REQ = 1, reads the data, then sets **ACK = 1**.
3. Sender sees ACK = 1, then clears **REQ = 0**.
4. Receiver sees REQ = 0, then clears **ACK = 0**.

After step 4 both signals are 0 and a new transfer may begin.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>S: Write data block
    S->>R: REQ = 1
    R->>R: Read data block
    R->>S: ACK = 1
    S->>R: REQ = 0
    R->>S: ACK = 0
    Note over S,R: Idle. Next transfer may start
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" font-family="sans-serif" font-size="12">
<title>Four-Phase Handshake Timing (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">Four-Phase Handshake Timing (svg_diagram)</text>

<text x="40" y="62" fill="currentColor">DATA</text>

<rect x="120" y="45" width="60" height="24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />

<rect x="180" y="45" width="400" height="24" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />

<text x="380" y="62" text-anchor="middle" fill="currentColor">stable and valid</text>

<rect x="580" y="45" width="140" height="24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />

<text x="40" y="122" fill="currentColor">REQ</text>

<path d="M120,135 L220,135 L220,105 L460,105 L460,135 L720,135" fill="none" stroke="currentColor" stroke-width="2" />

<text x="40" y="192" fill="currentColor">ACK</text>

<path d="M120,205 L300,205 L300,175 L540,175 L540,205 L720,205" fill="none" stroke="currentColor" stroke-width="2" />

<g stroke="#d9534f" stroke-width="1" stroke-dasharray="3 3">
<line x1="220" y1="40" x2="220" y2="225" />
<line x1="300" y1="40" x2="300" y2="225" />
<line x1="460" y1="40" x2="460" y2="225" />
<line x1="540" y1="40" x2="540" y2="225" />
</g>
<g fill="#d9534f" text-anchor="middle">
<text x="220" y="242">1. REQ rises</text>
<text x="300" y="258">2. ACK rises</text>
<text x="460" y="242">3. REQ falls</text>
<text x="540" y="258">4. ACK falls</text>
</g>
</svg>

**Rules that make the handshake safe**

- The data must be written **before** REQ is set, and must remain unchanged until ACK is seen.
- The receiver reads the data **before** ACK is set.
- Neither side changes its signal until it observes the other side's response. Level-based (not pulse-based) signals tolerate unequal scan times.
- A new transfer starts only when both signals are 0.

#### Two-Phase (Toggle) Handshake

Instead of returning both signals to 0, each side toggles its signal to indicate "new request" and "request taken." The sender toggles REQ, and the receiver toggles ACK to match. A transfer is pending whenever `REQ <> ACK`.

- Advantage: half the number of signal changes, which is useful on slow links.
- Disadvantage: a lost or duplicated change can desynchronize the two sides, and the state after a restart is ambiguous. A reset procedure is mandatory.

#### Comparison

| Aspect | Four-phase (level) | Two-phase (toggle) |
| --- | --- | --- |
| Signal changes per transfer | 4 | 2 |
| Idle state is well defined | Yes (both 0) | No (equal, but either value) |
| Recovery after restart | Simple | Needs explicit resynchronization |
| Tolerance to unequal scan times | High | Medium |
| Typical use | PLC-to-PLC, PLC-to-robot, PLC-to-SCADA command channels | High-rate streams where bandwidth matters |

### Handshake Implementation: Sender (Structured Text)

```pascal
TYPE E_TxState :
(
    TX_IDLE := 0,
    TX_WAIT_ACK,
    TX_WAIT_ACK_CLEAR,
    TX_DONE,
    TX_ERROR
);
END_TYPE

FUNCTION_BLOCK FB_HandshakeSender
VAR_INPUT
    bStart      : BOOL;                  // Rising edge starts a transfer
    stTxData    : ST_Payload;            // Data to send
    bRxAck      : BOOL;                  // ACK from receiver
    tAckTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    stTxBlock : ST_Payload;              // Data block exposed to the receiver
    bTxReq    : BOOL;                    // REQ to receiver
    bDone     : BOOL;                    // Pulses TRUE for one scan on success
    bError    : BOOL;
    eState    : E_TxState := TX_IDLE;
END_VAR
VAR
    rtStart  : R_TRIG;
    tonAck   : TON;
    tonClear : TON;
END_VAR

rtStart(CLK := bStart);
bDone := FALSE;

tonAck  (IN := (eState = TX_WAIT_ACK),       PT := tAckTimeout);
tonClear(IN := (eState = TX_WAIT_ACK_CLEAR), PT := tAckTimeout);

CASE eState OF
    TX_IDLE:
        bError := FALSE;
        IF rtStart.Q AND NOT bRxAck THEN      // Start only when the receiver is idle
            stTxBlock := stTxData;            // 1. Write data first
            bTxReq    := TRUE;                // 2. Then raise REQ
            eState    := TX_WAIT_ACK;
        END_IF

    TX_WAIT_ACK:
        IF bRxAck THEN
            bTxReq := FALSE;                  // 3. Receiver has taken the data: drop REQ
            eState := TX_WAIT_ACK_CLEAR;
        ELSIF tonAck.Q THEN
            bTxReq := FALSE;                  // Timeout: abort and flag the error
            bError := TRUE;
            eState := TX_ERROR;
        END_IF

    TX_WAIT_ACK_CLEAR:
        IF NOT bRxAck THEN                    // 4. Receiver has released ACK
            eState := TX_DONE;
        ELSIF tonClear.Q THEN
            bError := TRUE;
            eState := TX_ERROR;
        END_IF

    TX_DONE:
        bDone  := TRUE;
        eState := TX_IDLE;

    TX_ERROR:
        bTxReq := FALSE;
        IF NOT bStart THEN                    // Wait for the start command to be released, then retry
            eState := TX_IDLE;
        END_IF
END_CASE
```

### Handshake Implementation: Receiver (Structured Text)

```pascal
TYPE E_RxState :
(
    RX_IDLE := 0,
    RX_ACKED,
    RX_ERROR
);
END_TYPE

FUNCTION_BLOCK FB_HandshakeReceiver
VAR_INPUT
    bRxReq      : BOOL;                  // REQ from sender
    stRxBlock   : ST_Payload;            // Data block from sender
    tReqTimeout : TIME := T#2S;          // Maximum time REQ may stay high after ACK
END_VAR
VAR_OUTPUT
    bTxAck     : BOOL;                   // ACK to sender
    stRxData   : ST_Payload;             // Latched copy of the received data
    bNewData   : BOOL;                   // One-scan pulse: new data is available
    bValid     : BOOL;                   // TRUE after a validated reception
    uiRxCount  : UINT;
    eState     : E_RxState := RX_IDLE;
END_VAR
VAR
    tonRel : TON;
END_VAR

bNewData := FALSE;
tonRel(IN := (eState = RX_ACKED), PT := tReqTimeout);

CASE eState OF
    RX_IDLE:
        IF bRxReq THEN
            stRxData  := stRxBlock;           // Read first (copy the whole block)
            // Optional: validate checksum or range here before accepting
            bValid    := TRUE;
            bNewData  := TRUE;
            uiRxCount := uiRxCount + 1;
            bTxAck    := TRUE;                // Then acknowledge
            eState    := RX_ACKED;
        END_IF

    RX_ACKED:
        IF NOT bRxReq THEN                    // Sender has dropped REQ: release ACK
            bTxAck := FALSE;
            eState := RX_IDLE;
        ELSIF tonRel.Q THEN                   // Sender never released REQ
            bTxAck := FALSE;
            eState := RX_ERROR;
        END_IF

    RX_ERROR:
        IF NOT bRxReq THEN                    // Recover when REQ returns to 0
            eState := RX_IDLE;
        END_IF
END_CASE
```

Behavioral notes:

- The receiver copies the block **once**, into a local latched structure, and then works from the local copy. It never processes data directly from the shared block.
- Because a held REQ is not re-processed while the receiver is in `RX_ACKED`, duplicate processing is prevented.
- The sender and receiver should run at similar or known scan times. If the receiver's scan is much slower than the sender's timeout, the sender may time out before the receiver acts. Include the receiver's scan in the timeout calculation, as in the next section.

### Handshake Timeout Calculation

The sender's ACK timeout must exceed the worst-case time for the receiver to see REQ, process, and answer:

$$T_{ack} = T_{net,max} + T_{scan,rx} + T_{proc} + T_{net,max} + T_{scan,tx} + T_{margin}$$

where $T_{net,max}$ is the worst-case one-way network latency (counted twice for the round trip), $T_{scan,rx}$ and $T_{scan,tx}$ are the receiver and sender scan times, $T_{proc}$ is the receiver's processing time, and $T_{margin}$ is a safety allowance.

**Example**

- $T_{net,max} = 40\ \text{ms}$
- $T_{scan,rx} = 30\ \text{ms}$
- $T_{scan,tx} = 20\ \text{ms}$
- $T_{proc} = 10\ \text{ms}$
- $T_{margin} = 100\ \text{ms}$

$$T_{ack} = 40 + 30 + 10 + 40 + 20 + 100 = 240\ \text{ms}$$

A rounded setting such as `T#250MS` or `T#300MS` is suitable. The maximum sustained transfer rate is limited by the full handshake cycle:

$$f_{max} \approx \frac{1}{T_{cycle}}, \quad T_{cycle} \approx 2\,(T_{net} + T_{scan,tx} + T_{scan,rx})$$

For the values above, $T_{cycle} \approx 2 \cdot (40 + 20 + 30) = 180\ \text{ms}$, so about 5 transfers per second at best.

### Handshaking with a Sequence Number

Level-based handshakes prevent duplicates within one link session. Adding a **message sequence number** protects against duplicates and loss across restarts and retries, and allows the receiver to report which message it has taken.

```pascal
// Sender
uiTxSeq     := uiTxSeq + 1;             // Increment for each new message
stTxBlock.uiSeq := uiTxSeq;
// ... write the data, then set REQ ...

// Receiver (inside the accept step)
IF stRxBlock.uiSeq = uiLastAcceptedSeq THEN
    // Duplicate (retry of an already accepted message): acknowledge, do not process again
    bTxAck := TRUE;
ELSIF stRxBlock.uiSeq = uiLastAcceptedSeq + 1 THEN
    // Expected message: accept and process
    stRxData        := stRxBlock;
    uiLastAcceptedSeq := stRxBlock.uiSeq;
    bNewData        := TRUE;
    bTxAck          := TRUE;
ELSE
    // Gap in the sequence: raise a diagnostic, decide whether to accept or request resend
    bSeqGap := TRUE;
END_IF

// The receiver returns uiLastAcceptedSeq to the sender, so the sender can confirm
// exactly which message was taken.
```

Use unsigned arithmetic and explicit wrap handling, for example skipping 0 on rollover, as in any counter-based scheme.

### Command-Status Handshake (Typical Application)

A frequent pattern is a **command channel** between a supervisory system (a master PLC, an HMI, a SCADA, or a robot controller) and a machine PLC. A command word carries the request, a status word reports the result, and a handshake ensures each command is executed once.

| Word | Direction | Content |
| --- | --- | --- |
| `Cmd.Request` | Master to machine | Command code, for example 1 = Start, 2 = Stop, 3 = Load Recipe |
| `Cmd.Param[0..n]` | Master to machine | Command parameters, written before the request is set |
| `Cmd.Strobe` | Master to machine | REQ, set after the code and parameters are written |
| `Sts.Ack` | Machine to master | ACK |
| `Sts.Busy` | Machine to master | Command accepted and executing |
| `Sts.Done` | Machine to master | Command completed successfully |
| `Sts.Error` / `Sts.ErrCode` | Machine to master | Command rejected or failed, with reason |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Accepted : Strobe = 1, command valid, machine ready
    Idle --> Rejected : Strobe = 1, command invalid or machine not ready
    Accepted --> Busy : Ack = 1
    Busy --> Done : Execution completed
    Busy --> Failed : Execution error
    Done --> Idle : Strobe = 0, Ack cleared
    Failed --> Idle : Strobe = 0, error acknowledged
    Rejected --> Idle : Strobe = 0, Ack cleared
```

```pascal
// Machine PLC: command executor
rtStrobe(CLK := Cmd.Strobe);

CASE eCmdState OF
    CMD_IDLE:
        Sts.Ack := FALSE;
        Sts.Busy := FALSE;
        IF rtStrobe.Q THEN
            // Latch the command and parameters into local variables
            iCmdLocal   := Cmd.Request;
            arrParamLoc := Cmd.Param;
            IF fnValidate(iCmdLocal, arrParamLoc) AND bMachineReady THEN
                Sts.Ack  := TRUE;
                Sts.Busy := TRUE;
                eCmdState := CMD_EXECUTE;
            ELSE
                Sts.Error   := TRUE;
                Sts.ErrCode := 16#0001;     // Rejected
                Sts.Ack     := TRUE;
                eCmdState   := CMD_WAIT_RELEASE;
            END_IF
        END_IF

    CMD_EXECUTE:
        // Run the command using the latched local copies only
        IF bCmdFinished THEN
            Sts.Busy := FALSE;
            Sts.Done := TRUE;
            eCmdState := CMD_WAIT_RELEASE;
        END_IF

    CMD_WAIT_RELEASE:
        IF NOT Cmd.Strobe THEN              // Master released the strobe
            Sts.Ack   := FALSE;
            Sts.Done  := FALSE;
            Sts.Error := FALSE;
            eCmdState := CMD_IDLE;
        END_IF
END_CASE
```

The machine copies the command and parameters into local variables on acceptance, and executes only from those copies. This prevents parameters from changing mid-execution if the master starts writing the next command.

### Multi-Word and Multi-Register Transfers

Protocols that move data in registers (for example Modbus holding registers) transfer each register atomically, but a block spanning several registers or several requests has no consistency guarantee. Typical measures:

1. **Single request per block**: Fit the block into one request when the protocol allows it, because one request typically reads a contiguous range at one moment in the server's memory. [Inference] Whether the server snapshots that range atomically relative to its own scan depends on the server's implementation.
2. **Valid flag handshake**: Place the payload first and a `Valid` flag or sequence word last. The producer sets the flag after the payload is stable. The consumer reads payload and flag in the same request and discards the payload if the flag is not valid.
3. **Sequence word at both ends**: Put a sequence number at the start and an identical copy at the end of the block. The consumer accepts the block only if both copies match, which detects a block updated during the read.
4. **Checksum word**: Place a CRC word at the end of the block.

```plaintext
Block layout (32 words):
    Word 0       : Sequence number (head)
    Word 1..30   : Payload
    Word 31      : Sequence number (tail), written last by the producer

Producer write order: Word 1..30, then Word 0, then Word 31.
Consumer accepts the block only when Word 0 = Word 31.
```

**Word and byte order.** Two 16-bit registers carrying a 32-bit value or a `REAL` can be ordered as high-word-first or low-word-first, and the bytes within each word can be swapped. There is no universal convention across devices, so document the order and test it with known values, for example verify that the `REAL` value `1.0` (`0x3F800000` in IEEE 754 single precision) arrives as expected.

### Combining Consistency, Handshake, and Liveness

```mermaid
flowchart TD
    A[Producer prepares data] --> B[Write payload and sequence number]
    B --> C[Compute checksum]
    C --> D[Set REQ]
    D --> E{ACK before timeout?}
    E -- Yes --> F[Clear REQ, wait ACK clear]
    E -- No --> G[Abort, raise handshake timeout fault]
    F --> H[Transfer complete]
    G --> I[Retry or enter safe state]
    H --> A
    J[Heartbeat counter] -.supervises link liveness.-> E
```

The three mechanisms address different failures:

| Mechanism | Detects or prevents |
| --- | --- |
| Handshake | Reading data before it is ready, overwriting unread data, duplicate processing |
| Sequence number / checksum | Torn blocks, duplicates, lost or reordered messages, corruption |
| Heartbeat and timeout | A silent or stopped partner, a dead link, a stalled application |

### Resetting and Recovery

Deadlocks occur when both sides wait for each other, for example after one side restarts in the middle of a handshake. Prevent them with these rules:

- **Initialize to the idle state**: At startup, both sides set REQ and ACK to 0 and enter the idle state.
- **Timeouts on every wait**: Each waiting state has a timer and an error exit, as in the sender above.
- **Sender aborts, receiver follows**: When the sender aborts a transfer, it drops REQ. The receiver sees REQ = 0 and returns to idle regardless of its own state.
- **Master reset signal**: Provide an explicit reset input that forces both state machines to idle.
- **Detect a restarted partner**: A change of a "session ID" or "boot counter" sent with the heartbeat tells the other side to discard any half-finished transfer and resynchronize.
- **Retry limit**: After a set number of failed retries, stop and raise a persistent fault instead of retrying indefinitely.

### Platform Considerations

- **Task and scan alignment**: If the sender and receiver logic run in different tasks, the data exchange between the tasks needs the same consistency treatment as an external link. [Inference] Preemptive multitasking runtimes can interrupt a copy in the middle, while cooperative or single-task runtimes may not, so check the task model of the platform.
- **I/O update points**: Input images are normally updated at the start of the scan and outputs at the end, so a handshake bit written mid-scan is not visible to the network until the end of the scan. Count this in the timing budget.
- **Interrupt and fast tasks**: Variables shared with an interrupt or fast task need atomic access or a protection mechanism, such as interlocked instructions or a lock supplied by the runtime.
- **Message instructions and async blocks**: Instructions that transfer data asynchronously report completion by Done and Error bits. Use these bits as the handshake instead of assuming that the transfer completed on the scan the instruction was called.
- **Consistency lengths**: Some hardware provides consistent transfer only up to a maximum number of bytes. Check the product documentation for the limit and split larger blocks with the techniques above.

### Common Pitfalls

1. **Setting REQ before the data is written.** The receiver reads an old block. Write data first, then REQ.
2. **Changing data while REQ is high.** The data may be mid-read by the receiver. Keep it stable until ACK.
3. **Using pulses instead of levels.** With unequal scan times, a one-scan pulse can be missed. Use level signals held until acknowledged.
4. **No timeout in a waiting state.** A missing ACK locks the sender forever.
5. **Processing directly from the shared block.** The block can change during processing. Copy it to a local structure at accept time.
6. **Reprocessing a held REQ.** The receiver acts on the same message every scan while REQ stays high. Process on a state transition or an edge, not on a level.
7. **Assuming a `REAL` or `DINT` transfer is atomic.** Verify against the platform documentation.
8. **Ignoring word or byte order.** Values are wrong by large factors. Test against known values.
9. **Two writers on one block.** Updates are lost. Use one writer per block, or add an arbitration mechanism.
10. **No resynchronization after restart.** One side sits in a half-finished state. Initialize to idle and use session IDs.
11. **Unbounded retry loops in a scan.** A `REPEAT` or `WHILE` loop for retries can extend the scan time and cause a watchdog fault. Bound the loop count.
12. **Using a handshake as a safety function.** A handshake is not a certified safety mechanism. Use certified safety protocols for safety-rated exchanges.

### Test and Commissioning Checklist

- Send values that cross word boundaries (for example `0x0000FFFF` to `0x00010000`) at a high rate and confirm that the receiver never observes a torn value.
- Run with unequal scan times, and with the receiver artificially slowed down, to confirm that the handshake tolerates the difference.
- Interrupt the transfer in each state, by stopping the sender, stopping the receiver, and pulling the cable, and confirm that timeouts, error flags, and recovery work.
- Restart either side during a transfer and confirm there is no deadlock and no duplicate execution.
- Send a duplicate message and an out-of-sequence message and confirm the sequence logic reacts as designed.
- Corrupt one payload word and confirm the checksum rejects the block.
- Measure the real handshake cycle time and compare it with the calculated $T_{ack}$ and $T_{cycle}$.
- Verify word and byte order with known test values for each data type used.
- Confirm all fault and diagnostic information reaches the HMI or logging system.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Ownership | One writer per block, and separate blocks per direction |
| Ordering | Write data first, then REQ. Read data first, then ACK |
| Signal type | Use levels held until acknowledged, not single-scan pulses |
| Local copy | Copy accepted data to a local structure and process only the copy |
| Timeouts | Every wait has a timeout calculated from latency and scan times |
| Integrity | Use sequence numbers and CRC or checksum for multi-word blocks |
| Recovery | Initialize to idle, support reset, and detect partner restart |
| Large data | Use double buffering, head and tail sequence words, or valid flags |
| Diagnostics | Expose handshake state, error codes, retry counts, and cycle times |
| Verification | Test torn reads, duplicates, timeouts, restarts, and byte order before go-live |
| Safety | Do not rely on a plain handshake for safety functions |

**Conclusion**

Reliable PLC-to-PLC and PLC-to-system data exchange needs more than moving values from one address to another. Consistency techniques ensure that a block is a coherent snapshot, and handshaking ensures that each block is produced, taken, and processed exactly once and in order. Combined with sequence numbers, checksums, timeouts, and a liveness heartbeat, they produce a transfer that is predictable under unequal scan times, network delays, and partner restarts. Details such as the size of atomic transfers, task preemption behavior, and I/O update timing vary by platform and firmware, so verify them against vendor documentation and test on the real system.

**Related Topics**

- Heartbeat and timeout handling
- Atomic operations and shared memory between tasks
- Word order, byte order, and endianness in industrial protocols
- Consistent data transfer in PROFINET and PROFIBUS
- Modbus TCP register mapping and multi-register values
- EtherNet/IP implicit and explicit messaging data handling
- Producer-consumer and publish-subscribe data models
- CRC and checksum algorithms for PLC data blocks
- Message queues and ring buffers in PLC programming
- State machine design for communication sequences
- Idempotent commands and retry strategies
- Functional safety communication (PROFIsafe, CIP Safety)