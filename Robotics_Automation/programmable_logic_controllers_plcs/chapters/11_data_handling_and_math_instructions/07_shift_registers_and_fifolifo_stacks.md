## Shift Registers and FIFO/LIFO Stacks


Shift registers and FIFO/LIFO stacks are data-handling structures that move, store, and retrieve data in a defined order within a Programmable Logic Controller (PLC). A **shift register** is a group of bits or words in which every element moves one position (left or right) each time a shift pulse occurs, with a new value entering at one end and an old value leaving at the other. A **FIFO (First In, First Out)** stack is a queue in which the oldest stored item is retrieved first. A **LIFO (Last In, First Out)** stack retrieves the most recently stored item first. Typical applications include conveyor and part tracking, reject-gate timing, sequencing of operations, message and job queues, recipe step handling, batch history, and temporary storage of process values.

Instruction names, parameters, control structures, status bits, and edge-triggering behavior vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

### Concept Overview

```mermaid
flowchart TD
    A[Ordered Data Structures] --> B[Shift Registers]
    A --> C[Stacks and Queues]
    B --> B1[Bit shift left / right]
    B --> B2[Word shift]
    B --> B3[Rotate / circular shift]
    B --> B4[Tracking registers]
    C --> C1[FIFO queue]
    C --> C2[LIFO stack]
    C --> C3[Circular buffer implementation]
    C1 --> C1a[Load / Enqueue]
    C1 --> C1b[Unload / Dequeue]
    C2 --> C2a[Push]
    C2 --> C2b[Pop]
```

| Structure | Retrieval Order | Typical Use | Pointer(s) |
| --- | --- | --- | --- |
| Shift register | Fixed position; data advances with each pulse | Conveyor/part tracking, timing by position | None (position is the data) |
| FIFO | Oldest first | Job queues, part sequence, logging | Head (read) and tail (write) |
| LIFO | Newest first | Undo/return stacks, nested state storage | Stack pointer |

### Shift Register Fundamentals

#### Bit Shift Register

A bit shift register is a contiguous range of bits (for example, 16 bits in one word or a range spanning several words). On each triggering event, all bits move one position toward the destination end, the incoming bit is inserted at the opposite end, and the bit that moves past the end is either discarded or captured in an "unload" bit.

For an $n$-bit register with contents $b_{n-1} b_{n-2} \dots b_1 b_0$ and input bit $d$, a **shift left** produces:

$$b_i' = b_{i-1}\ \ (i = 1,\dots,n-1), \qquad b_0' = d$$

and the discarded bit is $b_{n-1}$. A **shift right** produces:

$$b_i' = b_{i+1}\ \ (i = 0,\dots,n-2), \qquad b_{n-1}' = d$$

with $b_0$ discarded.

**Example (Shift Left, 8 bits, input = 1)**



```
Before: 0 1 1 0 1 0 0 1   (b7 ... b0)
Shift:  1 1 0 1 0 0 1 1   (b7 discarded, new bit 1 enters at b0)
```

#### Trigger and Edge Behavior

A shift instruction must be executed **once per event**, not once per scan. If the enabling rung stays true for many scans and the instruction is level-triggered, the register shifts repeatedly, filling with the input value within a few scans. Many platforms provide an internal edge (rising-edge) memory bit for the shift instruction; others require the program to use a one-shot (`R_TRIG`, `ONS`, or equivalent) in front of it.

**Key Points**

- Confirm whether the instruction is internally edge-triggered or requires an external one-shot.
- A separate reset input typically clears the entire register.
- A shifted-out bit is usually stored in a dedicated unload bit for the program to test.

#### Word Shift and Byte Shift

Word-oriented shift instructions move whole words in a block, useful when each position holds a numeric value such as a part ID, weight, or temperature reading.

**Example (Structured Text, shifting a window of 8 words)**



```
(* Shift toward higher index; discard oldest at index 7 *)
FOR i := 7 TO 1 BY -1 DO
    window[i] := window[i - 1];
END_FOR;
window[0] := new_value;
```

Iterating from the high index to the low index prevents overwriting an element before it has been moved.

#### Bitwise Shift and Rotate Operators

IEC 61131-3 defines shift and rotate functions on bit-string types (`BYTE`, `WORD`, `DWORD`, `LWORD`):

| Function | Behavior |
| --- | --- |
| `SHL(IN, N)` | Shift left by N bits; vacated bits filled with 0 |
| `SHR(IN, N)` | Shift right by N bits; vacated bits filled with 0 |
| `ROL(IN, N)` | Rotate left; bits leaving the left end re-enter on the right |
| `ROR(IN, N)` | Rotate right; bits leaving the right end re-enter on the left |

**Example**



```
VAR
    w : WORD := 16#00F3;
    r : WORD;
END_VAR

r := SHL(w, 4);      (* 16#0F30 *)
r := SHR(w, 4);      (* 16#000F *)
r := ROL(w, 4);      (* 16#0F30 for 16-bit word when upper nibble is 0 *)
```

**Key Points**

- Shifting an unsigned bit-string left by $k$ positions multiplies the value by $2^k$ if no significant bits are lost; shifting right by $k$ divides by $2^k$ (integer truncation).
- Arithmetic (sign-preserving) right shifts on signed integers are not defined for IEC bit-string shifts; behavior on signed types is platform dependent. [Unverified] Confirm before using shifts for signed arithmetic.

### Shift Registers for Conveyor and Part Tracking

The classic use of a bit shift register is to track the position of items along a conveyor without dedicated sensors at every location.

**Principle:** Each bit position represents a fixed slot on the conveyor. A pulse generated by an encoder or by a "next slot" sensor advances the register. A new bit is inserted at the input end (1 = part present, 0 = empty). When the bit reaches a chosen position, it triggers an action such as a reject gate or a pusher.

```mermaid
flowchart LR
    S[Inspection sensor result] --> IN[Data input bit]
    P[Slot pulse from encoder or sensor] --> SH[Shift trigger]
    IN --> R0[Bit 0]
    SH --> R0
    R0 --> R1[Bit 1] --> R2[Bit 2] --> R3[Bit 3] --> R4[Bit 4] --> R5[Bit 5]
    R4 --> G[Reject gate action at bit 4]
    R5 --> U[Unload bit / discard]
```

**Example**

A vision system marks each part as good (0) or bad (1) at the inspection station. The reject gate is located four slots downstream.



```
(* Structured Text: 16-bit tracking register *)
VAR
    track      : WORD := 0;
    slot_pulse : BOOL;      (* one pulse per part slot passing *)
    slot_prev  : BOOL;
    slot_edge  : BOOL;
    bad_part   : BOOL;      (* inspection result for the part entering *)
    reject     : BOOL;
END_VAR

slot_edge := slot_pulse AND NOT slot_prev;
slot_prev := slot_pulse;

IF slot_edge THEN
    track := SHL(track, 1);
    IF bad_part THEN
        track := track OR 16#0001;
    END_IF;
END_IF;

(* Test bit 4 for the reject position *)
reject := (track AND 16#0010) <> 0;
```

**Output (Trace)**



```
Slot pulse 1: bad_part = 1 -> track = 0000 0000 0000 0001
Slot pulse 2: bad_part = 0 -> track = 0000 0000 0000 0010
Slot pulse 3: bad_part = 0 -> track = 0000 0000 0000 0100
Slot pulse 4: bad_part = 0 -> track = 0000 0000 0000 1000
Slot pulse 5: bad_part = 0 -> track = 0000 0000 0001 0000  -> reject = TRUE
```

**Key Points**

- Tracking accuracy depends on the shift pulse corresponding exactly to slot movement. If the conveyor stops, no pulses are generated and the register correctly holds position.
- Slipping product, manual removal, or missed pulses desynchronize the register from physical reality. Use a verification sensor at the action point to confirm.
- On power loss, decide whether to retain the register or clear it and require operator clearing of the line. Retentive declaration is platform dependent.
- Use a separate register for each attribute (for example, bad/good and gauge-pass), or use a word-based shift register when several attributes per slot are needed.

### Word Shift Register with Multiple Attributes

When each slot must carry a multi-bit or numeric attribute (part type, batch code, weight), use an array as the shift register.



```
VAR
    slot_type : ARRAY[0..9] OF INT;
END_VAR

IF slot_edge THEN
    FOR i := 9 TO 1 BY -1 DO
        slot_type[i] := slot_type[i - 1];
    END_FOR;
    slot_type[0] := incoming_type;
END_IF;
```

The value at `slot_type[6]` can then select a sorting lane at the diverter position.

### Circular (Rotating) Shift Registers

A rotate keeps all data within the register. This is used for ring counters, rotating sequences, and carousel indexing.

**Example (Ring counter, one active bit)**



```
(* 8-position carousel: one bit set at the current station *)
IF advance_edge THEN
    stations := ROL(stations, 1);      (* for a BYTE: 16#01, 16#02, 16#04, ... 16#80, then 16#01 *)
END_IF;
```

**Output**



```
Initial:  0000 0001
Advance:  0000 0010
...
Position 8 -> 1000 0000
Advance:  0000 0001    (wraps to the start)
```

**Key Points**

- Only one bit should be set in a ring counter; add validation logic that detects zero or multiple bits set and re-initializes.
- A twisted-ring (Johnson) counter feeds the inverted output bit back to the input, producing $2n$ unique states from $n$ bits.

### FIFO Stacks

#### Concept

A FIFO stores items in arrival order and returns the oldest first. Items enter at the **tail** (load) and leave from the **head** (unload). FIFOs decouple producers from consumers that operate at different rates, such as an upstream process that outputs parts in bursts and a downstream station that consumes them one at a time.

```mermaid
flowchart LR
    L[Load / Enqueue] --> T[Tail pointer]
    T --> A[(FIFO array: slot 0 ... slot N-1)]
    A --> H[Head pointer]
    H --> U[Unload / Dequeue]
    A --> C[Count / Position counter]
    C --> F[Full flag]
    C --> E[Empty flag]
```

#### Vendor-Style FIFO Instructions

Many PLCs provide paired load and unload instructions that share a **control structure** holding the length, current position, and status bits:

| Element | Description |
| --- | --- |
| Source | Value to load (for load instruction) |
| FIFO array | Destination storage for the queue |
| Destination | Location that receives the unloaded value |
| Control | Structure containing length, position, and status bits (for example, enable, done, empty, full) |
| Length | Maximum number of elements |
| Position | Number of items currently stored |

In Allen-Bradley Logix, the pair is `FFL` (FIFO Load) and `FFU` (FIFO Unload), sharing a `CONTROL` tag with `.LEN`, `.POS`, `.EN`, `.EU`, `.DN`, `.EM` members. Mitsubishi provides `SFWR` (shift-write) and `SFRD` (shift-read) working with a device block. Other platforms implement FIFOs in libraries or user function blocks. [Unverified] Member names and semantics can differ between firmware versions and legacy families such as SLC 500 and PLC-5.

**Behavior Summary**

| Event | Result |
| --- | --- |
| Load with room available | Value is stored at the tail; position increments |
| Load when full | Value is rejected; full/done status set; no overwrite |
| Unload with data available | Oldest value goes to destination; remaining items move forward (or head pointer advances); position decrements |
| Unload when empty | Destination is unchanged or set to zero (platform dependent); empty status set |

**Key Points**

- Load and unload instructions are typically **edge triggered**: the rung condition must transition from false to true to execute a single load or unload. Holding the input true does not repeat the operation on platforms with internal edge memory.
- Two separate rungs (or two program tasks) can load and unload the same FIFO, so both must reference the same control structure.

#### Shifting FIFO vs. Circular FIFO

There are two common implementations:

1. **Shifting FIFO:** The head is always element 0. On each unload, all remaining elements move down one position. Simple, but unload cost grows with the number of items: $O(n)$.
2. **Circular FIFO:** Head and tail indices advance around the array using modular arithmetic. Load and unload cost is constant: $O(1)$.

The wrap-around index update is:

$$\text{next} = (\text{current} + 1) \bmod N$$

The number of stored items can be tracked with a count, or derived from the indices when one slot is intentionally left empty to distinguish full from empty:

$$\text{count} = (\text{tail} - \text{head} + N) \bmod N$$

#### Circular FIFO Implementation (Structured Text)

**Example**



```
FUNCTION_BLOCK FB_Fifo16
VAR_INPUT
    enqueue : BOOL;          (* rising edge loads *)
    dequeue : BOOL;          (* rising edge unloads *)
    data_in : DINT;
    reset   : BOOL;
END_VAR
VAR_OUTPUT
    data_out  : DINT;
    count     : INT;
    is_empty  : BOOL;
    is_full   : BOOL;
    overflow  : BOOL;
    underflow : BOOL;
END_VAR
VAR
    buf      : ARRAY[0..15] OF DINT;
    head     : INT := 0;
    tail     : INT := 0;
    enq_prev : BOOL;
    deq_prev : BOOL;
END_VAR

IF reset THEN
    head := 0; tail := 0; count := 0;
    overflow := FALSE; underflow := FALSE;
ELSE
    (* Enqueue on rising edge *)
    IF enqueue AND NOT enq_prev THEN
        IF count < 16 THEN
            buf[tail] := data_in;
            tail  := (tail + 1) MOD 16;
            count := count + 1;
            overflow := FALSE;
        ELSE
            overflow := TRUE;
        END_IF;
    END_IF;

    (* Dequeue on rising edge *)
    IF dequeue AND NOT deq_prev THEN
        IF count > 0 THEN
            data_out := buf[head];
            head  := (head + 1) MOD 16;
            count := count - 1;
            underflow := FALSE;
        ELSE
            underflow := TRUE;
        END_IF;
    END_IF;
END_IF;

enq_prev := enqueue;
deq_prev := dequeue;
is_empty := (count = 0);
is_full  := (count = 16);
END_FUNCTION_BLOCK
```

**Example (Trace)**



```
Initial:      head=0, tail=0, count=0
Enqueue 111:  buf[0]=111, tail=1, count=1
Enqueue 222:  buf[1]=222, tail=2, count=2
Enqueue 333:  buf[2]=333, tail=3, count=3
Dequeue:      data_out=111, head=1, count=2
Dequeue:      data_out=222, head=2, count=1
Enqueue 444:  buf[3]=444, tail=4, count=2
Dequeue:      data_out=333, head=3, count=1
```

**Key Points**

- Retrieval order is strictly arrival order: 111, 222, 333, 444.
- Always evaluate overflow and underflow flags; dropping a part ID silently is a common source of tracking errors.
- Because `enq_prev` and `deq_prev` are updated at the end of the block, the edge detection works on the next scan.

#### FIFO Application: Part Sequencing

An upstream station reads a barcode and enqueues the part ID. A downstream station dequeues the ID when the part arrives, and uses it to select a program or label. If the physical order of parts changes (for example, a part is manually removed), the FIFO desynchronizes; include an identification check (rescan) at the consuming station when order integrity is critical.

### LIFO Stacks

#### Concept

A LIFO stack adds and removes items at the same end, so the last item stored is the first retrieved. A single **stack pointer** (SP) tracks the next free position. Storing is a **push**; retrieving is a **pop**.

```mermaid
flowchart TD
    PU[Push value] --> W[Write to stack at SP]
    W --> I[SP = SP + 1]
    PO[Pop request] --> D[SP = SP - 1]
    D --> R[Read stack at SP]
    I --> CH1{SP = N ?}
    CH1 -- Yes --> FU[Stack full flag]
    D --> CH2{SP = 0 ?}
    CH2 -- Yes --> EM[Stack empty flag]
```

#### Vendor-Style LIFO Instructions

Some platforms provide paired instructions analogous to the FIFO pair: in Allen-Bradley Logix these are `LFL` (LIFO Load) and `LFU` (LIFO Unload), which also use a control structure with length and position. Other platforms require a user-built implementation. [Unverified] Confirm availability on the specific controller.

#### LIFO Implementation (Structured Text)

**Example**



```
FUNCTION_BLOCK FB_Stack10
VAR_INPUT
    push     : BOOL;      (* rising edge *)
    pop      : BOOL;      (* rising edge *)
    data_in  : INT;
    reset    : BOOL;
END_VAR
VAR_OUTPUT
    data_out : INT;
    depth    : INT;
    empty    : BOOL;
    full     : BOOL;
    error    : BOOL;
END_VAR
VAR
    stk       : ARRAY[0..9] OF INT;
    sp        : INT := 0;
    push_prev : BOOL;
    pop_prev  : BOOL;
END_VAR

IF reset THEN
    sp := 0;
    error := FALSE;
ELSE
    IF push AND NOT push_prev THEN
        IF sp < 10 THEN
            stk[sp] := data_in;
            sp := sp + 1;
        ELSE
            error := TRUE;        (* overflow *)
        END_IF;
    END_IF;

    IF pop AND NOT pop_prev THEN
        IF sp > 0 THEN
            sp := sp - 1;
            data_out := stk[sp];
        ELSE
            error := TRUE;        (* underflow *)
        END_IF;
    END_IF;
END_IF;

push_prev := push;
pop_prev  := pop;
depth := sp;
empty := (sp = 0);
full  := (sp = 10);
END_FUNCTION_BLOCK
```

**Output (Trace)**



```
Push 10: stk[0]=10, sp=1
Push 20: stk[1]=20, sp=2
Push 30: stk[2]=30, sp=3
Pop:     data_out=30, sp=2
Pop:     data_out=20, sp=1
Push 40: stk[1]=40, sp=2
Pop:     data_out=40, sp=1
```

**Key Points**

- The retrieval order is the reverse of storage order: 30, 20, then 40 (newest first).
- Popped data remains physically in the array until overwritten; the stack pointer, not the array contents, defines validity.
- LIFO applications in PLC programs include saving and restoring state during interrupt-like sequences, retracing a path in reverse (for example, a robot or gantry returning through previously visited positions), and stacking layers in palletizing where the last layer placed is the first removed during depalletizing.

### FIFO vs. LIFO Comparison

| Attribute | FIFO | LIFO |
| --- | --- | --- |
| Retrieval order | Oldest first | Newest first |
| Pointers | Head and tail (or a position counter) | One stack pointer |
| Typical use | Queues, part sequencing, logging | Reverse retracing, nested state, depalletizing |
| Fairness | Preserves arrival order | May starve older items |
| Complexity (circular) | $O(1)$ per operation | $O(1)$ per operation |
| Overflow rule | Reject or flag on load when full | Reject or flag on push when full |
| Underflow rule | Flag on unload when empty | Flag on pop when empty |

### Design Considerations

#### Sizing

The FIFO depth must cover the worst-case difference between the arrival and consumption rates over the longest expected interval. For an arrival rate $\lambda$ (items/s), a consumption rate $\mu$ (items/s), and a burst duration $T$ during which $\lambda > \mu$:

$$N_{min} \ge (\lambda - \mu)\cdot T$$

**Example**

Parts arrive at 2 per second in bursts lasting 20 s, while the consumer processes 1.5 per second:

$$N_{min} \ge (2 - 1.5)\cdot 20 = 10 \text{ items}$$

A margin (for example, 25 to 50 percent) is normally added, giving a depth of 13 to 15. Choose a value that fits the application, then confirm by testing.

#### Shift Register Length

For conveyor tracking with slot pitch $p$ (distance between slots) and a distance $D$ between the inspection point and the action point, the register position of the action bit is:

$$k = \frac{D}{p}$$

Round to the nearest integer, and calibrate against the physical system.

#### Edge Triggering and One-Shots

Every shift, load, unload, push, and pop should be tied to a **single-scan pulse**. If two operations (load and unload) occur in the same scan on the same structure, the processing order can affect the result. [Unverified] Behavior for simultaneous load and unload on one control structure is platform dependent; verify the manual and avoid the situation by design where possible.

#### Retentive Data

Determine whether the queue contents must survive power loss:

- **Retentive:** Preserves items across power cycles, but the physical world may have changed (parts removed during downtime). Provide a manual clear or verification procedure on restart.
- **Non-retentive:** Starts empty after power-up; safer where the line is emptied on shutdown.

#### Multi-Task and Interrupt Access

If a periodic task and a continuous task both access the same queue, the operations may interleave in the middle of an update, corrupting indices. [Inference] Where the platform permits, protect access with a single owner task, a semaphore or lock function, or a message-passing design in which only one task modifies the pointers.

#### Data Integrity Checks

- Validate that `count` never exceeds the array size or falls below 0.
- Compare `count` with the difference derived from head and tail.
- Reset and raise an alarm if an invariant fails.

### Common Applications

| Application | Structure | Description |
| --- | --- | --- |
| Reject tracking on a conveyor | Bit shift register | Inspection result advances with each slot pulse until it reaches the reject gate |
| Bottle filling carousel | Ring counter (rotate) | Active bit identifies the current filling head |
| Part ID sequencing | FIFO | Barcode IDs queue between reading and consumption stations |
| Moving average filter | Word shift register or circular buffer | Last N samples stored, average recomputed each update |
| Event/alarm history | Circular FIFO | Latest N events retained, oldest overwritten or discarded |
| Palletizing/depalletizing | LIFO | Layers or positions retraced in reverse order |
| Recipe step nesting | LIFO | Return-step pointers stored for sub-sequences |
| Job scheduling | FIFO (or priority queue) | Orders processed in the order received |

### Moving Average Using a Shift Register

**Example**



```
(* 8-sample moving average using a circular buffer and running sum *)
VAR
    samples : ARRAY[0..7] OF REAL;
    idx     : INT := 0;
    sum     : REAL := 0.0;
    avg     : REAL;
END_VAR

IF sample_edge THEN
    sum := sum - samples[idx] + new_sample;
    samples[idx] := new_sample;
    idx := (idx + 1) MOD 8;
    avg := sum / 8.0;
END_IF;
```

The equivalent formula is:

$$\bar{x}_k = \frac{1}{N}\sum_{j=0}^{N-1} x_{k-j}$$

**Key Points**

- The initial average is biased low until the buffer has been filled; track a sample count and divide by it until $N$ samples exist.
- The running-sum approach can accumulate floating-point rounding error over very long runs. [Unverified] Periodically recompute the sum from the buffer, or use LREAL.

### Vendor Instruction Examples

Mnemonics differ across platforms. The table gives representative examples; confirm against the current reference for the exact model and firmware.

| Function | IEC 61131-3 style | Rockwell (Logix) | Siemens (TIA Portal) | Mitsubishi (MELSEC) |
| --- | --- | --- | --- | --- |
| Bit shift left/right | `SHL`, `SHR` | `BSL`, `BSR` | `SHL`, `SHR` | `SFTL`, `SFTR` |
| Rotate | `ROL`, `ROR` | `ROL`/`ROR` (Logix Designer variants) or user code | `ROL`, `ROR` | `ROL`, `ROR`, `RCL`, `RCR` |
| FIFO load | Library or user FB | `FFL` | User code / library | `SFWR` |
| FIFO unload | Library or user FB | `FFU` | User code / library | `SFRD` |
| LIFO load | Library or user FB | `LFL` | User code / library | Pointer-based user logic |
| LIFO unload | Library or user FB | `LFU` | User code / library | Pointer-based user logic |
| Word block shift | Loop or `MEMMOVE` | `COP` with offset / loop | `MOVE_BLK` with offset / loop | `WSFL`, `WSFR` |

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Register fills with 1s immediately | Shift instruction level-triggered with rung held true | Add a one-shot or use a pulse input |
| Bit reaches reject gate at wrong time | Wrong bit position or wrong slot pitch calibration | Recalculate $k = D/p$ and calibrate |
| Register out of sync with product | Missed pulses, slipping product, manual removal | Add verification sensor; add a resync/clear procedure |
| FIFO loads several copies of one item | Load not edge triggered | Use a rising-edge one-shot on the load rung |
| Item lost silently | Load attempted while full | Monitor the full/overflow flag; enlarge queue or stop upstream |
| Unload returns zero or stale data | Unload attempted while empty | Check empty flag before using the output |
| Pointer beyond array | Missing wrap-around or wrong array length | Apply modulo update; use array bounds constants |
| Wrong item returned from stack | FIFO used where LIFO needed, or vice versa | Verify retrieval order requirement |
| Data lost after power cycle | Non-retentive storage | Declare retentive or reload from external storage |
| Major fault when accessing the buffer | Index out of range | Range-check indices before every array access |
| Stack overflow flagged in normal use | Push without matching pops | Trace push/pop balance; enlarge depth |

### Best Practices

- Use named constants for register length, queue depth, and pointer limits.
- Trigger every shift, load, unload, push, and pop with a one-shot pulse.
- Always monitor and act on full, empty, overflow, and underflow indicators.
- Prefer circular buffers for high-rate queues to avoid shifting all elements on each unload.
- Wrap FIFO and LIFO logic in reusable function blocks with clear interfaces and reset inputs.
- Include a manual reset and a resynchronization routine for tracking registers.
- Verify tracking with physical sensors at the action point, not only with register contents.
- Document whether each structure is retentive and what restart procedure applies.
- Limit each queue to a single modifying task, or protect shared access.
- Test with empty, one item, full, and overflow conditions, and with rapid consecutive events.

**Conclusion**

Shift registers, FIFO queues, and LIFO stacks provide ordered, position-aware storage that PLC programs use for conveyor tracking, sequencing, buffering, and reverse retracing. Reliable designs depend on correct edge-triggered execution, accurate pointer or position handling, explicit full and empty checks, appropriate sizing, and a defined restart and resynchronization strategy. Since instruction syntax, control structures, and edge behavior differ between vendors, confirming platform-specific semantics and testing boundary conditions are essential.

**Related Topics**

- Array and table manipulation
- Bit-level instructions and bit-string operations (SHL, SHR, ROL, ROR)
- One-shot and edge-detection instructions
- Encoder-based position tracking and high-speed counters
- User-defined types and structures for queue records
- Moving average, filtering, and signal smoothing
- Retentive memory and power-loss recovery
- Sequencer instructions and drum controllers
- Event logging and alarm history buffers
- Task scheduling and shared-data protection