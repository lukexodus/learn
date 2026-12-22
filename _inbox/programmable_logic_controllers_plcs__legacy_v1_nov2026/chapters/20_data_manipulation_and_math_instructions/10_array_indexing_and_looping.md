## Array Indexing and Looping


Array indexing selects an individual element of an array by its position number, and looping repeats a block of logic so that the same operation can be applied to many elements. Together they let a PLC program process recipes, data logs, sensor banks, alarm tables, and communication buffers using a few lines of logic instead of hundreds of repeated rungs. Typical uses include summing and averaging sample buffers, searching tables, clearing and initializing arrays, scanning groups of identical devices (motors, valves, zones), and building circular (ring) buffers.

> Instruction names, loop constructs, indirect-addressing syntax, array bounds checking, and fault behavior differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **Memory, data types, and arrays**, because an index is a position within a block of same-type elements.
2. **Index origin and element addressing**, because errors at the first and last element are the most common array bug.
3. **Direct versus indirect (variable-index) addressing**, because looping requires the index to change.
4. **The scan cycle**, because a loop in a PLC runs to completion within one scan, unlike a loop in a desktop program.
5. **Loop constructs**: counted loops (FOR), pre-test loops (WHILE), post-test loops (REPEAT), and ladder-style loops (JMP/LBL, FOR/NXT, scan-spread indexing).
6. **Bounds checking and fault prevention.**
7. **Multi-dimensional arrays and arrays of structures.**
8. **Common algorithms**: sum, average, minimum and maximum, search, shift, circular buffer, sort.
9. **Scan-time management and pitfalls.**

---

### Prerequisites

#### Prerequisite 1: Arrays as Blocks of Identical Elements

An **array** is a numbered series of elements that all share one data type, stored in consecutive memory. Declaring `Temps : ARRAY[0..9] OF REAL;` creates 10 REAL elements named `Temps[0]` through `Temps[9]`.

| Declaration (IEC style) | Number of elements | Total size |
| --- | --- | --- |
| `ARRAY[0..9] OF INT` | 10 | 20 bytes (10 × 2) |
| `ARRAY[0..99] OF REAL` | 100 | 400 bytes (100 × 4) |
| `ARRAY[1..8] OF BOOL` | 8 | platform dependent (packed bits or one byte each) |
| `ARRAY[0..4] OF Motor_UDT` | 5 | 5 × size of one `Motor_UDT` |

The number of elements for bounds $[L, U]$ is:

$$N = U - L + 1$$

For `ARRAY[0..9]`, $N = 9 - 0 + 1 = 10$. For `ARRAY[1..8]`, $N = 8 - 1 + 1 = 8$.

**Concrete analogy.** An array is a row of identical numbered mailboxes. The index is the box number, and every box holds the same kind of item.

#### Prerequisite 2: Index Origin (Zero-Based versus Custom Bounds)

The **index origin** is the number of the first element.

| Platform | Typical index origin |
| --- | --- |
| Rockwell Logix | Always zero-based: `Array[0]` is first; declared by dimension count (`DINT[10]` has indices 0 to 9) |
| Siemens TIA Portal | Declared lower and upper bounds, for example `Array[0..9]` or `Array[1..10]` |
| IEC 61131-3 / CODESYS / TwinCAT | Declared bounds, any integer range, for example `ARRAY[-5..5]` |
| Rockwell SLC 500 / PLC-5 | Data files addressed by element number, for example `N7:0` through `N7:n` |
| Mitsubishi | Consecutive devices (for example `D100`, `D101`, ...) with index registers `Z` or `V` |
| Omron | Consecutive words (for example `D100`, `D101`, ...) with index registers `IR0` to `IR15` or `DR` |

Rockwell Logix declares a size and always starts at zero, so `Buffer[10]` has valid indices 0 to 9, and `Buffer[10]` itself is out of range.

#### Prerequisite 3: Direct versus Indirect Addressing

- **Direct (constant) addressing** names a fixed element, such as `Temps[3]`. The element is fixed when the program is written.
- **Indirect (variable-index) addressing** uses a tag or expression as the index, such as `Temps[i]`. The element is chosen when the program runs, and changing `i` changes which element is accessed.

Indirect addressing is the mechanism that makes looping over arrays possible.

| Platform | Indirect addressing syntax |
| --- | --- |
| Rockwell Logix | `Temps[Index]` where `Index` is a DINT (or INT/SINT) tag; expressions allowed in many contexts, such as `Temps[Index + 1]` |
| Rockwell SLC 500 / PLC-5 | Indexed addressing `#N7:0` and `N7:[N10:0]` style, or the indexed-address operator `#` with the index register `S:24` (SLC) |
| Siemens TIA Portal | `"DB".Temps[#i]` with an integer index; expressions allowed in SCL |
| Siemens STL (legacy) | Register-indirect addressing with `AR1` and `AR2`: `L DBW [AR1,P#0.0]` |
| CODESYS / TwinCAT | `Temps[i]` with an integer index; expressions allowed |
| Mitsubishi | Index modification: `D100Z0` (device `D100` plus the value in index register `Z0`) |
| Omron | Indirect addressing: `,IR0` (address held in `IR0`) and `+IR0` style offsets, or `DR` data registers added to a base |

#### Prerequisite 4: The Scan Cycle and Loop Behavior

A PLC repeats a loop called the **scan cycle**: read inputs, execute the program, write outputs. All logic in one scan must finish before outputs are updated and the next scan begins.

A programming loop (FOR, WHILE, REPEAT, or a backward jump) executes **all of its iterations in a single scan** unless the program is deliberately built to spread work across scans. A loop that runs 1000 iterations adds 1000 times the per-iteration execution time to that scan.

Each controller also has a **watchdog timer**, a hardware or firmware timer that faults the controller if a scan (or task) takes longer than a configured limit. A loop that never terminates, or that runs too long, can trigger a watchdog fault and stop the controller.

#### Prerequisite 5: Integer Data Types for Indexes

An index is a whole number. Use a signed or unsigned integer type that comfortably holds the largest index: `INT` (16 bits, range $-32768$ to $32767$) is usually enough for arrays of up to a few thousand elements, and `DINT` (32 bits) is the usual choice on Logix. Using a REAL for an index is not permitted on most platforms.

**Checkpoint 1.** Before continuing, confirm you can answer:

- How many elements are in `ARRAY[5..14] OF INT`? *(14 − 5 + 1 = 10)*
- What are the valid indices of `Buffer[20]` on a Rockwell Logix controller? *(0 through 19)*
- If a FOR loop with 500 iterations is placed in a program, how many scans does it take to finish the loop? *(One. All iterations run within a single scan.)*

---

### Core Concepts

#### Element Address Calculation

Memory is linear, so the controller converts an index into a memory location with an **offset** calculation. For a one-dimensional zero-based array starting at base address $B$ with element size $s$ bytes:

$$\text{Address}(i) = B + i \cdot s$$

**Worked example.** A `DINT` array (4 bytes per element) starts at byte address 1000. Element `[6]` is at:

$$1000 + 6 \times 4 = 1024$$

For an array with lower bound $L$:

$$\text{Address}(i) = B + (i - L) \cdot s$$

For `ARRAY[1..10] OF INT` at base 2000, element `[4]` is at $2000 + (4 - 1) \times 2 = 2006$.

If the index is out of range, this calculation points to memory that does **not** belong to the array. Writing there can corrupt unrelated data, which is why bounds checking matters (covered below).

#### Anatomy of a Counted Loop

Every counted loop contains four parts:

| Part | Role | Example |
| --- | --- | --- |
| **Initialization** | Set the index to its starting value | `i := 0` |
| **Condition** | Decide whether to run another iteration | `i <= 9` |
| **Body** | The work done each iteration | `Sum := Sum + Temps[i]` |
| **Update** | Move the index to the next value | `i := i + 1` |

If any one of these is wrong (the update is missing, the condition can never be false, the initialization is off by one), the loop misbehaves.

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="sans-serif" font-size="13">
<title>Array Indexing with a Counted Loop (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Array Indexing with a Counted Loop (svg_diagram)</text>
<text x="20" y="62" fill="currentColor">Array Temps (zero-based)</text>
<rect x="60" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="95" y="105" text-anchor="middle" fill="#111111">21.5</text>
<rect x="130" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="165" y="105" text-anchor="middle" fill="#111111">22.0</text>
<rect x="200" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="235" y="105" text-anchor="middle" fill="#111111">22.4</text>
<rect x="270" y="80" width="70" height="40" fill="#dcfce7" stroke="#14532d" stroke-width="3" /><text x="305" y="105" text-anchor="middle" fill="#111111">23.1</text>
<rect x="340" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="375" y="105" text-anchor="middle" fill="#111111">23.8</text>
<rect x="410" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="445" y="105" text-anchor="middle" fill="#111111">24.2</text>
<rect x="480" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="515" y="105" text-anchor="middle" fill="#111111">24.9</text>
<rect x="550" y="80" width="70" height="40" fill="#dbeafe" stroke="#1e3a8a" /><text x="585" y="105" text-anchor="middle" fill="#111111">25.3</text>
<text x="95" y="140" text-anchor="middle" fill="currentColor">[0]</text>
<text x="165" y="140" text-anchor="middle" fill="currentColor">[1]</text>
<text x="235" y="140" text-anchor="middle" fill="currentColor">[2]</text>
<text x="305" y="140" text-anchor="middle" fill="currentColor">[3]</text>
<text x="375" y="140" text-anchor="middle" fill="currentColor">[4]</text>
<text x="445" y="140" text-anchor="middle" fill="currentColor">[5]</text>
<text x="515" y="140" text-anchor="middle" fill="currentColor">[6]</text>
<text x="585" y="140" text-anchor="middle" fill="currentColor">[7]</text>
<text x="640" y="105" fill="#b91c1c">[8] out of range</text>
<line x1="305" y1="215" x2="305" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr6)" />
<rect x="245" y="215" width="120" height="36" rx="4" fill="#fef3c7" stroke="#92400e" />
<text x="305" y="238" text-anchor="middle" fill="#111111">index i = 3</text>
<text x="20" y="290" fill="currentColor">Loop: FOR i := 0 TO 7 DO Sum := Sum + Temps[i]; END_FOR;</text>
<text x="20" y="315" fill="currentColor">Iteration 1 reads Temps[0], iteration 2 reads Temps[1], ... iteration 8 reads Temps[7].</text>
<text x="20" y="340" fill="currentColor">Valid indices: 0 to N-1 (here N = 8). An index of 8 or more, or below 0, is out of range.</text>
</svg>

---

### Array Declaration and Basic Indexing

#### Declaration Syntax by Platform

| Platform | Declaration |
| --- | --- |
| Rockwell Logix | Tag `Temps` of type `REAL` with Dimension 0 = 10 (creates `Temps[0]` to `Temps[9]`) |
| Siemens TIA Portal | `Temps : Array[0..9] of Real;` |
| IEC 61131-3 / CODESYS | `Temps : ARRAY[0..9] OF REAL;` |
| Rockwell SLC 500 | A float file `F8` created with elements 0 to n |
| Mitsubishi | Contiguous word devices, for example `D100` through `D109` |
| Omron | Contiguous words, for example `D100` through `D109`, or an `ARRAY[0..9] OF REAL` on the NJ/NX family |

#### Initial Values

Declare initial values where the platform supports it:

```iecst
Temps : ARRAY[0..4] OF REAL := [20.0, 20.0, 20.0, 20.0, 20.0];
Limits : ARRAY[0..2] OF INT := [10, 50, 90];
```

Rockwell Logix sets array elements to 0 at tag creation, and the values keep their last value through a download in many cases. [Unverified] Whether values are re-initialized on a download or controller mode change depends on the controller and project settings.

#### Reading and Writing Individual Elements

```iecst
Temps[3]   := 23.1;          (* write a constant index *)
Reading    := Temps[3];      (* read a constant index *)
Temps[i]   := New_Value;     (* write with a variable index *)
Reading    := Temps[i + 1];  (* index from an expression *)
```

#### Ladder Pattern (Rockwell-style notation)

```text
|--[ XIC Store_Sample ]--[ ONS Store_OSR ]--[ MOV  Source: Analog_Value   Dest: Samples[Sample_Index] ]--|
|--[ XIC Store_OSR ]-----[ ADD  Source A: Sample_Index   Source B: 1   Dest: Sample_Index ]--|
```

The first rung writes into the element named by `Sample_Index`, and the second rung advances the index. The one-shot ensures each sample is stored exactly once per trigger.

---

### Bounds Checking

#### Why It Matters

An index outside the array's valid range addresses memory the array does not own. The result depends on the platform:

| Platform | Typical behavior on an out-of-range index |
| --- | --- |
| Rockwell Logix | Major fault (commonly reported as an array subscript out of range) |
| Siemens TIA Portal (optimized blocks) | Runtime error handled by the programming-error OB (OB121) or reported through `ENO`; behavior depends on CPU and settings |
| CODESYS / TwinCAT | Optional runtime check (`CheckBounds`) that calls a function when enabled; without it, the access can corrupt adjacent memory silently |
| Rockwell SLC 500 / PLC-5 | Possible major fault or access to data outside the file, depending on the instruction and setting |
| Mitsubishi / Omron (indexed devices) | Access to an unintended device address; possible error flag or fault depending on the family |

[Unverified] The exact response (fault versus silent corruption) is configuration- and version-dependent. Treat any out-of-range index as a defect that must be prevented in the program rather than relied on to be caught.

#### Guard Patterns

**Limit the index before use:**

```iecst
Index := LIMIT(MN := 0, IN := Index, MX := 99);
Buffer[Index] := New_Sample;
```

**Check and reject:**

```iecst
IF (Index >= 0) AND (Index <= 99) THEN
    Value := Buffer[Index];
    Index_OK := TRUE;
ELSE
    Index_OK := FALSE;       (* do not access the array *)
END_IF;
```

**Use the array bounds programmatically** so the code stays correct if the array size changes:

| Platform | Bound functions |
| --- | --- |
| IEC / CODESYS | `LOWER_BOUND(Arr, 1)`, `UPPER_BOUND(Arr, 1)` (IEC 61131-3 Edition 3 and many runtimes) |
| Siemens TIA Portal | `LOWER_BOUND(ARR := Arr, DIM := 1)`, `UPPER_BOUND(ARR := Arr, DIM := 1)` |
| Rockwell Logix | Use a constant for the size, or read the dimension through `GSV`/`SSV` or an AOI parameter `.LEN`-style member where provided; many programmers store the array size in a named tag |
| CODESYS | `SIZEOF(Arr) / SIZEOF(Arr[0])` is a common idiom |

```iecst
FOR i := LOWER_BOUND(Temps, 1) TO UPPER_BOUND(Temps, 1) DO
    Sum := Sum + Temps[i];
END_FOR;
```

Avoiding hard-coded numbers such as `9` or `99` removes a frequent source of off-by-one mistakes when the array is resized.

#### The Off-by-One Error

| Mistake | Effect |
| --- | --- |
| `FOR i := 0 TO 10` on a 10-element array (`[0..9]`) | Index 10 is out of range: the last iteration overruns the array |
| `FOR i := 1 TO 9` on `[0..9]` | Element `[0]` is skipped |
| `i <= N` instead of `i < N` on a zero-based loop with $N$ elements | One iteration too many |

The rule for a zero-based array of $N$ elements is: the last valid index is $N - 1$.

---

### Loop Constructs

#### FOR Loop (Counted)

A `FOR` loop runs a body a predetermined number of times.

```iecst
FOR i := 0 TO 9 BY 1 DO
    Sum := Sum + Temps[i];
END_FOR;
```

| Part | Meaning |
| --- | --- |
| `i := 0` | Initial value |
| `TO 9` | Final value (inclusive) |
| `BY 1` | Step (optional; default 1; may be negative for counting down) |

**Number of iterations** for a positive step $s$:

$$\text{Iterations} = \left\lfloor \frac{\text{Final} - \text{Initial}}{s} \right\rfloor + 1$$

For `FOR i := 0 TO 9 BY 1`, iterations $= \lfloor 9/1 \rfloor + 1 = 10$. For `FOR i := 0 TO 9 BY 2`, iterations $= \lfloor 9/2 \rfloor + 1 = 5$ (indices 0, 2, 4, 6, 8).

**Counting down:**

```iecst
FOR i := 9 TO 1 BY -1 DO
    Temps[i] := Temps[i - 1];      (* shift toward higher indices *)
END_FOR;
```

Counting down is required when each element is copied from its neighbor in the lower direction, because counting up would overwrite elements before they are read (see the shift section).

> **Do not modify the loop variable inside the body** in a way that conflicts with the loop control. The behavior of changing a FOR counter within the loop is implementation-defined on many platforms. [Unverified] Some compilers disallow it, others permit it with unexpected results.

**Platform availability:**

| Platform | FOR loop |
| --- | --- |
| IEC 61131-3 Structured Text (CODESYS, TwinCAT, TIA SCL, and others) | `FOR ... TO ... BY ... DO ... END_FOR` |
| Rockwell Logix Structured Text | `FOR ... TO ... BY ... DO ... END_FOR` |
| Rockwell Logix Ladder | No native FOR loop in ladder; use ST in an AOI or routine, or a `JMP`/`LBL` loop |
| Rockwell SLC 500 / PLC-5 | `FOR`/`NXT`/`BRK` exist on the PLC-5 family and some processors; SLC uses `JMP`/`LBL` and indexed addressing |
| Siemens TIA Portal LAD/FBD | No native FOR loop; use SCL, or `JMP`/`LABEL` |
| Siemens STL (legacy) | `LOOP` instruction (decrement a counter and jump) |
| Mitsubishi | `FOR` / `NEXT` instructions (nesting up to 16 levels in many families) |
| Omron | `FOR` / `NEXT` / `BREAK` instructions (nesting depends on family) |

#### WHILE Loop (Pre-Test)

A `WHILE` loop tests its condition **before** each iteration and may run zero times.

```iecst
i := 0;
WHILE (i < 100) AND (Buffer[i] <> Target) DO
    i := i + 1;
END_WHILE;
```

The loop stops when the index reaches 100 or when the target is found. In this example, the order of the tests matters: if `i` could reach 100 and the second test were evaluated first, `Buffer[100]` would be read out of range. [Unverified] Whether the `AND` operator uses **short-circuit evaluation** (skipping the right-hand side when the left side is already false) differs between compilers. The IEC standard does not require short-circuiting for `AND`, so do not rely on it. A safe form is:

```iecst
i := 0;
Found := FALSE;
WHILE (i < 100) AND NOT Found DO
    IF Buffer[i] = Target THEN
        Found := TRUE;
    ELSE
        i := i + 1;
    END_IF;
END_WHILE;
```

Here `Buffer[i]` is accessed only inside the loop body, where `i < 100` is already known to be true.

#### REPEAT Loop (Post-Test)

A `REPEAT` loop tests its condition **after** each iteration, so the body runs at least once.

```iecst
i := 0;
REPEAT
    Buffer[i] := 0;
    i := i + 1;
UNTIL i >= 100
END_REPEAT;
```

#### EXIT (Early Termination) and CONTINUE

| Statement | Effect |
| --- | --- |
| `EXIT;` | Leaves the innermost loop immediately |
| `CONTINUE;` | Skips the rest of the current iteration and goes to the next (supported in IEC 61131-3 Edition 3 and many runtimes; [Unverified] not available on every platform) |
| `RETURN;` | Leaves the entire routine or function block |

```iecst
Found_Index := -1;
FOR i := 0 TO 99 DO
    IF Buffer[i] = Target THEN
        Found_Index := i;
        EXIT;                    (* stop searching once found *)
    END_IF;
END_FOR;
```

Using `EXIT` shortens execution time because the loop does not need to examine the remaining elements.

#### Loop Selection Guide

| Situation | Preferred loop |
| --- | --- |
| Known number of iterations (process all elements) | `FOR` |
| Unknown number of iterations; stop on a condition; may need zero passes | `WHILE` |
| Body must run at least once; stop on a condition | `REPEAT` |
| Stop early once a result is found | `FOR` or `WHILE` with `EXIT` |

#### Ladder Logic Loops

Ladder diagram lacks a native FOR statement on most platforms. Common approaches:

**1. Jump and label loop** (all iterations in one scan):

```text
Rung 1: |--[ XIC Run_Loop ]--[ CLR Sum ]--[ CLR Index ]--|
Rung 2: LBL Loop_Start
Rung 3: |-------[ ADD  Source A: Sum   Source B: Samples[Index]   Dest: Sum ]--|
Rung 4: |-------[ ADD  Source A: Index   Source B: 1   Dest: Index ]--|
Rung 5: |--[ LES  Source A: Index   Source B: 10 ]--[ JMP  Loop_Start ]--|
```

Rung 5 jumps back while `Index` is below 10. All 10 iterations complete within one scan. A mistake that makes the `LES` condition always true creates an infinite loop and a watchdog fault.

**2. Scan-spread indexing** (one element per scan):

```text
|--[ ADD  Source A: Index   Source B: 1   Dest: Index ]--|
|--[ GEQ  Source A: Index   Source B: 10 ]--[ MOV  Source: 0   Dest: Index ]--|
|--[ MOV  Source: Samples[Index]   Dest: Current_Sample ]--|
```

This method processes one element per scan and uses a modest, constant amount of scan time. It is suitable when a result is not needed within a single scan. The cost is latency: a full pass takes $N$ scans.

**3. Structured Text routine or add-on instruction** called from ladder, which is the usual choice for complex array work on Logix and TIA Portal.

**4. Array-oriented instructions** such as `FLL`, `COP`, `FAL`, `FSC`, `AVE`, `SRT`, `STD`, and `SIZE` on Rockwell platforms, which perform an array operation without an explicit loop (see the next section).

---

### Array-Oriented Instructions (Loop-Free)

Many platforms provide instructions that process whole arrays internally. These are often better than hand-written loops because they are tested, concise, and may execute faster.

| Task | Rockwell Logix | Siemens TIA Portal | Mitsubishi | Omron | IEC / CODESYS |
| --- | --- | --- | --- | --- | --- |
| Copy a block | `COP`, `CPS` | `MOVE_BLK`, `UMOVE_BLK`, array assignment | `BMOV` | `XFER` | Array assignment, `MEMCPY` |
| Fill with a value | `FLL` | `FILL_BLK`, `UFILL_BLK` | `FMOV` | `BSET` | `FOR` loop, `MEMSET` |
| Arithmetic on arrays | `FAL` (File Arithmetic and Logic) | Loops or SCL expressions | `FOR`/`NEXT` | `FOR`/`NEXT` | Loops |
| Search for a value | `FSC` (File Search and Compare) | Loops | Search instructions (family dependent) | `SRCH` | Loops |
| Average | `AVE` (File Average) | Loops | `MEAN` (family dependent) | `AVG` | Loops |
| Standard deviation | `STD` | Loops | Loops | Loops | Loops |
| Sort | `SRT` | `SORT` function on some CPUs and library versions | `SORT` | `SORT` | Library functions or loops |
| Array size | `SIZE` | `UPPER_BOUND` | n/a | n/a | `UPPER_BOUND` |

> Availability and exact behavior differ by controller family, firmware, and library version. Verify against the instruction reference.

#### Rockwell FAL (File Arithmetic and Logic) Concept

`FAL` applies an expression to a range of array elements. Its control structure records the length, the position (index), and the mode:

| Mode | Behavior |
| --- | --- |
| **All** | Processes all elements in one scan |
| **Numeric** | Processes a fixed number of elements per scan |
| **Incremental** | Processes one element per scan on each rung transition |

The mode choice is the built-in form of the scan-spread approach: it trades speed for lower scan time.

---

### Multi-Dimensional Arrays

#### Concept

A **two-dimensional array** has rows and columns, such as a table of 4 recipes with 6 ingredients each:

```iecst
Recipe : ARRAY[0..3, 0..5] OF REAL;      (* 4 rows, 6 columns *)
```

Element `Recipe[2, 4]` is row 2, column 4 (zero-based).

| Platform | Maximum dimensions | Notes |
| --- | --- | --- |
| Rockwell Logix | 3 | Tag dimensions `Dim0`, `Dim1`, `Dim2`; syntax `Recipe[2,4]` |
| Siemens TIA Portal | 6 | `Array[0..3, 0..5] of Real` |
| IEC 61131-3 / CODESYS | 3 (many runtimes) | `ARRAY[0..3, 0..5] OF REAL`; [Unverified] the maximum differs by runtime |
| SLC 500 / PLC-5, Mitsubishi, Omron | 1 (files or word ranges) | Emulate two dimensions with an offset formula |

#### Memory Layout and the Offset Formula

Memory is linear, so a 2D array is stored **row by row** (row-major order) on most IEC-style platforms. For $R$ rows and $C$ columns, element $(r, c)$ with zero-based indices maps to a single linear index:

$$k = r \cdot C + c$$

**Worked example.** For `Recipe[0..3, 0..5]` ($C = 6$), element $(2, 4)$:

$$k = 2 \times 6 + 4 = 16$$

So `Recipe[2,4]` occupies the same position as element 16 of a flat array of 24 elements.

[Unverified] Row-major storage is the common convention on IEC-style platforms, but Rockwell Logix documentation describes the **last** subscript changing fastest, which matches row-major order for `Array[row, col]`. Confirm the memory order before relying on a flat-copy (`COP`) between a 2D array and a 1D array.

For platforms with only 1D data, compute the linear index manually:

```iecst
Flat_Index := Row * Columns_Per_Row + Column;
Value := Data[Flat_Index];
```

#### Nested Loops

Process every element of a 2D array with two loops:

```iecst
FOR r := 0 TO 3 DO
    Row_Sum[r] := 0.0;
    FOR c := 0 TO 5 DO
        Row_Sum[r] := Row_Sum[r] + Recipe[r, c];
    END_FOR;
END_FOR;
```

**Iteration count** for nested loops with $R$ and $C$ iterations:

$$\text{Total iterations} = R \times C$$

For 4 rows and 6 columns, the body runs $4 \times 6 = 24$ times. Nesting multiplies the scan-time cost: a 100 by 100 nested loop executes its body 10,000 times in one scan.

#### Arrays of Structures (UDTs)

An array of **user-defined type (UDT)** elements groups related fields per element:

```iecst
TYPE Motor_UDT :
STRUCT
    Run_Cmd   : BOOL;
    Running   : BOOL;
    Fault     : BOOL;
    Speed_Ref : REAL;
    Hours     : DINT;
END_STRUCT
END_TYPE

Motors : ARRAY[0..7] OF Motor_UDT;
```

```iecst
FOR i := 0 TO 7 DO
    IF Motors[i].Fault THEN
        Any_Fault := TRUE;
        Fault_Count := Fault_Count + 1;
    END_IF;
END_FOR;
```

Arrays of structures are the standard way to handle banks of identical equipment, because one loop covers all units and adding a ninth motor only requires resizing the array.

---

### Common Array Algorithms

#### Clear or Initialize an Array

```iecst
FOR i := 0 TO 99 DO
    Buffer[i] := 0.0;
END_FOR;
```

A fill instruction (`FLL`, `FILL_BLK`, `FMOV`, `BSET`) does the same with no loop.

#### Sum and Average

$$\text{Sum} = \sum_{i=0}^{N-1} x_i, \qquad \bar{x} = \frac{1}{N}\sum_{i=0}^{N-1} x_i$$

```iecst
Sum := 0.0;
FOR i := 0 TO 9 DO
    Sum := Sum + Temps[i];
END_FOR;
Average := Sum / 10.0;
```

**Worked example.** Temps `[21.5, 22.0, 22.4, 23.1, 23.8, 24.2, 24.9, 25.3, 25.9, 26.4]`:

| Quantity | Value |
| --- | --- |
| Sum | 239.5 |
| Count $N$ | 10 |
| Average | 23.95 |

Check of the sum: $21.5 + 22.0 = 43.5$; $+22.4 = 65.9$; $+23.1 = 89.0$; $+23.8 = 112.8$; $+24.2 = 137.0$; $+24.9 = 161.9$; $+25.3 = 187.2$; $+25.9 = 213.1$; $+26.4 = 239.5$.

Guard against a zero count if $N$ can vary: divide only when $N > 0$.

#### Minimum, Maximum, and Their Positions

```iecst
Min_Val := Samples[0];  Max_Val := Samples[0];
Min_Idx := 0;           Max_Idx := 0;
FOR i := 1 TO 9 DO
    IF Samples[i] < Min_Val THEN
        Min_Val := Samples[i];  Min_Idx := i;
    END_IF;
    IF Samples[i] > Max_Val THEN
        Max_Val := Samples[i];  Max_Idx := i;
    END_IF;
END_FOR;
```

Initialize the running minimum and maximum from the **first element**, not from an arbitrary constant such as 0, because a constant can be wrong if all data lies above or below it. The loop then starts at 1.

**Output** (Samples `[7, 3, 9, 4, 3, 8, 2, 6, 5, 1]`)

| Tag | Value |
| --- | --- |
| `Min_Val` | 1 |
| `Min_Idx` | 9 |
| `Max_Val` | 9 |
| `Max_Idx` | 2 |

#### Linear Search

```iecst
Found_Idx := -1;
FOR i := 0 TO 99 DO
    IF Table[i] = Key THEN
        Found_Idx := i;
        EXIT;
    END_IF;
END_FOR;
Found := (Found_Idx >= 0);
```

The worst case examines all $N$ elements, and the average case for a key that is present examines about $N/2$. For a **sorted** array, a binary search needs only about $\lceil \log_2 N \rceil$ comparisons:

| $N$ | Linear search (worst case) | Binary search (worst case) |
| --- | --- | --- |
| 16 | 16 | 4 |
| 100 | 100 | 7 |
| 1000 | 1000 | 10 |

```iecst
Low := 0;  High := 99;  Found_Idx := -1;
WHILE (Low <= High) AND (Found_Idx < 0) DO
    Mid := (Low + High) / 2;                (* integer division *)
    IF Table[Mid] = Key THEN
        Found_Idx := Mid;
    ELSIF Table[Mid] < Key THEN
        Low := Mid + 1;
    ELSE
        High := Mid - 1;
    END_IF;
END_WHILE;
```

**Worked example.** Table `[2, 5, 8, 12, 16, 23, 38, 56, 72, 91]` (indices 0 to 9), key = 23:

| Step | Low | High | Mid | `Table[Mid]` | Action |
| --- | --- | --- | --- | --- | --- |
| 1 | 0 | 9 | 4 | 16 | 16 < 23, so `Low := 5` |
| 2 | 5 | 9 | 7 | 56 | 56 > 23, so `High := 6` |
| 3 | 5 | 6 | 5 | 23 | Found at index 5 |

#### Counting Elements That Meet a Condition

```iecst
Alarm_Count := 0;
FOR i := 0 TO 15 DO
    IF Temps[i] > High_Limit THEN
        Alarm_Count := Alarm_Count + 1;
    END_IF;
END_FOR;
```

#### Shift Elements (Insert at the Front)

Insert a new sample at index 0 and move older samples toward higher indices:

```iecst
FOR i := 99 TO 1 BY -1 DO
    History[i] := History[i - 1];
END_FOR;
History[0] := New_Sample;
```

The loop **counts down** so each element is copied before it is overwritten. Counting up would copy `History[0]` into every element:

| Direction | Result for `[A, B, C, D]` shifted toward higher indices |
| --- | --- |
| Down (3 to 1) | `[New, A, B, C]` (correct) |
| Up (1 to 3) | `[New, A, A, A]` (wrong: each element overwritten before being read) |

#### Circular (Ring) Buffer

A **circular buffer** avoids shifting data by moving a write position (head) around the array and wrapping at the end:

$$\text{Head}_{new} = (\text{Head} + 1) \bmod N$$

```iecst
Buffer[Head] := New_Sample;
Head := (Head + 1) MOD 100;                  (* wraps from 99 back to 0 *)
IF Count < 100 THEN
    Count := Count + 1;
END_IF;
```

**Worked example** ($N = 5$): writing samples A through G in order:

| Write | `Head` before | Element written | `Head` after | Buffer contents `[0..4]` |
| --- | --- | --- | --- | --- |
| A | 0 | `[0]` | 1 | `[A, -, -, -, -]` |
| B | 1 | `[1]` | 2 | `[A, B, -, -, -]` |
| C | 2 | `[2]` | 3 | `[A, B, C, -, -]` |
| D | 3 | `[3]` | 4 | `[A, B, C, D, -]` |
| E | 4 | `[4]` | 0 | `[A, B, C, D, E]` |
| F | 0 | `[0]` | 1 | `[F, B, C, D, E]` |
| G | 1 | `[1]` | 2 | `[F, G, C, D, E]` |

The oldest sample is at `Head` once the buffer is full. A circular buffer writes one element per sample regardless of $N$, which is far cheaper than shifting $N - 1$ elements.

**Reading the newest sample and the $k$-th newest sample:**

$$\text{Index}_{newest} = (\text{Head} - 1 + N) \bmod N, \qquad \text{Index}_{k} = (\text{Head} - 1 - k + 2N) \bmod N \;\; (0 \le k < N)$$

Adding $N$ before the `MOD` prevents a negative intermediate result, because the sign of `MOD` for negative operands differs between platforms. [Unverified] Confirm how your platform's `MOD` treats negative values.

#### Moving Average Using a Circular Buffer

Keep a running sum so the average costs one subtraction and one addition per sample, regardless of window length:

```iecst
Sum := Sum - Window[Head] + New_Sample;       (* remove the oldest, add the newest *)
Window[Head] := New_Sample;
Head := (Head + 1) MOD Window_Len;
IF Filled < Window_Len THEN Filled := Filled + 1; END_IF;
Average := Sum / INT_TO_REAL(Filled);
```

[Inference] A running sum in REAL accumulates rounding error over a very long run. Recomputing the sum from the window periodically, or using LREAL or integer arithmetic, limits drift. On the first pass, `Window` elements should be 0 (cleared) so the early subtraction removes nothing.

**Output** (window length 3, samples 10, 20, 30, 40)

| Sample | Oldest removed | `Sum` | `Filled` | `Average` |
| --- | --- | --- | --- | --- |
| 10 | 0 | 10 | 1 | 10.0 |
| 20 | 0 | 30 | 2 | 15.0 |
| 30 | 0 | 60 | 3 | 20.0 |
| 40 | 10 | 90 | 3 | 30.0 |

#### Bubble Sort (Ascending)

```iecst
FOR pass := 0 TO N - 2 DO
    Swapped := FALSE;
    FOR i := 0 TO N - 2 - pass DO
        IF Data[i] > Data[i + 1] THEN
            Temp := Data[i];
            Data[i] := Data[i + 1];
            Data[i + 1] := Temp;
            Swapped := TRUE;
        END_IF;
    END_FOR;
    IF NOT Swapped THEN EXIT; END_IF;           (* already sorted *)
END_FOR;
```

The number of comparisons is up to $N(N-1)/2$, so cost grows with the square of $N$:

| $N$ | Maximum comparisons |
| --- | --- |
| 10 | 45 |
| 50 | 1225 |
| 100 | 4950 |

For large arrays, use the platform's sort instruction (`SRT` and similar) or spread the sort over several scans.

**Worked example.** `[5, 1, 4, 2]`:

| Pass | Array after the pass |
| --- | --- |
| 0 | `[1, 4, 2, 5]` |
| 1 | `[1, 2, 4, 5]` |
| 2 | `[1, 2, 4, 5]` (no swaps, so the loop exits) |

#### Applying an Operation to a Bank of Devices

```iecst
FOR i := 0 TO 7 DO
    Valves[i].Open_Cmd := Valves[i].Auto_Open AND NOT Valves[i].Fault AND Permissive;
END_FOR;
```

One loop controls all eight valves identically. Device-specific exceptions can be handled by flags stored in each element.

---

### Execution Time and Scan Management

#### Estimating Loop Cost

The added scan time for a loop is approximately:

$$T_{loop} \approx N_{iter} \times T_{body}$$

where $T_{body}$ is the execution time of one pass (including index calculation).

**Worked example.** A body costing 5 µs run for 2000 iterations adds roughly $2000 \times 5\ \mu s = 10$ ms to the scan. On a controller with a 20 ms watchdog and a typical 8 ms base scan, the total of 18 ms is close to the limit.

> Per-instruction execution times differ widely by controller. [Inference] The 5 µs figure is only an illustration. Measure the real execution time on the target controller using its task monitor or a timing instruction.

#### Strategies to Control Scan Impact

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Move the code to a slower periodic task** | Run heavy array processing in a lower-priority task with a longer period | Results are updated less often |
| **Spread work across scans** | Process $M$ elements per scan, tracking progress with a stored index | Full pass takes $N / M$ scans |
| **Run only on demand** | Execute the loop on an event or command, not every scan | Result is not continuously refreshed |
| **Use array instructions** | `COP`, `FLL`, `AVE`, `SRT`, and similar run in optimized firmware | Limited to the operations provided |
| **Exit early** | Use `EXIT` when the result is found | Helps only for searches |
| **Avoid unnecessary nesting** | Combine loops, or restructure data | May need a different data layout |
| **Use circular buffers** | Replace $N$-element shifts with one write | Slightly more complex indexing |
| **Maintain running values** | Keep a running sum or count instead of re-summing | Needs care with rounding drift |

#### Scan-Spread Pattern (Structured Text)

Process a bounded chunk each scan and complete a full pass over several scans:

```iecst
(* Chunk-based averaging of a 1000-element array, 50 elements per scan *)
IF Start_Pass THEN
    Pos := 0;
    Partial_Sum := 0.0;
    Busy := TRUE;
    Done := FALSE;
END_IF;

IF Busy THEN
    Last := MIN(Pos + 49, 999);
    FOR i := Pos TO Last DO
        Partial_Sum := Partial_Sum + Data[i];
    END_FOR;
    Pos := Last + 1;
    IF Pos >= 1000 THEN
        Average := Partial_Sum / 1000.0;
        Busy := FALSE;
        Done := TRUE;
    END_IF;
END_IF;
```

A full pass over 1000 elements takes $1000 / 50 = 20$ scans. The data may change while the pass is running, so the result is a time-smeared average. If the values must be a consistent snapshot, copy the array first (with an uninterruptible copy instruction) and process the copy.

#### Watchdog Protection

| Risk | Prevention |
| --- | --- |
| WHILE or REPEAT never ends | Add an **iteration cap**: stop after a maximum count, even if the condition has not been met |
| FOR end value derived from a variable that can become huge | Limit the end value with `LIMIT` or `MIN` before the loop |
| Jump-based loop in ladder with a faulty exit test | Include a separate loop counter that forces an exit after a maximum count |

```iecst
Guard := 0;
WHILE (Condition) AND (Guard < 1000) DO
    (* work *)
    Guard := Guard + 1;
END_WHILE;
IF Guard >= 1000 THEN
    Loop_Fault := TRUE;           (* report a runaway loop *)
END_IF;
```

---

### Choosing an Approach

```mermaid
flowchart TD
    A["Need to process array data"] --> B{"Is there a built-in array instruction for the task?"}
    B -->|"Yes: copy, fill, search, average, sort"| C["Use COP, FLL, FSC, AVE, SRT or the platform equivalent"]
    B -->|"No"| D{"Is the number of iterations known?"}
    D -->|"Yes"| E["FOR loop with bounds from UPPER_BOUND or a size constant"]
    D -->|"No, stops on a condition"| F["WHILE or REPEAT loop with an iteration cap"]
    E --> G{"Is the total work large for one scan?"}
    F --> G
    G -->|"No"| H["Run the loop in the normal task"]
    G -->|"Yes"| I{"Is a full-pass result needed every scan?"}
    I -->|"No"| J["Spread across scans, run on demand, or use a slower task"]
    I -->|"Yes"| K["Redesign: running totals, circular buffer, or a faster controller"]
```

---

### Safe Usage Guidelines

| Concern | Guidance |
| --- | --- |
| **Bounds** | Validate every variable index before use, and derive loop limits from the array size rather than from literal numbers |
| **Index data type** | Use an integer type wide enough for the array size; keep the index tag distinct for each routine to avoid collisions |
| **Shared index tags** | Two code sections writing the same index tag can corrupt each other's loops. Use a local variable per routine or function block |
| **Retentive indexes** | A retained circular-buffer head must stay consistent with the retained buffer data. Reset both together, or retain both |
| **First scan** | Initialize indexes, counts, and sums at first scan or on a reset command |
| **Loop variables** | Do not use a loop index after the loop ends and expect a specific value; the final value after a `FOR` loop is platform-dependent ([Unverified]: commonly one step past the end value) |
| **Interrupting tasks** | If an interrupt or higher-priority task reads an array that a loop is writing, the reader can see partially updated data. Use an uninterruptible copy or a handshake flag |
| **Floating-point accumulation** | Sums of many REAL values accumulate rounding error. Use LREAL or integers where precision matters |
| **Documentation** | State array bounds, units, and the meaning of each index (for example, "index 0 is the newest sample") in a comment or data dictionary |

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Controller major fault on a routine using arrays | Index outside the array range | Add bounds guards, and review every index calculation |
| Last element never processed | Loop ends one short (`TO N - 2` or `< N - 1`) | Use `TO N - 1` for a zero-based array of $N$ elements |
| Fault on the final iteration | Loop runs to `N` instead of `N - 1` | Correct the end value |
| Every element becomes the same value after a shift | Shift loop counts up instead of down | Count down when moving data toward higher indices |
| Controller stops with a watchdog fault | Loop too long or never terminates | Add an iteration cap, reduce the loop size, or spread across scans |
| Scan time increases sharply after adding a routine | Nested loops multiplied the iteration count | Measure, restructure, or move to a slower task |
| Average is wrong during the first few samples | Divided by the full window length before it was filled | Divide by the count of valid samples |
| Min or max result is 0 | Running minimum or maximum initialized to a constant that no data crosses | Initialize from the first element |
| Search finds the wrong element or none | Comparing REAL values with `=` | Compare with a tolerance for floating-point data |
| Data from two sources overwrites each other | Shared index tag used in two places | Give each routine its own index variable |
| Circular buffer returns stale data after power-up | Head or count not retained with the data | Retain both consistently, or clear all on start |
| `MOD` result is negative | Negative operand, platform-defined sign | Add the divisor before applying `MOD` |
| Ladder jump-loop runs only once per scan, not continuously | The loop completes within a single scan by design | Spread across scans if continuous background processing is intended |
| 2D array read gives wrong values after a flat `COP` | Row-major versus column-major assumption mismatch | Verify the memory order and use explicit index math |
| Compiler error on the index | Index tag is a REAL or an unsupported type | Use an integer index type |

---

### Verification and Testing Practices

1. **Test the first and last element** in every loop and every indexed access, because boundary errors are the most frequent defect.
2. **Test an array of length 1** and the largest allowed length to confirm the code handles both extremes.
3. **Deliberately drive the index out of range in a simulator** to confirm that guards prevent the access and that fault flags are raised.
4. **Fill the array with recognizable data** (for example element $k$ holds the value $k$) so any misplaced copy or shift is obvious in the online monitor.
5. **Verify iteration counts** by incrementing a counter in the loop body and comparing with the expected number.
6. **Measure scan time** before and after adding a loop, at the worst-case data size.
7. **Test circular buffer wrap** by writing more than $N$ samples and checking that the head wraps and the oldest data is overwritten.
8. **Check retained behavior** across a power cycle and a program download for any index or buffer that is retentive.
9. **Compare results against an independent calculation** (spreadsheet or calculator) for sums, averages, and sorts.
10. **Review for shared index variables** by cross-referencing every tag used as a loop counter.

---

### Vendor Quick Reference

| Function | Rockwell Logix | Siemens TIA Portal | Mitsubishi | Omron | IEC ST / CODESYS |
| --- | --- | --- | --- | --- | --- |
| Index origin | 0 | Declared bounds | Device offset | Device offset | Declared bounds |
| Indirect addressing | `Arr[Index]` | `Arr[#Index]` | `D100Z0` (index registers) | `,IR0` | `Arr[Index]` |
| Counted loop | `FOR` in Structured Text | `FOR` in SCL | `FOR` / `NEXT` | `FOR` / `NEXT` | `FOR ... END_FOR` |
| Conditional loop | `WHILE`, `REPEAT` in ST | `WHILE`, `REPEAT` in SCL | `JMP` constructs | `JMP` constructs | `WHILE`, `REPEAT` |
| Early exit | `EXIT` | `EXIT` | `BREAK` (family dependent) | `BREAK` | `EXIT` |
| Array bounds | Size constant, `SIZE` | `LOWER_BOUND`, `UPPER_BOUND` | n/a | n/a | `LOWER_BOUND`, `UPPER_BOUND` |
| Block copy | `COP`, `CPS` | `MOVE_BLK` | `BMOV` | `XFER` | Array assignment |
| Fill | `FLL` | `FILL_BLK` | `FMOV` | `BSET` | Loop or `MEMSET` |
| Array math | `FAL`, `AVE`, `STD` | Loops in SCL | `FOR`/`NEXT` | `FOR`/`NEXT` | Loops |
| Search | `FSC` | Loops | Search instructions | `SRCH` | Loops |
| Sort | `SRT` | `SORT` (CPU dependent) | `SORT` | `SORT` | Library or loops |

> Entries marked "family dependent" or "CPU dependent" differ across controller families and firmware versions. Verify the exact mnemonic, operands, and limits in the instruction reference for your controller.

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. For `ARRAY[3..12] OF DINT` based at address 5000, what is the address of element `[8]`? (DINT is 4 bytes.)
2. A zero-based array has 24 elements. What should the end value of a `FOR` loop over every element be?
3. Why does `FOR i := 1 TO 3 DO A[i] := A[i-1]; END_FOR;` fill `A[1]`, `A[2]`, and `A[3]` with the original `A[0]`?
4. A 2D array `Grid[0..4, 0..7]` is stored row by row. What linear index corresponds to `Grid[3, 5]`?
5. A circular buffer has $N = 8$ and `Head = 3`. Which index holds the newest sample, and which holds the oldest (buffer full)?
6. A nested loop runs 40 outer and 60 inner iterations. How many times does the body execute?
7. What protection prevents a `WHILE` loop from causing a watchdog fault if its exit condition is never met?

**Answers**

1. $5000 + (8 - 3) \times 4 = 5020$.
2. 23 (the last valid index is $N - 1$).
3. Counting up, `A[1]` is overwritten with `A[0]` first, then `A[2]` receives the new `A[1]` (which already equals `A[0]`), and so on. Count down (`FOR i := 3 TO 1 BY -1`) so each source element is read before being overwritten.
4. $k = 3 \times 8 + 5 = 29$.
5. Newest: $(3 - 1 + 8) \bmod 8 = 2$. Oldest (full buffer): index 3, which is the next element to be overwritten.
6. $40 \times 60 = 2400$ times.
7. An iteration cap (a guard counter that exits the loop after a maximum number of passes and raises a fault flag), together with a bounded, well-defined exit condition.

---

**Conclusion**

Array indexing selects elements by position and looping repeats an operation across them, which lets a few lines of logic handle banks of devices, sample buffers, and data tables. Reliable use depends on a few habits: know the index origin and the array size, derive loop limits from the array bounds, guard every variable index against going out of range, count down when shifting data toward higher indices, remember that all loop iterations run in one scan, cap and measure the loop's scan-time cost, prefer built-in array instructions and circular buffers where they fit, give each routine its own index variable, and test the first element, the last element, and the wrap-around behavior.

**Next Steps**

- Move, copy, and fill instructions for block data transfer
- User-defined data types (UDTs) and structured data handling
- FIFO and LIFO stack instructions and queue design
- Sequencer instructions and table-driven control
- Statistical array functions: average, standard deviation, and sorting
- Task configuration, scan time, and watchdog management
- Recipe management and data logging with arrays
- Indirect addressing and pointer-style references on specific platforms