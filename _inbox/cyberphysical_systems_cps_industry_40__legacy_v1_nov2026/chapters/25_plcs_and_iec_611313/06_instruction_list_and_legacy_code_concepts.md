## Instruction List and Legacy Code Concepts


### Overview

Instruction List (IL) is a low-level textual programming language defined in IEC 61131-3. It resembles assembly language: each line holds one instruction that operates on a single implicit working register called the **accumulator** (also called the **current result**, **CR**). IL descends from vendor-specific mnemonic languages such as Siemens STL (Statement List), Mitsubishi and Omron mnemonic programming, and Allen-Bradley ladder-to-mnemonic dumps, which were the primary programming method on early handheld programmers with small displays.

IEC 61131-3 **deprecated IL in the 3rd edition (2013)**. The language was retained in the text for backward compatibility, but the standard marks it as deprecated, and the PLCopen community and most vendors recommend Structured Text (ST) for new text-based code. In Cyber-Physical Systems (CPS) and Industry 4.0, IL matters mainly for **maintaining, migrating, and reverse-engineering installed legacy code**, since a large installed base of machines and process plants still runs IL or vendor-specific mnemonic programs that must be understood, audited, ported, or retired.

IL executes inside the PLC **scan cycle**: inputs are copied into an input image, instructions execute line by line in written order, and results are copied to the output image. A value read before it is written in the same scan carries the previous scan's value.

**Key Points**

- IL is a **line-oriented, accumulator-based** language: one operator and at most one operand per instruction (extended operands are allowed for some calls).
- It is **deprecated** in IEC 61131-3 Edition 3, and support is shrinking in new engineering tools, though it remains widespread in installed systems.
- Legacy code concepts include vendor-specific dialects, direct addressing, global memory, jumps and labels, and undocumented behavior, all of which complicate migration.
- Migration to ST, FBD, or LD is usually **semantic** (preserve behavior) rather than syntactic (translate line by line).
- IEC 61131-3 standardizes IL syntax and semantics, while vendor dialects, instruction sets, and tool support vary. Verify behavior against the target platform's documentation.

---

### IL Fundamentals

#### Instruction Format

Each IL line has the form:



```
[Label:] Operator [Modifier] [Operand] [(* Comment *)]
```

```iecst
        LD    Start_PB        (* Load Start_PB into the accumulator *)
        OR    Motor_Run       (* CR := CR OR Motor_Run *)
        ANDN  Stop_PB         (* CR := CR AND NOT Stop_PB *)
        ST    Motor_Run       (* Store CR into Motor_Run *)
```

This is the classic seal-in start/stop circuit in IL. The accumulator holds the intermediate result, and each instruction updates it.

#### Execution Model: The Accumulator

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>IL Accumulator Execution Model (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">IL Accumulator Execution Model (svg_diagram)</text>
<rect x="40" y="50" width="200" height="200" rx="6" fill="#f5f7fa" stroke="#34495e" stroke-width="2" />
<text x="140" y="72" text-anchor="middle" font-weight="bold">Instruction stream</text>
<text x="60" y="105" font-family="monospace">LD A</text>
<text x="60" y="130" font-family="monospace">AND B</text>
<text x="60" y="155" font-family="monospace">OR C</text>
<text x="60" y="180" font-family="monospace">ST Y</text>
<rect x="300" y="100" width="150" height="90" rx="6" fill="#f9e79f" stroke="#7d6608" stroke-width="2" />
<text x="375" y="125" text-anchor="middle" font-weight="bold">Accumulator (CR)</text>
<text x="375" y="150" text-anchor="middle" font-size="11">single implicit register</text>
<text x="375" y="170" text-anchor="middle" font-size="11">typed: BOOL, INT, REAL...</text>
<rect x="510" y="50" width="200" height="200" rx="6" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<text x="610" y="72" text-anchor="middle" font-weight="bold">Data memory</text>
<text x="530" y="105" font-family="monospace">A, B, C (inputs)</text>
<text x="530" y="130" font-family="monospace">Y (output)</text>
<text x="530" y="155" font-family="monospace">%MW10 (marker)</text>
<line x1="240" y1="110" x2="300" y2="130" stroke="#000" stroke-width="2" />
<line x1="450" y1="145" x2="510" y2="145" stroke="#000" stroke-width="2" />
<line x1="510" y1="115" x2="450" y2="125" stroke="#000" stroke-width="2" />
<text x="380" y="275" text-anchor="middle" font-size="11" fill="#555">LD loads memory into CR, operators combine CR with an operand, ST writes CR back to memory</text>
</svg>

The accumulator takes the **data type** of the last value loaded. Operand types must match the accumulator type, or explicit conversion is required, consistent with IEC 61131-3 strong typing.

---

### Standard IL Operators

#### Core Operators (IEC 61131-3)

| Operator | Modifiers | Semantics |
| --- | --- | --- |
| `LD` | `N` | CR := operand (`LDN`: CR := NOT operand) |
| `ST` | `N` | operand := CR (`STN`: operand := NOT CR) |
| `S` |  | Set Boolean operand to TRUE if CR is TRUE |
| `R` |  | Reset Boolean operand to FALSE if CR is TRUE |
| `AND` / `&` | `N`, `(` | CR := CR AND operand |
| `OR` | `N`, `(` | CR := CR OR operand |
| `XOR` | `N`, `(` | CR := CR XOR operand |
| `NOT` |  | CR := NOT CR |
| `ADD`, `SUB`, `MUL`, `DIV`, `MOD` | `(` | Arithmetic on CR and operand |
| `GT`, `GE`, `EQ`, `NE`, `LE`, `LT` | `(` | CR := (CR comparison operand), a BOOL result |
| `JMP` | `C`, `N` | Jump to label (`JMPC`: if CR TRUE, `JMPCN`: if CR FALSE) |
| `CAL` | `C`, `N` | Call a function block instance (`CALC`, `CALCN` conditional) |
| `RET` | `C`, `N` | Return from POU (`RETC`, `RETCN` conditional) |
| `)` |  | Evaluate the deferred operation of the matching parenthesis |

Modifier meanings:

- **`N`**: negates the operand (or condition) before use.
- **`C`**: conditional on CR being TRUE.
- **`(`**: **deferred** operation, in which the operand is a parenthesized sub-expression evaluated first.

#### Parenthesized (Deferred) Expressions

```iecst
        LD    A
        AND(  B
        OR    C
        )
        ST    Y         (* Y := A AND (B OR C) *)
```

The parenthesis modifier defers the `AND` until the `)` instruction, so the sub-expression `B OR C` is evaluated first. Without parentheses, IL evaluates strictly **left to right** with no operator precedence, which is a frequent source of logic errors.

$$Y = A \cdot (B + C)$$

Compare with the unparenthesized sequence:

```iecst
        LD    A
        AND   B
        OR    C
        ST    Y         (* Y := (A AND B) OR C *)
```

$$Y = (A \cdot B) + C$$

**Key Points**

- IL has **no operator precedence**. Evaluation is sequential, and grouping requires explicit parentheses.
- Always reload with `LD` when starting a new expression, so stale accumulator contents do not leak into the next result.

---

### Control Flow: Jumps, Labels, and Calls

#### Labels and Jumps

```iecst
        LD    Enable
        JMPCN Skip         (* Jump to Skip if Enable is FALSE *)
        LD    Counter
        ADD   1
        ST    Counter
Skip:   LD    Done
        ST    Done_Out
```

Labels end with a colon and mark jump targets. `JMP` is an unconditional jump, and `JMPC` and `JMPCN` jump conditionally on the accumulator.

**Key Points**

- Jumps allow **backward** jumps, which can create loops that extend the scan time and trigger the **watchdog**. Bound any loop by a fixed iteration count.
- Heavy use of `JMP` produces **spaghetti code**, which is a primary maintainability problem in legacy IL programs.

#### Calling Function Blocks

IL invokes function blocks with `CAL` and named parameters, or by loading inputs first.

```iecst
PROGRAM Timing
VAR
    T1       : TON;
    Start_PB : BOOL;
    Lamp     : BOOL;
END_VAR

        CAL   T1(IN := Start_PB, PT := T#5s)   (* Formal call *)
        LD    T1.Q
        ST    Lamp
END_PROGRAM
```

The alternative **informal call** style loads each input and stores it:

```iecst
        LD    Start_PB
        ST    T1.IN
        LD    T#5s
        ST    T1.PT
        CAL   T1
        LD    T1.Q
        ST    Lamp
```

Each logical use of a function block requires its **own instance**, since the instance stores state between calls. Timers, counters, and edge detectors must be called **every scan** so their elapsed time and edge detection behave correctly.

#### Calling Functions

```iecst
        LD    Raw
        LIMIT 0, 100       (* Function call: operands follow the operator; verify tool syntax *)
        ST    Clamped
```

Function call syntax in IL varies between tools. Many tools use `LIMIT MN, IN, MX` with the accumulator as the first argument, while others require a formal `LIMIT(MN := 0, IN := Raw, MX := 100)` form. Check the target platform [Unverified for any given toolchain].

---

### Worked Example: Conveyor Control in IL

**Example**

**Requirements**

- Start and stop buttons control a conveyor motor with seal-in logic.
- An overload trip stops the motor.
- A photoeye counts parts, and after 10 parts the motor stops and a lamp turns on.

```iecst
PROGRAM Conveyor
VAR
    Start_PB     : BOOL;
    Stop_OK      : BOOL;     (* TRUE when stop circuit healthy (NC wiring) *)
    Overload_OK  : BOOL;     (* TRUE when overload healthy (NC wiring) *)
    Photoeye     : BOOL;
    Reset_PB     : BOOL;
    Conveyor_Run : BOOL;
    Batch_Lamp   : BOOL;
    Part_Counter : CTU;
END_VAR

(* Counter called every scan *)
        CAL   Part_Counter(CU := Photoeye, R := Reset_PB, PV := 10)

(* Conveyor run with seal-in and permissives *)
        LD    Start_PB
        OR    Conveyor_Run
        AND   Stop_OK
        AND   Overload_OK
        ANDN  Part_Counter.Q
        ST    Conveyor_Run

(* Batch lamp *)
        LD    Part_Counter.Q
        ST    Batch_Lamp
END_PROGRAM
```

**Output / behavior**

1. Pressing `Start_PB` loads TRUE into the accumulator, which is ANDed with the healthy-circuit permissives and stored into `Conveyor_Run`.
2. On the next scan, `OR Conveyor_Run` keeps the output on (the seal-in) after the button is released.
3. At 10 counted parts, `Part_Counter.Q` becomes TRUE, `ANDN Part_Counter.Q` drives the accumulator FALSE, and the motor stops.
4. `Reset_PB` clears the counter, so the operator can restart.

**Conclusion**: IL expresses the same logic as Ladder or ST, but the **left-to-right accumulator evaluation** hides the structure that the graphical form makes visible, which is why legacy IL is harder to audit.

---

### Legacy Code Concepts

#### Vendor Dialects and Mnemonic Languages

Many legacy programs are not standard IEC IL but vendor-specific mnemonic languages. They share the accumulator concept but differ in syntax, instruction names, and memory model.

| Family | Typical legacy language | Notable characteristics |
| --- | --- | --- |
| Siemens S5 and S7 | STL (Statement List) | Multiple status-word bits (RLO, STA, OR), address registers, block-oriented program structure |
| Mitsubishi MELSEC | Instruction List (mnemonic form, such as `LD`, `OUT`, `ANB`, `ORB`) | Maps nearly one-to-one to ladder rungs, uses block-combining instructions |
| Omron (CS/CJ/CP series) | Mnemonic programming | Ladder-equivalent mnemonic form, with data areas and special relays |
| Allen-Bradley (PLC-5, SLC 500) | Ladder-based, with limited mnemonic views | Mostly ladder, and file-based data tables |
| Others | Vendor mnemonic or assembly-like forms | Often undocumented, with extension instructions for special modules |

Details such as exact mnemonics and status-bit behavior are **vendor- and model-specific**, so treat them as unverified until confirmed in the specific manual [Unverified for any given model].

#### Common Legacy Characteristics

| Characteristic | Description | Migration impact |
| --- | --- | --- |
| **Direct, absolute addressing** | Logic uses raw addresses (`%MW100`, `M10.3`, `D200`) rather than symbolic names | Names must be reconstructed from drawings and I/O lists |
| **Global shared memory** | Many routines read and write the same markers or data words | Hidden coupling, hard to isolate modules |
| **Side effects through status bits** | Behavior depends on overflow, carry, or result flags | Semantics must be reproduced explicitly |
| **Scan-order dependence** | Logic relies on rung or line order and one-scan delays | Reordering changes behavior |
| **Self-modifying or indirect addressing** | Address registers or pointer arithmetic select operands at runtime | Difficult to translate, and often needs a redesign |
| **Hardware-specific instructions** | Special instructions for proprietary modules, counters, or networks | No direct portable equivalent |
| **Sparse documentation** | Few comments, lost original authors | Behavior must be recovered from the running system |
| **Mixed process and safety logic** | Interlocks, sequencing, and protection are interleaved | Safety review required before changing |
| **Magic numbers** | Hard-coded timer values and constants | Requires parameter extraction |

#### Why Legacy IL Persists

- Control systems commonly stay in service for **decades**, and the cost and downtime of replacement are high.
- Validated or certified processes (pharmaceutical, food, energy) carry **revalidation costs** for any code change.
- Proprietary hardware and controllers remain in production use, and the code is tied to them.
- Engineering knowledge is concentrated in a few maintenance staff.

---

### IL Compared with Other IEC 61131-3 Languages

| Criterion | **IL** | **Ladder Diagram** | **Structured Text** | **FBD** |
| --- | --- | --- | --- | --- |
| **Style** | Textual, assembly-like | Graphical, relay-style | Textual, high-level | Graphical, data-flow |
| **Readability** | Low for complex logic | High for Boolean interlocks | High | High for analog and signal paths |
| **Execution efficiency** | Compact, close to machine level on some CPUs | Compiled by the tool | Compiled by the tool | Compiled by the tool |
| **Standard status** | **Deprecated** (Edition 3) | Current | Current | Current |
| **Tool support trend** | Declining | Strong | Strong | Strong |

On modern CPUs, compilers typically produce comparable machine code from ST and IL, so IL's historical speed advantage is largely gone [Inference: general compiler behavior, and results vary by tool and CPU]. IL's remaining value is compatibility with existing code.

---

### Migrating Legacy IL

#### Migration Strategies

```mermaid
flowchart TD
    A[Inventory legacy programs, I/O lists, drawings] --> B[Characterize behavior: documentation, tracing, test runs]
    B --> C{Migration strategy}
    C --> D[Keep as is: wrap, isolate, document]
    C --> E[Automated or semi-automated translation to ST, LD, or FBD]
    C --> F[Functional redesign from process specification]
    D --> G[Test in simulation against recorded behavior]
    E --> G
    F --> G
    G --> H[Parallel run or staged cutover]
    H --> I[Validation, documentation, and training]
```

| Strategy | Description | Benefit | Risk |
| --- | --- | --- | --- |
| **Keep and wrap** | Leave IL in place, document it, and isolate it behind standard interfaces | Lowest risk and cost | Technical debt continues |
| **Translate** | Convert instruction by instruction, using vendor migration tools or scripts | Fast, and preserves behavior | Reproduces poor structure and hidden quirks |
| **Redesign** | Rebuild from the process specification, using modern structure (function blocks, state machines) | Cleaner and more maintainable | Highest effort, and behavior may differ from the original |
| **Hybrid** | Translate first, then refactor in stages | Balances risk and quality | Needs disciplined regression testing |

Automated converters exist from several vendors and third parties, and their coverage, accuracy, and handling of special instructions differ [Unverified for any given tool]. Treat the output as a draft that needs review.

#### Translating IL Patterns to Structured Text

| IL | Structured Text equivalent |
| --- | --- |
| `LD A` / `AND B` / `ST Y` | `Y := A AND B;` |
| `LD A` / `OR B` / `ANDN C` / `ST Y` | `Y := (A OR B) AND NOT C;` |
| `LD A` / `S Y` | `IF A THEN Y := TRUE; END_IF;` |
| `LD A` / `R Y` | `IF A THEN Y := FALSE; END_IF;` |
| `LD X` / `GT 10` / `ST Hi` | `Hi := X > 10;` |
| `LD X` / `ADD 1` / `ST X` | `X := X + 1;` |
| `LD A` / `JMPCN L1` ... `L1:` | `IF A THEN ... END_IF;` |
| `CAL T1(IN := A, PT := T#5s)` | `T1(IN := A, PT := T#5s);` |

**Example**: translating the earlier conveyor program.

```iecst
(* Structured Text equivalent *)
Part_Counter(CU := Photoeye, R := Reset_PB, PV := 10);

Conveyor_Run := (Start_PB OR Conveyor_Run)
                AND Stop_OK
                AND Overload_OK
                AND NOT Part_Counter.Q;

Batch_Lamp := Part_Counter.Q;
```

#### Translation Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| Changed logic after translation | Left-to-right IL evaluation versus ST operator precedence | Add explicit parentheses, and compare outputs against the original |
| Set and reset order differences | Last-write-wins behavior depends on instruction order | Preserve write order, or restructure with a single writer per output |
| Lost one-scan delays | Reordering code changes producer and consumer timing | Keep order, or document and verify the timing change |
| Timer or counter behavior differences | Vendor timer implementations (for example, `.PRE`, `.ACC`, `.DN` structures) differ from IEC `TON` pins | Map semantics explicitly and test the edge cases |
| Status-bit dependence | Logic reads carry, overflow, or zero flags | Replace with explicit comparisons and range checks |
| Indirect addressing | Pointers or address registers select operands | Replace with arrays and indexed access, and range-check indices |
| Data type mismatches | Untyped words reinterpreted as INT, WORD, or BCD | Define explicit types, and verify BCD or scaling conversions |
| Retentive memory differences | Different power-loss and restart handling | Map retentive variables carefully, and test cold and warm starts |

#### Testing and Validation

- **Characterize first**: record I/O traces from the running legacy system, and use them as regression test vectors.
- **Simulate**: run the new code against the recorded inputs offline, and compare outputs scan by scan or within a tolerance.
- **Cover edge cases**: startup, power loss and restore, sensor faults, simultaneous inputs, and timeouts.
- **Stage the cutover**: parallel run with the legacy controller in control, or a controlled changeover during a planned shutdown.
- **Re-validate** according to the applicable regulatory and quality requirements.

Never commit to a cutover without a documented rollback path to the legacy controller or program.

---

### Reverse Engineering and Documentation of Legacy Code

Practical steps for understanding undocumented IL:

1. **Collect artifacts**: the program backup, hardware configuration, I/O list, electrical schematics, P&IDs, operator manuals, and alarm lists.
2. **Build a cross-reference**: every read and write location for each address, to find single writers, conflicts, and dead code.
3. **Reconstruct symbols**: map absolute addresses to names using schematics, HMI tag databases, and SCADA configurations.
4. **Segment the program**: separate I/O mapping, interlocks, sequencing, analog processing, and alarm logic.
5. **Draw the behavior**: derive state diagrams and rung-equivalent diagrams from the code.
6. **Annotate**: add comments describing the *intent*, and flag uncertain interpretations as such.
7. **Verify against the running process** with monitoring only (no forcing) in a controlled setting.

**Key Points**

- Online monitoring of a **live** process must be read-only unless a controlled test is planned. Forcing bypasses logic and can create hazards.
- Treat any logic that looks like **protection or interlock** as safety-relevant until proven otherwise, and consult the process safety documentation before changing it.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Unexpected logic result | No operator precedence, and strict left-to-right accumulator evaluation | Use explicit parentheses (`AND(` ... `)`) and reload with `LD` for each new expression |
| Stale accumulator value | Instruction without a preceding `LD` after a store | Start each expression with `LD` |
| Type mismatch errors | Accumulator type differs from operand type | Use explicit conversion functions |
| Timer or counter malfunctions | `CAL` placed inside a skipped (jumped-over) region | Call function blocks every scan, outside conditional jumps |
| Watchdog fault | Backward `JMP` loop with no bound | Bound iterations or spread work across scans |
| Output flicker | The same output written in several places | Assign each output in one location |
| Jump into the wrong place | Duplicate or misplaced labels | Use unique, descriptive labels and review the jump map |
| Tool will not open or compile IL | Vendor dropped IL support, or dialect mismatch | Use the original engineering software version in an archived environment, or migrate |
| Lost source code | Only the compiled binary remains | Upload from the controller if permitted, and decompile or re-document, noting that uploads may lack symbols and comments |
| Hidden dependence on old firmware behavior | Undocumented CPU quirks | Test on the target firmware, and document findings |

**Debugging tools**: online monitoring, cross-reference listings, breakpoints and single-cycle stepping (where supported), watch tables, trace features, and scan-time monitors.

---

### Best Practices

- **New projects**: use **Structured Text**, **Ladder Diagram**, or **FBD** instead of IL, since IL is deprecated and its tooling is declining.
- **Legacy maintenance**: change as little as necessary, comment intent, and keep an archived copy of the original program and the engineering software version.
- Use **explicit parentheses** for any non-trivial Boolean combination in IL.
- Start every new expression with `LD`, and end it with a store (`ST`, `S`, `R`) that makes the destination clear.
- Call **function blocks unconditionally every scan**, with a separate instance for each use.
- Avoid backward jumps, and keep forward jumps short and clearly labeled.
- Replace **absolute addresses with symbolic names** wherever the tool allows, and keep an I/O mapping document.
- Maintain **regression test vectors** recorded from the running system before any change.
- Define explicit **startup, shutdown, and fault** behavior for every output.
- Do not implement or modify **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard IL or any standard PLC logic. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849), and involve a qualified safety engineer in any change to existing safety-related code.
- Use **version control**, review changes, and test in simulation before deployment.
- Plan **obsolescence**: track controller end-of-life notices, spare-part availability, and the support status of engineering software and operating systems.

**Key Points**

- IL is a compact, accumulator-based language whose behavior is determined by **strict left-to-right evaluation** and the **scan cycle**.
- It is **deprecated**, but understanding it remains a practical skill for migrating and maintaining installed systems.
- Safe migration depends on **characterizing legacy behavior**, **regression testing**, and **staged cutover** rather than line-by-line translation alone.
- Vendor dialects, instruction sets, status-bit behavior, and converter capabilities differ, even though IEC 61131-3 provides the common foundation. Behavior may vary by platform and firmware version.

---

**Related Topics**

- Structured Text programming
- Ladder Diagram programming
- Function Block Diagram programming
- Sequential Function Chart programming
- IEC 61131-3 data types, variables, and Program Organization Units
- PLCopen XML exchange and migration tooling
- Legacy system modernization and control system lifecycle management
- Reverse engineering and documentation of control programs
- Regression testing, simulation, and virtual commissioning
- Obsolescence management for PLC hardware and engineering software
- Safety logic and functional safety (IEC 61508, IEC 62061, ISO 13849)
- Industrial cybersecurity for legacy control systems (IEC 62443)