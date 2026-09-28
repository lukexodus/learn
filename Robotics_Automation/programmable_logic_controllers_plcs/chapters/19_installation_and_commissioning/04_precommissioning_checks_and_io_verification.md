## Pre-Commissioning Checks and I/O Verification

### Overview

Pre-commissioning is the systematic set of inspections and tests performed after installation but before energizing the control system and running the process for the first time. Its purpose is to catch wiring errors, damaged components, and configuration mistakes in a controlled, de-energized or low-risk state, rather than discovering them during live process operation where they could cause equipment damage, safety incidents, or unplanned downtime. I/O verification — confirming that every physical signal correctly maps to its intended PLC address — is the centerpiece of this phase.

### Pre-Commissioning Sequence

```mermaid
flowchart TD
    A[Visual/Mechanical<br/>Inspection] --> B[De-Energized<br/>Electrical Checks]
    B --> C[Insulation Resistance<br/>Testing - Megger]
    C --> D[Continuity &<br/>Point-to-Point Verification]
    D --> E[Energize Power<br/>Distribution Only]
    E --> F[PLC/HMI Power-Up<br/>and Communication Check]
    F --> G[I/O Verification<br/>Signal by Signal]
    G --> H[Loop Checks<br/>Field Device to HMI]
    H --> I[Safety System<br/>Verification]
    I --> J[Ready for<br/>Functional Testing / FAT-SAT]
```

### Visual and Mechanical Inspection

Before any electrical testing, a physical inspection confirms the installation matches the design documentation.

- **Key Points**
  - Compare installed equipment against the panel layout drawing and I/O list for correct component placement
  - Verify all wire numbers/labels are present, legible, and match the schematic
  - Check torque on all terminal block and lug connections against the manufacturer's specified torque values — under-torqued connections cause intermittent faults and heat buildup; over-torqued connections can damage terminal threads
  - Inspect for physical damage: pinched cables, damaged insulation, improperly seated modules
  - Confirm enclosure grounding/bonding connections are intact per the grounding and bonding standards established during panel design
  - Verify DIN rail mounted components are properly seated and mechanically secure

### De-Energized Electrical Testing

#### Insulation Resistance Testing (Megger Testing)

Insulation resistance testing verifies that conductor insulation has not been damaged during installation (e.g., nicked during pulling, crushed under a cable tray) and confirms no unintended short circuit exists to ground before applying power.

$$R_{\text{insulation}} = \frac{V_{\text{test}}}{I_{\text{leakage}}}$$

- Typically performed using a megohmmeter applying a DC test voltage (commonly 500V or 1000V DC for control circuits, depending on the rated voltage of the conductors under test)
- Acceptance criteria (minimum acceptable resistance) are typically specified by the cable manufacturer, project specification, or applicable standard, and should be confirmed against those sources rather than assumed universally [Unverified] specific pass/fail thresholds without referencing the governing project specification, as acceptable values vary by cable type, voltage class, and site conditions
- Electronic components (PLC modules, drives, sensitive instrumentation) must be disconnected or isolated before applying megger test voltage, as the test voltage can damage semiconductor-based devices

#### Continuity Testing

- Point-to-point continuity verification confirms each conductor connects to its intended terminals at both ends, per the wire numbering scheme established in the schematic
- Performed with a multimeter or dedicated cable tester before energizing, particularly important for long cable runs or field wiring performed by different crews than the panel fabrication

### Power-Up Sequence

- **Key Points**
  - Energize power distribution incrementally rather than all at once: main incoming power first, then verify correct voltage at distribution points, then energize individual branch circuits progressively
  - Verify voltage levels at each stage before proceeding to the next (e.g., confirm the 24VDC power supply output is within tolerance before connecting PLC I/O modules)
  - Confirm correct phase rotation for three-phase equipment (motors, VFDs) using a phase rotation meter before connecting to rotating equipment, since incorrect phase sequence causes reverse rotation
  - PLC processor and I/O racks are typically energized after control power distribution is confirmed stable

### I/O Verification (Point-to-Point Checkout)

I/O verification, often called "point-to-point checkout" or simply "I/O checkout," is the systematic confirmation that every entry in the I/O list behaves as documented.

#### Digital Input Verification

For each digital input point:

1. Physically actuate the field device (press the pushbutton, trip the limit switch, close the proximity sensor target)
2. Confirm the corresponding status indicator illuminates on the PLC input module
3. Confirm the PLC programming software's data table/tag monitor shows the corresponding bit transition to the expected state
4. Record pass/fail on the I/O checkout sheet

**Example I/O checkout record:**

| I/O List Ref | Field Device | PLC Address | Expected State (Actuated) | Verified | Initials |
| --- | --- | --- | --- | --- | --- |
| DI-101 | LSH-101 (Level Switch High) | I:2/3 | TRUE | ✓ | J.S. |
| DI-102 | E-Stop Pushbutton PB-1 | I:2/4 | FALSE (N.C. contact) | ✓ | J.S. |
| DO-101 | XV-101 Solenoid Valve | O:3/1 | Valve opens on energize | ✓ | J.S. |

#### Digital Output Verification

For each digital output point:

1. Force or command the output ON from the PLC programming software (with appropriate safety precautions and the field device's mechanical/process consequence understood in advance)
2. Confirm the field device actuates correctly (contactor pulls in, solenoid valve opens, pilot light illuminates)
3. Confirm output returns to the OFF state correctly when commanded

Forcing outputs during commissioning carries direct physical consequences (valves opening, motors starting) and should only be performed following a documented procedure with appropriate lockout/tagout and personnel positioning precautions. [Inference] Specific safety procedures for output forcing vary by facility safety program and the hazard level of the equipment being actuated; this should follow the site's own commissioning safety procedure rather than a generic checklist.

#### Analog Input Verification

- Inject a known reference signal (using a calibrated signal source/loop calibrator) at multiple points across the signal range (commonly 0%, 50%, 100% of span, e.g., 4mA, 12mA, 20mA)
- Confirm the PLC's scaled engineering value matches the expected value within acceptable tolerance
- Verify the analog scaling configuration (raw counts to engineering units) matches the instrument's calibrated range

$$\text{EU} = \text{EU}_{\min} + \frac{(\text{raw} - \text{raw}_{\min})}{(\text{raw}_{\max} - \text{raw}_{\min})} \times (\text{EU}_{\max} - \text{EU}_{\min})$$

**Example**: A pressure transmitter ranged 0-150 PSI over a 4-20mA signal. Injecting exactly 12.00mA (the theoretical midpoint) should read approximately 75.0 PSI in the PLC, within the tolerance specified by the loop's accuracy requirement.

#### Analog Output Verification

- Command a known output value from the PLC programming software and measure the resulting signal at the field terminal using a calibrated meter
- Verify at multiple points across the range, confirming linearity
- Confirm the receiving field device (VFD speed reference, control valve positioner) responds correctly to the commanded signal

### Loop Checks

A loop check extends I/O verification end-to-end: from the physical field device, through the wiring and PLC, to the HMI/SCADA display and any associated alarm or control logic — confirming the entire signal chain functions correctly, not just the PLC terminal connection in isolation.

**Example loop check for a temperature loop:**

```plaintext
Loop: TT-201 (Temperature Transmitter) -> AI-201 -> HMI Display "Reactor Temp"
Test: Apply known resistance/signal at transmitter simulator
Verify: 
  1. PLC analog input shows correct raw/scaled value
  2. HMI trend/display shows matching engineering value
  3. High temperature alarm (if configured) activates at correct setpoint
  4. Alarm acknowledgment and logging function correctly
```

### Safety System Verification

- Emergency stop circuits must be verified independently, confirming that E-Stop actuation removes power from all relevant outputs through hardwired safety relays or a safety-rated PLC, not solely through PLC program logic
- Safety interlocks (light curtains, safety gates, two-hand controls) require verification per the applicable safety category or Performance Level (PL) established in the machine's risk assessment, per ISO 13849-1 or IEC 62061
- Verification of safety functions is typically documented separately from standard I/O checkout, often requiring sign-off from a qualified safety engineer

### Documentation and Sign-Off

- Every I/O point checkout should be recorded on a formal checkout sheet, referencing the loop/tag number, expected result, actual result, and technician initials with date
- Discrepancies discovered during I/O verification should be logged as punch list items, with resolution tracked to closure before proceeding to functional/FAT testing
- Completed I/O checkout sheets become part of the commissioning documentation package, supporting later troubleshooting and demonstrating due diligence for regulatory or contractual requirements

### Common Pitfalls

- **Skipping insulation resistance testing** on the assumption installation wiring is undamaged, only to energize into an undetected ground fault
- **Verifying I/O only in the programming software** without confirming the field device physically responds correctly (e.g., an output bit toggles correctly in software but the field wiring is swapped to the wrong valve)
- **Incomplete analog range verification**, checking only a single point rather than multiple points across the span, missing scaling errors or non-linearity
- **Forcing outputs without a documented procedure**, risking unintended equipment operation or personnel injury
- **Failing to verify safety circuits independently**, relying solely on standard I/O checkout methods for safety-rated functions

### Next Steps

- Control Panel Layout and Wiring Standards
- Grounding, Bonding, and Shielding Practices
- Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT) Procedures
- Functional Safety and Safety Instrumented Systems (SIS)
- Loop Calibration and Instrument Commissioning
- Lockout/Tagout (LOTO) Procedures for Commissioning Activities