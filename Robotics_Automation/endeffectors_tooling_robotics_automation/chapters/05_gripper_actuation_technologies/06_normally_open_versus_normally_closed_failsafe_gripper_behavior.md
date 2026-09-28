## Normally Open versus Normally Closed Fail-Safe Gripper Behavior

### Overview

Normally open (NO) and normally closed (NC) fail-safe behavior describe the jaw state a gripper defaults to in the absence of actuation power or supply — compressed air, hydraulic pressure, or electrical power/current — rather than the state commanded during normal operation. This is a safety- and process-critical design decision independent of which actuation technology (pneumatic, hydraulic, servo-electric) or which kinematic mechanism (parallel, angular, pivoting) is used, and selecting the wrong fail-safe direction for a given application can result in dropped parts, crushed parts, or unsafe conditions during a power or supply interruption.

### Defining Normally Open and Normally Closed

**Key Points**

- Normally open (NO) fail-safe behavior: the gripper defaults to the open (jaws released) state when actuation power/supply is removed or lost, meaning any part currently held will be released upon a power/air/hydraulic interruption unless a separate, independent holding mechanism is present.
- Normally closed (NC) fail-safe behavior: the gripper defaults to the closed (jaws clamped) state when actuation power/supply is removed or lost, meaning a part currently held remains clamped through a power/air/hydraulic interruption, and, conversely, a gripper with no part loaded will close onto nothing (or onto a part being fed into it) if supply is lost during an open-state condition.
- Terminology scope: "normally open/closed" in this context describes the mechanical or pneumatic default state, distinct from but conceptually parallel to the same terminology used for electrical relay contacts; the gripper usage refers to the physical jaw position outcome under a de-energized/depressurized condition.
- Not all gripper mechanisms have a well-defined default state: a double-acting pneumatic cylinder or a ball-screw electric gripper with no spring bias or self-locking feature will simply stop wherever residual pressure, friction, and momentum leave the jaws upon a supply loss, rather than moving decisively to either a defined open or closed state — such designs require an explicit added fail-safe mechanism (spring return, pilot check valve, self-locking screw, motor brake) to achieve a defined NO or NC behavior at all, as discussed under self-centering and self-locking gripper geometries.

### Mechanisms Producing Normally Open Behavior

**Key Points**

- Spring-return single-acting pneumatic cylinders, configured with the spring biasing the jaws toward the open position: compressed air is required to close the jaws against the spring, and loss of air supply allows the spring to drive the jaws open, as discussed under pneumatic cylinder-driven gripper design and air supply requirements.
- Servo-electric grippers with a non-self-locking transmission (ball-screw) and no motor brake, combined with a mechanical return spring biased toward the open position, will similarly default open upon a power/drive fault, though this specific combination is less commonly implemented than the pneumatic spring-return equivalent. [Inference: pure electrical/software-only "commanded open" behavior upon a fault is not a true fail-safe, since a total power loss removes the controller's ability to command any motion at all — a genuine NO design requires a passive mechanical element such as a spring, not a software fault-response routine.]

### Mechanisms Producing Normally Closed Behavior

**Key Points**

- Spring-return single-acting pneumatic cylinders, configured with the spring biasing the jaws toward the closed position: compressed air is required to open the jaws against the spring, and loss of air supply allows the spring to drive (or maintain) the jaws closed — commonly used where dropping a part during a supply interruption poses a safety or damage risk exceeding the risk of the gripper simply remaining clamped.
- Over-center toggle linkages and non-back-drivable (self-locking) leadscrews, as discussed under self-centering and self-locking gripper geometries, produce an NC-like outcome through pure mechanical geometry or thread friction rather than a spring: the jaws remain clamped at whatever force was applied at the moment of supply loss, without requiring a spring's stored energy to actively drive further motion.
- Pilot-operated check valves trapping pressure in the closing-side chamber of a double-acting pneumatic or hydraulic cylinder, as discussed under pneumatic cylinder-driven gripper design and air supply requirements and hydraulic actuation for high-force gripping applications, provide a functional NC-equivalent hold by preventing the trapped fluid/air from escaping, without requiring the mechanism to be geometrically self-locking.
- Motor-holding brakes on servo-electric grippers (common on ball-screw designs lacking inherent self-locking) mechanically engage upon power loss to prevent the motor shaft — and therefore the jaws — from moving, providing an NC-equivalent fail-safe through an added electromechanical component rather than through spring bias, linkage geometry, or trapped fluid pressure.

### Fail-Safe Behavior Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Normally Open vs. Normally Closed Fail-Safe States (svg_diagram)</text>


<text x="150" y="55" text-anchor="middle" font-size="13" font-weight="bold">Normally Open (NO)</text>

<rect x="70" y="80" width="30" height="90" fill="#555" stroke="#333" />

<rect x="210" y="80" width="30" height="90" fill="#555" stroke="#333" />

<text x="150" y="200" text-anchor="middle" font-size="9">Spring biases jaws open</text>

<path d="M100,125 Q80,125 70,125" stroke="`#0066cc`" stroke-width="3" marker-end="url(#openArrow)" />

<path d="M210,125 Q230,125 240,125" stroke="`#0066cc`" stroke-width="3" marker-end="url(#openArrow2)" />

<text x="150" y="225" text-anchor="middle" font-size="10" fill="`#0066cc`">Supply lost → jaws release part</text>

<text x="150" y="245" text-anchor="middle" font-size="9">Air/power required to CLOSE</text>



<text x="480" y="55" text-anchor="middle" font-size="13" font-weight="bold">Normally Closed (NC)</text>

<rect x="430" y="80" width="30" height="90" fill="#555" stroke="#333" />

<rect x="540" y="80" width="30" height="90" fill="#555" stroke="#333" />

<circle cx="480" cy="125" r="18" fill="none" stroke="#000" stroke-dasharray="3,2" />

<path d="M430,125 Q450,125 460,125" stroke="#c00" stroke-width="3" marker-end="url(#closeArrow)" />

<path d="M540,125 Q520,125 500,125" stroke="#c00" stroke-width="3" marker-end="url(#closeArrow2)" />

<text x="480" y="200" text-anchor="middle" font-size="9">Spring/toggle/brake holds jaws closed</text>

<text x="480" y="225" text-anchor="middle" font-size="10" fill="#c00">Supply lost → jaws remain clamped</text>

<text x="480" y="245" text-anchor="middle" font-size="9">Air/power required to OPEN</text>

</svg>

### Application Risk Analysis

**Key Points**

- Risk-based selection principle: the correct fail-safe direction is determined by comparing the consequence of an unintended part release against the consequence of an unintended (or prolonged) clamp/hold condition for the specific application, not by a fixed rule favoring one direction universally.
- Favoring NC (fail-to-clamp): appropriate where a dropped part during a power/air interruption poses a direct safety hazard (e.g., a heavy part suspended over a work area or walkway), a significant damage/scrap cost (e.g., a part mid-transfer over hard tooling or into a machine), or a process contamination risk (e.g., a part dropped into a clean process chamber).
- Favoring NO (fail-to-release): appropriate where continued clamping during a fault condition itself poses a hazard — for example, a gripper holding a human-adjacent collaborative workpiece where unexpected continued clamping during an emergency stop could trap a limb or prevent rapid manual part removal, or where the held part's material would be damaged by prolonged, uncontrolled compressive force during an extended fault condition.
- Interaction with emergency stop philosophy: fail-safe gripper behavior must be considered jointly with the cell's overall emergency stop (E-stop) design intent — many safety standards and cell-level risk assessments require explicit definition of what happens to a held part upon E-stop activation, and the gripper's inherent NO/NC behavior is one of the primary means of satisfying (or, if mismatched, undermining) that intended E-stop outcome. [Inference: specific regulatory or safety-standard requirements for E-stop part-retention behavior vary by industry, jurisdiction, and applicable standard, and the appropriate choice should be confirmed against the governing risk assessment and standard for the specific installation rather than assumed generically.]
- Interaction with self-locking geometries: as discussed under self-centering and self-locking gripper geometries, a mechanically self-locking mechanism (over-center toggle, non-back-drivable leadscrew) provides NC-equivalent behavior without consuming stored spring energy or requiring a separate brake component, which can be a more robust and maintenance-free way to achieve NC behavior than a spring-return or trapped-pressure approach, depending on the specific mechanism and application.

### Selection Workflow

**Decision Flow (Mermaid)**

```mermaid
flowchart TD
    A[Identify power/air/hydraulic supply interruption scenario] --> B{Is unintended part drop a safety hazard or high-cost/high-damage event?}
    B -->|Yes| C[Select Normally Closed behavior]
    B -->|No| D{Is prolonged/unexpected clamping itself a safety hazard or damage risk?}
    D -->|Yes| E[Select Normally Open behavior]
    D -->|No, neither dominant| F[Select based on process convenience and applicable safety standard/E-stop philosophy]
    C --> G{Mechanism inherently self-locking (toggle/leadscrew)?}
    G -->|Yes| H[NC achieved via geometry; no spring or brake required]
    G -->|No| I[Add spring-return, pilot check valve, or motor brake to achieve NC]
    E --> J{Actuation type is spring-return capable?}
    J -->|Yes| K[Configure spring bias toward open]
    J -->|No| L[Add explicit release mechanism or reassess actuation technology]
```

### Worked Example

**Example**

A robotic cell uses a pneumatic gripper to lift 5 kg steel brackets and transfer them over an open conveyor gap into a downstream press-feed fixture; a separate, adjacent cell uses a servo-electric gripper to hold a delicate glass substrate steady against a polishing head during a multi-second process step, in a work area with occasional operator access for substrate loading.

For the steel-bracket transfer cell, an unintended part drop during an air-supply interruption while the bracket is suspended over the conveyor gap or press-feed area poses both a damage risk (bracket falling into unprotected machinery) and a potential safety risk if personnel are in the drop zone; a normally closed, spring-return single-acting pneumatic gripper is selected, ensuring the bracket remains clamped through any momentary air-supply fault until the fault is cleared or the part is manually secured.

For the glass-substrate polishing cell, the servo-electric gripper's transmission is evaluated for its as-built fail-safe tendency: because operators may need to safely remove a substrate by hand during certain maintenance or fault-recovery procedures, and because prolonged clamping force on a stationary substrate during an extended, unresolved fault condition offers no process benefit and could concentrate localized stress on the glass over time, a normally open configuration — using a non-self-locking ball-screw transmission with no holding brake — is selected instead, so that a power interruption results in the gripper releasing the substrate rather than remaining indefinitely and rigidly clamped. [Inference: this specific NO choice for the glass-substrate example assumes the process risk assessment concludes that a controlled release is safer than continued clamping in that particular cell's specific fault scenarios and material fragility profile; a different risk assessment — for example, one where the substrate could be damaged by falling onto the polishing head — might reasonably favor NC instead, underscoring that the correct choice is application- and risk-assessment-specific rather than universal.]

**Conclusion**

Normally open and normally closed fail-safe gripper behaviors describe the default jaw state upon loss of actuation power or supply, achieved through explicit design elements — spring bias, over-center toggle or self-locking leadscrew geometry, pilot check valves, or motor holding brakes — rather than occurring automatically in mechanisms lacking such elements. The correct choice between NO and NC is fundamentally a risk-based decision, weighing the consequence of unintended part release against the consequence of unintended or prolonged clamping for the specific application, and must be considered jointly with the broader cell's emergency stop philosophy and applicable safety standards rather than treated as a fixed default for a given actuation technology or gripper type.

**Related Topics**

- Emergency stop (E-stop) category selection and its interaction with end-effector fail-safe design
- Risk assessment methodologies for robotic cell hazard identification (e.g., ISO 10218 / ISO/TS 15066 collaborative applications)
- Spring-return actuator sizing for normally open and normally closed pneumatic circuits
- Motor brake selection and holding-torque specification for servo-electric fail-safe design
- Pilot-operated check valve circuit design for pneumatic and hydraulic trapped-pressure holding
- Combining self-locking mechanical geometry with electronic fault detection for layered fail-safe strategies