## Queues and Buffer Management


### Overview

PLC programs run in a **cyclic scan**, while many of the things they interact with are **event-driven** and arrive at irregular times: serial and TCP messages, barcode reads, alarm events, recipe downloads, product tracking events, log records, and commands from SCADA or MES systems. A **buffer** is a block of memory that temporarily holds data. A **queue** is a buffer with an ordering discipline that decouples a *producer* (the source of data) from a *consumer* (the logic that processes it), so that neither has to run at the same rate or at the same moment as the other.

Typical PLC uses include:

- **Communication receive buffers** that assemble messages from arbitrary chunks of bytes.
- **Event and alarm queues** that preserve every event even when several occur within one scan.
- **Product tracking queues** (shift registers) in conveyor, sorting, and packaging lines.
- **Command queues** that serialize requests to a shared resource (a robot, a label printer, a drive parameter channel).
- **Data logging buffers** that smooth bursts of records before they are written to a file or database.
- **Sliding-window buffers** for moving averages, trend data, and signal filtering.

**Key Points**

- PLC memory is fixed at compile or download time. Queues are almost always **statically sized arrays**, not dynamically growing structures.
- Every queue needs an explicit **overflow policy** (reject new data, overwrite oldest data, or raise an alarm) and an explicit **underflow policy** (consumer must check for empty before reading).
- A **ring (circular) buffer** is the standard implementation because enqueue and dequeue cost the same regardless of queue length, and no data is shifted.
- Producer and consumer must be separated by well-defined **handshakes** (counters, flags, or sequence numbers) so that data is neither lost nor processed twice.
- When a producer and a consumer run in **different tasks** (for example, a fast cyclic task and a slower background task), unsynchronized access can corrupt queue state. Use a platform-supported synchronization mechanism or a single-writer-per-index design.
- Code samples use IEC 61131-3 Structured Text in CODESYS-style syntax. Memory limits, array indexing rules, and library functions vary by platform, so verify against your vendor documentation.

---

### 1. Core Concepts

#### 1.1 Queue Disciplines

| Discipline | Retrieval Order | Typical PLC Use |
| --- | --- | --- |
| **FIFO** (first in, first out) | Oldest item first | Messages, events, jobs, log records, product tracking |
| **LIFO** (last in, first out; stack) | Newest item first | Nested operation context, undo steps, temporary save/restore |
| **Priority queue** | Highest priority first, FIFO within a priority | Alarms with severity, urgent commands ahead of routine ones |
| **Deque** (double-ended) | Insert and remove at both ends | Re-queuing a failed job at the front |
| **Sliding window** | Fixed number of most recent samples | Averages, trend buffers, filters |

#### 1.2 Producer and Consumer Roles

```mermaid
flowchart LR
    P1[Producer: serial receive] --> Q[(Bounded queue)]
    P2[Producer: alarm detection] --> Q
    Q --> C[Consumer: processing logic]
    C --> R[Result: process tags, log, outputs]
    Q -. status .-> S[Count, free space, overflow flag, high-water mark]
```

A queue decouples timing. A producer can add several items in one scan, while the consumer can remove a limited number per scan so that the scan time stays predictable.

#### 1.3 Capacity, Rate, and Sizing

Let $\lambda$ be the average arrival rate and $\mu$ the average service (consumption) rate, both in items per second. For the queue to be stable on average,

$$\lambda < \mu$$

If $\lambda \ge \mu$, any finite queue eventually overflows regardless of its size. A finite queue is needed to absorb **bursts**, not sustained overload.

A first-order sizing estimate for a burst of $B$ items arriving in a time $T_b$, while the consumer removes items at rate $\mu$, is

$$N_{min} \approx B - \mu\,T_b$$

Add a safety margin (for example, 25 percent to 100 percent, depending on consequences) and choose the next convenient array size. Verify the choice by measuring the queue's **high-water mark** (maximum observed fill) during commissioning and fault conditions.

**Example**: a scanner can send 20 labels in a burst lasting 0.5 s. The PLC consumes 10 labels per second. Then

$$N_{min} \approx 20 - 10 \cdot 0.5 = 15$$

A capacity of 32 gives roughly 100 percent margin over this estimate.

Because a PLC consumer is serviced once per scan at most (unless it loops), the practical service rate is also bounded by the task cycle time:

$$\mu_{max} \approx \frac{k}{T_{cycle}}$$

where $k$ is the number of items the consumer is allowed to process per scan.

#### 1.4 Overflow and Underflow Policies

| Event | Policy | Behavior | When to Use |
| --- | --- | --- | --- |
| Overflow (queue full, new item arrives) | **Reject newest** | Enqueue fails, a flag is set, the producer is told | Commands and jobs where no item may be silently lost |
| Overflow | **Overwrite oldest** | Oldest item is discarded, newest is stored | Trend buffers, latest-data streams, diagnostics |
| Overflow | **Block (back-pressure)** | Producer waits until space is available | Producers that can wait, such as a request/response sequence |
| Underflow (queue empty, consumer reads) | **Report empty** | Dequeue returns FALSE and no data | Always required |

Reading from an empty queue must never return stale data as if it were valid. A dequeue operation should return a status flag and only write the output item when the flag is TRUE.

---

### 2. Ring Buffer (Circular Queue) Fundamentals

#### 2.1 Structure

A ring buffer is an array of fixed capacity $N$ with two indices: `head` (the position where the next item is written) and `tail` (the position where the next item is read). A third variable, `count`, tracks how many items are stored, which removes the ambiguity between "full" and "empty" that arises when only the two indices are used.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img" font-family="Arial, sans-serif" font-size="13">
<title>Ring buffer with head and tail indices (svg_diagram)</title>
<rect x="0" y="0" width="760" height="260" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Ring Buffer, N = 8, count = 3 (svg_diagram)</text>
<g stroke="#1e3a8a" stroke-width="1.5">
<rect x="60" y="80" width="75" height="50" fill="#ffffff" />
<rect x="135" y="80" width="75" height="50" fill="#ffffff" />
<rect x="210" y="80" width="75" height="50" fill="#bfdbfe" />
<rect x="285" y="80" width="75" height="50" fill="#bfdbfe" />
<rect x="360" y="80" width="75" height="50" fill="#bfdbfe" />
<rect x="435" y="80" width="75" height="50" fill="#ffffff" />
<rect x="510" y="80" width="75" height="50" fill="#ffffff" />
<rect x="585" y="80" width="75" height="50" fill="#ffffff" />
</g>
<g text-anchor="middle" fill="#222222">
<text x="97" y="110">[0] empty</text>
<text x="172" y="110">[1] empty</text>
<text x="247" y="110">[2] A</text>
<text x="322" y="110">[3] B</text>
<text x="397" y="110">[4] C</text>
<text x="472" y="110">[5] empty</text>
<text x="547" y="110">[6] empty</text>
<text x="622" y="110">[7] empty</text>
</g>
<text x="247" y="165" text-anchor="middle" fill="#92400e" font-weight="bold">tail = 2</text>
<text x="247" y="182" text-anchor="middle" fill="#92400e">(next read)</text>
<text x="472" y="165" text-anchor="middle" fill="#166534" font-weight="bold">head = 5</text>
<text x="472" y="182" text-anchor="middle" fill="#166534">(next write)</text>
<line x1="247" y1="140" x2="247" y2="152" stroke="#92400e" stroke-width="2" />
<line x1="472" y1="140" x2="472" y2="152" stroke="#166534" stroke-width="2" />
<text x="380" y="225" text-anchor="middle" fill="#222222">After the last element, indices wrap to 0: next = (index + 1) MOD N</text>
</svg>

#### 2.2 Index Arithmetic

Advance an index with wrap-around:

$$i_{next} = (i + 1) \bmod N$$

The number of free positions is

$$free = N - count$$

When $N$ is a power of two ($N = 2^m$), the modulo can be replaced by a bit mask: $i_{next} = (i + 1) \,\&\, (N - 1)$. This is a micro-optimization that matters little on most PLC CPUs [Inference], so clarity should take priority.

#### 2.3 Array Bounds and Indexing Notes

IEC 61131-3 arrays have declared lower and upper bounds. Using index `0..N-1` makes modulo arithmetic direct. Out-of-range array access can fault the controller or silently corrupt other memory depending on the platform and compiler settings, so validate every index that originates outside the queue code. Platform conventions differ (Siemens `ARRAY[0..N-1]`, Logix zero-based arrays, CODESYS arbitrary bounds), so adjust the formulas if your array starts at 1.

---

### 3. Implementing a Generic Ring Buffer in Structured Text

#### 3.1 Queue of DINT Values

**Example**

```pascal
FUNCTION_BLOCK FB_QueueDint
VAR_INPUT
    bEnqueue   : BOOL;                 // request: add diIn (acts on the rising edge)
    diIn       : DINT;
    bDequeue   : BOOL;                 // request: remove oldest item (rising edge)
    bFlush     : BOOL;                 // clear the queue (rising edge)
    bOverwrite : BOOL := FALSE;        // TRUE = overwrite oldest when full
END_VAR
VAR_OUTPUT
    diOut      : DINT;                 // last dequeued value, valid when bDequeued = TRUE
    bDequeued  : BOOL;                 // one-scan pulse: diOut is valid
    bEnqOk     : BOOL;                 // one-scan pulse: item stored
    bOverflow  : BOOL;                 // one-scan pulse: item rejected or oldest overwritten
    bEmpty     : BOOL;
    bFull      : BOOL;
    iCount     : INT;
    iHighWater : INT;                  // maximum count since last flush
    udDropped  : UDINT;                // number of lost items since last flush
END_VAR
VAR CONSTANT
    C_SIZE : INT := 16;
END_VAR
VAR
    aBuf    : ARRAY[0..15] OF DINT;    // size must equal C_SIZE
    iHead   : INT := 0;
    iTail   : INT := 0;
    rtEnq   : R_TRIG;
    rtDeq   : R_TRIG;
    rtFlush : R_TRIG;
END_VAR

rtEnq(CLK := bEnqueue);
rtDeq(CLK := bDequeue);
rtFlush(CLK := bFlush);

bDequeued := FALSE;
bEnqOk    := FALSE;
bOverflow := FALSE;

IF rtFlush.Q THEN
    iHead := 0;
    iTail := 0;
    iCount := 0;
    iHighWater := 0;
    udDropped := 0;
END_IF

// --- Dequeue first, so that a simultaneous enqueue can use the freed slot ---
IF rtDeq.Q THEN
    IF iCount > 0 THEN
        diOut := aBuf[iTail];
        iTail := (iTail + 1) MOD C_SIZE;
        iCount := iCount - 1;
        bDequeued := TRUE;
    END_IF
END_IF

// --- Enqueue ---
IF rtEnq.Q THEN
    IF iCount < C_SIZE THEN
        aBuf[iHead] := diIn;
        iHead := (iHead + 1) MOD C_SIZE;
        iCount := iCount + 1;
        bEnqOk := TRUE;
    ELSIF bOverwrite THEN
        aBuf[iHead] := diIn;                       // replaces the oldest item
        iHead := (iHead + 1) MOD C_SIZE;
        iTail := (iTail + 1) MOD C_SIZE;           // tail moves with head
        bEnqOk := TRUE;
        bOverflow := TRUE;
        udDropped := udDropped + 1;
    ELSE
        bOverflow := TRUE;                         // reject newest
        udDropped := udDropped + 1;
    END_IF
END_IF

IF iCount > iHighWater THEN
    iHighWater := iCount;
END_IF
bEmpty := (iCount = 0);
bFull  := (iCount = C_SIZE);
```

**Output** (reject-newest mode, capacity 16):

| Action | `iCount` after | Notes |
| --- | --- | --- |
| Enqueue 10, 20, 30 | 3 | `iHead = 3`, `iTail = 0` |
| Dequeue | 2 | `diOut = 10`, `iTail = 1` |
| Enqueue 17 more items | 16 (full) | The final item is rejected, `bOverflow` pulses, `udDropped = 1` |
| Dequeue on empty queue | 0 | `bDequeued` stays FALSE, `diOut` is not valid |

**Key Points**

- The block uses **edge-triggered requests** (`R_TRIG`), so holding `bEnqueue` TRUE for many scans stores only one item. The block must be **called every scan** for the edge detectors to work. An `R_TRIG` inside a block that is only called while its input is TRUE never sees the input fall, so it cannot produce a second edge.
- The consumer must test `bDequeued` (or `NOT bEmpty` beforehand) and not assume `diOut` is new.
- `bOverflow` pulses for one scan only. For diagnostics, latch it in the caller or use the cumulative counter `udDropped`.
- Array bounds and the constant `C_SIZE` must be kept in agreement. If the platform supports `UPPER_BOUND`, derive the size from the array itself to remove this source of error.

#### 3.2 Queue of Structured Items

Real queues usually carry a **structure** (a message, an event record, a job description) rather than a single scalar.

```pascal
TYPE ST_Event :
STRUCT
    udSeq     : UDINT;                 // monotonic sequence number
    dtStamp   : DT;                    // timestamp (platform type may differ)
    wCode     : WORD;                  // event or alarm code
    diValue   : DINT;                  // associated value
    bAck      : BOOL;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_EventQueue
VAR_INPUT
    bPush  : BOOL;                     // rising edge: store stIn
    stIn   : ST_Event;
    bPop   : BOOL;                     // rising edge: remove oldest into stOut
END_VAR
VAR_OUTPUT
    stOut   : ST_Event;
    bPopped : BOOL;
    bLost   : BOOL;                    // one-scan pulse: an event was dropped
    iCount  : INT;
END_VAR
VAR CONSTANT
    C_N : INT := 64;
END_VAR
VAR
    aBuf   : ARRAY[0..63] OF ST_Event;
    iHead  : INT;
    iTail  : INT;
    rtPush : R_TRIG;
    rtPop  : R_TRIG;
    udNext : UDINT := 1;
END_VAR

rtPush(CLK := bPush);
rtPop(CLK := bPop);
bPopped := FALSE;
bLost := FALSE;

IF rtPop.Q AND (iCount > 0) THEN
    stOut := aBuf[iTail];
    iTail := (iTail + 1) MOD C_N;
    iCount := iCount - 1;
    bPopped := TRUE;
END_IF

IF rtPush.Q THEN
    IF iCount < C_N THEN
        aBuf[iHead] := stIn;
        aBuf[iHead].udSeq := udNext;        // stamp sequence on entry
        udNext := udNext + 1;
        iHead := (iHead + 1) MOD C_N;
        iCount := iCount + 1;
    ELSE
        bLost := TRUE;
    END_IF
END_IF
```

Assigning whole structures copies every member, and on many platforms the cost of a copy is proportional to the structure size. For large records, queue **indices into a pool** or copy only the fields needed [Inference].

#### 3.3 Overwrite (Circular) Buffer for Data Logging

When only the **most recent N records** matter, an overwrite buffer needs no consumer to keep up:

```pascal
aLog[iWr] := rNewSample;
iWr := (iWr + 1) MOD C_LOG_SIZE;
IF iFilled < C_LOG_SIZE THEN
    iFilled := iFilled + 1;
END_IF
```

The most recent sample is at index `(iWr - 1 + C_LOG_SIZE) MOD C_LOG_SIZE`, and the oldest is at `iWr` once the buffer has filled. This pattern suits trend capture and pre-trigger recording, where a fault event freezes the buffer so that the data immediately before the fault is preserved.

---

### 4. Message and Stream Buffers

#### 4.1 Why Stream Buffers Differ from Item Queues

A serial or TCP receive function does not respect message boundaries. A single call can return half a message, exactly one message, or several messages concatenated. A **byte-stream buffer** accumulates bytes and a **framer** extracts complete messages from it.

```mermaid
flowchart TD
    A[Receive function delivers chunk of bytes] --> B[Append chunk to stream buffer]
    B --> C{Buffer would overflow?}
    C -- Yes --> D[Discard buffer, set overflow flag, resynchronize]
    C -- No --> E[Search for frame start and end]
    E --> F{Complete frame found?}
    F -- No --> G{Partial data older than timeout?}
    G -- Yes --> H[Discard partial data, set timeout flag]
    G -- No --> I[Wait for next chunk]
    F -- Yes --> J[Validate length and checksum]
    J -- Valid --> K[Enqueue frame to message queue]
    J -- Invalid --> L[Discard up to next start marker, count error]
    K --> E
```

#### 4.2 Byte Ring Buffer with Frame Extraction

The block below accumulates raw bytes in a ring buffer and extracts frames delimited by a start byte `STX` (`16#02`) and an end byte `ETX` (`16#03`). The extractor copies one frame per call into an output array.

```pascal
FUNCTION_BLOCK FB_FrameExtractor
VAR_INPUT
    pChunk   : POINTER TO BYTE;       // new data from the receive block
    uiLen    : UINT;
    bNewData : BOOL;                  // rising edge: process this chunk
    bReset   : BOOL;
    tTimeout : TIME := T#1S;          // drop a stalled partial frame
END_VAR
VAR_OUTPUT
    aFrame     : ARRAY[0..127] OF BYTE;
    uiFrameLen : UINT;
    bFrameRdy  : BOOL;                // one-scan pulse
    bOverflow  : BOOL;                // one-scan pulse
    bTimeout   : BOOL;                // one-scan pulse
    udFrames   : UDINT;
END_VAR
VAR CONSTANT
    C_BUF  : UINT := 512;
    C_STX  : BYTE := 16#02;
    C_ETX  : BYTE := 16#03;
    C_MAXF : UINT := 128;
END_VAR
VAR
    aBuf    : ARRAY[0..511] OF BYTE;
    uiHead  : UINT;                   // next write position
    uiTail  : UINT;                   // oldest unread byte
    uiCount : UINT;
    rtNew   : R_TRIG;
    fbTmo   : TON;
    i       : UINT;
    uiIdx   : UINT;
    uiStart : UINT;
    bInFrm  : BOOL;
    bFound  : BOOL;
    uiN     : UINT;
END_VAR

bFrameRdy := FALSE;
bOverflow := FALSE;
bTimeout  := FALSE;
rtNew(CLK := bNewData);

IF bReset THEN
    uiHead := 0; uiTail := 0; uiCount := 0;
END_IF

// --- Append chunk ---
IF rtNew.Q AND (pChunk <> 0) AND (uiLen > 0) THEN
    IF uiCount + uiLen > C_BUF THEN
        uiHead := 0; uiTail := 0; uiCount := 0;   // resynchronize
        bOverflow := TRUE;
    ELSE
        FOR i := 0 TO uiLen - 1 DO
            aBuf[uiHead] := pChunk[i];             // indexed pointer access: runtime-dependent
            uiHead := (uiHead + 1) MOD C_BUF;
        END_FOR
        uiCount := uiCount + uiLen;
    END_IF
END_IF

// --- Discard bytes before the first STX ---
WHILE (uiCount > 0) AND (aBuf[uiTail] <> C_STX) DO
    uiTail := (uiTail + 1) MOD C_BUF;
    uiCount := uiCount - 1;
END_WHILE

// --- Look for ETX after the STX, within the maximum frame size ---
bFound := FALSE;
uiN := 0;
IF uiCount > 1 THEN
    FOR i := 1 TO MIN(uiCount - 1, C_MAXF) DO
        uiIdx := (uiTail + i) MOD C_BUF;
        IF aBuf[uiIdx] = C_ETX THEN
            uiN := i + 1;                          // frame length incl. STX and ETX
            bFound := TRUE;
            EXIT;
        END_IF
    END_FOR
END_IF

IF bFound AND (uiN <= C_MAXF) THEN
    FOR i := 0 TO uiN - 1 DO
        aFrame[i] := aBuf[(uiTail + i) MOD C_BUF];
    END_FOR
    uiFrameLen := uiN;
    uiTail := (uiTail + uiN) MOD C_BUF;
    uiCount := uiCount - uiN;
    bFrameRdy := TRUE;
    udFrames := udFrames + 1;
ELSIF (uiCount > C_MAXF) THEN
    // STX present but no ETX within the maximum frame size: drop this STX and resync
    uiTail := (uiTail + 1) MOD C_BUF;
    uiCount := uiCount - 1;
    bOverflow := TRUE;
END_IF

// --- Stalled partial frame supervision ---
fbTmo(IN := (uiCount > 0) AND NOT rtNew.Q AND NOT bFrameRdy, PT := tTimeout);
IF fbTmo.Q THEN
    uiHead := 0; uiTail := 0; uiCount := 0;
    bTimeout := TRUE;
END_IF
```

**Key Points**

- Release **one frame per scan**. If the buffer holds several complete frames, the remaining ones are returned on following scans. Call the block every scan.
- The scan-per-frame limit bounds execution time. For high message rates, allow a small fixed number of frames per scan, or put the extracted frames into an item queue (Section 3.2).
- A stuck partial frame is supervised by a timeout, and a runaway frame is limited by `C_MAXF`. Without both limits, noise can lock the receiver on a false start byte.
- When a frame contains **binary** data, the end marker can occur inside the payload. Use length-prefixed framing, or byte stuffing, or a checksum to validate the candidate frame and resynchronize on failure.
- Do not store binary data in a `STRING`, because `00h` terminates null-terminated strings. Keep binary data in byte arrays with an explicit length.

---

### 5. Specialized Queue Patterns

#### 5.1 Product Tracking (Shift-Register) Queue

On a conveyor, products pass fixed positions. A tracking queue stores one record per product so that downstream stations know what each item is. A common pattern is a FIFO that is enqueued at the infeed sensor and dequeued at the discharge sensor, with the **queue depth equal to the number of products between the two sensors**.

```pascal
TYPE ST_Product :
STRUCT
    udId      : UDINT;
    iRecipe   : INT;
    bReject   : BOOL;
    diWeight  : DINT;
END_STRUCT
END_TYPE
```

```pascal
// rtInfeed and rtDischarge are rising edges of the two sensors,
// debounced upstream. fbTrack is an FB_ProductQueue instance
// built from the FB_EventQueue pattern, with ST_Product as the item.
fbTrack(bPush := rtInfeed.Q, stIn := stNewProduct, bPop := rtDischarge.Q);

IF fbTrack.bPopped THEN
    stAtDischarge := fbTrack.stOut;
    // route according to stAtDischarge.bReject
END_IF

// Plausibility: discharge event with an empty queue, or queue growing beyond
// the physical capacity of the conveyor, means tracking is out of sync.
bTrackError := (rtDischarge.Q AND fbTrack.iCount = 0) OR (fbTrack.iCount > C_MAX_ON_BELT);
```

Missed sensor edges, jams, and manual removal of products cause the queue count to drift from reality. Provide a **resynchronization method** (clear on empty-belt detection, or re-sync at a reference station with a unique ID read), and raise an alarm when the count exceeds physical limits.

Using a fixed-length shift register moved by encoder counts is an alternative when product positions, not just order, matter.

#### 5.2 Priority Queue

A simple and robust approach for a small number of priority levels is **one FIFO per level**. The consumer takes from the highest-priority non-empty queue.

```pascal
IF NOT fbQ0.bEmpty THEN           // level 0 = highest priority (for example, emergency commands)
    fbQ0(bDequeue := TRUE);
ELSIF NOT fbQ1.bEmpty THEN
    fbQ1(bDequeue := TRUE);
ELSIF NOT fbQ2.bEmpty THEN
    fbQ2(bDequeue := TRUE);
END_IF
```

To prevent **starvation** of low-priority items when high-priority traffic is continuous, add an aging rule (for example, serve one low-priority item after a fixed number of high-priority items) when the application requires it. Calling the FIFO blocks every scan keeps their edge detectors consistent, so drive `bDequeue` as a pulse from a one-scan variable instead of holding it TRUE.

#### 5.3 Request/Response Command Queue

A shared device (for example, a drive parameter channel, a label printer, or a serial instrument) can handle one transaction at a time. A command queue plus a state machine serializes access.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Send: queue not empty, dequeue command
    Send --> WaitReply: command transmitted
    WaitReply --> Process: reply received and valid
    WaitReply --> Retry: timeout or invalid reply
    Retry --> Send: retries left
    Retry --> Failed: retries exhausted
    Process --> Idle: result delivered to requester
    Failed --> Idle: error reported to requester
```

**Key Points**

- Each queued command carries a **requester ID** and a **sequence number** so the result can be routed back to the correct caller.
- A **per-transaction timeout** and a **retry limit** keep a lost reply from blocking the queue permanently.
- Define behavior for commands that were queued but whose requester no longer needs them (for example, an operator canceled), either by flag or by flushing.

#### 5.4 Sliding-Window Buffer and Moving Average

A running mean over the last $N$ samples uses a ring buffer and a running sum, so each update costs $O(1)$:

$$\bar{x}_k = \frac{1}{N}\sum_{j=0}^{N-1} x_{k-j}$$



$$S_{new} = S_{old} - x_{oldest} + x_{new}$$

```pascal
FUNCTION_BLOCK FB_MovAvg
VAR_INPUT
    bSample : BOOL;                    // rising edge: take a new sample
    rIn     : REAL;
    bReset  : BOOL;
END_VAR
VAR_OUTPUT
    rAvg    : REAL;
    bValid  : BOOL;                    // TRUE once the window is full
END_VAR
VAR CONSTANT
    C_N : INT := 10;
END_VAR
VAR
    aBuf  : ARRAY[0..9] OF REAL;
    iIdx  : INT;
    iFill : INT;
    lrSum : LREAL;
    rtS   : R_TRIG;
    iRecalc : DINT;
    j     : INT;
END_VAR

rtS(CLK := bSample);

IF bReset THEN
    iIdx := 0; iFill := 0; lrSum := 0.0; rAvg := 0.0; bValid := FALSE; iRecalc := 0;
END_IF

IF rtS.Q THEN
    IF iFill = C_N THEN
        lrSum := lrSum - aBuf[iIdx];           // remove oldest
    ELSE
        iFill := iFill + 1;
    END_IF
    aBuf[iIdx] := rIn;
    lrSum := lrSum + rIn;
    iIdx := (iIdx + 1) MOD C_N;

    // Periodic exact recomputation limits accumulated floating-point drift
    iRecalc := iRecalc + 1;
    IF iRecalc >= 1000 THEN
        lrSum := 0.0;
        FOR j := 0 TO iFill - 1 DO
            lrSum := lrSum + aBuf[j];
        END_FOR
        iRecalc := 0;
    END_IF

    rAvg := REAL_TO_LREAL_SAFE(lrSum) / iFill;   // see note below
    bValid := (iFill = C_N);
END_IF
```

Replace `REAL_TO_LREAL_SAFE(...)` with the explicit conversion and division appropriate to your platform, for example `LREAL_TO_REAL(lrSum / INT_TO_LREAL(iFill))`. The placeholder name is illustrative, not a standard function.

The running-sum method accumulates rounding error over millions of samples, which is why the example recomputes the sum periodically. The drift rate depends on the data and the numeric type, so measure it for the target application [Inference]. For integer samples, a `DINT` or `LINT` running sum has no rounding drift.

#### 5.5 Stack (LIFO)

A stack needs only one index (`iTop`). Push stores at `iTop` and increments. Pop decrements and reads. The same overflow and underflow rules apply. In PLC code it is used for saving and restoring context in nested sequences, or for undo-style recipe editing.

---

### 6. Concurrency and Data Consistency

#### 6.1 Single-Task Systems

Within a single task, the queue operations run to completion within the scan, so the queue state is consistent at each statement boundary. The remaining concerns are order of execution (producer before or after consumer within the scan) and the one-scan latency this creates.

#### 6.2 Multi-Task Systems

When two tasks with different priorities access the same queue, a higher-priority task can **preempt** a lower-priority task in the middle of an update, leaving `head`, `tail`, and `count` inconsistent from the other task's perspective.

```mermaid
sequenceDiagram
    participant L as Low-priority task (consumer)
    participant H as High-priority task (producer)
    L->>L: reads count = 5, starts dequeue
    H-->>L: preempts the low-priority task
    H->>H: enqueue, count becomes 6
    H-->>L: returns control
    L->>L: writes count = 4 (computed from stale value 5)
    Note over L,H: The enqueued item is now lost from the count
```

Mitigation options, in rough order of preference:

1. **Single-writer variables.** Let the producer write only `head` and the consumer write only `tail`. Derive the count as $count = (head - tail + N) \bmod N$ and use the convention that one slot is always left empty to distinguish full from empty. With this design neither task writes a variable the other task writes. This is only safe on platforms where an `INT` read or write is atomic, and where the compiler does not reorder the accesses. These are platform guarantees and must be confirmed in the vendor documentation.
2. **Vendor synchronization primitives.** Use the platform's semaphore, mutex, or atomic function blocks where provided (for example, CODESYS `SysSemEnter/SysSemLeave` from the system libraries, TwinCAT atomic operations). Availability and names vary by platform and version.
3. **Task-level scheduling.** Run producer and consumer in the **same task**, or hand data between tasks at a controlled point of the cycle.
4. **Disable preemption** for a short critical section where the platform allows it. Keep the section short, because it increases jitter in higher-priority tasks.

**Key Points**

- Never assume that a multi-word structure is copied atomically between tasks. Use a sequence counter or a handshake (publish flag set last, cleared by the consumer) so that the consumer never reads a half-written record.
- Test multi-task queues under heavy load, because race conditions are timing-dependent and may be rare in the lab.

#### 6.3 Data Exchange with SCADA, HMI, and External Systems

For communication with an external client that reads and writes PLC tags asynchronously, use an explicit **mailbox handshake** rather than a queue shared directly with the client. The handshake uses a request counter and an acknowledge counter, and the PLC processes an item only when the counters differ.

$$new\_request = (req\_counter \ne ack\_counter)$$

The PLC copies the data, processes it, and then sets `ack_counter := req_counter`. The client may submit the next item only after the counters match again. This guards against lost updates and double processing even when the client writes across several scans.

---

### 7. Time-Bounded and Scan-Safe Processing

#### 7.1 Limit Work per Scan

An unbounded `WHILE` loop that drains a queue can exceed the watchdog time if the queue is long. Process a fixed budget per scan:

```pascal
iBudget := 0;
WHILE (NOT fbQ.bEmpty) AND (iBudget < C_MAX_PER_SCAN) DO
    iBudget := iBudget + 1;
    // dequeue one item and process it
END_WHILE
```

Consumption per scan is then bounded, and the effective service rate is $\mu \le C\_MAX\_PER\_SCAN / T_{cycle}$.

If the FIFO block above is used in this pattern, restructure it so that the dequeue is a **method or function** (or a block called once per item with a pulse input), because edge-triggered blocks must be called once per scan and cannot be re-triggered inside a loop within the same scan.

#### 7.2 Latency

Queue latency is the time an item waits between enqueue and dequeue. A rough upper bound for a FIFO of depth $n$ ahead of an item is

$$W \approx \frac{n}{\mu}$$

For alarm and safety-relevant events, measure worst-case latency and consider a higher-priority path or a latching flag that does not rely on the queue.

#### 7.3 Time Stamping

Store a timestamp (or a scan-count or high-resolution tick) at **enqueue time**, not at processing time. Otherwise, the recorded time reflects consumer delay rather than the event.

---

### 8. Memory Management

| Consideration | Guidance |
| --- | --- |
| **Static allocation** | Allocate arrays at compile time with maximum sizes. Dynamic allocation functions exist on some platforms but are discouraged in cyclic control code because of fragmentation and unpredictable timing. |
| **Memory budget** | Memory used is approximately $N \times S_{item}$ bytes plus index variables. For example, 256 items of 24 bytes use about 6 KB. |
| **Retentive memory** | Queues are normally **not** retentive, because stale queued commands after a restart can cause unexpected actions. If persistence is required, store a validity marker and a checksum and validate on start-up. |
| **Initialization** | Clear indices and counters at cold start and on explicit reset. Decide whether warm restart preserves queued data and document it. |
| **Alignment and padding** | Structured items may contain padding bytes. This matters when queue contents are copied as raw bytes or sent over a network. |
| **Platform limits** | Maximum array size, maximum data block size, and memory areas vary by CPU. Check them before choosing capacities. |

**Key Points**

- Prefer fewer, larger shared queues sized from measured burst behavior over many tiny queues that each need their own overflow handling.
- Use **item pools with index queues** when items are large: store records in a pool array and queue only the indices, which keeps each enqueue and dequeue cheap.

```pascal
// Index queue + pool: fbIdxQ carries DINT indices into aPool
// Allocation (producer):
IF NOT fbFree.bEmpty THEN                 // fbFree holds the unused pool indices
    fbFree(bDequeue := TRUE);              // pulse; result is in fbFree.diOut next call
    // write the record into aPool[idx], then enqueue idx on fbIdxQ
END_IF
// Release (consumer): after processing aPool[idx], enqueue idx back on fbFree.
```

The free-list and edge-pulse details depend on how the dequeue interface is implemented, so adapt the interface (for example, a method that returns the value immediately) to the target platform.

---

### 9. Platform-Specific Notes

| Platform | Facilities and Notes |
| --- | --- |
| **CODESYS** | Libraries commonly provide ring-buffer and FIFO blocks (for example, in utility libraries), and `SysMem` functions for memory operations. Pointer indexing and `MemCpy` are available. Check the installed library names and versions. |
| **Beckhoff TwinCAT 3** | TwinCAT libraries include ring buffer function blocks (for example, in the Tc2_Utilities library). `MEMCPY` and pointer operations are available. Object-oriented extensions (methods, interfaces) allow clean `Enqueue()` and `Dequeue()` methods. |
| **Siemens S7-1200/1500** | Arrays in global data blocks with `Array[0..N-1]`. Use `MOVE_BLK`/`MOVE_BLK_VARIANT` or array assignment for copying, and `Serialize`/`Deserialize` for byte-level transfer. A Siemens library or user-defined FB typically implements the ring buffer. Optimized block access limits some addressing modes. |
| **Rockwell Logix 5000** | Native **FIFO Load (FFL)** and **FIFO Unload (FFU)** instructions operate on an array with a `CONTROL` structure holding `LEN`, `POS`, `EN`, `DN`, `EU`, `ED`, and `EM` members. LIFO Load (LFL) and LIFO Unload (LFU) exist as well. Behavior with edge-triggering of the instructions follows the instruction documentation, so consult the General Instructions Reference for the firmware in use. |
| **Mitsubishi / Omron / others** | Many platforms provide shift, FIFO, or table instructions, and data-register areas used as ring buffers. Use the vendor manual for exact semantics. |

**Logix FFL/FFU illustration** (parameter names follow the common documented pattern; confirm in your documentation):



```
FFL(Source, FIFO_array, Control, Length, Position)   // load on rising edge of the rung
FFU(FIFO_array, Dest, Control, Length, Position)     // unload on rising edge of the rung
```

The `Control` structure's `EM` (empty) and `DN` (done, full) bits indicate empty and full status. These instructions are rung-edge triggered, so each scan with the rung true and a false-to-true transition performs one operation.

---

### 10. Diagnostics and Monitoring

Expose queue health so that problems are visible before data is lost.

| Metric | Purpose |
| --- | --- |
| Current count / fill percentage | Real-time load indication |
| **High-water mark** | Maximum fill since reset; used to validate sizing |
| Dropped / overflow count | Cumulative lost items; any non-zero value requires investigation |
| Underflow (empty read) count | Detects consumer logic running ahead of producer |
| Total enqueued and dequeued counters | Cross-check ($enqueued - dequeued - dropped = count$) |
| Oldest item age | Detects a stuck consumer |
| Consumer scan budget usage | Detects consumer saturation |

The conservation relation provides a self-check:

$$N_{enq} - N_{deq} - N_{drop} = count$$

If the equality fails, queue state has been corrupted (for example, by a race or an out-of-range write), and the queue should be flushed and an alarm raised.

Add alarms at thresholds (for example, warning at 70 percent fill and fault at 90 percent) with hysteresis, so that a slow or stalled consumer is flagged before items are lost.

---

### 11. Testing and Validation

Write test cases that cover boundary conditions explicitly:

| Test | Expected Result |
| --- | --- |
| Dequeue from empty queue | No data returned, empty flag, no state change |
| Fill to capacity | `count = N`, full flag, last item stored correctly |
| Enqueue when full (reject mode) | Item rejected, drop counter increments, existing data unchanged |
| Enqueue when full (overwrite mode) | Oldest item replaced, order preserved for the remaining items |
| Wrap-around | After more than $N$ operations, order is still FIFO and indices are within range |
| Simultaneous enqueue and dequeue in one scan | Both complete, count unchanged |
| Flush during activity | All indices and counters reset, no stale data returned |
| Burst of $2N$ enqueues | Exactly $N$ stored in reject mode, drop counter equals $N$ |
| Long soak run | No drift in `count`; conservation relation holds |
| Power cycle / warm restart | Behavior matches the documented retention policy |

A useful technique is a **reference-model test**: run a simple, obviously correct model (an array shifted on every operation) in parallel with the ring buffer, drive both with pseudo-random enqueue/dequeue sequences, and flag any difference in output.

---

### 12. Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Items duplicated | Enqueue request held TRUE for several scans without edge detection | Use rising-edge triggers or one-shot pulses |
| Items lost with no overflow flag | Producer called only on some scans, or edge detector inside a conditionally called block | Call queue blocks every scan |
| Queue always reports full or always empty | `count` inconsistent with indices after a reset or a race | Reset all state together; add the conservation self-check |
| Order is wrong after many operations | Missing modulo on one index, or array bounds not matching the size constant | Review index arithmetic; derive size from the array |
| Controller fault or memory corruption | Index out of array range | Validate all indices; enable range checking if available |
| Message fragments or merged messages | Treating a received chunk as a complete message | Use a stream buffer and a framer |
| Receiver locks on garbage | No resynchronization or timeout | Add maximum frame length, timeout, and checksum validation |
| Watchdog fault when the queue is large | Unbounded loop draining the queue | Limit items per scan |
| Tracking queue out of step with product flow | Missed sensor edges, jams, manual intervention | Add plausibility checks and resynchronization points |
| Intermittent corruption only under load | Unsynchronized access between tasks | Single-writer design, synchronization primitives, or same-task execution |
| Stale commands executed after restart | Queue retained across power cycle | Clear on start-up unless a validated retention design is required |
| Latency grows steadily | $\lambda \ge \mu$: producer persistently faster than consumer | Increase consumption rate, reduce production, or add back-pressure |

---

**Conclusion**

Queues and buffers let a cyclic PLC program absorb irregular, bursty, and asynchronous data without losing items or violating scan-time limits. The core technique is the statically sized ring buffer with explicit head, tail, and count variables, combined with a clearly chosen overflow policy, bounded work per scan, and diagnostics that expose fill level, high-water mark, and drops. Stream buffers with framing, timeout, and checksum validation turn unreliable byte streams into discrete messages. Product-tracking queues, priority queues, command queues, and sliding windows are specializations of the same mechanism. Reliability depends on correct edge handling, safe data exchange between tasks, sizing based on measured bursts, and test cases that deliberately exercise empty, full, wrap-around, and overload conditions. Because array, pointer, synchronization, and instruction details differ by platform, verify each implementation against the vendor documentation and on the target controller.

**Related Topics**

- Arrays, indexing, and data block organization
- Pointers, references, and memory copy operations
- String parsing and formatting for ASCII protocols
- Checksums and CRC calculations
- Serial and TCP/UDP communication function blocks
- State machine design and sequencing
- Multitasking, task priorities, and watchdog configuration
- Alarm and event management systems
- Data logging to files and databases
- Product tracking and conveyor control
- Mailbox and handshake protocols with SCADA and MES
- Unit testing and simulation of PLC function blocks