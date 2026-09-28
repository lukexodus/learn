## Startup and Commissioning Checklists


### Overview

Startup and commissioning checklists provide a systematic, repeatable verification framework ensuring that a hydraulic or pneumatic system has been correctly installed, is free of installation defects, and is safe to bring into initial operation. Commissioning is the phase where accumulated installation work — piping, component mounting, electrical connections, fluid fill — is validated as a complete, functioning system before it is released for production use. Skipping or abbreviating this verification is a common root cause of early-life failures and safety incidents.

### Purpose and Value of a Structured Checklist

**Key Points**

- Converts commissioning from an informal, memory-dependent process into a documented, auditable sequence that does not depend on a single technician's experience or recall.
- Ensures consistency across multiple similar machines or repeated installations, particularly valuable for OEM equipment commissioned at multiple customer sites.
- Provides a permanent record demonstrating due diligence for safety compliance and warranty purposes.
- Catches sequence-dependent errors (e.g., energizing a solenoid before confirming correct valve wiring) that an unstructured startup approach is more likely to miss.

### Pre-Startup Inspection Phase

**Key Points**

- **Visual inspection of all piping and fittings**: Confirm no visible damage, correct fitting torque application, and no missing or loose connections from the installation phase.
- **Component mounting verification**: Confirm pumps, motors, valves, and actuators are securely mounted per design torque specifications, with correct alignment (particularly critical for pump-to-motor coupling alignment).
- **Electrical connection verification**: Confirm correct wiring to solenoids, sensors, and motor starters against the electrical schematic, including correct voltage and phase rotation for three-phase motors.
- **Correct fluid type and fill level**: Confirm the reservoir has been filled with the specified fluid type (verifying against a fluid data sheet or nameplate specification) to the correct level.
- **Relief valve setting verification**: Confirm the main relief valve is set to (or below) its design pressure setting before first pump start, to prevent overpressure exposure to newly installed components during initial startup.
- **Guard and safety device verification**: Confirm all machine guards, emergency stop circuits, and interlocks are installed and functional before any powered operation begins.

### Component-Specific Pre-Startup Checks

**Key Points**

- **Pump**: Confirm correct rotation direction (bump-test the motor briefly before full engagement, observing rotation direction against the pump's marked arrow) — incorrect rotation direction can damage a pump within seconds of operation, particularly for pumps not designed for bidirectional rotation.
- **Directional control valves**: Confirm manual override function (where fitted) operates correctly, allowing manual actuation for troubleshooting independent of electrical signal.
- **Filters**: Confirm correct filter element installation (not bypassed or missing) and that filter housings are properly sealed.
- **Instrumentation**: Confirm pressure gauges, temperature indicators, and any electronic sensors are correctly installed, powered, and reading plausible values before relying on them during startup.
- **Cooling system** (where fitted): Confirm cooling water or airflow supply is connected and functional before extended operation, since running without adequate cooling risks rapid overheating.

### Electrical and Control System Verification

**Key Points**

- Confirm emergency stop circuits function correctly and that actuating any e-stop reliably removes power/pressure from all hazardous motion sources.
- Verify PLC or control system logic against the functional design specification using manual signal forcing or simulated inputs where practical, before allowing the control system to command live hydraulic/pneumatic motion.
- Confirm all safety interlocks (guard-door switches, light curtains, pressure permissives) are wired and functioning correctly, tested individually where practical rather than assumed functional from wiring inspection alone.
- Verify correct sensor calibration and signal range (e.g., a pressure transmitter's 4-20mA output correctly scaled to the expected pressure range in the control system) before relying on sensor feedback for automated control decisions.

### Initial Startup Sequence

**Key Points**

- **Step 1 — Pump jog test**: Briefly energize the pump motor (a few seconds) to confirm correct rotation direction and initial priming behavior before sustained operation.
- **Step 2 — Low-pressure/reduced-speed initial run**: Where practical, bring the system to reduced pressure or reduced flow initially, rather than immediately commanding full system pressure and full-speed actuator motion.
- **Step 3 — Air bleeding**: Perform the system air bleeding procedure per the dedicated bleeding process before attempting precise or high-speed actuator motion.
- **Step 4 — Individual actuator function test**: Cycle each actuator individually at reduced pressure/speed, confirming correct direction of motion (extend vs. retract, or correct rotational direction for motors) against the design intent before proceeding to combined or automated sequences.
- **Step 5 — Full-pressure verification**: Gradually bring the system to full operating pressure, monitoring for leaks, unusual noise, or excessive temperature rise at each step rather than a single abrupt transition to full pressure.
- **Step 6 — Full sequence/cycle test**: Run the complete intended operational sequence (manually or in automatic mode, depending on the machine's control scheme) at reduced speed initially, then at full production speed once basic function is confirmed.

### Post-Startup Verification and Data Recording

**Key Points**

- Record baseline operating parameters (system pressure, cycle time, operating temperature, flow rate where measurable) immediately after successful commissioning, establishing a reference point for future condition monitoring and troubleshooting comparison.
- Take an initial fluid cleanliness sample and record the ISO 4406 result as a commissioning baseline, distinct from any interim flushing verification samples taken earlier in the installation process.
- Document any deviations from design intent discovered and corrected during commissioning (e.g., a relief valve requiring adjustment from its as-shipped setting) for future reference.
- Confirm all commissioning checklist items are signed off by the responsible technician/engineer, with the completed checklist retained as part of the equipment's permanent documentation record.

### Commissioning Sequence Overview

```mermaid
flowchart TD
    A[Pre-Startup Visual and Mechanical Inspection] --> B[Electrical and Control System Verification]
    B --> C[Confirm Fluid Fill, Relief Setting, Guards/Interlocks]
    C --> D[Pump Jog Test - Verify Rotation Direction]
    D --> E[Air Bleeding Procedure]
    E --> F[Individual Actuator Function Test at Reduced Pressure]
    F --> G[Gradual Ramp to Full Operating Pressure]
    G --> H[Full Sequence/Cycle Test at Reduced then Full Speed]
    H --> I[Record Baseline Parameters and Cleanliness Sample]
    I --> J[Complete Checklist Sign-Off and Document Retention]
```

### Representative Checklist Categories

**Key Points**

- **Mechanical**: Component mounting, alignment, piping integrity, fluid fill and type verification.
- **Electrical**: Wiring verification, motor rotation, sensor calibration, safety circuit function.
- **Fluid system**: Cleanliness, air bleeding completion, filter installation, relief valve setting.
- **Functional**: Individual actuator motion verification, correct sequence operation, cycle time within design target.
- **Safety**: Guard installation, emergency stop function, interlock verification, pressure relief confirmation.
- **Documentation**: As-built drawing accuracy check, checklist sign-off, baseline parameter recording.

### Common Commissioning Failures from Inadequate Checklisting

**Key Points**

- Running a pump in reverse rotation due to unverified motor phase connection, causing immediate internal pump damage.
- Overpressurizing newly installed components due to a relief valve left at an incorrect as-shipped or previous-application setting.
- Undetected reversed actuator wiring causing unexpected motion direction during the first automated cycle, creating a collision or safety hazard.
- Commissioning a system with inadequate air bleeding, leading to erratic initial motion misdiagnosed as a control system fault rather than the actual air entrainment cause.
- Skipping baseline parameter recording, leaving no reference point for future troubleshooting to identify whether a later performance change represents a genuine deviation from original commissioned condition.

### Recommissioning After Major Maintenance

**Key Points**

- Any major component replacement (pump, major valve, or actuator) or significant piping modification warrants re-application of relevant portions of the original commissioning checklist — particularly air bleeding, cleanliness verification, and function testing of the affected subsystem — rather than assuming the original commissioning remains fully valid.
- [Inference] The specific scope of recommissioning required after a given maintenance action depends on what was disturbed and the criticality of the affected system; a documented recommissioning scope decision, referencing the original checklist structure, is generally considered good practice for maintaining traceability.

### Conclusion

A structured startup and commissioning checklist transforms the transition from installed hardware to operating system into a verified, documented, and repeatable process. Systematically confirming mechanical integrity, electrical correctness, fluid system readiness, safety function, and actual operational behavior — in a defined sequence from reduced-risk initial testing through to full-speed production operation — catches the installation and configuration errors that are the leading causes of early-life equipment failures and commissioning-phase safety incidents.

**Related Topics**

- Piping and plumbing best practices
- System flushing and cleanliness verification
- Bleeding air from hydraulic systems
- Relief valve setting and overpressure protection
- Safety interlocks and emergency stop circuit design
- Condition-based maintenance baseline establishment