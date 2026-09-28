## Loop Checking and Point-to-Point Testing

### Overview

Loop checking and point-to-point testing are complementary verification methods used during commissioning to confirm that signal paths function correctly from the field device through to the control system and, where applicable, to the operator interface. Point-to-point testing verifies wiring continuity and terminal-level connectivity in isolation; loop checking verifies the entire functional signal chain end-to-end, including scaling, alarming, and display. Point-to-point testing is a precondition for loop checking — wiring must be confirmed correct before the loop's functional behavior can be meaningfully validated.

### Distinguishing the Two Methods

| Aspect | Point-to-Point Testing | Loop Checking |
| --- | --- | --- |
| Scope | Single wire/terminal connection | Entire signal path, field to display |
| Typical Method | Continuity meter, visual trace | Signal injection/simulation at the field device |
| Confirms | Correct wire lands on correct terminal | Correct scaling, alarm behavior, display, and control response |
| Timing | Before energizing, or with power isolated | After power-up, before functional testing |
| Documents Produced | Continuity/wiring verification sheet | Loop check sheet, referencing the loop diagram |

### Point-to-Point Testing

#### Purpose and Method

Point-to-point testing confirms that each conductor identified in the electrical schematic actually terminates at the intended points at both ends — catching wiring errors such as swapped terminals, incorrect polarity, or wires landed on the wrong I/O channel, all before any signal is passed through the circuit.

- **Key Points**
  - Performed using a continuity meter, multimeter, or dedicated wire tracer, with power isolated at the circuit under test
  - Reference document is the electrical schematic and the wire numbering established in the design documentation, following the wire labeling conventions established under control panel wiring standards
  - Both ends of each conductor are physically identified and confirmed against the schematic's cross-reference
  - Typically performed systematically, terminal block by terminal block, rather than tracing signals in the order they appear in the process

#### Point-to-Point Test Procedure

```mermaid
flowchart TD
    A[Select terminal from<br/>schematic/I-O list] --> B[Locate physical<br/>terminal in panel/field]
    B --> C[Apply continuity meter<br/>between source and destination]
    C --> D{Continuity confirmed<br/>at correct terminals?}
    D -->|Yes| E[Mark verified on<br/>checkout sheet]
    D -->|No| F[Investigate: wrong terminal,<br/>broken conductor, or<br/>schematic discrepancy]
    F --> G[Correct wiring or<br/>update documentation]
    G --> C
    E --> H{More terminals<br/>to verify?}
    H -->|Yes| A
    H -->|No| I[Point-to-point<br/>testing complete]
```

#### Example Point-to-Point Record

| Wire No. | From | To | Verified By | Method | Result |
| --- | --- | --- | --- | --- | --- |
| 1042 | TB1-5 (Field, LSH-101) | PLC I:2/3 | J.S. | Continuity meter | Pass |
| 1043 | TB1-6 (Field, LSH-101 common) | PLC I:2/COM | J.S. | Continuity meter | Pass |
| 2011 | PLC O:3/1 | TB2-1 (XV-101 solenoid) | J.S. | Continuity meter | Pass |

#### Common Point-to-Point Errors Detected

- Reversed polarity on DC signals (positive/negative swapped)
- Signal landed on an adjacent terminal due to misreading a densely labeled terminal block
- Shield/drain wire connected at both ends instead of the single point specified in the shielding standard
- Wire number on the physical label not matching the schematic due to a design revision that was not reflected in the field label

### Loop Checking

#### Purpose and Method

A loop check validates a signal's complete functional path: field device, through wiring and any signal conditioning, into the PLC, through any scaling or alarm logic, and out to the operator interface (HMI/SCADA) or to a downstream control action. It answers the question "does this loop actually work as designed," not merely "is it wired correctly."

- **Key Points**
  - Performed after power-up and after point-to-point testing has confirmed wiring integrity
  - Uses a calibrated signal source (loop calibrator, decade box, pressure/temperature calibrator) to simulate the field device's signal at multiple points across its range
  - Confirms correct engineering unit scaling, not just raw signal presence
  - Verifies downstream consequences: alarm activation at correct setpoints, correct HMI display value, correct interlock or control action triggered

#### Loop Check Procedure for an Analog Input

```mermaid
flowchart LR
    A[Disconnect field<br/>transmitter temporarily] --> B[Connect calibrated<br/>signal source]
    B --> C[Inject signal at<br/>0%, 50%, 100% of range]
    C --> D[Verify PLC raw value<br/>and scaled EU value]
    D --> E[Verify HMI display<br/>matches expected value]
    E --> F[Verify alarm setpoints<br/>trigger correctly]
    F --> G[Reconnect field<br/>transmitter]
    G --> H[Confirm live reading<br/>is reasonable]
```

**Example loop check record:**

| Loop | Injected Signal | Expected PLC Value | Actual PLC Value | HMI Display | Alarm Check | Result |
| --- | --- | --- | --- | --- | --- | --- |
| TT-201 | 4.00 mA | 0.0 °C | 0.1 °C | 0.1 °C | N/A | Pass |
| TT-201 | 12.00 mA | 100.0 °C | 99.8 °C | 99.8 °C | N/A | Pass |
| TT-201 | 20.00 mA | 200.0 °C | 200.1 °C | 200.1 °C | High alarm @ 180°C activates | Pass |

Acceptable tolerance between injected and displayed values is typically defined by the instrument's accuracy specification and the project's calibration procedure, and should be confirmed against those documents rather than assumed as a fixed percentage across all loop types. [Unverified] a universal tolerance value without reference to the specific instrument's calibration certificate and the project specification.

#### Loop Checking Digital and Discrete Circuits

While the term "loop check" originates from analog instrumentation practice, the same end-to-end verification principle applies to discrete circuits:

- Actuate the field switch/sensor physically or via simulation
- Confirm PLC input state change
- Confirm any interlock logic dependent on that input behaves correctly (e.g., confirming a high-level switch input correctly inhibits a fill valve output through the actual program logic, not just that the input bit changes)
- Confirm HMI status indication matches actual field state

#### Loop Checking Output Circuits

- Command the output from the PLC (via forced value, simulated logic condition, or operator HMI command) and confirm:
  - The output module energizes correctly
  - The field device physically actuates as expected
  - Feedback (if present, such as a valve limit switch) correctly reports back to the PLC and HMI
- Where a feedback signal exists, the loop check should confirm the complete command-and-feedback cycle, not only the outbound command

### Simulation Techniques

- **Signal injection**: Using a calibrated source to simulate the field device's output directly at the terminal block, bypassing the actual physical process condition
- **Process simulation**: Physically inducing the real condition where practical and safe (e.g., manually actuating a limit switch, applying test pressure to a transmitter) rather than injecting a substitute signal
- **Software simulation/forcing**: Overriding a value directly within the PLC programming software — useful for testing downstream logic but does not verify the physical field wiring or the transmitter itself, since it bypasses the field signal path entirely

[Inference] The choice between signal injection and physical process simulation is generally driven by practicality and safety considerations specific to the process — injecting a substitute signal is often preferred when inducing the actual physical condition would be hazardous, disruptive, or impractical during commissioning.

### Documentation

- Loop check sheets typically reference the loop diagram (a P&ID-derived document showing the complete instrument loop from field device to control system) rather than only the I/O list
- Discrepancies between expected and actual behavior are logged as punch list items and tracked to resolution
- Completed loop check documentation, along with point-to-point verification records, becomes part of the commissioning package supporting Factory/Site Acceptance Testing and future maintenance troubleshooting

### Common Pitfalls

- **Treating point-to-point testing as sufficient on its own**, without following up with a functional loop check that would catch scaling or logic errors invisible to a continuity test
- **Loop checking with only a single injected value** (e.g., only testing at mid-range), missing zero-offset or span errors detectable only at the range extremes
- **Bypassing the field transmitter permanently** during testing and forgetting to reconnect it before commissioning is considered complete
- **Not verifying feedback signals** on output loops, leaving a discrepancy between commanded and actual field state undetected
- **Inconsistent tolerance interpretation** across different technicians performing loop checks, when no documented tolerance standard exists for the project

### Next Steps

- Pre-Commissioning Checks and I/O Verification
- Control Panel Layout and Wiring Standards
- Instrument Calibration and Range Configuration
- Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT) Procedures
- P&ID and Loop Diagram Interpretation
- Alarm Management and Setpoint Configuration