## Ladder Diagram (LD) Language

### Overview

Ladder Diagram is the most widely used and historically foundational programming language among the five defined by IEC 61131-3. Its graphical format, modeled directly after electrical relay control circuit schematics, made it immediately intuitive to the electricians and maintenance technicians who transitioned from hardwired relay panels to programmable controllers in the technology's early adoption era. It remains the dominant language for discrete control logic across the majority of PLC platforms today.

### Key Points

- Ladder Diagram represents logic graphically as a series of "rungs" resembling the rungs of a ladder, with each rung containing contacts (inputs) and coils (outputs) connected between two vertical power rails.
- Basic elements include normally open contacts, normally closed contacts, and output coils, combined in series (AND logic) and parallel (OR logic) arrangements.
- Beyond basic contact/coil logic, Ladder Diagram supports advanced instruction blocks for timers, counters, math operations, data movement, and comparisons, integrated directly into rung logic.
- Ladder Diagram's visual resemblance to relay schematics makes it particularly well-suited to discrete, interlocking logic, though it can become unwieldy for complex mathematical or sequential state-based logic compared to Structured Text or Sequential Function Chart.

### Basic Ladder Diagram Elements

**Power Rails**

Two vertical lines, conventionally on the left and right sides of the diagram, represent the logical power source. Logic "flows" from the left rail to the right rail, though this is a conceptual convention for logical evaluation rather than actual current flow, since the CPU evaluates Boolean logic rather than passing physical electricity through the diagram.

**Normally Open (NO) Contact**

Represents a direct (non-inverted) reference to a Boolean condition. The contact allows logical continuity (passes a TRUE condition) when the referenced value is TRUE/ON.

**Normally Closed (NC) Contact**

Represents an inverted (NOT) reference to a Boolean condition. The contact allows logical continuity when the referenced value is FALSE/OFF.

**Output Coil**

Represents the result of the rung's logic being written to an output (either a physical output point or an internal memory bit). The coil is energized (set to TRUE) when the rung's logic path from left rail to coil is complete (continuous).

```mermaid
flowchart LR
    A[Left Power Rail] --> B["Contact - NO or NC"]
    B --> C[Additional Contacts/Branches]
    C --> D["Output Coil"]
    D --> E[Right Power Rail]
```

### Basic Rung Example: Simple AND Logic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 180">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Simple AND Rung (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="140" stroke="#333" stroke-width="3" />
<line x1="640" y1="50" x2="640" y2="140" stroke="#333" stroke-width="3" />
<line x1="60" y1="95" x2="120" y2="95" stroke="#333" stroke-width="2" />
<line x1="120" y1="80" x2="120" y2="110" stroke="#333" stroke-width="2" />
<line x1="140" y1="80" x2="140" y2="110" stroke="#333" stroke-width="2" />
<text x="130" y="70" text-anchor="middle" font-size="11">Start_PB</text>
<line x1="140" y1="95" x2="220" y2="95" stroke="#333" stroke-width="2" />
<line x1="220" y1="80" x2="220" y2="110" stroke="#333" stroke-width="2" />
<line x1="240" y1="80" x2="240" y2="110" stroke="#333" stroke-width="2" />
<line x1="220" y1="80" x2="240" y2="110" stroke="#333" stroke-width="2" />
<text x="230" y="70" text-anchor="middle" font-size="11">Stop_PB (NC)</text>
<line x1="240" y1="95" x2="560" y2="95" stroke="#333" stroke-width="2" />
<circle cx="580" cy="95" r="18" fill="none" stroke="#2f855a" stroke-width="2.5" />
<text x="580" y="130" text-anchor="middle" font-size="11">Motor_Run</text>
</svg>

### Series and Parallel Logic

**Series Contacts (AND Logic):** Contacts placed in a single sequential line all must be TRUE (closed) for the rung's logic to be continuous, energizing the output coil only when every series condition is satisfied.

**Parallel Branches (OR Logic):** Multiple contact paths arranged as parallel branches allow the rung's logic to be continuous if **any** one of the parallel paths is TRUE, energizing the output coil when at least one branch condition is satisfied.

```mermaid
flowchart LR
    subgraph SeriesAND["Series = AND"]
        S1[Contact A] --> S2[Contact B] --> S3[Coil]
    end
    subgraph ParallelOR["Parallel = OR"]
        P1[Contact A] --> P3[Coil]
        P2[Contact B] --> P3
    end
```

### Common Coil Types Beyond Standard Output

- **Standard (Direct) Coil** — energized when rung logic is TRUE; de-energized when rung logic is FALSE, following the current rung evaluation every scan
- **Latch (Set) Coil** — once energized, remains energized (latched TRUE) even after the rung condition returns to FALSE, until explicitly unlatched by a corresponding unlatch instruction elsewhere in the program
- **Unlatch (Reset) Coil** — forces the referenced bit to FALSE when its rung condition is TRUE, typically paired with a corresponding latch coil elsewhere in the program to implement set/reset (latching) logic
- **One-Shot/Edge-Triggered Coil or Instruction** — activates for exactly one scan when its input condition transitions from FALSE to TRUE (rising edge) or TRUE to FALSE (falling edge), used to trigger a single action on a state change rather than continuously while a condition remains true

### Latching Logic Example (Seal-In Circuit)

A classic Ladder Diagram pattern is the **seal-in** or **latching** circuit, allowing a momentary push-button input to produce a continuously held output:

```mermaid
flowchart LR
    A[Start_PB - NO] --> C[Rung Logic Path]
    B[Motor_Run - NO, Seal-In Branch] --> C
    D[Stop_PB - NC] --> E[Motor_Run Coil]
    C --> D
```

In this pattern, pressing `Start_PB` energizes `Motor_Run`. Because a parallel branch containing a normally open `Motor_Run` contact is wired around (in parallel with) `Start_PB`, once `Motor_Run` energizes, this parallel branch "seals in" the circuit, maintaining continuity even after `Start_PB` is released, until `Stop_PB` (wired as normally closed) is pressed, breaking the circuit and de-energizing `Motor_Run`.

### Advanced Ladder Diagram Instructions

Beyond basic contact/coil logic, modern Ladder Diagram implementations integrate numerous specialized instruction blocks directly into rung logic:

- **Timer instructions** (TON – Timer On Delay, TOF – Timer Off Delay, RTO – Retentive Timer On) — introduce time-based delays into logic sequencing
- **Counter instructions** (CTU – Count Up, CTD – Count Down) — track occurrence counts of a triggering condition
- **Comparison instructions** (equal, greater than, less than, etc.) — evaluate numeric comparisons as part of rung logic continuity
- **Math instructions** (add, subtract, multiply, divide) — perform arithmetic calculations, with the instruction typically "true" when it executes successfully
- **Data movement instructions** (move, copy) — transfer values between memory locations
- **Function block calls** — invoke reusable, encapsulated logic blocks (which may themselves be written in any IEC 61131-3 language) directly within a Ladder rung

### Timer Instruction Example (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 180">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Timer Instruction Rung (svg_diagram)</text>
<line x1="60" y1="50" x2="60" y2="140" stroke="#333" stroke-width="3" />
<line x1="640" y1="50" x2="640" y2="140" stroke="#333" stroke-width="3" />
<line x1="60" y1="95" x2="140" y2="95" stroke="#333" stroke-width="2" />
<line x1="140" y1="80" x2="140" y2="110" stroke="#333" stroke-width="2" />
<line x1="160" y1="80" x2="160" y2="110" stroke="#333" stroke-width="2" />
<text x="150" y="70" text-anchor="middle" font-size="11">Conveyor_Run</text>
<line x1="160" y1="95" x2="280" y2="95" stroke="#333" stroke-width="2" />
<rect x="280" y="65" width="160" height="60" fill="none" stroke="#2f855a" stroke-width="2" />
<text x="360" y="90" text-anchor="middle" font-size="11">TON</text>
<text x="360" y="108" text-anchor="middle" font-size="10">Preset: 5000ms</text>
<line x1="440" y1="95" x2="640" y2="95" stroke="#333" stroke-width="2" />
</svg>

### Rung Execution Order and Scan Cycle Interaction

Ladder Diagram rungs execute sequentially, top to bottom, once per scan cycle, with each rung's output potentially affecting the evaluation of subsequent rungs within that same scan (since earlier rungs execute and update their results before later rungs are evaluated). This sequential, top-to-bottom execution order is a key characteristic that programmers must understand, since it determines whether a later rung "sees" an earlier rung's result within the same scan, or must wait until the following scan.

### Ladder Diagram Strengths and Limitations

| Well-Suited For | Less Well-Suited For |
| --- | --- |
| Discrete interlocking and permissive logic | Complex mathematical algorithms |
| Motor start/stop and safety circuits | Extensive string manipulation |
| Simple sequencing with a small number of states | Large, complex sequential state machines (better suited to SFC) |
| Logic requiring familiarity for electricians/technicians without formal programming background | Recursive or highly abstracted programming patterns |

[Inference] While Ladder Diagram can technically express nearly any logic through creative use of advanced instructions and function blocks, its graphical, rung-based format tends to become visually complex and harder to maintain for highly mathematical or deeply nested conditional logic compared to a textual language like Structured Text, which is why many real-world programs combine Ladder Diagram for discrete interlocking logic with Structured Text or function blocks for more complex calculations, rather than relying exclusively on one language throughout an entire project.

### Practical Troubleshooting Advantage

A significant practical advantage of Ladder Diagram is that most programming software displays the **live logic state** directly on the rung during troubleshooting — energized contacts and coils are typically highlighted (commonly shown in a different color, such as green), allowing a technician to visually trace exactly which conditions are currently true or false and quickly identify why a particular output is or is not energized, without needing to interpret abstract variable values as would be necessary with a purely textual language.

### Conclusion

Ladder Diagram remains the dominant and most immediately intuitive IEC 61131-3 language for discrete industrial control logic, owing to its direct visual resemblance to the relay control schematics from which it originated. Its strength lies in expressing interlocking, permissive, and sequencing logic in a format readily understood by electrical maintenance personnel, complemented by live logic-state visualization during troubleshooting, while more complex mathematical or highly sequential logic is often better expressed using Structured Text or Sequential Function Chart within the same overall program.

**Related Topics**

- Overview of the IEC 61131-3 Standard
- Boolean Logic and Truth Tables
- Timers and Counters in PLC Programming
- Structured Text Programming Fundamentals
- Sequential Function Chart Programming
- Edge Detection and One-Shot Instructions in Ladder Logic