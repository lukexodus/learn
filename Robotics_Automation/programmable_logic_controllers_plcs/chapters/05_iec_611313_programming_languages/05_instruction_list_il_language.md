## Instruction List (IL) Language

### Overview

Instruction List is a low-level, textual programming language defined in earlier editions of IEC 61131-3, resembling assembly language in its structure and execution model. Each instruction typically performs a single, simple operation against an implicit "current result" register, with instructions executed sequentially from top to bottom. While historically significant and still encountered in legacy systems, Instruction List has declined substantially in usage and was deprecated in later editions of the standard.

### Key Points

- Instruction List uses simple, mnemonic-style instructions (LD, AND, OR, ST, and others) operating against an implicit accumulator-style "current result," conceptually similar to low-level assembly language programming.
- [Unverified] Instruction List was deprecated in the IEC 61131-3:2013 edition of the standard, though its exact removal timeline, the specific edition in which deprecation occurred, and its continued availability on legacy or specific manufacturer platforms should be verified against current standard documentation and the specific platform in question.
- IL sees minimal use in new program development today, having been largely superseded by Structured Text for textual programming and by Ladder Diagram/Function Block Diagram for graphical programming.
- Understanding basic IL concepts remains useful primarily for maintaining or troubleshooting legacy systems still running IL-based logic, rather than for new application development.

### Basic Instruction List Syntax

IL instructions typically follow a pattern of an **operator** (the instruction mnemonic) followed by an **operand** (the variable or value being acted upon), executed sequentially against an implicit current result value.

**Common Basic Instructions:**

| Instruction | Function |
| --- | --- |
| LD | Load the operand's value into the current result |
| ST | Store the current result into the operand |
| AND | Logical AND the current result with the operand |
| OR | Logical OR the current result with the operand |
| NOT | Logically invert the current result |
| ADD | Add the operand to the current result |
| SUB | Subtract the operand from the current result |
| JMP | Jump to a specified label |
| CAL | Call a specified function block |

### Example: Simple AND Logic in Instruction List

Representing the same logic as a basic Ladder Diagram AND rung (`Start_PB AND NOT Stop_PB → Motor_Run`):

```plaintext
LD    Start_PB
ANDN  Stop_PB
ST    Motor_Run
```

**Line-by-line interpretation:**

1. `LD Start_PB` — load the value of `Start_PB` into the current result
2. `ANDN Stop_PB` — logically AND the current result with the inverted (NOT) value of `Stop_PB`
3. `ST Motor_Run` — store the resulting current result value into `Motor_Run`

```mermaid
flowchart TD
    A["LD Start_PB - Load into current result"] --> B["ANDN Stop_PB - AND with inverted Stop_PB"]
    B --> C["ST Motor_Run - Store result to Motor_Run"]
```

### IL Instruction Flow Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 200">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">IL Sequential Instruction Execution (svg_diagram)</text>
<rect x="60" y="60" width="180" height="50" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="150" y="90" text-anchor="middle" font-size="11">LD Start_PB</text>
<line x1="240" y1="85" x2="280" y2="85" stroke="#333" stroke-width="2" />
<rect x="280" y="60" width="180" height="50" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="370" y="90" text-anchor="middle" font-size="11">ANDN Stop_PB</text>
<line x1="460" y1="85" x2="500" y2="85" stroke="#333" stroke-width="2" />
<rect x="500" y="60" width="160" height="50" fill="none" stroke="#b83280" stroke-width="2" />
<text x="580" y="90" text-anchor="middle" font-size="11">ST Motor_Run</text>
<text x="350" y="150" text-anchor="middle" font-size="11" fill="#555">Each instruction operates on the "current result" register sequentially</text>
</svg>

### Parenthesization and Complex Expressions

IL supports parenthesized expressions to handle logic more complex than simple sequential AND/OR chains, allowing sub-expressions to be evaluated as grouped units:

```plaintext
LD    Auto_Mode
AND(  Process_Ready
OR    Manual_Override
)
ST    Permit_Run
```

[Unverified] The exact parenthesization syntax and support for complex nested expressions varies across different manufacturers' IL implementations, and this represents a general conceptual example of the pattern rather than a guaranteed universal syntax across all platforms that historically supported IL.

### Function Block Calls in IL

```plaintext
CAL   My_Timer(IN := Start_Condition, PT := T#5s)
LD    My_Timer.Q
ST    Process_Step_Complete
```

This example calls a timer function block instance, then loads its `Q` (done) output into the current result before storing it to another variable.

### Historical Context and Decline in Usage

[Inference] Instruction List's assembly-language-like structure made it historically relevant in earlier-generation PLC platforms with more limited processing power and memory, where a compact, low-level instruction format offered efficiency advantages. As PLC hardware capability increased substantially over subsequent generations, the practical need for IL's low-level efficiency diminished, while its lower readability and higher error-proneness compared to Ladder Diagram or Structured Text became comparatively more significant drawbacks, contributing to its declining adoption for new program development and its eventual formal deprecation within the IEC 61131-3 standard itself.

### Why IL Was Deprecated

[Inference] Several general factors are commonly cited in industry discussion regarding IL's decline and eventual deprecation, though the standard's official deprecation rationale should be verified against IEC's own published documentation:

- **Reduced readability** compared to graphical languages (Ladder Diagram, Function Block Diagram) or higher-level textual languages (Structured Text), making IL programs comparatively harder to review, troubleshoot, and maintain, particularly for personnel without a strong assembly-language background
- **Higher error-proneness** due to its low-level, sequential-register-based execution model, where a single misplaced or incorrect instruction can be less immediately obvious than an equivalent error in a graphical rung or a higher-level Structured Text conditional statement
- **Reduced practical necessity** for a low-level, compact instruction format as PLC hardware processing power and memory capacity increased substantially over successive hardware generations, diminishing IL's original efficiency-driven advantage

### IL vs. Structured Text Comparison

| Aspect | Instruction List | Structured Text |
| --- | --- | --- |
| Abstraction Level | Low-level, assembly-like | High-level, Pascal-like |
| Readability | Lower — sequential register-based operations | Higher — expressive conditional/loop constructs |
| Complex Expression Handling | Requires parenthesization workarounds | Natural expression syntax |
| Current Standard Status | Deprecated in IEC 61131-3:2013 [Unverified — confirm against current standard edition] | Actively supported and widely used |
| Typical Modern Use | Legacy system maintenance only | New application development |

### Practical Relevance Today

[Unverified] The degree to which IL remains actually available or actively used varies significantly by platform and installed base; some currently deployed legacy systems may still contain IL-based logic requiring maintenance, and certain platforms may retain IL support for backward compatibility even though new development is discouraged or the language option is no longer prominently offered in current programming software versions. Engineers encountering an older system should verify with the specific platform's documentation whether IL is present, supported, and how the specific IL dialect used by that platform differs from the general conceptual examples presented here.

### Practical Guidance for Encountering Legacy IL Code

- Recognize the basic instruction mnemonics (LD, ST, AND, OR, ANDN, ORN, ADD, SUB) and their general sequential, current-result-based execution model
- Understand that IL logic can typically be conceptually translated to an equivalent Ladder Diagram or Structured Text representation, which may aid comprehension for personnel more familiar with those languages
- When maintaining a legacy system containing IL logic, verify whether the current programming software still supports viewing/editing IL directly, or whether migration to a currently supported language would be necessary for any required modifications
- Approach IL code modification cautiously, given its lower readability and higher potential for subtle errors compared to more modern language alternatives

### Conclusion

Instruction List represents the low-level, assembly-language-style member of the IEC 61131-3 language family, historically relevant when PLC hardware constraints favored compact, low-level instruction formats. Its formal deprecation in later standard editions and substantial decline in new-development usage reflect both increased hardware capability reducing the need for its efficiency advantages and a broader industry preference for the improved readability and maintainability offered by Ladder Diagram, Function Block Diagram, and Structured Text. Practical relevance today is largely confined to understanding and maintaining legacy systems rather than new application development.

**Related Topics**

- Overview of the IEC 61131-3 Standard
- Ladder Diagram (LD) Language
- Structured Text (ST) Language
- Legacy PLC Platform Migration Considerations
- Program Organization Units: Programs, Function Blocks, and Functions
- Boolean Logic and Truth Tables