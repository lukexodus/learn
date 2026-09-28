## Data Move and Copy Instructions


### Overview

Move and copy instructions transfer data from one memory location to another without performing any arithmetic or logical transformation on the value itself. These instructions are among the most frequently used in any non-trivial ladder program, serving roles ranging from simple value assignment and initialization to bulk transfer of entire data structures and arrays. While conceptually simple, move instructions carry important considerations regarding data type compatibility, array/block transfers, and execution timing.

### The Basic Move Instruction (MOV)

**Behavior**

- Copies the value of a source operand into a destination operand.
- The source is left unchanged; only the destination is overwritten.
- Executes once per scan while its enabling rung condition is `TRUE` (i.e., it is not edge-triggered by default — it re-executes every scan the rung is true, though the result of copying an unchanged value repeatedly has no additional effect beyond the first copy in most cases).

**Graphical Representation**



```
—| |———[MOV: Source, Destination]———
 EnableCopy
```

Equivalent to: `IF EnableCopy THEN Destination := Source; END_IF;`

**Key Points**

- Source and destination operands are generally expected to be of compatible or identical data types; moving between incompatible types (e.g., a `STRING` into an `INT`) typically requires an explicit conversion instruction rather than a direct `MOV`.
- A `MOV` instruction with a literal constant as the source is a common pattern for initializing or forcing a variable to a fixed value under a specific triggering condition (e.g., `MOV(0, ErrorCode)` to clear an error code upon acknowledgment).

### Masked Move (MVM) and Bitwise Data Movement

**Behavior**

- A masked move instruction transfers only the bits of the source value that correspond to `1` bits in an accompanying mask operand, leaving the destination's other bits unchanged.
- This allows selective updating of specific bits within a word (e.g., a status word or packed bit-field register) without disturbing unrelated bits in the same word.

**Typical Application**

Updating a subset of bits within a shared status word or communication register — for example, setting bits 0–3 of a 16-bit word to reflect a machine state code while bits 4–15 (used by unrelated logic) remain untouched.

**Key Points**

- Masked move instructions are particularly relevant when interfacing with legacy communication protocols or packed-bit data structures where multiple independent logical values are packed into a single word-sized register, common in older SCADA/HMI integration schemes.

### Block/Array Move Instructions

**Behavior**

- Rather than transferring a single scalar value, block or array move instructions (often named `COP`/`Copy`, `BLKMOV`, or platform-specific equivalents) transfer a contiguous range of elements — such as an entire array, or a specified number of contiguous memory elements — from a source range to a destination range in a single instruction execution.
- Typically requires specifying the source starting address, destination starting address, and the number of elements (length) to transfer.

**Typical Application**

Copying an entire recipe data structure (an array of setpoints) from a "staging" area (where an operator or recipe management system has written new values) into the "active" area actually used by running control logic, ensuring the transfer occurs atomically from the perspective of the rest of the program (i.e., within a single scan, avoiding a state where the active array contains a mix of old and new values).

**Example**



```
—| |———[COP: RecipeStaging[0], RecipeActive[0], 20]———
 LoadRecipeCmd
```

Copies 20 contiguous elements from `RecipeStaging` into `RecipeActive` in a single scan.

**Key Points**

- Performing a block copy within a single instruction execution, rather than element-by-element using multiple individual `MOV` instructions across several scans, ensures the destination structure is updated consistently and atomically relative to the rest of the program's logic reading from it in the same or later rungs of that same scan.
- Care must be taken that the specified length does not exceed the bounds of either the source or destination array; exceeding array bounds is a common cause of runtime faults or, on less strict platforms, unintended overwriting of adjacent memory. [Inference — general safe-programming practice; exact platform behavior on out-of-bounds access varies]

### File/Array-to-Word and Word-to-Array Instructions

**Key Points**

- Some platforms (particularly those with a legacy PLC-5/SLC-500 heritage, such as certain Rockwell instruction sets) provide specialized instructions for transferring data between array-like "file" structures and individual words, often with built-in indexing/pointer support for sequential access (e.g., FIFO/LIFO load and unload instructions, discussed separately as their own dedicated topic in many curricula).
- These specialized instructions are functionally related to, but distinct from, generic block move instructions in that they typically manage an internal position pointer automatically, rather than requiring the programmer to specify explicit source/destination indices on each execution.

### Data Type and Structure Compatibility

**Key Points**

- Moving data between variables of different sizes (e.g., a `SINT` [8-bit] into a `DINT` [32-bit] destination) is generally supported with automatic sign extension or zero-padding on most platforms, but moving in the reverse direction (a larger type into a smaller destination) risks data truncation or loss of the most-significant bits/precision, and may require an explicit, deliberate conversion instruction rather than a direct move to make the potential data loss visible in the program's logic.
- Moving entire structured data types (e.g., a user-defined structure/UDT containing multiple named members) in a single instruction is supported on many modern platforms, provided the source and destination are declared as the exact same structure type; this is a more portable and less error-prone alternative to moving each member individually. [Inference — capability varies by platform and IEC 61131-3 compliance level]

### Execution Timing and Scan-Cycle Considerations

**Key Points**

- A move instruction executes to completion within the single scan in which its enable condition is evaluated `TRUE`; there is generally no partial or multi-scan execution for standard scalar or reasonably-sized block moves, meaning the destination reflects the fully updated value immediately upon that scan's completion of program execution (though the physical output write-out, if applicable, still occurs during the standard output-write phase of the scan).
- Very large block transfers, on some platforms, may have documented scan-time impact considerations, since the transfer work still occurs within the bounded time of a single scan; extremely large array copies could, on resource-constrained processors, measurably extend scan time. [Inference — platform/hardware-dependent, verify against target processor specifications for very large transfers]

### Diagram: Recipe Load via Block Copy

```mermaid
flowchart LR
    A[Operator/HMI writes new setpoints] --> B[RecipeStaging Array]
    C[LoadRecipeCmd = TRUE] --> D[COP Block Move Instruction]
    B --> D
    D --> E[RecipeActive Array]
    E --> F[Running Control Logic Reads Active Values]
```

### Common Errors and Pitfalls

**Key Points**

- **Element-by-element copying instead of a block move for structured data**: Using multiple individual `MOV` instructions to copy an array or structure piecemeal, across separate rungs, risks the destination reflecting a partially-updated (inconsistent) state if downstream logic reads it mid-transfer within a scan boundary that spans multiple rungs of sequential moves; a single block/structure move instruction avoids this.
- **Truncation on narrowing moves**: Moving a larger data type into a smaller destination without an explicit, deliberate conversion can silently discard significant bits, producing an incorrect value with no immediate indication of the loss.
- **Out-of-bounds block transfers**: Specifying a transfer length that exceeds the source or destination array's actual declared size can cause a runtime fault or unintended memory overwrite, depending on platform behavior.
- **Overlapping source/destination ranges in block moves**: Some platforms do not correctly support block moves where the source and destination ranges overlap in memory; verify platform-specific behavior before relying on such a transfer. [Unverified — vendor-specific behavior]

**Next Steps**

- FIFO and LIFO Load/Unload Instructions
- Data Types and Type Conversion in IEC 61131-3
- Array and Structure (UDT) Data Handling
- Recipe Management and HMI Data Integration
- Math and Arithmetic Instructions
- Indirect Addressing and Indexed Data Access