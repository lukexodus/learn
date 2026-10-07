## End-Effector and Tooling Safety (ISO/TR 20218)

### Definition and Purpose

ISO/TR 20218 ("Robotics — Safety design for industrial robot systems") is a technical report series providing supplementary guidance specifically addressing the safety design of end-effectors, grippers, and manual load/unload workstations used with industrial robots — application-specific hazard areas that ISO 10218-1/-2 and ISO/TS 15066 identify as within the system integrator's responsibility (per ISO 10218-2) but do not themselves address with detailed design guidance. Where ISO 10218-2 states that the integrator must assess and mitigate end-effector-specific hazards, ISO/TR 20218 supplies the practical design principles, hazard checklists, and risk-reduction approaches for actually doing so, focused specifically on the tooling attached to the robot's wrist flange and the human-facing workstations where manual part loading/unloading occurs alongside robot operation.

Being a Technical Report (TR) rather than a full International Standard (IS), ISO/TR 20218 provides informative guidance and good-practice recommendations rather than normative, certifiable requirements — its role in a V&V program is to inform the design and risk assessment inputs that subsequently feed HIL fault injection, RIL validation, and the application-specific risk assessment mandated by ISO 10218-2, rather than to itself serve as a compliance target in the way a full standard would.

### Position in the Standards Hierarchy

$$\text{ISO 12100 (general)} \rightarrow \text{ISO 10218-1/-2 (industrial robot + integration)} \rightarrow \text{ISO/TR 20218 (end-effector \& load/unload station guidance)}$$

ISO/TR 20218 is best understood as a practical elaboration of a specific portion of ISO 10218-2's integration scope — the end-effector and workstation design elements that ISO 10218-2 requires the integrator to address but does not itself provide detailed engineering guidance for, in the same way ISO/TS 15066 elaborates ISO 10218's collaborative operation methods with quantitative detail.

### Scope: End-Effector Design Guidance

```mermaid
flowchart TD
    EE["End-Effector Hazard Categories (svg_diagram)"] --> MECH["Mechanical Hazards<br/>(pinch points, sharp edges,<br/>unintended release of workpiece)"]
    EE --> PNEU["Pneumatic/Hydraulic Hazards<br/>(unexpected actuation,<br/>pressure loss consequences)"]
    EE --> ELEC["Electrical Hazards<br/>(tool-mounted sensors,<br/>welding/process equipment)"]
    EE --> PROC["Process-Specific Hazards<br/>(welding arc/fumes, cutting,<br/>adhesive/chemical dispensing)"]
```

#### Gripper and Fixture Design Considerations

- **Unintended workpiece release:** A gripper losing grip on a held workpiece — due to power loss, pneumatic pressure loss, or control fault — is a hazard category ISO/TR 20218 addresses specifically, recommending design measures such as mechanically self-locking grippers that retain grip on power/pressure loss (analogous in principle to the fail-safe design preference seen in ISO 13482's physical assistant robot guidance) rather than grippers that default to open/release under fault conditions when retention is the safer failure mode.
- **Pinch point minimization:** Gripper jaw and fixture geometry should minimize accessible pinch points, particularly at locations reachable by an operator during load/unload or maintenance tasks.
- **Sharp edges and projections:** Tooling geometry should avoid sharp edges or protruding features that could cause laceration or puncture injury during intended proximity, particularly relevant where the end-effector is used in collaborative (PFL/SSM) applications where human proximity or contact is anticipated by design.
- **Payload and inertia considerations:** End-effector mass and the mass of the held workpiece directly affect the robot's overall stopping distance and, for collaborative applications, the transient/quasi-static contact force calculations required under ISO/TS 15066 — meaning end-effector design decisions have direct, quantifiable downstream implications for PFL/SSM verification rather than being an independent design concern.

#### Process-Specific Tooling Hazards

Tooling that performs an active process (welding, cutting, dispensing, spraying) introduces hazards beyond the mechanical gripper case:

- **Welding tools:** Arc flash, radiation exposure, fume/particulate generation, and thermal hazards from the weld tip and surrounding heated material.
- **Cutting/machining tools:** Rotating or reciprocating cutting elements presenting entanglement, laceration, and ejected-material hazards.
- **Dispensing/spraying tools:** Chemical exposure, pressurized fluid injection injury risk, and material buildup/blockage hazards.

Each process-specific tooling hazard typically requires reference to hazard-specific guidance beyond ISO/TR 20218 itself (e.g., welding-specific safety standards), with ISO/TR 20218 primarily addressing how such process hazards interact with the robot's motion and the overall integrated cell risk assessment.

### Scope: Manual Load/Unload Station Design Guidance

A significant portion of ISO/TR 20218 addresses the specific and common industrial scenario in which a human operator manually loads or unloads workpieces at a station adjacent to or within reach of an operating robot — a configuration that is neither fully collaborative (per ISO/TS 15066's PFL/SSM methods) nor fully perimeter-safeguarded in the traditional sense, since brief, repeated human access to a specific zone is an inherent part of the intended workflow.

```mermaid
flowchart LR
    subgraph STATION["Manual Load/Unload Station (svg_diagram)"]
        ACCESS["Operator Access Point"]
        INTERLOCK["Interlocked Access Control<br/>(gate, light curtain, safety mat)"]
        FIXTURE["Workpiece Fixture / Indexing"]
    end
    subgraph ROBOT["Robot Cell (svg_diagram)"]
        ARM["Robot Arm"]
        ZONE["Robot Working Zone"]
    end
    ACCESS --> INTERLOCK
    INTERLOCK -->|"access granted:<br/>robot excluded from zone"| ZONE
    INTERLOCK -->|"access denied:<br/>robot may operate"| ARM
    FIXTURE <--> ACCESS
    FIXTURE <--> ARM
```

#### Key Design Patterns for Load/Unload Stations

- **Access-controlled exclusion:** The most common pattern excludes the robot from the specific sub-zone where the operator is loading/unloading (via a safety-rated interlock, light curtain, or safety mat) while permitting the robot to continue operating in the remainder of its workspace, maximizing productivity while maintaining separation from the operator during their access period.
- **Indexing/rotary fixture designs:** Using a rotating or shuttling fixture, the load/unload position is physically separated from the robot's active working zone at all times, eliminating rather than merely controlling the potential for spatial overlap — an inherently safer design consistent with the ISO 12100 preference for inherent design measures over active safeguarding.
- **Two-hand control or presence-sensing at the access point:** Requiring deliberate, sustained operator action (analogous in principle to the enabling device concept from ISO 10218-1) to confirm the operator's hands are clear before permitting the robot to resume operation in the shared zone.
- **Sequencing and interlock verification:** The control logic governing the interlock-to-robot-motion sequence (confirming the access point is clear and secured before permitting robot motion into that zone) is itself a safety-related control function requiring verification to an appropriate performance level per ISO 13849, and is a natural candidate for HIL fault injection (e.g., simulating an interlock signal fault to confirm the robot does not proceed into the zone under a failed or ambiguous "clear" signal).

### Risk Assessment Integration

ISO/TR 20218's guidance is applied within the broader ISO 10218-2 application-specific risk assessment process rather than as a standalone assessment: end-effector and load/unload station hazards identified using ISO/TR 20218's checklists and design principles become specific entries within the integrator's overall risk assessment, subject to the same ISO 12100 three-step risk reduction hierarchy, and ultimately traced forward into specific verification requirements.

| ISO/TR 20218 Hazard Area | Example Risk Reduction Measure | Verification Method |
| --- | --- | --- |
| Unintended workpiece release | Mechanically self-locking gripper (fail-safe on power loss) | Physical test: simulate power/pressure loss, confirm retained grip |
| Pinch point at gripper jaws | Redesigned jaw geometry with rounded, non-pinching profile | Design review; physical inspection against geometry criteria |
| Load/unload zone access | Interlocked light curtain excluding robot from access zone | HIL fault injection: light curtain signal fault; functional interlock test |
| Welding tool arc exposure | Physical shielding, exclusion zone during active welding | Functional test of shielding interlock; process-specific hazard review |

### Example: End-Effector Risk Assessment Entry (Conceptual)

| Field | Example Content |
| --- | --- |
| Component | Pneumatic parallel gripper, workpiece: 2 kg metal bracket |
| Hazard | Loss of pneumatic supply pressure during transfer over operator access zone |
| Guidance reference | ISO/TR 20218 gripper design recommendations |
| Risk reduction | Mechanically self-locking jaw design retaining grip on pressure loss; additionally, robot path avoids transit directly over access zone where feasible |
| Verification | Bench test: simulate pressure loss at various grip positions, confirm workpiece retention |

### Advantages

- Provides practical, application-focused design guidance for a specific hazard area (end-effectors, load/unload stations) that the broader ISO 10218-2 integration requirement identifies but does not itself detail, filling a genuine gap between general integration obligation and actionable design practice.
- The fail-safe gripper design principle (retain grip on power/pressure loss) directly parallels and reinforces the inherently-safe-design preference established in ISO 12100 and echoed in ISO 13482's physical assistant robot guidance, providing methodological consistency across the standards family.
- Load/unload station design patterns (access-controlled exclusion, indexing fixtures) offer proven, well-established architectural approaches rather than requiring each integrator to independently reinvent a safe workflow design.
- Directly informs the specific fault scenarios (interlock failure, gripper failure) most valuable for HIL fault injection campaigns targeting end-effector and access-control safety functions.

### Limitations

- As a Technical Report rather than a full International Standard, ISO/TR 20218 provides informative guidance rather than normative, certifiable requirements; compliance with ISO 10218-2's mandatory integration requirements cannot be claimed solely on the basis of following ISO/TR 20218's recommendations without an independent, adequate application-specific risk assessment.
- Process-specific tooling hazards (welding, cutting, chemical dispensing) generally require reference to additional, hazard-specific standards beyond what ISO/TR 20218 itself provides in detail, since its primary focus is the robot-tooling interaction rather than exhaustive coverage of every possible process hazard.
- End-effector payload and geometry decisions have downstream implications for collaborative operation force/pressure calculations under ISO/TS 15066; a design guidance document focused on the end-effector alone does not substitute for the integrated system-level verification those calculations require.
- [Unverified] The specific edition, structure (part numbering), and current status of ISO/TR 20218 should be confirmed directly, as technical reports of this kind may be revised, reorganized, or superseded over time.

### Related Standards and Practices

- **ISO 10218-1 / ISO 10218-2:** Establish the mandatory integration requirements, including the integrator's obligation to assess end-effector-specific hazards, which ISO/TR 20218 elaborates with practical design guidance.
- **ISO/TS 15066:** Provides the quantitative force/pressure limits directly affected by end-effector mass, geometry, and contact-surface design choices addressed in ISO/TR 20218.
- **ISO 12100:** Provides the underlying risk assessment and three-step risk reduction methodology within which ISO/TR 20218's specific hazard guidance is applied.
- **ISO 13849:** Provides the performance level methodology for verifying the safety-related control functions (interlocks, presence-sensing) recommended for load/unload station access control.
- **Fault Injection in HIL Environments:** Provides the practical verification method for confirming interlock and fail-safe gripper design behavior under simulated fault conditions.

**Next Steps**

- ISO 10218-1 and ISO 10218-2 Industrial Robot Safety
- ISO/TS 15066 Collaborative Robot Requirements
- ISO 12100 Risk Assessment for Machinery
- ISO 13849 Safety-Related Parts of Control Systems (Performance Level)
- Fault Injection in HIL Environments
- Power and Force Limiting and Speed and Separation Monitoring
- Risk Assessment and Reduction Methodology