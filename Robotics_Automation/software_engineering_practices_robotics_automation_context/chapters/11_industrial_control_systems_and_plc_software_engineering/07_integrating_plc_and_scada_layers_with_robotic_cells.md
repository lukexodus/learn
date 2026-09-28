## Integrating PLC and SCADA Layers with Robotic Cells

### Overview

Robotic work cells rarely operate as isolated systems in industrial deployments — they typically coordinate with PLC-controlled peripheral equipment (conveyors, part-presence sensors, safety gates, fixturing) and report status upward to SCADA for line-level monitoring and control. This integration requires deliberate architectural decisions about signal exchange, handshaking protocols, data mapping, and where control authority resides, since a robot controller and a PLC are architecturally distinct systems with different execution models that must be reconciled at the cell boundary.

### Architectural Roles in a Robotic Cell

```mermaid
flowchart TD
    subgraph SCADA_Layer["SCADA / Line Supervisory Layer (svg_diagram omitted - text label)"]
        SCADA["SCADA Server / HMI"]
    end
    subgraph PLC_Layer["PLC / Cell Controller Layer"]
        PLC["Cell PLC"]
        PERIPH["Conveyors, Fixtures, Sensors"]
        SAFETY["Safety PLC / Safety Relay"]
    end
    subgraph Robot_Layer["Robot Controller Layer"]
        RC["Robot Controller"]
        ROBOT["Robot Arm / End Effector"]
    end

    SCADA <-->|"OPC UA / line status tags"| PLC
    PLC <-->|"I/O handshake or fieldbus"| RC
    PLC --> PERIPH
    SAFETY -->|"safe-state authority"| PLC
    SAFETY -->|"safe-state authority"| RC
    RC --> ROBOT
```

- **SCADA layer**: line-level visibility, production tracking, alarm aggregation, and often recipe/mode selection — generally does not issue real-time motion commands directly to the robot.
- **Cell PLC layer**: typically owns cell-level sequencing and coordination between the robot and peripheral equipment (conveyors, clamps, part sensors), and is commonly the system that decides *when* the robot is permitted to start a cycle.
- **Robot controller layer**: owns motion planning and execution; in most industrial integrations, the robot controller receives permissive/start signals from the PLC and reports status back, rather than the PLC directly commanding individual robot axes.
- **Safety layer**: independently monitors safety-critical conditions (guard doors, light curtains, e-stops) and holds override authority over both PLC and robot controller, consistent with the safety architecture principles covered under Safety PLCs and Safety-Rated Logic.

### Signal Exchange Patterns

#### Discrete I/O Handshaking

The simplest and still widely used integration method is discrete digital I/O exchanged between the PLC and robot controller, using a defined handshake sequence to coordinate cycle start/completion.

```mermaid
flowchart LR
    A["PLC: Part_In_Position = TRUE"] --> B["Robot: Cycle_Start Input Set"]
    B --> C["Robot: Cycle_Busy Output = TRUE"]
    C --> D["Robot executes program"]
    D --> E["Robot: Cycle_Done Output = TRUE, Cycle_Busy = FALSE"]
    E --> F["PLC: acknowledges, resets Cycle_Start"]
    F --> G["Robot: Cycle_Done reset (ready for next handshake)"]
```

- **Key Points**
  - A robust handshake requires the PLC to wait for `Cycle_Busy` to assert before dropping `Cycle_Start`, and requires the robot to hold `Cycle_Done` until the PLC explicitly acknowledges it — an incomplete handshake (e.g., a signal dropped too early) is a common source of intermittent, hard-to-diagnose cell faults.
  - Discrete I/O handshaking is simple, robust, and requires no complex network configuration, but does not scale well for exchanging rich data (e.g., part ID, quality data, recipe parameters), which typically requires many discrete bits or a fieldbus/network-based approach instead.
  - Timeout monitoring on both sides of the handshake (PLC waiting for `Cycle_Busy`/`Cycle_Done`, robot waiting for `Cycle_Start`) is standard defensive practice to detect and fault out of a stalled handshake rather than waiting indefinitely.

#### Fieldbus and Network-Based Integration

For richer data exchange, robot controllers commonly support fieldbus protocols (e.g., PROFINET, EtherNet/IP, EtherCAT) that map robot status/control words and data registers into the PLC's I/O or memory space, alongside or instead of discrete I/O.

- **Key Points**
  - Fieldbus integration allows exchange of structured data (part ID, recipe number, measured values, fault codes) beyond simple discrete handshake bits, using a defined mapping of PLC-side data blocks/registers to robot-side signals.
  - The specific data mapping (which register holds which value) is a configuration decision made per integration project and should be documented as an interface control document (ICD), since undocumented or informally-communicated mappings are a common source of integration defects when equipment is serviced or replaced later.
  - Network-based integration introduces additional considerations — network latency and jitter, addressing/configuration management, and network segmentation for cybersecurity — that discrete I/O handshaking does not have, and which should be evaluated against the cell's timing and security requirements.

#### OPC UA for SCADA-Level Visibility

Where the SCADA layer needs visibility into robot status (cycle counts, current program, fault state, tool wear data) without participating in real-time cell sequencing, OPC UA (covered in depth under communication protocol topics) is commonly used, either connecting directly to a robot controller's OPC UA server (where supported) or via the cell PLC acting as an aggregation/relay point.

```mermaid
flowchart LR
    RC["Robot Controller (OPC UA Server, if supported)"] -->|"status, cycle count, faults"| SCADA["SCADA OPC UA Client"]
    PLC["Cell PLC (OPC UA Server)"] -->|"cell status, peripheral state"| SCADA
```

[Unverified] Native OPC UA server support varies significantly by robot manufacturer and controller generation; where unavailable, robot status is commonly relayed through the cell PLC, which aggregates robot I/O/fieldbus data alongside its own tags and exposes a single OPC UA interface to SCADA — this pattern should be verified against the specific robot platform's documented capabilities.

### Coordinating Control Authority

- **Key Points**
  - A clear, documented division of control authority is essential: which system (PLC or robot controller) is authoritative for cell mode (auto/manual/maintenance), which system sequences the overall cycle, and which system owns final safety-state authority — ambiguity here is a common root cause of commissioning delays and later maintenance confusion.
  - A common, well-established pattern is: **PLC owns cell sequencing and peripheral coordination; robot controller owns motion execution within a commanded cycle; safety system holds override authority over both.** This is a convention rather than a requirement of any single standard, and specific projects may allocate authority differently based on cell complexity and integrator preference.
  - Mode consistency must be maintained across systems — e.g., if the PLC is in "Manual" mode for maintenance, the robot controller's automatic cycle start must be inhibited, typically enforced through a PLC-driven interlock signal into the robot controller's automatic-mode-enable input.

### Data Mapping Considerations

| Data Category | Typical Direction | Example |
| --- | --- | --- |
| Cycle start/permissive | PLC → Robot | Part-in-position, clamp engaged |
| Cycle status | Robot → PLC | Busy, done, fault, program number |
| Part/recipe data | PLC ↔ Robot | Part ID, recipe selection, offsets |
| Safety status | Safety system ↔ Both | E-stop state, guard status |
| Production/quality data | Robot → SCADA (often via PLC) | Cycle time, force/torque data, inspection result |

- **Key Points**
  - Data type and scaling mismatches between PLC and robot controller platforms (e.g., differing integer sizes, floating-point representation, or engineering unit conventions) are a common integration defect and should be explicitly verified during commissioning rather than assumed compatible.
  - Where part-specific offsets or recipe data are passed from PLC to robot, validating data freshness/validity (e.g., a "data valid" handshake bit) before the robot acts on it prevents the robot from executing against stale or partially-written data — an analogous concern to the command staleness handling discussed under wireless communication constraints, though here the risk is typically a timing/write-order race rather than link loss.

### Safety Integration in Robotic Cells

- **Key Points**
  - Robotic cell safety typically combines perimeter safeguarding (light curtains, safety gates, area scanners) with the robot controller's own safety-rated inputs (where the robot controller has a certified safety function, as many modern industrial robot controllers do) and/or an external safety PLC/relay.
  - Collaborative robot (cobot) applications introduce additional considerations — such as power/force limiting per ISO/TS 15066 — that differ from traditional safeguarded-perimeter industrial robot cells; the appropriate safety approach depends on the specific robot classification and application risk assessment. [Inference — applicability of collaborative operation modes depends on a documented risk assessment specific to the application and is not automatically permitted merely because a robot is marketed as "collaborative."]
  - As with general safety PLC integration, the safety function's independent authority over the robot's final safe state (typically via a certified safety input on the robot controller, such as a safety-rated stop category) should not be routed through or dependent on standard (non-safety) PLC logic.

### Example: Simplified Handshake Logic (PLC-Side, Structured Text)

```pascal
// Illustrative cell handshake pattern — signal names and exact
// timing values are project-specific and should be adapted to the
// actual robot controller's documented I/O interface.
VAR
    PartInPosition   : BOOL;
    RobotCycleBusy   : BOOL;
    RobotCycleDone   : BOOL;
    RobotCycleStart  : BOOL;
    HandshakeTimer   : TON;
    HandshakeFault   : BOOL;
END_VAR

IF PartInPosition AND NOT RobotCycleBusy AND NOT HandshakeFault THEN
    RobotCycleStart := TRUE;
END_IF;

IF RobotCycleBusy THEN
    RobotCycleStart := FALSE; // drop start once robot acknowledges busy
END_IF;

HandshakeTimer(IN := RobotCycleStart AND NOT RobotCycleBusy, PT := T#2s);
IF HandshakeTimer.Q THEN
    HandshakeFault := TRUE; // robot did not acknowledge start within timeout
END_IF;

IF RobotCycleDone THEN
    PartInPosition := FALSE; // clear for next part
    // acknowledge to robot per its documented handshake sequence
END_IF;
```

### Commissioning and Testing Integration Points

- **Key Points**
  - Integration testing should explicitly exercise fault and edge-case scenarios (handshake timeout, part-present sensor failure, safety gate opened mid-cycle, network/fieldbus disconnect) rather than only the nominal successful-cycle path, since these edge cases are where cell-level integration defects most commonly surface.
  - Cycle time validation at the integrated cell level — not just the robot program's standalone cycle time — is necessary, since PLC handshake overhead and peripheral equipment timing (conveyor indexing, clamp actuation) directly add to the effective cell cycle time.
  - Documentation of the interface (signal names, data types, timing expectations, and the interface control document) should be maintained and version-controlled alongside the PLC and robot program code, since cell integration defects are frequently traced to undocumented or informally communicated interface assumptions that drift out of sync as either system is updated.

### Related Topics

- PLC Program Architecture and Modularization
- SCADA System Software Design
- Safety PLCs and Safety-Rated Logic
- OPC UA Architecture and Information Modeling
- Collaborative Robot Safety per ISO/TS 15066
- Fieldbus Protocol Selection (PROFINET, EtherNet/IP, EtherCAT)
- Robot Program Structure and Motion Sequencing