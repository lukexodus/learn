## Code Optimization and Memory Efficiency


### Overview

Code optimization and memory efficiency in PLC programming means reducing **scan time**, **memory consumption**, and **communication load** while preserving correct, deterministic, and maintainable behavior. A PLC executes a cyclic program under a watchdog, so an inefficient program does not just run slowly. It can slow the response to inputs, increase jitter, overrun cyclic tasks, trip the watchdog, or exhaust memory on the controller.

Optimization in PLC work covers five areas:

1. **Execution time:** the time for one pass of the program (scan cycle) and the worst-case execution time (WCET) of each task.
2. **Memory footprint:** code memory (program), data memory (variables, instances, arrays), and retentive memory.
3. **Data layout:** how variables are typed, ordered, and aligned so that access is fast and space is not wasted.
4. **Communication efficiency:** how much data is exchanged, how often, and in what packet structure.
5. **Maintainability and determinism:** keeping optimized code readable, testable, and predictable.

**Key Points**

- Correctness and readability come first. Optimize only after measuring, and only where the measurement shows a real problem.
- PLC performance is dominated by the worst case, not the average. A task that usually runs in 2 ms but occasionally takes 15 ms can still violate a 10 ms deadline.
- Instruction timing, memory layout, optimization settings, and available diagnostics differ by vendor, CPU model, firmware, and compiler version. Behavior described here may vary on your platform, so verify against its documentation and measure on the target hardware.
- Some optimizations trade memory for speed or speed for memory. State the trade-off and the constraint that motivates it.

---

### Core Concepts and Terminology

| Term | Concise Definition |
| --- | --- |
| Scan cycle | The repeating sequence of reading inputs, executing the program, writing outputs, and servicing communications |
| Scan time | The elapsed time for one complete scan cycle |
| Cyclic task | A task executed at a fixed interval (for example every 10 ms) |
| Event/interrupt task | A task started by a hardware or software event, usually with higher priority than cyclic tasks |
| Jitter | Variation in the actual start time or period of a task compared with its nominal value |
| WCET | Worst-case execution time of a piece of code across all input conditions |
| Watchdog | A supervision timer that faults the controller if a task exceeds its allowed time |
| Task utilization | Fraction of the processor time a task needs: $U_i = C_i / T_i$ |
| Code memory | Memory holding compiled program logic |
| Data memory | Memory holding variable values and function block instance data |
| Retentive memory | Memory preserved across power loss, usually limited in size and sometimes slower or wear-limited |
| Alignment | Placement of data at addresses that are multiples of the data's natural size, so the CPU can access it efficiently |
| Padding | Unused bytes inserted by the compiler to satisfy alignment rules |
| Instance | One allocated copy of a function block's state data |
| Edge-triggered / event-driven execution | Running logic only when a condition changes, rather than on every scan |
| Indirect addressing | Accessing a variable through an index or pointer instead of a fixed name |

---

### Performance Model

#### Scan Time Composition

The scan time is the sum of the phases:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm} + T_{sys}$$

where $T_{in}$ is input update time, $T_{prog}$ is user program execution time, $T_{out}$ is output update time, $T_{comm}$ is communication servicing time, and $T_{sys}$ is system overhead (diagnostics, housekeeping). Many controllers run communications in a time slice or a separate task, so the exact split depends on the platform.

The program execution time is approximately the sum over executed instructions or blocks:

$$T_{prog} \approx \sum_{k=1}^{N} n_k \cdot t_k$$

where $n_k$ is the number of times instruction type $k$ executes and $t_k$ is its execution time on the target CPU. Because $t_k$ differs widely (a Boolean contact versus a floating-point division versus a string operation), the instruction mix matters more than the instruction count.

#### Task Utilization and Schedulability

For cyclic tasks with worst-case execution times $C_i$ and periods $T_i$, the total processor utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic fixed-priority scheduling of $n$ independent periodic tasks, a sufficient (not necessary) schedulability bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n$ grows this bound approaches $\ln 2 \approx 0.693$. Real PLC runtimes often add system tasks, communication load, and non-preemptive sections, so keep a safety margin and measure rather than relying on the formula alone.

**Example**

Three cyclic tasks:

| Task | Period $T_i$ | WCET $C_i$ | $U_i$ |
| --- | --- | --- | --- |
| Fast I/O | 2 ms | 0.4 ms | 0.200 |
| Motion | 10 ms | 2.0 ms | 0.200 |
| Process | 100 ms | 15 ms | 0.150 |

$$U = 0.200 + 0.200 + 0.150 = 0.550$$

The bound for $n = 3$ is $3(2^{1/3} - 1) \approx 0.780$, so $U = 0.55$ satisfies it. The headroom of about 23 percentage points is available for communications, system overhead, and future growth.

#### Where Time Goes

```mermaid
flowchart TD
    A["Scan cycle starts"] --> B["Update inputs"]
    B --> C["Execute tasks by priority"]
    C --> D["High-priority fast task"]
    C --> E["Medium-priority motion task"]
    C --> F["Background process task"]
    D --> G["Update outputs"]
    E --> G
    F --> G
    G --> H["Service communications and diagnostics"]
    H --> I{"Total time within limit?"}
    I -- Yes --> A
    I -- No --> J["Watchdog fault or task overrun"]
```

---

### Measure First: Profiling and Diagnostics

Optimization without measurement tends to improve the wrong code. Collect these data points on the target CPU under realistic load:

| Metric | How to Obtain | Why It Matters |
| --- | --- | --- |
| Current, minimum, and maximum scan time | Controller diagnostics, system tags, or IDE statistics | Shows headroom and worst-case behavior |
| Per-task execution time and overruns | Task monitor in the IDE or runtime | Finds the task that causes overruns |
| Memory usage (code, data, retentive) | Memory map or resource report in the IDE | Shows remaining capacity |
| Execution time of a code section | Timestamp before and after, or a trace tool | Pinpoints expensive blocks |
| Communication load | Network statistics, packet counters | Identifies chatty connections |
| Behavior in the worst state | Test with maximum recipe size, all alarms active, all axes enabled | Reveals worst-case paths |

#### Timing a Code Section

A portable approach reads a high-resolution timer before and after the section. The timer function name and resolution are platform-specific; the helper below stands for whatever the platform provides.

```iecst
VAR
    tStart_us, tEnd_us : ULINT;
    tLast_us           : ULINT;
    tMax_us            : ULINT;
    tSum_us            : ULINT;
    nSamples           : UDINT;
END_VAR

tStart_us := GetTimeUs();            // platform-specific microsecond counter

// ---- code under measurement ----
FilterBank(Inputs := rawValues, Outputs => filtered);
// --------------------------------

tEnd_us  := GetTimeUs();
tLast_us := tEnd_us - tStart_us;     // unsigned subtraction handles counter wraparound

IF tLast_us > tMax_us THEN
    tMax_us := tLast_us;             // track the worst case
END_IF;
tSum_us  := tSum_us + tLast_us;
nSamples := nSamples + 1;
// average = tSum_us / nSamples (guard against nSamples = 0)
```

**Key Points**

- Record the maximum, not just the average. Reset the maximum after a known, intentional change.
- Measuring adds its own overhead. For very short sections, measure the loop of many repetitions in a test task instead.
- Measure with realistic data. Branches that depend on data (for example, a search that exits early) produce different times for different inputs.
- Compiler and runtime may reorder or optimize code across the timing calls [Inference: depends on the compiler]. Confirm that the measured section actually contains the intended work.

---

### Execution-Time Optimization

#### Choose the Right Data Type

Native word-sized integers are usually the fastest on the CPU. Smaller or larger types may need conversion or multi-word operations. The best type depends on CPU architecture, so measure on the target.

| Data Type | Typical Guidance |
| --- | --- |
| `BOOL` | Cheapest for logic. Packed bits save memory but bit access can cost extra instructions on some CPUs |
| `INT` / `DINT` | Prefer the CPU's native width for counters and indexes. On many 32-bit CPUs `DINT` is native, and on 16-bit CPUs `INT` is native |
| `REAL` | Faster than `LREAL` on controllers with single-precision hardware; both can be slow on controllers without a floating-point unit |
| `LREAL` | Use only when precision requires it. Double precision may be emulated in software on small CPUs |
| `STRING` / `WSTRING` | Slow and memory-heavy. Avoid in cyclic logic |
| `TIME` / `DATE_AND_TIME` | Comparisons and conversions can be costly. Convert once, not every scan |

#### Avoid Unneeded Floating-Point Work

Floating-point division and transcendental functions (`SIN`, `EXP`, `LN`, `SQRT`) are far more expensive than integer addition or comparison. Techniques:

- Multiply by a precomputed reciprocal instead of dividing repeatedly.
- Precompute constants once at start-up, not every scan.
- Use scaled integers (fixed-point) where precision permits.
- Replace repeated expensive functions with lookup tables.

```iecst
// Slow: division every scan
FOR i := 0 TO 99 DO
    out[i] := raw[i] / Range * 100.0;
END_FOR;

// Faster: one division, then multiplications
Factor := 100.0 / Range;          // computed once per scan (or only when Range changes)
FOR i := 0 TO 99 DO
    out[i] := raw[i] * Factor;
END_FOR;
```

Floating-point results can differ in the last bits when you replace a division by a multiplication with a reciprocal. Check whether this is acceptable for the application.

#### Fixed-Point Arithmetic

Fixed-point stores a scaled integer. With a scale factor of 1000, the value 12.345 is stored as 12345:

$$x_{fixed} = \operatorname{round}(x \cdot S), \qquad x \approx \frac{x_{fixed}}{S}$$

The worst-case quantization error is half a step:

$$|e| \le \frac{1}{2S}$$

```iecst
VAR_INPUT  rawCounts : INT; END_VAR          // 0..27648 from an analog input
VAR_OUTPUT tempX10   : DINT; END_VAR         // temperature in 0.1 degC units

// 0..27648 counts -> 0..1500 (i.e. 0.0..150.0 degC in 0.1 steps)
// Multiply before dividing to preserve resolution; use DINT to avoid overflow.
tempX10 := (INT_TO_DINT(rawCounts) * 1500) / 27648;
```

Overflow check for the intermediate product: $27648 \times 1500 = 41{,}472{,}000$, which fits in a signed 32-bit integer (maximum $2{,}147{,}483{,}647$). The same expression in 16-bit `INT` would overflow.

**Key Points**

- Always size the intermediate result for the largest possible product before dividing.
- Integer division truncates toward zero in IEC 61131-3. Round explicitly when needed by adding half the divisor to a non-negative numerator.
- Document the scale factor and units in the variable name or comment (for example `tempX10`).

#### Use Lookup Tables for Expensive Functions

```iecst
VAR CONSTANT
    TABLE_SIZE : UINT := 256;
END_VAR
VAR
    SinTable : ARRAY[0..255] OF REAL;     // filled once at start-up
    idx      : UINT;
    phase    : USINT;                     // wraps naturally at 256
END_VAR

// Initialization (run once)
FOR idx := 0 TO 255 DO
    SinTable[idx] := SIN(2.0 * 3.14159265 * UINT_TO_REAL(idx) / 256.0);
END_FOR;

// Runtime: one array read instead of a SIN call
y := SinTable[phase];
phase := phase + 1;                       // USINT wraparound is implementation-defined in some runtimes
```

The table trades memory (here $256 \times 4 = 1024$ bytes) for speed. Accuracy is limited by table resolution, and interpolation between entries improves it at a small time cost. Rely on explicit wraparound with `MOD` if the runtime does not guarantee unsigned wrap behavior.

#### Reduce Redundant Computation

Compute once, use many times. Cache results used in several places.

```iecst
// Repeated evaluation
IF (Pressure - Offset) * Gain > HighLimit THEN ... END_IF;
IF (Pressure - Offset) * Gain < LowLimit  THEN ... END_IF;
Display := (Pressure - Offset) * Gain;

// Cached
Scaled := (Pressure - Offset) * Gain;
IF Scaled > HighLimit THEN ... END_IF;
IF Scaled < LowLimit  THEN ... END_IF;
Display := Scaled;
```

#### Short-Circuit and Ordering of Conditions

Whether `AND` / `OR` operands are short-circuited is implementation-dependent in IEC 61131-3. Some runtimes evaluate all operands, and others stop early. Do not rely on short-circuiting for correctness, such as guarding an array index or division:

```iecst
// Unsafe: if the runtime does not short-circuit, Arr[idx] is read with an invalid index
IF (idx <= 99) AND (Arr[idx] > Limit) THEN ... END_IF;

// Safe: nested IF guarantees the order
IF idx <= 99 THEN
    IF Arr[idx] > Limit THEN ... END_IF;
END_IF;
```

Nested `IF` also lets you place the cheap and most-often-false test first so that the expensive test is skipped.

#### Prefer `CASE` for Multi-Way Selection

A `CASE` on an integer or enumeration can be compiled to a jump table or a compact comparison sequence, while a long `IF ... ELSIF` chain evaluates conditions one after another. The gain depends on the compiler, so measure.

```iecst
CASE State OF
    0: HandleIdle();
    1: HandleStart();
    2: HandleRun();
    3: HandleStop();
    4: HandleFault();
ELSE
    HandleUndefined();
END_CASE;
```

#### Event-Driven and Staggered Execution

Not all logic needs to run every scan. Slow processes (temperatures, level, recipe checks) can run at lower rates or on change.

**Run only on change**

```iecst
IF SetpointIn <> SetpointLast THEN
    SetpointLast := SetpointIn;
    RecalculateProfile();          // expensive, only when the input changes
END_IF;
```

**Stagger heavy work across scans (time slicing)**

```iecst
VAR
    slice : USINT;
END_VAR

CASE slice OF
    0: ProcessGroupA();
    1: ProcessGroupB();
    2: ProcessGroupC();
    3: ProcessGroupD();
END_CASE;
slice := (slice + 1) MOD 4;
```

Each group now executes every fourth scan, so its effective period is $4 T_{scan}$ and the worst-case load per scan drops. This is acceptable only when the process can tolerate the longer update interval.

**Move work to a slower task**

Assign non-critical logic (statistics, logging, recipe handling, diagnostics) to a lower-priority, slower cyclic task and keep the fast task lean. Data shared between tasks needs protection against inconsistent reads (see the multi-task section).

#### Use Native Operations Over Hand-Written Loops

Vendor-provided block-move, copy, fill, and sort instructions (for example `MEMCPY`, `FILL`, `COP`, or equivalent) are usually implemented in optimized system code and run faster than an equivalent `FOR` loop in user code. Names and behavior are vendor-specific.

```iecst
// Slower: element-by-element copy in user code
FOR i := 0 TO 499 DO
    Dest[i] := Src[i];
END_FOR;

// Faster on most platforms: one block copy, or whole-array assignment where supported
Dest := Src;        // same type and size
```

Check overlap rules for block copies. Copying overlapping regions can corrupt data in some implementations.

#### Loop Optimization

| Technique | Description | Caution |
| --- | --- | --- |
| Bound loop iterations | Use fixed, small upper limits | Unbounded loops cause watchdog faults |
| Exit early | Leave the loop when the result is known | Keeps average time low, may leave the worst case unchanged |
| Move invariant work out | Compute loop-independent values before the loop | Improves readability too |
| Process in chunks across scans | Handle a fixed number of elements per scan | Needs state to remember the position |
| Avoid nested loops over large arrays | Quadratic cost $O(n^2)$ | Replace with indexed access or incremental updates |
| Avoid loops with modifying bounds | Loop bounds that change inside the loop | Behavior is implementation-specific |

**Chunked Processing Example**

```iecst
VAR_INPUT
    Count : UINT;                 // number of valid elements
END_VAR
VAR
    pos       : UINT := 0;        // persistent position
    i         : UINT;
    Chunk     : UINT := 50;       // elements per scan
    endPos    : UINT;
END_VAR

endPos := MIN(pos + Chunk, Count);
FOR i := pos TO endPos - 1 DO     // guard: this loop is skipped when pos = endPos
    CheckElement(Data[i]);
END_FOR;

IF endPos >= Count THEN
    pos := 0;                     // finished a full pass
ELSE
    pos := endPos;
END_IF;
```

If the `FOR` index type is unsigned and `endPos` is 0, the expression `endPos - 1` can wrap around. Add an explicit check such as `IF endPos > pos THEN` before the loop, or use a signed index type.

#### Algorithmic Complexity

Choosing the right algorithm often matters more than micro-optimizations. For $n$ elements:

| Task | Naive | Better |
| --- | --- | --- |
| Find a value in an unsorted array | $O(n)$ linear search | Maintain an index or hash for frequent lookups |
| Find a value in a sorted array | $O(n)$ | $O(\log n)$ binary search |
| Sort the whole array | $O(n^2)$ bubble sort | $O(n \log n)$ algorithms (platform support varies), or sort incrementally across scans |
| Moving average over window $w$ | $O(w)$ per sample, re-summing | $O(1)$ per sample with a running sum |

**Running Moving Average**

For a window of $w$ samples, the average is:

$$\bar{x}_k = \frac{1}{w}\sum_{j=0}^{w-1} x_{k-j}$$

Updating incrementally:

$$S_k = S_{k-1} + x_k - x_{k-w}, \qquad \bar{x}_k = \frac{S_k}{w}$$

```iecst
FUNCTION_BLOCK FB_MovAvg
VAR_INPUT
    X : DINT;                     // new sample (scaled integer)
END_VAR
VAR_OUTPUT
    Avg : DINT;
END_VAR
VAR
    Buf  : ARRAY[0..15] OF DINT;  // window of 16 samples
    Idx  : USINT := 0;
    Sum  : LINT  := 0;            // wide accumulator avoids overflow
    Fill : USINT := 0;            // number of valid samples during warm-up
END_VAR

Sum := Sum - DINT_TO_LINT(Buf[Idx]) + DINT_TO_LINT(X);
Buf[Idx] := X;
Idx := (Idx + 1) MOD 16;
IF Fill < 16 THEN Fill := Fill + 1; END_IF;
Avg := LINT_TO_DINT(Sum / USINT_TO_LINT(Fill));
```

The cost per sample is constant, regardless of the window size. Because the running sum uses integers, it does not accumulate floating-point rounding drift. The buffer initial values are zero, so the average during the warm-up phase uses `Fill` as the divisor.

**Output**

```text
Samples: 100, 100, 100, ... (16 times)   -> Avg = 100
Next sample 200                          -> Avg = (15*100 + 200) / 16 = 106
```

---

### Memory Optimization

#### Memory Areas

| Memory Area | Contents | Optimization Focus |
| --- | --- | --- |
| Code memory | Compiled instructions | Reuse logic through functions and function blocks, avoid copy-paste |
| Data memory | Variables, instances | Right-size types and arrays, avoid unused variables |
| Retentive memory | Variables kept over power loss | Keep it small, store only what must survive |
| Load memory / storage | Project, recipes, archives | Compress or archive, avoid storing rarely used data on the controller |
| Stack | Temporary variables during calls | Avoid deep call nesting and large local variables |

Many controllers separate these areas, and each has its own size limit. Running out of any one of them is a problem even when the others have space.

#### Choose Data Types by Range

Select the smallest type that represents the full range with margin. Use the table below to compare memory for 10,000 values.

| Type | Size per Value | Range | Memory for 10,000 Values |
| --- | --- | --- | --- |
| `BOOL` (unpacked) | 1 byte (typical) | 0 / 1 | about 10 KB |
| `SINT` / `USINT` | 1 byte | $-128..127$ / $0..255$ | about 10 KB |
| `INT` / `UINT` | 2 bytes | $-32768..32767$ / $0..65535$ | about 20 KB |
| `DINT` / `UDINT` | 4 bytes | about $\pm 2.1 \times 10^9$ / $0..4.29 \times 10^9$ | about 40 KB |
| `REAL` | 4 bytes | about 7 significant digits | about 40 KB |
| `LREAL` | 8 bytes | about 15 significant digits | about 80 KB |

Sizes are typical. The runtime may store a `BOOL` array as one bit or one byte per element, and some platforms store a standalone `BOOL` as a full byte or word. Check your platform's data layout.

**Example**

A temperature history of 10,000 samples stored as `LREAL` needs about 80 KB. If the sensor range is $-50$ to $+250\,^{\circ}\mathrm{C}$ with 0.1 degree resolution, the values fit in a 16-bit scaled integer ($-500..2500$), reducing memory to about 20 KB, a 75% saving.

#### Alignment and Structure Packing

Compilers insert padding bytes so each member starts at an address suitable for its type. The same members in a different order can produce a different structure size.

```iecst
// Poor ordering: padding likely between members (typical 4-byte alignment for DINT/REAL)
TYPE ST_Poor :
STRUCT
    a : BOOL;      // 1 byte + 3 padding
    b : DINT;      // 4 bytes
    c : BOOL;      // 1 byte + 3 padding
    d : REAL;      // 4 bytes
END_STRUCT
END_TYPE           // about 16 bytes with 4-byte alignment

// Better ordering: large types first, small types grouped
TYPE ST_Good :
STRUCT
    b : DINT;      // 4 bytes
    d : REAL;      // 4 bytes
    a : BOOL;      // 1 byte
    c : BOOL;      // 1 byte + 2 padding
END_STRUCT
END_TYPE           // about 12 bytes with 4-byte alignment
```

Padding rules are compiler-specific. Some runtimes pack structures tightly, and others align to 2, 4, or 8 bytes. Use the memory report or a size function (such as `SIZEOF`) to check, and do not assume the numbers above.

For an array of structures, the saving multiplies:

$$M_{array} = N \cdot \operatorname{sizeof}(\text{struct})$$

With $N = 2000$, reducing the struct from 16 to 12 bytes saves $2000 \times 4 = 8000$ bytes.

**Key Points**

- Reordering members changes the layout, which matters when the structure is exchanged with an external system (a protocol, a file, a database). Keep an explicit, documented layout for any structure that crosses a system boundary.
- Packing structures tightly can make access slower on CPUs that prefer aligned access. Treat it as a speed-versus-memory trade-off.

#### Bit-Packing Booleans

Packing 16 flags into one `WORD` uses less memory and moves faster across a network, but access costs extra instructions to mask and shift.

```iecst
VAR
    StatusWord : WORD;
END_VAR

// Set bit 3
StatusWord := StatusWord OR 16#0008;

// Clear bit 3
StatusWord := StatusWord AND 16#FFF7;

// Test bit 3
IF (StatusWord AND 16#0008) <> 0 THEN ... END_IF;
```

Many IDEs support partial access (such as `StatusWord.3`) that is clearer than masks. Use packed words for data sent over communication links or stored in bulk, and use individual `BOOL` variables inside fast logic where readability matters more.

#### Arrays and Dynamic Sizing

PLC memory is normally allocated statically at compile time. Sizing arrays far above what the application needs wastes memory permanently.

| Practice | Benefit |
| --- | --- |
| Size arrays to the real maximum plus a small margin | Saves data memory |
| Use constants for array bounds | One place to change the size |
| Use circular (ring) buffers for histories | Fixed memory, no shifting of elements |
| Avoid copying large arrays every scan | Saves time and cache/bus traffic |
| Pass large structures by reference (`VAR_IN_OUT`) | Avoids copying the whole structure on every call |

**Ring Buffer Instead of Shifting**

Shifting an array of $n$ elements on every new sample costs $O(n)$ per sample. A ring buffer costs $O(1)$:

```iecst
VAR CONSTANT
    N : UINT := 256;
END_VAR
VAR
    Hist  : ARRAY[0..255] OF INT;
    Head  : UINT := 0;
END_VAR

// Write: overwrite the oldest sample
Hist[Head] := NewSample;
Head := (Head + 1) MOD N;

// Read the k-th most recent sample (k = 0 is the newest)
Recent := Hist[(Head + N - 1 - k) MOD N];     // valid for 0 <= k < N
```

Using a size that is a power of two lets some compilers replace `MOD N` with a bit mask, though behavior depends on the compiler. For `k < N`, the expression `Head + N - 1 - k` never goes negative.

#### Pass by Reference for Large Data

Function parameters in `VAR_INPUT` are normally copied on each call. Large structures and arrays passed this way multiply the cost with every call.

```iecst
FUNCTION_BLOCK FB_Analyse
VAR_IN_OUT
    Data : ARRAY[0..999] OF REAL;    // passed by reference, no copy
END_VAR
VAR_INPUT
    Count : UINT;
END_VAR
VAR_OUTPUT
    Mean : REAL;
END_VAR
VAR
    i   : UINT;
    sum : REAL;
END_VAR

sum := 0.0;
IF Count > 0 THEN
    FOR i := 0 TO Count - 1 DO
        sum := sum + Data[i];
    END_FOR;
    Mean := sum / UINT_TO_REAL(Count);
ELSE
    Mean := 0.0;
END_IF;
```

Because a `VAR_IN_OUT` parameter refers to the caller's variable, the function can modify it. Document whether a block modifies its `VAR_IN_OUT` data, and check the platform's rules about passing constants or expressions to such parameters.

#### Reuse Instead of Duplicating

| Duplicated Logic | Reused Logic |
| --- | --- |
| Ten copies of nearly identical valve code | One `FB_Valve` function block with ten instances |
| Copy-pasted scaling equations | One `FC_ScaleAnalog` function |
| Repeated alarm handling per signal | One alarm block called for each alarm |

Each function block **call** shares one copy of the code, but each **instance** has its own data. Reuse reduces code memory and lowers the chance of inconsistent fixes. It also makes the program easier to test.

**Instance Memory Considerations**

A function block's data memory is the sum of its variables, including nested instances (timers, edge detectors, other blocks). A block with a large internal buffer costs that memory per instance:

$$M_{total} = N_{instances} \cdot M_{instance}$$

Do not put a 4 KB buffer inside a block that is instantiated 200 times (about 800 KB). Move shared buffers outside the block and pass a reference.

#### Remove Unused and Temporary Data

- Delete unused variables, functions, and blocks. Some compilers still allocate memory for unused variables.
- Use `VAR_TEMP` (or local temporary variables) for scratch values that need not persist between scans. On many platforms temporary variables live on the stack and are freed after the call [Inference: depends on the platform].
- Avoid global variables for values used in one block only.

#### Retentive Memory

Retentive memory is limited and sometimes slower or wear-limited (battery-backed RAM, FRAM, or flash-based storage).

| Practice | Reason |
| --- | --- |
| Retain only values that must survive a power cycle | Saves limited retentive space |
| Keep retentive data in compact structures | Faster save/restore |
| Do not write retentive flash cells cyclically | Limited write endurance on flash-based storage |
| Store frequently changing counters in normal memory and save periodically or at power-down | Reduces wear and write time |
| Validate retained data after restore (range, checksum, version) | Detects corruption or version mismatch after a firmware or program change |

---

### String and Text Handling

Strings are among the most expensive data types, in both memory and time. A default `STRING` often reserves 80 characters plus a header (typically 81 bytes or more), even when it holds a short text.

| Practice | Benefit |
| --- | --- |
| Declare strings with the needed length, such as `STRING(16)` | Saves memory |
| Avoid string operations in the fast cyclic task | Reduces scan time |
| Build text only when needed (on a change or an event) | Avoids repeated concatenation |
| Use enumerations or numeric codes for states and messages, and map them to text in the HMI | Saves memory and time |
| Use text lists and message IDs in the HMI or SCADA | Moves text storage off the controller |

```iecst
// Expensive: string built every scan
StatusText := CONCAT('Pump ', INT_TO_STRING(PumpNo));
StatusText := CONCAT(StatusText, CONCAT(' state ', INT_TO_STRING(State)));

// Efficient: send numeric codes, let the HMI build the text
HmiPumpNo := PumpNo;
HmiState  := State;
```

---

### Function Blocks, Functions, and Call Overhead

| Construct | Memory Use | Typical Use |
| --- | --- | --- |
| Function (`FUNCTION`) | No persistent data | Stateless computation, scaling, conversion |
| Function block (`FUNCTION_BLOCK`) | One data instance per use | Anything with memory: timers, state machines, drivers |
| Program (`PROGRAM`) | One instance | Top-level task logic |
| Method / action | Shares the data of its owner | Object-oriented design and structured decomposition |

Call overhead (passing parameters, saving context) is small per call, but it adds up in tight loops or when a trivial block is called thousands of times per scan. Guidance:

- Do not hide one-line operations behind a call inside heavy loops.
- Avoid deep call nesting. Each level adds stack use and call cost.
- Avoid recursion. IEC 61131-3 does not define it, and many runtimes forbid or restrict it because stack depth is hard to bound.
- Some compilers inline small functions automatically, and others do not. Measure rather than assume.

#### Conditional Execution of Blocks

Do not call a block when its output is not needed. A disabled device or an inactive sequence step need not execute its logic every scan.

```iecst
// Call the expensive block only when the machine section is enabled
IF Section3_Enabled THEN
    Section3(Cmd := Section3_Cmd, Status => Section3_Status);
END_IF;
```

Skipping a function block call freezes its internal state, including timers and edge detectors. Edge detection blocks (`R_TRIG`, `F_TRIG`) that are not called do not see transitions that happen while they are skipped. Timers (`TON`) that are not called do not run. Decide explicitly how the block should behave when it is re-enabled, and reset or re-initialize it if needed.

---

### Ladder, FBD, and Structured Text Considerations

| Language | Optimization Notes |
| --- | --- |
| Ladder Diagram (LD) | Place the most frequently false conditions early in a rung where the platform skips the rest [Inference: platform-dependent]. Avoid very long rungs and duplicate coils. Use subroutines or add-on blocks for repeated logic |
| Function Block Diagram (FBD) | Execution order follows data dependencies and block order. Very large diagrams are hard to review, and large networks can contain hidden feedback loops that add a scan of delay |
| Structured Text (ST) | Gives the most control over data flow, loops, and arrays, and is usually best for algorithms and data processing. Compiled efficiency is similar to other languages on most platforms |
| Sequential Function Chart (SFC) | Only active steps execute actions (on most platforms), so keeping inactive branches large costs little. Excessive simultaneous branches and heavy transition conditions raise scan time |
| Instruction List (IL) | Deprecated in the third edition of IEC 61131-3. Avoid it for new work |

The compiled result depends on the vendor's compiler more than on the language chosen. Pick the language for clarity and maintainability first.

#### Scan Order and Feedback Delay

Statements execute in order, so a variable read **before** it is written in the same scan holds the previous scan's value. Reordering logic can both fix and introduce one-scan delays.

```iecst
// Pump command uses the previous scan's Ready value
PumpCmd := StartReq AND Ready;
Ready   := NOT Fault AND LevelOk;

// Reordered: PumpCmd uses the Ready value computed in this scan
Ready   := NOT Fault AND LevelOk;
PumpCmd := StartReq AND Ready;
```

Optimization changes that reorder statements must be checked for this effect.

---

### Communication and I/O Efficiency

Communication load contributes to $T_{comm}$ and to network utilization. Efficient data exchange also reduces memory and processing at both ends.

| Technique | Description | Benefit |
| --- | --- | --- |
| Group data into contiguous blocks | One read or write of a structure instead of many single-tag requests | Fewer requests, lower protocol overhead |
| Use subscriptions or change-of-state reporting | Send only changed values (OPC UA subscriptions, MQTT publish on change) | Lower bandwidth than constant polling |
| Choose update rates by need | Slow signals polled slowly | Reduces load |
| Apply deadband and report-by-exception | Transmit when $|x_k - x_{last}| \ge \delta$ | Fewer messages |
| Pack Booleans into words | 16 flags in one `WORD` | Smaller frames |
| Keep exchanged structures flat and aligned | Avoid nested layouts that differ between platforms | Simple parsing |
| Offload communication to a dedicated task or processor | Keeps the control task steady | Lower jitter |
| Use appropriate I/O update modes | Use fast, synchronized update only for signals that need it | Lower I/O overhead |

The number of requests per cycle matters as much as the amount of data. A protocol with a per-request overhead $t_0$ and per-byte time $t_b$ needs roughly

$$T_{req} \approx n_{req}\, t_0 + n_{bytes}\, t_b$$

to transfer $n_{bytes}$ in $n_{req}$ requests. Grouping tags into fewer requests reduces the $n_{req}\,t_0$ term, which often dominates for small values.

**Example**

Reading 100 values of 2 bytes each, with $t_0 = 1\,\text{ms}$ and $t_b = 0.01\,\text{ms}$:

- 100 separate requests: $100 \cdot 1 + 200 \cdot 0.01 = 102\,\text{ms}$
- 1 grouped request: $1 \cdot 1 + 200 \cdot 0.01 = 3\,\text{ms}$

Real protocols also limit the maximum size of one request (for example, a Modbus read is limited to a bounded number of registers per request), so the number of requests cannot always drop to one.

---

### Multi-Task Considerations

Splitting work into tasks lets you give fast logic priority, but it creates risks.

| Concern | Description | Mitigation |
| --- | --- | --- |
| Inconsistent shared data | A low-priority task reads a structure while a high-priority task updates it | Copy the structure atomically at a defined point, use a sequence counter, or use a handshake |
| Priority inversion and blocking | A high-priority task waits for something a low-priority task holds | Avoid locks in cyclic tasks, use lock-free hand-offs |
| Task overrun | A task does not finish before its next period | Reduce its load, lengthen its period, or move work to a slower task |
| Starvation of low-priority tasks | Higher-priority tasks consume all processor time | Keep utilization within the budget calculated earlier |
| Jitter | Preemption delays a task's start | Use interrupt/event tasks for timing-critical work and keep their code short |

**Sequence-Counter Technique (Consistent Snapshot)**

The writer increments a counter before and after writing, and the reader accepts the data only if the counter is unchanged and even:

```iecst
// Writer (high-priority task)
Seq := Seq + 1;            // odd: update in progress
Shared := NewData;
Seq := Seq + 1;            // even: update complete

// Reader (low-priority task)
REPEAT
    s1 := Seq;
    Local := Shared;
    s2 := Seq;
UNTIL (s1 = s2) AND ((s1 MOD 2) = 0) END_REPEAT;
```

The loop is bounded in practice only if the writer is shorter than the reader's retry window. Add an iteration limit in production code. Memory ordering and atomicity of the counter itself depend on the CPU and runtime [Inference]. Many PLC runtimes instead provide task-synchronized copy mechanisms.

---

### Compiler and Project Settings

| Setting | Effect | Consideration |
| --- | --- | --- |
| Optimization level | Faster or smaller code | Can make online debugging harder (variables optimized away) [Inference: depends on the tool] |
| Optimized (non-symbolic) block access | Faster, more compact access on some controllers | May prevent external symbolic access; protocols that use absolute addressing can stop working |
| Online change / debug information | Larger code, extra memory | Disable or reduce for release builds where supported |
| Symbol and comment storage on the controller | Uses load memory | Store documentation in the project, not in the controller, where possible |
| Retain defaults and initial values | Affects start-up time and retentive usage | Initialize only what must be initialized |
| Task cycle time and watchdog configuration | Defines the deadlines | Set realistic values with margin |

Always compare the effect of each setting by measuring scan time and memory on the real hardware.

---

### Optimization Workflow

```mermaid
flowchart TD
    A["Define the target: scan time, memory, jitter"] --> B["Measure baseline on target hardware under worst-case load"]
    B --> C{"Target already met with margin?"}
    C -- Yes --> D["Stop: keep the code readable"]
    C -- No --> E["Identify the largest contributor"]
    E --> F["Pick the cheapest effective change"]
    F --> G["Apply one change at a time"]
    G --> H["Re-test functionality and re-measure"]
    H --> I{"Behavior identical and result improved?"}
    I -- No --> J["Revert the change"]
    J --> E
    I -- Yes --> K["Document the change and its measured effect"]
    K --> C
```

**Decision Order (usually cheapest and safest first)**

1. Remove clearly unnecessary work (unused code, redundant calculations, polling too fast).
2. Run slow logic less often, or only on change.
3. Fix data-structure choices (types, array sizes, pass by reference).
4. Replace algorithms with cheaper ones (running sums, ring buffers, binary search).
5. Move heavy or non-critical logic to another task or processor.
6. Use low-level tricks (bit packing, lookup tables) only where measurement justifies the loss of clarity.

---

### Worked Example: Optimizing a Data-Logging Routine

#### Problem

A packaging line logs 200 analog values. The original code runs in a 10 ms task and shows a maximum scan time of 9.2 ms, which leaves little margin.

#### Original Code

```iecst
FOR i := 0 TO 199 DO
    scaled[i] := (raw[i] - rawMin[i]) / (rawMax[i] - rawMin[i]) * (euMax[i] - euMin[i]) + euMin[i];
    avg[i]    := 0.0;
    FOR j := 0 TO 31 DO
        avg[i] := avg[i] + hist[i, j];       // re-sum 32 values every scan
    END_FOR;
    avg[i] := avg[i] / 32.0;
    label[i] := CONCAT(tagName[i], CONCAT(': ', REAL_TO_STRING(scaled[i])));   // string built every scan
END_FOR;
```

#### Cost Analysis

| Operation | Count per Scan | Observation |
| --- | --- | --- |
| Scaling with two divisions | 200 | Divisor $(rawMax - rawMin)$ is constant |
| Inner summation | $200 \times 32 = 6400$ additions | Quadratic style cost, repeated every scan |
| String concatenation | 200 | Strings are rebuilt although values change slowly |
| Total variable memory for `hist` | $200 \times 32 \times 4 = 25{,}600$ bytes | Acceptable, but copying it is not |

#### Optimized Code

```iecst
// 1. Precompute scaling factors once at start-up or when limits change
//    gain[i]   := (euMax[i] - euMin[i]) / (rawMax[i] - rawMin[i]);
//    offset[i] := euMin[i] - rawMin[i] * gain[i];

FOR i := 0 TO 199 DO
    scaled[i] := raw[i] * gain[i] + offset[i];          // 1 multiplication + 1 addition

    // 2. Running sum with a ring buffer: O(1) per value
    sum[i]        := sum[i] - hist[i, head] + scaled[i];
    hist[i, head] := scaled[i];
    avg[i]        := sum[i] * (1.0 / 32.0);             // constant reciprocal
END_FOR;
head := (head + 1) MOD 32;

// 3. Build text only for the HMI page being shown, and at a slower rate (one row per scan)
IF HmiRefresh THEN
    label[hmiRow] := CONCAT(tagName[hmiRow], CONCAT(': ', REAL_TO_STRING(scaled[hmiRow])));
    hmiRow := (hmiRow + 1) MOD 200;
END_IF;
```

#### Result

The following numbers are illustrative values for this scenario, not guaranteed results. Measure on your own hardware.

| Metric | Before | After |
| --- | --- | --- |
| Maximum scan time of the task | 9.2 ms | about 1.6 ms (illustrative) |
| Additions per scan for averaging | 6400 | 400 |
| String operations per scan | 200 | 1 |
| Retained algorithmic result | Reference | Same average within floating-point rounding |

**Key Points**

- The largest gains came from algorithmic changes (running sum, deferred string building), not from micro-optimizations.
- A running sum in floating point can accumulate rounding drift over very long periods. Recompute the sum from the buffer occasionally (for example, once per minute), or use scaled integers.
- Verify equivalence against the original on recorded data before replacing production code.
- Verify that a zero divisor is impossible at start-up when computing `gain[i]`, because $rawMax[i] = rawMin[i]$ would cause a division by zero.

---

### Worked Example: Reducing Structure Memory

#### Problem

A recipe database holds 500 recipes. Each recipe is a structure with flags, small counters, and process values. Controller data memory is limited.

#### Original Structure

```iecst
TYPE ST_Recipe :
STRUCT
    Active   : BOOL;
    Name     : STRING;         // default 80 characters (about 81 bytes)
    Steps    : DINT;           // value 1..20
    Hold     : LREAL;          // seconds, resolution 0.1 s, max 3600
    TempSet  : LREAL;          // degC, resolution 0.1, range 0..300
    Approved : BOOL;
END_STRUCT
END_TYPE
```

Estimated size with typical alignment: $1 + 81 + 4 + 8 + 8 + 1$ plus padding, about 112 bytes per recipe, giving roughly $500 \times 112 = 56{,}000$ bytes.

#### Optimized Structure

```iecst
TYPE ST_RecipeCompact :
STRUCT
    Name     : STRING(20);     // about 21 bytes
    HoldX10  : UINT;           // 0..36000, 0.1 s units
    TempX10  : UINT;           // 0..3000, 0.1 degC units
    Steps    : USINT;          // 1..20
    Flags    : BYTE;           // bit 0 = Active, bit 1 = Approved
END_STRUCT
END_TYPE
```

Estimated size: $21 + 2 + 2 + 1 + 1 = 27$ bytes, which becomes about 28 bytes with padding. For 500 recipes:

$$M \approx 500 \times 28 = 14{,}000 \text{ bytes}$$

The saving is about $56{,}000 - 14{,}000 = 42{,}000$ bytes, or 75%.

**Key Points**

- The ranges justify each type. `HoldX10` has a maximum of 36000, which fits in `UINT` (maximum 65535). Confirm that future requirements will not exceed the range.
- Conversion between scaled integers and engineering units happens when a recipe is loaded into the active process data, which is infrequent and cheap.
- The structure layout changes. Any external system, saved file, or retained data that uses the old layout needs migration, and a version field is advisable.

---

### Safety and Maintainability Constraints

| Risk | Example | Mitigation |
| --- | --- | --- |
| Optimization changes behavior | Reordering statements alters the one-scan delay | Regression-test against recorded I/O and behavior before and after |
| Overflow in compact types | 16-bit counter wraps in a long run | Calculate maximum values; use a wider type or saturation logic |
| Division by zero after precomputation | Reciprocals or gains computed from limits that can be equal | Validate limits before computing, and handle the fault state |
| Obscure code | Heavy bit tricks and magic numbers | Use named constants, comments, and tests |
| Skipped blocks freeze state | Disabled block keeps stale timers or edges | Reset or re-initialize on re-enable |
| Safety program changes | Modifying safety logic changes its certification status | Keep safety logic separate; follow the functional safety lifecycle; do not apply speed hacks to safety functions |
| Timing assumptions change | Moving logic to a slower task changes control dynamics | Confirm control loops tolerate the new sample time |

**Control-loop sample time example.** Moving a PID loop from a 10 ms task to a 100 ms task changes the sample time $T_s$ in the discrete controller. For a discrete integral term,

$$u_I[k] = u_I[k-1] + K_i\, T_s\, e[k]$$

the effective integral action depends on $T_s$, so gains tuned at 10 ms need review at 100 ms. Slower sampling also increases phase lag and can reduce stability margins.

---

### Best Practices

1. **Measure before and after.** Use maximum, not average, scan time and task times on the real target.
2. **Fix algorithms before micro-tuning.** Replace $O(n^2)$ work with $O(n)$ or $O(1)$ patterns.
3. **Run logic at the rate it needs.** Put slow work in slower tasks, trigger work on change, and stagger heavy jobs.
4. **Use fixed-point or integer math where precision allows.** Size the intermediate results for overflow.
5. **Size data to the real range.** Pick types and array lengths from requirements and keep margin.
6. **Order structure members to minimize padding,** and document layouts that cross system boundaries.
7. **Pass large data by reference** and avoid per-scan copying of big arrays.
8. **Reuse function blocks and functions** to cut code memory and defects.
9. **Keep strings out of cyclic logic.** Use codes and let the HMI display the text.
10. **Keep retentive memory small,** and validate retained data after restore.
11. **Bound every loop** and avoid recursion and unbounded waiting.
12. **Protect shared data between tasks** with consistent-snapshot or handshake mechanisms.
13. **Keep a performance budget,** for example a maximum of 60% task utilization with growth margin, and monitor it over the project's life.
14. **Document each optimization** with its reason, measured effect, and any assumption it depends on.
15. **Never trade safety or readability for a small speed gain.**

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Scan time grows over weeks | Growing arrays, accumulating loops, new logging code, larger recipe loaded | Track maximum scan time over time; test with worst-case data |
| Watchdog faults occasionally | Rare worst-case path (for example, long search, full alarm list) | Measure WCET with worst-case inputs, bound loops, chunk the work |
| Task overruns only during communication bursts | Communication load competes with the program | Reduce poll rates, group tags, assign communication to a separate task or time slice |
| Memory full after adding a few instances | Large buffers inside function blocks multiplied per instance | Move shared buffers outside, use references |
| Out of retentive memory | Too many retained variables | Retain only essentials and reduce structure size |
| Different results after optimization | Reordered statements, floating-point differences, overflow | Compare outputs against recorded data and review order and ranges |
| Optimized code fails to read from external system | Optimized block access changed addressing | Use symbolic access, or disable optimized access for the exchanged blocks |
| Inconsistent values read by a slower task | Non-atomic access to shared data | Use snapshot, handshake, or task-synchronized copy |
| Counter wraps unexpectedly | Type too small for run time or maximum value | Recalculate the maximum and widen the type or add saturation |
| Jitter in timing-critical outputs | Fast logic in a task that is preempted or loaded | Move timing-critical logic to an interrupt/event task or hardware timer |
| Timers stop counting | Block called conditionally and skipped | Call timers every scan or manage their state when disabled |

---

### Practice Exercises

1. Add timing instrumentation to a routine of your choice and record the average and maximum execution times over 10,000 scans. Explain the difference between them.
2. Rewrite a 32-sample moving average that re-sums the window into a running-sum version with a ring buffer. Compare the number of additions and verify that the results match.
3. A structure contains `BOOL, DINT, BOOL, REAL, BOOL, LINT` members. Compute its size with 4-byte alignment in the given order, reorder members to minimize padding, and compute the saving for an array of 3000 elements.
4. Convert an analog scaling routine from `REAL` arithmetic to scaled `DINT` arithmetic. Show the overflow analysis for the intermediate product and the maximum quantization error.
5. Calculate the utilization of four cyclic tasks (2 ms/0.3 ms, 5 ms/0.8 ms, 20 ms/4 ms, 100 ms/10 ms). Compare it to the rate-monotonic bound for $n = 4$ and state whether the bound guarantees schedulability.
6. Design a time-slicing scheme that spreads a 300-element sensor validation across scans so that every element is checked at least once per second with a 10 ms task. Specify the elements per scan.
7. Identify the hazards of calling a `TON` and an `R_TRIG` conditionally, and write a re-enable routine that resets both safely.
8. Reduce the memory of a 1,000-entry event log that stores a timestamp, a 40-character message, a severity, and a source ID. Choose types and a layout, and compute the before-and-after memory.

**Conclusion**

Code optimization and memory efficiency in PLCs is the disciplined reduction of scan time, memory use, and communication load without losing determinism, correctness, or maintainability. The approach starts with measuring worst-case execution times and memory use on the target, then removes unnecessary work, runs slow logic less often, chooses algorithms and data types that match the real ranges, lays out structures to limit padding, and passes large data by reference. Fixed-point arithmetic, ring buffers, running sums, lookup tables, and time slicing provide large gains when applied where measurement shows a need. Each change must be checked for side effects such as altered execution order, overflow, frozen block state, and altered control-loop sample times. Instruction timing, memory layout, and compiler behavior vary by platform, so confirm assumptions on the specific controller and firmware in use.

**Related Topics**

- Real-time scheduling and task configuration (priorities, cycle times, watchdogs)
- Fixed-point arithmetic and numerical precision in control algorithms
- Data structure design: UDTs, ring buffers, queues, and linked lists in IEC 61131-3
- Memory architecture of PLCs (load memory, work memory, retentive memory, flash wear)
- Object-oriented programming with function blocks, methods, and interfaces
- Static analysis and code metrics for PLC projects
- Efficient industrial communication design (OPC UA subscriptions, MQTT, protocol framing)
- Worst-case execution time analysis for embedded control software
- Multi-core PLC runtimes and task affinity
- Performance regression testing and continuous integration for PLC code