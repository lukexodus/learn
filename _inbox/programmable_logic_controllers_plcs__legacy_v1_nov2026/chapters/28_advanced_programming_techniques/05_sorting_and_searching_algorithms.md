## Sorting and Searching Algorithms


### Overview

**Sorting** arranges the elements of a collection into a defined order (for example, ascending by a numeric key). **Searching** locates an element, or its position, within a collection. In PLC programming, both are performed on **fixed-size arrays** that are statically allocated and processed inside a **cyclic scan**.

Typical control applications include:

- **Recipe and parameter tables:** find a recipe by ID or name.
- **Alarm and event lists:** order by priority or timestamp, and find the oldest unacknowledged entry.
- **Sensor processing:** median filtering (sort a window of samples), outlier rejection, percentile calculation.
- **Calibration and characteristic curves:** locate the table segment that brackets an input value before interpolating.
- **Scheduling and queuing:** pick the job with the earliest deadline or highest priority.
- **Device lists:** locate a device by tag number or network address.
- **Batch and traceability data:** find a record in a ring buffer or log.

PLC-specific constraints shape every algorithm choice:

| Constraint | Consequence |
| --- | --- |
| **Scan time and watchdog** | A long loop in one scan can exceed the watchdog and fault the controller |
| **Determinism** | Worst-case execution time matters more than average time |
| **Static memory** | No dynamic allocation, so algorithms must work in place on fixed arrays |
| **No recursion on many platforms** | Recursive algorithms (classic quicksort, merge sort) are often unavailable or discouraged |
| **Small data sets** | Most PLC tables hold tens to hundreds of elements, where simple algorithms are adequate |
| **Safety and reviewability** | Simple, bounded, easily reviewed code is preferred |

**Key Points**

- Prefer simple algorithms with a **bounded, known worst case**.
- Use **non-recursive** implementations, with a constant upper bound on loop iterations.
- Large operations should be **sliced across scans** (incremental sorting) so that no single scan is overloaded.
- Syntax and runtime behavior vary by vendor. Code here follows CODESYS/TwinCAT-style Structured Text (ST) unless stated. Verify details against the target engineering tool.

---

### Vendor and Standard Support

IEC 61131-3 defines no standard sort or search functions. Support is vendor- and library-specific.

| Platform | Built-in Support | Notes |
| --- | --- | --- |
| CODESYS V3.5 and derived tools | Utility libraries may offer sort helpers; none standard in IEC | Variable-length `ARRAY[*]` as `VAR_IN_OUT` enables generic routines |
| Beckhoff TwinCAT 3 | `Tc2_Utilities` and `Tc3_Utilities` offer some helpers; no general sort in the core IEC library [verify per version] | `ARRAY[*]`, `LOWER_BOUND`, `UPPER_BOUND` available |
| Siemens TIA Portal (S7-1500) | Variable-length arrays; instructions such as `MOVE_BLK` and `FILL_BLK`; no general-purpose sort instruction [verify per firmware] | `Array[*]` as `InOut`; SCL `FOR`, `WHILE`, `CASE` |
| Rockwell Studio 5000 Logix | `FSC` (file search and compare), `SIZE`, `COP`, `FLL`, `ESRT` (Sort), `AVE`, `STD`, `SRT` (Sort) instructions on arrays [verify per controller family and firmware] | `SRT` sorts a one-dimensional array in ascending order in place; Add-On Instructions may wrap custom sorts |
| Mitsubishi MELSEC | Data instructions such as `SORT`/`DSORT` and data search instructions on word-device blocks [verify per series] | Operates on word-device ranges |
| Omron | Data-search and sort-type instructions on DM ranges, series dependent [verify per series] | Syntax varies by series |

When a built-in instruction exists, evaluate it first, since it is typically optimized, but check its documented limits (maximum element count, data types, scan-time behavior, whether it executes over several scans).

---

### Complexity Fundamentals

#### Asymptotic Notation

Algorithm cost is described using Big-O notation, where $n$ is the number of elements:

| Complexity | Name | Doubling $n$ approximately… |
| --- | --- | --- |
| $O(1)$ | Constant | Leaves the cost unchanged |
| $O(\log n)$ | Logarithmic | Adds a fixed step |
| $O(n)$ | Linear | Doubles the cost |
| $O(n \log n)$ | Linearithmic | Slightly more than doubles |
| $O(n^2)$ | Quadratic | Quadruples the cost |

For $n = 100$, a quadratic algorithm performs on the order of $10^4$ basic operations, while an $n \log_2 n$ algorithm performs about 700.

#### Comparisons and Swaps

Cost in PLCs is dominated by two operations: **comparisons** and **element moves (swaps)**. For structure elements, a swap copies the whole structure, so sorting by an **index array** (sorting references to rows rather than moving the rows) can be much cheaper.

#### Scan-Time Budget Estimate

For an algorithm performing $C$ comparisons and $S$ swaps per scan:

$$T_{sort} \approx C \cdot t_{cmp} + S \cdot t_{swap}$$

where $t_{cmp}$ and $t_{swap}$ are per-operation times on the target CPU. Because these values depend on the controller, data type, and compiler, measure them on the target [Inference; benchmark on target hardware].

#### Stability and In-Place Behavior

| Property | Meaning | Why It Matters in PLC Code |
| --- | --- | --- |
| **In-place** | Needs only $O(1)$ extra memory | Static memory budgets |
| **Stable** | Equal keys keep their original relative order | Sort alarms by priority while preserving time order |
| **Adaptive** | Faster on nearly sorted data | Tables that change little between scans |
| **Online** | Can accept new elements as they arrive | Insert into a sorted list as events occur |

#### Algorithm Comparison

| Algorithm | Best | Average | Worst | Extra Memory | Stable | Recursion Needed | PLC Suitability |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Bubble sort | $O(n)$ | $O(n^2)$ | $O(n^2)$ | $O(1)$ | Yes | No | Small $n$, simple, easy to slice |
| Selection sort | $O(n^2)$ | $O(n^2)$ | $O(n^2)$ | $O(1)$ | No (typical form) | No | Few swaps, predictable timing |
| Insertion sort | $O(n)$ | $O(n^2)$ | $O(n^2)$ | $O(1)$ | Yes | No | Best general choice for small or nearly sorted data |
| Shell sort | $O(n \log n)$ | depends on gap sequence | $O(n^2)$ worst for simple gaps | $O(1)$ | No | No | Moderate $n$ without recursion |
| Heap sort | $O(n \log n)$ | $O(n \log n)$ | $O(n \log n)$ | $O(1)$ | No | No | Good bounded worst case |
| Quicksort (iterative) | $O(n \log n)$ | $O(n \log n)$ | $O(n^2)$ | $O(\log n)$ stack | No | Explicit stack needed | Fast on average, unbounded worst case with poor pivots |
| Merge sort (bottom-up) | $O(n \log n)$ | $O(n \log n)$ | $O(n \log n)$ | $O(n)$ | Yes | No (bottom-up) | Needs a second array |
| Counting sort | $O(n + k)$ | $O(n + k)$ | $O(n + k)$ | $O(k)$ | Yes | No | Small integer key range |

---

### Sorting Algorithms

The examples operate on a one-dimensional `REAL` array using a variable-length `VAR_IN_OUT` parameter, which makes each routine reusable for any array size.

#### Bubble Sort

Repeatedly compares adjacent elements and swaps them if they are out of order. After each pass, the largest remaining element has "bubbled" to its final position.

```pascal
FUNCTION F_BubbleSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR
    nLow, nHigh : DINT;
    i, j        : DINT;
    rTemp       : REAL;
    bSwapped    : BOOL;
END_VAR

nLow  := LOWER_BOUND(aData, 1);
nHigh := UPPER_BOUND(aData, 1);

IF nHigh <= nLow THEN
    F_BubbleSort := TRUE;      // zero or one element: already sorted
    RETURN;
END_IF

FOR i := nHigh TO nLow + 1 BY -1 DO
    bSwapped := FALSE;
    FOR j := nLow TO i - 1 DO
        IF aData[j] > aData[j + 1] THEN
            rTemp        := aData[j];
            aData[j]     := aData[j + 1];
            aData[j + 1] := rTemp;
            bSwapped     := TRUE;
        END_IF
    END_FOR
    IF NOT bSwapped THEN
        EXIT;                  // no swaps in a full pass: sorted
    END_IF
END_FOR

F_BubbleSort := TRUE;
```

- Worst-case comparisons: $\frac{n(n-1)}{2}$.
- The early-exit flag makes it $O(n)$ on already sorted data.
- Use **signed** loop variables (`DINT`) because the outer loop counts downward.

#### Selection Sort

Finds the minimum of the unsorted portion and places it at the front. The number of swaps is at most $n - 1$, which is helpful when moving elements is expensive.

```pascal
FUNCTION F_SelectionSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR
    nLow, nHigh : DINT;
    i, j, nMin  : DINT;
    rTemp       : REAL;
END_VAR

nLow  := LOWER_BOUND(aData, 1);
nHigh := UPPER_BOUND(aData, 1);

FOR i := nLow TO nHigh - 1 DO
    nMin := i;
    FOR j := i + 1 TO nHigh DO
        IF aData[j] < aData[nMin] THEN
            nMin := j;
        END_IF
    END_FOR
    IF nMin <> i THEN
        rTemp        := aData[i];
        aData[i]     := aData[nMin];
        aData[nMin]  := rTemp;
    END_IF
END_FOR

F_SelectionSort := TRUE;
```

Its running time is the same regardless of input order, which gives **predictable scan-time cost**.

#### Insertion Sort

Builds the sorted region one element at a time, shifting larger elements to the right to open a slot. It is efficient for small arrays, nearly sorted arrays, and incremental insertion.

```pascal
FUNCTION F_InsertionSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR
    nLow, nHigh : DINT;
    i, j        : DINT;
    rKey        : REAL;
END_VAR

nLow  := LOWER_BOUND(aData, 1);
nHigh := UPPER_BOUND(aData, 1);

FOR i := nLow + 1 TO nHigh DO
    rKey := aData[i];
    j    := i - 1;
    WHILE j >= nLow DO
        IF aData[j] > rKey THEN
            aData[j + 1] := aData[j];
            j := j - 1;
        ELSE
            EXIT;
        END_IF
    END_WHILE
    aData[j + 1] := rKey;
END_FOR

F_InsertionSort := TRUE;
```

The inner `WHILE` is bounded because `j` strictly decreases and is limited by `nLow`. The loop condition is checked before indexing, which avoids reading `aData[nLow - 1]`. Some compilers do not short-circuit boolean expressions, so writing the bound check and the comparison in separate statements, as above, is the portable form.

**Insertion into an already sorted array** (online insertion, for example a sorted event list):

```pascal
// Insert rNew into aSorted[1..nCount]; array capacity is nCapacity
// Returns FALSE if the array is full
IF nCount >= nCapacity THEN
    bOk := FALSE;
ELSE
    j := nCount;
    WHILE j >= 1 DO
        IF aSorted[j] > rNew THEN
            aSorted[j + 1] := aSorted[j];
            j := j - 1;
        ELSE
            EXIT;
        END_IF
    END_WHILE
    aSorted[j + 1] := rNew;
    nCount := nCount + 1;
    bOk := TRUE;
END_IF
```

#### Shell Sort

Generalizes insertion sort by comparing elements separated by a **gap** that shrinks to 1. It reduces long-distance disorder early.

```pascal
FUNCTION F_ShellSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR
    nLow, nHigh, nCount : DINT;
    nGap, i, j          : DINT;
    rKey                : REAL;
END_VAR

nLow   := LOWER_BOUND(aData, 1);
nHigh  := UPPER_BOUND(aData, 1);
nCount := nHigh - nLow + 1;

nGap := nCount / 2;
WHILE nGap > 0 DO
    FOR i := nLow + nGap TO nHigh DO
        rKey := aData[i];
        j    := i;
        WHILE j - nGap >= nLow DO
            IF aData[j - nGap] > rKey THEN
                aData[j] := aData[j - nGap];
                j := j - nGap;
            ELSE
                EXIT;
            END_IF
        END_WHILE
        aData[j] := rKey;
    END_FOR
    nGap := nGap / 2;
END_WHILE

F_ShellSort := TRUE;
```

With the simple halving gap sequence shown, the worst case is $O(n^2)$. Other gap sequences give better bounds [Inference; sequence-dependent]. Execution time is data-dependent, so measure typical and worst data on the target.

#### Heap Sort

Builds a max-heap in the array, then repeatedly swaps the maximum to the end and restores the heap. It offers an $O(n \log n)$ worst case, in place, without recursion when the sift-down is written as a loop.

```pascal
FUNCTION F_HeapSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR
    nLow, nCount   : DINT;
    nStart, nEnd   : DINT;
    nRoot, nChild  : DINT;
    rTemp          : REAL;
    bDone          : BOOL;
END_VAR

nLow   := LOWER_BOUND(aData, 1);
nCount := UPPER_BOUND(aData, 1) - nLow + 1;
IF nCount < 2 THEN
    F_HeapSort := TRUE;
    RETURN;
END_IF

// Heap element k (0-based) is stored at aData[nLow + k]
// Phase 1: build max-heap
FOR nStart := (nCount - 2) / 2 TO 0 BY -1 DO
    nRoot := nStart;
    bDone := FALSE;
    WHILE NOT bDone DO
        nChild := 2 * nRoot + 1;
        IF nChild >= nCount THEN
            bDone := TRUE;
        ELSE
            IF nChild + 1 < nCount THEN
                IF aData[nLow + nChild + 1] > aData[nLow + nChild] THEN
                    nChild := nChild + 1;
                END_IF
            END_IF
            IF aData[nLow + nRoot] < aData[nLow + nChild] THEN
                rTemp                 := aData[nLow + nRoot];
                aData[nLow + nRoot]   := aData[nLow + nChild];
                aData[nLow + nChild]  := rTemp;
                nRoot := nChild;
            ELSE
                bDone := TRUE;
            END_IF
        END_IF
    END_WHILE
END_FOR

// Phase 2: repeatedly move the maximum to the end and re-heapify the remainder
FOR nEnd := nCount - 1 TO 1 BY -1 DO
    rTemp              := aData[nLow];
    aData[nLow]        := aData[nLow + nEnd];
    aData[nLow + nEnd] := rTemp;

    nRoot := 0;
    bDone := FALSE;
    WHILE NOT bDone DO
        nChild := 2 * nRoot + 1;
        IF nChild >= nEnd THEN
            bDone := TRUE;
        ELSE
            IF nChild + 1 < nEnd THEN
                IF aData[nLow + nChild + 1] > aData[nLow + nChild] THEN
                    nChild := nChild + 1;
                END_IF
            END_IF
            IF aData[nLow + nRoot] < aData[nLow + nChild] THEN
                rTemp                 := aData[nLow + nRoot];
                aData[nLow + nRoot]   := aData[nLow + nChild];
                aData[nLow + nChild]  := rTemp;
                nRoot := nChild;
            ELSE
                bDone := TRUE;
            END_IF
        END_IF
    END_WHILE
END_FOR

F_HeapSort := TRUE;
```

The element at heap position $k$ has children at positions $2k + 1$ and $2k + 2$. Each `WHILE` loop terminates because `nRoot` strictly increases, and each descends at most $\lfloor \log_2 n \rfloor$ levels.

#### Quicksort (Iterative with an Explicit Stack)

Partitions around a pivot, then processes the sub-ranges. Recursion is replaced by a small stack of range bounds. Always push the **larger** partition and process the **smaller** one first so the stack depth stays at most $\lceil \log_2 n \rceil$.

```pascal
FUNCTION F_QuickSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR CONSTANT
    STACK_SIZE : DINT := 64;     // enough for any practical array when the smaller side is processed first
END_VAR
VAR
    aStackLo, aStackHi : ARRAY[0..63] OF DINT;
    nTop               : DINT;
    nLo, nHi           : DINT;
    i, j, nMid         : DINT;
    rPivot, rTemp      : REAL;
END_VAR

nLo := LOWER_BOUND(aData, 1);
nHi := UPPER_BOUND(aData, 1);
IF nHi <= nLo THEN
    F_QuickSort := TRUE;
    RETURN;
END_IF

nTop := 0;
aStackLo[0] := nLo;
aStackHi[0] := nHi;

WHILE nTop >= 0 DO
    nLo := aStackLo[nTop];
    nHi := aStackHi[nTop];
    nTop := nTop - 1;

    WHILE nLo < nHi DO
        // Median element as pivot value (reduces worst case on sorted input)
        nMid   := nLo + (nHi - nLo) / 2;
        rPivot := aData[nMid];
        i := nLo;
        j := nHi;

        // Hoare-style partition
        WHILE i <= j DO
            WHILE aData[i] < rPivot DO i := i + 1; END_WHILE
            WHILE aData[j] > rPivot DO j := j - 1; END_WHILE
            IF i <= j THEN
                rTemp    := aData[i];
                aData[i] := aData[j];
                aData[j] := rTemp;
                i := i + 1;
                j := j - 1;
            END_IF
        END_WHILE

        // Sub-ranges are [nLo..j] and [i..nHi]: push the larger, iterate on the smaller
        IF (j - nLo) < (nHi - i) THEN
            IF i < nHi THEN
                nTop := nTop + 1;
                aStackLo[nTop] := i;
                aStackHi[nTop] := nHi;
            END_IF
            nHi := j;
        ELSE
            IF nLo < j THEN
                nTop := nTop + 1;
                aStackLo[nTop] := nLo;
                aStackHi[nTop] := j;
            END_IF
            nLo := i;
        END_IF
    END_WHILE
END_WHILE

F_QuickSort := TRUE;
```

With this smaller-side-first rule the explicit stack depth is bounded by about $\log_2 n$, so a stack of 64 entries is far more than needed for any array. Quicksort has an $O(n^2)$ worst case on adversarial inputs, which makes it a poorer fit than heap sort when a hard worst-case time bound is required. The inner `WHILE` scans rely on the pivot value being present in the range, which acts as a sentinel and stops them inside the bounds. This holds with the Hoare-style partition shown, but any modification to the partition logic should be re-verified with boundary tests.

#### Bottom-Up Merge Sort

Merges runs of width 1, 2, 4, … using a second array of the same size, without recursion. It is stable and has an $O(n \log n)$ worst case.

```pascal
FUNCTION F_MergeSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
    aTemp : ARRAY[*] OF REAL;      // caller supplies a work array of at least the same size
END_VAR
VAR
    nLow, nCount           : DINT;
    nWidth, nLeft          : DINT;
    nMid, nRight           : DINT;
    nA, nB, nOut, k        : DINT;
    nTempLow               : DINT;
END_VAR

nLow     := LOWER_BOUND(aData, 1);
nTempLow := LOWER_BOUND(aTemp, 1);
nCount   := UPPER_BOUND(aData, 1) - nLow + 1;

IF (UPPER_BOUND(aTemp, 1) - nTempLow + 1) < nCount THEN
    F_MergeSort := FALSE;          // work array too small
    RETURN;
END_IF

nWidth := 1;
WHILE nWidth < nCount DO
    nLeft := 0;
    WHILE nLeft < nCount DO
        nMid   := MIN(nLeft + nWidth, nCount);
        nRight := MIN(nLeft + 2 * nWidth, nCount);
        nA := nLeft;
        nB := nMid;
        nOut := nLeft;
        WHILE nOut < nRight DO
            IF nA < nMid AND_THEN nB >= nRight THEN
                aTemp[nTempLow + nOut] := aData[nLow + nA];
                nA := nA + 1;
            ELSIF nA >= nMid THEN
                aTemp[nTempLow + nOut] := aData[nLow + nB];
                nB := nB + 1;
            ELSIF aData[nLow + nA] <= aData[nLow + nB] THEN
                aTemp[nTempLow + nOut] := aData[nLow + nA];
                nA := nA + 1;
            ELSE
                aTemp[nTempLow + nOut] := aData[nLow + nB];
                nB := nB + 1;
            END_IF
            nOut := nOut + 1;
        END_WHILE
        nLeft := nLeft + 2 * nWidth;
    END_WHILE
    FOR k := 0 TO nCount - 1 DO
        aData[nLow + k] := aTemp[nTempLow + k];
    END_FOR
    nWidth := nWidth * 2;
END_WHILE

F_MergeSort := TRUE;
```

> The operator `AND_THEN` is a short-circuit extension offered by some tools. It is **not** part of IEC 61131-3. If unavailable, replace the first branch with nested `IF` statements so that `aData[nLow + nB]` is never read when `nB >= nRight`: first test `nA < nMid`, and inside that branch test `nB >= nRight` [verify per tool].

Comparing with `<=` when taking from the left run keeps equal keys in their original order, which makes the sort stable.

#### Counting Sort (Small Integer Key Range)

When keys are integers in a small known range $[0, k)$, counting sort runs in $O(n + k)$ with no comparisons. This suits priority levels, status codes, or histogram bins.

```pascal
FUNCTION F_CountingSort : BOOL
VAR_IN_OUT
    aData : ARRAY[*] OF USINT;     // values must be 0..MAX_KEY
END_VAR
VAR CONSTANT
    MAX_KEY : USINT := 15;
END_VAR
VAR
    aCount        : ARRAY[0..15] OF UDINT;
    nLow, nHigh   : DINT;
    i, nPos       : DINT;
    nKey          : USINT;
    nRepeat       : UDINT;
END_VAR

nLow  := LOWER_BOUND(aData, 1);
nHigh := UPPER_BOUND(aData, 1);

FOR i := 0 TO 15 DO aCount[i] := 0; END_FOR

FOR i := nLow TO nHigh DO
    IF aData[i] > MAX_KEY THEN
        F_CountingSort := FALSE;      // key out of range: refuse
        RETURN;
    END_IF
    aCount[aData[i]] := aCount[aData[i]] + 1;
END_FOR

nPos := nLow;
FOR nKey := 0 TO MAX_KEY DO
    nRepeat := aCount[nKey];
    WHILE nRepeat > 0 DO
        aData[nPos] := nKey;
        nPos := nPos + 1;
        nRepeat := nRepeat - 1;
    END_WHILE
END_FOR

F_CountingSort := TRUE;
```

The first pass validates every key before any data is overwritten only partially: because the validation and the counting happen in one pass, an out-of-range element found late leaves `aData` unmodified, since writes occur only in the second phase.

#### Choosing a Sorting Algorithm

```mermaid
flowchart TD
    A[Need to sort an array] --> B{Platform has a built-in sort?}
    B -- Yes --> C[Use the instruction after checking limits and scan-time behavior]
    B -- No --> D{Integer keys in a small range?}
    D -- Yes --> E[Counting sort]
    D -- No --> F{n small, under about 30, or nearly sorted?}
    F -- Yes --> G[Insertion sort]
    F -- No --> H{Hard worst-case time required?}
    H -- Yes --> I[Heap sort, or bottom-up merge sort if stability and extra memory are acceptable]
    H -- No --> J[Shell sort or iterative quicksort]
    G --> K{Sort exceeds scan-time budget?}
    I --> K
    J --> K
    E --> K
    C --> K
    K -- Yes --> L[Slice the work across scans]
    K -- No --> M[Run in one scan]
```

---

### Sorting Structures and Index Arrays

#### Sorting Rows by a Key Member

Sorting arrays of structures by moving whole rows copies every member, including timers and strings. Rows with timers or edge detectors should not be physically reordered, because copying a timer instance also copies its internal state.

Instead, sort an **index array** that holds row numbers, and leave the data in place:

```pascal
TYPE ST_Job :
STRUCT
    sName     : STRING(30);
    nPriority : UINT;
    tDeadline : TIME;
    bActive   : BOOL;
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    JOB_COUNT : UINT := 20;
END_VAR
VAR
    aJobs  : ARRAY[1..20] OF ST_Job;
    aOrder : ARRAY[1..20] OF UINT;     // aOrder[k] = row number of the k-th job in sorted order
END_VAR
```

```pascal
// Initialize order: identity mapping
FOR i := 1 TO JOB_COUNT DO
    aOrder[i] := i;
END_FOR

// Insertion sort of aOrder by aJobs[...].nPriority, descending (highest priority first)
FOR i := 2 TO JOB_COUNT DO
    nKeyRow := aOrder[i];
    j := i - 1;
    WHILE j >= 1 DO
        IF aJobs[aOrder[j]].nPriority < aJobs[nKeyRow].nPriority THEN
            aOrder[j + 1] := aOrder[j];
            j := j - 1;
        ELSE
            EXIT;
        END_IF
    END_WHILE
    aOrder[j + 1] := nKeyRow;
END_FOR

// Processing in sorted order
FOR k := 1 TO JOB_COUNT DO
    // generic logic using aJobs[aOrder[k]]
END_FOR
```

Here `i`, `j`, `k` are signed (`DINT`), so `j` can reach 0 without wrapping. Because insertion sort is **stable**, jobs with equal priority keep their original relative order.

| Approach | Swap Cost | Row Timers Safe? | Data Order Changes? |
| --- | --- | --- | --- |
| Sort rows in place | High (full structure copy) | No | Yes |
| Sort an index array | Low (one integer per move) | Yes | No |
| Sort a copy of rows into a second table | High, plus memory | Yes (copy only configuration data) | Copy only |

#### Multi-Key Sorting

Compare keys in priority order inside a single comparison function:

```pascal
// FUNCTION F_JobBefore : BOOL    (TRUE when job A should come before job B)
// VAR_IN_OUT: stA, stB : ST_Job;
IF stA.nPriority <> stB.nPriority THEN
    F_JobBefore := stA.nPriority > stB.nPriority;      // higher priority first
ELSE
    F_JobBefore := stA.tDeadline < stB.tDeadline;      // earlier deadline first
END_IF
```

Isolating the ordering rule in one function lets the same sort routine serve different orderings.

---

### Time-Sliced (Incremental) Sorting

A full sort of a large array can exceed the scan-time budget. **Incremental** sorting spreads the work across many scans by executing a fixed number of comparison steps per scan and saving the algorithm state between scans.

#### Incremental Bubble Pass (One Pass per Scan)

```pascal
FUNCTION_BLOCK FB_IncrementalSort
VAR_INPUT
    bStart : BOOL;
END_VAR
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR_OUTPUT
    bBusy : BOOL;
    bDone : BOOL;
END_VAR
VAR
    rtStart  : R_TRIG;
    nLow     : DINT;
    nHigh    : DINT;
    nLimit   : DINT;
    nIdx     : DINT;
    bSwapped : BOOL;
    rTemp    : REAL;
END_VAR
```

```pascal
rtStart(CLK := bStart);

IF rtStart.Q AND NOT bBusy THEN
    nLow     := LOWER_BOUND(aData, 1);
    nHigh    := UPPER_BOUND(aData, 1);
    nLimit   := nHigh;
    nIdx     := nLow;
    bSwapped := FALSE;
    bBusy    := (nHigh > nLow);
    bDone    := NOT bBusy;
END_IF

IF bBusy THEN
    // Process a fixed batch of comparisons for this scan
    FOR nStep := 1 TO 25 DO
        IF nIdx < nLimit THEN
            IF aData[nIdx] > aData[nIdx + 1] THEN
                rTemp          := aData[nIdx];
                aData[nIdx]    := aData[nIdx + 1];
                aData[nIdx + 1] := rTemp;
                bSwapped := TRUE;
            END_IF
            nIdx := nIdx + 1;
        ELSE
            // End of a pass
            nLimit := nLimit - 1;
            IF NOT bSwapped OR nLimit <= nLow THEN
                bBusy := FALSE;
                bDone := TRUE;
                EXIT;
            END_IF
            nIdx     := nLow;
            bSwapped := FALSE;
        END_IF
    END_FOR
END_IF
```

(`nStep` is a local `DINT` declared in the `VAR` block.)

Key design points for incremental sorting:

- **Consistency:** while the sort is running, the array is in a partially sorted state. Consumers must not read it as sorted until `bDone` is `TRUE`, or must sort a **working copy** and swap the result in when complete.
- **Concurrent modification:** if the source data change during the sort, restart the sort or sort a snapshot.
- **Bounded cost:** the fixed batch size gives a predictable maximum cost per scan, set to fit the scan-time budget.
- **Latency:** completion takes roughly $\lceil C_{total} / C_{batch} \rceil$ scans, where $C_{total}$ is the total comparisons required and $C_{batch}$ is the comparisons per scan. For bubble sort, $C_{total}$ can reach $\frac{n(n-1)}{2}$.

| Strategy | Per-Scan Cost | Time to Complete | Typical Use |
| --- | --- | --- | --- |
| Full sort in one scan | High | One scan | Small $n$, infrequent |
| Fixed comparisons per scan | Constant | Many scans | Large tables, background sort |
| Sort on change request only | Zero when idle | Many scans after change | Alarm lists, recipe lists |
| Insert-only maintenance | $O(n)$ per insertion | Immediate | Event lists built incrementally |

---

### Searching Algorithms

#### Linear Search

Scans elements from the start until the target is found or the end is reached. It works on **unsorted** data and has $O(n)$ worst-case cost.

```pascal
FUNCTION F_LinearSearch : DINT           // returns the index, or -1 if not found
VAR_INPUT
    rTarget : REAL;
END_VAR
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;
END_VAR
VAR
    i : DINT;
END_VAR

F_LinearSearch := -1;
FOR i := LOWER_BOUND(aData, 1) TO UPPER_BOUND(aData, 1) DO
    IF aData[i] = rTarget THEN
        F_LinearSearch := i;
        RETURN;
    END_IF
END_FOR
```

Returning `-1` for "not found" is safe only when valid indexes cannot be negative. If the array's lower bound can be negative, return a separate `BOOL` found flag and an index output.

**Floating-point equality caution:** comparing `REAL` values with `=` is unreliable after arithmetic. Search for a value within a tolerance instead:

```pascal
IF ABS(aData[i] - rTarget) <= rTolerance THEN
```

#### Searching Structures by Key

```pascal
FUNCTION F_FindDeviceByTag : DINT          // returns the row index, or -1
VAR_INPUT
    sTag : STRING(20);
END_VAR
VAR_IN_OUT
    aDevices : ARRAY[*] OF ST_Device;
END_VAR
VAR
    i : DINT;
END_VAR

F_FindDeviceByTag := -1;
FOR i := LOWER_BOUND(aDevices, 1) TO UPPER_BOUND(aDevices, 1) DO
    IF aDevices[i].sTag = sTag THEN
        F_FindDeviceByTag := i;
        RETURN;
    END_IF
END_FOR
```

String comparison cost grows with string length, so for large tables or frequent lookups search by a numeric ID key instead.

#### Linear Search with a Sentinel

A sentinel placed after the last element removes the end-of-array check from the inner loop. This requires **one spare element** beyond the logical end and is rarely worth the added complexity in PLC code. A plain bounded `FOR` loop is clearer and safer [Inference; benefit depends on the compiler and target].

#### Binary Search

Requires data **sorted in the order the search assumes**. It repeatedly halves the interval, giving $O(\log_2 n)$ comparisons. The maximum number of comparisons for $n$ elements is:

$$C_{max} = \lfloor \log_2 n \rfloor + 1$$

For example, $n = 1000$ needs at most 10 comparisons, versus up to 1000 for a linear search.

```pascal
FUNCTION F_BinarySearch : DINT            // index of the match, or -1 if not found
VAR_INPUT
    rTarget : REAL;
END_VAR
VAR_IN_OUT
    aData : ARRAY[*] OF REAL;             // must be sorted ascending
END_VAR
VAR
    nLo, nHi, nMid : DINT;
END_VAR

F_BinarySearch := -1;
nLo := LOWER_BOUND(aData, 1);
nHi := UPPER_BOUND(aData, 1);

WHILE nLo <= nHi DO
    nMid := nLo + (nHi - nLo) / 2;        // avoids overflow of (nLo + nHi)
    IF aData[nMid] = rTarget THEN
        F_BinarySearch := nMid;
        RETURN;
    ELSIF aData[nMid] < rTarget THEN
        nLo := nMid + 1;
    ELSE
        nHi := nMid - 1;
    END_IF
END_WHILE
```

- Use `DINT` (signed) for `nLo`, `nHi`, and `nMid`. With unsigned types, `nHi := nMid - 1` can wrap when `nMid` is 0.
- The loop terminates because the interval $[nLo, nHi]$ strictly shrinks each pass, which gives a bounded worst-case time with no risk of an infinite loop.
- The data **must** be sorted in the same order and with the same comparison rule that the search uses. Searching an unsorted or differently sorted array returns wrong results without any error.

#### Binary Search Variants: Lower Bound

Finding the **first element not less than** the target is the basis of range queries and bracketing for interpolation:

```pascal
// Returns the first index i where aData[i] >= rTarget, or UPPER_BOUND + 1 if none
nLo := LOWER_BOUND(aData, 1);
nHi := UPPER_BOUND(aData, 1) + 1;          // exclusive upper limit
WHILE nLo < nHi DO
    nMid := nLo + (nHi - nLo) / 2;
    IF aData[nMid] < rTarget THEN
        nLo := nMid + 1;
    ELSE
        nHi := nMid;
    END_IF
END_WHILE
F_LowerBound := nLo;
```

When duplicates exist, this variant returns the **first** matching position, which a plain binary search does not guarantee.

#### Interpolation Search

For uniformly distributed numeric keys, estimates the likely position by linear interpolation, with $O(\log \log n)$ average cost. Its worst case is $O(n)$ on skewed data, and it needs division on every step, so a hard-bounded binary search is generally preferred in control code [Inference; data-dependent].

#### Bracket Search for Calibration Tables

Locating the segment that brackets an input is a lower-bound search followed by interpolation, as used in lookup-table scaling:

```pascal
// aCal : sorted ascending by rInput, nCount >= 2
// Find i such that aCal[i].rInput <= rX < aCal[i+1].rInput
nLo := LOWER_BOUND(aCal, 1);
nHi := UPPER_BOUND(aCal, 1) - 1;
WHILE nLo < nHi DO
    nMid := nLo + (nHi - nLo + 1) / 2;     // upper middle so the loop makes progress
    IF aCal[nMid].rInput <= rX THEN
        nLo := nMid;
    ELSE
        nHi := nMid - 1;
    END_IF
END_WHILE
// nLo is the segment index (after clamping rX to the table range)
```

Using the **upper** middle in this form prevents an infinite loop when `nLo` and `nHi` are adjacent. Clamp `rX` to the table range before searching, as shown in the lookup-table interpolation pattern.

#### Search Strategy Comparison

| Method | Requires Sorted Data | Worst Case | Extra Memory | Best For |
| --- | --- | --- | --- | --- |
| Linear search | No | $O(n)$ | $O(1)$ | Small tables, unsorted data, one-off lookups |
| Linear search with early exit | No | $O(n)$ | $O(1)$ | Most frequent items kept at the front |
| Binary search | Yes | $O(\log n)$ | $O(1)$ | Large sorted tables, frequent lookups |
| Lower-bound search | Yes | $O(\log n)$ | $O(1)$ | Range queries, interpolation brackets |
| Interpolation search | Yes, uniform | $O(n)$ | $O(1)$ | Uniform numeric keys [data-dependent] |
| Direct index (key is the index) | No | $O(1)$ | Table sized to key range | ID is a small integer |
| Hash index | No | $O(1)$ average | Hash table | Large tables with string or sparse keys |
| Cached last result | No | $O(1)$ on hit | One index | Repeated lookups of the same key |

#### Direct Indexing and Hashing

When keys are small integers (device numbers 1 to 200), using the key **as the array subscript** avoids searching entirely:

```pascal
IF nDeviceNo >= 1 AND nDeviceNo <= DEVICE_COUNT THEN
    aDevices[nDeviceNo].bCmd := TRUE;
END_IF
```

For sparse or string keys, a small **fixed-size hash table** with chaining or open addressing offers $O(1)$ average lookups. A simple example computes a bucket from a string:

```pascal
// FUNCTION F_HashTag : UINT
// VAR_INPUT: sTag : STRING(20);   Table size must be a constant, for example 64
nHash := 5381;                                // UDINT, djb2-style hash
FOR i := 1 TO LEN(sTag) DO
    nHash := (nHash * 33) + BYTE_TO_UDINT(sTag[i]);   // wraps on UDINT overflow [verify overflow behavior per tool]
END_FOR
F_HashTag := UDINT_TO_UINT(nHash MOD 64);
```

Collision handling is required (probe the next slot, or keep a linked list of row indexes in a parallel array). Hash code adds complexity and is justified only when tables are large and lookups are frequent. Unsigned overflow behavior and string indexing syntax vary by tool, so verify them on the target.

---

### Complete Worked Example: Median Filter and Alarm Ordering

The example combines the two ideas: a **median filter** that sorts a small sample window every scan to reject outliers, and an **alarm list** kept sorted by priority and searched by ID.

**Example**

**1. Median filter (insertion sort on a copy)**

```pascal
FUNCTION_BLOCK FB_MedianFilter
VAR_INPUT
    rIn : REAL;
END_VAR
VAR_OUTPUT
    rMedian : REAL;
END_VAR
VAR CONSTANT
    WINDOW : DINT := 7;                      // odd window size
END_VAR
VAR
    aHistory : ARRAY[0..6] OF REAL;          // ring buffer of the last 7 samples
    aSorted  : ARRAY[0..6] OF REAL;          // working copy, sorted each call
    nHead    : DINT;
    nFilled  : DINT;
    i, j     : DINT;
    rKey     : REAL;
END_VAR
```

```pascal
// Store the new sample in the ring buffer
aHistory[nHead] := rIn;
nHead := (nHead + 1) MOD WINDOW;
IF nFilled < WINDOW THEN
    nFilled := nFilled + 1;
END_IF

// Copy the valid samples into the working array
FOR i := 0 TO nFilled - 1 DO
    aSorted[i] := aHistory[i];
END_FOR

// Insertion sort of the working copy (n is at most 7)
FOR i := 1 TO nFilled - 1 DO
    rKey := aSorted[i];
    j := i - 1;
    WHILE j >= 0 DO
        IF aSorted[j] > rKey THEN
            aSorted[j + 1] := aSorted[j];
            j := j - 1;
        ELSE
            EXIT;
        END_IF
    END_WHILE
    aSorted[j + 1] := rKey;
END_FOR

// Median is the middle element of the sorted samples
rMedian := aSorted[nFilled / 2];
```

Until the window fills, the middle element of the available samples is used. For an even number of available samples, the code takes the upper middle sample, which is acceptable for a startup transient. Because the ring buffer stores samples in storage order rather than time order, the copy into `aSorted` need not preserve age, since the median ignores order.

With a window of 7, the insertion sort performs at most 21 comparisons per call, which is a small, constant cost per scan.

**2. Alarm list ordered by priority and searched by ID**

```pascal
TYPE ST_AlarmEntry :
STRUCT
    nId       : UINT;
    nPriority : UINT;       // higher number = more urgent
    bActive   : BOOL;
    dtRaised  : DT;
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    ALARM_MAX : DINT := 8;
END_VAR
VAR
    aAlarms : ARRAY[1..8] OF ST_AlarmEntry;   // kept sorted by nId ascending for binary search
    aOrder  : ARRAY[1..8] OF DINT;            // display order, highest priority first
    nCount  : DINT := 6;
END_VAR
```

```pascal
// Display ordering: insertion sort of aOrder by priority descending (stable)
FOR i := 1 TO nCount DO
    aOrder[i] := i;
END_FOR
FOR i := 2 TO nCount DO
    nKeyRow := aOrder[i];
    j := i - 1;
    WHILE j >= 1 DO
        IF aAlarms[aOrder[j]].nPriority < aAlarms[nKeyRow].nPriority THEN
            aOrder[j + 1] := aOrder[j];
            j := j - 1;
        ELSE
            EXIT;
        END_IF
    END_WHILE
    aOrder[j + 1] := nKeyRow;
END_FOR

// Lookup by ID using binary search over aAlarms[1..nCount] (sorted by nId)
nLo := 1;
nHi := nCount;
nFound := -1;
WHILE nLo <= nHi DO
    nMid := nLo + (nHi - nLo) / 2;
    IF aAlarms[nMid].nId = nSearchId THEN
        nFound := nMid;
        EXIT;
    ELSIF aAlarms[nMid].nId < nSearchId THEN
        nLo := nMid + 1;
    ELSE
        nHi := nMid - 1;
    END_IF
END_WHILE
```

**Output**

Median filter with window 7, fed the sequence 10.0, 10.1, 9.9, 55.0 (spike), 10.0, 10.2, 9.8:

| Samples in window | Sorted working copy | `rMedian` |
| --- | --- | --- |
| 10.0 | 10.0 | 10.0 |
| 10.0, 10.1 | 10.0, 10.1 | 10.1 (upper middle) |
| 10.0, 10.1, 9.9 | 9.9, 10.0, 10.1 | 10.0 |
| 10.0, 10.1, 9.9, 55.0 | 9.9, 10.0, 10.1, 55.0 | 10.1 |
| 10.0, 10.1, 9.9, 55.0, 10.0 | 9.9, 10.0, 10.0, 10.1, 55.0 | 10.0 |
| … 6 samples | 9.9, 10.0, 10.0, 10.1, 10.2, 55.0 | 10.1 |
| All 7 samples | 9.8, 9.9, 10.0, 10.0, 10.1, 10.2, 55.0 | 10.0 |

The 55.0 spike never becomes the median, so it does not reach the output.

Alarm ordering for alarms `{Id 3, Pri 1}`, `{Id 7, Pri 3}`, `{Id 9, Pri 3}`, `{Id 12, Pri 2}`:

| Display position `k` | `aOrder[k]` (row) | Alarm ID | Priority |
| --- | --- | --- | --- |
| 1 | 2 | 7 | 3 |
| 2 | 3 | 9 | 3 |
| 3 | 4 | 12 | 2 |
| 4 | 1 | 3 | 1 |

Alarms 7 and 9 share priority 3 and keep their original relative order, because insertion sort is stable. A binary search for ID 12 returns row 4 in at most 3 comparisons for the 4-element list.

---

### Sorting and Searching Process Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img" aria-labelledby="svgTitleSort">
<title id="svgTitleSort">Insertion Sort Step Trace (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="20" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Insertion Sort Step Trace (svg_diagram)</text>

<text x="20" y="64" font-family="Consolas, monospace" font-size="12" fill="`#475569`">Pass 0: start</text>

<rect x="180" y="45" width="60" height="30" fill="`#f1f5f9`" stroke="`#334155`" /><text x="210" y="65" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">5</text>

<rect x="240" y="45" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="270" y="65" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">2</text>

<rect x="300" y="45" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="330" y="65" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">9</text>

<rect x="360" y="45" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="390" y="65" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">1</text>

<rect x="420" y="45" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="450" y="65" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">7</text>

<text x="20" y="114" font-family="Consolas, monospace" font-size="12" fill="`#475569`">Pass 1: insert 2</text>

<rect x="180" y="95" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="210" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">2</text>

<rect x="240" y="95" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="270" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">5</text>

<rect x="300" y="95" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="330" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">9</text>

<rect x="360" y="95" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="390" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">1</text>

<rect x="420" y="95" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="450" y="115" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">7</text>

<text x="20" y="164" font-family="Consolas, monospace" font-size="12" fill="`#475569`">Pass 2: insert 9</text>

<rect x="180" y="145" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="210" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">2</text>

<rect x="240" y="145" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="270" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">5</text>

<rect x="300" y="145" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="330" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">9</text>

<rect x="360" y="145" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="390" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">1</text>

<rect x="420" y="145" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="450" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">7</text>

<text x="20" y="214" font-family="Consolas, monospace" font-size="12" fill="`#475569`">Pass 3: insert 1</text>

<rect x="180" y="195" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="210" y="215" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">1</text>

<rect x="240" y="195" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="270" y="215" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">2</text>

<rect x="300" y="195" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="330" y="215" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">5</text>

<rect x="360" y="195" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="390" y="215" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">9</text>

<rect x="420" y="195" width="60" height="30" fill="`#ffffff`" stroke="`#334155`" /><text x="450" y="215" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">7</text>

<text x="20" y="264" font-family="Consolas, monospace" font-size="12" fill="`#475569`">Pass 4: insert 7</text>

<rect x="180" y="245" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="210" y="265" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">1</text>

<rect x="240" y="245" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="270" y="265" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">2</text>

<rect x="300" y="245" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="330" y="265" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">5</text>

<rect x="360" y="245" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="390" y="265" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">7</text>

<rect x="420" y="245" width="60" height="30" fill="`#dcfce7`" stroke="`#334155`" /><text x="450" y="265" text-anchor="middle" font-family="Consolas, monospace" font-size="13" fill="`#0f172a`">9</text>

<text x="520" y="64" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">Green cells: sorted region.</text>

<text x="520" y="84" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">Each pass takes the first unsorted</text>

<text x="520" y="102" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">element and shifts larger sorted</text>

<text x="520" y="120" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">elements one position right to</text>

<text x="520" y="138" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">open its slot.</text>

<text x="20" y="305" font-family="Arial, sans-serif" font-size="11" fill="`#475569`">Pass 0 shows the first element as the initial sorted region of size one.</text>

</svg>

Binary search flow for a sorted array:

```mermaid
flowchart TD
    A[Set nLo to lowest index, nHi to highest index] --> B{nLo <= nHi?}
    B -- No --> Z[Not found: return -1]
    B -- Yes --> C[nMid = nLo + half of nHi - nLo]
    C --> D{aData at nMid = target?}
    D -- Yes --> Y[Found: return nMid]
    D -- No --> E{aData at nMid < target?}
    E -- Yes --> F[nLo = nMid + 1]
    E -- No --> G[nHi = nMid - 1]
    F --> B
    G --> B
```

---

### Rockwell and Other Platform Notes

#### Rockwell Studio 5000 Logix

- **`SRT` (File Sort)** orders a one-dimensional array of `DINT`, `REAL`, or similar in place, controlled by a `CONTROL` structure (`LEN`, `POS`, `DN`, `EN`, `ER`). It can execute across several scans when its length is large, driven by the `.EN`/`.DN` bits [verify per controller family, firmware, and instruction reference].
- **`FSC` (File Search and Compare)** scans an array using a comparison expression and a `CONTROL` structure, finding the first element for which the expression is true. It is the built-in linear-search equivalent [verify per firmware].
- **`SIZE`** returns the length of an array dimension, useful for generic loops.
- Out-of-range array subscripts typically cause a **major fault**, so validate every runtime subscript before use.
- In Structured Text, user-written loops use `FOR`/`WHILE`. Long loops risk a task watchdog fault, so slice or use the built-in instructions with their multi-scan behavior.

#### Siemens TIA Portal

- Use `Array[*]` as an `InOut` parameter to write generic sort and search blocks for S7-1500 [verify per firmware].
- Optimized data blocks support symbolic indexed access and may raise runtime errors for out-of-range indexes, which can be handled in error-handling OBs [verify per CPU].
- Library functions for sorting are typically user-built or provided in libraries and should be checked for execution time on the specific CPU.

#### CODESYS and TwinCAT

- Use `ARRAY[*]` with `LOWER_BOUND` and `UPPER_BOUND` to create reusable sort and search functions, as in the examples above.
- Enable array bounds checking (for example, a `CheckBounds` function) in development builds, then evaluate the scan-time cost before enabling it in production [verify per tool].

#### Mitsubishi and Omron Ladder Platforms

- Data-table instructions operate on word-device blocks, with fixed record length and sort key offset specified as operands. Confirm element-count limits, whether the instruction completes within one scan or over several scans, and the sort order operand in the instruction manual for the specific series [verify per series].

---

### Execution Model Considerations

#### Scan-Time Cost and the Watchdog

A sort that is acceptable on a bench with 20 elements may fault the controller at 2000 elements in the field. The worst-case time for a quadratic algorithm grows with the square of the array size:

$$T_{worst}(n) \approx \frac{n(n-1)}{2}\,t_{cmp} + \frac{n(n-1)}{2}\,t_{swap}$$

Measure the worst case using reverse-ordered data, since this typically maximizes both comparisons and swaps in bubble and insertion sort. Compare the result with the task's watchdog time and cycle time on the target [Inference; benchmark on target hardware].

#### Bounded Loops

- Prefer `FOR` loops with constant or array-bound limits.
- Every `WHILE` loop in a sort or search must have a **provably decreasing** quantity (an index moving toward a bound, or a shrinking interval) so it cannot run forever.
- Do not modify a `FOR` loop's counter or bounds inside the loop body.

#### Signed Versus Unsigned Indexes

Descending loops and the `j - 1` pattern in insertion and binary search require **signed** types (`DINT`, `INT`). An unsigned `UINT` at 0 wraps to 65535 on decrement, which causes out-of-range access or an endless loop.

#### Memory

- All algorithms above sort **in place**, except merge sort, which needs a work array of equal size.
- Allocate work arrays statically. Do not use dynamic allocation operators in cyclic code, because allocation time and failure behavior are non-deterministic.
- Local variables in a function are initialized on each call. Declaring large work arrays as local variables to a function can add per-call initialization cost, so hold large buffers in function block instance memory when they are reused every scan.

#### Multitasking and Data Consistency

- If one task sorts an array while another reads it, readers can see a half-sorted array. Sort a **working copy** and publish it atomically (for example, copy the finished array and set a `bValid` flag), or use the platform's synchronization functions.
- Assign each array one owning task for writes.

#### Retentive Data

- Do not store sort state (the saved indexes of an incremental sort in progress) in retentive memory. After a restart, restart the sort from the beginning.
- Retained sorted tables remain sorted only if the sort order is preserved by every write. Re-sort or validate order after loading retained or imported data.

#### Online Change

- Changing array sizes or structure layouts changes memory layout. How existing data and in-progress incremental sorts survive online change is vendor- and version-specific [Unverified]. Reset incremental sort state after an online change.

#### Safety Code

- Safety-rated application code is commonly restricted to a vendor-defined language subset, with limits on loops, arrays, and indirect addressing. Consult the safety manual of the specific controller [Unverified for specific products].

---

### Testing Sorting and Searching Code

Test sort and search routines against a defined set of cases before commissioning:

| Test Case | Purpose |
| --- | --- |
| Empty array and single-element array | Boundary handling, no out-of-range access |
| Two elements, in order and reversed | Minimal swap logic |
| Already sorted array | Adaptive behavior, early exit |
| Reverse-sorted array | Worst-case timing for quadratic sorts |
| All elements equal | Termination and stability |
| Many duplicates | Duplicate handling, lower-bound semantics |
| Negative and zero values | Signed comparisons |
| Array with non-zero or negative lower bound | Correct use of `LOWER_BOUND` and `UPPER_BOUND` |
| Maximum-size array | Scan-time and watchdog margin |
| Element at the first and last positions (search) | Off-by-one errors |
| Target absent, smaller than all, larger than all | Not-found path |

Correctness checks to automate after each sort:

```pascal
// Post-condition: array is ascending
bSorted := TRUE;
FOR i := LOWER_BOUND(aData, 1) TO UPPER_BOUND(aData, 1) - 1 DO
    IF aData[i] > aData[i + 1] THEN
        bSorted := FALSE;
    END_IF
END_FOR
```

Also verify the **permutation property**: the sorted result must contain exactly the same elements as the input (for example, compare sums and counts, or compare against a reference copy sorted by another algorithm). A sort that overwrites elements can pass an ascending-order check while losing data.

Frameworks such as TcUnit (TwinCAT 3) and the CODESYS Test Manager add-on can automate execution [verify availability for the installed tool version].

---

### Common Pitfalls

**Common Pitfalls**

- **Unbounded or long loops:** a sort of a large array in one scan can exceed the watchdog and fault the controller. Measure the worst case and slice the work.
- **Binary search on unsorted data:** it returns wrong results silently. Guarantee the order, or validate it after loading data.
- **Unsigned index underflow:** `UINT` at 0 minus 1 wraps. Use signed types for descending loops and for `j - 1` and `nMid - 1` expressions.
- **Off-by-one errors with non-zero array bounds:** use `LOWER_BOUND` and `UPPER_BOUND` rather than assuming bounds start at 0 or 1.
- **Reading outside the array in a combined condition:** `WHILE j >= 0 AND aData[j] > rKey` can evaluate `aData[-1]` on compilers that do not short-circuit. Test the bound and the comparison in separate statements.
- **Sorting rows that contain timers or edge detectors:** moving the rows copies timer state. Sort an index array instead.
- **Floating-point equality in searches:** use a tolerance rather than `=`.
- **Using `-1` as "not found" with negative-capable indexes:** return a separate found flag.
- **Readers of a partially sorted array:** incremental or cross-task sorting exposes intermediate states. Sort a copy and publish it when complete.
- **Assuming stability:** selection sort, heap sort, shell sort, and quicksort do not preserve the order of equal keys. Use insertion or merge sort when the original order of ties matters.
- **Worst-case quicksort:** adversarial or patterned data can cause $O(n^2)$ behavior. Use heap sort when a hard bound is required.
- **Recursion:** many PLC runtimes forbid or discourage it, and recursion depth is not guaranteed. Use iterative versions with bounded explicit stacks.
- **Merge sort work array too small:** validate the work array size before sorting, as in the example.
- **Re-sorting every scan unnecessarily:** sort on change, or maintain order incrementally with sorted insertion.
- **Stale sort order after data edits:** HMI, recipe, or communication writes can invalidate order. Mark the table dirty and re-sort.
- **String-key searches in hot loops:** repeated string comparisons are slow. Use numeric IDs or a hash index.
- **Counting sort with out-of-range keys:** validate keys before indexing the count array.
- **Hash collisions ignored:** every hash scheme needs collision handling.
- **Concurrent access across tasks:** one task sorting while another reads or writes produces inconsistent data.

---

### Best Practices

**Best Practices**

- Check whether the platform already provides a sort or search instruction, and read its documented limits, scan-time behavior, and supported data types before writing custom code.
- Choose the simplest algorithm that meets the worst-case time budget: insertion sort for small or nearly sorted data, heap sort for a hard worst-case bound, counting sort for small integer key ranges.
- Use non-recursive implementations with loops that have a provably decreasing bound.
- Use signed index variables, and derive bounds from `LOWER_BOUND` and `UPPER_BOUND` or named constants.
- Sort an **index array** instead of moving large structures or rows that hold timers.
- Isolate the comparison rule in one function so orderings can change without touching the sort loop.
- Maintain order incrementally (sorted insertion) when elements arrive one at a time, rather than re-sorting the whole table each scan.
- Slice large sorts across scans with a fixed per-scan budget, and sort a working copy so readers never see a partial result.
- Use direct indexing for small-integer keys, binary search for large sorted tables, and a hash index only when table size and lookup frequency justify it.
- Search floating-point data with a tolerance, and return a separate found flag when negative indexes are possible.
- Validate that data are sorted before every binary search after a load, import, or edit.
- Measure worst-case scan time on the target with reverse-ordered and maximum-size data.
- Assign each array one owning task for writes, and publish sorted results with a handshake or atomic copy.
- Test the empty, single-element, duplicate, boundary, and maximum-size cases, and verify both ordering and the permutation property.
- Confirm instruction availability, array limits, initializer syntax, and online-change behavior on the actual target tool.

---

**Conclusion**

Sorting and searching in PLC programs operate on fixed-size, statically allocated arrays inside a cyclic scan, so algorithm choice is governed by worst-case time, bounded loops, in-place operation, and the absence of recursion. Insertion sort covers most small-table needs, heap sort provides a hard $O(n \log n)$ bound, counting sort serves small integer key ranges, and index-array sorting protects rows that carry timers. Linear search suits small or unsorted tables, binary and lower-bound searches serve large sorted tables and calibration brackets, and direct indexing or hashing removes searching altogether when keys allow it. Time-sliced sorting and working-copy publication keep large operations within the scan-time budget and consistent across tasks. Built-in instructions, array limits, and online-change behavior differ among Siemens, Rockwell, CODESYS, Beckhoff, Mitsubishi, and Omron platforms, so confirm the details in the target engineering environment.

**Related Topics**

- Variable-Length Arrays and Generic Function Design
- Table Driven Logic with Arrays of Structures
- Ring Buffers, Queues, and Data Logging
- Median, Moving Average, and Statistical Filtering
- Lookup Tables and Linear Interpolation
- Alarm Management and Event Prioritization
- Recipe Management and Batch Parameter Handling
- Scan Time Analysis and Program Optimization
- Pointers, References, and Indirect Addressing
- Hash Tables and Fixed-Size Dictionaries in Structured Text
- Priority Queues and Job Scheduling
- Multitasking, Task Ownership, and Data Consistency