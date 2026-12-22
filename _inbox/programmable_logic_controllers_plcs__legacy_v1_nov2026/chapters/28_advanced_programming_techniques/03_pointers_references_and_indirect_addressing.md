## Pointers, References, and Indirect Addressing


### Overview

**Indirect addressing** is the technique of accessing data through the *address* of a variable instead of through its name. In PLC programming under IEC 61131-3 (and its vendor implementations), indirect access appears in several forms:

- **Pointers:** variables that hold a memory address and are dereferenced to read or write the target.
- **References:** typed aliases to a variable, with stronger compile-time and runtime safety than raw pointers.
- **`VAR_IN_OUT` parameters:** the standard, portable way to pass a variable *by reference* into a Function (FUN) or Function Block (FB).
- **Interface variables:** references to FB instances through a contract (covered by the object-oriented extensions of Edition 3).
- **Vendor-specific indirect addressing:** register-indirect addressing in Siemens (`P#`, `ANY`, `POINTER`, `VARIANT`), index registers in Mitsubishi and Omron, indirect tags in Rockwell, and `Array of Struct` index addressing.

The practical motivations are:

- **Generic code:** one routine processes any array, buffer, or structure.
- **Large data passing without copying:** hand a function the address of a 4 KB buffer instead of copying it.
- **Data-driven logic:** recipe tables, parameter lists, and device tables indexed at runtime.
- **Communication and protocol handling:** build and parse telegrams in raw byte buffers.
- **Dynamic wiring of objects:** let a manager hold references to heterogeneous devices.

The risks are equally real: a bad address can corrupt memory, trigger a runtime exception, and stop the controller. Pointer use in PLC code should therefore be deliberate, minimal, validated, and well documented.

**Key Points**

- Prefer `VAR_IN_OUT`, array indexing, and references over raw pointers whenever the task allows.
- A pointer is only as safe as the guarantee that its target exists and has the expected type and size.
- Syntax and behavior differ among vendors. Code here follows CODESYS/TwinCAT-style Structured Text (ST) unless stated. Verify details against the target engineering tool.

---

### Vendor and Standard Support

| Platform | Pointers | References | Indirect Array Access | Notes |
| --- | --- | --- | --- | --- |
| CODESYS V3.5 and derived tools | `POINTER TO`, `ADR`, `^` | `REFERENCE TO`, `REF=` | Yes | Also `__VARINFO`, `__ISVALIDREF`, `SIZEOF` |
| Beckhoff TwinCAT 3 | `POINTER TO`, `ADR`, `^`, `SIZEOF` | `REFERENCE TO`, `REF=`, `__ISVALIDREF` | Yes | Typically mirrors CODESYS syntax |
| Siemens TIA Portal S7-1500 (SCL) | `POINTER`, `ANY`, `VARIANT`, `REF()`, `Variant` instructions | Limited (VARIANT and `REF`) | Yes, with `ARRAY[*]` and `VARIANT` | Syntax is Siemens-specific [verify per CPU and firmware] |
| Siemens S7-300/400, classic STEP 7 | Area pointers (`P#DB1.DBX0.0`), `ANY`, address registers (`AR1`, `AR2`) | No | Yes (register-indirect) | Legacy but still widely deployed |
| Rockwell Studio 5000 Logix | No general pointers | `InOut` parameters (by reference) | Yes (array subscripts, indirect tag names) | Tag-based model with COP/CPS instructions |
| Mitsubishi MELSEC | Index registers (`Z`, `V`) | Limited | Yes (index modification) | Device addressing like `D0Z0` |
| Omron | Index registers (`IR0`..), indirect DM addressing | Limited | Yes | Syntax varies by series |

Keywords are case-insensitive in IEC 61131-3. Many platforms deliberately **omit** general pointers for safety reasons, which is why the standard-conforming and portable approach relies on `VAR_IN_OUT` and array indexing.

---

### Memory and Addressing Fundamentals

#### What an Address Is

Every variable occupies a contiguous region of controller memory. Its **address** is a numeric location, and its **size** is the number of bytes occupied. A pointer stores an address, and the pointer's declared type tells the compiler how many bytes to read or write and how to interpret them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" aria-labelledby="svgTitleAddr">
<title id="svgTitleAddr">Pointer and Target Memory Model (svg_diagram)</title>
<rect x="0" y="0" width="800" height="330" fill="#ffffff" />
<text x="20" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Pointer and Target Memory Model (svg_diagram)</text>

<text x="40" y="70" font-family="Consolas, monospace" font-size="12" fill="`#475569`">Address</text>

<text x="40" y="110" font-family="Consolas, monospace" font-size="12" fill="`#0f172a`">16#1000</text>

<text x="40" y="150" font-family="Consolas, monospace" font-size="12" fill="`#0f172a`">16#1004</text>

<text x="40" y="190" font-family="Consolas, monospace" font-size="12" fill="`#0f172a`">16#1008</text>

<text x="40" y="230" font-family="Consolas, monospace" font-size="12" fill="`#0f172a`">16#100C</text>

<rect x="120" y="90" width="200" height="30" fill="#dcfce7" stroke="#334155" stroke-width="1.5" />
<text x="220" y="110" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">rTemperature = 72.5</text>
<rect x="120" y="130" width="200" height="30" fill="#f1f5f9" stroke="#334155" stroke-width="1.5" />
<text x="220" y="150" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">nCounter = 42</text>
<rect x="120" y="170" width="200" height="30" fill="#f1f5f9" stroke="#334155" stroke-width="1.5" />
<text x="220" y="190" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">bStatus = TRUE</text>
<rect x="120" y="210" width="200" height="30" fill="#fef9c3" stroke="#334155" stroke-width="1.5" />
<text x="220" y="230" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">pTemp = 16#1000</text>
<path d="M320,225 C420,225 420,110 330,108" fill="none" stroke="#334155" stroke-width="1.5" marker-end="url(#arrowAddr)" />
<text x="440" y="170" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">pTemp^ reads/writes rTemperature</text>

<text x="40" y="290" font-family="Arial, sans-serif" font-size="11" fill="`#475569`">Illustrative addresses only. Real addresses are assigned by the compiler and runtime and may change after a download.</text>

</svg>

#### Direct Versus Indirect Access

| Aspect | Direct Access | Indirect Access |
| --- | --- | --- |
| Target known at | Compile time | Runtime |
| Example | `rTemperature := 72.5;` | `pTemp^ := 72.5;` |
| Compiler checking | Full | Partial (type of pointer only) |
| Failure mode | Compile error | Runtime exception or silent memory corruption |
| Cross-reference visibility | Complete | Often hidden from cross-reference tools |
| Typical use | Fixed logic | Generic routines, tables, buffers |

#### Addressing Modes Summary

| Mode | Description | Example |
| --- | --- | --- |
| Direct | Fixed variable name or absolute address | `nCounter`, `%MW10` |
| Array-indexed | Index computed at runtime | `aValues[nIndex]` |
| Pointer-based | Address stored in a variable | `pValue^` |
| Reference-based | Alias to a variable | `refValue` |
| Register-indirect | Address in a CPU register | `AR1` in STEP 7, `D0Z0` in MELSEC |
| Symbolic indirect | Tag name built at runtime | Rockwell indirect addressing, `Variable[nIdx]` |

---

### Pointers in Structured Text

#### Declaration

```pascal
VAR
    nCounter : INT := 42;
    pCounter : POINTER TO INT;
    rValue   : REAL := 72.5;
    pValue   : POINTER TO REAL;
END_VAR
```

A `POINTER TO <type>` variable stores an address. Its width matches the target platform's address size (typically 32 bits on 32-bit targets and 64 bits on 64-bit targets [verify per runtime]). Use the platform's own pointer types or the `__XWORD` / `PVOID` types where the library provides them if the address must be stored in a generic integer.

#### The Address Operator `ADR` and Dereference Operator `^`

```pascal
pCounter := ADR(nCounter);    // store the address of nCounter
pCounter^ := 100;             // write through the pointer: nCounter is now 100
nRead := pCounter^;           // read through the pointer
```

| Operator | Name | Purpose |
| --- | --- | --- |
| `ADR(x)` | Address-of | Returns the address of `x` |
| `p^` | Dereference | Accesses the data at the address stored in `p` |
| `SIZEOF(x)` | Size-of | Returns the size of `x` in bytes |
| `BITADR(x)` | Bit address | Returns a bit-addressing value for a bit variable (CODESYS-style) [verify per tool] |

#### Null Pointers and Validation

An uninitialized pointer is `0` (null) in most runtimes. Dereferencing a null or invalid pointer commonly causes a runtime exception (page fault, access violation) that can stop the PLC task [behavior varies by runtime]. Validate before every dereference:

```pascal
IF pValue <> 0 THEN
    rResult := pValue^;
ELSE
    nErrorCode := 16#8001;    // null pointer fault
END_IF
```

A non-null pointer is **not** necessarily valid. It may point to a variable that has since moved (after an online change or download) or to a region too small for the expected type.

#### Pointer Arithmetic

Pointers are commonly treated as addresses that can be advanced by byte offsets. CODESYS-style tools allow limited pointer arithmetic on typed pointers, with the unit of increment depending on the tool and pointer type [Unverified; behavior is tool-specific]. A portable and explicit approach converts to an integer address type and adds byte offsets:

```pascal
VAR
    aData    : ARRAY[0..9] OF INT;
    pElement : POINTER TO INT;
    i        : INT;
END_VAR

FOR i := 0 TO 9 DO
    pElement := ADR(aData[0]) + (i * SIZEOF(INT));   // byte-offset addressing
    pElement^ := i * 10;
END_FOR
```

In many CODESYS-based tools, adding an integer to a `POINTER TO INT` advances in **bytes**, not elements, so the `SIZEOF` multiplication is required. Some tools scale automatically. Check the compiler documentation and test on the target.

**Key Points**

- Always know whether the target tool scales pointer arithmetic by element size.
- Check bounds yourself. There is no automatic range check on a raw pointer.
- Prefer indexing an array (`aData[i]`) over pointer arithmetic when the array is known at compile time.

#### Pointers to Structures and Function Blocks

```pascal
TYPE ST_Recipe :
STRUCT
    sName    : STRING(20);
    rSetTemp : REAL;
    nTimeSec : UINT;
END_STRUCT
END_TYPE
```

```pascal
VAR
    stRecipeA : ST_Recipe;
    pRecipe   : POINTER TO ST_Recipe;
END_VAR

pRecipe := ADR(stRecipeA);
pRecipe^.rSetTemp := 180.0;
pRecipe^.nTimeSec := 600;
```

A pointer to an FB instance allows calling its methods through the pointer (`pDevice^.Update();`). This works for any instance of that exact type or a type derived from it. Interface variables are generally the safer alternative.

#### Pointer to Pointer and Function Pointers

- **Pointer to pointer** (`POINTER TO POINTER TO INT`) is supported in many CODESYS-style tools but is rarely needed in PLC code and is easy to misuse.
- **Function pointers** (`__QUERYPOINTER`-style and `FUNCTION_BLOCK`/method pointers via `ADR(Function)`) are available in some tools for callbacks. Prefer interfaces or the strategy pattern, which are checked by the compiler [verify availability per tool].

---

### References

A **reference** is a typed alias for a variable. It behaves like the variable itself in expressions, but internally holds the target's address, and the runtime can verify whether it is valid.

#### Declaration and Assignment

```pascal
VAR
    nSource : INT := 5;
    refInt  : REFERENCE TO INT;
END_VAR

refInt REF= nSource;     // bind the reference to nSource
refInt := 99;            // writes to nSource (no ^ needed)
```

| Aspect | Pointer | Reference |
| --- | --- | --- |
| Declaration | `POINTER TO INT` | `REFERENCE TO INT` |
| Bind | `p := ADR(x);` | `r REF= x;` |
| Access target | `p^` | `r` |
| Rebind | `p := ADR(y);` | `r REF= y;` |
| Arithmetic | Possible | Not permitted |
| Validity check | Compare with `0` | `__ISVALIDREF(r)` |
| Typical safety | Lower | Higher |

#### Validity Checking

```pascal
IF __ISVALIDREF(refInt) THEN
    refInt := refInt + 1;
END_IF
```

An unbound reference is invalid. Accessing it without checking can raise a runtime exception, as with a null pointer [behavior varies by runtime].

**Key Points**

- References remove the `^` syntax and disallow pointer arithmetic, which eliminates a class of mistakes.
- References are still bound at runtime, so validity must still be verified where the binding is uncertain.
- References and pointers should not be stored in retentive or persistent memory (see Execution Model Considerations).

---

### `VAR_IN_OUT`: The Standard Pass-by-Reference Mechanism

`VAR_IN_OUT` is defined by IEC 61131-3 and is the **portable, preferred** way to give a Function or Function Block direct access to a caller's variable. The callee reads and writes the caller's original variable, with no copy and no explicit pointer.

```pascal
FUNCTION_BLOCK FB_Averager
VAR_IN_OUT
    aSamples : ARRAY[0..9] OF REAL;     // caller's array, not a copy
END_VAR
VAR_OUTPUT
    rAverage : REAL;
END_VAR
VAR
    i    : INT;
    rSum : REAL;
END_VAR

rSum := 0.0;
FOR i := 0 TO 9 DO
    rSum := rSum + aSamples[i];
END_FOR
rAverage := rSum / 10.0;
```

```pascal
fbAvg(aSamples := aTempHistory);     // pass the variable itself
rMean := fbAvg.rAverage;
```

| Parameter Kind | Passing Semantics | Callee Can Modify Caller Variable? |
| --- | --- | --- |
| `VAR_INPUT` | By value (copy) | No (changes affect only the local copy) |
| `VAR_OUTPUT` | By value out | Writes its own output, copied or exposed to the caller |
| `VAR_IN_OUT` | By reference | Yes, directly |

Rules and restrictions:

- The argument passed to a `VAR_IN_OUT` must be a **variable**, not a literal or an expression. Rockwell, for example, requires an actual tag.
- Many tools prohibit passing a `VAR_IN_OUT` through a method call with an unbound state, and some restrict direct external access to an FB's `VAR_IN_OUT` members. Check the tool documentation.
- In several tools, a `VAR_IN_OUT` must be assigned at the call site on the **first call** of the instance or in a declaration `FB_init`-style, or the compiler or runtime reports an error [verify per tool].
- The array bound or type must match the formal parameter exactly, unless the tool supports variable-length arrays (below).

---

### Generic Data Handling

#### Variable-Length Arrays (`ARRAY[*]`)

Edition 3 and CODESYS-style tools support variable-length arrays only as `VAR_IN_OUT` parameters, so one routine can process arrays of any length:

```pascal
FUNCTION F_Sum : REAL
VAR_IN_OUT
    aValues : ARRAY[*] OF REAL;
END_VAR
VAR
    i : DINT;
END_VAR

F_Sum := 0.0;
FOR i := LOWER_BOUND(aValues, 1) TO UPPER_BOUND(aValues, 1) DO
    F_Sum := F_Sum + aValues[i];
END_FOR
```

```pascal
rTotalA := F_Sum(aValues := aRecipeValues);     // ARRAY[1..8]
rTotalB := F_Sum(aValues := aHistory);          // ARRAY[0..99]
```

`LOWER_BOUND` and `UPPER_BOUND` return the actual bounds of the argument at runtime. This is the **safest** way to write generic array code because bounds are known to the callee.

#### Address-and-Size Pair

When variable-length arrays are not available, pass the address and size explicitly:

```pascal
FUNCTION F_CopyBytes : BOOL
VAR_INPUT
    pSrc  : POINTER TO BYTE;
    pDest : POINTER TO BYTE;
    nSize : UDINT;
END_VAR
VAR
    i : UDINT;
END_VAR

IF pSrc = 0 OR pDest = 0 OR nSize = 0 THEN
    F_CopyBytes := FALSE;
    RETURN;
END_IF

FOR i := 0 TO nSize - 1 DO
    pDest[i] := pSrc[i];           // pointer indexing is allowed on POINTER TO BYTE in many tools [verify]
END_FOR
F_CopyBytes := TRUE;
```

```pascal
bOk := F_CopyBytes(pSrc := ADR(stRecipeA), pDest := ADR(stRecipeB), nSize := SIZEOF(stRecipeA));
```

Many libraries provide an optimized, bounds-aware `MEMCPY`, `MEMMOVE`, and `MEMSET` (for example, from standard system libraries). Prefer them to hand-written loops. Overlapping source and destination regions require `MEMMOVE`-style behavior [verify the specific library function].

#### `ANY` Types and Generic Parameters (IEC Standard)

The standard defines generic types (`ANY`, `ANY_NUM`, `ANY_INT`, and so on) for **standard library functions** only. User-defined POUs cannot generally declare `ANY` inputs in CODESYS-style tools. Siemens TIA Portal provides its own `ANY` and `VARIANT` types for user code, with different rules (see below).

---

### Siemens Indirect Addressing

#### `VARIANT` (S7-1200/1500)

`VARIANT` is a typed-generic parameter that holds a reference to a variable plus its type information.

```pascal
// TIA Portal SCL: FB with a VARIANT input
FUNCTION_BLOCK "FB_Inspect"
VAR_INPUT
    pData : Variant;
END_VAR
VAR_TEMP
    ret   : Int;
    dtype : TypeOf;     // type descriptor [verify exact syntax per TIA version]
END_VAR

IF TypeOf(#pData) = Real THEN
    // handle REAL
END_IF
```

Related system instructions (names and availability vary by firmware version [verify]): `TypeOf`, `TypeOfElements`, `VariantGet`, `VariantPut`, `CountOfElements`, `MOVE_BLK_VARIANT`, `Serialize`, `Deserialize`.

#### `ANY` and `POINTER` (S7-300/400 and S7-1500 compatibility)

- **`POINTER`** (6 bytes) encodes a DB number and bit address.
- **`ANY`** (10 bytes) additionally encodes data type and repeat count.

```pascal
// Legacy S7 pointer constant (area pointer): DB1, byte 10, bit 0
P#DB1.DBX10.0

// Legacy ANY pointer: 8 BYTEs in DB2 starting at byte 0
P#DB2.DBX0.0 BYTE 8
```

Using `ANY` or `POINTER` with optimized (symbolic) data blocks is generally restricted. Use `VARIANT` or non-optimized blocks where classic addressing is required [verify per CPU].

#### Address Registers (STL, S7-300/400)

Register-indirect addressing places a pointer in `AR1`/`AR2` and then accesses memory relative to it:



```
      LAR1  P#10.0          // load AR1 with byte address 10.0
      L     DBW [AR1,P#0.0] // load DB word at AR1 + 0
      +AR1  P#2.0           // advance by 2 bytes
```

This mode remains in many legacy programs and has no direct equivalent in newer high-level syntax.

---

### Rockwell Indirect Addressing

Rockwell Logix controllers do not expose general-purpose pointers. Indirect access is built from **tags, arrays, and instructions**:

| Technique | Mechanism |
| --- | --- |
| **Array subscripting** | `MyArray[Index]` where `Index` is a DINT tag |
| **Indirect tag names** | `Tag[Idx].Member` using structure arrays |
| **`InOut` parameters** | AOI and subroutine parameters passed by reference |
| **`COP` / `CPS` / `FLL`** | Copy and fill block instructions operating on array/tag addresses |
| **`GSV` / `SSV`** | Access system object attributes |
| **Alias tags** | Alternate names for a tag, including aliases to bits of a tag |
| **Indirect addressing with `MSG`** | Path and tag strings resolved at runtime |



```
// Ladder / ST concept: array of drive structures indexed at runtime
Drive[nSelected].Cmd_Start := TRUE;
```

`CPS` copies synchronously (the source is not changed during the copy), while `COP` is not atomic with respect to the scan [verify behavior in the controller manual]. For arrays, out-of-range indexes typically fault the controller (major fault) unless handled.

---

### Index Registers in Other Platforms (Mitsubishi and Omron)

| Platform | Mechanism | Example Concept |
| --- | --- | --- |
| Mitsubishi MELSEC | Index registers `Z0`..`Z19`, `V` | `D0Z0` addresses `D(0 + Z0)` |
| Omron CJ/CS/CP | Index registers `IR0`..`IR15`, `DR` | `,IR0` addresses memory whose address is held in `IR0` |



```
// Concept only, MELSEC-style
MOV  K5  Z0          // Z0 := 5
MOV  D0Z0  D100      // D100 := D(0 + 5) = D5
```

Index registers are fast and simple but have limited counts, and misuse can overwrite unrelated devices. Document register usage and avoid reusing them across interrupt programs without saving them [verify per series].

---

### Array Indexing as the Preferred Indirect Mechanism

In most PLC applications, an **array plus an index** gives the same flexibility as a pointer with automatic bounds protection available.

```pascal
TYPE ST_Valve :
STRUCT
    bOpenCmd   : BOOL;
    bOpenFb    : BOOL;
    nFaultCode : UINT;
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    VALVE_COUNT : UINT := 12;
END_VAR
VAR
    aValves : ARRAY[1..12] OF ST_Valve;
    nSelect : UINT;
END_VAR

IF nSelect >= 1 AND nSelect <= VALVE_COUNT THEN
    aValves[nSelect].bOpenCmd := TRUE;
END_IF
```

Advantages:

- The compiler knows the memory region and can check constant indices.
- Runtime range checking is available in some tools (for example, a CODESYS "CheckBounds" function) [verify per tool].
- Variables remain visible in cross-references and online monitoring.
- No address instability after downloads.

Using a pointer where an array index suffices adds risk without benefit.

---

### Complete Worked Example: Generic Statistics and Buffer Utilities

The example shows three levels of indirection for the same task: `VAR_IN_OUT`, variable-length arrays, and pointer plus size. It then adds a ring buffer using a pointer-free design.

**Example**

**1. Generic minimum and maximum finder with variable-length array**

```pascal
FUNCTION F_MinMax : BOOL
VAR_INPUT
    // none
END_VAR
VAR_IN_OUT
    aValues : ARRAY[*] OF REAL;
END_VAR
VAR_OUTPUT
    rMin : REAL;
    rMax : REAL;
END_VAR
VAR
    i      : DINT;
    nLow   : DINT;
    nHigh  : DINT;
END_VAR

nLow  := LOWER_BOUND(aValues, 1);
nHigh := UPPER_BOUND(aValues, 1);

IF nHigh < nLow THEN
    F_MinMax := FALSE;
    RETURN;
END_IF

rMin := aValues[nLow];
rMax := aValues[nLow];
FOR i := nLow + 1 TO nHigh DO
    IF aValues[i] < rMin THEN rMin := aValues[i]; END_IF
    IF aValues[i] > rMax THEN rMax := aValues[i]; END_IF
END_FOR
F_MinMax := TRUE;
```

**2. Pointer-based byte buffer writer (protocol telegram builder)**

```pascal
FUNCTION_BLOCK FB_TelegramWriter
VAR_INPUT
    pBuffer  : POINTER TO BYTE;
    nBufSize : UDINT;
END_VAR
VAR
    nPos : UDINT;
END_VAR
```

```pascal
// METHOD Reset
nPos := 0;
```

```pascal
// METHOD WriteByte : BOOL     (VAR_INPUT: bData : BYTE)
IF pBuffer = 0 OR nPos >= nBufSize THEN
    WriteByte := FALSE;          // null or buffer full: refuse to write
    RETURN;
END_IF
pBuffer[nPos] := bData;
nPos := nPos + 1;
WriteByte := TRUE;
```

```pascal
// METHOD WriteWord : BOOL     (VAR_INPUT: wData : WORD)  -- big-endian
IF pBuffer = 0 OR nPos + 2 > nBufSize THEN
    WriteWord := FALSE;
    RETURN;
END_IF
pBuffer[nPos]     := WORD_TO_BYTE(SHR(wData, 8));
pBuffer[nPos + 1] := WORD_TO_BYTE(wData AND 16#00FF);
nPos := nPos + 2;
WriteWord := TRUE;
```

```pascal
// PROPERTY Length : UDINT   (Get)
Length := nPos;
```

**3. Application**

```pascal
PROGRAM MAIN
VAR
    aSamplesA   : ARRAY[1..8] OF REAL := [10.5, 9.8, 11.2, 10.0, 9.5, 12.1, 10.7, 10.3];
    aSamplesB   : ARRAY[0..99] OF REAL;
    rMinA, rMaxA : REAL;
    bOk          : BOOL;
    aTxBuffer    : ARRAY[0..31] OF BYTE;
    fbWriter     : FB_TelegramWriter;
END_VAR
```

```pascal
bOk := F_MinMax(aValues := aSamplesA, rMin => rMinA, rMax => rMaxA);

fbWriter.pBuffer  := ADR(aTxBuffer);
fbWriter.nBufSize := SIZEOF(aTxBuffer);
fbWriter.Reset();
fbWriter.WriteByte(bData := 16#02);       // start marker
fbWriter.WriteWord(wData := 16#1234);     // payload word
fbWriter.WriteByte(bData := 16#03);       // end marker
```

**Output**

| Call | Result |
| --- | --- |
| `F_MinMax` on `aSamplesA` | `rMinA` = 9.5, `rMaxA` = 12.1, returns TRUE |
| `F_MinMax` on an empty-range array | Returns FALSE, outputs unchanged |
| `aTxBuffer[0..3]` after the three writes | `16#02`, `16#12`, `16#34`, `16#03` |
| `fbWriter.Length` | 4 |
| `WriteByte` on a full buffer | Returns FALSE, no write occurs |

The telegram builder validates both the pointer and the remaining capacity before every write, so an oversized telegram is refused instead of overwriting adjacent memory.

---

### Pointers and Function Blocks: Dynamic Wiring

A manager FB can hold addresses or references of devices and drive them uniformly. Interfaces are the preferred approach, but a pointer to a common base FB works where interfaces are not available.

```pascal
VAR
    fbConv1   : FB_ConveyorMotor;
    fbConv2   : FB_ConveyorMotor;
    apDevices : ARRAY[1..2] OF POINTER TO FB_DeviceBase;
    i         : INT;
END_VAR

apDevices[1] := ADR(fbConv1);
apDevices[2] := ADR(fbConv2);

FOR i := 1 TO 2 DO
    IF apDevices[i] <> 0 THEN
        apDevices[i]^.Update();
    END_IF
END_FOR
```

Comparison of approaches for referencing FB instances:

| Approach | Safety | Flexibility | Recommended |
| --- | --- | --- | --- |
| Interface variable | High | High (any implementer) | Yes, first choice |
| `REFERENCE TO FB_Base` | Medium to high | Medium (same hierarchy) | Yes, where interfaces are impractical |
| `POINTER TO FB_Base` | Low to medium | Medium (same hierarchy) | Only when necessary |
| `VAR_IN_OUT` of FB type | High | Low (fixed at call) | Yes, for fixed collaborators |

---

### Data Flow Comparison

The following diagram shows how the same data can reach a routine by value, by reference, and by pointer.

```mermaid
flowchart LR
    subgraph Caller
        V[aBuffer : ARRAY 0..99 OF REAL]
    end
    subgraph ByValue [VAR_INPUT by value]
        C[Local copy of aBuffer]
    end
    subgraph ByRef [VAR_IN_OUT by reference]
        R[Direct access to aBuffer]
    end
    subgraph ByPtr [POINTER TO REAL]
        P[Address of aBuffer plus size]
    end
    V -- copy 400 bytes --> C
    V -- no copy, same memory --> R
    V -- ADR returns address --> P
    P -- p^ dereference --> V
```

| Method | Copy Cost | Callee Can Modify Original | Bounds Known to Callee | Safety |
| --- | --- | --- | --- | --- |
| `VAR_INPUT` (value) | High for large data | No | Yes (fixed type) | Highest |
| `VAR_IN_OUT` (fixed size) | None | Yes | Yes (fixed type) | High |
| `VAR_IN_OUT` with `ARRAY[*]` | None | Yes | Yes (`LOWER_BOUND` / `UPPER_BOUND`) | High |
| `REFERENCE TO` | None | Yes | Yes (typed) | Medium to high |
| `POINTER TO` plus size | None | Yes | Only if size passed | Lowest |

---

### Execution Model Considerations

#### Address Stability

- Variable addresses are assigned by the compiler and can change after a **download**, an **online change**, or a library update. Never persist an address across these events [vendor-specific].
- Recompute every `ADR(...)` assignment in an initialization routine that runs at startup and after any change that might relocate data. Many tools guarantee `FB_init`-style initialization or a `bInit` flag pattern for this.
- Some tools provide attributes such as `{attribute 'monitoring' := 'call'}` for properties or `{attribute 'pack_mode'}` for layout control. Use them only after reading the tool documentation [verify per tool].

#### Retentive and Persistent Memory

- **Do not** store pointers, references, or interface references in `RETAIN` or `PERSISTENT` variables. After a restart or download, they may point to unrelated or invalid memory.
- Store an index or an identifier instead, and rebuild the pointer at startup.

#### Alignment and Data Layout

- Some CPU architectures require aligned access (for example, a 4-byte `DINT` on a 4-byte boundary). Casting a byte pointer to a `POINTER TO DINT` at an odd address can raise an exception on such targets [Inference; architecture-dependent].
- Structure padding may insert unused bytes. Use `SIZEOF` rather than a hand-counted size, and consider packing attributes only when the protocol requires them.
- Endianness matters when serializing multi-byte values into buffers. Verify the controller's byte order and the protocol's byte order.

#### Multitasking and Data Consistency

- If two tasks access the same memory through different pointers, accesses may interleave. Use task-synchronization mechanisms provided by the platform (semaphores, atomic or locked copy functions) or assign one owner task per data block.
- A pointer valid in one task may not map to the same region in a different runtime context (for example, separate real-time and non-real-time spaces) [verify per platform].

#### Scan-Cycle Cost

Pointer indirection adds a small cost per access. Block operations such as `MEMCPY` scale with size:

$$T_{copy} \approx T_{setup} + n \cdot t_{byte}$$

where $n$ is the number of bytes and $t_{byte}$ is the per-byte cost on the target. Large copies inside a single scan can contribute noticeably to the scan time, so large blocks may be processed in slices across several scans [Inference; benchmark on the target controller].

#### Dynamic Memory

Operators such as `__NEW` and `__DELETE` exist in some CODESYS-based runtimes. Avoid them in cyclic code because allocation time and failure behavior are non-deterministic. If used at all, restrict them to initialization.

#### Safety Code

- Safety-rated application code is commonly restricted to a vendor-defined language subset, and pointers are frequently prohibited. Consult the safety manual for the specific controller [Unverified for specific products].

---

### Defensive Patterns

#### Validation Wrapper

```pascal
FUNCTION F_IsValidRange : BOOL
VAR_INPUT
    pData    : POINTER TO BYTE;
    nOffset  : UDINT;
    nLength  : UDINT;
    nBufSize : UDINT;
END_VAR

F_IsValidRange := (pData <> 0)
              AND (nLength > 0)
              AND (nOffset <= nBufSize)
              AND (nLength <= nBufSize - nOffset);   // avoids unsigned overflow in offset + length
```

The last condition is written as a subtraction on purpose. With unsigned types, `nOffset + nLength` could wrap around and pass a naive check.

#### Bounds-Checked Index Helper

```pascal
FUNCTION F_ClampIndex : UDINT
VAR_INPUT
    nIndex : DINT;
    nCount : UDINT;
END_VAR

IF nCount = 0 OR nIndex < 0 THEN
    F_ClampIndex := 0;
ELSIF DINT_TO_UDINT(nIndex) >= nCount THEN
    F_ClampIndex := nCount - 1;
ELSE
    F_ClampIndex := DINT_TO_UDINT(nIndex);
END_IF
```

A clamped index must still be paired with a "no data" condition when `nCount` is 0. Decide whether silent clamping or an explicit error is appropriate for the application.

#### Rebind on Startup

```pascal
// Called every scan; rebinding occurs only after initialization or a detected change
IF NOT bPointersBound THEN
    pInput   := ADR(aInputImage);
    pOutput  := ADR(aOutputImage);
    bPointersBound := (pInput <> 0) AND (pOutput <> 0);
END_IF
```

Where the runtime supports an initialization hook (for example, `FB_init` or a reinitialization callback), place the binding there so it also runs after an online change.

#### Null Object Binding

Pointing an unused reference or pointer to a harmless dummy variable avoids null checks in hot paths:

```pascal
VAR
    rDummy   : REAL;
    pSetpoint : POINTER TO REAL := ADR(rDummy);
END_VAR
```

The dummy absorbs writes when no real setpoint is bound. Replace it with the real address when the connection is established.

---

### Common Applications in Control Code

| Application | Typical Mechanism | Notes |
| --- | --- | --- |
| Recipe or parameter tables | Array of structure plus index | Preferred over pointers |
| Generic scaling or filtering routines | `VAR_IN_OUT` with `ARRAY[*]` | Bounds known to the callee |
| Modbus, serial, or custom protocol buffers | `POINTER TO BYTE` plus size | Always pass and check the size |
| Data logging ring buffers | Array plus head and tail indexes | No pointers required |
| Shared device lists | Interface array or pointer-to-base-FB array | Initialize at startup |
| String parsing | `POINTER TO BYTE` or `STRING` functions | Watch for null terminators and length limits |
| Bit-field access on I/O images | Pointer to byte plus `SHR`/`AND`, or `%IX` addressing | Check byte and bit order |
| Memory-mapped diagnostic access | `__VARINFO`, symbol-based access, or ADS/OPC UA services | Prefer supported APIs |
| Multi-instance machine modules | `VAR_IN_OUT` of shared structure | One configuration structure per module |

---

### Debugging and Diagnostics

- **Cross-reference blind spots:** indirect access does not appear in cross-references. Document pointer targets in comments and keep a registry of which routines write through pointers.
- **Watch the pointer and the target:** monitor both the address value (`pValue`) and the dereferenced value (`pValue^`) online.
- **Exception handling:** many CODESYS-based tools offer exception-handling task attributes or system-event callbacks for page faults and access violations. A fault handler can log the failing task and stop gracefully [verify per tool].
- **Bounds checking libraries:** enable compile-time or runtime checks (for example, array bounds and pointer checks) during development. These checks typically add scan time, so evaluate before enabling them in production [Inference; tool-dependent].
- **Static analysis:** many engineering tools include static code analysis rules that flag pointer arithmetic, unchecked dereferences, and `ADR` of temporaries. Run them as part of review.
- **Logging:** record the size and offset on every refused write. This turns a silent corruption risk into a visible, diagnosable event.

---

### Common Pitfalls

**Common Pitfalls**

- **Dereferencing a null or stale pointer:** causes a runtime exception that can stop the controller. Validate before each dereference and rebuild addresses after downloads.
- **Pointer arithmetic unit confusion:** adding `1` to a `POINTER TO INT` may advance by one byte or one element depending on the tool. Verify and test.
- **Missing size information:** passing only an address provides no bounds. Always pass the length alongside.
- **Address of a temporary or local variable:** `ADR` of a function's local variable becomes invalid after the function returns, because locals are re-initialized or reclaimed on each call. Do not store such addresses.
- **Storing pointers in retentive memory:** addresses can change after restart or download.
- **Type mismatch through casts:** reading a `REAL` through a `POINTER TO INT` yields a meaningless value, and writing through it corrupts data.
- **Alignment faults:** a pointer to a multi-byte type at an unaligned address can raise exceptions on some CPUs.
- **Endianness errors:** serializing multi-byte values without considering byte order produces wrong telegrams.
- **Unsigned overflow in range checks:** `offset + length` can wrap. Compare using subtraction as shown in the validation wrapper.
- **Aliasing across tasks:** two tasks writing the same memory through different pointers cause inconsistent data.
- **Passing a literal to `VAR_IN_OUT`:** a constant or expression is not a variable and is rejected.
- **Overlapping copies with `MEMCPY`:** overlapping regions require a move function that supports overlap [verify per library].
- **Hidden writes:** a routine that writes through a pointer is invisible in cross-references, which complicates troubleshooting.
- **Relying on absolute addresses:** hard-coded absolute addresses break portability and silently change meaning when memory maps change.
- **Siemens `ANY`/`POINTER` with optimized blocks:** may not be permitted or may behave differently from non-optimized blocks [verify per CPU].

---

### Best Practices

**Best Practices**

- Choose the safest mechanism that solves the problem, in this order: direct variables, array plus index, `VAR_IN_OUT`, `ARRAY[*]` parameters, references, interface variables, and only then raw pointers.
- Always pair an address with a size, and validate both before every access.
- Check for `0` (or use `__ISVALIDREF`) immediately before each dereference, not only once at startup.
- Rebuild all addresses during initialization and after online change or download. Never store them in retentive memory.
- Use `SIZEOF` instead of hard-coded byte counts.
- Isolate pointer code in a small number of well-tested utility FBs and functions (for example, a buffer writer and reader), and keep application logic free of raw pointers.
- Use library functions (`MEMCPY`, `MEMMOVE`, `MEMSET`) rather than hand-written byte loops when available.
- Compare lengths by subtraction to avoid unsigned overflow.
- Document each pointer: what it points to, who owns the target, its expected size, and its lifetime.
- Assign each memory region one owning task, or protect shared regions with the platform's synchronization mechanism.
- Turn on static analysis and runtime checks during development, and measure their cost before shipping.
- Verify alignment, endianness, and pointer arithmetic behavior on the actual target hardware.
- Follow the vendor safety manual when working in safety-rated code, where pointers are often restricted.

---

**Conclusion**

Pointers, references, and indirect addressing let PLC programs handle generic data, large buffers, and runtime-selected targets without duplicating logic. The portable and safest tools are `VAR_IN_OUT` parameters, variable-length arrays, and indexed arrays. References and interface variables add typed indirection with better validity checking, while raw pointers remain a specialized instrument for protocol buffers and low-level utilities, always requiring explicit size handling and validation. The controller's cyclic execution, static memory model, address instability across downloads, and multitasking constraints shape how indirection must be used. Because syntax and behavior differ widely among Siemens, Rockwell, CODESYS, Beckhoff, Mitsubishi, and Omron platforms, confirm the details in the target engineering environment.

**Related Topics**

- Variable-Length Arrays and Generic Function Design
- Interfaces and Interface Variables
- Buffer Management, Ring Buffers, and Queues
- Serialization, Endianness, and Byte-Order Handling
- Communication Telegram Parsing and Construction
- Memory Layout, Alignment, and Structure Packing
- Siemens VARIANT, ANY, and Symbolic Addressing
- Rockwell Add-On Instructions and Indirect Tag Addressing
- Runtime Exception Handling and Fault Diagnostics
- Online Change Behavior and Address Stability
- Multitasking, Task Ownership, and Data Consistency
- Static Code Analysis and Coding Standards for Structured Text