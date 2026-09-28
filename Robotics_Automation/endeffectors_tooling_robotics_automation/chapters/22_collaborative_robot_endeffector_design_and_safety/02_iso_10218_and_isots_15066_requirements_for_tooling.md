## ISO 10218 and ISO/TS 15066 Requirements for Tooling

### Overview and Standards Landscape (Important Update)

The governing standard for industrial and collaborative robot end-effector safety underwent a major revision that end-effector designers and integrators need to be aware of. As of the 2025 edition, ISO 10218-1:2025 covers industrial robots (manufacturer requirements) and ISO 10218-2:2025 covers industrial robot applications and robot cells (system integrator requirements), replacing the 2011 versions of both parts. Critically, ISO/TS 15066, which previously existed as a separate technical specification supplementing ISO 10218 for collaborative robots specifically, has now been folded directly into the ISO 10218 series — ISO/TS 15066 has been integrated into ISO 10218-2:2025, and the new standard confirms the core methods for quasistatic and transient contact in Power and Force Limiting mode originally defined in ISO/TS 15066 by incorporating them unchanged into Annex M of ISO 10218-2:2025. [Updated ISO 10218 | Answers to Frequently Asked Questions (FAQs) | A3 +3](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)

This means content and training material referencing "ISO/TS 15066" as a standalone document is now describing material that lives inside ISO 10218-2:2025 (Annex M and related clauses), not a separate publication. Both documents are technically equivalent regarding the safety limits and may be used interchangeably going forward, but new work should cite ISO 10218-2:2025 directly. [arxiv](https://arxiv.org/pdf/2601.19462)

A second important conceptual shift accompanies this merger: the standards have replaced the term "cobot" with "collaborative applications," reflecting that safety depends on how the robot is used rather than the robot itself, and more broadly ISO 10218 now makes no distinction between industrial robots and collaborative robots at the robot-hardware level — collaboration is a property of the validated application (robot + end-effector + workpiece + task + layout), not an inherent feature of any particular robot model. This directly affects end-effector design: a gripper cannot be certified "collaborative" in isolation; it must be validated as part of the specific application it's deployed in. [Standard Bots](https://standardbots.com/blog/collaborative-robot-safety-standards)[IDEC US](https://www.idec.com/en-us/blog/iso-10218-updates-revisions-background-part-2)

### Regional Adoption Status

In North America, ISO 10218 had previously been adopted as ANSI R15.06 in the United States and CSA Z434 in Canada; work is underway to adopt the new 10218 in both jurisdictions with new versions of R15.06 and Z434 expected. [Unverified: exact publication timing for updated regional adoptions should be checked against current ANSI/CSA status at time of use, since this was still in progress as of the source material.] [A3 Association for Advancing Automation](https://www.automate.org/robotics/news/updated-iso-10218-major-advancements-in-industrial-robot-safety-standards-now-available)

### Scope Relevant to End-Effector Design

The revision incorporated safety guidance for manual load/unload procedures and end-effectors (also called end-of-arm tooling, EOAT) from previously separate technical reports (TR 20218-1 and TR 20218-2), meaning EOAT-specific guidance that used to be scattered across separate technical reports is now consolidated directly into the core standard. Dropped loads, sharp tools, and pinch hazards are now explicitly addressed in the integrator's risk assessment and safeguards rather than being treated as generic secondary hazards. [The Robot Report](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)[Inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)

Practical design guidance drawn from this consolidation includes:

- Design for payload retention — fail-safe gripping and tool-loss detection, so that a power loss, air-pressure drop, or control fault does not result in an uncontrolled part drop. [Inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)
- Shielding or guarding sharp or energized tools (e.g., deburring, welding end-effectors) during teach/setup and fault conditions, recognizing that the highest-risk moments are often not normal automatic operation but manual intervention, programming, and fault recovery. [Inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)
- Engineering the workcell to eliminate trapping points and sharp edges, rounding or shielding EOAT where possible. [Inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)

### The Four Collaborative Operation Methods

ISO 10218 (with the now-integrated content) sets out four collaborative methods: safety-rated monitored stop, hand guiding, speed and separation monitoring (SSM), and power and force limiting (PFL). In practice, most collaborative workcells combine modes — a cell might use Speed and Separation Monitoring as the primary safeguard when the operator is in the general zone, then transition to Power and Force Limiting when the operator's hands are within reach of the robot's tool, which is a layered approach that allows higher throughput while keeping the highest-risk close-proximity phase under the strictest control mode. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)[EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)

**Safety-Rated Monitored Stop** — the robot halts entirely (under monitored, safety-rated conditions) whenever a person enters the collaborative workspace, resuming only once the space is clear. Simplest to validate but offers no true simultaneous human-robot motion.

**Hand Guiding** — the operator directly guides the robot's motion via a hand-operated device, typically at reduced or controlled speed, common during teaching or fine manual positioning tasks.

**Speed and Separation Monitoring (SSM)** — SSM has updated requirements with clearer guidance on minimum protective separation distance calculations in the 2025 revision; the robot's speed is continuously modulated based on measured or predicted distance to nearby people, maintaining a protective separation distance that shrinks as the robot slows. [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)

**Power and Force Limiting (PFL)** — PFL keeps any contact between the robot and a person below biomechanical injury limits, allowing fenceless operation but constraining speed and force, so high-throughput tasks often cannot stay within PFL limits and instead use SSM or full guarding instead. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

### Biomechanical Limits and Their Application to Tooling

To ensure that contact does not result in injuries, ISO 10218-2:2025 contains limit values categorized into pressure limits (particularly important for sharp-edged contact geometries, e.g., at the workpiece or on robot tools) and force limits (usually relevant for large-area contact events, e.g., at the robot arm or on padded contact surfaces). This distinction matters directly for end-effector design: a gripper's geometry determines which limit category governs a given contact scenario, and sharp or small-radius tooling features are held to the stricter pressure-limit criteria rather than the more permissive large-area force limits. [Ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

The force limits are body-part-specific, and the cell layout must ensure that contact with sensitive regions is either prevented by design or assessed against the relevant limits — meaning tooling and workcell layout decisions (such as which body region could plausibly contact the gripper given its mounting height and reach geometry) are inputs to which biomechanical thresholds actually apply. [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)

```mermaid
flowchart TD
    A[Identify end-effector contact geometry] --> B{Sharp/small-radius feature?}
    B -- Yes --> C[Apply pressure limits per body region]
    B -- No, large/padded contact area --> D[Apply force limits per body region]
    C --> E[Determine achievable robot+tool speed within limit]
    D --> E
    E --> F[Validate via measurement or simulation]
    F --> G{Within biomechanical limits for all foreseeable contact scenarios?}
    G -- No --> H[Redesign geometry, reduce speed, or reduce effective mass]
    G -- Yes --> I[Document as basis for PFL collaborative validation]
    H --> A
```

### Effective Mass and the Role of Tool Mass

ISO/FDIS 10218-2:2024 defines a basic power and force limiting method that approximates the robot mass acting on the contact based on the kinetic energy of the robot, and research in the field has noted that the reflected robot mass, rather than a simplified half-total-mass approximation, should be used for more accurate modeling — [Inference: whether a given design uses the standard's simplified method or a more rigorous reflected-mass calculation depends on the specific validation approach chosen by the integrator, and either can be compliant if properly documented]. What this means practically for tooling design: **end-effector mass is a direct input to the PFL calculation**, not a separate consideration. A heavier gripper increases the effective mass at the point of contact, directly reducing the maximum speed at which the robot+tool combination can operate while staying within biomechanical force/pressure limits. This is one of the strongest practical drivers toward lightweight end-effector construction in collaborative applications, distinct from the throughput-driven lightweighting discussed for high-speed fulfillment tooling. [arxiv](https://arxiv.org/pdf/2412.10180)[arxiv](https://arxiv.org/pdf/2412.10180)

### Verification and Measurement

Practical validation requires setting the robot speed via SSM (or relevant mode) so the combined end-effector plus part kinetic energy stays within required thresholds for the body region at risk, then verifying with force/pressure measurements using a calibrated instrument. This establishes that biomechanical limit compliance is not solely a paper calculation — during risk assessment, PFL mode carries the highest documentation burden, requiring biomechanical contact force measurements (or validated simulation data) to demonstrate that all foreseeable contact scenarios fall within the limits specified, with those limit values now residing in the current standard's dedicated annex rather than a separate document. [Inmotion](https://www.inmotion.global/blog/iso-10218-2025-update/)[EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)

```plaintext
FUNCTION validate_pfl_tooling(end_effector_mass, payload_mass, contact_geometry, target_speed):
    reflected_mass = calculate_reflected_mass(end_effector_mass, payload_mass, robot_kinematics)
    FOR each body_region IN foreseeable_contact_regions(contact_geometry, cell_layout):
        limit_type = classify_contact(contact_geometry, body_region)  # pressure vs force
        applicable_limit = lookup_biomechanical_limit(body_region, limit_type)
        predicted_contact_value = compute_contact_value(reflected_mass, target_speed, contact_geometry)
        IF predicted_contact_value > applicable_limit:
            RETURN validation_failed(body_region, required_speed_reduction_or_redesign)
    measured_value = perform_calibrated_impact_measurement(contact_geometry, target_speed)
    IF measured_value > applicable_limit:
        RETURN validation_failed_measurement
    RETURN validation_passed, document_for_risk_assessment()
```

### Risk Assessment Is Application-Level, Not Tool-Level

A collaborative cell must be risk-assessed as one machine under ISO 10218-2, covering the robot, end-effector, workpiece, speed, and layout — the assessment must be repeated whenever the tooling, part, or layout changes. This has a direct practical consequence for tooling teams: **swapping an end-effector, changing the part it carries, or altering its mounting geometry invalidates the prior collaborative safety validation**, even if the robot itself and its programmed speed are unchanged. A common misunderstanding is that a collaborative robot is inherently safe; a sharp gripper, a heavy part, or high speed can still injure a person, since safety is a property of the whole application — the robot, end-effector, workpiece, speed, and layout together. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)[EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

A frequent failure pattern the standard's guidance warns against is relying on the cobot's built-in force limiting while ignoring a sharp or heavy end-effector that changes the contact risk — the gripper edges and pinch points require their own assessment, since the robot arm's own inherent safety certification says nothing about whatever tool is bolted to its wrist. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)

### Functional Safety and Cybersecurity Additions

Beyond the collaborative/biomechanical content, the 2025 revision adds scope relevant to any tooling with electronic control elements:

- New robot classifications with corresponding functional safety requirements and test methodologies. [The Robot Report](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)
- Cybersecurity requirements pertaining to industrial robot safety — relevant where end-effector control (smart grippers, sensor-integrated tooling, networked EOAT) shares a safety-relevant communication path with the robot controller. [The Robot Report](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)
- Expanded guidance on functional safety requirements aligned with IEC 62061 and ISO 13849-1 for safety control systems integrated into robot cells, meaning any safety-relevant sensing or interlock built into an end-effector (grip-loss detection feeding an e-stop function, for example) is expected to be assessed against these functional safety standards' performance-level/SIL requirements rather than treated as an informal feature. [EVS Robot](https://www.evsint.com/industrial-robot-safety-standards-iso-10218-ce-marking-2026/)
- The standard also calls for a "Normal Stop" safety function distinct from emergency stop — intended for routine stopping (e.g., at end of shift) carried out safely, such as without unintentionally releasing a held load, which is directly a tooling consideration: fail-safe gripping design must distinguish between an emergency-stop event (where immediate power removal is expected) and a normal-stop event (where the tool should retain its grip rather than drop the part). [Ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

### Documentation Requirements Touching Tooling

The standard's instruction handbook requirements explicitly include a dedicated end-effector section among its required documentation topics, alongside broader integration-of-machinery guidance covering safety considerations when combining robots with tools, end-effectors, conveyors, or other machinery in robot cells. This means end-effector suppliers and integrators are expected to provide documented safety information specific to the tool (rated loads, contact geometry data, fail-safe behavior) as part of the overall cell's information-for-use package, not as a separate, disconnected tool datasheet. [iTech](https://standards.iteh.ai/catalog/standards/sist/379b56c9-141e-499a-b3c6-cbf41941a3fd/sist-en-iso-10218-2-2025)[iTech](https://standards.iteh.ai/catalog/standards/sist/379b56c9-141e-499a-b3c6-cbf41941a3fd/sist-en-iso-10218-2-2025)

### Practical Design Implications Summary

| Design Consideration | Standard's Requirement Driver |
| --- | --- |
| Tool/gripper mass | Directly increases reflected mass in PFL contact-force calculations |
| Sharp edges, small radii | Governed by stricter pressure limits rather than large-area force limits |
| Payload retention on stop/fault | Fail-safe gripping and tool-loss detection expected; normal stop must not drop load |
| Pinch points at gripper jaws/mechanism | Must be assessed and guarded/eliminated, not left to the robot's inherent PFL alone |
| Sensor/control integration in smart tooling | Subject to functional safety (IEC 62061/ISO 13849-1) and cybersecurity scope where safety-relevant |
| Any tool, part, or layout change | Triggers mandatory re-validation of the application-level risk assessment |

### Common Compliance Failure Modes

- **Treating the robot's PFL certification as covering the tool** — the most frequently cited failure pattern, where a certified collaborative robot arm is assumed to render the entire application safe regardless of what end-effector is attached; the standard explicitly requires whole-application assessment.
- **Failing to reassess after a tool or part change** — since the assessment must be repeated whenever tooling, part, or layout changes, a facility that swaps grippers or product SKUs without revalidating collaborative status is operating outside compliance even if nothing else in the cell changed. [EVS Robot](https://www.evsint.com/collaborative-robot-safety-iso-ts-15066-risk-assessment-2026/)
- **Undocumented reflected mass in speed calculations** — using an oversimplified mass model without accounting for actual tool geometry and mounting kinematics, potentially understating the true contact force/pressure at operating speed.
- **No fail-safe payload retention** — a fault or normal-stop event causing an unintended drop, which the 2025 revision explicitly calls out as a normal-stop design requirement rather than treating drops as solely an emergency-stop concern.

**Related Topics**

- Power and Force Limiting (PFL) biomechanical limit tables and body-region-specific thresholds (Annex M, ISO 10218-2:2025)
- Speed and Separation Monitoring (SSM) sensor technologies and minimum protective distance calculation
- Functional safety architecture for safety-rated end-effector sensing (IEC 62061, ISO 13849-1)
- Fail-safe gripper design and grip-loss/tool-loss detection
- Application-level risk assessment methodology for collaborative robot cells
- Pinch point and sharp-edge mitigation in end-effector mechanical design