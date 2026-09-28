## Commissioning procedures


### Overview

Commissioning is the structured process of installing, configuring, testing, and formally handing over an automation or robotic system for operational use, bridging the gap between a system that has been designed and built (and possibly factory-tested) and one that is verified to reliably perform its intended function in its actual production environment. Commissioning encompasses mechanical installation, electrical connection, software configuration, functional verification, and operator handover.

### Commissioning Phases

| Phase | Description |
| --- | --- |
| Pre-commissioning | Mechanical/electrical installation checks before any power or signal is applied |
| Cold commissioning | Initial power-up and low-level functional checks without full process operation |
| Hot commissioning | System operated with actual process conditions (materials, full speed) to verify production-ready performance |
| Ramp-up | Gradual increase to full production rate, monitoring for issues that only appear under sustained operation |
| Handover | Formal transfer of system responsibility to operations, including documentation and training completion |

#### Commissioning Phase Sequence

```mermaid
flowchart TD
    A[Pre-Commissioning<br/>installation verification] --> B[Cold Commissioning<br/>power-up, no material/product]
    B --> C[Hot Commissioning<br/>actual process conditions]
    C --> D[Performance/Acceptance Testing<br/>verify against specification]
    D --> E[Ramp-Up<br/>gradual production rate increase]
    E --> F[Handover to Operations]
```

### Pre-Commissioning Checks

**Key Points**

- [Confirmed] Pre-commissioning verification is conducted before any electrical power is applied to the system, focused on confirming the installation matches design documentation and that no installation defects exist that could cause damage or hazard once power is applied.
- Common pre-commissioning checks include mechanical alignment verification, torque-checking critical fasteners, continuity/insulation resistance testing of electrical wiring, and confirming correct wiring against electrical schematics before energizing.

#### Pre-Commissioning Checklist Categories

| Category | Example Checks |
| --- | --- |
| Mechanical | Alignment, level, anchor bolt torque, guarding installed correctly, lubrication points serviced |
| Electrical | Wiring continuity, insulation resistance (megger testing), correct phase rotation, grounding/bonding verification |
| Pneumatic/Hydraulic | Line pressure testing, leak checks, correct routing per P&ID |
| Safety systems | E-stop wiring verified (but not yet functionally tested with power), safety device physical installation and mounting verified |
| Documentation | As-built drawings match installed configuration, all required permits/inspections completed |

[Confirmed] Insulation resistance testing (commonly called megger testing) applies a high DC voltage between conductors and ground to verify wiring insulation integrity before energizing, since a wiring insulation defect that goes undetected until the system is powered could result in equipment damage, electrical fault, or safety hazard that pre-commissioning testing is specifically intended to catch beforehand.

### Cold Commissioning

**Key Points**

- Cold commissioning applies electrical power to the system for the first time and verifies basic functional operation without introducing actual process material, product, or full-speed operation, allowing initial functional verification with reduced risk of damage or safety incident if a fault exists.
- [Confirmed] Common cold commissioning activities include verifying correct motor rotation direction, confirming sensor signals report expected states (e.g., a part-presence sensor correctly reads "clear" when no part is present), verifying communication links between control system components, and functionally testing safety systems (E-stops, light curtains, interlocks) at low or no load before proceeding further.

#### Cold Commissioning Sequence

```mermaid
flowchart TD
    A[Apply electrical power] --> B[Verify no unexpected<br/>alarms/faults on power-up]
    B --> C[Verify motor rotation directions]
    C --> D[Verify sensor states<br/>match physical reality]
    D --> E[Verify communication links<br/>PLC-robot-HMI-MES]
    E --> F[Functionally test safety systems<br/>E-stop, light curtains, interlocks]
    F --> G[Verify basic motion/sequencing<br/>without process material]
    G --> H{All cold checks pass?}
    H -->|No| I[Troubleshoot and correct]
    H -->|Yes| J[Proceed to hot commissioning]
```

[Confirmed] Safety system functional testing is generally performed during cold commissioning before any material or product is introduced and before full-speed operation begins, since verifying that an E-stop or safety interlock actually halts equipment as designed is a prerequisite for safely proceeding to subsequent commissioning phases involving actual process operation.

### Hot Commissioning

**Key Points**

- Hot commissioning introduces actual process conditions—real material, actual product, and progressively increasing operating speed—to verify the system performs its intended production function, not just its basic mechanical/electrical functionality confirmed during cold commissioning.
- [Inference] Hot commissioning is generally conducted incrementally (e.g., single-cycle operation, then low-speed continuous operation, then full-speed operation) rather than immediately running the system at full production rate, since introducing complexity incrementally makes it easier to identify the specific condition or speed threshold at which any issue first appears, compared to attempting full-rate operation immediately, though the specific incremental steps used vary by system complexity and the commissioning team's risk assessment.

#### Hot Commissioning Incremental Approach



```
Single-cycle manual operation
    ↓
Low-speed continuous operation (e.g., 25% rate)
    ↓
Moderate-speed operation (e.g., 50-75% rate)
    ↓
Full production rate operation
    ↓
Sustained full-rate operation (duration test)
```

### Commissioning of Industrial Network and Control Interfaces

**Key Points**

- [Confirmed] Commissioning of industrial network-connected equipment (PLCs, robots, vision systems, drives) includes verifying correct network addressing, confirming data exchange matches the interface specification, and testing communication behavior under fault conditions (e.g., a network cable disconnection) to confirm the system fails safely rather than behaving unpredictably.
- Parameter/recipe loading verification confirms that process parameters (weld schedules, PID tuning values, motion profiles) are correctly loaded and match the intended production configuration, rather than retaining default or test values from earlier commissioning stages.

#### Network Commissioning Verification Checklist

| Check | Purpose |
| --- | --- |
| Device addressing/network configuration | Confirms no address conflicts, correct subnet/VLAN configuration |
| Cyclic data exchange verification | Confirms actual data values match expected interface specification (e.g., correct byte order, scaling) |
| Communication fault behavior | Confirms system response to network interruption is safe (e.g., outputs go to a defined safe state) |
| Latency/cycle time verification | Confirms actual network performance meets the application's timing requirements |

### Commissioning Documentation

| Document | Purpose |
| --- | --- |
| Commissioning plan | Defines scope, sequence, responsibilities, and schedule for commissioning activities |
| Pre-commissioning checklist (completed) | Documents verification of installation before power-up |
| Cold/hot commissioning test records | Documents specific test results at each commissioning stage |
| Punch list | Tracks outstanding issues identified during commissioning requiring resolution before handover |
| As-built documentation | Final documentation reflecting the actual installed and commissioned configuration, which may differ from original design documents |
| Training records | Documents operator/maintenance personnel training completion |

[Confirmed] A punch list is commonly used throughout commissioning to formally track identified issues (ranging from minor cosmetic items to functional defects) along with their assigned responsibility and resolution status, providing a structured mechanism for ensuring all identified issues are addressed before final system handover rather than being informally noted and potentially forgotten.

### Handover to Operations

**Key Points**

- [Confirmed] Formal handover typically requires completion of specified acceptance criteria (often tied to the performance/acceptance testing conducted at the end of hot commissioning), completion of operator and maintenance training, and delivery of final documentation packages, marking the formal transfer of operational responsibility from the commissioning/project team to the ongoing operations and maintenance organization.
- **Warranty period considerations**: Many commissioning contracts define a warranty or defect liability period following handover, during which the equipment supplier remains responsible for correcting certain categories of defects, distinct from the ongoing preventive/corrective maintenance responsibility that transfers to the operations organization.

#### Handover Criteria Checklist (Example)

| Criterion | Status |
| --- | --- |
| All punch list items closed or formally deferred with agreement | Required |
| Performance/acceptance test results meet specification | Required |
| As-built documentation delivered | Required |
| Operator training completed and documented | Required |
| Maintenance training completed and documented | Required |
| Spare parts list and initial spares delivered | Required |

### Common Commissioning Challenges

| Challenge | Description | Mitigation |
| --- | --- | --- |
| Site conditions differing from design assumptions | Actual site power quality, network infrastructure, or physical space may differ from what was assumed during design | Site survey conducted well before commissioning begins, with design updated to reflect actual conditions |
| Incomplete or inaccurate as-designed documentation | Design documents may not reflect last-minute engineering changes made during fabrication | Rigorous change management and documentation update discipline throughout the project, not only at commissioning |
| Multi-vendor coordination | Different equipment suppliers' commissioning schedules and personnel availability must be coordinated | Detailed commissioning schedule with clear interface responsibilities defined in advance |
| Production schedule pressure | [Inference] Commissioning activities are sometimes compressed or rushed due to production start-date pressure, which can result in inadequate testing at each phase before proceeding to the next—this is a commonly cited practical risk in commissioning practice, since skipping or abbreviating verification steps to meet schedule can allow issues to surface later during actual production rather than being caught during commissioning when resolution is generally less disruptive, though the specific trade-off between schedule pressure and thoroughness is a project management decision made case by case |  |

**Related Topics**

- Integration test planning (commissioning builds upon and extends earlier integration test activities)
- Verification and validation methods (Factory Acceptance Testing and Site Acceptance Testing as commissioning milestones)
- Environmental and stress testing (environmental factors verified during site-specific commissioning)
- Reliability engineering and FMEA (informing which commissioning checks address previously identified failure modes)
- Manufacturing Execution Systems (MES) integration (commissioning of MES connectivity as part of overall system handover)