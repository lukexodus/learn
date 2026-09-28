## Risk Assessment Methodology for Collaborative Tooling


### Overview

Risk assessment is the structured process by which an end-effector, integrated into its specific robot cell and task, is evaluated for hazards and validated as acceptably safe for its intended collaborative use. Unlike the biomechanical limit validation covered under pain-threshold data and quasi-static versus transient contact limits, which addresses a specific quantitative question (does this contact scenario fall within permissible force/pressure), risk assessment is the broader, process-level methodology that identifies which contact scenarios matter in the first place, evaluates the full range of hazards beyond contact force alone, and determines what combination of mitigations — geometric, material, and control-based — is required before a collaborative application can be considered validated.

### The Application, Not the Component, Is the Unit of Assessment

A collaborative cell must be risk-assessed as one machine, covering the robot, end-effector, workpiece, speed, and layout together — a principle that runs through the entire methodology and distinguishes collaborative risk assessment from simpler component-level safety evaluation. This reflects the standards' core conceptual position, discussed under ISO 10218 and ISO/TS 15066 requirements for tooling, that collaboration is a property of the validated application rather than an inherent feature of any individual robot or tool. Consequently, the risk assessment methodology described here cannot be performed once for an end-effector in isolation and then assumed valid across every deployment — a gripper's risk assessment is specific to the robot it's mounted on, the part it handles, the speed it operates at, and the layout it operates within.

This has a direct practical consequence: the assessment must be repeated whenever the tooling, part, or layout changes, because those changes can alter the contact risk even when the robot itself is unchanged. A facility that swaps end-effectors, changes the handled product, or reconfigures the cell layout without repeating the risk assessment is operating outside the validated basis for its collaborative status, regardless of how well the original assessment was performed.

### General Risk Assessment Process Flow

```mermaid
flowchart TD
    A[Define application: robot + end-effector + workpiece + task + layout] --> B[Identify hazards across full task cycle]
    B --> C[Determine foreseeable contact scenarios]
    C --> D[Classify each scenario: quasi-static or transient]
    D --> E[Select applicable collaborative method: PFL, SSM, hand guiding, safety-rated stop]
    E --> F[Estimate risk: severity x probability x exposure]
    F --> G{Risk acceptable?}
    G -- No --> H[Apply mitigation: geometric, material, or control-based]
    H --> I[Re-estimate risk with mitigation applied]
    I --> G
    G -- Yes --> J[Document assessment and validation basis]
    J --> K[Deploy application]
    K --> L{Tooling, part, or layout changed?}
    L -- Yes --> A
    L -- No --> K
```

### Hazard Identification Scope

A thorough hazard identification for collaborative tooling extends well beyond the contact-force question addressed by biomechanical limit validation alone:

**Mechanical Hazards**

- Pinch points and trap geometry (addressed via the elimination and mitigation strategies covered under pinch-point elimination, rounded geometry, and energy-absorbing materials).
- Sharp edges, points, or protrusions, whether on functional tooling surfaces or incidental hardware.
- Crushing hazards from the end-effector's own closing mechanism, independent of whether the closure is against a person directly or traps a person against a fixed structure.

**Dropped Load and Payload Hazards**

- Design for payload retention — fail-safe gripping and tool-loss detection — is explicitly called out as a required assessment element, since a dropped part represents a distinct hazard pathway from direct tool-to-person contact and requires its own mitigation (redundant gripping mechanisms, grip-loss sensing, fail-safe pneumatic/electrical design that retains grip on power loss).
- The distinction between emergency-stop and normal-stop behavior matters here: normal stop should be carried out safely, e.g., without unintentionally releasing the load, meaning payload retention must be assessed across both stop types, not only fault conditions.

**Contact Force and Pressure Hazards**

- The quasi-static/transient contact classification and biomechanical limit validation process, feeding directly from the methodology covered in pain-threshold data and quasi-static versus transient contact limits.

**Energized and Process-Specific Hazards**

- Tools with inherent process hazards beyond mechanical contact — welding, cutting, dispensing hazardous materials — require shielding or guarding of sharp/energized tools during teach/setup and fault conditions specifically, since these operational phases (manual programming, recovery from a fault) often bring a person into closer proximity to an active hazard than normal automatic cycling does.

**Cybersecurity-Adjacent Hazards**

- Where end-effector control shares a safety-relevant communication path with the robot controller (smart or networked tooling), cybersecurity requirements pertaining to industrial robot safety extend the hazard identification scope to include unauthorized or corrupted control inputs that could defeat a safety function — a hazard category not traditionally part of mechanical risk assessment but now explicitly in scope.

### Risk Estimation

Once hazards and foreseeable contact scenarios are identified, risk estimation typically follows the standard severity-probability-exposure framework common to machinery safety risk assessment generally (as formalized in ISO 12100 and referenced by the ISO 10218 series):

- **Severity** — how serious would the harm be if the hazardous event occurred, informed directly by which biomechanical limit category and body region applies to the specific contact scenario.
- **Probability of occurrence** — how likely is the hazardous event given the task, layout, and any existing mitigations, including consideration of both normal operation and foreseeable misuse or fault conditions.
- **Exposure/frequency** — how often and for how long is a person present in a position where the hazard could occur, which varies significantly between, for example, an operator briefly reaching into a cell for a load/unload task versus continuous close-proximity collaborative work.

The estimated risk level determines whether further mitigation is required before the application can be considered validated, and which collaborative method (or combination of methods) is appropriate for the task.

### Selecting the Appropriate Collaborative Method Through Assessment

The risk assessment process is also where the choice among the four collaborative methods — safety-rated monitored stop, hand guiding, speed and separation monitoring, and power and force limiting — is made, and most collaborative workcells combine modes based on the assessment's findings for different phases or zones of the task. A typical assessment-driven pattern uses Speed and Separation Monitoring as the primary safeguard when the operator is in the general zone, then transitions to Power and Force Limiting when the operator's hands are within reach of the robot's tool — this layered selection is a direct output of the risk assessment identifying that different zones and phases of the task carry different hazard profiles, not an arbitrary design preference.

### Documentation Burden

During risk assessment, the PFL mode carries the highest documentation burden: biomechanical contact force measurements (or validated simulation data) must demonstrate that all foreseeable contact scenarios fall within the applicable limits. This reflects a broader pattern: the more a collaborative method relies on inherent physical safety margins (PFL) rather than maintaining separation or full stops (SSM, safety-rated stop), the more rigorous the supporting documentation and measurement evidence must be, since PFL is the method most directly betting on the correctness of the contact-force analysis itself.

Required documentation for collaborative tooling risk assessment typically includes:

- The defined scope of the application (specific robot, end-effector, workpiece, task, and layout combination assessed).
- Identified hazards and foreseeable contact scenarios, including their quasi-static/transient classification.
- Applicable biomechanical limits per body region and contact type, and the measured or simulated contact values validated against them.
- The selected collaborative method(s) per task phase/zone and the rationale for that selection.
- Applied mitigations (geometric, material, control-based) and their effect on the risk estimate.
- Instruction handbook content, since the standard's information-for-use requirements explicitly include a dedicated end-effector section covering integration-of-machinery safety considerations for combining robots with tools in the assessed cell.

```plaintext
FUNCTION document_risk_assessment(application_scope):
    record_application_definition(application_scope.robot, application_scope.end_effector,
                                    application_scope.workpiece, application_scope.task,
                                    application_scope.layout)
    hazards = identify_hazards(application_scope)
    FOR each hazard IN hazards:
        contact_scenarios = derive_contact_scenarios(hazard, application_scope)
        FOR each scenario IN contact_scenarios:
            classification = classify_quasi_static_or_transient(scenario)
            applicable_limit = lookup_limit(classification, scenario.body_region)
            validated_value = measure_or_simulate(scenario)
            record_validation(scenario, classification, applicable_limit, validated_value)

    selected_methods = select_collaborative_methods_by_zone(application_scope)
    record_method_selection(selected_methods, rationale)
    record_applied_mitigations(application_scope)
    RETURN complete_documentation_package
```

### Reassessment Triggers

A defining feature of collaborative tooling risk assessment methodology, distinct from a one-time component certification, is its explicitly recurring nature. The assessment must be repeated whenever the tooling, part, or layout changes. Practical triggers that should prompt reassessment include:

- End-effector replacement or modification (including seemingly minor changes such as adding a sensor bracket or changing a cup/finger material).
- A change in the handled part or product (different mass, different geometry, different fragility affecting force settings).
- Cell layout changes (repositioning fixtures, changing operator access points, adding or removing guarding).
- Speed or cycle-time changes made for throughput reasons, since these directly affect the reflected mass/velocity inputs to both quasi-static and transient contact predictions.
- Any incident or near-miss that suggests the original hazard identification was incomplete.

### Common Methodological Failure Modes

- **Assessing the robot alone rather than the application** — the single most frequently cited failure pattern: relying on the cobot's built-in force limiting while ignoring a sharp or heavy end-effector that changes the contact risk, treating the robot's inherent collaborative rating as if it automatically extends to whatever tool is attached.
- **One-time assessment without reassessment triggers built into change management** — performing a thorough initial assessment but lacking a process to catch subsequent tooling, part, or layout changes, so the documented validation silently becomes stale as the cell evolves.
- **Incomplete hazard scope** — focusing risk assessment narrowly on contact force/pressure (the PFL-specific biomechanical question) while under-addressing dropped-load, energized-tool, or cybersecurity hazard categories that are equally within the current standard's scope.
- **Treating documentation as a formality rather than a working validation record** — producing paperwork that doesn't actually reflect the measured or simulated basis for the safety claim, which fails both the standard's intent and provides no real basis for confidence when the application is later modified and reassessed.

### Selection Criteria for Assessment Depth

- **Simple, low-speed, low-mass collaborative tasks** → risk assessment can often converge quickly on SSM or safety-rated monitored stop with comparatively lighter documentation burden.
- **True simultaneous human-robot motion with contact permitted (PFL)** → requires the fullest documentation burden: quantitative biomechanical validation per foreseeable contact scenario, with measurement evidence, not simulation alone, for the highest-risk scenarios.
- **Tooling with process hazards beyond mechanical contact** (welding, cutting, dispensing) → hazard identification must explicitly extend beyond contact-force analysis to cover the process-specific hazard and its guarding requirements during all task phases, especially teach/setup and fault recovery.
- **Networked or sensor-integrated smart tooling** → hazard identification scope must include cybersecurity considerations for any safety-relevant communication path, not just mechanical and contact-force hazards.

**Related Topics**

- ISO 10218 and ISO/TS 15066 requirements for tooling (standards framework this methodology implements)
- Pain-threshold data and quasi-static versus transient contact limits (quantitative basis for PFL-specific risk estimation)
- Pinch-point elimination, rounded geometry, and energy-absorbing materials (mitigation strategies informed by hazard identification)
- Fail-safe gripper design and payload retention under fault conditions
- Functional safety architecture (IEC 62061, ISO 13849-1) for safety-rated sensing and control
- Change management processes for collaborative robot cell modifications