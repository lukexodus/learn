## Synchronization Between Tasks


### Prerequisites

Task synchronization builds on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping. |
| **Task** | A schedulable unit of PLC program execution: *cyclic* (fixed period), *event-driven* (runs on a trigger), or *continuous* (runs back-to-back). |
| **Period ($T$)** | The time between successive releases of a cyclic task. |
| **Priority** | A ranking that determines which ready task runs first when several compete for the processor. |
| **Preemption** | A higher-priority task or interrupt pausing a lower-priority one, which resumes afterward. |
| **Shared variable** | A variable (global tag, data block, or shared memory location) that more than one task reads or writes. |
| **Process image** | A snapshot copy of I/O data that a task reads and writes during its execution, so logic sees consistent values during one pass. |
| **Atomic operation** | An operation that completes indivisibly. No other task can observe it half-done. |
| **Critical section** | A region of code that accesses shared data and must not be interleaved with conflicting access by another task. |
| **Jitter** | Variation between scheduled and actual start or completion times. |

If any of these terms is unfamiliar, review it first. Synchronization is the discipline of controlling how tasks interact, and that discussion is not meaningful without tasks, priorities, preemption, and shared data.

### Concrete Starting Example

A filling machine has two tasks:

- A **10 ms control task** (higher priority) that computes a target fill weight and writes a three-part recipe structure: `Target`, `Tolerance`, and `Speed`.
- A **100 ms logging task** (lower priority) that reads the same structure and stores it in a batch record.

The logging task begins copying the structure. After it has copied `Target` (the new value), the control task preempts it, updates the recipe to a new product, and finishes. The logging task resumes and copies `Tolerance` and `Speed` (the **new** values). The batch record now holds the new target with the old tolerance and speed. Nothing crashed, no fault was raised, and the record is wrong.

This is the central problem of the topic. **Synchronization between tasks is the set of techniques that make interactions between tasks correct, regardless of how the scheduler interleaves them.** The rest of the material builds the vocabulary, methods, and cautions for doing this well.

### Why Synchronization Matters

In a single-task PLC program, execution is strictly sequential, so statements never interleave. Introducing multiple tasks (or interrupts, or multiple cores) changes this:

1. **Interleaving.** A preemptive scheduler can suspend a task at almost any point. Another task may then run and modify shared data.
2. **Different rates.** Tasks running at different periods see data change at different times.
3. **Ordering dependencies.** One task may need a result that another task produces, and must not run until it exists.
4. **Resource contention.** Two tasks may want the same physical or logical resource, such as an output, a communication channel, or a file.

**Key Points**

- Synchronization failures are typically **intermittent**. They appear only when specific timing alignments occur, and so are hard to reproduce on the bench.
- A program that passes testing with one timing pattern may fail in production with another.
- Correct synchronization is a **design property**, not something tested into existence.

### Types of Synchronization Needs

| Need | Question it answers | Typical mechanism |
| --- | --- | --- |
| **Data consistency** | Does the reader see a coherent snapshot? | Process image, double buffering, handshakes, locks |
| **Mutual exclusion** | Can only one task use this resource at a time? | Semaphore, mutex, ownership rules |
| **Ordering / sequencing** | Does task B run only after task A has produced its result? | Flags, events, shared cycle phase |
| **Rate matching** | How do tasks with different periods exchange data? | Sample-and-hold, queues, decimation |
| **Event notification** | How does one task tell another that something happened? | Event flags, triggered tasks, queues |
| **Time alignment** | Do tasks act on data from the same moment? | Common timebase, synchronized I/O, timestamps |

### The Core Hazards

#### Race Condition

A **race condition** occurs when the result depends on the relative timing of tasks. Two tasks "race" to access shared data, and the outcome depends on who gets there first.

**Example:** both tasks execute the equivalent of `Counter := Counter + 1`. This looks like one statement, but the processor performs three steps: read, add, write.

| Step | Task A (low priority) | Task B (high priority) | `Counter` in memory |
| --- | --- | --- | --- |
| 1 | Reads `Counter` (5) into a register |  | 5 |
| 2 | *(preempted)* | Reads `Counter` (5) | 5 |
| 3 |  | Adds 1, writes 6 | 6 |
| 4 | Resumes, adds 1 to its stale 5, writes 6 |  | 6 |

Two increments occurred, but the counter advanced by only one. One update was lost. This is called a **lost update**.

#### Torn Read (and Torn Write)

A **torn read** happens when a reader sees part old and part new data because a writer was interrupted mid-update (or the reader was interrupted mid-copy). It applies to any data larger than the processor's atomic width: structures, arrays, strings, and often 64-bit values.

[Inference] The atomic width and which data types are read or written indivisibly depend on the processor, runtime, and data alignment. Verify these in the platform documentation instead of assuming them.

#### Stale Data

**Stale data** is a value that is valid but out of date, because the producer has not yet updated it. Stale data is sometimes acceptable (a temperature that is a few cycles old) and sometimes dangerous (a stop command that has been superseded).

#### Priority Inversion

**Priority inversion** occurs when a high-priority task is delayed because a low-priority task holds a resource it needs, and a medium-priority task preempts the low-priority holder.

| Event | Task H (high) | Task M (medium) | Task L (low) |
| --- | --- | --- | --- |
| 1 | Waiting | Waiting | Acquires lock, runs |
| 2 | Becomes ready, needs the lock, **blocks** |  | Continues |
| 3 | Blocked | Becomes ready, **preempts L** | Preempted while holding the lock |
| 4 | Still blocked (indirectly delayed by M) | Runs | Cannot release lock |

H is effectively delayed by M, a task of lower priority than H. Mitigations include priority inheritance, priority ceiling protocols, and avoiding locks held across long operations.

#### Deadlock

**Deadlock** occurs when two or more tasks each hold a resource that the other needs, and neither can proceed.

- Task A holds lock 1 and waits for lock 2.
- Task B holds lock 2 and waits for lock 1.

Prevention: always acquire locks in a fixed global order, hold them for as short a time as possible, and avoid acquiring a second lock while holding a first when possible.

#### Starvation

**Starvation** occurs when a task is repeatedly denied a resource or processor time, often because higher-priority work always wins. Bound the load of higher-priority tasks, and use fair access patterns where relevant.

#### Hazard Summary

| Hazard | Cause | Visible symptom |
| --- | --- | --- |
| Race condition / lost update | Unprotected read-modify-write on shared data | Counts or totals drift |
| Torn read/write | Multi-word data accessed non-atomically | Inconsistent structures, impossible value combinations |
| Stale data | Reader uses an old value | Decisions based on outdated information |
| Priority inversion | Low-priority task holds a resource needed by a high-priority task | Missed deadlines on high-priority task |
| Deadlock | Circular waiting on resources | Tasks stop progressing |
| Starvation | Persistent denial of access | A task never completes or runs late |

### Interleaving Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img">
<rect width="900" height="340" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Torn Read Caused by Preemption (svg_diagram)</text>
<text x="40" y="95" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Logging task (low)</text>
<text x="40" y="195" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Control task (high)</text>
<line x1="200" y1="260" x2="860" y2="260" stroke="#333333" stroke-width="2" />
<text x="860" y="282" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">time</text>
<rect x="200" y="70" width="140" height="40" fill="#4e79a7" />
<text x="270" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">Copy Target (old)</text>
<rect x="340" y="70" width="180" height="40" fill="#dddddd" stroke="#333333" stroke-dasharray="5,4" />
<text x="430" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">preempted</text>
<rect x="520" y="70" width="170" height="40" fill="#e15759" />
<text x="605" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">Copy Tol., Speed (new)</text>
<rect x="340" y="170" width="180" height="40" fill="#f28e2b" />
<text x="430" y="195" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Writes new recipe</text>
<line x1="340" y1="120" x2="340" y2="170" stroke="#333333" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="520" y1="170" x2="520" y2="120" stroke="#333333" stroke-width="1.5" stroke-dasharray="4,3" />
<rect x="200" y="300" width="14" height="14" fill="#4e79a7" />
<text x="222" y="312" font-family="sans-serif" font-size="12" fill="#111111">Old data read</text>
<rect x="340" y="300" width="14" height="14" fill="#e15759" />
<text x="362" y="312" font-family="sans-serif" font-size="12" fill="#111111">New data read (result: mixed record)</text>
</svg>

### Synchronization Mechanisms

#### 1. Process Image and Consistent Snapshots

Most PLC runtimes copy I/O into an input process image at the start of a task and write an output image at the end. Within one task execution, the logic sees a stable snapshot. This is the first and simplest synchronization tool.

- **Strength:** it removes within-task I/O inconsistency with no code.
- **Limit:** it protects I/O data only. Internal shared variables between tasks are not covered unless the runtime or the program explicitly protects them.

[Unverified] Whether each task has its own process image, whether images are shared across tasks, and how updates are scheduled differ by vendor and configuration. Confirm this for the target platform.

#### 2. Atomic Access

If the shared data fits in one machine word and the runtime guarantees indivisible access, a read or write is **atomic**, and no torn value is possible. A single `BOOL`, `INT`, or `DINT` written by one task and read by another is commonly safe in this narrow sense.

**Key Points**

- Atomic read **or** write of a single value is not the same as an atomic **read-modify-write**. `Counter := Counter + 1` is not atomic even if each access is.
- A structure of several individually atomic fields is not atomic as a whole.
- [Inference] 64-bit values (`LINT`, `LREAL`) and unaligned data may not be accessed atomically on every platform.

#### 3. Single-Writer Ownership

The strongest, cheapest rule is: **each shared variable has exactly one task that writes it.** Other tasks only read it. This eliminates lost updates and write-write races without any lock.

**Example:** the control task owns `Recipe`, and the logging task only reads it. If the logging task needs to change something, it sends a **request** (a separate variable owned by the logging task), and the control task decides whether and when to apply it.

#### 4. Handshake Flags (Request/Acknowledge)

A handshake uses two single-writer flags to pass a multi-word message safely.

| Flag | Written by | Meaning |
| --- | --- | --- |
| `Request` | Producer | "New data is ready in the buffer. Do not modify it." |
| `Ack` | Consumer | "I have copied the data. You may overwrite it." |

**Protocol**

1. The producer waits until `Ack` matches the previous state, then fills the buffer.
2. The producer sets `Request` to signal the data is complete.
3. The consumer, on seeing `Request`, copies the buffer.
4. The consumer sets `Ack`.
5. The producer sees `Ack`, clears `Request`, and the consumer clears `Ack`.

**Example (Structured Text)**

```iecst
VAR_GLOBAL
    stRecipe     : ST_Recipe;     // shared payload (multi-word)
    bReq         : BOOL;          // written ONLY by producer task
    bAck         : BOOL;          // written ONLY by consumer task
END_VAR

// ---------- Producer task (control) ----------
IF NOT bReq AND NOT bAck THEN
    stRecipe.rTarget    := rNewTarget;
    stRecipe.rTolerance := rNewTolerance;
    stRecipe.rSpeed     := rNewSpeed;
    bReq := TRUE;                  // publish: payload is complete
ELSIF bReq AND bAck THEN
    bReq := FALSE;                 // consumer finished; release
END_IF

// ---------- Consumer task (logging) ----------
VAR
    stLocal : ST_Recipe;
END_VAR

IF bReq AND NOT bAck THEN
    stLocal := stRecipe;           // safe: producer will not touch it now
    bAck := TRUE;
ELSIF NOT bReq AND bAck THEN
    bAck := FALSE;                 // handshake complete
END_IF
```

**Notes**

- Each flag has one writer, so there are no write races.
- The producer never modifies `stRecipe` while `bReq` is `TRUE`, so the consumer's copy cannot be torn.
- [Inference] On a multi-core target or a runtime with weak memory ordering, the payload writes must become visible to the other core before `bReq` does. Confirm the ordering guarantees in the runtime documentation, or use the platform's provided synchronization primitive.
- This pattern spans several scans of each task. That cost is deliberate: it trades latency for guaranteed consistency.

#### 5. Double Buffering

The producer writes into the inactive buffer and then publishes it by changing a single-word index. The reader captures the index once and copies from that buffer.

```iecst
VAR_GLOBAL
    aBuf     : ARRAY[0..1] OF ST_Recipe;
    uiActive : UINT := 0;          // index of the published buffer
END_VAR

// ---------- Writer ----------
VAR uiW : UINT; END_VAR
uiW := 1 - uiActive;
aBuf[uiW] := stNewRecipe;          // fill inactive buffer
uiActive := uiW;                   // publish with single-word write

// ---------- Reader ----------
VAR uiR : UINT; stLocal : ST_Recipe; END_VAR
uiR     := uiActive;               // capture index once
stLocal := aBuf[uiR];              // copy a complete snapshot
```

**Strengths and limits**

| Aspect | Detail |
| --- | --- |
| Blocking | None. Neither task waits for the other. |
| Consistency | The reader sees a complete snapshot, provided the writer does not overwrite that buffer during the copy. |
| Weakness | If the writer runs twice during one reader copy, it can overwrite the buffer being read. Add a **sequence counter** (see below) or a third buffer. |
| Freshness | The reader may see data one update old. |

#### 6. Sequence Counter (Consistency Check)

A **sequence counter** lets a reader detect that data changed during its copy, without locking.

**Protocol**

1. The writer increments the counter to an **odd** value, writes the data, then increments it to an **even** value.
2. The reader reads the counter. If it is odd, a write is in progress, so retry later.
3. The reader copies the data, then reads the counter again. If the two values differ, the data changed mid-copy, so discard the copy and retry.

```iecst
VAR_GLOBAL
    udiSeq   : UDINT;              // written only by writer
    stShared : ST_Recipe;
END_VAR

// ---------- Writer ----------
udiSeq := udiSeq + 1;              // now odd: write in progress
stShared := stNewRecipe;
udiSeq := udiSeq + 1;              // now even: write complete

// ---------- Reader (bounded retry) ----------
VAR
    udiS1, udiS2 : UDINT;
    iTry         : INT;
    stLocal      : ST_Recipe;
    bGood        : BOOL;
END_VAR

bGood := FALSE;
FOR iTry := 1 TO 3 DO
    udiS1 := udiSeq;
    IF (udiS1 MOD 2) = 0 THEN
        stLocal := stShared;
        udiS2 := udiSeq;
        IF udiS1 = udiS2 THEN
            bGood := TRUE;
            EXIT;
        END_IF
    END_IF
END_FOR
// if bGood is FALSE, keep the previous value and try again next scan
```

**Notes**

- The retry loop is **bounded** (three attempts). An unbounded loop in a PLC task can make execution time unprovable and trigger a watchdog fault.
- This pattern assumes a single writer.
- [Inference] The same memory-ordering caveat applies on multi-core targets.

#### 7. Mutual Exclusion with Semaphores and Locks

When data truly needs shared read-modify-write access, a lock ensures that only one task is inside the critical section at a time.

| Primitive | Behavior |
| --- | --- |
| **Binary semaphore / mutex** | One holder at a time. Others wait or skip. |
| **Counting semaphore** | Up to $N$ concurrent holders (for limited pools of resources). |
| **Spinlock** | The waiter repeatedly checks the lock. Suitable only for very short critical sections, typically across cores. |

**Rules for safe locking**

1. **Keep the critical section short.** Never perform slow operations (file access, communications, loops over large data) while holding a lock.
2. **Acquire locks in a fixed global order** to prevent deadlock.
3. **Do not block a cyclic task indefinitely.** Prefer a **try-lock** with a bounded wait, and have a defined fallback if the lock is not obtained.
4. **Account for blocking time** $B_i$ in timing analysis.
5. **Use priority inheritance or ceiling protocols** if the runtime provides them, to limit priority inversion.

[Unverified] Many PLC runtimes provide semaphore or mutex function blocks, but the names, behavior, and blocking semantics differ by vendor. Blocking calls may be unsuitable inside a cyclic task on some platforms. Confirm in the product documentation.

**Non-blocking try-lock pattern (illustrative)**

```iecst
VAR_GLOBAL
    bLock : BOOL;                  // lock flag; acquisition MUST be atomic
END_VAR

// Acquire (pseudo-code: TestAndSet is a placeholder for the platform's
// atomic test-and-set or semaphore-request primitive)
bGotLock := TestAndSet(bLock);

IF bGotLock THEN
    // ---- critical section: keep very short ----
    stShared.rTarget := rNewTarget;
    stShared.rSpeed  := rNewSpeed;
    // -------------------------------------------
    bLock := FALSE;                // release
ELSE
    // lock busy: skip this scan and retry next scan (no waiting)
END_IF
```

**Warning:** writing `IF NOT bLock THEN bLock := TRUE;` is **not** a valid lock. A preemption between the check and the assignment lets two tasks both enter. Acquisition must be a single atomic operation supplied by the platform.

#### 8. Interrupt Masking (Disabling Preemption)

A critical section can also be protected by temporarily preventing preemption, such as disabling interrupts or task switching around a short block.

- **Strength:** simple, and guarantees no interleaving on a single core.
- **Weakness:** it raises the latency of every higher-priority task and interrupt while active. It does not stop other cores. Misuse can cause missed deadlines.

[Unverified] Many PLC platforms do not expose this directly to application code. Check whether the platform offers it, and avoid it unless it is the documented approach.

#### 9. Event Flags and Triggered Tasks

An **event flag** is a single-writer signal that one task sets and another task consumes. Many runtimes also support **event-driven tasks**, which are released by a trigger (an input edge, a variable change, a timer expiry, or a signal from another task) instead of a fixed period.

**Pattern: one-shot event with an acknowledge**

```iecst
VAR_GLOBAL
    bEvtBatchDone : BOOL;          // set by control task
    bEvtAck       : BOOL;          // set by logging task
END_VAR

// ---------- Producer ----------
IF bBatchComplete AND NOT bEvtBatchDone AND NOT bEvtAck THEN
    bEvtBatchDone := TRUE;         // raise the event
ELSIF bEvtBatchDone AND bEvtAck THEN
    bEvtBatchDone := FALSE;        // consumer acknowledged
END_IF

// ---------- Consumer ----------
IF bEvtBatchDone AND NOT bEvtAck THEN
    // handle the event exactly once
    LogBatchRecord();
    bEvtAck := TRUE;
ELSIF NOT bEvtBatchDone AND bEvtAck THEN
    bEvtAck := FALSE;
END_IF
```

Without the acknowledge, a slow consumer could miss a short-lived event, or a fast consumer could act on the same event twice.

**Key Points**

- A **level** flag that stays `TRUE` is robust to a slow consumer.
- A **pulse** that lasts one scan of the producer can be missed if the consumer runs less often. Lengthen the pulse or use a handshake.

#### 10. Queues and Ring Buffers

A **queue** passes a series of messages from a producer to a consumer, preserving order and absorbing rate differences.

A **ring buffer** (circular buffer) is a fixed-size array with a `Head` index (where the producer writes) and a `Tail` index (where the consumer reads). With **one producer and one consumer**, and with each index written by exactly one task, no lock is required.

```iecst
VAR_GLOBAL CONSTANT
    C_SIZE : UINT := 16;
END_VAR
VAR_GLOBAL
    aMsg  : ARRAY[0..15] OF ST_Event;
    uiHead : UINT := 0;            // written ONLY by producer
    uiTail : UINT := 0;            // written ONLY by consumer
END_VAR

// ---------- Producer: enqueue ----------
VAR uiNext : UINT; END_VAR
uiNext := (uiHead + 1) MOD C_SIZE;
IF uiNext <> uiTail THEN           // not full
    aMsg[uiHead] := stNewEvent;    // write payload first
    uiHead := uiNext;              // then publish
ELSE
    udiDropped := udiDropped + 1;  // queue full: count the loss
END_IF

// ---------- Consumer: dequeue ----------
IF uiTail <> uiHead THEN           // not empty
    stEvent := aMsg[uiTail];       // read payload first
    uiTail  := (uiTail + 1) MOD C_SIZE;
END_IF
```

**Design decisions**

| Decision | Options |
| --- | --- |
| **Size** | Must cover the worst-case burst: arrival rate times the longest time the consumer may be delayed. |
| **Full behavior** | Drop newest, drop oldest, or raise an alarm. Always **count** drops. |
| **Items per consumer run** | Bound the number processed per scan, so the consumer's execution time stays bounded. |

One slot is left unused so that "full" and "empty" are distinguishable.

[Inference] The single-producer, single-consumer pattern relies on each index update being atomic and on memory ordering between the payload write and the index update. On multi-core targets, verify the ordering guarantees.

### Synchronizing Tasks with Different Periods

When a fast task and a slow task exchange data, rate mismatch creates specific issues.

| Direction | Problem | Technique |
| --- | --- | --- |
| **Fast to slow** | The slow task misses intermediate values, and may sample at an unlucky moment. | Sample-and-hold of the latest value, min/max/average accumulation in the fast task, or a queue if every value matters |
| **Slow to fast** | The fast task re-reads the same value many times, and may mistake repetition for a new event. | Treat the value as a held setpoint, use a **new-data flag** or sequence number to detect actual updates |

#### Integer Period Ratios

When periods are integer multiples (for example 10 ms and 100 ms), the slow task's release coincides with a fast-task release every 10th cycle. Using a **cycle counter** or a shared timebase makes the relationship explicit.

**Hyperperiod:** the interval after which the release pattern of all periodic tasks repeats is the least common multiple of their periods:

$$H = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$

Worked example: tasks with periods 4 ms, 10 ms, and 20 ms have $H = \operatorname{lcm}(4, 10, 20) = 20$ ms. Any timing pattern is covered by examining one hyperperiod.

#### Rate Transition Effects

Passing data across a rate boundary adds delay. If a slow task reads a fast task's output, the data can be up to one slow period old at worst, plus the fast task's own processing delay.

For a chain of tasks, the worst-case end-to-end data age through $k$ stages can be bounded by summing each stage's period and response time:

$$A_{\text{max}} \le \sum_{i=1}^{k} \left(T_i + R_i\right)$$

This is a conservative bound under the stated assumptions. [Inference] Tighter bounds exist when release phases are known, but they require careful analysis.

**Example:** a 10 ms task feeds a 50 ms task. With response times 2 ms and 8 ms:

$$A_{\text{max}} \le (10 + 2) + (50 + 8) = 70 \text{ ms}$$

A control strategy that assumes the data is never older than 10 ms would be wrong.

### Ordering and Sequencing Between Tasks

Some systems require that one task finishes before another starts, or that tasks run in a defined order within a cycle.

#### Approaches

| Approach | Description | Notes |
| --- | --- | --- |
| **Single task, ordered programs** | Put dependent programs in one task so they execute in sequence. | Simplest and most deterministic. No inter-task issue exists. |
| **Priority ordering** | Give the producer a higher priority and the same period, so it normally runs first. | Fragile. Relies on scheduler behavior, and does not guarantee ordering after overruns or phase shifts. |
| **Explicit completion flag** | Producer sets a "done" flag. Consumer checks it before using the data. | Robust. Add a cycle counter to detect stale results. |
| **Event-triggered consumer** | Producer completion triggers the consumer task. | Clear causality. Platform support varies. |

**Key Points**

- Do not rely on task priority alone for correctness of ordering. Priority controls who runs first when both are ready, and does not guarantee that the producer's result is ready before the consumer reads it.
- If two functions are tightly coupled, putting them in the **same task** is almost always the best synchronization strategy.

#### Producer Completion Counter

```iecst
VAR_GLOBAL
    udiProdCycle : UDINT;          // incremented by producer after it finishes
    stProdResult : ST_Result;
END_VAR

// ---------- Producer (after computing) ----------
udiProdCycle := udiProdCycle + 1;  // publish "result N is complete"

// ---------- Consumer ----------
VAR udiLastSeen : UDINT; END_VAR
IF udiProdCycle <> udiLastSeen THEN
    // a new result has appeared since we last looked
    stLocal := stProdResult;       // combine with a consistency pattern as needed
    udiLastSeen := udiProdCycle;
END_IF
```

The counter doubles as a **liveness check**: if `udiProdCycle` stops changing, the consumer can raise a "producer stalled" alarm.

### Time Alignment and Timestamps

When several tasks must act on measurements from the **same moment**, use common timing instead of hoping that task releases align.

1. **Synchronized I/O.** [Unverified] Some fieldbus and runtime combinations release tasks in step with the bus cycle, so all tasks see inputs from the same cycle. Availability is vendor-specific.
2. **Timestamping at the source.** Attach a timestamp or cycle number to each sample when it is captured. Consumers then know exactly how old the data is and can interpolate or discard.
3. **Common timebase.** Derive all task periods from one clock and keep periods as integer multiples of a base period.
4. **Phase offsets.** Deliberately offset release times to spread load or to guarantee that a producer finishes before a consumer starts. Verify under load, because overruns can break the assumed offset.

[Inference] Timestamps taken from different clocks or different cores are comparable only if the clocks are synchronized. Confirm this for the platform.

### Synchronization Across Multiple Cores and Interrupts

Everything above also applies, with stronger caveats, to multi-core controllers and interrupt service routines (ISRs).

| Context | Added consideration |
| --- | --- |
| **Multi-core** | Tasks on different cores can run at the same instant, not just interleave. Disabling preemption on one core does not stop another core. Memory ordering and cache coherence become relevant. |
| **Interrupt service routine** | An ISR preempts a task at any point and cannot block. It must not wait on a lock held by the task it interrupted, which would deadlock. |

**ISR design rules**

1. **Keep ISRs minimal.** Capture the event or timestamp, set a flag or enqueue a message, and return.
2. **Never block in an ISR.** Use non-blocking, bounded operations only.
3. **Use single-writer variables** between an ISR and a task, so no lock is needed.
4. **Defer work to a task.** The ISR signals, and a task does the heavy processing.
5. **Bound ISR frequency.** A noisy source can starve lower-priority tasks. Use hardware filtering or debouncing.

### Choosing a Mechanism

```mermaid
flowchart TD
    A["Two tasks interact"] --> B{"Can both functions<br/>live in ONE task?"}
    B -- "Yes" --> C["Put them in one task<br/>(no synchronization needed)"]
    B -- "No" --> D{"Does one task own<br/>the data (single writer)?"}
    D -- "No" --> E["Redesign: assign an owner;<br/>other tasks send requests"]
    D -- "Yes" --> F{"Data fits in one<br/>atomic word?"}
    F -- "Yes" --> G["Atomic single-writer variable<br/>(plus new-data flag if needed)"]
    F -- "No" --> H{"Stream of messages<br/>or just latest value?"}
    H -- "Stream" --> I["Ring buffer / queue<br/>(single producer, single consumer)"]
    H -- "Latest value" --> J{"Can reader tolerate<br/>one-update-old data?"}
    J -- "Yes" --> K["Double buffer<br/>(+ sequence counter)"]
    J -- "No, must be exact" --> L["Handshake (Request/Ack)<br/>or short lock with try-lock"]
```

#### Comparison of Mechanisms

| Mechanism | Blocking | Consistency of multi-word data | Preserves every message | Complexity | Main risk |
| --- | --- | --- | --- | --- | --- |
| Atomic single-writer variable | None | Single word only | No (latest only) | Low | Misuse on multi-word data |
| Handshake (Request/Ack) | None (polling) | Yes | One at a time | Medium | Latency, flag protocol errors |
| Double buffer | None | Yes (with care) | No (latest only) | Medium | Overwrite during a slow read |
| Sequence counter | None (bounded retry) | Yes | No | Medium | Single writer only, ordering on multi-core |
| Ring buffer (SPSC) | None | Per message | Yes (until full) | Medium | Overflow, ordering on multi-core |
| Mutex / semaphore | Possible | Yes | Not inherently | Higher | Priority inversion, deadlock, blocking time |
| Interrupt masking | Delays others | Yes (single core) | Not inherently | Low | Latency, platform support |

### Timing Analysis with Synchronization

Synchronization changes the response-time analysis. For a task $i$ with higher-priority set $hp(i)$:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Here $B_i$ is the **worst-case blocking time**, the longest a lower-priority task can delay task $i$ by holding a shared resource (a critical section). Under a protocol such as priority inheritance, $B_i$ is bounded by the length of the longest critical section of a lower-priority task that shares a resource with $i$ (and, with multiple resources, by the sum of such sections under the standard analysis).

**Worked example**

Three tasks on one core, deadline equals period, and one shared resource:

| Task | $T$ (ms) | $C$ (ms) | Priority | Critical section (ms) | Uses shared resource |
| --- | --- | --- | --- | --- | --- |
| $\tau_1$ | 5 | 1.0 | High | 0.2 | Yes |
| $\tau_2$ | 20 | 4.0 | Medium | 0 | No |
| $\tau_3$ | 50 | 6.0 | Low | 0.8 | Yes |

Task $\tau_1$ can be blocked once by $\tau_3$ holding the lock, for up to 0.8 ms, so $B_1 = 0.8$ ms (assuming priority inheritance so that $\tau_2$ cannot prolong the delay).

$$R_1 = C_1 + B_1 = 1.0 + 0.8 = 1.8 \text{ ms}$$

Since $1.8 \le 5$, $\tau_1$ meets its deadline.

For $\tau_2$ (it does not use the resource, so $B_2 = 0$ in this simplified case):

- Start at $4.0$. Then $4.0 + \lceil 4.0/5 \rceil (1.0) = 5.0$.
- Then $4.0 + \lceil 5.0/5 \rceil (1.0) = 5.0$. Converged: $R_2 = 5.0$ ms.

**Output**

| Task | $R$ (ms) | $D$ (ms) | Slack (ms) | Met? |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 1.8 | 5 | 3.2 | Yes |
| $\tau_2$ | 5.0 | 20 | 15.0 | Yes |

**Conclusion:** keeping the critical section short (0.8 ms in the low-priority task) limits blocking. A 4 ms critical section in $\tau_3$ would have made $B_1 = 4$ ms and $R_1 = 5$ ms, which leaves no slack. Critical-section length is a first-class timing parameter.

[Inference] Simplified blocking analysis like this assumes a single shared resource and a protocol that bounds inversion. Real systems with several resources need the full analysis for the chosen protocol.

### Debugging and Verifying Synchronization

#### Why Testing Alone Is Insufficient

A race may occur once in millions of cycles. A test that does not hit the window passes. Correctness has to come from **design** (single ownership, protocols with provable properties) supported by testing, not from testing alone.

#### Verification Techniques

| Technique | Purpose |
| --- | --- |
| **Design review of ownership** | For every shared variable, document its single writer. Any variable with two writers needs justification. |
| **Cross-reference analysis** | Use the programming tool's cross-reference or usage list to find every task that reads or writes each shared variable. |
| **Consistency checks in code** | Add sanity tests on shared structures (for example, `Tolerance < Target`), and count violations. |
| **Sequence and liveness counters** | Expose counters that must keep advancing, and alarm when they stall. |
| **Overflow and drop counters** | Count queue overflows, retry failures, and missed events. A non-zero count means a design assumption is wrong. |
| **Stress testing** | Run tasks at worst-case rates, with maximum load and bursts, for long periods. |
| **Timing perturbation** | Deliberately add delays in one task (for example, an artificial extra computation) to shift the interleaving and expose latent races. |
| **Trace tools** | [Unverified] Many platforms offer task or event tracing. Use it to observe actual preemption points. Availability is vendor-specific. |

#### Symptoms Checklist

| Symptom | Likely cause |
| --- | --- |
| Counter or total occasionally off by one | Lost update from an unprotected read-modify-write |
| Impossible combinations of values in a structure | Torn read or write |
| A value "flickers" briefly to a wrong state | Two tasks writing the same output or variable |
| High-priority task occasionally misses its deadline for no clear reason | Priority inversion or long critical section |
| Tasks stop making progress | Deadlock or an unmet handshake condition |
| Events occasionally lost | Pulse shorter than the consumer's period, or queue overflow |
| Rare faults that disappear when debugging is added | Timing-dependent race, since the debugger changes the interleaving |

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Two tasks writing the same variable | Lost updates and unpredictable values | Assign a single owner, and use request variables for changes |
| Assuming a structure is read atomically | Torn reads | Use a handshake, double buffer, sequence counter, or lock |
| Writing a lock as `IF NOT bLock THEN bLock := TRUE` | Check and set can be interleaved, so both tasks enter | Use an atomic test-and-set or the platform's semaphore |
| Relying on priority for ordering | Breaks after overruns or phase shifts | Use explicit flags, counters, or triggered tasks |
| Short pulses between tasks of different rates | Events missed | Use level flags, handshakes, or queues |
| Long critical sections | Blocking raises response times of higher-priority tasks | Keep critical sections minimal and measure them |
| Unbounded wait or retry loops in a cyclic task | Unprovable $WCET$, watchdog faults | Use bounded retries and try-lock, and retry next scan |
| Blocking calls in an ISR | Deadlock or latency | ISRs signal only, with tasks doing the work |
| Ignoring data age across rate boundaries | Control decisions based on old data | Compute the worst-case data age and use timestamps |
| Fixing a symptom by adding a delay | Hides the race instead of removing it | Remove the unsafe shared access |
| Assuming single-core behavior on a multi-core target | Tasks truly run concurrently | Re-check atomicity, ordering, and locking for multi-core |
| Not documenting ownership and protocols | The next maintainer breaks the invariant | Record the owner, protocol, and rate of every shared item |

### Shared Data Register Template

Maintain a register for every item exchanged between tasks and review it at each design change.

| Item | Writer task | Reader task(s) | Type / size | Mechanism | Rate (writer / reader) | Max age allowed (ms) | Behavior if stale or missed | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `stRecipe` | Control | Logging | Struct, 3 REAL | Handshake | 10 ms / 100 ms | 200 | Hold last record, alarm | Stress test |
| `bBatchDone` | Control | Logging | BOOL | Event with ack | Event | N/A | Re-raise until acknowledged | Review |
| `aMsg[]` | Control | Logging | Ring buffer, 16 items | SPSC queue | Burst up to 5 per 100 ms | N/A | Count drops, alarm | Burst test |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. Two tasks both run `Total := Total + Delta`. Why can the final value be wrong even though each statement is one line of code?
2. A control task writes a three-field structure, and a slower task reads it. Name two techniques that prevent a torn read.
3. Why is `IF NOT bLock THEN bLock := TRUE; END_IF` not a safe lock?
4. A high-priority task has $C = 1$ ms and $T = 5$ ms. A low-priority task holds a shared lock for up to 1.5 ms. Assuming priority inheritance and no other tasks, what is the high-priority task's worst-case response time?
5. A 10 ms task feeds a 40 ms task. Their response times are 3 ms and 6 ms. What is the conservative bound on the maximum age of the data when the second task uses it, using $A_{\text{max}} \le \sum (T_i + R_i)$?

**Answers**

1. The line is really three machine steps: read, add, write. If a preemption occurs between the read and the write, one task overwrites the other's result, so one update is lost.
2. Any two of: a request/acknowledge handshake, double buffering with an index swap, a sequence counter with retry, a lock around both the write and the read, or message passing.
3. A preemption (or a simultaneous access on another core) between the check and the assignment lets two tasks both see the lock as free and both enter. Acquisition must be one indivisible operation.
4. $B = 1.5$ ms, so $R = C + B = 1 + 1.5 = 2.5$ ms, which is within the 5 ms deadline.
5. $A_{\text{max}} \le (10 + 3) + (40 + 6) = 13 + 46 = 59$ ms.

### Summary

**Key Points**

- Synchronization exists because tasks interleave, run at different rates, and share data and resources. Without it, intermittent, timing-dependent faults appear.
- The core hazards are **race conditions, torn reads, stale data, priority inversion, deadlock, and starvation**.
- The most effective strategy is **structural**: keep tightly coupled functions in one task, and give every shared variable a **single writer**.
- For multi-word data, use **handshakes, double buffering, sequence counters, or short locks**. Use **ring buffers** for message streams.
- Use **explicit flags, counters, or triggered tasks** for ordering. Do not rely on priority alone.
- Treat **critical-section length** and **blocking time** as timing parameters, and include them in response-time analysis.
- Account for **data age** across rate boundaries, and use timestamps or cycle counters where alignment matters.
- Bound every wait and retry, and never block in an interrupt routine.
- Verify with design review, cross-references, counters, stress tests, and timing perturbation, because testing alone cannot prove the absence of a race.

**Conclusion**

Synchronization between tasks makes multi-task PLC programs correct under every possible interleaving, not just the interleavings observed in testing. By assigning clear ownership, selecting a mechanism that matches the data size and rate, bounding all waiting, and verifying the design with explicit counters and stress tests, a controller can keep its tasks coordinated while still meeting its deadlines.

**Related Topics**

- Task priorities, preemption models, and priority inheritance or ceiling protocols
- Execution time budgeting and response-time analysis with blocking
- Multi-core controllers and task allocation
- Memory ordering, atomic operations, and lock-free data structures
- Process image design and consistent I/O updates across tasks
- Event-driven and interrupt-driven task design
- Semaphore and mutex function blocks in IEC 61131-3 runtimes
- Producer-consumer patterns and message queues
- Distributed clocks and time synchronization over fieldbus networks
- Data age analysis and end-to-end latency in cause-effect chains
- Runtime monitoring, tracing, and diagnostics of task behavior
- Functional safety and the separation of safety-rated from standard tasks