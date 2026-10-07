## Array and Table Manipulation


Array and table manipulation instructions let a Programmable Logic Controller (PLC) program organize related data in indexed collections and then copy, fill, search, sort, shift, and compute over those collections efficiently. An **array** is an ordered collection of elements of the same data type addressed by one or more integer indices. A **table** is a logical use of one or more arrays (or a user-defined structure array) to hold records such as recipes, production logs, lookup values, or queued items, often with a pointer and length counter. Typical uses include recipe storage, first-in-first-out (FIFO) and last-in-first-out (LIFO) buffers, data logging, statistical calculations, alarm histories, lookup-based linearization, and product tracking.

Instruction names, parameters, index bases, and bounds-checking behavior vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

### Array Fundamentals

#### Declaration and Indexing

In IEC 61131-3 Structured Text, arrays are declared with an index range and an element type:



```
VAR
    temps      : ARRAY[0..9] OF REAL;                (* 1-D, 10 elements *)
    grid       : ARRAY[0..3, 0..4] OF INT;           (* 2-D, 4 x 5 = 20 elements *)
    names      : ARRAY[1..8] OF STRING[20];          (* index starts at 1 *)
END_VAR
```

**Key Points**

- The lower bound is declared by the programmer in IEC languages (0 and 1 are both common). Some platforms fix the lower bound at 0.
- Element count for a range `[L..U]` is $U - L + 1$.
- Multi-dimensional arrays are stored in row-major order on many platforms, but memory layout can differ by vendor. [Unverified] Do not rely on layout unless the platform documentation specifies it.
- Legacy file-based systems (for example, Allen-Bradley PLC-5/SLC integer files such as `N7:0`) address data as a file plus element offset, and a "table" is a range of consecutive words.

#### Memory Size and Address

The total memory consumed is approximately:

$$M = N_{elements} \cdot S_{element}$$

where $S_{element}$ is the size in bytes of the element type (for example, 2 for INT, 4 for REAL, 82 or more for a default STRING on some platforms). A 1000-element REAL array uses about 4000 bytes, plus any platform overhead.

#### Indirect (Computed) Addressing

Using a variable as the index selects an element at run time:



```
value := temps[idx];
temps[idx] := new_val;
```

Indirect addressing is the foundation of loops, tables, and buffers. **Bounds violations** occur when the index falls outside the declared range. Behavior varies: some controllers raise a major fault and stop, some clamp, and some read or write adjacent memory silently. Always range-check the index before use:



```
IF (idx >= 0) AND (idx <= 9) THEN
    value := temps[idx];
ELSE
    idx_fault := TRUE;
END_IF;
```

### Categories of Array and Table Instructions

```mermaid
flowchart TD
    A[Array and Table Manipulation] --> B[Element Access]
    A --> C[Block Operations]
    A --> D[Search and Compare]
    A --> E[Ordering]
    A --> F[Buffers and Queues]
    A --> G[Statistics and Math]
    B --> B1[Direct index]
    B --> B2[Indirect index]
    C --> C1[Copy / Move block]
    C --> C2[Fill]
    C --> C3[Clear]
    D --> D1[Linear search]
    D --> D2[Binary search]
    D --> D3[Array compare]
    E --> E1[Sort]
    E --> E2[Shift / Rotate]
    F --> F1[FIFO]
    F --> F2[LIFO]
    F --> F3[Circular buffer]
    G --> G1[Sum / Average]
    G --> G2[Min / Max]
    G --> G3[Standard deviation]
```

### Block Copy, Fill, and Clear

#### Copy

A copy instruction moves a contiguous group of elements from a source array to a destination array. Typical vendor forms include `COP`/`CPS` (Rockwell Logix), `BLKMOV`/`MOVE_BLK` (Siemens), and `BMOV` (Mitsubishi). IEC libraries and many ST environments provide `MEMCPY` or `ARRAY` assignment.

**Example**



```
(* Structured Text: element-by-element copy with a loop *)
FOR i := 0 TO 9 DO
    dst[i] := src[i];
END_FOR;

(* Whole-array assignment where the platform allows identical types *)
dst := src;
```

**Key Points**

- Source and destination must have compatible types and sufficient length; a copy that overruns the destination can overwrite adjacent data or fault.
- Overlapping source and destination ranges may produce incorrect results unless the instruction guarantees overlap-safe behavior. [Unverified] Confirm overlap semantics in the vendor manual.
- Some copy instructions operate on raw bytes and ignore data types (a "synchronous" or memory copy), which is fast but requires care with type sizes.

#### Fill

A fill instruction writes one value into every element of a range (for example, `FLL` in Logix or `FILL` in Siemens).



```
FOR i := 0 TO 99 DO
    buffer[i] := 0.0;
END_FOR;
```

#### Clear

Clearing resets an array to zero, blank strings, or FALSE. It is usually a fill with the type's default value and is commonly used at batch start, after alarm acknowledgment, or when a buffer is reset.

### Search and Compare

#### Linear Search

A linear search scans elements one at a time until a match is found. Its worst-case cost is proportional to the number of elements:

$$T_{linear}(n) = O(n)$$

**Example**



```
(* Find first index where table[i] equals target *)
found := FALSE;
found_idx := -1;
FOR i := 0 TO 49 DO
    IF table[i] = target THEN
        found := TRUE;
        found_idx := i;
        EXIT;
    END_IF;
END_FOR;
```

**Output**



```
target = 42, table[17] = 42  ->  found = TRUE, found_idx = 17
```

#### Binary Search

If the array is **sorted**, binary search halves the search space at each step:

$$T_{binary}(n) = O(\log_2 n)$$

For 1024 elements, at most about 10 comparisons are needed versus up to 1024 for linear search.

**Example**



```
lo := 0;
hi := 49;
found := FALSE;
WHILE (lo <= hi) AND NOT found DO
    mid := (lo + hi) / 2;
    IF table[mid] = target THEN
        found := TRUE;
        found_idx := mid;
    ELSIF table[mid] < target THEN
        lo := mid + 1;
    ELSE
        hi := mid - 1;
    END_IF;
END_WHILE;
```

**Key Points**

- Binary search on an unsorted array gives incorrect results.
- Long `WHILE` or `FOR` loops execute within a single scan and increase scan time. Spread large searches over multiple scans or use a bounded iterations-per-scan strategy to avoid a watchdog timeout.

#### Array Compare

A compare instruction (for example, `FBC` File Bit Compare or `CMP`-style array compare) checks two arrays for equality and often reports the index of the first mismatch.



```
mismatch := FALSE;
FOR i := 0 TO 9 DO
    IF a[i] <> b[i] THEN
        mismatch := TRUE;
        mismatch_idx := i;
        EXIT;
    END_IF;
END_FOR;
```

**Key Points**

- Comparing REAL elements for exact equality is unreliable; compare using a tolerance, e.g., $|a_i - b_i| < \epsilon$.

### Sorting

Sorting arranges elements in ascending or descending order. Some platforms provide a sort instruction (for example, `SIZE`/`SRT` in certain Logix libraries or a `SORT` function in a vendor library); others require a user-written algorithm.

#### Bubble Sort (Simple, Small Arrays)



```
FOR pass := 0 TO n - 2 DO
    FOR j := 0 TO n - 2 - pass DO
        IF data[j] > data[j + 1] THEN
            tmp := data[j];
            data[j] := data[j + 1];
            data[j + 1] := tmp;
        END_IF;
    END_FOR;
END_FOR;
```

**Complexity**

$$T_{bubble}(n) = O(n^2)$$

For 100 elements this is up to roughly $100^2/2 = 5000$ comparisons. For larger arrays, this can exceed the acceptable scan time.

**Example (Input and Output)**



```
Input : [ 42, 7, 19, 3, 28 ]
Output: [  3, 7, 19, 28, 42 ]
```

**Key Points**

- Insertion sort is often better for small or nearly sorted arrays; a quicksort or merge sort is faster for large arrays but requires more code and, for recursive versions, may not be permitted since many PLC platforms disallow or discourage recursion. [Inference]
- To sort a table of records by a key, sort an index array of keys and carry the associated record fields along, or sort an array of structures.
- Spread sorting across multiple scans using a state machine when the array is large.

### Shift, Rotate, and Insert/Delete Operations

#### Shifting

Shifting moves elements toward one end, leaving a vacated position at the other. It is used to maintain a rolling window (for example, the last N sensor readings).



```
(* Shift left: discard element 0, insert new value at end *)
FOR i := 0 TO 8 DO
    window[i] := window[i + 1];
END_FOR;
window[9] := new_reading;
```

#### Rotate

A rotate moves the displaced element to the opposite end instead of discarding it.



```
tmp := ring[0];
FOR i := 0 TO 8 DO
    ring[i] := ring[i + 1];
END_FOR;
ring[9] := tmp;
```

#### Insert and Delete

Inserting at position $p$ shifts elements $p$ to $n-1$ one position toward the end; deleting at $p$ shifts the tail toward the front. Both cost $O(n)$ per operation.



```
(* Delete element at position p from a table of length count *)
FOR i := p TO count - 2 DO
    tbl[i] := tbl[i + 1];
END_FOR;
count := count - 1;
```

**Key Points**

- Iterate in the correct direction when shifting in place. Shifting toward higher indices requires iterating from high to low to avoid overwriting elements before they are moved.
- Bit-shift register instructions (for example, `BSL`/`BSR` in Allen-Bradley, `SFTL`/`SFTR` in Mitsubishi) shift *bits* within a bit array and are a related but distinct concept used for tracking items along a conveyor.

### FIFO and LIFO Buffers

#### FIFO (First In, First Out)

A FIFO queue stores items in arrival order and removes the oldest first. It is used for part tracking, message queues, and job scheduling. Vendors provide dedicated instructions (for example, `FFL`/`FFU` in Logix, `SFWR`/`SFRD` in Mitsubishi).

```mermaid
flowchart LR
    IN[Load / Enqueue] --> T[Tail pointer writes new item]
    T --> Q[(Array buffer)]
    Q --> H[Head pointer reads oldest item]
    H --> OUT[Unload / Dequeue]
```

#### Circular (Ring) FIFO Implementation

A circular buffer avoids shifting by using head and tail indices that wrap around.



```
VAR
    buf   : ARRAY[0..15] OF DINT;
    head  : INT := 0;       (* next read position *)
    tail  : INT := 0;       (* next write position *)
    count : INT := 0;
END_VAR

(* Enqueue *)
IF count < 16 THEN
    buf[tail] := new_item;
    tail := (tail + 1) MOD 16;
    count := count + 1;
ELSE
    overflow := TRUE;
END_IF;

(* Dequeue *)
IF count > 0 THEN
    item := buf[head];
    head := (head + 1) MOD 16;
    count := count - 1;
ELSE
    underflow := TRUE;
END_IF;
```

**Example (Trace)**



```
Initial:      head=0, tail=0, count=0
Enqueue 100:  buf[0]=100, tail=1, count=1
Enqueue 200:  buf[1]=200, tail=2, count=2
Dequeue:      item=100, head=1, count=1
Enqueue 300:  buf[2]=300, tail=3, count=2
Dequeue:      item=200, head=2, count=1
```

The wrap-around uses modular arithmetic:

$$\text{next} = (\text{current} + 1) \bmod N$$

#### LIFO (Last In, First Out)

A LIFO stack removes the most recently added item first. It uses a single stack pointer.



```
(* Push *)
IF sp < 10 THEN
    stack[sp] := value;
    sp := sp + 1;
END_IF;

(* Pop *)
IF sp > 0 THEN
    sp := sp - 1;
    value := stack[sp];
END_IF;
```

**Key Points**

- Always check for full (overflow) and empty (underflow) conditions.
- Instructions such as `FFL`/`LFL` are typically edge triggered: they must be driven by a one-shot or the element will load on every scan while the input is true.

### Tables and Records

#### Parallel Arrays

Related fields are stored in separate arrays that share the same index:



```
VAR
    part_id    : ARRAY[0..99] OF DINT;
    part_temp  : ARRAY[0..99] OF REAL;
    part_ok    : ARRAY[0..99] OF BOOL;
END_VAR
```

Record $i$ is `part_id[i]`, `part_temp[i]`, `part_ok[i]`. This is simple but easy to desynchronize when sorting or deleting.

#### Array of Structures

A user-defined type (UDT or STRUCT) keeps each record's fields together, which is generally the more maintainable approach.



```
TYPE Recipe :
STRUCT
    name       : STRING[20];
    setpoint   : REAL;
    mix_time   : TIME;
    enabled    : BOOL;
END_STRUCT
END_TYPE

VAR
    recipes : ARRAY[1..20] OF Recipe;
    active  : Recipe;
END_VAR

active := recipes[recipe_no];       (* load a whole record *)
```

#### Lookup Tables

A lookup table maps an input to an output, used for linearization, gain scheduling, and code conversion (for example, mapping a state code to a message index).

**Exact match lookup:** search for the key and return the associated value.

**Interpolated lookup:** for a monotonic table of $(x_i, y_i)$ pairs, given $x_i \le x < x_{i+1}$:

$$y = y_i + \frac{(x - x_i)}{(x_{i+1} - x_i)} \cdot (y_{i+1} - y_i)$$

**Example**

Thermistor-style linearization with five breakpoints:



```
VAR
    x_tbl : ARRAY[0..4] OF REAL := [0.0, 2.0, 4.0, 6.0, 8.0];      (* volts *)
    y_tbl : ARRAY[0..4] OF REAL := [0.0, 25.0, 60.0, 110.0, 180.0]; (* degrees *)
END_VAR

y := y_tbl[4];                        (* default to top of table *)
IF x <= x_tbl[0] THEN
    y := y_tbl[0];
ELSE
    FOR i := 0 TO 3 DO
        IF (x > x_tbl[i]) AND (x <= x_tbl[i + 1]) THEN
            y := y_tbl[i] + (x - x_tbl[i]) / (x_tbl[i + 1] - x_tbl[i])
                            * (y_tbl[i + 1] - y_tbl[i]);
            EXIT;
        END_IF;
    END_FOR;
END_IF;
```

**Output**



```
x = 5.0 V -> between (4.0, 60.0) and (6.0, 110.0)
y = 60.0 + (5.0 - 4.0)/(6.0 - 4.0) * (110.0 - 60.0) = 85.0 degrees
```

**Key Points**

- Clamp inputs outside the table range to the end values or flag an out-of-range fault.
- Ensure breakpoints are strictly increasing to avoid division by zero.

#### Two-Dimensional Tables

A 2-D lookup (for example, an oven profile by product and zone) uses two indices:



```
setpoint := profile[product_no, zone_no];
```

Bilinear interpolation over both axes can be applied when the inputs are continuous.

### Statistics and Math over Arrays

Loop-based accumulations compute common statistics. Some platforms offer instructions such as `AVE`, `SRT`, `STD` (Logix), `AVERAGE`, or library functions.

| Quantity | Formula |
| --- | --- |
| Sum | $S = \sum_{i=0}^{n-1} x_i$ |
| Mean | $\bar{x} = \dfrac{1}{n}\sum_{i=0}^{n-1} x_i$ |
| Minimum / Maximum | $\min(x_i),\ \max(x_i)$ |
| Sample standard deviation | $s = \sqrt{\dfrac{1}{n-1}\sum_{i=0}^{n-1}(x_i - \bar{x})^2}$ |
| Range | $\max(x_i) - \min(x_i)$ |

**Example**



```
sum_val := 0.0;
min_val := data[0];
max_val := data[0];
FOR i := 0 TO n - 1 DO
    sum_val := sum_val + data[i];
    IF data[i] < min_val THEN min_val := data[i]; END_IF;
    IF data[i] > max_val THEN max_val := data[i]; END_IF;
END_FOR;
avg := sum_val / INT_TO_REAL(n);

sq_sum := 0.0;
FOR i := 0 TO n - 1 DO
    sq_sum := sq_sum + (data[i] - avg) * (data[i] - avg);
END_FOR;
std_dev := SQRT(sq_sum / INT_TO_REAL(n - 1));
```

**Output**



```
data = [10.0, 12.0, 11.0, 13.0, 9.0], n = 5
avg = 11.0, min = 9.0, max = 13.0, std_dev = 1.5811
```

**Key Points**

- Guard against $n = 0$ (division by zero) and $n = 1$ (sample standard deviation undefined).
- Accumulating many REAL values can lose precision; use LREAL for the accumulator when available.
- A moving average uses a circular buffer and a running sum: subtract the outgoing sample, add the incoming sample, and divide by the window size.

### Strings as Character Arrays

On many platforms, a STRING is stored as a character array with a length field. Some platforms allow character-level access (`str[3]`) or convert between `ARRAY OF BYTE` and `STRING`. Indexing conventions (0-based or 1-based) and length-field layout differ, so verify string internals before writing to a string as a byte array.

### Data Logging with Circular Tables

A common pattern combines a UDT array with a write index to keep the last N events:



```
TYPE LogEntry :
STRUCT
    timestamp : DATE_AND_TIME;
    tag_id    : INT;
    value     : REAL;
END_STRUCT
END_TYPE

VAR
    log      : ARRAY[0..199] OF LogEntry;
    log_idx  : INT := 0;
    log_full : BOOL := FALSE;
END_VAR

(* On trigger edge *)
log[log_idx].timestamp := now;
log[log_idx].tag_id    := tag;
log[log_idx].value     := val;
log_idx := log_idx + 1;
IF log_idx > 199 THEN
    log_idx  := 0;
    log_full := TRUE;
END_IF;
```

**Key Points**

- Non-volatile retention of large arrays depends on the controller's retentive memory size and configuration. Data may be lost on power failure or program download unless declared retentive.
- For long-term history, export to an external database or storage device instead of relying on controller memory.

### Scan-Time and Performance Considerations

- **Loop cost.** A `FOR` loop over $n$ elements adds roughly $n$ times the per-iteration cost to the scan. [Unverified] Actual execution time depends on the CPU, instruction mix, and firmware; measure on the target controller.
- **Block instructions vs. loops.** Native copy and fill instructions are typically faster than equivalent user loops, though behavior varies by platform.
- **Time-slicing.** Process large arrays in chunks (for example, 50 elements per scan) using a persistent index and a "done" flag.
- **Watchdog.** Excessive scan time triggers a watchdog fault on most controllers. Keep worst-case loops bounded.
- **Determinism.** Avoid `WHILE` loops whose termination depends on data; prefer bounded `FOR` loops with `EXIT`.

**Example (Time-Sliced Processing)**



```
CASE state OF
    0: (* idle *)
        IF start THEN
            i := 0;
            state := 1;
        END_IF;
    1: (* process 50 elements per scan *)
        FOR k := 1 TO 50 DO
            IF i <= 999 THEN
                result[i] := data[i] * gain;
                i := i + 1;
            END_IF;
        END_FOR;
        IF i > 999 THEN
            state := 2;
        END_IF;
    2: (* done *)
        done := TRUE;
END_CASE;
```

### Vendor Instruction Examples

Instruction names differ across platforms. The table below gives representative examples; confirm against the current reference for the exact model and firmware.

| Function | IEC 61131-3 / CODESYS style | Rockwell (Logix) | Siemens (TIA Portal) | Mitsubishi (MELSEC) |
| --- | --- | --- | --- | --- |
| Copy block | Array assignment, `MEMCPY` | `COP`, `CPS` | `MOVE_BLK`, `MOVE_BLK_VARIANT` | `BMOV` |
| Fill | Loop, `MEMSET` | `FLL` | `FILL_BLK` | `FMOV` |
| FIFO load/unload | Library or user code | `FFL`, `FFU` | User code / library | `SFWR`, `SFRD` |
| LIFO load/unload | Library or user code | `LFL`, `LFU` | User code / library | Devices with pointer logic |
| Average / statistics | Loop or library | `AVE`, `STD` | Library or loop | Library or loop |
| Sort | Library or loop | `SRT` | Library or loop | `SORT`-style instructions on select models |
| Search | Loop | `FSC` (File Search/Compare) | Loop, `LOOKUP` functions in library | `SER`, `DSER` |
| Bit shift | `SHL`, `SHR`, `ROL`, `ROR` | `BSL`, `BSR` | `SHL`, `SHR`, `ROL`, `ROR` | `SFTL`, `SFTR` |
| Array size | `UPPER_BOUND`, `LOWER_BOUND` | `SIZE` | `UPPER_BOUND`, `LOWER_BOUND` | Not applicable (fixed devices) |

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Controller major fault on a lookup | Index out of bounds | Range-check indices before access |
| Data corruption in neighboring tags | Overrunning destination during a copy | Verify lengths; use the array's size for limits |
| FIFO loads multiple entries per event | Load instruction not edge triggered | Use a one-shot (rising-edge) trigger |
| Wrong element read after insert or delete | Loop direction or count not updated | Iterate correctly and update the length counter |
| Sort produces wrong order | Compare direction or unsorted binary search | Confirm ascending vs. descending; sort before binary search |
| Watchdog fault during processing | Loop too long for one scan | Time-slice or reduce work per scan |
| Interpolation returns spikes | Breakpoints not increasing or input out of range | Validate table monotonicity and clamp inputs |
| Values lost after power cycle | Array not retentive | Declare as retentive or store externally |
| Off-by-one errors | Confusing 0-based and 1-based indexing | Use declared bounds consistently; document index base |

### Best Practices

- Define array sizes with named constants and use them in every loop so the size is changed in one place.
- Use `UPPER_BOUND`/`LOWER_BOUND` (or the vendor equivalent) instead of hard-coded limits where available.
- Prefer arrays of structures over parallel arrays for records that must stay synchronized.
- Validate every computed index before use.
- Keep loop iteration counts bounded and tied to array sizes.
- Use edge-triggered execution for instructions that load or unload a single element per event.
- Separate configuration tables (recipes, limits) from runtime data tables.
- Document units, index base, valid range, and retention for each table.
- Test with boundary conditions: empty, one element, full, and index just beyond the limits.

**Conclusion**

Array and table manipulation instructions provide structured, indexed access to grouped data, enabling recipes, buffers, lookups, logging, and statistical processing in PLC programs. Correct designs depend on understanding indexing and bounds behavior, choosing appropriate structures (parallel arrays, structures, circular buffers), controlling scan-time impact, and confirming vendor-specific instruction semantics. Explicit bounds checking, edge-triggered buffer operations, and bounded loops keep table-driven logic reliable and maintainable.

**Related Topics**

- User-defined types (UDTs) and structured data
- Indirect and pointer addressing
- File and block instructions (copy, fill, search)
- Recipe management and batch systems
- Data logging, historians, and external database connectivity
- Sorting and searching algorithm complexity
- Lookup-table linearization and interpolation
- Retentive memory and non-volatile data storage
- Scan-time analysis and watchdog configuration
- Bit-shift registers and conveyor tracking