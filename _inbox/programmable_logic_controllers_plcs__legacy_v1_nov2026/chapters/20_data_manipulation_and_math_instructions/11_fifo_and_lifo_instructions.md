## FIFO and LIFO Instructions

### Overview

FIFO (First-In, First-Out) and LIFO (Last-In, First-Out) instructions let a PLC treat a block of memory as an ordered data buffer. A **FIFO** behaves like a queue: the oldest value stored is the first value retrieved. A **LIFO** behaves like a stack: the newest value stored is the first value retrieved.

Both are built on the same ingredients:

- A **data array** (the buffer) holding values of one data type.
- A **length** (`LEN`), the maximum number of elements the buffer may hold.
- A **position** (`POS`), the number of elements currently stored, which is also the index of the next free slot.
- A **load** operation that copies a source value into the buffer.
- An **unload** operation that copies a stored value into a destination.
- **Status flags** such as full (done) and empty.

These instructions are *edge-triggered*. The load or unload happens once on each false-to-true transition of the rung condition, not on every scan. A **one-shot** (ONS) is an instruction that outputs true for exactly one scan when its input goes from false to true. Platforms that do not edge-trigger internally need one added.

**Key Points**

- FIFO = queue (oldest out first). LIFO = stack (newest out first).
- Load and unload are normally triggered by a rising edge, not by a level.
- `POS` tracks how many items are stored. `POS = LEN` means full, and `POS = 0` means empty.
- FIFO unload typically shifts the remaining data toward index 0. LIFO unload only moves the pointer.
- Allen-Bradley provides native instructions (`FFL`, `FFU`, `LFL`, `LFU`). Many other platforms need a library function block or hand-written logic.

### Typical Applications

| Application | Structure | Why |
| --- | --- | --- |
| Part/ID tracking on a conveyor between two sensors | FIFO | Parts leave in the order they entered |
| Alarm or event queue awaiting HMI acknowledgment | FIFO | Process events chronologically |
| Recipe or batch order queue | FIFO | Execute batches in order of request |
| Pallet stacking/destacking (depalletizing) | LIFO | Last layer placed is the first removed |
| Undo/rollback of recent positions or states | LIFO | Retrieve the most recent state first |
| Tool or sequence call-return history | LIFO | Return in reverse order of entry |
| Smoothing/averaging buffer for measurements | FIFO | Drop the oldest sample as new samples arrive |

### Data Flow Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>FIFO and LIFO Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="22" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">FIFO and LIFO Data Flow (svg_diagram)</text>

<text x="20" y="62" font-family="Arial" font-size="14" font-weight="bold" fill="`#111111`">FIFO</text>

<rect x="160" y="70" width="60" height="40" fill="`#cde7ff`" stroke="`#333333`" />

<rect x="230" y="70" width="60" height="40" fill="`#cde7ff`" stroke="`#333333`" />

<rect x="300" y="70" width="60" height="40" fill="`#cde7ff`" stroke="`#333333`" />

<rect x="370" y="70" width="60" height="40" fill="`#f2f2f2`" stroke="`#333333`" />

<rect x="440" y="70" width="60" height="40" fill="`#f2f2f2`" stroke="`#333333`" />

<text x="190" y="95" text-anchor="middle" font-family="Arial" font-size="14" fill="`#111111`">5</text>

<text x="260" y="95" text-anchor="middle" font-family="Arial" font-size="14" fill="`#111111`">8</text>

<text x="330" y="95" text-anchor="middle" font-family="Arial" font-size="14" fill="`#111111`">3</text>

<text x="190" y="126" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[0]</text>

<text x="260" y="126" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[1]</text>

<text x="330" y="126" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[2]</text>

<text x="400" y="126" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[3]</text>

<text x="470" y="126" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[4]</text>

<line x1="156" y1="90" x2="70" y2="90" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<text x="110" y="80" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">FFU unload [0]</text>

<line x1="400" y1="40" x2="400" y2="67" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<text x="412" y="52" font-family="Arial" font-size="12" fill="`#111111`">FFL load at POS = 3</text>

<text x="20" y="212" font-family="Arial" font-size="14" font-weight="bold" fill="`#111111`">LIFO</text>

<rect x="160" y="200" width="60" height="40" fill="`#ffe3b3`" stroke="`#333333`" />

<rect x="230" y="200" width="60" height="40" fill="`#ffe3b3`" stroke="`#333333`" />

<rect x="300" y="200" width="60" height="40" fill="`#ffe3b3`" stroke="`#333333`" />

<rect x="370" y="200" width="60" height="40" fill="`#f2f2f2`" stroke="`#333333`" />

<rect x="440" y="200" width="60" height="40" fill="`#f2f2f2`" stroke="`#333333`" />

<text x="190" y="225" text-anchor="middle" font-family="Arial" font-size="14" fill="`#111111`">5</text>

<text x="260" y="225" text-anchor="middle" font-family="Arial" font-size="14" fill="`#111111`">8</text>

<text x="330" y="225" text-anchor="middle" font-family="Arial" font-size="14" fill="`#111111`">3</text>

<text x="190" y="256" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[0]</text>

<text x="260" y="256" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[1]</text>

<text x="330" y="256" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[2]</text>

<text x="400" y="256" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[3]</text>

<text x="470" y="256" text-anchor="middle" font-family="Arial" font-size="12" fill="`#111111`">[4]</text>

<line x1="330" y1="197" x2="330" y2="170" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<text x="320" y="165" text-anchor="end" font-family="Arial" font-size="12" fill="`#111111`">LFU unload [POS-1 = 2]</text>

<line x1="400" y1="170" x2="400" y2="197" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<text x="412" y="165" font-family="Arial" font-size="12" fill="`#111111`">LFL load at POS = 3</text>

<text x="20" y="300" font-family="Arial" font-size="12" fill="`#111111`">POS = next free index. FFU shifts remaining data toward [0]; LFU only decrements POS.</text>

</svg>

### Core Operating Logic

The behavior below describes the typical Allen-Bradley model, which most other implementations resemble. Exact details such as destination handling when empty and flag names vary by platform and firmware, so confirm them in the manual for your controller.

**Load (FFL / LFL)**

1. On a false-to-true transition, check whether the buffer is full ($POS = LEN$).
2. If not full, copy the source value to `array[POS]`.
3. Increment `POS`.
4. If `POS` now equals `LEN`, set the done/full bit.
5. If already full, the load is ignored and the data is not overwritten.

**Unload (FFU)**

1. On a false-to-true transition, check whether the buffer is empty ($POS = 0$).
2. If not empty, copy `array[0]` (the oldest value) to the destination.
3. Shift every remaining element down one index.
4. Decrement `POS`.
5. If `POS` reaches 0, set the empty bit.

**Unload (LFU)**

1. On a false-to-true transition, check whether the buffer is empty.
2. If not empty, decrement `POS`.
3. Copy `array[POS]` (the newest value) to the destination.
4. No shifting occurs, so the retrieved element may remain physically in the array as stale data until it is overwritten.

```mermaid
flowchart TD
    A["Rung condition false-to-true"] --> B{"Instruction type"}
    B -->|"FFL or LFL"| C{"POS less than LEN"}
    C -->|"Yes"| D["Copy Source to array at POS"]
    D --> E["POS = POS + 1"]
    E --> F{"POS equals LEN"}
    F -->|"Yes"| G["Set DN full bit"]
    F -->|"No"| H["End"]
    C -->|"No"| I["Ignore load, buffer full"]
    B -->|"FFU"| J{"POS greater than 0"}
    J -->|"Yes"| K["Dest = array 0, shift data down"]
    K --> L["POS = POS - 1"]
    L --> M{"POS equals 0"}
    M -->|"Yes"| N["Set EM empty bit"]
    M -->|"No"| H
    J -->|"No"| O["Ignore unload, buffer empty"]
    B -->|"LFU"| P{"POS greater than 0"}
    P -->|"Yes"| Q["POS = POS - 1, Dest = array at POS"]
    Q --> M
    P -->|"No"| O
```

### Control Structure Parameters

Allen-Bradley ladder instructions use a **control structure** (a `R` file element in SLC 500/MicroLogix, or a `CONTROL` tag in Logix 5000). It stores the length, position, and status bits for the buffer.

| Parameter | Meaning |
| --- | --- |
| **Source** | Value or address copied into the buffer by a load instruction |
| **FIFO / LIFO** | Starting address of the buffer array (for example `#N7:20` in SLC 500, or `PartQueue[0]` in Logix 5000) |
| **Destination** | Where an unloaded value is written |
| **Control** | Control structure holding `LEN`, `POS`, and status bits |
| **Length** | Number of elements in the buffer |
| **Position** | Initial or current index (normally 0 at startup) |

Status bits (names follow Allen-Bradley convention):

| Bit | Meaning |
| --- | --- |
| `EN` | Load instruction enabled (follows rung condition) |
| `EU` | Unload instruction enabled |
| `DN` | Done, set when the buffer is full |
| `EM` | Empty, set when `POS = 0` |

> The load and unload instructions that operate on one buffer must **share the same control structure and the same array**. Using separate controls for the load and unload of the same buffer leads to inconsistent `POS` values and data corruption.

### Platform Support Summary

| Platform | Native FIFO/LIFO? | Typical approach |
| --- | --- | --- |
| Allen-Bradley Logix 5000 / SLC 500 / MicroLogix / PLC-5 | Yes | `FFL`, `FFU`, `LFL`, `LFU` |
| Omron CS/CJ series | Yes (stack instructions) | `FIFO`, `LIFO`, with a stack area defined by `SSET` |
| Mitsubishi FX series | Partial | `SFWR` (shift write) and `SFRD` (shift read) for FIFO behavior; some models offer `POP` for last-written data |
| Siemens S7-1200/1500 | No dedicated ladder instruction [Inference: based on standard instruction sets; verify for your TIA Portal version] | Arrays with SCL logic, or a library block |
| IEC 61131-3 (CODESYS, etc.) | Not part of the standard | Library blocks (for example OSCAT BASIC FIFO/stack blocks) or custom function blocks |

Instruction names, operand order, and library block interfaces change between product families and versions. Always check the instruction reference for the exact controller.

### Example: Conveyor Part Tracking with FIFO (Logix 5000)

**Scenario:** Parts pass an entry photo-eye, each tagged with a lot ID read from a scanner. Three meters downstream a reject station must divert parts from a bad lot. Parts never overtake each other, so a FIFO guarantees the ID that comes out matches the part at the reject station.

**Tags**

| Tag | Type | Purpose |
| --- | --- | --- |
| `PartQueue[0..11]` | `DINT[12]` | FIFO buffer |
| `PartQueue_CTL` | `CONTROL` | Control (`.LEN = 12`) |
| `Lot_ID_In` | `DINT` | ID from scanner |
| `Reject_ID` | `DINT` | ID of part at reject station |
| `Entry_PE`, `Reject_PE` | `BOOL` | Photo-eye inputs |
| `Bad_Lot_ID` | `DINT` | Operator-entered bad lot |
| `Reject_Diverter` | `BOOL` | Output |

**Logic (text representation of ladder)**

```plaintext
// Rung 0: Load the scanned ID when a part enters
XIC(Entry_PE)
FFL(Lot_ID_In, PartQueue[0], PartQueue_CTL, 12, 0);

// Rung 1: Unload the oldest ID when a part arrives at the reject station
XIC(Reject_PE)
FFU(PartQueue[0], Reject_ID, PartQueue_CTL, 12, 0);

// Rung 2: Compare and divert
XIC(PartQueue_CTL.EU) EQU(Reject_ID, Bad_Lot_ID) OTE(Reject_Diverter);

// Rung 3: Clear the queue on operator request or line changeover
XIC(Queue_Clear_PB)
RES(PartQueue_CTL);
```

A `RES` (reset) on a control structure sets its `POS` and status bits back to their initial state but does not erase array contents. Treat contents past `POS` as meaningless.

**Equivalent SLC 500 / MicroLogix syntax (text representation)**

```plaintext
|--[ I:1/0 ]--------------------------------------------------------|
                 FFL  Source #N10:0? -> N7:0
                      FIFO    #N7:20
                      Control R6:0
                      Length  10
                      Position 0
|--[ I:1/1 ]--------------------------------------------------------|
                 FFU  FIFO    #N7:20
                      Dest    N7:1
                      Control R6:0
                      Length  10
                      Position 0
```

(`N7:0` is the source word loaded into the stack; `N7:1` receives the unloaded value; verify operand layout against your processor's instruction set manual.)

**Output**

Sequence of loads of lot IDs 5, 8, 3 followed by two unloads, for a buffer with `LEN = 5`:

| Step | Action | Array [0..4] | POS | Destination |
| --- | --- | --- | --- | --- |
| 0 | Initial | – – – – – | 0 | – |
| 1 | Load 5 | 5 – – – – | 1 | – |
| 2 | Load 8 | 5 8 – – – | 2 | – |
| 3 | Load 3 | 5 8 3 – – | 3 | – |
| 4 | Unload | 8 3 – – – | 2 | **5** |
| 5 | Unload | 3 – – – – | 1 | **8** |

### Example: Pallet Stack with LIFO

The same input sequence on a LIFO returns data in reverse order:

| Step | Action | Array [0..4] | POS | Destination |
| --- | --- | --- | --- | --- |
| 0 | Initial | – – – – – | 0 | – |
| 1 | Load 5 (`LFL`) | 5 – – – – | 1 | – |
| 2 | Load 8 | 5 8 – – – | 2 | – |
| 3 | Load 3 | 5 8 3 – – | 3 | – |
| 4 | Unload (`LFU`) | 5 8 (3 stale) – – | 2 | **3** |
| 5 | Unload | 5 (8 stale) (3 stale) – – | 1 | **8** |

The `POS` pointer defines which elements are valid. Stale values above `POS` should never be read directly.

### Portable Implementation in Structured Text

When a controller has no native instruction, build the buffer as a function block. The FIFO below uses a **circular buffer**, where head and tail indices wrap around using modulo arithmetic, so unloading never shifts data.

$$tail_{next} = (tail + 1) \bmod N$$



$$head_{next} = (head + 1) \bmod N$$

```iecst
FUNCTION_BLOCK FB_Fifo
VAR_INPUT
    Push      : BOOL;     // load request (rising edge)
    Pop       : BOOL;     // unload request (rising edge)
    Reset     : BOOL;     // clear buffer
    DataIn    : DINT;
END_VAR
VAR_OUTPUT
    DataOut   : DINT;
    Full      : BOOL;
    Empty     : BOOL := TRUE;
    Count     : INT;
    Overflow  : BOOL;     // push attempted while full (one scan)
    Underflow : BOOL;     // pop attempted while empty (one scan)
END_VAR
VAR
    Buffer    : ARRAY[0..15] OF DINT;   // N = 16
    Head      : INT;                    // next index to read
    Tail      : INT;                    // next index to write
    PushPrev  : BOOL;
    PopPrev   : BOOL;
END_VAR

Overflow  := FALSE;
Underflow := FALSE;

IF Reset THEN
    Head := 0; Tail := 0; Count := 0;
ELSE
    IF Push AND NOT PushPrev THEN
        IF Count < 16 THEN
            Buffer[Tail] := DataIn;
            Tail  := (Tail + 1) MOD 16;
            Count := Count + 1;
        ELSE
            Overflow := TRUE;
        END_IF
    END_IF

    IF Pop AND NOT PopPrev THEN
        IF Count > 0 THEN
            DataOut := Buffer[Head];
            Head  := (Head + 1) MOD 16;
            Count := Count - 1;
        ELSE
            Underflow := TRUE;
        END_IF
    END_IF
END_IF

PushPrev := Push;
PopPrev  := Pop;
Full     := (Count = 16);
Empty    := (Count = 0);
END_FUNCTION_BLOCK
```

The LIFO needs only one index, because the top of the stack is `Count - 1`:

```iecst
FUNCTION_BLOCK FB_Lifo
VAR_INPUT
    Push   : BOOL;
    Pop    : BOOL;
    Reset  : BOOL;
    DataIn : DINT;
END_VAR
VAR_OUTPUT
    DataOut   : DINT;
    Full      : BOOL;
    Empty     : BOOL := TRUE;
    Count     : INT;
    Overflow  : BOOL;
    Underflow : BOOL;
END_VAR
VAR
    Buffer   : ARRAY[0..15] OF DINT;
    PushPrev : BOOL;
    PopPrev  : BOOL;
END_VAR

Overflow  := FALSE;
Underflow := FALSE;

IF Reset THEN
    Count := 0;
ELSE
    IF Push AND NOT PushPrev THEN
        IF Count < 16 THEN
            Buffer[Count] := DataIn;
            Count := Count + 1;
        ELSE
            Overflow := TRUE;
        END_IF
    END_IF

    IF Pop AND NOT PopPrev THEN
        IF Count > 0 THEN
            Count   := Count - 1;
            DataOut := Buffer[Count];
        ELSE
            Underflow := TRUE;
        END_IF
    END_IF
END_IF

PushPrev := Push;
PopPrev  := Pop;
Full     := (Count = 16);
Empty    := (Count = 0);
END_FUNCTION_BLOCK
```

Usage:

```iecst
PartFifo(Push := Entry_PE, Pop := Reject_PE, Reset := Clear_PB, DataIn := Lot_ID_In);
Reject_ID := PartFifo.DataOut;
```

### Shift-Based vs Circular Implementation

| Aspect | Shift-based FIFO (`FFU` model) | Circular buffer |
| --- | --- | --- |
| Unload cost | Moves $n - 1$ elements, so $O(n)$ | Moves pointer only, so $O(1)$ |
| Position of oldest item | Always index 0 | Moves with `Head` |
| Debugging | Easy to read in a data table | Requires tracking `Head`/`Tail` |
| Scan-time impact | Grows with length | Constant |

An approximate unload execution time for a shift-based FIFO is:

$$t_{unload} \approx k \cdot (n - 1)$$

where $k$ is the per-element move time of the controller [Inference: platform-dependent and not benchmarked here]. For large buffers (hundreds or thousands of elements) on a short-scan task, prefer a circular implementation.

### Sizing the Buffer

The buffer must hold the maximum number of items that can be in transit between the load point and the unload point at once. For a conveyor with a distance $d$ between the entry and exit sensors and a minimum part pitch $p$:

$$N_{min} = \left\lceil \frac{d}{p} \right\rceil$$

Add a safety margin for double-detections, manual loading, or jams:

$$N = N_{min} + margin$$

**Example:** With $d = 3.0\ \text{m}$ and $p = 0.3\ \text{m}$, $N_{min} = 10$. A margin of 2 gives $N = 12$, matching the `LEN` used in the conveyor example above.

### Design Considerations and Best Practices

1. **Edge-trigger every load and unload.** Native Allen-Bradley instructions trigger on the rung transition, but custom blocks need an explicit rising-edge detector. A level-driven load fills the whole buffer within a few scans.
2. **Guard against overflow and underflow.** Use the full and empty bits to block loads or unloads, or to raise an alarm. Silent drops lose track of parts.
3. **Share one control per buffer.** Keep one control structure and one array for each load/unload pair.
4. **Initialize on startup and mode changes.** Reset `POS` at first scan or line changeover so stale data from a prior run is not consumed.
5. **Decide on retentive behavior.** If the queue must survive a power cycle (for example, parts physically still on the belt), keep the array and control in retentive memory. Otherwise clear them at startup. Retention rules vary by platform.
6. **Avoid load and unload in different tasks without protection.** If an interrupt or periodic task loads while a continuous task unloads, the shared `POS` and array can be modified mid-operation. Keep both operations in one task, or use buffering or synchronization appropriate to the platform [Inference: behavior depends on the task model of the controller].
7. **Match data types.** The source, array, and destination should have the same data type.
8. **Do not index the array directly while the instruction is active.** Writing array elements or `POS` from other logic breaks the instruction's bookkeeping.
9. **Keep it out of safety functions.** Use certified safety logic for safety-related tracking. General data-manipulation instructions are not safety-rated.
10. **Document the meaning of each slot.** If entries represent IDs, states, or indexes, define that in the tag description.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Buffer fills instantly | Load rung is level-driven, or the sensor chatters | Use a one-shot or debounce the input |
| Wrong ID reaches the exit | Parts overtaking each other, missed detection, or a double count | Add sensor validation, or use a tracking table that supports out-of-order removal |
| Unload returns the same value repeatedly | Unload bit held true or edge detect missing | Verify rising-edge logic |
| `POS` exceeds `LEN` or a fault occurs | Control value overwritten by other logic, or a mismatched length | Do not write `POS` manually; ensure a single control per buffer |
| Data is lost after power cycle | Non-retentive tags | Place the array and control in retentive memory (if appropriate) |
| Extra "ghost" values in LIFO | Reading stale data above `POS` | Read only via `LFU` or index `POS - 1` |
| Scan time spikes on unload | Large shift-based FIFO | Reduce length, or use a circular buffer |

### Commissioning Checklist

1. Confirm the array length equals `LEN` (or is larger).
2. Verify the control structure initializes with `POS = 0` and `EM` set.
3. Trigger loads one at a time and confirm `POS` increments.
4. Fill the buffer to capacity and confirm the full bit sets and extra loads are rejected.
5. Unload to empty and confirm the empty bit sets and extra unloads are rejected.
6. Test a power cycle and a clear command.
7. Run a worst-case throughput test at maximum part rate.

### Practice Exercise

**Problem:** A filling line tags each bottle with a recipe number (1–9) at the entry station. Bottles take up to 8 positions to reach the capper. Build the tracking logic with a native FIFO or a custom block.

**Solution outline:**

1. Choose `LEN = 8 + 2 = 10` (8 positions plus margin).
2. Rung 1: on the entry sensor's rising edge, load the recipe number.
3. Rung 2: on the capper sensor's rising edge, unload to `Capper_Recipe`.
4. Rung 3: if `Capper_Recipe` is 0 or the queue is empty at a capper detection, raise a "tracking lost" alarm.
5. Clear the queue on line changeover.

**Conclusion**

FIFO and LIFO instructions turn a simple array into a managed queue or stack, with built-in position tracking and full/empty status. FIFO preserves the order of arrival and suits conveyor tracking, event queues, and batch lists. LIFO retrieves the most recent entry first and suits stacking and rollback tasks. Native instructions such as `FFL`, `FFU`, `LFL`, and `LFU` make this simple on Allen-Bradley platforms, while circular-buffer function blocks provide the same behavior on any IEC 61131-3 controller. Reliable use depends on edge-triggered operation, overflow and underflow protection, a single shared control per buffer, correct sizing, and a clear policy for initialization and power loss.

**Related Topics**

- Circular buffers and ring-buffer function blocks
- One-shot (ONS) and rising-edge detection
- Array and file instructions (copy, fill, shift)
- Bit shift registers and sequencer instructions
- Conveyor tracking and shift-register part tracking
- Retentive memory and startup initialization
- Alarm queues and event logging
- Data logging and averaging buffers
- Structured Text function block design
- Task scheduling and data consistency between tasks