## Overview of the IEC 61131-3 Standard


### Overview

IEC 61131-3 is the internationally recognized standard defining programming languages for programmable controllers, published by the International Electrotechnical Commission. It establishes a common framework of five programming languages, shared data typing conventions, and program organization concepts intended to bring greater consistency, portability, and structure to industrial control programming across different manufacturers' platforms.

### Key Points

- IEC 61131-3 is part of the broader IEC 61131 series, which also covers general information, equipment requirements, and communications for programmable controllers.
- The standard defines **five programming languages**: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL), and Sequential Function Chart (SFC).
- The standard also defines common elements shared across languages: data types, variable declaration conventions, and program organization units (programs, function blocks, and functions).
- While IEC 61131-3 promotes conceptual consistency, practical code portability between different manufacturers' platforms remains limited due to vendor-specific extensions, addressing schemes, and hardware configuration differences.

### The IEC 61131 Series Structure

| Part | Title/Focus |
| --- | --- |
| IEC 61131-1 | General information and definitions |
| IEC 61131-2 | Equipment requirements and tests |
| IEC 61131-3 | Programming languages |
| IEC 61131-4 | User guidelines |
| IEC 61131-5 | Communications |
| IEC 61131-8 | Guidelines for the application and implementation of programming languages |

[Unverified] The complete list of IEC 61131 parts and their exact current status (some parts have been withdrawn, revised, or reorganized over successive editions) should be verified against the current official IEC publication catalog, as standards documents are periodically revised and parts can be added, merged, or withdrawn over time.

### The Five IEC 61131-3 Programming Languages

```mermaid
flowchart TD
    A[IEC 61131-3 Languages] --> B[Ladder Diagram - LD]
    A --> C[Function Block Diagram - FBD]
    A --> D[Structured Text - ST]
    A --> E[Instruction List - IL]
    A --> F[Sequential Function Chart - SFC]
    B --> B1[Graphical - relay logic style]
    C --> C1[Graphical - interconnected blocks]
    D --> D1[Textual - Pascal-like syntax]
    E --> E1[Textual - low-level, assembly-like]
    F --> F1[Graphical - state/sequence based]
```

**Ladder Diagram (LD)** — A graphical language modeled after electrical relay logic circuit diagrams, using contacts and coils. Widely favored for its intuitive resemblance to physical relay control systems familiar to electricians and maintenance technicians.

**Function Block Diagram (FBD)** — A graphical language representing logic as interconnected blocks, where each block performs a specific function (e.g., a timer, a math operation, a PID controller), with signal flow depicted through connecting lines between block inputs and outputs.

**Structured Text (ST)** — A textual, high-level programming language with syntax resembling Pascal, supporting constructs such as IF/THEN/ELSE conditionals, FOR/WHILE loops, and complex mathematical expressions, well suited to complex calculations and algorithmic logic that would be cumbersome to express graphically.

**Instruction List (IL)** — A textual, low-level language resembling assembly language, using simple mnemonic instructions executed sequentially. [Unverified] Instruction List was deprecated in the 2013 edition (IEC 61131-3:2013) of the standard, though it may still be supported by some legacy platforms or specific manufacturer implementations; its current status and level of ongoing support should be verified against both the current standard edition and the specific platform in question.

**Sequential Function Chart (SFC)** — A graphical language representing a process as a series of steps and transitions, well suited to describing sequential, state-based processes such as batch operations, where the system moves through a defined sequence of stages based on transition conditions.

### Common Elements Defined by the Standard

Beyond the five languages themselves, IEC 61131-3 defines shared conceptual elements intended to apply consistently regardless of which language a given piece of logic is written in:

**Data Types**

The standard defines a common set of elementary data types (BOOL, SINT, INT, DINT, REAL, STRING, TIME, and others) intended to provide a consistent typing foundation across compliant platforms, though [Inference] the exact set of supported data types, their precise bit-widths, and any manufacturer-specific extensions beyond the standard's baseline set vary in practice across different platforms' implementations.

**Program Organization Units (POUs)**

- **Programs** — the top-level executable logic unit
- **Function Blocks** — reusable logic blocks that maintain internal state (memory) between calls, commonly used for standardized functions like motor control, timers, or PID loops
- **Functions** — reusable logic blocks that do not maintain internal state, producing output based solely on their current input values, conceptually similar to mathematical functions

```mermaid
flowchart TD
    A[Program Organization Units - POUs] --> B[Programs]
    A --> C[Function Blocks]
    A --> D[Functions]
    C --> C1[Maintains internal state/memory]
    D --> D1[No internal state - output depends only on current inputs]
```

**Variable Declaration Conventions**

The standard defines conventions for declaring variables with defined scope (local, global) and defined data types, intended to bring more structured, software-engineering-style variable management to PLC programming compared to older, purely address-based conventions common in earlier-generation platforms.

### Language Selection Considerations

Different languages within the IEC 61131-3 framework suit different types of logic:

| Language | Well-Suited For | Less Well-Suited For |
| --- | --- | --- |
| Ladder Diagram | Simple discrete logic, interlocking, relay-style control familiar to electricians | Complex math, string handling, sequential state machines |
| Function Block Diagram | Signal flow-oriented logic, reusable standardized function blocks | Highly conditional/branching logic |
| Structured Text | Complex calculations, algorithms, string/array manipulation | Simple discrete on/off logic (often more verbose than Ladder equivalent) |
| Sequential Function Chart | Batch processes, sequential state machines, step-based operations | Continuous, non-sequential control logic |

[Inference] Many real-world PLC programs combine multiple languages within a single project — for example, using SFC to organize the overall sequence of a batch process, with each individual step's detailed logic written in Ladder Diagram or Structured Text — leveraging each language's particular strengths for different portions of the overall application, rather than committing to a single language exclusively throughout an entire project.

### Manufacturer Implementation Variance

While IEC 61131-3 establishes a common conceptual framework, [Inference] actual implementation details vary meaningfully across manufacturers:

- Not all five languages are necessarily supported on every platform or every CPU tier within a manufacturer's product line
- Vendor-specific instruction sets, function blocks, and data type extensions beyond the standard's baseline are common and not portable to other manufacturers' platforms
- Programming software environments differ substantially in their user interface, project organization conventions, and specific tooling, even when nominally supporting the same underlying IEC 61131-3 languages

This means that while the conceptual language definitions are broadly consistent across compliant platforms, direct code portability between different manufacturers' systems (e.g., migrating a Ladder Diagram program from a Siemens platform to a Rockwell platform) typically requires substantial rework rather than a simple direct transfer, due to differences in addressing, available instructions, and platform-specific conventions.

### IEC 61131-3 Ecosystem Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">IEC 61131-3 Common Framework (svg_diagram)</text>
<rect x="250" y="50" width="200" height="50" fill="none" stroke="#333" stroke-width="2" rx="6" />
<text x="350" y="80" text-anchor="middle" font-size="12">IEC 61131-3 Standard</text>
<line x1="350" y1="100" x2="120" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="280" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="420" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="580" y2="150" stroke="#333" stroke-width="1.5" />
<rect x="40" y="150" width="160" height="40" fill="none" stroke="#2b6cb0" stroke-width="1.5" />
<text x="120" y="175" text-anchor="middle" font-size="10">Rockwell Studio 5000</text>
<rect x="200" y="150" width="160" height="40" fill="none" stroke="#2f855a" stroke-width="1.5" />
<text x="280" y="175" text-anchor="middle" font-size="10">Siemens TIA Portal</text>
<rect x="360" y="150" width="160" height="40" fill="none" stroke="#b83280" stroke-width="1.5" />
<text x="440" y="175" text-anchor="middle" font-size="10">Mitsubishi GX Works3</text>
<rect x="500" y="150" width="160" height="40" fill="none" stroke="#c05621" stroke-width="1.5" />
<text x="580" y="175" text-anchor="middle" font-size="10">Omron Sysmac Studio</text>
<text x="350" y="220" text-anchor="middle" font-size="11" fill="#555">Common language concepts, vendor-specific implementation details</text>
</svg>

### Historical Context and Adoption

[Inference] IEC 61131-3 emerged from an industry-wide recognition of the fragmentation and inconsistency in PLC programming approaches that existed prior to its establishment, with the goal of bringing greater standardization, portability of programmer skill (if not always direct code portability), and software-engineering discipline to industrial control programming. Its adoption across major manufacturers has been substantial, though the degree and specifics of compliance, along with the particular subset of the standard's features actually implemented, vary across different platforms and product generations.

### Conclusion

IEC 61131-3 provides the foundational international standard defining the five programming languages and common structural conventions used across the majority of modern PLC platforms. While the standard promotes conceptual consistency in language design, data typing, and program organization, practical implementation details, available instruction sets, and code portability remain significantly manufacturer-specific, meaning engineers working across multiple platforms must still learn each specific environment's particular conventions and capabilities despite the shared underlying standard.

**Related Topics**

- Ladder Diagram Programming Fundamentals
- Structured Text Programming Fundamentals
- Function Block Diagram Programming
- Sequential Function Chart Programming
- Program Organization Units: Programs, Function Blocks, and Functions
- Major PLC Manufacturers and Platform Ecosystems