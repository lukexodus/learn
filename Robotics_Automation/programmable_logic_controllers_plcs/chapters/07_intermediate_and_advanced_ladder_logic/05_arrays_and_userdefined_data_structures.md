## Arrays and User-Defined Data Structures


### Overview

Arrays and user-defined data structures (UDTs, also called Structures or STRUCT types depending on platform terminology) are IEC 61131-3 data organization constructs that allow related data elements to be grouped and managed collectively rather than as isolated individual variables. Arrays group multiple elements of the *same* data type under a single indexable name; structures group multiple, potentially *different*, named data types under a single composite variable. Together, these constructs are essential for building maintainable, scalable programs that model real-world equipment and processes with repeating or naturally composite characteristics.

### Arrays

**Definition**

An array is an ordered, indexed collection of elements, all of the same declared data type, referenced by a single base name and an index (or multiple indices, for multi-dimensional arrays).

**Declaration Syntax (IEC 61131-3 Structured Text style)**



```
TankLevels : ARRAY[0..19] OF REAL;
```

Declares an array of 20 `REAL` elements, indexed from `0` to `19`, accessed individually as `TankLevels[0]` through `TankLevels[19]`.

**Key Points**

- Array indexing conventions (zero-based vs. one-based) vary by platform: IEC 61131-3-compliant declarations explicitly specify the bounds (`ARRAY[0..19]` or `ARRAY[1..20]`, for example), while some vendor-specific legacy addressing schemes have their own fixed conventions; always confirm the declared or platform-default bounds before assuming zero- or one-based indexing. [Inference — convention varies by platform and declaration]
- Multi-dimensional arrays (e.g., `ARRAY[0..9, 0..4] OF INT` representing a 10x5 grid) are supported on most modern IEC 61131-3-compliant platforms, useful for representing tabular data such as a grid of sensor values across multiple zones and levels.
- Arrays are commonly combined with indexed addressing (a separate, related topic) to allow a single set of rungs to process every element of the array sequentially, rather than requiring one dedicated rung per element.

### User-Defined Structures (UDTs)

**Definition**

A structure (UDT, or `STRUCT` in IEC 61131-3 terms) is a composite data type defined by the programmer, grouping multiple named members — which may each be of different data types, including other structures or arrays — under a single type name that can then be used to declare variables.

**Declaration Syntax**



```
TYPE MotorData :
STRUCT
    Running     : BOOL;
    FaultCode   : INT;
    RunHours    : REAL;
    Speed       : REAL;
END_STRUCT
END_TYPE
```

Once defined, this structure type can be used to declare individual variables:



```
Conveyor1 : MotorData;
Conveyor2 : MotorData;
```

Each instance (`Conveyor1`, `Conveyor2`) has its own independent copy of all four members, accessed via dot notation: `Conveyor1.Running`, `Conveyor1.FaultCode`, and so on.

**Key Points**

- Structures model naturally composite, real-world entities — a single motor, a single tank, a single station — where several related data points logically belong together and are conceptually always handled as a unit.
- Structures can be nested: a structure member can itself be another structure type, allowing hierarchical data models (e.g., a `Station` structure containing a `Motor` structure and a `Sensor` structure as members).
- Structures significantly improve program readability and consistency compared to declaring the equivalent data as separate, individually-named flat variables (e.g., `Conveyor1_Running`, `Conveyor1_FaultCode`, `Conveyor1_RunHours` as unrelated tags) — with a structure, the relationship between the related data points is explicit and self-documenting in the type definition itself.

### Arrays of Structures

**Behavior**

Arrays and structures combine naturally: an array can be declared where each element is itself a structure, modeling a collection of identically-structured entities.

**Declaration Example**



```
Conveyors : ARRAY[0..9] OF MotorData;
```

Declares 10 instances of the `MotorData` structure, accessed as `Conveyors[0].Running`, `Conveyors[3].FaultCode`, `Conveyors[7].RunHours`, and so on.

**Typical Application**

Modeling a facility with many structurally identical pieces of equipment (10 identical conveyor motors, 20 identical tank stations) where each instance requires the same set of tracked data points, combined with indexed addressing to allow a single set of rungs to scan through all instances sequentially rather than duplicating logic per instance.

**Key Points**

- Arrays of structures are one of the most powerful and commonly used data organization patterns in scalable industrial control programs, directly supporting the combination of modular subroutine calls (passing `Conveyors[Index]` as a parameter) with indexed scanning logic.

### Structures Containing Arrays

**Behavior**

The reverse composition is also supported: a structure member can itself be an array, useful when a single conceptual entity contains an inherently repeating internal element.

**Declaration Example**



```
TYPE BatchRecipe :
STRUCT
    RecipeName    : STRING[20];
    Setpoints     : ARRAY[0..9] OF REAL;
    StepDurations : ARRAY[0..9] OF TIME;
END_STRUCT
END_TYPE
```

Models a single recipe containing a name and two parallel 10-element arrays representing per-step setpoints and durations.

### Data Transfer and Manipulation

**Key Points**

- Many platforms support moving or copying an entire structure (or an entire array) in a single instruction, provided source and destination are declared as the exact same type — this is generally preferable to moving individual members one at a time, both for code brevity and to help ensure atomic, consistent updates within a single scan.
- Passing an entire structure (or a single array element that is itself a structure) as a parameter to a subroutine or function block call allows generic, reusable logic to operate on whichever specific instance is passed, a pattern frequently combined with indexed addressing to process an array of structures using shared logic.

### Diagram: Composite Data Model Example

```mermaid
flowchart TD
    A[Conveyors: ARRAY of 10 MotorData structures] --> B[Conveyors 0]
    A --> C[Conveyors 1]
    A --> D[Conveyors ... 9]
    B --> B1[Running: BOOL]
    B --> B2[FaultCode: INT]
    B --> B3[RunHours: REAL]
    B --> B4[Speed: REAL]
```

### Practical Example: Scanning an Array of Structures for Faults



```
—| |———[GT: Conveyors[ScanIndex].FaultCode, 0]———(S)—
 ScanEnable                                          AnyConveyorFaulted

—| |———[ADD: ScanIndex, 1, ScanIndex]———
 ScanStepTrigger

—[GE: ScanIndex, 10]————[MOV: 0, ScanIndex]———
```

A single pair of rungs cycles through all 10 `Conveyors` array elements, checking each structure's `FaultCode` member, rather than requiring 10 separate hard-coded comparison rungs.

### Design Considerations

**Key Points**

- Defining a structure type once and reusing it across many instances (rather than declaring each equipment item's data points as independent, unrelated flat variables) substantially improves long-term maintainability: adding a new tracked data point to the structure definition automatically extends every instance, rather than requiring the programmer to manually add a corresponding new variable for every individual piece of equipment.
- Array bounds should be sized with reasonable headroom for anticipated future expansion (e.g., declaring an array for 24 stations when the current facility has 20), since resizing a declared array's bounds after extensive program logic already references specific indices can require significant rework on some platforms, particularly those without dynamic array resizing support. [Inference — general software-maintainability practice]
- Naming conventions for structure types and their members should be clear and consistent across a project, since structure member names are extensively reused across every instance and appear throughout the program wherever that structure type is referenced.

### Common Errors and Pitfalls

**Key Points**

- **Flat variable proliferation instead of structuring**: Declaring many individually-named, unrelated flat variables to represent what is conceptually a single composite entity (e.g., separate tags for `Motor1Running`, `Motor1Fault`, `Motor1Hours` rather than a single `Motor1 : MotorData` structure) leads to harder-to-maintain, less scalable programs as the number of equipment instances grows.
- **Index out of bounds on arrays of structures**: As with simple indexed addressing, failing to bounds-check a calculated index used to access an array of structures risks accessing an undefined or unintended structure instance.
- **Inconsistent structure definitions across a project**: Defining superficially similar but subtly inconsistent structure types for what should be the same conceptual entity (e.g., two slightly different `MotorData` definitions in different parts of a large project) undermines the reusability and consistency benefits structures are meant to provide.
- **Underestimating future array sizing needs**: Declaring an array sized exactly to current requirements, with no headroom for anticipated facility expansion, can require substantial rework later if the array's bounds must be increased after extensive logic already references specific fixed indices. [Inference — general best-practice recommendation]

**Next Steps**

- Indirect and Indexed Addressing
- Data Move and Copy Instructions
- Function Blocks and Program Organizational Units (POUs)
- Recipe Management and HMI Data Integration
- Structured Text (ST) Language Fundamentals
- Jump, Label, and Subroutine Instructions