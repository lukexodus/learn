## Functional Specification Writing


### Overview

A functional specification (also called a functional design specification, control narrative, or functional requirements document, depending on the organization) is the document that translates process design intent — captured in the P&IDs and instrument documentation covered under interpreting P&IDs and electrical schematics — into a precise, unambiguous description of how the control system must behave. It is the document a PLC programmer should be able to work from directly to implement correct logic, and it is the document against which that logic is later tested and validated.

### Purpose and Position in the Project Lifecycle

**Key Points**

- The functional specification sits between the process design documents (P&IDs, instrument index, I/O list, all covered previously) and the actual PLC program — it is where process engineering intent is converted into specific, testable control behavior statements.
- [Inference] A P&ID alone, even combined with a complete I/O list, generally does not fully specify control behavior — it establishes what instrumentation and equipment exist and how they are physically arranged, but not the specific setpoints, sequencing logic, interlock conditions, and operator interaction behavior required to actually control the process; the functional specification is the document intended to close that gap.
- A well-written functional specification serves multiple audiences: the PLC programmer implementing the logic, the commissioning team verifying the implemented behavior matches intent, the end customer/operations team confirming the described behavior meets their operational needs, and any later engineer maintaining or modifying the system who needs to understand original design intent.

```mermaid
flowchart LR
    PID[P&IDs and Instrument Index] --> FuncSpec[Functional Specification]
    IOList[I/O List] --> FuncSpec
    FuncSpec --> PLCProgram[PLC Program Implementation]
    FuncSpec --> Commissioning[Commissioning Test Procedures]
    FuncSpec --> Training[Operator Training Materials]
```

### Core Content Areas of a Functional Specification

**System Overview and Scope**

**Key Points**

- Establishes the boundaries of what the document covers — which equipment, which process areas, which PLCs/controllers — and explicitly states what is out of scope, since ambiguity about scope boundaries is a common source of gaps where neither party assumed responsibility for specifying certain behavior.
- [Inference] Explicitly stating exclusions (e.g., "upstream feed system control is documented separately and not covered by this specification") is as practically important as stating inclusions, since an unstated assumption about scope boundaries between multiple functional specifications covering adjacent process areas is a common source of a functional gap discovered only during integrated commissioning.

**Operating Modes**

**Key Points**

- Most control systems support multiple operating modes — commonly at minimum **Manual** (operator directly commands individual outputs) and **Automatic** (the PLC sequences and controls based on programmed logic) — and the functional specification must define the precise behavior and available operator actions within each mode, along with the conditions and permissives governing transition between modes.
- Additional modes are common depending on the process type: a **Semi-automatic** mode (operator triggers each step, but the PLC executes the step's detailed actions) is frequently specified for processes needing operator confirmation between major steps; a batch process (per the ISA-88 model covered under batch process control) typically requires the specification to address Hold, Restart, and Abort mode behavior explicitly.
- [Inference] Precisely specifying mode transition conditions (what must be true before the system will allow a transition from Manual to Automatic, for example) is particularly important because ambiguity here is a common source of a control system behaving in a way operators find confusing or unsafe-feeling during commissioning, even when the core sequencing logic itself is correctly implemented.

**Interlocks and Permissives**

**Key Points**

- The functional specification should enumerate every interlock and permissive condition affecting equipment operation, typically cross-referencing the P&ID and often organized as, or supplemented by, a formal **cause and effect matrix** (introduced under interpreting P&IDs and electrical schematics) listing each cause condition and its corresponding effect(s).
- Each interlock statement should specify not only the triggering condition but the resulting action, whether the interlock latches (requiring manual reset) or clears automatically when the condition clears, and any associated alarm or operator notification.

```mermaid
flowchart TD
    Condition[Cause: High-High Level Switch LSH-402 Activated] --> Effect1[Effect: Close Feed Valve FV-310]
    Condition --> Effect2[Effect: Stop Feed Pump PMP-01]
    Condition --> Effect3[Effect: Raise Alarm: Reactor 1 High Level]
    Effect1 --> Latch{Latching?}
    Latch -->|Yes| Reset[Requires Manual Reset After Condition Clears]
    Latch -->|No| AutoClear[Clears Automatically When Condition Clears]
```

**Example Interlock Specification Statement**

```text
Interlock IL-RX1-003: Reactor 1 High-High Level Trip
Cause: LSH-402 (Reactor 1 Level Switch High-High) = ACTIVE
Effect: 
  - Close FV-310 (Reactor 1 Feed Valve) immediately
  - Stop PMP-01 (Reactor 1 Feed Pump) immediately
  - Raise alarm "RX1 HIGH-HIGH LEVEL TRIP" (priority: Critical)
Reset: Latching. Requires operator acknowledgment of alarm AND 
       LSH-402 returning to inactive state AND 
       operator-initiated reset command from HMI.
```

**Key Points**

- [Inference] Writing interlock specifications with this level of explicit, unambiguous detail — precise trigger condition, precise resulting action, and precise reset behavior — is what allows the specification to function as a genuine test case during commissioning verification, rather than as a general description that leaves the actual pass/fail criteria open to interpretation between the programmer and the commissioning reviewer.

**Sequencing Logic**

**Key Points**

- For batch or sequential processes (per the ISA-88 phase/operation/procedure model covered under batch process control), the functional specification should describe each phase's start conditions, the actions taken during the phase, the conditions required to advance to the next phase, and behavior on Hold/Abort during that specific phase.
- For continuous processes, sequencing content more commonly addresses startup and shutdown sequences (e.g., the required order of starting multiple pumps or opening multiple valves to safely bring a continuous process online) rather than a full batch-style phase structure.

**Alarm Philosophy and Alarm List**

**Key Points**

- The functional specification typically defines alarm priority levels (e.g., Critical, High, Low, or a numeric priority scheme) and the criteria for assigning a given alarm to each priority level, alongside a specific alarm list enumerating each alarm's tag, condition, priority, and required operator response.
- [Inference] Establishing a consistent alarm philosophy (rather than allowing alarm priorities to be assigned inconsistently on an ad hoc basis as each individual alarm is implemented) is generally considered important because an alarm system with too many high-priority alarms, or with inconsistent priority assignment logic, tends to reduce operator responsiveness to alarms overall — a well-known practical concern in alarm management practice, closely related to why formal alarm rationalization exercises are common in mature process industries.

**HMI Screen Behavior and Operator Interaction**

**Key Points**

- Describes expected HMI screen navigation, what information and controls appear on each screen, and how operator commands (start/stop, setpoint changes, mode selection) map to underlying PLC actions — this content bridges the functional specification with the HMI design and development activity, without necessarily specifying exact screen layout (which is typically a separate HMI design document/style guide).

### Writing Style and Precision

**Key Points**

- Functional specification statements should use precise, testable, unambiguous language — favoring specific conditions and values over vague qualitative descriptions (e.g., "the pump shall start when the tank level falls below 20% AND the downstream valve FV-310 is confirmed open" rather than "the pump starts when appropriate").
- [Inference] The practice of writing each significant behavior as a discrete, numbered, testable statement (rather than as flowing narrative prose) is generally favored specifically because numbered statements can be directly referenced during commissioning test procedures and traced individually to specific requirements, supporting a clear pass/fail verification process — narrative prose descriptions are harder to trace and verify item-by-item in this way.
- Using consistent terminology matching the I/O list and tag naming convention (covered previously) throughout the functional specification — referring to `FV-310` by that same designation consistently, rather than sometimes as "the feed valve" and sometimes by tag number — reduces ambiguity about which specific physical device or PLC point a given statement addresses.

### Common Structural Format

```mermaid
flowchart TD
    Sec1[1. Scope and References] --> Sec2[2. System Overview]
    Sec2 --> Sec3[3. Operating Modes]
    Sec3 --> Sec4[4. Sequence of Operations]
    Sec4 --> Sec5[5. Interlocks and Permissives]
    Sec5 --> Sec6[6. Alarms]
    Sec6 --> Sec7[7. HMI Requirements]
    Sec7 --> Sec8[8. Appendices: I/O List, Cause and Effect Matrix]
```

### Review and Approval Process

**Key Points**

- Functional specifications are typically circulated for review by process/instrumentation engineers (confirming the specification accurately reflects process design intent), the end customer/operations representative (confirming the specified behavior meets operational needs), and the PLC programmer(s) who will implement the logic (confirming the specification is sufficiently detailed and unambiguous to implement directly).
- [Inference] Involving the PLC programmer in functional specification review, rather than only process/customer stakeholders, is valuable specifically because a programmer reading the document with an eye toward actual implementation is often best positioned to identify genuine ambiguities or gaps (an unspecified edge case, a missing interlock reset condition) that a process engineer or customer reviewer — reading primarily for overall process correctness rather than implementation completeness — might not notice.
- Formal sign-off/approval of the functional specification is commonly treated as a project milestone, since it typically represents the point at which detailed PLC programming work formally begins, and subsequent changes to the specification after this point are commonly managed through a formal change control process rather than informal, undocumented revision.

### Relationship to Testing and Commissioning

**Key Points**

- A well-structured functional specification, with discrete, testable statements as described above, becomes the direct basis for **Factory Acceptance Test (FAT)** and **Site Acceptance Test (SAT)** procedures — each testable statement in the specification can generally be converted into a corresponding test step verifying that behavior.
- [Inference] This direct traceability from functional specification statement to test procedure step is a significant practical reason for insisting on precise, numbered, testable statements during the writing process — a specification written as general narrative description is considerably harder to convert into a systematic, traceable test procedure later in the project, since the tester would need to independently interpret what constitutes a pass or fail for each described behavior.

### Common Pitfalls in Functional Specification Writing

**Key Points**

- Leaving edge cases and failure conditions unspecified (e.g., describing normal sequencing behavior thoroughly but not addressing what happens if a sensor fails or reads out of range during a critical phase) is a frequent gap, since these unspecified conditions often require significant additional programmer judgment or a request for clarification during implementation, delaying the project or, worse, resulting in undocumented, implicit behavior decisions made by the programmer without proper review.
- Specifying implementation details rather than functional behavior (e.g., prescribing specific PLC data types or program organization rather than describing what the system should do) can unnecessarily constrain the programmer's implementation choices and is generally considered outside the appropriate scope of a functional specification, which should describe behavior rather than implementation.
- [Inference] Because functional specifications are frequently written before the specific PLC platform is finally selected, or are intended to remain platform-agnostic, describing required behavior rather than platform-specific implementation approaches also supports specification reuse or platform-independent review, consistent with the general principle (visible across the various PLC platform-specific chapters covered previously) that control concepts and requirements exist at a level above any single vendor's specific programming environment.

**Next Steps**

- Cause and effect matrix development in detail as a structured alternative/supplement to narrative interlock specification
- Alarm rationalization and alarm management philosophy development
- Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) procedure development from functional specification statements
- Change control and revision management for functional specifications during a project
- HMI design specification and style guide development as a related, complementary document