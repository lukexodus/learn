## Ladder Logic and Structured Text Programming


### Overview

Ladder Logic (LD) and Structured Text (ST) are two of the five programming languages standardized under IEC 61131-3 for programmable logic controllers. They represent fundamentally different programming paradigms — graphical relay-logic emulation versus textual high-level programming — yet both compile to execute within the same deterministic PLC scan-cycle model. In Cyber-Physical Systems, the choice between them (or their combined use within a single controller) shapes how control logic is authored, maintained, and verified at the physical-digital control boundary.

### Ladder Logic (LD)

#### Origins and Paradigm

Ladder Logic was designed to visually resemble electrical relay ladder schematics, allowing electricians and controls engineers familiar with relay-based control panels to transition to PLC programming with minimal retraining. The program is drawn as a series of horizontal "rungs" between two vertical "rails" representing power and ground/neutral, conceptually modeling current flow through contacts to energize coils.

#### Core Elements

- **Rails**: Two vertical lines representing the power (left) and return (right) buses of the virtual circuit.
- **Rungs**: Horizontal lines between the rails, each representing one logical/control statement.
- **Contacts**: Symbols representing input conditions.
  - Normally Open (NO) contact `—| |—`: passes logic "power" (evaluates true) when the associated bit is 1/ON.
  - Normally Closed (NC) contact `—|/|—`: passes logic "power" when the associated bit is 0/OFF.
- **Coils**: Symbols representing outputs, `—( )—`, energized (set to 1) when the rung's logic evaluates true.
- **Branches**: Parallel paths within a rung representing OR logic; series contacts represent AND logic.

#### Basic Example: AND/OR Logic

A motor starts if a Start button is pressed AND a Stop button is not pressed, OR if the motor is already running (seal-in/latching logic) AND Stop is not pressed:

```plaintext
Rung 1:
|--[ Start ]---+------------------[/ Stop ]----( Motor )--|
|              |                                          |
|--[ Motor ]---+                                          |
```

This is the classic **seal-in circuit**: once `Motor` energizes, its own normally-open contact (parallel with `Start`) keeps the rung true even after `Start` is released, until `Stop` is pressed.

#### Common Instruction Types

| Instruction | Symbol | Function |
| --- | --- | --- |
| Normally Open Contact | `—| |—` | True when input bit = 1 |
| Normally Closed Contact | `—|/|—` | True when input bit = 0 |
| Output Coil | `—( )—` | Sets output bit = 1 when rung true |
| Set (Latch) Coil | `—(S)—` | Sets bit = 1 and holds, even if rung goes false |
| Reset (Unlatch) Coil | `—(R)—` | Resets bit = 0, even if rung goes false |
| Timer (TON) | Block | Delays output ON by a configured time after input goes true |
| Counter (CTU) | Block | Increments count on each rising edge of input; output true at preset |
| Compare (e.g., GRT, EQU) | Block | Compares two values, true if condition met |
| Move (MOV) | Block | Copies a value from source to destination |

#### Timer Example

A conveyor motor should run for 5 seconds after a start pulse, then stop automatically:

```plaintext
Rung 1:
|--[ Start ]------------------------( Motor )--|

Rung 2:
|--[ Motor ]----[TON: Timer1, PT=5.0s]----------|

Rung 3:
|--[ Timer1.DN ]----[/ ]---------------( Motor )--|
```

[Inference] The exact instruction naming (TON, PT, DN) shown here follows common Rockwell/Allen-Bradley and IEC 61131-3 conventions, but exact tag names, timer block syntax, and available instruction sets vary by vendor (Siemens, Schneider, Rockwell, etc.), so specific programs should be verified against the target platform's instruction reference.

#### Ladder Logic Execution within the Scan Cycle

Ladder rungs are evaluated top-to-bottom, left-to-right, once per scan, reading from the input image table and writing to the output image table (per the standard PLC scan-cycle architecture: input scan → program execution → output scan). This ordering matters: a coil energized on Rung 1 is immediately visible to a contact referencing that same coil on Rung 5 within the *same* scan, but a contact referencing a coil on a *later* rung sees that coil's value from the *previous* scan — a subtlety that affects logic design for interdependent rungs.

### Structured Text (ST)

#### Origins and Paradigm

Structured Text is a high-level, Pascal-like textual language designed for algorithmically complex logic that is cumbersome to express graphically — mathematical calculations, string manipulation, complex conditional branching, and iterative loops. It is the IEC 61131-3 language most similar to conventional software programming languages.

#### Syntax Fundamentals



```
(* Variable declaration example *)
VAR
    Temperature : REAL;
    SetPoint : REAL := 75.0;
    Error : REAL;
    HeaterOn : BOOL;
    IntegralSum : REAL := 0.0;
    Kp : REAL := 2.0;
    Ki : REAL := 0.1;
    OutputCmd : REAL;
END_VAR

(* Control logic *)
Error := SetPoint - Temperature;
IntegralSum := IntegralSum + (Error * 0.1);  (* 0.1 = scan/sample period *)
OutputCmd := (Kp * Error) + (Ki * IntegralSum);

IF Temperature < SetPoint THEN
    HeaterOn := TRUE;
ELSIF Temperature >= SetPoint THEN
    HeaterOn := FALSE;
END_IF;
```

#### Core Language Constructs

- **Assignment**: `Variable := Expression;`
- **Conditional**: `IF ... THEN ... ELSIF ... ELSE ... END_IF;`
- **Case selection**: `CASE Variable OF 1: ... 2: ... ELSE ... END_CASE;`
- **Loops**: `FOR i := 1 TO 10 DO ... END_FOR;`, `WHILE condition DO ... END_WHILE;`, `REPEAT ... UNTIL condition END_REPEAT;`
- **Function Blocks**: Reusable, instantiable logic units with internal state, e.g., `Timer1(IN := StartBit, PT := T#5s);`
- **Comments**: `(* comment text *)`

#### Example: Multi-Stage Batch Sequencing in ST



```
CASE BatchState OF
    0: (* Idle *)
        IF StartCommand THEN
            BatchState := 1;
        END_IF;

    1: (* Fill *)
        FillValve := TRUE;
        IF LevelSensor >= FillSetpoint THEN
            FillValve := FALSE;
            BatchState := 2;
        END_IF;

    2: (* Mix *)
        MixerMotor := TRUE;
        MixTimer(IN := TRUE, PT := T#30s);
        IF MixTimer.Q THEN
            MixerMotor := FALSE;
            BatchState := 3;
        END_IF;

    3: (* Drain *)
        DrainValve := TRUE;
        IF LevelSensor <= 0.0 THEN
            DrainValve := FALSE;
            BatchState := 0;
        END_IF;

    ELSE
        BatchState := 0; (* fault recovery to idle *)
END_CASE;
```

This pattern — a state variable driving a `CASE` statement — is the ST equivalent of a Sequential Function Chart (SFC) and is a common idiom for implementing state machines in batch and sequential process control.

### Comparative Analysis

```mermaid
flowchart LR
    A[Control Task] --> B{Task Nature}
    B -->|Discrete on/off logic,<br/>interlocks, relay replacement| C[Ladder Logic]
    B -->|Math, string handling,<br/>complex algorithms, PID tuning| D[Structured Text]
    B -->|Sequential/batch state<br/>machines| E[SFC often paired with ST/LD]
    C --> F[Deployed in same<br/>PLC scan cycle]
    D --> F
    E --> F
```

| Aspect | Ladder Logic | Structured Text |
| --- | --- | --- |
| **Representation** | Graphical (rungs, contacts, coils) | Textual (statements, keywords) |
| **Best suited for** | Discrete/Boolean logic, interlocking, simple sequencing | Complex math, data handling, algorithms, string/array processing |
| **Readability for electricians** | High (resembles relay schematics) | Lower without programming background |
| **Version control / diffing** | Difficult (graphical diffs are less precise) | Easier (plain text works with standard version control tools) |
| **Complex conditional logic** | Verbose, can become unwieldy | Concise (nested IF/CASE constructs) |
| **Industry adoption** | Dominant in North American discrete manufacturing | Common in process industries, Europe, and complex algorithmic tasks |

### Key Points

- Both languages target the same underlying execution model: the PLC scan cycle with its input image table, program execution phase, and output image table, so understanding scan-cycle timing applies equally to programs written in either language.
- IEC 61131-3 permits **mixed-language programming** within a single PLC project — a common CPS engineering pattern uses Ladder Logic for straightforward interlocks/safety logic and Structured Text for complex calculations (e.g., PID tuning, recipe management, data logging), often organized as separate Program Organization Units (POUs) called from a main routine.
- **Function Blocks** (reusable, encapsulated logic with persistent internal state) are a shared concept across IEC 61131-3 languages and are the basis for creating standardized, reusable control modules (e.g., a standardized motor-start function block used across many rungs or ST calls).
- Ladder Logic's top-to-bottom, left-to-right scan order creates **implicit sequencing dependencies** between rungs that programmers must understand to avoid one-scan-delayed logic errors; ST's sequential statement execution has analogous top-to-bottom dependency but is often more intuitive to programmers with conventional software backgrounds.
- [Inference] Vendor-specific IDEs (Rockwell Studio 5000, Siemens TIA Portal, Schneider EcoStruxure, CODESYS-based platforms) implement IEC 61131-3 with vendor extensions and minor syntax variations, so code is not always directly portable between platforms without adaptation, despite the shared standard.

### Debugging and Online Monitoring

A major practical advantage of both languages in the PLC context is **online monitoring**: while the PLC is running, the programming software can display live values overlaid on the rungs (Ladder) or as watch-variable panels (ST), allowing engineers to observe contact states, coil energization, and variable values in real time without interrupting the scan cycle — a debugging capability central to commissioning and troubleshooting CPS control logic on the factory floor.

### Conclusion

Ladder Logic and Structured Text serve complementary roles within IEC 61131-3-based PLC programming: Ladder Logic's visual, relay-inspired representation suits discrete interlocking and logic that benefits from electrical-schematic familiarity, while Structured Text's textual, high-level syntax suits complex algorithms, data manipulation, and state-machine logic. Both execute within the identical deterministic scan-cycle architecture, and modern CPS control systems frequently combine them within a single controller project, selecting the language best suited to each logical subsystem.

**Related Topics**

- Function Block Diagram (FBD) and Sequential Function Chart (SFC) programming
- PLC scan cycle and deterministic execution timing
- PID control implementation in Structured Text
- IEC 61131-3 data types and Program Organization Units (POUs)
- Version control and CI/CD practices for PLC code
- Safety-rated PLC programming (IEC 61508/61511 considerations)
- Vendor-specific PLC IDEs: Rockwell Studio 5000, Siemens TIA Portal, CODESYS