## Safety PLCs and Safety-Rated Logic


### Overview

Safety PLCs are controllers specifically certified to execute safety-instrumented functions (SIFs) that protect people, equipment, and the environment from hazards arising from process or machinery faults. They differ from standard PLCs not merely in programming style but in certified hardware architecture, diagnostic coverage, and software development lifecycle requirements governed by functional safety standards such as IEC 61508 (generic functional safety), IEC 62061 and ISO 13849 (machinery-specific), and IEC 61511 (process industry safety instrumented systems). This topic covers the architecture, programming practices, and lifecycle requirements specific to safety-rated logic, distinct from standard (non-safety) PLC programming.

### Why Standard PLCs Are Insufficient for Safety Functions

- **Key Points**
  - Standard PLC hardware is not designed or certified to detect its own internal failures (e.g., a stuck-at fault in an output transistor) with the diagnostic coverage required to claim a specific safety integrity level.
  - A standard PLC executing "safety-like" logic (e.g., an emergency stop written in ordinary ladder logic on a non-certified controller) generally cannot be credited with a quantified risk reduction in a formal safety analysis, because the hardware/software has not been certified against the relevant standard's failure-mode requirements.
  - Safety PLCs incorporate certified self-diagnostics, redundant processing (in many architectures), and safety-rated communication protocols specifically to achieve and maintain a target Safety Integrity Level (SIL) or Performance Level (PL) over the system's operational life.

### Safety Integrity Levels and Performance Levels

| Standard | Metric | Levels |
| --- | --- | --- |
| IEC 61508 / IEC 61511 | Safety Integrity Level (SIL) | SIL 1 (lowest) to SIL 4 (highest) |
| ISO 13849 | Performance Level (PL) | PL a (lowest) to PL e (highest) |
| IEC 62061 | SIL (machinery-specific application of IEC 61508 concepts) | SIL 1 to SIL 3 |

- **Key Points**
  - SIL/PL targets are derived from a formal risk assessment of the specific hazard (e.g., using risk graphs, LOPA — Layer of Protection Analysis, or similar methodologies), not chosen arbitrarily by the engineer.
  - Higher SIL/PL levels generally require greater diagnostic coverage, redundancy, and/or lower permissible probability of failure on demand (PFD) — the exact required architecture (e.g., single-channel vs. dual-channel with diagnostics) depends on the target level and the specific standard applied. [Inference — precise architectural requirements vary by standard, application sector, and specific clause, and should be verified against the governing standard for the application rather than generalized.]

### Safety PLC Hardware Architecture

```mermaid
flowchart TD
    subgraph SafetyPLC["Safety PLC (svg_diagram omitted - text label)"]
        CPU1["Processor Channel A"]
        CPU2["Processor Channel B"]
        COMP["Comparator / Voter Logic"]
    end
    IN["Safety-Rated Inputs (redundant)"] --> CPU1
    IN --> CPU2
    CPU1 --> COMP
    CPU2 --> COMP
    COMP -->|"agreement required"| OUT["Safety-Rated Outputs"]
    COMP -->|"discrepancy"| FAULT["Safe State / Diagnostic Fault"]
```

- **Key Points**
  - Many certified safety PLCs use dual-channel (or higher redundancy) processing architectures where two independent processors execute the same logic and continuously compare results; a discrepancy forces the system to a defined safe state rather than continuing operation on unverified output. [Inference — specific architecture varies significantly by vendor and product line, and single-channel architectures with high diagnostic coverage are also used to meet certain SIL/PL targets; the exact architecture should be verified against the specific certified product's safety manual.]
  - Safety-rated I/O modules incorporate diagnostics (e.g., line-fault detection on wiring, cross-fault detection between redundant channels) that standard I/O modules typically do not provide.
  - Safety PLCs are generally certified as a complete hardware/firmware/programming-environment package by an accredited certification body (e.g., TÜV), and using certified hardware alone does not guarantee a certified safety function — the complete safety function, including field devices and logic, must be validated against the target SIL/PL.

### Programming Safety Logic

#### Restricted/Certified Function Block Libraries

- **Key Points**
  - Safety PLC programming environments typically restrict the programmer to a certified library of safety function blocks (e.g., certified `Emergency_Stop`, `Two_Hand_Control`, `Muting`, `Safety_Gate_Monitoring` blocks) rather than allowing arbitrary custom logic to implement safety functions, because the certification covers the specific, tested behavior of those blocks.
  - Custom logic combining certified safety function blocks (e.g., routing outputs of a certified `Emergency_Stop` block into application-specific interlock logic) is generally permitted, but the certified blocks' internal implementation is typically not user-modifiable.
  - This is a fundamental departure from standard PLC programming practice (covered under Structured Text and Function Block Programming), where custom function block implementation is the norm — in safety programming, the certified block boundary is deliberately not meant to be crossed.

#### Example: Certified Function Block Usage Pattern (Illustrative)

```pascal
// Illustrative pattern only — actual safety FB names, parameters, and
// certification status are vendor- and product-specific and must be
// verified against the certified safety manual for the target platform.
VAR
    EStop1        : FB_EmergencyStop;      // certified safety function block
    GuardDoor1    : FB_SafetyGateMonitor;   // certified safety function block
    SafeOutputCmd : BOOL;
END_VAR

EStop1(EStopInput1 := DI_EStop_ChA, EStopInput2 := DI_EStop_ChB);
GuardDoor1(GuardInput1 := DI_Guard_ChA, GuardInput2 := DI_Guard_ChB);

SafeOutputCmd := EStop1.SafetyOutput AND GuardDoor1.SafetyOutput;
```

[Unverified] Exact function block names, required parameters, and available certified libraries vary substantially by safety PLC vendor and platform version; the pattern above illustrates the general structure (combining certified block outputs) rather than a specific vendor's actual API.

### Common Safety Function Patterns

- **Emergency stop circuits**: dual-channel monitored inputs, requiring both channels to agree; discrepancy or either channel opening forces a safe-state output.
- **Safety gate/interlock monitoring**: verifies a guard door or interlock is closed before permitting hazardous motion, often combined with gate-locking to prevent opening during a hazardous cycle.
- **Two-hand control**: requires simultaneous, sustained actuation of two separated controls to initiate a hazardous machine cycle, preventing a single hand from being in a danger zone during actuation.
- **Muting**: temporarily bypasses a safety function (e.g., a light curtain) under tightly controlled, monitored conditions (e.g., to allow legitimate material passage on a conveyor), requiring certified muting logic to avoid defeating the safety function inappropriately.
- **Safe speed/position monitoring**: verifies a machine axis remains within a safe speed or position envelope, commonly used to allow limited operator access during reduced-speed operation rather than requiring full machine stop.

### Safety Software Development Lifecycle

- **Key Points**
  - Functional safety standards generally mandate a structured software development lifecycle distinct from typical PLC application development — including formal requirements specification (Safety Requirements Specification, SRS), design review, verification and validation planning, and documented testing against each safety function's requirements.
  - **Functional Safety Assessment (FSA)**: an independent review (by a person or team not involved in the original design) is commonly required, particularly at higher SIL/PL targets, to verify the implemented system meets its safety requirements.
  - **Proof testing**: periodic testing of safety functions in the field is generally required to verify continued correct operation and to validate the assumed probability of failure on demand (PFD) used in the original SIL calculation; proof test intervals are a required input to that calculation, not an afterthought.
  - Modification of safety logic post-commissioning is typically subject to a formal management-of-change process with re-verification, given that an undocumented change to safety logic can silently invalidate the certified safety function.

### Separation from Standard (Non-Safety) Control Logic

```mermaid
flowchart LR
    subgraph SafetyDomain["Safety-Rated Domain (svg_diagram omitted - text label)"]
        SPLC["Safety PLC / Safety CPU"]
        SIO["Safety-Rated I/O"]
    end
    subgraph StandardDomain["Standard Control Domain"]
        PLC["Standard PLC"]
        SCADA["SCADA / HMI"]
    end

    SPLC --> SIO
    SPLC -.->|"safety-rated network (e.g., certified black-channel protocol)"| PLC
    PLC --> SCADA
    SIO -->|"independent safe-state authority"| Field["Field Actuators (final safe state)"]
```

- **Key Points**
  - Safety logic architecture commonly maintains independent authority over final safe-state actuation, so a fault or malicious/erroneous command in the standard control/SCADA layer cannot itself defeat the safety function — this independence is a core functional safety design principle, not an optional convenience.
  - Where safety and standard controllers communicate (e.g., safety status reported to SCADA for operator visibility), this communication is typically for monitoring/visibility only and is not the mechanism by which the safety function itself is enforced.
  - Some platforms support integrated safety (safety and standard logic on a common backplane/controller family with logically separated, certified safety CPUs) versus fully separate safety and standard PLC systems; the appropriate architecture depends on the application, risk assessment, and vendor platform capabilities. [Inference — the specific tradeoffs and applicability of integrated vs. separate architectures depend on the facility's risk profile and should be evaluated case by case rather than assumed.]

### Diagnostics, Fault Reaction, and Safe State

- **Key Points**
  - A defined **safe state** must be established for every safety function during design — commonly, but not always, de-energized (i.e., removing power/motion is the safe direction); some applications require an energized safe state, and the correct safe-state direction must be determined by hazard analysis, not assumed by default.
  - Detected internal faults (e.g., channel discrepancy, I/O diagnostic failure) must drive the system to the defined safe state within the required safety reaction time, which is itself a parameter derived from the hazard's response-time requirements during risk assessment.
  - Diagnostic coverage (the proportion of possible dangerous failures the system can detect) is a quantified input to the SIL/PL calculation, and is a certified property of the specific hardware/firmware combination rather than something the application programmer can improve through logic alone.

### Related Topics

- IEC 61131-3 Programming Languages and Ladder Logic
- PLC Program Architecture and Modularization
- Layer of Protection Analysis (LOPA) and Risk Assessment
- IEC 61508 and IEC 61511 Functional Safety Lifecycle
- ISO 13849 Machinery Safety Performance Levels
- Safety-Rated Communication Protocols (Black-Channel Networks)
- Management of Change Processes for Industrial Control Systems