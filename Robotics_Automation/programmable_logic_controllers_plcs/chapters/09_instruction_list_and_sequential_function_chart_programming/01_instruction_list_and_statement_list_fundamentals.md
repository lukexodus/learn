## Instruction List and Statement List Fundamentals


Instruction List (IL) is a low-level, assembly-like textual programming language defined in IEC 61131-3. Statement List (STL) is Siemens' proprietary counterpart used in STEP 7 (S7-300/400 and, in a limited form, S7-1200/1500 as STL/AWL). Both languages express control logic as a sequence of one-instruction-per-line statements operating on an implicit working register.

**Important status note:** IEC 61131-3 Edition 3 (2013) marked IL as *deprecated*, and many vendors have reduced or dropped support. Siemens STL remains available in TIA Portal for S7-300/400 and S7-1500 (S7-1200 supports it only in a limited way [Unverified: exact per-CPU support varies by TIA Portal version]). Behavior described here may vary by vendor and firmware.

### Language Origins and Positioning

| Aspect | IEC 61131-3 IL | Siemens STL (AWL in German) |
| --- | --- | --- |
| Standard | IEC 61131-3 (defined, deprecated in Ed. 3) | Proprietary, inspired by DIN 19239 |
| Working register | Single "current result" (CR) | Status word (STW) with RLO, STA, OR, etc., plus accumulators |
| Instruction form | `Operator Operand` | `Operation Operand` |
| Typical use | Small, timing-critical logic, legacy code | Optimized S7 code, low-level access, legacy migration |
| Modifiers | `N`, `C`, `(` | `N`, bracket instructions, `SAVE`, `CLR`, `SET` |

### Program Structure

An IL/STL program is a list of lines. Each line has the general form:



```
[Label:]  Operator[Modifier]  [Operand]  [(* Comment *)]
```

Elements:

- **Label**: Optional identifier followed by a colon, used as a jump target.
- **Operator**: The instruction mnemonic (e.g., `LD`, `AND`, `ST`).
- **Modifier**: Alters operator behavior (e.g., `N` for negation, `C` for conditional).
- **Operand**: A variable, address, or literal.
- **Comment**: Enclosed in `(* ... *)` in IEC IL; `//` in Siemens STL.

**Key Points**

- One instruction per line.
- Instructions execute strictly top to bottom unless a jump, call, or return alters flow.
- Every instruction operates on the implicit working register (the *current result*) and, optionally, an explicit operand.

### The Current Result (CR) Model

In IEC IL, the **current result** is an implicit accumulator whose data type changes with the last loaded operand. A load instruction (`LD`) overwrites CR; subsequent operators combine CR with an operand and store the outcome back into CR.

$$CR_{new} = CR_{old} \;\circ\; operand$$

where $\circ$ is the operation (AND, OR, ADD, etc.).



```
===MERMAID_DIAGRAM===
flowchart LR
    A[LD Operand A] --> B[CR = A]
    B --> C[AND Operand B]
    C --> D[CR = CR AND B]
    D --> E[ST Output]
    E --> F[Output = CR]
```

### IEC 61131-3 Instruction Set

#### Load and Store

| Operator | Function |
| --- | --- |
| `LD` | Load operand into CR |
| `LDN` | Load negated operand into CR |
| `ST` | Store CR into operand |
| `STN` | Store negated CR into operand |
| `S` | Set operand (Boolean) to TRUE if CR is TRUE |
| `R` | Reset operand (Boolean) to FALSE if CR is TRUE |

#### Boolean Logic

| Operator | Function | Negated form |
| --- | --- | --- |
| `AND` | CR AND operand | `ANDN` |
| `OR` | CR OR operand | `ORN` |
| `XOR` | CR XOR operand | `XORN` |
| `NOT` | Invert CR | n/a |

#### Arithmetic

| Operator | Function |
| --- | --- |
| `ADD` | CR + operand |
| `SUB` | CR − operand |
| `MUL` | CR × operand |
| `DIV` | CR ÷ operand |
| `MOD` | CR modulo operand |

#### Comparison

| Operator | Function |
| --- | --- |
| `GT` | CR > operand |
| `GE` | CR ≥ operand |
| `EQ` | CR = operand |
| `NE` | CR ≠ operand |
| `LE` | CR ≤ operand |
| `LT` | CR < operand |

The result of a comparison is a Boolean stored in CR.

#### Program Flow

| Operator | Function |
| --- | --- |
| `JMP` | Unconditional jump to label |
| `JMPC` | Jump if CR is TRUE |
| `JMPCN` | Jump if CR is FALSE |
| `CAL` | Call function block instance |
| `CALC` / `CALCN` | Conditional calls |
| `RET` | Return from POU |
| `RETC` / `RETCN` | Conditional returns |

### Modifiers

- **`N`**: Negates the operand (or result, for `ST`).
- **`C`**: Makes a jump, call, or return conditional on CR.
- **`(`**: Defers the operation until a matching `)` and treats the enclosed instructions as a single operand.

#### Parenthesized Expressions



```
LD   A
AND( B
OR   C
)
ST   Q
```

This computes $Q = A \wedge (B \vee C)$.

### Example 1: Basic Boolean Logic (IEC IL)

Motor start/stop with seal-in:



```
(* Motor control with seal-in *)
LD    Start_PB
OR    Motor_Run
ANDN  Stop_PB
ANDN  Overload_Trip
ST    Motor_Run
```

Equivalent Boolean equation:

$$Motor\_Run = (Start\_PB \vee Motor\_Run) \wedge \overline{Stop\_PB} \wedge \overline{Overload\_Trip}$$

**Output**

| Start_PB | Stop_PB | Overload | Motor_Run (prior) | Motor_Run (new) |
| --- | --- | --- | --- | --- |
| 1 | 0 | 0 | 0 | 1 |
| 0 | 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |

### Example 2: Arithmetic and Comparison (IEC IL)



```
(* Scale and compare *)
LD    Raw_Value
MUL   10
DIV   4
ST    Scaled_Value
GT    500
ST    High_Alarm
```

`Scaled_Value` receives $Raw\_Value \times 10 \div 4$. The `GT 500` then compares the current CR (the scaled value) against 500, and the Boolean result is stored in `High_Alarm`.

### Example 3: Function Block Call (IEC IL)



```
(* TON timer: start delay *)
LD    Start_Cmd
ST    Delay_Timer.IN
CAL   Delay_Timer(PT := T#5s)
LD    Delay_Timer.Q
ST    Motor_Enable
```

Alternative call syntax with input list on separate lines:



```
CAL Delay_Timer(
    IN := Start_Cmd,
    PT := T#5s
)
```

### Example 4: Conditional Jump (IEC IL)



```
      LD    Mode_Auto
      JMPCN Manual_Section
      (* Auto logic *)
      LD    Setpoint
      ST    Output_Cmd
      JMP   End_Prog
Manual_Section:
      LD    Manual_Cmd
      ST    Output_Cmd
End_Prog:
      RET
```

### Siemens STL Fundamentals

#### The Status Word

The STL status word is a 16-bit register holding execution state. Commonly used bits:

| Bit | Name | Meaning |
| --- | --- | --- |
| BR | Binary result | Result passed on to enable/EN-ENO logic |
| CC1, CC0 | Condition codes | Comparison and arithmetic result indicators |
| OV | Overflow | Set on arithmetic overflow (temporary) |
| OS | Stored overflow | Latches OV until reset |
| OR | OR flag | Used for AND-before-OR logic |
| STA | Status | Current signal state of the addressed bit |
| RLO | Result of logic operation | Accumulates Boolean logic result |
| /FC | First check | Indicates start of a new logic string |

#### RLO and the First Check Bit

The **first check bit (/FC)** determines whether an instruction begins a new logic string. When /FC = 0, the operand is loaded directly into the RLO; otherwise it is combined with the existing RLO. Instructions that end a logic string (assignments, jumps, `SET`, `CLR`) reset /FC.

#### Accumulators

- S7-300: two 32-bit accumulators (ACCU1, ACCU2).
- S7-400: four 32-bit accumulators (ACCU1 to ACCU4).

Load and transfer instructions work on ACCU1, and arithmetic and comparison instructions usually combine ACCU2 with ACCU1, leaving the result in ACCU1.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[L IW0] --> B[ACCU1 = IW0]
    B --> C[L 100]
    C --> D[ACCU2 = old ACCU1, ACCU1 = 100]
    D --> E[+I]
    E --> F[ACCU1 = ACCU2 + ACCU1]
    F --> G[T MW10]
    G --> H[MW10 = ACCU1]
```

#### Bit Logic Instructions

| Instruction | Function |
| --- | --- |
| `A` | AND |
| `AN` | AND NOT |
| `O` | OR |
| `ON` | OR NOT |
| `X` | XOR |
| `XN` | XOR NOT |
| `=` | Assign RLO to operand |
| `S` | Set |
| `R` | Reset |
| `NOT` | Negate RLO |
| `SET` / `CLR` | Force RLO to 1 / 0 |
| `FP` / `FN` | Positive / negative edge detection |

#### Nesting Instructions

`A(`, `AN(`, `O(`, `ON(`, `X(`, `XN(` open a bracket, and `)` closes it.



```
A(
O   I0.0
O   I0.1
)
AN  I0.2
=   Q4.0
```

Result: $Q4.0 = (I0.0 \vee I0.1) \wedge \overline{I0.2}$.

#### AND-Before-OR

A bare `O` with no operand ORs together the preceding AND groups:



```
A   I0.0
A   I0.1
O
A   I0.2
A   I0.3
=   Q4.0
```

Result: $Q4.0 = (I0.0 \wedge I0.1) \vee (I0.2 \wedge I0.3)$.

#### Load and Transfer

| Instruction | Function |
| --- | --- |
| `L` | Load into ACCU1 (previous ACCU1 moves to ACCU2) |
| `T` | Transfer ACCU1 to destination |
| `L STW` / `T STW` | Read/write the status word |

#### Arithmetic and Comparison

| Category | Instructions |
| --- | --- |
| Integer (16-bit) | `+I`, `-I`, `*I`, `/I` |
| Double integer (32-bit) | `+D`, `-D`, `*D`, `/D`, `MOD` |
| Real | `+R`, `-R`, `*R`, `/R` |
| Compare INT | `==I`, `<>I`, `>I`, `<I`, `>=I`, `<=I` |
| Compare DINT | `==D`, `<>D`, `>D`, `<D`, `>=D`, `<=D` |
| Compare REAL | `==R`, `<>R`, `>R`, `<R`, `>=R`, `<=R` |

Comparison instructions write their result into the RLO.

#### Jumps and Program Control

| Instruction | Function |
| --- | --- |
| `JU` | Unconditional jump |
| `JC` / `JCN` | Jump if RLO = 1 / 0 |
| `JCB` / `JNB` | Jump if RLO = 1 / 0, saving RLO in BR |
| `JZ` / `JN` / `JP` / `JM` | Jump on condition code (zero, non-zero, plus, minus) |
| `LOOP` | Decrement ACCU1-L and jump if non-zero |
| `CALL` | Call FC/FB |
| `BE` / `BEC` / `BEU` | Block end (unconditional or conditional) |

### Example 5: Motor Seal-In (Siemens STL)



```
// Motor start/stop with seal-in
      A(
      O    I0.0      // Start pushbutton
      O    Q4.0      // Seal-in contact
      )
      AN   I0.1      // Stop pushbutton (NC wired: adapt as needed)
      AN   I0.2      // Overload
      =    Q4.0
```

### Example 6: Integer Arithmetic (Siemens STL)



```
// Q = (IW0 + 100) * 2
      L    IW0
      L    100
      +I
      L    2
      *I
      T    MW10
```

Stack behavior at each step:

| Step | ACCU1 | ACCU2 |
| --- | --- | --- |
| `L IW0` | IW0 | previous |
| `L 100` | 100 | IW0 |
| `+I` | IW0 + 100 | unchanged |
| `L 2` | 2 | IW0 + 100 |
| `*I` | (IW0 + 100) × 2 | unchanged |
| `T MW10` | unchanged | unchanged |

### Example 7: Timer and Counter (Siemens STL)



```
// S7 IEC timer style call is preferred on modern CPUs;
// classic SD timer shown here.
      A    I0.0
      L    S5T#5S
      SD   T1
      A    T1
      =    Q4.0
```



```
// Up-counter
      A    I0.1
      CU   C1
      A    I0.2
      L    C#10
      S    C1
      A    I0.3
      R    C1
      L    C1
      T    MW20
```

### Example 8: Indirect and Block Addressing (Siemens STL)



```
// Copy MW from a pointer-selected DB word
      OPN  DB10
      L    DBW0
      T    MW30
```

Register-indirect addressing uses address registers AR1 and AR2:



```
      LAR1 P#0.0
      L    DBW [AR1,P#0.0]
      T    MW40
```

**Key Points**

- Pointer and indirect addressing is powerful but bypasses symbolic checking, increasing error risk.
- Behavior of address registers and DB register handling can differ across CPU families [Unverified: check the specific CPU manual].

### Comparing Ladder, IL, and STL

| Ladder rung | IEC IL | Siemens STL |
| --- | --- | --- |
| `--[ A ]--[ B ]--( Q )` | `LD A` / `AND B` / `ST Q` | `A A` / `A B` / `= Q` |
| `--[ A ]--+--( Q )` with parallel `[ B ]` | `LD A` / `OR B` / `ST Q` | `O A` / `O B` / `= Q` |
| `--[/A ]--( Q )` | `LDN A` / `ST Q` | `AN A` / `= Q` |

### Execution Model and Scan Cycle

IL and STL execute within the PLC scan cycle like other IEC languages:

1. Read inputs into the process image.
2. Execute the program, instruction by instruction.
3. Write outputs from the process image.
4. Perform communications and housekeeping.



```
===MERMAID_DIAGRAM===
flowchart TD
    A[Input image update] --> B[Execute IL/STL statements top to bottom]
    B --> C{Jump or call?}
    C -- Yes --> D[Transfer to label or block]
    D --> B
    C -- No --> E[Next statement]
    E --> F{End of block?}
    F -- No --> B
    F -- Yes --> G[Output image update]
    G --> A
```

### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Compact, close to machine execution | Hard to read and maintain at scale |
| Fine-grained control over registers (STL) | No graphical visualization of logic flow |
| Useful for legacy code maintenance | IEC IL is deprecated in Edition 3 |
| Can produce compact code on constrained targets | Easy to introduce side effects via accumulator or status word manipulation |
| Precise control of evaluation order | Poor portability between vendors |

### Best Practices

- Comment every logical group; IL and STL are not self-documenting.
- Use symbolic names rather than absolute addresses.
- Keep each logic string short and terminate it explicitly with an assignment.
- Avoid relying on leftover accumulator or status-word contents across networks.
- Avoid unstructured `JMP`/`JU` spaghetti; use labels sparingly and consistently.
- Prefer function blocks with clearly defined inputs and outputs for reusable logic.
- For new projects, prefer Structured Text (ST) or Ladder Diagram (LD), reserving IL/STL for maintenance and migration.

### Common Pitfalls

- **Forgotten first check**: starting a logic string with the wrong instruction can inherit an earlier RLO.
- **Unbalanced brackets**: every `(` requires a matching `)`.
- **Type mismatch**: mixing INT and REAL operands without conversion (`ITD`, `DTR`, `ITR` in STL).
- **Side effects of `SET`/`CLR`**: these change RLO and can silently alter downstream logic.
- **Assuming portability**: mnemonics and modifiers differ across vendors (Mitsubishi, Omron, and others use their own IL dialects).

### Migration Considerations

Migrating from IL/STL to modern languages typically involves:

1. Documenting the intended behavior of each network.
2. Rebuilding equivalent logic in Ladder, FBD, or Structured Text.
3. Verifying with side-by-side simulation and regression tests.

Automated converters exist in some vendor toolchains, but output should be reviewed manually because accumulator-dependent logic may not convert cleanly [Unverified: converter behavior varies by tool and version].

### Conclusion

IL and STL provide direct, sequential control of PLC logic through a working register model. Understanding the current result (IEC IL) and the status word, RLO, and accumulators (Siemens STL) is essential for reading legacy programs, debugging, and migrating them safely. While deprecated or de-emphasized in newer standards, they remain relevant in installed-base maintenance.

### Related Topics

- IL operators, modifiers, and function block invocation in depth
- Siemens STL status word and accumulator behavior
- Address registers and indirect addressing in STL
- Converting IL/STL to Structured Text and Ladder Diagram
- Structured Text fundamentals
- Sequential Function Chart (SFC) steps, transitions, and actions
- Debugging IL/STL programs with online monitoring