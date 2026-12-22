## Arrays


### Overview

An **array** is an ordered collection of elements of the **same data type**, stored in contiguous memory and accessed by one or more **index** values. Arrays let a PLC program handle many related values (sensor readings, recipe steps, motor states, alarm flags, production counts, buffers) with a single declaration and loop-based logic instead of dozens of individually named variables.

IEC 61131-3 declares an array with the `ARRAY [lower..upper] OF type` syntax. The index range is chosen by the programmer, and the element type can be any elementary or derived type (`BOOL`, `INT`, `REAL`, `STRING`, a `STRUCT`, a function block instance, or even another array).

**Key Points**

- All elements share one data type. Heterogeneous data belongs in a **structure** (`STRUCT`), which can then be placed in an array.
- Index bounds are fixed at **compile time** in standard IEC code. Standard arrays cannot be resized at run time.
- The lower bound is programmer-defined in IEC 61131-3 (for example `[1..10]` or `[0..9]`), but some platforms impose restrictions such as zero-based only. Verify against the target documentation.
- Out-of-range index access is one of the most serious runtime defects in PLC programs. Behavior (CPU fault, silent memory corruption, or a clamped index) is implementation-defined and varies by vendor, model, and firmware.
- Memory layout, maximum array size, maximum dimensions, and alignment rules vary by platform.

---

### Declaration Syntax

#### One-dimensional arrays

```iecst
VAR
    aTemps    : ARRAY[0..9] OF REAL;             (* 10 elements, indices 0..9 *)
    aMotorRun : ARRAY[1..8] OF BOOL;             (* 8 elements, indices 1..8 *)
    aNames    : ARRAY[1..5] OF STRING(20);       (* 5 strings of up to 20 chars *)
END_VAR
```

The number of elements is:

$$N = \text{upper} - \text{lower} + 1$$

**Example**

| Declaration | Lower | Upper | Elements $N$ |
| --- | --- | --- | --- |
| `ARRAY[0..9]` | 0 | 9 | 10 |
| `ARRAY[1..8]` | 1 | 8 | 8 |
| `ARRAY[-5..5]` | -5 | 5 | 11 |

#### Multi-dimensional arrays

```iecst
VAR
    aGrid   : ARRAY[1..4, 1..6] OF INT;           (* 4 rows x 6 columns = 24 elements *)
    aCube   : ARRAY[0..2, 0..3, 0..4] OF REAL;    (* 3 x 4 x 5 = 60 elements *)
END_VAR
```

IEC 61131-3 allows multiple dimensions, but the maximum number of dimensions differs by platform (commonly 2 to 6 on classic controllers, with a few supporting more).

The total element count is the product of each dimension's size:

$$N_{total} = \prod_{d=1}^{D} (U_d - L_d + 1)$$

**Example**

`ARRAY[0..2, 0..3, 0..4]` gives $3 \times 4 \times 5 = 60$ elements.

#### Initialization

```iecst
VAR
    aLimits : ARRAY[1..4] OF REAL := [10.0, 20.0, 30.0, 40.0];
    aZero   : ARRAY[1..100] OF INT := [100(0)];             (* repeat count form: 100 zeros *)
    aMix    : ARRAY[1..6] OF INT := [1, 2, 3, 3(9)];        (* 1,2,3,9,9,9 *)
    aGrid2  : ARRAY[1..2, 1..3] OF INT := [1, 2, 3, 4, 5, 6];
END_VAR
```

The repeat form `n(value)` expands to $n$ copies of `value`. Multi-dimensional initialization lists fill the **last index fastest** in IEC syntax. Some vendors require nested brackets instead (for example `[[1,2,3],[4,5,6]]`). Verify the syntax for your platform.

Elements without an explicit initializer take the type's default value (0, `FALSE`, empty string) unless the variable is retentive or lives in a memory area that preserves old values. [Inference] Initial values of arrays in retentive areas depend on whether the program is freshly downloaded or the CPU was just power-cycled.

#### Named type definitions

Defining the array as a named type makes it reusable and allows it to be passed to function blocks as a parameter.

```iecst
TYPE
    T_Temps10 : ARRAY[1..10] OF REAL;
END_TYPE

VAR
    Zone1 : T_Temps10;
    Zone2 : T_Temps10;
END_VAR
```

---

### Indexing and Element Access

An element is addressed by writing the index in square brackets:

```iecst
aTemps[3] := 42.5;
Value     := aTemps[Idx];
aGrid[2, 5] := 100;          (* row 2, column 5 *)
```

Indexes may be literals, variables, or expressions of an integer type (`SINT`, `INT`, `DINT`, `USINT`, `UINT`, and so on). The permitted integer types for the index depend on the compiler.

**Output**

For `aTemps : ARRAY[0..9] OF REAL` with `aTemps[3] := 42.5`:

| Index | 0 | 1 | 2 | 3 | 4 | ... | 9 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Value | 0.0 | 0.0 | 0.0 | 42.5 | 0.0 | ... | 0.0 |

#### Constant indexes versus variable indexes

- A **constant index** is checked by the compiler. An out-of-range literal is a compile error.
- A **variable index** is only known at run time, so bounds checking happens at run time (if at all).

---

### Memory Layout

#### One-dimensional arrays

Elements are stored one after another. The address of element $i$ is:

$$A_i = A_{base} + (i - L) \times S$$

where $A_{base}$ is the start address of the array, $L$ is the lower bound, and $S$ is the element size in bytes.

**Example**

`ARRAY[1..5] OF INT` starting at byte offset 100 ($S = 2$ bytes):

| Element | Index offset $(i-L)$ | Byte address |
| --- | --- | --- |
| `a[1]` | 0 | 100 |
| `a[2]` | 1 | 102 |
| `a[3]` | 2 | 104 |
| `a[4]` | 3 | 106 |
| `a[5]` | 4 | 108 |

Total size: $5 \times 2 = 10$ bytes.

#### Multi-dimensional arrays

IEC 61131-3 implementations generally use **row-major order**, where the last index varies fastest. For a two-dimensional array `ARRAY[L1..U1, L2..U2]`, the linear offset of element `[i, j]` is:

$$\text{offset} = (i - L_1) \times (U_2 - L_2 + 1) + (j - L_2)$$

and the byte address is:

$$A_{i,j} = A_{base} + \text{offset} \times S$$

**Example**

`ARRAY[1..3, 1..4] OF INT` ($S = 2$ bytes), element `[2, 3]`:

$$\text{offset} = (2 - 1) \times 4 + (3 - 1) = 6, \qquad A = A_{base} + 12$$

**Output**

| `[i,j]` | Linear offset | Byte offset from base |
| --- | --- | --- |
| `[1,1]` | 0 | 0 |
| `[1,4]` | 3 | 6 |
| `[2,1]` | 4 | 8 |
| `[2,3]` | 6 | 12 |
| `[3,4]` | 11 | 22 |

[Inference] Column-major storage is used by some platforms or by PLC-to-PC data exchange formats, so confirm the layout before mapping an array onto a raw buffer shared with another system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Array Memory Layout (svg_diagram)</text>
<text x="20" y="65" font-weight="bold">1-D: ARRAY[1..5] OF INT</text>
<g stroke="#2b5d9b" fill="#e8f1fb">
<rect x="260" y="45" width="90" height="30" /><rect x="350" y="45" width="90" height="30" />
<rect x="440" y="45" width="90" height="30" /><rect x="530" y="45" width="90" height="30" />
<rect x="620" y="45" width="90" height="30" />
</g>
<text x="305" y="65" text-anchor="middle">a[1]</text><text x="395" y="65" text-anchor="middle">a[2]</text>
<text x="485" y="65" text-anchor="middle">a[3]</text><text x="575" y="65" text-anchor="middle">a[4]</text>
<text x="665" y="65" text-anchor="middle">a[5]</text>
<text x="305" y="95" text-anchor="middle" font-size="11">+0</text><text x="395" y="95" text-anchor="middle" font-size="11">+2</text>
<text x="485" y="95" text-anchor="middle" font-size="11">+4</text><text x="575" y="95" text-anchor="middle" font-size="11">+6</text>
<text x="665" y="95" text-anchor="middle" font-size="11">+8</text>
<text x="20" y="165" font-weight="bold">2-D: ARRAY[1..2, 1..3] row-major</text>
<g stroke="#2f7d32" fill="#eaf6ea">
<rect x="260" y="145" width="75" height="30" /><rect x="335" y="145" width="75" height="30" />
<rect x="410" y="145" width="75" height="30" />
</g>
<g stroke="#b36b00" fill="#fff4e0">
<rect x="485" y="145" width="75" height="30" /><rect x="560" y="145" width="75" height="30" />
<rect x="635" y="145" width="75" height="30" />
</g>
<text x="297" y="165" text-anchor="middle">[1,1]</text><text x="372" y="165" text-anchor="middle">[1,2]</text>
<text x="447" y="165" text-anchor="middle">[1,3]</text><text x="522" y="165" text-anchor="middle">[2,1]</text>
<text x="597" y="165" text-anchor="middle">[2,2]</text><text x="672" y="165" text-anchor="middle">[2,3]</text>
<text x="372" y="205" text-anchor="middle" font-size="12">Row 1 stored first</text>
<text x="597" y="205" text-anchor="middle" font-size="12">Row 2 stored next</text>
<text x="400" y="270" text-anchor="middle" font-size="12">Last index varies fastest; offset = (i-L1)*cols + (j-L2)</text>
</svg>

#### Arrays of BOOL

Standard `BOOL` arrays may be stored one bit per element or one byte per element, depending on the platform.

| Platform family | Typical `BOOL` array storage |
| --- | --- |
| Siemens S7 (standard blocks) | Packed bits (8 per byte) |
| Siemens S7-1500 (optimized blocks) | Implementation-managed (not guaranteed packed) |
| CODESYS-based, TwinCAT | One byte per `BOOL` element |
| Rockwell Logix | Packed in 32-bit words (`BOOL` array size is rounded up to a multiple of 32) |

**Example**

`ARRAY[0..99] OF BOOL`:

| Storage model | Size |
| --- | --- |
| Packed bits (S7 standard) | $\lceil 100/8 \rceil = 13$ bytes |
| One byte per element (CODESYS) | 100 bytes |
| Logix packed in `DINT` words | $\lceil 100/32 \rceil \times 4 = 16$ bytes |

[Inference] Because of these differences, never overlay a `BOOL` array onto a byte or word buffer shared across platforms without checking the layout. Use explicit pack and unpack code, as in the bit-manipulation techniques for words.

#### Total size

$$S_{array} = N_{total} \times S_{element} + \text{(header or padding, if any)}$$

**Example**

| Declaration | Element size | Elements | Size |
| --- | --- | --- | --- |
| `ARRAY[1..100] OF INT` | 2 B | 100 | 200 B |
| `ARRAY[0..255] OF REAL` | 4 B | 256 | 1,024 B |
| `ARRAY[1..50] OF STRING[20]` (S7) | 22 B | 50 | 1,100 B |
| `ARRAY[1..1000] OF LREAL` | 8 B | 1,000 | 8,000 B |

---

### Processing Arrays with Loops

Loops are the standard way to process arrays. IEC 61131-3 Structured Text provides `FOR`, `WHILE`, and `REPEAT`.

#### Summation and average

```iecst
Sum := 0.0;
FOR i := 1 TO 10 DO
    Sum := Sum + aTemps[i];
END_FOR
Average := Sum / 10.0;
```

The arithmetic mean over $N$ elements is:

$$\bar{x} = \frac{1}{N}\sum_{i=1}^{N} x_i$$

#### Minimum, maximum, and index of the maximum

```iecst
MaxVal := aTemps[1];
MaxIdx := 1;
FOR i := 2 TO 10 DO
    IF aTemps[i] > MaxVal THEN
        MaxVal := aTemps[i];
        MaxIdx := i;
    END_IF
END_FOR
```

**Output**

For `aTemps[1..5] = [21.5, 24.0, 19.8, 30.2, 26.7]`:

| Quantity | Value |
| --- | --- |
| Sum | 122.2 |
| Average | 24.44 |
| Maximum | 30.2 |
| Index of maximum | 4 |

#### Linear search

```iecst
Found := FALSE;
FoundIdx := 0;
FOR i := 1 TO 20 DO
    IF aIds[i] = SearchId THEN
        Found := TRUE;
        FoundIdx := i;
        EXIT;                    (* leave the loop early *)
    END_IF
END_FOR
```

The worst-case number of comparisons is $N$. For sorted arrays, a binary search reduces it to about $\lceil \log_2 N \rceil$ comparisons.

#### Scan-time warning

A long loop executes entirely within a single scan and increases scan time proportionally to the iteration count. A loop over 10,000 elements can trigger the **watchdog** and fault the CPU. For large arrays, spread the work across several scans by processing a slice per scan and storing the loop position in a retained index variable.

```iecst
(* Process 50 elements per scan from a large array *)
FOR k := 0 TO 49 DO
    idx := StartIdx + k;
    IF idx <= 9999 THEN
        aData[idx] := aData[idx] * 2;
    END_IF
END_FOR
StartIdx := StartIdx + 50;
IF StartIdx > 9999 THEN
    StartIdx := 0;
    CycleDone := TRUE;
END_IF
```

---

### Bounds Checking and Safety

An index outside `[lower..upper]` addresses memory that does not belong to the array. The outcome depends on the platform:

| Possible behavior | Consequence |
| --- | --- |
| CPU major fault or stop | Machine halts, possibly mid-process |
| Silent read of adjacent memory | Wrong values used in control logic |
| Silent write to adjacent memory | Corrupts unrelated variables, causing intermittent and hard-to-trace faults |
| Index clamped or an error flag set | Safer, but the value is still wrong |

Many controllers provide a **configurable array bounds check**, and some compilers insert it automatically in debug builds. [Inference] Bounds checking can be disabled in optimized builds to save scan time, so do not rely on it for production safety.

**Defensive pattern**

```iecst
IF (Idx >= 1) AND (Idx <= 10) THEN
    Value := aTemps[Idx];
    IdxOk := TRUE;
ELSE
    Value := 0.0;
    IdxOk := FALSE;           (* raise an alarm or diagnostic bit *)
END_IF
```

An alternative is to clamp the index with the `LIMIT` function:

```iecst
SafeIdx := LIMIT(1, Idx, 10);
Value   := aTemps[SafeIdx];
```

Clamping hides the fault, so combine it with a diagnostic indication.

**Bounds-query functions.** IEC 61131-3 Edition 3 and several vendors provide `LOWER_BOUND(arr, dim)` and `UPPER_BOUND(arr, dim)` so loops adapt automatically when an array size changes.

```iecst
FOR i := LOWER_BOUND(aTemps, 1) TO UPPER_BOUND(aTemps, 1) DO
    aTemps[i] := 0.0;
END_FOR
```

CODESYS uses `LOWER_BOUND` and `UPPER_BOUND`. TwinCAT uses the same. Siemens S7-1500 uses `LOWER_BOUND` and `UPPER_BOUND` for `ARRAY[*]` variable-length parameters. Support is not universal.

**Using named constants for sizes**

```iecst
VAR CONSTANT
    MAX_ZONES : INT := 12;
END_VAR

VAR
    aZoneTemp : ARRAY[1..MAX_ZONES] OF REAL;
END_VAR

FOR i := 1 TO MAX_ZONES DO
    ...
END_FOR
```

This keeps the declaration and every loop consistent. Not all platforms allow constants inside array bounds. Many do, but a few require literals. Verify the behavior.

---

### Arrays of Structures and User-Defined Types

Arrays commonly hold a structure per element. This is the usual way to represent a collection of identical devices.

```iecst
TYPE ST_Motor :
STRUCT
    Cmd      : BOOL;
    Running  : BOOL;
    Fault    : BOOL;
    Speed    : REAL;
    RunHours : DINT;
END_STRUCT
END_TYPE

VAR
    aMotors : ARRAY[1..8] OF ST_Motor;
END_VAR
```

```iecst
FOR i := 1 TO 8 DO
    IF aMotors[i].Cmd AND NOT aMotors[i].Fault THEN
        aMotors[i].Running := TRUE;
    ELSE
        aMotors[i].Running := FALSE;
    END_IF
END_FOR
```

The size of an element is determined by the structure layout, including padding added for alignment:

$$S_{array} = N \times S_{struct}$$

**Example**

If `ST_Motor` occupies 12 bytes on a platform after alignment, then `ARRAY[1..8] OF ST_Motor` occupies 96 bytes. Verify the actual size with the platform's size function (for example `SIZEOF`), because the compiler may insert padding.

#### Arrays of function block instances

```iecst
VAR
    aTimers : ARRAY[1..10] OF TON;
    aStart  : ARRAY[1..10] OF BOOL;
END_VAR

FOR i := 1 TO 10 DO
    aTimers[i](IN := aStart[i], PT := T#5s);
END_FOR
```

Calling a function block instance in a loop is supported in IEC 61131-3 text languages. Support for arrays of timer function blocks in graphical languages (ladder, FBD) varies, and Rockwell Logix handles this with `TIMER` tag arrays and indexed addressing (for example `Timers[Idx].DN`).

---

### Indirect and Indexed Addressing

Indexed access lets one rung or one statement operate on whichever element is selected at run time.

**Structured Text**

```iecst
aOut[Selected] := TRUE;
```

**Rockwell ladder (indexed tag)**

An instruction references `MotorCmd[Index]` where `Index` is a `DINT` tag. Changing `Index` changes which element the instruction acts on.

**Siemens S7 (classic absolute addressing)**

Pointer or indirect addressing (`DB[idx]`, `P#DBX` pointers) accesses data by computed address. On S7-1200/1500, using symbolic arrays with variable indexes is preferred over pointers, and optimized blocks do not permit absolute pointer arithmetic.

**Key Points**

- Prefer **symbolic array indexing** with bounds checks over raw pointers and address arithmetic.
- Indexed access executes the full instruction every scan, so interlocks must consider the selected element only if the index is stable. A changing index during the scan can drive multiple outputs in sequence.
- When the index is written by a different task or by an HMI, copy it into a local variable at the start of the scan and use that copy.

---

### Common Algorithms on Arrays

#### Shift register (FIFO behavior)

A shift array holds the last $N$ samples. On each new sample, older values move one position.

```iecst
FOR i := 10 TO 2 BY -1 DO
    aHist[i] := aHist[i - 1];
END_FOR
aHist[1] := NewSample;
```

Shifting from the **end toward the start** avoids overwriting values before they are copied.

**Output**

Before: `aHist[1..4] = [5, 4, 3, 2]`, new sample 6:

| Step | `aHist[1..4]` |
| --- | --- |
| Before | `[5, 4, 3, 2]` |
| After | `[6, 5, 4, 3]` |

#### Circular buffer

For high-rate logging, shifting every element costs $O(N)$ per sample. A circular buffer writes to a rotating index and costs $O(1)$.

```iecst
aLog[Head] := NewSample;
Head := Head MOD 100 + 1;          (* index 1..100 wraps to 1 *)
IF Count < 100 THEN Count := Count + 1; END_IF
```

The index update for a buffer of size $N$ with indexes $1..N$ is:

$$H_{next} = (H \bmod N) + 1$$

The most recent sample is at index $H_{prev} = ((H - 2) \bmod N) + 1$, where $H$ is the current head after the write. Use a language-safe modulo for negative values (add $N$ before the `MOD`).

#### Moving average over a window

$$\bar{x}_n = \frac{1}{W}\sum_{k=0}^{W-1} x_{n-k}$$

```iecst
(* Running sum update using a circular buffer: subtract the oldest, add the newest *)
Sum := Sum - aWin[Head] + NewSample;
aWin[Head] := NewSample;
Head := Head MOD W + 1;
Average := Sum / W;
```

[Inference] A running sum in `REAL` accumulates rounding error over a long run. Recompute the sum from the buffer periodically, or use `LREAL`.

#### Sorting (bubble sort, for small arrays)

```iecst
FOR i := 1 TO N - 1 DO
    FOR j := 1 TO N - i DO
        IF a[j] > a[j + 1] THEN
            Tmp      := a[j];
            a[j]     := a[j + 1];
            a[j + 1] := Tmp;
        END_IF
    END_FOR
END_FOR
```

Bubble sort has worst-case $O(N^2)$ comparisons, about $N(N-1)/2$. Use it only for small $N$ (for example, under 50) and consider executing it across multiple scans for larger arrays. Some platforms offer built-in sort or array-handling instructions that run faster.

**Output**

Input `[40, 10, 30, 20]`:

| Pass | Array state |
| --- | --- |
| Start | `[40, 10, 30, 20]` |
| Pass 1 | `[10, 30, 20, 40]` |
| Pass 2 | `[10, 20, 30, 40]` |
| Pass 3 | `[10, 20, 30, 40]` |

#### Lookup tables and linear interpolation

Arrays are often used for nonlinear sensor curves or valve characterization. Two parallel arrays hold the $x$ and $y$ break points.

For $x_k \le x < x_{k+1}$:

$$y = y_k + \frac{x - x_k}{x_{k+1} - x_k}\,(y_{k+1} - y_k)$$

```iecst
(* aX ascending, aY corresponding outputs, N points *)
IF X <= aX[1] THEN
    Y := aY[1];
ELSIF X >= aX[N] THEN
    Y := aY[N];
ELSE
    FOR k := 1 TO N - 1 DO
        IF (X >= aX[k]) AND (X < aX[k + 1]) THEN
            Y := aY[k] + (X - aX[k]) / (aX[k + 1] - aX[k]) * (aY[k + 1] - aY[k]);
            EXIT;
        END_IF
    END_FOR
END_IF
```

**Example**

Break points: $x = [0, 50, 100]$, $y = [0, 20, 100]$. For $x = 75$:

$$y = 20 + \frac{75 - 50}{100 - 50}(100 - 20) = 20 + 0.5 \times 80 = 60$$

**Output**

| $x$ | $y$ |
| --- | --- |
| 0 | 0 |
| 25 | 10 |
| 50 | 20 |
| 75 | 60 |
| 100 | 100 |

Guard against equal adjacent $x$ values, which would divide by zero.

---

### Copying and Comparing Arrays

#### Whole-array assignment

IEC 61131-3 allows assigning one array to another of the **identical type**:

```iecst
aBackup := aSetpoints;      (* both declared with the same type and bounds *)
```

The arrays must have the same element type and the same dimensions. Some platforms allow this only for named array types, not for anonymous but identically declared arrays. [Inference] Check how the compiler matches types.

#### Block copy functions

| Platform | Typical function |
| --- | --- |
| Siemens S7-1200/1500 | `MOVE_BLK`, `MOVE_BLK_VARIANT`, `UMOVE_BLK` (indivisible copy), `FILL_BLK` |
| Rockwell Logix | `COP` (copy file), `CPS` (synchronous copy), `FLL` (file fill) |
| CODESYS and TwinCAT | `MEMCPY`, `MEMSET`, `MEMMOVE` (operate on raw bytes) |
| Mitsubishi MELSEC | `BMOV` (block move), `FMOV` (fill move) |

Raw memory functions bypass type and bounds checks, so an incorrect byte count overwrites adjacent memory. Compute the byte count as:

$$n_{bytes} = N \times \text{SIZEOF(element)}$$

```iecst
MemCpy(ADR(aDest), ADR(aSrc), SIZEOF(aSrc));
```

The Rockwell `CPS` instruction and the Siemens `UMOVE_BLK` ensure the copy is not interrupted by a higher-priority task. This matters when another task or a communication request could read the array half-updated.

#### Comparing arrays

There is no general `=` for arrays on many platforms. Compare element by element, or compare raw memory with a function such as `MEMCMP` where it is available.

```iecst
Same := TRUE;
FOR i := 1 TO N DO
    IF aA[i] <> aB[i] THEN
        Same := FALSE;
        EXIT;
    END_IF
END_FOR
```

For `REAL` elements use a tolerance comparison rather than `<>` on computed values.

---

### Vendor Implementation Notes

| Platform family | Array notes |
| --- | --- |
| CODESYS-based, Beckhoff TwinCAT | Full IEC syntax, arbitrary lower and upper bounds, multi-dimensional arrays (up to 3 dimensions in many versions), initialization with repeat syntax, `LOWER_BOUND` and `UPPER_BOUND`. |
| Siemens S7-1200/1500 | `Array[lo..hi] of type`, up to 6 dimensions, bounds from -32768 to 32767 for each dimension, variable-length `Array[*]` for block interface parameters on S7-1200/1500 (version dependent), optimized blocks hide absolute layout. |
| Siemens S7-300/400 | Arrays defined in data blocks or UDTs, up to 6 dimensions, absolute addressing common. |
| Rockwell Logix | Tag arrays with up to 3 dimensions, zero-based indexes only (`Tag[0]` to `Tag[N-1]`), maximum size limited by controller memory, `COP`/`CPS`/`FLL` for block operations. |
| Rockwell legacy (SLC 500, PLC-5) | Data files act as arrays (for example, `N7:0` to `N7:255`), indexed addressing with `#N7:10` or `N7:[N7:0]`. |
| Mitsubishi MELSEC | Device ranges (`D100` to `D199`) act as arrays, index registers (`Z`) and `V` give indexed addressing (for example `D100Z0`), structured projects in GX Works support true arrays. |
| Omron | NJ/NX use IEC arrays, CP/CJ use contiguous word ranges with indirect addressing through index registers (`IR0` to `IR15`) or DM indirect addressing. |

[Inference] Maximum array dimensions, sizes, and allowed index types change with firmware and CPU model, so always consult the manual for the exact controller.

---

### Data Exchange Considerations

When an array crosses a boundary (PLC to HMI, SCADA, another PLC, a database, or a protocol like Modbus, OPC UA, or EtherNet/IP), agree on:

1. **Index base** (0-based versus 1-based) and total element count.
2. **Element type, size, and signedness.**
3. **Byte order and word order** within each element.
4. **Memory layout** (row-major versus column-major for multi-dimensional data, and bit packing for `BOOL` arrays).
5. **Structure padding** if the elements are structures.
6. **Update consistency:** an array transmitted in several frames can be read half-old, half-new.

**Example: index mapping**

A PLC array `ARRAY[1..10] OF INT` mapped to Modbus holding registers starting at register 100 (0-based addressing in the Modbus table):

| PLC element | Modbus register |
| --- | --- |
| `a[1]` | 100 |
| `a[2]` | 101 |
| ... | ... |
| `a[10]` | 109 |

The register for element $i$ is:

$$R_i = R_{start} + (i - L)$$

An off-by-one between a 1-based PLC array and a 0-based HMI or Modbus table is one of the most common integration defects.

**Consistency.** Use a handshake or sequence counter (write a "data valid" flag after the array is fully updated) so a reader never uses a partially updated array.

---

### Worked Example: Recipe Table

**Problem.** A mixing machine stores 5 recipes. Each recipe has a name, three ingredient quantities, and a mix time. The operator selects a recipe number (1 to 5), and the program loads the active values, rejecting invalid selections.

```iecst
TYPE ST_Recipe :
STRUCT
    Name    : STRING(20);
    Qty     : ARRAY[1..3] OF REAL;     (* kg of ingredient A, B, C *)
    MixTime : TIME;
END_STRUCT
END_TYPE

VAR
    aRecipes   : ARRAY[1..5] OF ST_Recipe;
    Selected   : INT;
    Active     : ST_Recipe;
    SelOk      : BOOL;
END_VAR

IF (Selected >= 1) AND (Selected <= 5) THEN
    Active := aRecipes[Selected];       (* whole-structure copy *)
    SelOk  := TRUE;
ELSE
    SelOk  := FALSE;                    (* keep the previous Active recipe unchanged *)
END_IF

(* Total batch mass *)
TotalKg := 0.0;
FOR i := 1 TO 3 DO
    TotalKg := TotalKg + Active.Qty[i];
END_FOR
```

**Output**

Given `aRecipes[2] = (Name := 'Standard', Qty := [12.5, 3.0, 0.5], MixTime := T#4m)`:

| `Selected` | `SelOk` | `Active.Name` | `TotalKg` | `Active.MixTime` |
| --- | --- | --- | --- | --- |
| 2 | TRUE | `'Standard'` | 16.0 | `T#4m` |
| 0 | FALSE | unchanged | unchanged | unchanged |
| 6 | FALSE | unchanged | unchanged | unchanged |

The size of one recipe element on a platform with null-terminated strings and 4-byte `REAL` and `TIME` is approximately $21 + (3 \times 4) + 4 = 37$ bytes before padding. With alignment padding the real figure may be 40 bytes or more, so the array occupies about 200 bytes. Confirm with `SIZEOF`.

---

### Selecting an Array Approach

```mermaid
flowchart TD
    A[Many similar items to store or process?] --> B{Same data type for every item?}
    B -- No --> C[Group fields in a STRUCT, then array of STRUCT]
    B -- Yes --> D{Fixed size known at design time?}
    D -- No --> E[Declare maximum size plus a Count variable]
    D -- Yes --> F[Declare ARRAY with named constant bounds]
    C --> G{Accessed by variable index?}
    E --> G
    F --> G
    G -- Yes --> H[Add bounds check or LIMIT, plus diagnostic flag]
    G -- No --> I[Use constant indexes; compiler checks bounds]
    H --> J{Loop long compared to scan budget?}
    I --> J
    J -- Yes --> K[Process a slice per scan using a retained index]
    J -- No --> L[Process entire array in one scan]
```

---

### Testing Strategies

1. **Boundary indexes:** test the first element, last element, and indexes one below and one above the valid range (with bounds checking enabled in the test build).
2. **Empty and full states** for buffers, queues, and circular logs, including wraparound.
3. **Multi-dimensional mapping:** verify that `[i, j]` maps to the expected linear position, especially when exchanging data with other systems.
4. **Scan time:** measure maximum scan time with the largest array and the worst-case loop path.
5. **Copy integrity:** compare source and destination after block copies, and confirm the byte count with `SIZEOF`.
6. **Concurrent access:** verify that an array being updated in one task and read in another cannot be seen half-updated (use indivisible copy functions or handshakes).
7. **Interface tests:** send a known pattern (for example, element values equal to their indexes) and confirm the receiver sees the same order and index base.
8. **Retention and download:** verify array contents after power cycle, STOP-to-RUN, and program download, according to the retention settings.

---

### Common Pitfalls

- Using an index outside the declared bounds, causing a CPU fault or silent memory corruption.
- Mixing 0-based and 1-based indexing between the PLC, HMI, and external devices.
- Declaring an array too small, then writing the last loop iteration past the end (an off-by-one error).
- Hard-coding the array size in loops instead of using a constant or bound-query function.
- Looping over very large arrays in a single scan and triggering the watchdog.
- Shifting array contents from the start toward the end, which overwrites values before they are copied.
- Using raw memory copy with an incorrect byte count.
- Assuming `BOOL` arrays are bit-packed (or byte-per-element) the same way on every platform.
- Assuming multi-dimensional arrays are stored in the same order on every system when mapping to raw buffers.
- Changing the index variable mid-scan, so one instruction acts on different elements in different places.
- Copying arrays that another task is simultaneously updating without an indivisible copy.
- Forgetting structure padding when computing array sizes or mapping arrays of structures onto communication buffers.
- Relying on default initial values after a retentive restart without checking them.

---

### Best Practices Checklist

- Define array sizes with named constants, and use `LOWER_BOUND`/`UPPER_BOUND` (or the constant) in all loops.
- Validate every variable index against the bounds, and raise a diagnostic when it is out of range.
- Use named array types (`TYPE ... END_TYPE`) for arrays passed to function blocks or shared between modules.
- Use arrays of structures for collections of similar devices instead of parallel arrays of separate fields.
- Document the index base, element meaning, units, and layout for every array on an external interface.
- Spread long loops across several scans, and measure the worst-case scan time.
- Use circular buffers for high-rate logging rather than shifting every element.
- Use indivisible copy instructions or handshakes when arrays are shared across tasks or interfaces.
- Copy the index into a local variable at the start of the scan when it can be changed by other tasks or an HMI.
- Check platform limits (maximum dimensions, maximum size, index types, `BOOL` packing, zero-based restrictions) in the manufacturer's documentation, since they vary by vendor, model, and firmware.

---

**Conclusion**

Arrays provide compact, loop-friendly storage for collections of same-typed data, from sensor histories and lookup tables to recipe sets and device status blocks. Using them well means declaring bounds deliberately, understanding how elements are laid out in memory (including `BOOL` packing, row-major order, and structure padding), protecting every variable index with bounds checks, keeping loops within the scan-time budget, and agreeing on index base and layout whenever data is exchanged with other systems. Because maximum dimensions, size limits, initialization syntax, bounds-check behavior, and block-copy functions differ across vendors and firmware, each design should be validated against the target controller's documentation.

**Related Topics**

- Structures (`STRUCT`) and user-defined data types
- Bit, byte, word, and double word memory units
- Strings and wide strings
- Pointers, references, and indirect addressing
- Block copy, fill, and move instructions (`COP`, `FLL`, `MOVE_BLK`, `BMOV`)
- Circular buffers, queues, and stacks
- Recipe management and data logging
- Indexed and indirect addressing on legacy platforms
- Scan time monitoring and watchdog configuration
- Data exchange mapping for Modbus, OPC UA, and EtherNet/IP