## Interpreting P&IDs and Electrical Schematics


### Overview

Piping and Instrumentation Diagrams (P&IDs) and electrical schematics are the primary engineering documents a PLC programmer must interpret before writing control logic. A P&ID describes the process itself — the equipment, piping, and instrumentation involved and how they are physically and functionally connected — while electrical schematics describe how field devices are actually wired to PLC I/O, power sources, and each other. Competent interpretation of both is a prerequisite for translating a process design into correct, safe PLC logic.

### P&ID Fundamentals

**Key Points**

- A P&ID represents the physical process flow (vessels, pumps, valves, piping) together with the instrumentation (sensors, transmitters, control elements) monitoring and controlling that process — it is fundamentally a process document, not an electrical or logic document.
- P&IDs use standardized symbols (per ISA-5.1 or similar national/international conventions) for equipment, valves, and instruments, allowing an engineer trained in the standard to interpret a P&ID from any project without needing project-specific symbol legends, though most projects still include a legend sheet documenting any non-standard symbols.
- [Inference] Because a PLC program's logic must ultimately correspond to physical valves, pumps, and sensors described in the P&ID, misreading or misunderstanding the P&ID's depicted process relationships (e.g., which valve feeds which vessel, or the intended sequence of a fill operation) is a common root cause of control logic that is syntactically correct but functionally wrong relative to the actual intended process behavior.

### ISA-5.1 Instrument Tag Numbering

**Key Points**

- Instruments on a P&ID are labeled with a **tag number** following the ISA-5.1 convention, typically consisting of a letter code identifying the measured/controlled variable and function, followed by a loop number.
- The first letter typically identifies the measured or initiating variable (e.g., `T` for temperature, `P` for pressure, `F` for flow, `L` for level), and subsequent letters identify the instrument's function (e.g., `T` for transmitter, `I` for indicator, `C` for controller, `V` for valve, `S` for switch).

| Example Tag | Interpretation |
| --- | --- |
| TT-101 | Temperature Transmitter, loop 101 |
| PIC-205 | Pressure Indicating Controller, loop 205 |
| FV-310 | Flow (Control) Valve, loop 310 |
| LSH-402 | Level Switch, High, loop 402 |
| PSL-115 | Pressure Switch, Low, loop 115 |

**Key Points**

- [Confirmed] The ISA-5.1 letter code convention is widely adopted across the process industries as a standardized instrument identification scheme, though project-specific variations and legacy tagging conventions do exist, so the specific project's tag numbering legend should always be confirmed rather than assumed to universally match the standard letter table without verification.
- The loop number groups related instruments together — for example, `TT-101` (transmitter) and `TIC-101` (indicating controller) sharing loop number 101 indicates they belong to the same control loop, even though they appear as separate symbols on the diagram.

### Common P&ID Symbols

```mermaid
flowchart LR
    subgraph Legend["Common P&ID Symbol Concepts (described, not literal ISA symbols)"]
        direction TB
        Vessel[Vessel/Tank: rectangle or specific vessel shape]
        Pump[Pump: circle with triangle indicating flow direction]
        ControlValve[Control Valve: valve body symbol with actuator on top]
        Instrument[Instrument: circle, tag number inside]
        Line[Process Line: solid line, direction implied by flow arrows]
    end
```

**Key Points**

- **Instrument bubbles**: A circle represents a field-mounted instrument; a circle with a horizontal line through it typically represents an instrument mounted on a local panel; a circle with two horizontal lines typically represents an instrument integrated into the DCS/PLC control system (i.e., a "soft" point rather than a discrete physical device) — this distinction matters directly for the PLC programmer, since it indicates whether a physical I/O point exists at all for that function or whether it is purely a calculated/displayed value within the control system.
- **Line types**: Process piping is typically drawn as a solid line; instrument signal lines (electrical, pneumatic, or data) are typically drawn as different line styles (dashed, dash-dot, etc.) per the project's legend — correctly distinguishing a process line from a signal line is essential to avoid confusing the physical piping path with the instrumentation wiring/signal path.
- **Valve types**: Different valve symbols distinguish gate valves, globe valves, check valves, control valves (with actuator symbols indicating pneumatic, electric, or hydraulic actuation), and safety/relief valves — the specific valve type shown affects whether and how that valve can be controlled by the PLC at all (e.g., a manual gate valve has no PLC interface, while a control valve with a positioner does).

### Reading a P&ID for Control Logic Development

**Key Points**

- A PLC programmer developing control logic from a P&ID typically traces the process flow path first (understanding what feeds what, in what sequence, under what conditions) before focusing on the specific instrument tags that will map to PLC I/O.
- Interlocks and permissives are sometimes shown directly on the P&ID (e.g., a note indicating a valve should not open unless a certain level switch is satisfied) but are just as often documented separately in a **cause and effect matrix** or interlock narrative referenced by, but not fully depicted on, the P&ID itself — a P&ID alone is frequently insufficient to fully specify control logic without these supporting documents.
- [Inference] Because P&IDs are process-design documents rather than control-logic specification documents, they generally establish what instrumentation exists and how the process is physically arranged, while the specific logic behavior (setpoints, interlock conditions, sequencing details) is typically detailed in supplementary documents such as a functional design specification, control narrative, or cause-and-effect matrix — treating the P&ID as a complete and sufficient control logic specification on its own is a common source of ambiguity or gaps during PLC program development.

```mermaid
flowchart TD
    PID[P&ID: Process Flow and Instrument Locations] --> CENM[Cause and Effect Matrix / Interlock Narrative]
    PID --> ControlNarrative[Control Narrative / Functional Design Spec]
    CENM --> PLCLogic[PLC Control Logic]
    ControlNarrative --> PLCLogic
    PID --> PLCLogic
```

### Electrical Schematics: Purpose and Types

**Key Points**

- Electrical schematics document the actual wiring — power distribution, control circuit wiring, field device termination, and PLC I/O wiring — translating the P&ID's process/instrumentation intent into physically buildable and verifiable electrical connections.
- **One-line (single-line) diagrams**: Simplified diagrams showing power distribution at a high level (main breakers, transformers, motor control centers) using a single line to represent what is often a three-phase circuit, intended for understanding overall power system architecture rather than detailed wiring.
- **Wiring diagrams / ladder schematics**: Detailed diagrams showing actual terminal-to-terminal wiring connections, including wire numbers, terminal block designations, and specific field device connections — this is the level of detail a technician uses to physically wire or troubleshoot a panel.
- **I/O wiring diagrams**: Specifically show how field devices (sensors, actuators) connect to PLC input and output modules, including terminal numbers, module slot/channel assignments, and wire numbering — this is generally the most directly relevant document type for a PLC programmer verifying or troubleshooting the correspondence between physical field wiring and the PLC's I/O addressing/tag configuration.

### Reading Electrical Ladder Schematics

**Key Points**

- Electrical schematics (as opposed to PLC ladder logic, which is a software representation) depict actual physical relay logic, hardwired interlocks, and power circuits using the same general ladder convention (two vertical power rails with horizontal rungs of contacts and coils), but represent real wires and real devices rather than software instructions.
- **Wire numbers**: Each wire segment in a schematic typically carries a unique wire number, allowing a specific physical wire to be traced across multiple schematic sheets and cross-referenced during troubleshooting or panel wiring verification.
- **Cross-reference notation**: Where a relay coil appears on one schematic sheet, its corresponding contacts (which may appear on other rungs or other sheets) are typically cross-referenced with a sheet/rung location notation, allowing the reader to trace the complete effect of a given relay's operation across a multi-sheet schematic set.
- [Inference] Distinguishing between hardwired electrical/relay logic shown on a schematic (which exists as actual physical relays and wiring, independent of the PLC) and PLC-based logic (which exists purely in software and can be reconfigured without rewiring) is important during troubleshooting, since a fault could originate in either domain, and confusing the two (e.g., assuming a hardwired safety interlock is instead implemented in PLC software, or vice versa) can lead to incorrect troubleshooting conclusions or, more critically, incorrect assumptions about a safety circuit's actual implementation.

### Symbols Common to Electrical Schematics

| Symbol Concept | Typical Meaning |
| --- | --- |
| Normally-open contact | `— |
| Normally-closed contact | `— |
| Coil (relay or contactor) | `—( )—` — energizes the associated contacts elsewhere in the schematic |
| Timer contact (on-delay/off-delay) | Similar to standard contact with a timing designation, delayed operation relative to its coil |
| Motor overload contact | Normally-closed contact that opens on detected motor overcurrent condition |

**Key Points**

- [Inference] Because standard ladder-style electrical schematic symbols visually resemble PLC ladder logic programming symbols (both use similar contact/coil notation), a programmer with PLC ladder logic experience can generally read basic hardwired electrical schematics with relatively little additional training in the symbol conventions themselves, though understanding the physical circuit implications (actual current flow, physical device behavior, wire numbering/cross-referencing conventions) requires distinct knowledge beyond familiarity with PLC programming software alone.

### Correlating P&IDs with Electrical/I&C Documents

**Key Points**

- A complete engineering package typically requires cross-referencing the P&ID (process intent and instrument tag numbers), the instrument index/datasheet (specific instrument model, range, signal type — e.g., 4-20mA, HART, discrete contact), and the electrical/I&C wiring diagram (physical terminal connections to specific PLC I/O channels) to fully understand how a given P&ID instrument tag maps to a specific physical PLC input or output point.
- **I/O list**: A tabular document (often maintained in a spreadsheet, and closely related to the PLC tag/variable table covered under the various PLC programming platforms) cross-referencing each P&ID instrument tag to its specific PLC address/tag name, module/channel assignment, signal type, and engineering unit range — this document is frequently the single most directly useful cross-reference for a PLC programmer translating P&ID intent into actual PLC tag configuration.

```mermaid
flowchart LR
    PID[P&ID: Instrument Tag e.g. TT-101] --> InstrumentIndex[Instrument Index/Datasheet:
Range, Signal Type, Manufacturer]
    PID --> IOList[I/O List:
PLC Address, Module/Channel, Tag Name]
    IOList --> WiringDiagram[Electrical Wiring Diagram:
Physical Terminal Connections]
    IOList --> PLCTagTable[PLC Tag Table/Variable Declarations]
```

**Example**

A pressure transmitter shown on the P&ID as `PT-205` might be cross-referenced through the I/O list to PLC tag `Reactor_Pressure_PV`, wired to analog input module slot 3, channel 2, with a configured range of 0–150 psi corresponding to a 4-20mA signal — this chain of cross-references (P&ID tag → I/O list → electrical wiring diagram → PLC tag configuration) is a routine but essential verification exercise during commissioning and troubleshooting.

### Common Interpretation Pitfalls

**Key Points**

- Confusing a P&ID's depicted **normal/default valve position** (typically shown at the valve symbol, e.g., fail-open or fail-closed on loss of signal/air) with the valve's **current operating state** during a specific process condition — the P&ID shows the failure/default position, not necessarily the position during normal running operation, which is a frequent source of confusion when first interpreting a P&ID.
- Assuming a P&ID revision is current without checking the revision block and comparing against the electrical schematic's revision — P&IDs and electrical schematics are frequently revised independently during a project, and working from mismatched revisions of these two document types is a common source of as-built discrepancies discovered during commissioning.
- [Inference] Because both P&IDs and electrical schematics are subject to ongoing revision throughout a project's design and construction phases, confirming that the specific documents being used for PLC programming are the current, approved-for-construction revision (rather than an earlier design-stage version) is a routine but important verification step, particularly on longer projects where document revisions may occur after initial PLC program development has already begun.

**Next Steps**

- ISA-5.1 instrument identification letter codes in complete detail
- Cause and effect matrix development and its relationship to interlock logic implementation
- I/O list development and management practices for large projects
- Reading motor control center (MCC) one-line diagrams and motor starter schematics
- As-built documentation practices and revision control for P&IDs and electrical schematics