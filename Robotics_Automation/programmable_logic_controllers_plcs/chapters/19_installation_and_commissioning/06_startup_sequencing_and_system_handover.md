## Startup Sequencing and System Handover

### Overview

Startup sequencing is the controlled, staged process of bringing a fully commissioned control system and its associated process equipment into live operation for the first time, following successful pre-commissioning checks, I/O verification, and loop checking. System handover is the formal transfer of the completed, operating system from the installation/commissioning team to the end customer's operations and maintenance organization, accompanied by documentation, training, and warranty terms. Together they represent the final phase of a PLC project before it transitions into normal operational service.

### Startup Sequencing

#### Purpose of Staged Startup

Rather than energizing an entire process simultaneously, startup proceeds in discrete stages, each validated before proceeding to the next. This approach limits the scope of any single failure, allows issues to be diagnosed against a known-good baseline, and reduces risk to personnel and equipment during first-time operation of the full integrated system.

```mermaid
flowchart TD
    A[Utilities Startup<br/>power, air, water, cooling] --> B[Control System<br/>Startup - PLC, HMI, Network]
    B --> C[Safety Systems<br/>Verification - E-Stops, Interlocks]
    C --> D[Individual Equipment<br/>Startup - No Load]
    D --> E[Subsystem Integration<br/>Testing]
    E --> F[Process Startup<br/>Reduced Rate / Batch]
    F --> G[Ramp to<br/>Full Production Rate]
    G --> H[Performance<br/>Verification / PQ]
    H --> I[System<br/>Handover]
```

#### Utilities and Infrastructure Startup

- Confirm all supporting utilities (electrical power, compressed air, process water, cooling water, steam) are available and stable before energizing control equipment
- Verify utility parameters (voltage, pressure, flow) are within the ranges specified for correct control system and instrument operation
- Confirm network infrastructure (managed switches, fiber links, wireless access points) is operational and passing traffic correctly before relying on it for control communication

#### Control System Startup

- Power up PLC processors, I/O racks, and HMI/SCADA servers in the sequence specified by the system architecture (often controllers before HMI/SCADA clients, to ensure data is available when the interface connects)
- Confirm all networked devices establish communication (drives, remote I/O, safety controllers) and that no unexpected communication faults are present
- Verify the correct program/firmware revision is loaded, matching the version validated during Factory Acceptance Testing — a mismatch between the FAT-tested version and the version actually loaded at startup is a documented root cause of startup incidents in the industry, since undocumented last-minute changes bypass the testing that validated the FAT version

#### Safety System Verification (Pre-Process-Startup)

Before introducing process material, energy, or motion, safety systems require final confirmation in the as-installed, as-configured state:

- Emergency stop function verified at every station
- Safety interlocks (guards, light curtains, gate switches) verified to correctly prevent hazardous motion when open/tripped
- Safety-rated logic (safety PLC or safety relays) confirmed to be in its intended operational state, not still in a commissioning/bypass configuration

#### Equipment Startup — No Load

- Individual pieces of rotating or moving equipment (motors, pumps, conveyors) are typically run uncoupled or unloaded first, confirming correct rotation direction, absence of unusual vibration or noise, and correct speed response before connecting to the driven load
- VFD parameter configuration (acceleration/deceleration ramps, current limits, motor nameplate data) is verified during this stage against the equipment manufacturer's specification

#### Subsystem Integration Testing

- With individual equipment confirmed functional, subsystems are tested together to verify interlocking and sequencing logic behaves correctly across equipment boundaries (e.g., confirming a downstream conveyor correctly starts only after an upstream feeder reaches running speed, per the control narrative)
- This stage often reveals integration issues not visible when testing equipment in isolation, such as timing conflicts or incorrect permissive logic between subsystems

#### Process Startup

- Initial process startup is frequently conducted at reduced rate, reduced batch size, or with substitute/inert material rather than at full production conditions, to limit consequences if an unexpected issue emerges
- Process parameters are monitored closely against expected values, with operators and commissioning engineers present to intervene manually if automatic control does not behave as expected
- Ramp to full production rate proceeds incrementally, with process stability and product quality confirmed at each increment before proceeding further [Inference: the specific ramp schedule and hold points are process-specific and are typically defined by process engineering rather than a universal automation standard]

### Handover Prerequisites

Before formal handover, several conditions are typically expected to be satisfied, though the exact acceptance criteria are governed by the specific contract between the automation provider and the customer:

- **Key Points**
  - Successful completion of Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT), with all punch list items closed or formally deferred with customer agreement
  - Performance Qualification (PQ) or equivalent production-rate demonstration completed, where contractually required
  - All as-built documentation finalized and delivered, reflecting the system exactly as installed and commissioned
  - Training completed for operations and maintenance personnel
  - Spare parts list and recommended spares delivered per contract terms
  - Warranty terms and support contact information formally documented and communicated

### System Handover Documentation Package

| Document | Purpose |
| --- | --- |
| As-built electrical drawings | Final wiring exactly as installed, including field change orders |
| As-built PLC program (final revision) | Exact program version running in production, matching what was tested |
| I/O list (final) | Master signal reference matching installed configuration |
| Operator manual | Day-to-day operation, alarm response, startup/shutdown procedures |
| Maintenance manual | Troubleshooting guides, preventive maintenance schedule, spare parts |
| FAT/SAT test records | Evidence of validated functionality, referenced for warranty disputes |
| Network architecture diagram | Final IP addressing, topology, and device inventory |
| Warranty documentation | Coverage terms, duration, and support escalation contacts |

This documentation set overlaps substantially with the deliverables established under general project documentation standards, but the handover package specifically represents the final, as-commissioned revision of each document rather than the design-phase version.

### Training

- **Operator training**: Covers HMI navigation, normal startup/shutdown sequences, alarm response procedures, and basic troubleshooting steps operators are authorized to perform
- **Maintenance training**: Covers PLC program structure at a level sufficient for troubleshooting, I/O replacement procedures, and how to use diagnostic tools (programming software, network diagnostic utilities)
- Training is often delivered in stages: classroom/conceptual training before startup, followed by hands-on training during actual startup and initial production, reinforcing concepts with the real, operating system

### Handover Sign-Off and Acceptance

```mermaid
flowchart LR
    A[Punch List<br/>Items Closed] --> B[Performance Criteria<br/>Demonstrated]
    B --> C[Documentation Package<br/>Delivered]
    C --> D[Training<br/>Completed]
    D --> E[Customer Formal<br/>Acceptance Signature]
    E --> F[Warranty Period<br/>Begins]
```

- Formal handover is typically marked by a signed acceptance document, referencing the specific acceptance criteria defined in the project contract or Site Acceptance Test protocol
- The warranty period commonly begins at the date of formal acceptance rather than the date of physical installation, though this varies by contract terms
- A defined support transition period (sometimes called a "hypercare" period) may be included, during which the integrator provides elevated support responsiveness while operations staff gain confidence with the new system [Inference] the specific duration and terms of any hypercare or elevated-support period are contract-specific and not a standardized industry term with a fixed definition.

### Common Pitfalls

- **Skipping no-load equipment testing** and discovering rotation or vibration issues only after coupling to the driven load
- **Handing over an as-built package that doesn't match the actual final PLC program revision**, due to last-minute changes made during startup that were never re-documented
- **Inadequate training time allocated** before the support team's on-site presence ends, leaving operations staff underprepared for troubleshooting
- **Ambiguous punch list closure criteria**, leading to disputes about whether outstanding items block formal acceptance
- **Ramping to full production rate too quickly**, masking control loop tuning or interlock timing issues that only appear under sustained full-load conditions

### Next Steps

- Loop Checking and Point-to-Point Testing
- Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT) Procedures
- Documentation Standards and Deliverables
- Operator and Maintenance Training Program Development
- Warranty and Post-Commissioning Support Structures
- Performance Qualification (PQ) and Production Rate Validation