## Instruction List and Its Deprecation

### Purpose and Scope

**Instruction List (IL)** is the low-level, assembly-like textual programming language defined in earlier editions of IEC 61131-3. A program is a sequence of one-operation-per-line instructions that act on a single working register, called the **accumulator** or **Current Result (CR)**.

IL was once one of the five standard PLC languages, alongside Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), and Sequential Function Chart (SFC). It has since been **deprecated and then removed from the standard**. It still matters for three reasons:

- Large installed bases of legacy PLC programs contain IL or IL-like code.
- Engineers maintaining older systems must be able to read it.
- Migrating IL to a supported language requires a precise understanding of its semantics.

Topics covered:

- IL syntax, operators, modifiers, and the CR model
- Worked examples with equivalent ST
- The deprecation timeline and the reasons behind it
- Vendor "instruction list" dialects versus standard IL
- A migration methodology with translation patterns and verification steps

### Status in the Standard

| Edition | Year | Status of IL |
| --- | --- | --- |
| Edition 1 | 1993 | Included as a standard textual language |
| Edition 2 | 2003 | Included |
| Edition 3 | 2013 | **Deprecated** (still described, but discouraged and flagged for possible future removal) |
| Edition 4 | 2025 | **Removed** from the language suite |

IL was deprecated in the 2013 third edition and removed from the fourth edition published in May 2025, although some vendors still support it. Edition 4 includes an Annex B that lists the features added, removed, or deprecated compared with the 2013 edition. The current suite specifies ST, LD, and FBD, with SFC elements used to structure programs and function blocks. [9.1 IEC 61131-3 Programming Languages: LD, FBD, ST, SFC and Legacy IL +2](https://open-exam-prep.com/study-guides/isa-cap/development-software-logic-programming/iec61131-programming-languages)

**Terminology**

- **Deprecated** means the feature is still defined but discouraged, and implementers are warned it may be removed.
- **Removed** means the feature no longer appears in the normative language definition, so a tool claiming conformance to that edition is not required to provide it.

Removal from the standard does not force vendors to delete IL support. Products already in the field, and tools claiming conformance to an older edition, can continue to offer it. Support varies by vendor, product line, and version.

### Lifecycle Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="680" height="280" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="680" height="280" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222">IL Lifecycle in IEC 61131-3 (svg_diagram)</text>
<line x1="50" y1="130" x2="630" y2="130" stroke="#222" stroke-width="3" />
<circle cx="90" cy="130" r="9" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<circle cx="260" cy="130" r="9" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<circle cx="430" cy="130" r="9" fill="#fff4d6" stroke="#222" stroke-width="2" />
<circle cx="590" cy="130" r="9" fill="#fde7e9" stroke="#222" stroke-width="2" />
<text x="90" y="105" text-anchor="middle" font-weight="bold" fill="#222">1993</text>
<text x="260" y="105" text-anchor="middle" font-weight="bold" fill="#222">2003</text>
<text x="430" y="105" text-anchor="middle" font-weight="bold" fill="#222">2013</text>
<text x="590" y="105" text-anchor="middle" font-weight="bold" fill="#222">2025</text>
<rect x="30" y="155" width="120" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="90" y="178" text-anchor="middle" fill="#222">Edition 1</text>
<text x="90" y="198" text-anchor="middle" fill="#222">IL included</text>
<rect x="200" y="155" width="120" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="260" y="178" text-anchor="middle" fill="#222">Edition 2</text>
<text x="260" y="198" text-anchor="middle" fill="#222">IL included</text>
<rect x="370" y="155" width="120" height="60" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="430" y="178" text-anchor="middle" fill="#222">Edition 3</text>
<text x="430" y="198" text-anchor="middle" fill="#222">IL deprecated</text>
<rect x="530" y="155" width="120" height="60" fill="#fde7e9" stroke="#222" stroke-width="2" />
<text x="590" y="178" text-anchor="middle" fill="#222">Edition 4</text>
<text x="590" y="198" text-anchor="middle" fill="#222">IL removed</text>
<text x="20" y="255" font-size="12" fill="#444">Green = in the suite | Amber = deprecated | Red = removed from the suite</text>
</svg>

### The Instruction List Execution Model

#### Accumulator (Current Result)

IL has one implicit working register, the **Current Result (CR)**. Almost every instruction takes the CR as its left operand, combines it with the instruction's explicit operand, and stores the outcome back into the CR.

$$CR_{n+1} = CR_n \circ x$$

Here $\circ$ is the operation named by the operator (for example `AND`, `ADD`, `GT`) and $x$ is the explicit operand.

Key properties:

- **Strict left-to-right evaluation.** IL has no operator precedence. `ADD B` followed by `MUL C` is always $(A + B) \cdot C$.
- **Type consistency.** The CR takes the data type of the last value loaded. The operand must be type-compatible with it.
- **Comparison operators change type.** After `GT`, `EQ`, and similar operators, the CR is a `BOOL` regardless of the operand types.
- **No hidden stack except for parentheses.** Deferred operations (see below) use an implementation-managed stack.

#### Instruction Format

Each line follows this shape:

```plaintext
[Label:]   Operator[Modifier]   [Operand[, Operand ...]]   (* comment *)
```

- **Label** is optional and is the target for jumps.
- **Operator** is a mnemonic such as `LD`, `AND`, or `ADD`.
- **Modifier** alters the operator's behavior (`N`, `C`, or `(`).
- **Operand** is a variable, literal, or function or function block name.
- One instruction occupies one line.

#### Operators

| Operator | Modifiers | Meaning |
| --- | --- | --- |
| `LD` | `N` | Load operand into CR (`LDN` loads the Boolean complement) |
| `ST` | `N` | Store CR into operand (`STN` stores the complement) |
| `S` | none | Set the Boolean operand to TRUE if CR is TRUE |
| `R` | none | Reset the Boolean operand to FALSE if CR is TRUE |
| `AND`, `&` | `N`, `(` | Bitwise or Boolean AND |
| `OR` | `N`, `(` | Bitwise or Boolean OR |
| `XOR` | `N`, `(` | Bitwise or Boolean exclusive OR |
| `ADD`, `SUB`, `MUL`, `DIV`, `MOD` | `(` | Arithmetic (`MOD` availability varies by edition and tool) |
| `GT`, `GE`, `EQ`, `NE`, `LE`, `LT` | `(` | Comparison, producing a `BOOL` in CR |
| `JMP` | `C`, `N` | Jump to a label (`JMPC`: if CR is TRUE; `JMPCN`: if CR is FALSE) |
| `CAL` | `C`, `N` | Call a function block instance (`CALC`, `CALCN` conditional) |
| `RET` | `C`, `N` | Return from the current POU (`RETC`, `RETCN` conditional) |
| `)` | none | Close a deferred (parenthesized) operation |

**Modifier meanings**

| Modifier | Effect |
| --- | --- |
| `N` | Negate the operand (for `LD`, `ST`, `AND`, `OR`, `XOR`) or negate the condition (for `JMP`, `CAL`, `RET`, which also need `C`) |
| `C` | Execute the instruction only if the CR is TRUE (as a Boolean) |
| `(` | Defer the operation until the matching `)`. The text after `(` is evaluated as a sub-expression whose result is then combined with the CR |

Availability of `NOT`, additional operators, and specific modifier combinations varies by edition and tool.

#### Calling Functions and Function Blocks

- **Functions:** the function name is used as an operator. The CR is passed as the first parameter, and the result of the function replaces the CR.
- **Function blocks:** the instance is invoked with `CAL`, either with formal parameters inside parentheses or with inputs assigned beforehand using `LD` and `ST`.

### Worked Examples

**Example**

#### Example 1: Start/Stop Seal-In

Intent: a motor latches on a start pushbutton and drops out on a stop or an overload. The stop and overload contacts are wired normally closed, so TRUE means healthy.

```plaintext
      LD    Start_PB        (* CR := Start_PB *)
      OR    Motor_Run       (* CR := CR OR Motor_Run  (seal-in) *)
      AND   Stop_PB         (* CR := CR AND Stop_PB *)
      AND   Overload        (* CR := CR AND Overload *)
      ST    Motor_Run       (* Motor_Run := CR *)
```

Equivalent ST:

```iecst
Motor_Run := (Start_PB OR Motor_Run) AND Stop_PB AND Overload;
```

**Output**

| Step | Instruction | CR after execution |
| --- | --- | --- |
| 1 | `LD Start_PB` | Start_PB |
| 2 | `OR Motor_Run` | Start_PB OR Motor_Run |
| 3 | `AND Stop_PB` | (Start_PB OR Motor_Run) AND Stop_PB |
| 4 | `AND Overload` | (Start_PB OR Motor_Run) AND Stop_PB AND Overload |
| 5 | `ST Motor_Run` | unchanged, and the output now holds the CR |

#### Example 2: Deferred Operation with Parentheses

Intent: $Y = A \land (B \lor C)$.

```plaintext
      LD    A
      AND(  B               (* open deferred sub-expression *)
      OR    C
      )                     (* close: CR := A AND (B OR C) *)
      ST    Y
```

Without the parentheses, the sequence `LD A`, `AND B`, `OR C` would compute $(A \land B) \lor C$, because IL has no precedence. This is a frequent source of translation errors.

#### Example 3: Comparison and Set/Reset

```plaintext
      LD    Temperature
      GT    90.0            (* CR becomes BOOL: Temperature > 90.0 *)
      S     HighTemp_Alarm  (* latch the alarm if CR is TRUE *)

      LD    Ack_PB
      AND   NOT_Active      (* NOT_Active is a Boolean healthy-state flag *)
      R     HighTemp_Alarm  (* clear the alarm if CR is TRUE *)
```

Equivalent ST:

```iecst
IF Temperature > 90.0 THEN
    HighTemp_Alarm := TRUE;
END_IF;

IF Ack_PB AND NOT_Active THEN
    HighTemp_Alarm := FALSE;
END_IF;
```

#### Example 4: Arithmetic Chain

Intent: compute $R = (A + B) \cdot C$.

```plaintext
      LD    A
      ADD   B
      MUL   C
      ST    R
```

Equivalent ST:

```iecst
R := (A + B) * C;
```

The IL version works because of strict left-to-right evaluation. A mathematically different expression such as $A + B \cdot C$ cannot be written as straight-line IL without reordering, for example `LD B`, `MUL C`, `ADD A`.

#### Example 5: Calling a Timer Function Block

```plaintext
      LD    Latched
      ST    StartDelay.IN       (* assign input *)
      CAL   StartDelay(PT := T#3s)
      LD    StartDelay.Q
      ST    Motor_Run
```

Equivalent ST:

```iecst
StartDelay(IN := Latched, PT := T#3s);
Motor_Run := StartDelay.Q;
```

#### Example 6: Conditional Jump

```plaintext
      LD    Auto_Mode
      JMPC  RunAuto           (* jump if CR is TRUE *)
      LD    Manual_Cmd
      ST    Valve
      JMP   Done
RunAuto:
      LD    Auto_Cmd
      ST    Valve
Done:
      RET
```

Equivalent ST:

```iecst
IF Auto_Mode THEN
    Valve := Auto_Cmd;
ELSE
    Valve := Manual_Cmd;
END_IF;
```

This example shows why IL scales poorly. Control flow is expressed through labels and jumps, so nested logic quickly becomes hard to follow.

### Why IL Was Deprecated

The standard's own rationale is not reproduced here. The following reasons are widely cited in the field and are mostly [Inference]:

| Factor | Explanation |
| --- | --- |
| Low adoption | Surveys and trade publications report that IL was used far less than LD, FBD, and ST. One industry article notes that this limited use, together with the deprecation, may lead vendors to stop supporting IL in future product versions. |
| Poor readability | One operation per line and an implicit CR make intent hard to see. Reviewers must mentally simulate the register. |
| Weak structure | Control flow relies on labels and jumps, which encourages unstructured code. |
| Maintenance cost | The language has no native constructs for loops, selection, or aggregate data. |
| Redundancy | ST covers the same textual role at a higher level of abstraction. |
| Tooling | Modern compilers translate high-level code into efficient machine code, which removes the main historical motivation for hand-written low-level mnemonics. |
| Standardization effort | Dropping a rarely used language lets the committee concentrate on the languages in active use. [motioncontroltips](https://www.motioncontroltips.com/?p=19834) |

### Standard IL Versus Vendor "Instruction List" Dialects

Many PLC platforms offer a mnemonic text language that resembles IL but is **not** the standard IEC IL. Examples include Siemens STL (Statement List, German AWL), Mitsubishi MELSEC instruction lists, and Omron mnemonic views.

| Aspect | Standard IEC IL | Vendor mnemonic languages |
| --- | --- | --- |
| Register model | Single CR | Often multiple registers, status words, or stacks |
| Addressing | Symbolic variables | Often absolute or direct addresses |
| Instruction set | Small, fixed set | Large, hardware-specific set |
| Portability | Intended to be portable | Platform-specific |
| Standard status | Removed in Edition 4 | Never part of the standard; governed by the vendor |

A current guide notes that Siemens legacy STL is a vendor mnemonic language and should not be presented as a current Edition 4 IEC language. Because the vendor languages are not IEC IL, their lifecycle depends on the vendor's product roadmap and not on the removal of IL from the standard. [plcprogramming](https://plcprogramming.io/pillar/iec-61131-3-standards)

### Vendor Implementation Notes

Behavior varies by vendor, product line, firmware, and software version. Verify against current documentation.

| Platform | Notes |
| --- | --- |
| CODESYS and derivatives | [Unverified] Historically provided an IL editor. Check the specific version's documentation for current status. |
| Siemens TIA Portal and STEP 7 | Provides STL, a vendor mnemonic language (see above). Availability depends on CPU family and software version. [Unverified] |
| Rockwell Studio 5000 Logix Designer | Does not include IL in its standard language set, which covers LD, FBD, SFC, and ST. |
| Mitsubishi MELSEC tools | Provides a vendor instruction-list style. Not equivalent to standard IL. [Unverified] for specific versions. |
| Omron tools | Provides a vendor mnemonic representation. Not equivalent to standard IL. [Unverified] for specific versions. |

### Migration Methodology

Migrating IL to a supported language is a translation exercise plus a verification exercise. The target language is usually ST, because it maps most directly onto IL's textual, sequential form. LD or FBD may be preferable for discrete interlock logic that maintenance staff read online.

```mermaid
flowchart TD
    A["Inventory IL code: POUs, size, dependencies"] --> B["Classify each POU by function: interlock, math, sequence, communication"]
    B --> C["Choose target language per POU: ST, LD, FBD, or SFC"]
    C --> D["Translate using pattern table; resolve CR semantics and parentheses"]
    D --> E["Add structure: replace jumps with IF, CASE, loops"]
    E --> F["Review by a second engineer"]
    F --> G["Offline test or simulation against recorded I/O traces"]
    G --> H{"Outputs equivalent for all test cases?"}
    H -- "No" --> D
    H -- "Yes" --> I["Commission in stages with rollback plan"]
    I --> J["Update documentation and retire IL source"]
```

#### Translation Patterns

| IL pattern | ST equivalent |
| --- | --- |
| `LD A` / `ST Y` | `Y := A;` |
| `LDN A` / `ST Y` | `Y := NOT A;` |
| `LD A` / `AND B` / `ST Y` | `Y := A AND B;` |
| `LD A` / `OR B` / `ST Y` | `Y := A OR B;` |
| `LD A` / `AND( B` / `OR C` / `)` / `ST Y` | `Y := A AND (B OR C);` |
| `LD A` / `ADD B` / `MUL C` / `ST Y` | `Y := (A + B) * C;` (note the explicit parentheses) |
| `LD A` / `GT B` / `ST Y` | `Y := A > B;` |
| `LD A` / `S Y` | `IF A THEN Y := TRUE; END_IF;` |
| `LD A` / `R Y` | `IF A THEN Y := FALSE; END_IF;` |
| `LD A` / `JMPC L1` ... `L1:` | `IF A THEN ... END_IF;` (restructure the skipped region) |
| `CAL Inst(IN := X)` | `Inst(IN := X);` |
| `CALC Inst(...)` | `IF <CR condition> THEN Inst(...); END_IF;` (see the pitfall on conditional function block calls) |
| `LD A` / `MAX B` / `ST Y` | `Y := MAX(A, B);` |
| `RETC` | `IF <CR condition> THEN RETURN; END_IF;` |

#### Step-by-Step Procedure

1. **Freeze and archive** the original IL project, including the compiled version and the exact toolchain version.
2. **Inventory** every IL POU. Record inputs, outputs, called blocks, global variable usage, task assignment, and retained data.
3. **Capture reference behavior.** Record I/O traces from the running system, or build a test bench that exercises normal, boundary, and fault conditions.
4. **Translate in small units.** Convert one POU at a time. Keep the same interface so callers do not change.
5. **Make precedence explicit.** Convert every strictly left-to-right IL sequence into a fully parenthesized ST expression, then simplify only where the result is provably identical.
6. **Resolve jumps.** Replace `JMP` and `JMPC` with `IF`, `CASE`, or loops. If a jump pattern cannot be restructured cleanly, consider a state-machine rewrite.
7. **Check types.** Make implicit conversions explicit, and confirm what the CR type is at each point.
8. **Preserve side-effect order.** If IL assigned an output several times in one scan, the last assignment won. Keep the same final result.
9. **Test equivalence** against the reference traces, including power-up, mode changes, and fault recovery.
10. **Stage the rollout** with a documented rollback plan.
11. **Update documentation** and remove the legacy IL source from active branches, keeping it archived.

[Inference] Automated converters can accelerate straightforward translations, but manual review is still advisable for jump-heavy code and hardware-specific instructions, because mechanical translation may preserve poor structure.

### Maintaining Legacy IL Safely

When migration is not immediately practical:

- **Do not expand IL footprints.** Write new logic in a supported language and call it from the IL code through a defined interface.
- **Isolate IL modules** behind clear input and output boundaries.
- **Document the register behavior** of non-obvious sequences with comments that state the CR content after key lines.
- **Check toolchain lifecycle.** Confirm that the vendor still supports the programming software version and any hardware that runs the IL code. Support timelines vary by vendor.
- **Keep reproducible build environments**, including a virtual machine image of the engineering software where licensing allows.
- **Record a migration trigger**, such as a hardware refresh, a major process change, or loss of vendor support.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming operator precedence in IL | Wrong logic after translation | Evaluate IL strictly left to right and parenthesize explicitly in the target |
| Losing track of the CR content | Misreading the program | Annotate or trace the CR line by line |
| Translating `S` and `R` as plain assignments | Outputs lose their latching behavior | Use `IF cond THEN Y := TRUE;` patterns, not `Y := cond;` |
| Ignoring conditional modifiers (`C`, `N`) | Missed or inverted branches | Map each modifier to an explicit condition |
| Mistranslating conditional function block calls | A skipped call freezes timer or counter state | Review the intended behavior. Prefer calling every scan and gating the inputs |
| Treating vendor mnemonic code as standard IL | Incorrect assumptions about portability | Check the vendor's instruction reference |
| Unstructured jumps carried over | Spaghetti ST that is no easier to maintain | Restructure with `IF`, `CASE`, or a state machine |
| Mixed-type operations | Compile errors or silent precision loss | Add explicit conversions |
| Skipping equivalence tests | Regression defects in production | Test against recorded traces and boundary cases |
| Assuming removal means immediate tool failure | Unnecessary panic or poor planning | Check the vendor's support statement and plan a managed migration |

### Choosing a Replacement Language

| Legacy IL content | Recommended target | Rationale |
| --- | --- | --- |
| Boolean interlocks and seal-ins | LD or ST | Direct mapping, readable online |
| Arithmetic, scaling, comparisons | ST | Expressions with explicit precedence |
| Sequences with jumps | SFC with ST actions, or `CASE` in ST | Makes state explicit |
| Calls to timers, counters, and library blocks | ST or FBD | Natural instance call syntax |
| Data handling, strings, arrays | ST | Native constructs |
| Hardware-specific low-level routines | Vendor library or ST with vendor functions | Isolate platform dependencies |

**Key Points**

- IL is an assembly-like textual language built around a single **Current Result (CR)** register.
- IL evaluates **strictly left to right** with no precedence. Parentheses use the deferred `(` and `)` mechanism.
- Core operators are `LD`, `ST`, `S`, `R`, the Boolean and arithmetic operators, comparisons, `JMP`, `CAL`, and `RET`, with modifiers `N`, `C`, and `(`.
- IL was **deprecated in Edition 3 (2013)** and **removed in Edition 4 (2025)**.
- The usual reasons are low use, poor readability, weak structure, and redundancy with ST. These reasons are largely [Inference].
- Vendor mnemonic languages such as STL are **not** standard IL and follow vendor lifecycles.
- Removal from the standard does not mean a vendor tool stops working. Support depends on the product and version.
- Migration needs both **translation** and **equivalence testing**. ST is the most common target.

**Conclusion**

Instruction List remains important to PLC engineers mainly as a legacy skill. Its CR-based execution model is simple but demands careful reading, and its dependence on jumps and implicit state makes large programs hard to maintain. The standard marked it deprecated in 2013 and dropped it in 2025, so new development should use ST, LD, FBD, and SFC. Teams that maintain existing IL code should isolate it, document its register behavior, monitor vendor support, and plan an incremental, test-driven migration. Understanding the CR model, strict left-to-right evaluation, and the meaning of the modifiers is the key to translating IL accurately.

**Related Topics**

- IEC 61131-3 edition history and the content of Annex B
- Structured Text fundamentals and translation targets
- Ladder Diagram and Function Block Diagram for interlock logic
- Sequential Function Chart for restructuring jump-based sequences
- Vendor mnemonic languages: Siemens STL, Mitsubishi instruction lists, and Omron mnemonics
- Legacy code assessment and technical-debt management in automation
- Test benches, simulation, and I/O trace replay for equivalence testing
- Function block semantics and timer and counter behavior under conditional calls
- Version control and archiving practices for PLC projects
- Lifecycle management of engineering software and PLC hardware

**Next Steps**

- Take a short IL routine and trace the CR after every line in a table.
- Translate three IL snippets (a seal-in, a parenthesized expression, a conditional jump) to ST and verify equivalence with a simulator.
- Review the programming-software version and hardware support statements for any IL or vendor mnemonic code in your installed base.
- Draft a migration plan with an inventory, priorities, test criteria, and a rollback strategy.