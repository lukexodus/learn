## Indirect and Indexed Addressing


### Overview

Indirect and indexed addressing are techniques that allow a ladder logic instruction to reference memory dynamically at runtime, rather than through a fixed, hard-coded address determined at program-write time. Instead of an instruction operand pointing to a single, permanently specified variable, the operand's effective address is computed using the value of another variable (an index or pointer), allowing the same instruction to act on different memory locations depending on runtime conditions. This capability is foundational to working efficiently with arrays, tables, and repetitive data structures.

### Direct Addressing (Baseline for Comparison)

**Key Points**

- In standard direct addressing, an instruction operand refers to one specific, fixed memory location determined entirely at program-write time (e.g., `MOV(SourceValue, Tank[3].Level)` always and only ever addresses element 3 of the `Tank` array).
- Direct addressing is simple and readable but requires a separate, explicitly written instruction (or rung) for every individual element that must be processed, which becomes impractical for large arrays or tables.

### Indexed Addressing

**Behavior**

Indexed addressing uses the value of a separate integer variable (the index) to select which element of an array or table an instruction operates on, at the moment the instruction executes.

**Typical Notation**



```
Tank[Index].Level
```

Where `Index` is itself a variable whose current value (e.g., `3`) determines which array element (`Tank[3]`) is actually accessed when the instruction executes.

**Graphical Representation**



```
—| |———[MOV: NewSetpoint, Tank[Index].Setpoint]———
 UpdateEnable
```

If `Index` currently holds the value `5`, this instruction updates `Tank[5].Setpoint`; if a prior rung changes `Index` to `2` before this rung executes in the same scan, the instruction instead updates `Tank[2].Setpoint`.

**Typical Application**

Iterating through a series of similarly-structured elements — such as cycling through 20 identical tank structures to check each one's alarm condition — using a single set of rungs combined with an incrementing index variable, rather than writing 20 near-duplicate rungs (one hard-coded per tank).

**Example: Sequential Scan Pattern**



```
—| |———[GT: Tank[ScanIndex].Level, Tank[ScanIndex].HighAlarmSP]———(S)—
 ScanEnable                                                          AnyTankAlarm

—| |———[ADD: ScanIndex, 1, ScanIndex]———
 ScanStepTrigger

—[GE: ScanIndex, 20]————[MOV: 0, ScanIndex]———
```

`ScanIndex` cycles through values 0–19 across successive triggers, causing the same comparison rung to check each tank in turn, and resets to 0 upon reaching the array's bound.

### Indirect Addressing (Pointer-Based)

**Behavior**

Indirect addressing goes one step further: rather than an index selecting an array element, a pointer variable holds the actual memory address (or a reference) of another variable, and the instruction dereferences that pointer to access the target's value.

**Key Points**

- The terminology and exact mechanism for indirect/pointer addressing vary significantly across platforms — some IEC 61131-3-compliant environments provide explicit `POINTER TO` data types and dereferencing operators (commonly `^` in Structured Text), while other, particularly legacy or Rockwell-heritage platforms, achieve similar effects through indirect addressing syntax embedded directly within an instruction's address field (e.g., referencing an address stored in another word). [Inference — mechanism and syntax are platform-specific; verify against target platform documentation]
- Indirect addressing via true pointers is more commonly encountered in Structured Text or Function Block implementations than in pure Ladder Diagram, since Ladder's graphical contact/coil paradigm does not map as naturally onto explicit pointer dereferencing; when indirect memory access is needed within a Ladder-heavy program, it is often implemented by embedding a small ST network or calling a function block that internally uses pointers, rather than expressing raw pointer dereferencing directly on a rung. [Inference — general platform design pattern, not a universal rule]

### Comparison: Indexed vs. Indirect Addressing

| Aspect | Indexed Addressing | Indirect (Pointer) Addressing |
| --- | --- | --- |
| Mechanism | An integer index selects an element within a known array | A pointer variable holds the address of a target, which is dereferenced |
| Typical use | Iterating through arrays/tables of similar structures | Passing references to data between subroutines/function blocks, dynamic memory access |
| Common in pure Ladder Diagram | Yes, widely used and well-supported graphically | Less common directly; often implemented via ST or function blocks internally |
| Data structure requirement | Requires a defined array with known bounds | Can reference arbitrary memory locations, not limited to a pre-defined array |

### Bounds Checking and Safety Considerations

**Key Points**

- Because the index or pointer value is computed at runtime, it is possible for calculated logic to produce an index value outside the valid bounds of the target array, or a pointer referencing unintended memory — this is one of the most significant risks associated with indexed/indirect addressing compared to direct addressing, where the compiler can validate the address at program-write time.
- Well-designed indexed logic includes explicit bounds-checking (a comparison instruction verifying the index is within the valid `0` to `ArraySize-1` range) before the index is used in an addressing operation, clamping or resetting the index to a safe value if it falls outside the expected range.
- Some platforms provide automatic runtime bounds checking on array accesses (faulting the controller if an out-of-bounds index is used), while others do not, silently accessing whatever memory location the out-of-bounds calculation happens to compute — the specific behavior is a critical platform characteristic to understand before relying heavily on indexed addressing in a safety- or reliability-sensitive application. [Inference — verify platform-specific bounds-checking behavior]

**Example: Guarded Indexing**



```
—[GE: ScanIndex, 0]——[LT: ScanIndex, 20]———[MOV: Tank[ScanIndex].Level, DisplayValue]———
```

The index is validated to be within the valid `0`–`19` range before being used to address the array, preventing an out-of-bounds access.

### Typical Applications Summary

- **Recipe/parameter tables**: Selecting among a set of predefined recipe parameter sets using a recipe-number index.
- **Multi-instance equipment scanning**: Cycling logic through multiple, structurally identical pieces of equipment (tanks, motors, stations) using a single set of rungs and an incrementing index.
- **Data logging/history buffers**: Writing sequential samples into a circular buffer array, using an index that increments and wraps around at the buffer's length.
- **Alarm/event table management**: Searching or writing into an array-based alarm/event log using an index that tracks the current read or write position.

### Diagram: Indexed Array Access Flow

```mermaid
flowchart TD
    A[ScanIndex Value] --> B{Bounds Check: 0 <= Index < ArraySize?}
    B -->|Valid| C[Access Tank Array Element at Index]
    B -->|Invalid| D[Clamp or Reset Index to Safe Value]
    D --> C
    C --> E[Instruction Operates on Tank at Index]
    E --> F[Increment/Update Index for Next Cycle]
    F --> A
```

### Common Errors and Pitfalls

**Key Points**

- **Missing bounds checking**: Omitting an explicit range check on a calculated index before using it in an addressing operation is the single most common source of indexed-addressing-related faults or, on platforms without automatic bounds checking, silent access to unintended memory.
- **Off-by-one errors at array boundaries**: Using an incorrect comparison operator (e.g., `GT` instead of `GE`) when validating index bounds relative to a zero-based array can cause the last valid element to be excluded or the first invalid element to be included.
- **Index not reset/reinitialized correctly**: Failing to properly reset an indexing variable at the appropriate point in a scanning or iteration sequence can cause the logic to skip elements, repeat elements, or never wrap back to the start as intended.
- **Confusing indexed and indirect addressing conceptually**: Treating pointer/reference-based indirect addressing (common in Structured Text) as functionally identical to simple array indexing can lead to confusion when working across languages within the same IEC 61131-3 project, since the two mechanisms, while related, have different underlying semantics and platform support characteristics.

**Next Steps**

- Data Move and Copy Instructions
- Array and Structure (UDT) Data Handling
- Structured Text (ST) Language Fundamentals
- Recipe Management and HMI Data Integration
- FIFO and LIFO Load/Unload Instructions
- Function Blocks and Program Organizational Units (POUs)