## Pain-Threshold Data and Quasi-Static Versus Transient Contact Limits

### Overview

Power and Force Limiting (PFL), one of the four collaborative operation methods defined in the current robot safety standard, permits controlled physical contact between a robot (or its end-effector) and a person, provided that contact does not exceed empirically derived biomechanical injury thresholds. This content covers the technical basis of those thresholds: the pain-onset data underlying them, and the critical distinction between quasi-static and transient contact scenarios, which are governed by different limit values and require different design and validation approaches for end-effector geometry and control.

Note on source documentation: this material was originally published as ISO/TS 15066, a standalone technical specification. As covered under ISO 10218 and ISO/TS 15066 requirements for tooling, this content has since been integrated into ISO 10218-2:2025 largely unchanged — the new standard confirms the core methods for quasistatic and transient contact in Power and Force Limiting mode originally defined in ISO/TS 15066 by incorporating them unchanged into Annex M of ISO 10218-2:2025. The underlying biomechanical data and limit-setting methodology described below therefore apply whether referenced from the original ISO/TS 15066 or from its current home in ISO 10218-2:2025 Annex M.

### The Biomechanical Basis: Pain-Onset Thresholds

The limit values are not derived from injury thresholds directly, but from pain-onset thresholds — the contact force or pressure at which a person begins to experience pain, which is used as a conservative proxy that sits below the level at which actual tissue injury would occur. This pain-based approach provides an inherent safety margin: designing to a pain-onset limit means genuine injury thresholds are not approached even in a worst-case foreseeable contact event.

**Body-Region Specificity**

Not every body part can endure the same contact forces. The standard's biomechanical limit tables are body-part-specific — for example, a fingertip, a forearm, the face, and the abdomen each have their own maximum permissible pressure and force values, reflecting real differences in tissue sensitivity, padding, and injury vulnerability across body regions. This directly drives end-effector and workcell design: the body region that could plausibly contact a given piece of tooling (determined by mounting height, reach, and typical operator positioning) determines which specific limit value applies to a safety validation for that contact scenario, rather than a single universal force or pressure number applying everywhere.

This body-region dependence is also why methods that do not assume knowledge of the human pose have to assume the worst case and tend to be conservative in their maximal allowed robot speed — without knowing in advance which body part will be contacted, a control system must design to the most sensitive plausible body region rather than an average or typical one.

### Quasi-Static Versus Transient Contact: The Core Distinction

This is the central technical concept governing how biomechanical limits are applied, and the two contact types are treated with materially different — and differently derived — limit values.

**Quasi-Static Contact**

Quasi-static contact occurs when a body part is trapped or clamped between the robot/end-effector and a rigid or fixed surface (another part of the robot, a fixture, a wall, a workpiece), such that the person cannot withdraw and the contact force can build up and be sustained over a longer duration. This is the more dangerous contact category precisely because the trapped body part has no ability to move away and absorb or dissipate the load — the full force is sustained rather than being a brief, self-limiting impact.

- Quasi-static limits are generally the stricter of the two categories for a given body region, reflecting the higher injury risk of sustained, inescapable loading.
- End-effector and workcell geometry that could create a trapping or clamping scenario (a gripper jaw closing against a fixed fixture edge, for instance) must be assessed against quasi-static limits specifically, and geometric design to eliminate or widen potential trap points is a primary mitigation strategy, often preferred over relying purely on force limiting to stay under the stricter quasi-static threshold.

**Transient Contact**

Transient contact occurs when a body part is struck by a moving robot or end-effector but is free to move away — an unconstrained impact rather than a trapping scenario, where the person's own body compliance and ability to recoil naturally limits contact duration and peak sustained load.

- Transient limits are generally more permissive than quasi-static limits for the same body region, since the contact is brief and self-terminating rather than sustained.
- Transient contact analysis typically centers on impact dynamics — peak force or pressure during the brief collision — governed heavily by the effective/reflected mass of the robot and tooling combination and the contact velocity at the moment of impact, which is why end-effector mass reduction (discussed under ISO 10218 and ISO/TS 15066 requirements for tooling) has an outsized effect specifically on transient-contact-limited speed, since it directly reduces the reflected mass driving peak impact force.

```mermaid
flowchart TD
    A[Identify foreseeable contact scenario] --> B{Can the body part escape/withdraw during contact?}
    B -- No: trapped against fixed surface/fixture --> C[Quasi-static contact classification]
    B -- Yes: free to move away --> D[Transient contact classification]
    C --> E[Apply quasi-static biomechanical limit for body region]
    D --> F[Apply transient biomechanical limit for body region]
    E --> G[Generally stricter limit: sustained load, no escape]
    F --> H[Generally more permissive limit: brief, self-terminating impact]
    G --> I[Design mitigation: eliminate trap geometry, reduce sustained force]
    H --> J[Design mitigation: reduce effective mass, reduce contact velocity]
```

### Why the Distinction Matters for End-Effector Geometry

The quasi-static/transient distinction is not merely an analytical category — it directly shapes which mitigation strategy is effective for a given contact risk:

- **For quasi-static risk** (a trapping scenario created by gripper geometry against a fixed surface), reducing robot speed alone is often insufficient, since a slow-moving but sustained clamping force can still exceed the quasi-static limit even at very low approach velocity. The more effective mitigation is geometric: eliminating the trap point entirely, widening a potential pinch gap beyond what a body part of concern could occupy, or adding compliant/yielding material at the potential trap interface so the sustained force itself is capped by the material's mechanical properties rather than by robot control alone.
- **For transient risk** (a free-space impact), speed and effective mass reduction are the primary and generally effective mitigation levers, since reducing either one directly reduces peak impact force/pressure in a straightforward kinetic-energy relationship.

This means a single end-effector design often needs to be assessed differently across different zones of its own geometry and the cell layout — a gripper's leading edge sweeping through open space is a transient-contact concern best addressed via speed/mass, while the same gripper's jaw-closing mechanism near a fixture is a quasi-static concern best addressed via geometric trap-point elimination.

### Application to Robot and Tooling Mass Modeling

The standard defines a basic power and force limiting method that approximates the robot mass acting on the contact based on the kinetic energy of the robot, though more rigorous approaches use the reflected mass at the specific point of contact rather than a simplified whole-robot mass approximation — [Inference: which approach (the standard's simplified method versus a more rigorous reflected-mass model) is used in a given validation depends on the integrator's chosen methodology, and the appropriate choice may depend on how conservative the simplified method proves for a specific robot/tooling geometry]. This mass modeling feeds directly into transient contact force predictions: the same end-effector at the same speed will produce different peak transient contact forces depending on where along the arm's kinematic chain the contact occurs and how much of the robot's total mass is effectively "felt" at that point.

### Reaction-Time Limitations in Transient Analysis

Approaches that stop the robot once contact is detected, based on external force estimation from motor current differences, exist as a mitigation layer, but research in the field has shown that the reaction time of such approaches is too slow to meaningfully reduce the initial transient contact force spike — meaning detection-and-stop strategies are mostly relevant for reducing contact forces in the quasi-static (sustained) phase rather than preventing the initial transient impact peak itself. This is an important practical design implication: **a fast e-stop or force-limiting reaction cannot substitute for inherently limiting transient impact severity through speed and mass control**, since by the time contact is detected and a stop command executes, the initial impact peak has typically already occurred. Reaction-based stopping remains valuable for preventing an initial transient contact from escalating into a sustained quasi-static clamping situation, but does not address the transient peak itself.

### Practical Validation Workflow

```plaintext
FUNCTION classify_and_validate_contact(end_effector_geometry, cell_layout, target_body_regions):
    FOR each potential_contact_point IN end_effector_geometry:
        FOR each body_region IN target_body_regions:
            IF geometry_creates_trap(potential_contact_point, cell_layout):
                contact_type = QUASI_STATIC
                limit = lookup_quasistatic_limit(body_region)
                mitigation_priority = "geometric trap-point elimination"
            ELSE:
                contact_type = TRANSIENT
                limit = lookup_transient_limit(body_region)
                mitigation_priority = "speed and effective mass reduction"

            predicted_value = compute_predicted_contact_value(
                contact_type, reflected_mass, velocity, contact_geometry
            )

            IF predicted_value > limit:
                RETURN flag_noncompliant(potential_contact_point, body_region, mitigation_priority)

    RETURN all_scenarios_validated
```

### Documentation and Measurement Expectations

Consistent with the broader requirements discussed under ISO 10218 and ISO/TS 15066 requirements for tooling, the PFL mode carries the highest documentation burden during risk assessment: biomechanical contact force measurements (or validated simulation data) must demonstrate that all foreseeable contact scenarios fall within the applicable limits — and given the quasi-static/transient distinction, this means the documentation must correctly classify each foreseeable contact scenario by type before applying the corresponding limit value, since applying a transient limit to what is actually a quasi-static trapping scenario (or vice versa) would misrepresent the actual risk.

Practical verification is typically performed using a calibrated impact-measurement instrument, physically confirming that measured contact force/pressure for a given scenario falls within the classified limit rather than relying solely on calculated/simulated predictions.

### Common Analysis and Design Failure Modes

- **Misclassifying a trap scenario as transient** — assuming a body part can freely withdraw from a contact point when gripper geometry, fixture placement, or cell layout actually creates an inescapable trap, leading to validation against the wrong (more permissive) limit value; addressed through careful geometric review of every potential contact point against surrounding fixed structure, not just the robot's own motion path.
- **Relying on reaction-based stopping for transient impact mitigation** — designing a safety case around fast force-detection-and-stop response without recognizing that such methods are too slow to address the initial transient peak; addressed by ensuring transient contact scenarios are mitigated primarily through speed/mass design rather than reactive control alone.
- **Applying a single body-region limit uniformly** — using a generic or average biomechanical limit rather than the specific value for the body region actually at risk given tool mounting height and typical operator positioning; addressed through explicit body-region-specific contact scenario mapping as part of the risk assessment.
- **Underestimating reflected mass at specific contact points** — using an oversimplified whole-robot mass approximation that doesn't account for how effective mass varies by location along the kinematic chain and by end-effector geometry, potentially understating true transient impact severity at certain contact points.

### Selection and Design Implications Summary

| Contact Scenario | Governing Limit Type | Primary Effective Mitigation |
| --- | --- | --- |
| Gripper jaw closing near fixed fixture edge | Quasi-static | Eliminate/widen trap geometry; compliant trap-interface material |
| End-effector sweeping through open reachable space | Transient | Reduce speed; reduce end-effector/payload mass |
| Sustained contact against a wall or rigid cell structure | Quasi-static | Geometric redesign of cell layout; cannot rely on speed reduction alone |
| Brief incidental contact during normal reach motion | Transient | Speed/mass-based PFL validation per body region |

**Related Topics**

- ISO 10218 and ISO/TS 15066 requirements for tooling (broader standards framework and documentation requirements)
- Reflected mass calculation methods for robot+end-effector kinematic chains
- Pinch point and trap-hazard geometric design for collaborative end-effectors
- Speed and Separation Monitoring (SSM) as a complementary safeguarding method
- Compliant/yielding contact-surface materials for collaborative tooling
- Force/pressure measurement instrumentation and calibration for PFL validation