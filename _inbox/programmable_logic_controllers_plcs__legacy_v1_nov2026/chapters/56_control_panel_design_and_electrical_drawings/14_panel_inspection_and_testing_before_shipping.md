## Panel Inspection and Testing Before Shipping


### Overview

**Pre-shipment inspection and testing** is the structured verification that a finished industrial control panel matches its design documents, meets the applicable standard, and operates safely and correctly before it leaves the panel shop. It combines three activities:

- **Inspection:** examining the physical panel (construction, wiring, labeling, bonding) against drawings and standards, without necessarily energizing it.
- **Verification testing:** measuring electrical safety characteristics (continuity, insulation, dielectric strength) and confirming protective measures.
- **Functional testing:** energizing the panel and exercising its control logic, I/O, networks, and safety functions, commonly formalized as a **Factory Acceptance Test (FAT)**, a customer-witnessed test performed at the manufacturer's site before delivery.

A **Site Acceptance Test (SAT)** repeats the relevant checks after installation at the final location. Finding a defect at the factory costs a fraction of finding it on site, where it can delay commissioning, damage connected equipment, or endanger personnel.

**Key Points**

- Sequence matters: **de-energized inspection and tests first, energized tests second.** Never apply power to a panel that has not passed continuity, insulation, and short-circuit checks.
- The governing standard depends on market: IEC 60204-1 clause 18 (verification) for machinery in IEC markets, NFPA 79 chapter 18 and UL 508A for North America, and IEC 61439 for assemblies. Test values, voltages, and durations differ by edition and jurisdiction. Confirm against the edition in force.
- Every test needs a **written procedure, acceptance criteria, calibrated instruments, recorded results, and a signature**. An unrecorded test cannot be proven later.
- Tests that stress components (high-potential dielectric tests) can damage electronics unless sensitive devices are isolated first, and some standards exempt or modify them for assemblies with electronic components. Follow the standard and manufacturer instructions.
- Use only qualified personnel, apply lockout/tagout (LOTO), and treat energized testing as hazardous work with defined safe-work rules.
- Many numeric limits below are typical practice. Where marked [Unverified], confirm against the applicable standard, device datasheet, and customer specification.

---

### Standards and Regulatory Framework

| Standard or Regulation | Relevance to Pre-Shipment Verification |
| --- | --- |
| IEC 60204-1 (clause 18) | Verification of electrical equipment of machines: documentation check, protective bonding continuity, insulation resistance, voltage test, protection against residual voltage, functional tests |
| NFPA 79 (chapter 18) | North American equivalent for industrial machinery, covering continuity of equipment grounding, insulation resistance (where applicable), and functional tests |
| UL 508A | Industrial control panel listing: construction review, SCCR marking, and production-line tests (commonly a dielectric voltage-withstand test and a grounding continuity test) required for listed panels |
| IEC 61439-1 / -2 | Low-voltage assemblies: design verification and routine verification, including dielectric tests and wiring/operation checks |
| IEC 61010-1, IEC 61557 | Measuring equipment safety and test-instrument requirements (for example, insulation resistance and continuity testers) |
| IEC 60529 / NEMA 250 | Ingress protection ratings, relevant to enclosure integrity checks |
| IEC 61131-2 | PLC equipment requirements and verification |
| IEC 61508 / ISO 13849-1 | Functional safety: validation of safety functions and safety circuits |
| ISO 9001 | Quality management practices commonly used for test records and calibration control |
| Customer specifications, ATEX/IECEx (hazardous areas) | Additional or overriding requirements |

A panel carrying a certification mark (UL listing, CE conformity) only keeps that status if the shop follows the inspection and testing scheme the certification requires. The mandatory routine tests are defined by the certifying scheme, not by this document.

---

### Inspection and Testing Workflow

```mermaid
flowchart TD
    A["Panel assembly complete"] --> B["Documentation and BOM review"]
    B --> C["Visual and mechanical inspection"]
    C --> D{"Pass?"}
    D -- "No" --> R1["Record nonconformance, correct, re-inspect"]
    R1 --> C
    D -- "Yes" --> E["De-energized electrical tests: protective bonding, continuity, insulation"]
    E --> F{"Pass?"}
    F -- "No" --> R2["Locate fault, repair, re-test"]
    R2 --> E
    F -- "Yes" --> G["Dielectric voltage-withstand test (if required)"]
    G --> H{"Pass?"}
    H -- "No" --> R2
    H -- "Yes" --> I["Controlled power-up: phase check, voltages, supplies"]
    I --> J["PLC, I/O, and network functional tests"]
    J --> K["Safety function and emergency stop validation"]
    K --> L["Customer-witnessed FAT"]
    L --> M{"Accepted?"}
    M -- "No" --> R3["Punch list, corrective action, repeat affected tests"]
    R3 --> J
    M -- "Yes" --> N["Final documentation, as-built drawings, program backup"]
    N --> O["Packing, labeling, and shipping"]
```

---

### Preparation and Planning

#### Test Plan and Procedures

A **test plan** defines what will be tested, in what order, with what instruments, by whom, and against which acceptance criteria. At minimum it contains:

| Element | Content |
| --- | --- |
| Scope | Panel identification, drawing revision, program revision, and applicable standards |
| Responsibilities | Test engineer, witness, quality representative, and customer representative |
| Safety rules | LOTO, PPE, barriers, and emergency contact information |
| Equipment list | Instruments with calibration due dates |
| Test sequence | Ordered steps with expected results and tolerances |
| Data sheets | Forms to record measured values, pass or fail, signature, and date |
| Nonconformance handling | How defects are logged, corrected, and re-tested |
| Software control | Which program version, firmware, and configuration are loaded |

#### Documents Needed at the Test Bench

- Approved electrical schematics at the as-built revision, panel layout drawing, and bill of materials.
- Wire list, terminal plan, and I/O list with device tags.
- Device datasheets and manuals (for torque values, ratings, and test restrictions).
- PLC program, HMI project, drive parameter files, and network configuration, each with a version identifier.
- The functional design specification or cause-and-effect matrix that defines expected behavior.
- Previous test records for repeat or modified panels.

#### Test Equipment and Calibration

| Instrument | Purpose |
| --- | --- |
| Digital multimeter (CAT-rated) | Voltage, continuity, resistance |
| Low-resistance ohmmeter or protective-bonding tester | Bonding continuity at specified test current |
| Insulation resistance tester (megohmmeter) | Insulation resistance at 500 V DC typically |
| Dielectric withstand (hi-pot) tester | Voltage-withstand test |
| Phase rotation indicator | Verifies three-phase sequence |
| Clamp meter | Load current checks |
| Loop calibrator and signal simulator | 4-20 mA and voltage signals, thermocouple and RTD simulation |
| Torque screwdriver and wrench | Verify terminal and fastener torque |
| Thermal imaging camera | Detects hot terminations and unbalanced loads under load |
| Network tester and protocol analyzer | Cable and communication verification |
| Lockout/tagout kit, voltage detector | Safe isolation and zero-voltage verification |

All instruments must be within their calibration interval with traceable certificates, and the calibration identification should appear on the test record. A test performed with an out-of-calibration instrument is not defensible.

#### Safety Preparation

1. Apply **lockout/tagout** to all sources before any de-energized work, and prove zero energy with a voltage detector tested on a known live source before and after.
2. Mark and barricade the test area, especially for high-voltage testing, and keep unauthorized persons out.
3. Remove or disconnect stored energy sources (capacitors in drives, UPS, batteries) or wait for discharge time per the manufacturer.
4. Wear appropriate PPE for the voltage and arc flash category assessed for the work.
5. Never work alone on energized equipment, and agree on an emergency procedure.

---

### Stage 1: Documentation and Component Verification

Before touching a meter, confirm that the panel being tested is the panel that was designed.

| Check | Acceptance Criterion |
| --- | --- |
| Drawing revision | Latest approved revision matches the build |
| Bill of materials | Every installed device matches manufacturer, model, rating, and quantity |
| Nameplate data | Voltage, phase, frequency, full-load current, SCCR, and enclosure type correct and legible |
| Certification marks | Listing or CE labels present where required, with applicable component certifications |
| Device settings | Overload relays, circuit breaker trips, and drive parameters match the settings schedule |
| Program and firmware | Software versions match the released versions, and a backup is stored under change control |
| As-built redlines | Any shop changes are recorded on the drawings |

---

### Stage 2: Visual and Mechanical Inspection

This stage is performed with the panel de-energized and isolated.

#### Enclosure and Mounting

- Enclosure is undamaged, with finish intact, and gaskets are continuous and uncompressed in the wrong places.
- Door closes and latches properly, and the door interlock on the main disconnect functions.
- Cable entry holes, glands, and blanking plugs maintain the enclosure rating.
- Backplate and devices are firmly mounted, with correct fasteners and no loose hardware.
- Interior is clean, with no metal chips, wire clippings, or debris. Remove any debris with a vacuum, never compressed air that could blow chips into devices.
- Required clearances and device orientation conform to the manufacturer data.

#### Wiring and Terminations

| Item | Inspection Criterion |
| --- | --- |
| Wire size and insulation rating | Match ampacity, voltage, and temperature requirements on the schematic |
| Color coding | Conforms to the applicable standard and project specification |
| Wire and terminal labels | Present, legible, and match the drawings at both ends |
| Termination quality | Conductor fully inserted, no exposed bare conductor beyond the terminal, correct ferrule or lug type |
| Terminal torque | Verified against manufacturer values using a calibrated torque tool, with a torque-mark stripe if the quality plan requires |
| Wire routing | Power and signal separated, bend radius respected, no sharp edges, strain relief present |
| Door wiring | Flexible conductors with service loop, secured and protected |
| Spare conductors | Terminated or capped and labeled where required |
| Shield terminations | Shields terminated at the specified point only, with correct EMC gland or shield clamp |
| Duct fill | Within limits, with covers fitted |

#### Protective Bonding and Marking

- PE bar connected, with bonding conductors visible to the backplate, door, rails, and gland plate.
- Green-yellow identification used only for protective conductors.
- Warning labels present: arc flash, shock hazard, voltage warnings, SCCR and available fault current markings as required.
- Overcurrent protective devices are labeled with the circuit they protect.

#### Documentation Pocket and Labels

Verify that a copy of the schematic is in the panel pocket (or a QR link to controlled documentation), and that nameplates and operator labels match the final design.

---

### Stage 3: De-Energized Electrical Tests

#### Test 1: Protective Bonding Continuity

This test confirms that all exposed conductive parts are connected to the protective earth terminal with a low-resistance path.

- Measure between the PE terminal and each exposed metal part (door, backplate, device frames, gland plate, enclosure).
- IEC 60204-1 specifies a test with a current (commonly cited as between 0.2 A and 10 A, from a source with no-load voltage not exceeding 24 V AC or DC) and requires that the resistance be low enough that the voltage drop does not exceed specified limits. UL and NFPA schemes use their own test currents and limits [Unverified: confirm current, limit, and method against the applicable standard edition].
- A practical shop criterion for panel-internal bonds is a resistance in the milliohm range, with any reading well above that investigated.

**Example record**

| Test Point | Measured Resistance | Limit | Result |
| --- | --- | --- | --- |
| PE bar to enclosure body | 4 mΩ | Per applicable standard and company limit | Pass |
| PE bar to door (bonding strap) | 11 mΩ | Per applicable standard and company limit | Pass |
| PE bar to backplate | 3 mΩ | Per applicable standard and company limit | Pass |
| PE bar to VFD heatsink | 8 mΩ | Per applicable standard and company limit | Pass |

The test current, instrument, and acceptance limit used must be written on the data sheet. A reading that is high, unstable, or varies with the position of the door points to a poor joint, paint under a bonding point, or a fractured strap.

#### Test 2: Circuit Continuity and Point-to-Point Wiring Check

This test confirms every wire connects the right terminals, per the wire list, and that no unintended connections (cross-wiring, shorts to earth or between circuits) exist.

1. Isolate sensitive electronics: remove fuses or pull terminal links so meter test voltage does not reach them.
2. Check each conductor end-to-end, comparing against the wire list. Mark the checked wires on a printed schematic or in the test software.
3. Check for shorts between power rails (for example 24 VDC to 0 V), phase to phase, phase to neutral, and each conductor to earth.
4. Check control circuit loops (e-stop chain, door switches, interlocks) for expected continuity in each state.

Many shops use **automated wire testers** that check an entire harness or panel against a wire list, which reduces errors for large panels.

#### Test 3: Insulation Resistance

**Insulation resistance** is the resistance of the insulation between live conductors and earth, or between circuits, measured with a DC test voltage. It reveals nicked insulation, moisture, contamination, or conductive debris.

- IEC 60204-1 gives an insulation resistance test at **500 V DC** between the power circuit conductors (connected together) and the protective bonding circuit, with a minimum of **1 MΩ** commonly stated. It permits excluding devices that are not suited to the test voltage [Unverified: confirm the value against the edition in force; for UL panels and for specific devices, different criteria may apply].
- Manufacturers of drives, power supplies, and surge protective devices often state that such devices must be **disconnected** during insulation or dielectric tests. Surge protective devices (SPDs) and EMC filters with line-to-earth capacitors or varistors can show low readings or be damaged.
- Do **not** apply insulation test voltage to PLC modules, electronic I/O, networks, HMIs, sensors, or other low-voltage electronics unless the manufacturer permits it.

**Procedure outline**

1. Isolate and lock out the panel, and confirm zero voltage.
2. Disconnect or remove SPDs, drive inputs (if required), electronic power supplies, and any device whose manual prohibits the test.
3. Short together the line, load, and neutral conductors of the circuit under test (switches and breakers closed so the full circuit is included).
4. Connect the tester between the shorted conductors and the PE terminal.
5. Apply the specified test voltage for the specified time (often 1 minute for a stable reading), then record the reading.
6. Discharge the circuit (most testers do this automatically) and restore the disconnected devices.
7. Record the results and confirm every disconnected device is reconnected before power-up.

**Example record**

| Circuit | Test Voltage | Reading | Minimum | Result |
| --- | --- | --- | --- | --- |
| 400 V main power to PE | 500 V DC | greater than 200 MΩ | 1 MΩ | Pass |
| 230 V AC control to PE | 500 V DC | greater than 200 MΩ | 1 MΩ | Pass |
| Motor feeder M1 (cable only) | 500 V DC | 85 MΩ | 1 MΩ | Pass |

A very low reading points to a nicked wire, a conductive chip, or moisture. A reading that falls steadily during the test points to contamination or moisture absorption. Investigate before proceeding.

#### Test 4: Dielectric Voltage-Withstand (Hi-Pot) Test

A **dielectric withstand test** applies a high voltage between live parts and earth for a short time to confirm the insulation can withstand overvoltage without breakdown.

- UL 508A production-line testing, IEC 60204-1 clause 18.4, and IEC 61439 each describe a test with different voltages and durations, and some allow an alternative or waiver for assemblies containing equipment already tested by its manufacturer.
- A commonly cited IEC 60204-1 test applies **1000 V + twice the rated supply voltage (minimum 1500 V)** at the supply frequency for at least 1 second [Unverified: confirm the exact formula, duration, and exemptions against the edition]. The UL scheme uses a different method with test voltage derived from the panel rating.
- **Isolate or disconnect** any device that would be damaged: PLC and I/O modules, power supplies, drives, SPDs, EMC filters, and sensors. Follow each manufacturer's test instructions.
- Use a tester with a controlled current trip and ramp-up, and set the trip current as required by the standard.
- Treat this as hazardous testing. Use barriers, interlocks, and warning signs, and ensure the panel is not touched during the test.

An insulation resistance test is a prerequisite to the dielectric test, because applying high voltage to a damaged insulation system can worsen damage or cause a fire. Do not repeat dielectric tests unnecessarily, because each application stresses the insulation.

#### Test 5: Protection Against Residual Voltage

Where capacitors (drives, filters, power factor correction) can hold dangerous charge after disconnection, verify that the voltage falls to a safe level within the time limit set by the standard (commonly cited as 5 seconds to below 60 V, with exceptions) [Unverified: confirm for the applicable edition]. Check that warning labels exist where the discharge time is longer.

#### Test 6: Short-Circuit and Overcurrent Protection Verification

- Confirm that every breaker, fuse, and overload relay matches the schedule (rating, trip curve, and setting).
- Confirm the **short-circuit current rating (SCCR)** marking is supported by the component ratings and documented in the calculation.
- Operate each circuit breaker and manually trip mechanisms (test button, where provided) for mechanical function. Do not perform live short-circuit tests on a finished panel.
- Verify ground-fault protection settings and the ground-fault trip test if equipped.

---

### Stage 4: Controlled Energization

Energize in stages, starting from the incoming supply, and verify each stage before the next.

1. **Check the supply:** confirm the factory supply matches the nameplate (voltage, phases, frequency), and that a temporary supply has an adequate rating and protective earth.
2. **Verify phase sequence** on three-phase supplies with a rotation indicator before closing the main disconnect onto sequence-sensitive devices.
3. **Energize with all downstream loads off:** close the main disconnect with all branch breakers open.
4. **Close breakers one at a time**, measuring voltage at each stage. Check transformer secondary voltages, control voltage, and the 24 VDC supply.
5. **Verify the power supply output** and adjust within tolerance. Confirm DC-OK signals and, in redundant systems, switch off each supply in turn to verify redundancy behavior.
6. **Verify the voltage at the PLC terminals** is within the module tolerance before the controller is powered, if wiring was changed.
7. **Look and listen:** watch for smoke, unusual sound, odor, or unexpected indicator lights. De-energize immediately if anything is abnormal.

**Example power-up record**

| Step | Measurement | Expected | Measured | Result |
| --- | --- | --- | --- | --- |
| Incoming supply | L1-L2-L3 line voltage | 400 V ± 10% | 402 / 401 / 403 V | Pass |
| Phase sequence | L1-L2-L3 | Clockwise | Clockwise | Pass |
| Control transformer secondary | AC | 230 V ± 5% | 231 V | Pass |
| 24 VDC supply output | DC | 24.0 V ± 0.5 V | 24.1 V | Pass |
| 24 VDC bus under load | DC | Above 23.0 V | 23.9 V | Pass |
| PLC CPU status | LEDs | RUN or STOP, no fault | STOP, no fault | Pass |

---

### Stage 5: Functional Testing

#### Test Setup

A bench FAT usually uses simulators for field devices, because the real machine is not present:

- **Switch and button boxes** to simulate discrete inputs.
- **Loop calibrators and signal simulators** for 4-20 mA, 0-10 V, thermocouple, and RTD inputs.
- **Lamp or LED load boards** and dummy loads for discrete outputs.
- **Motor simulators or unloaded motors** for drive testing, or a drive tested with the motor removed and the parameters checked.
- **Network emulators or real remote I/O** for communication checks.

Anything not tested at the factory (for example, real instrument ranges and actuator travel) must be listed as a **SAT item**.

#### I/O Checkout

The **I/O checkout** (also called point-to-point or loop checking) verifies every I/O point from field terminal to PLC address to HMI or SCADA tag.

| Signal Type | Test Method | Acceptance Criterion |
| --- | --- | --- |
| Discrete input | Operate the simulator switch at the terminal | Correct PLC bit changes state and the HMI tag matches |
| Discrete output | Force or command the output from the PLC | Correct terminal energizes, with correct polarity and voltage |
| Analog input | Inject 4, 8, 12, 16, 20 mA (0%, 25%, 50%, 75%, 100%) | Scaled value matches within the stated tolerance |
| Analog output | Command 0%, 25%, 50%, 75%, 100% | Measured mA or V matches the command within tolerance |
| RTD or thermocouple | Inject simulated temperature | Reading matches within the sensor class tolerance |
| High-speed or counter | Inject pulse frequency or counts | Counts and frequency match |
| Safety input | Operate safety device | Safety relay or safety PLC responds in the expected state |

Check analog tolerance with a simple calculation. For a 4-20 mA input scaled 0 to 100 bar, the expected value at current $I$ is:

$$P = \frac{I - 4}{16} \times 100$$

At 12 mA, $P = 50$ bar. If the acceptance tolerance is ±0.25% of span (±0.25 bar), then a reading between 49.75 and 50.25 bar passes.

**Output**

| Injected Current | Expected Value | Measured Value | Error | Result |
| --- | --- | --- | --- | --- |
| 4.00 mA | 0.00 bar | 0.02 bar | +0.02 | Pass |
| 8.00 mA | 25.00 bar | 25.04 bar | +0.04 | Pass |
| 12.00 mA | 50.00 bar | 50.06 bar | +0.06 | Pass |
| 16.00 mA | 75.00 bar | 75.09 bar | +0.09 | Pass |
| 20.00 mA | 100.00 bar | 100.11 bar | +0.11 | Pass |

#### Automating Result Recording and Pass/Fail Evaluation

Spreadsheet or script-based tools reduce transcription errors in I/O test records. The sketch below evaluates an analog test data set from a CSV file.

```python
import csv

def evaluate_analog(csv_path, span, tol_pct_of_span):
    """CSV columns: tag, injected_mA, measured_eng
    Returns a list of (tag, injected, expected, measured, error, passed)."""
    tol = span * tol_pct_of_span / 100.0
    results = []
    with open(csv_path, newline="") as fh:
        for row in csv.DictReader(fh):
            tag = row["tag"]
            i_ma = float(row["injected_mA"])
            meas = float(row["measured_eng"])
            expected = (i_ma - 4.0) / 16.0 * span
            err = meas - expected
            results.append((tag, i_ma, round(expected, 3), meas,
                            round(err, 3), abs(err) <= tol))
    return results

if __name__ == "__main__":
    # Example: 0-100 bar transmitter, tolerance 0.25% of span
    for r in evaluate_analog("PT101_test.csv", span=100.0, tol_pct_of_span=0.25):
        print(r)
```

The script is a record-keeping aid. The formal acceptance record remains the signed data sheet.

#### PLC and HMI Functional Tests

Test the control logic against the functional specification, not just against the programmer's expectations.

| Test Area | Examples |
| --- | --- |
| Start-up and shutdown sequences | Normal start, normal stop, and controlled shutdown |
| Operating modes | Auto, manual, and maintenance mode, and transitions between them |
| Interlocks and permissives | Each interlock blocks the action it should, and releases when conditions are met |
| Alarms and trips | Each alarm triggers at its setpoint, with the correct priority, message, and acknowledgment behavior |
| Timers, counters, and PID loops | Correct setpoints, scaling, and response, with tuning verified later on the real process |
| Fault handling | Behavior on sensor failure, communication loss, and power loss |
| Power loss and restart | Controlled restart behavior, retentive data preserved, and no unexpected motion on restore |
| HMI | Screen navigation, tag mapping, access levels, alarm list, trends, and recipes |
| Communications | Links to drives, remote I/O, HMI, SCADA, and other PLCs, including loss-of-connection behavior |
| Redundancy | Failover of controllers, supplies, and networks, with bumpless behavior where designed |
| Time and data | Time synchronization, data logging, and backup and restore |

A **cause-and-effect matrix** lists each input condition (cause) and the outputs or actions it must trigger (effect). Test it row by row and tick off each intersection.

#### Drive and Motor Circuit Tests

- Verify drive parameters (motor nameplate data, ramps, limits) against the parameter sheet, and confirm the saved parameter file.
- Test run direction, stop modes, and safe torque off (STO) behavior with the motor uncoupled or unloaded wherever possible.
- Confirm the drive faults and resets work, and that the PLC reads drive status and fault codes.

#### Network and Communication Tests

- Check IP addressing, subnet masks, and device names against the network plan.
- Verify link status lights, and run a cable test or throughput test on critical links.
- Confirm that managed switch configuration (VLANs, port security, disabled unused ports) matches the design.
- Verify that unused ports are disabled and default passwords are changed, as called for by the security plan.

---

### Stage 6: Safety Function and Emergency Stop Validation

Safety circuits require rigorous validation because their purpose is to prevent injury.

| Safety Function | Test |
| --- | --- |
| Emergency stop (E-stop) | Operate each E-stop and verify all hazardous energy sources are removed as designed, and that reset does not restart the machine |
| Safety gate and light curtain | Open or interrupt each device and confirm the safe state and that restart requires deliberate action |
| Two-hand control, enabling devices | Verify correct behavior, including simultaneity timing |
| Safety relay or safety PLC | Check each input, output, and monitoring contact, plus diagnostic indication |
| Safe torque off (STO) | Confirm drive output is disabled, and that the PLC and safety circuit agree on state |
| Fault injection | Introduce wire breaks, short circuits between channels, and welded contacts where feasible, and confirm the safety system detects them as the design claims |
| Response time | Measure stop time where required, and compare with the calculated safety distance or the specification |

- Test each safety device at the **actual installed wiring**, not by forcing signals in software.
- Verify that the safety circuit meets the required performance level (PL) or safety integrity level (SIL), through documentation of the design calculation and the validation tests, per ISO 13849-2 or IEC 62061 and IEC 61508.
- The emergency stop function should work independently of normal PLC program logic if the design requires it. Confirm by testing with the PLC in STOP or faulted state.

Any change to the safety program after validation requires re-validation of the affected functions and a new checksum or signature record.

---

### Stage 7: Thermal and Burn-In Checks

- Operate the panel at representative load for a period (hours, depending on the specification) to expose weak terminations and thermal problems.
- **Infrared thermography** of terminals, breakers, contactors, and drives under load identifies loose connections and unbalanced phases. Compare each termination against similar ones nearby. A termination that is noticeably hotter than its neighbors under the same current warrants re-torquing and re-inspection. Specific temperature-rise limits come from the component standards and manufacturers [Unverified: use manufacturer limits].
- Check that ventilation fans, heat exchangers, or air conditioners operate and that thermostat setpoints are correct.
- Verify any anti-condensation heater operates and is guarded.
- Where the design relies on a thermal calculation, compare internal air temperature measured at the hot spot against the design limit.

---

### Stage 8: Factory Acceptance Test (FAT)

The **FAT** is the formal, often customer-witnessed demonstration that the panel meets the contract specification. A pre-FAT internal test run by the manufacturer should be completed first so the witnessed test is a confirmation rather than a debugging session.

#### FAT Structure

| Phase | Activity |
| --- | --- |
| Opening meeting | Review the scope, safety rules, test procedure, and the punch list process |
| Documentation review | Witnessed check of drawings, BOM, certificates, and calibration records |
| Inspection | Witnessed visual and mechanical inspection |
| Tests | Witnessed execution of the agreed electrical and functional tests |
| Deviation log | Each failed or disputed item recorded with a unique number, severity, and owner |
| Closing meeting | Review results, punch list, and conditions for release |
| Signatures | Acceptance by manufacturer and customer, with conditional release if agreed |

#### Punch List Categories

| Category | Meaning | Typical Action |
| --- | --- | --- |
| A: Critical | Safety hazard or the panel cannot function | Must be fixed and re-tested before shipping |
| B: Major | Functionality or compliance issue that blocks full acceptance | Fix before shipping, or agree a documented plan |
| C: Minor | Cosmetic or non-functional item | Fix when practical, and verify at SAT |

The category scheme is a common practice, and exact definitions come from the contract.

Any change made during or after FAT (a wiring correction, a software revision) requires re-testing of the affected area and an updated revision of the drawings, program, and documents. A regression test on related functions confirms the change did not break something else.

---

### Test Record Keeping

#### Record Contents

A test record should contain enough information that another engineer could repeat and verify it.

| Field | Example |
| --- | --- |
| Panel identification | Project number, panel tag, serial number |
| Document revisions | Schematic revision, program version, firmware version |
| Test identification | Test name, step number, procedure reference |
| Instrument | Make, model, serial number, calibration due date |
| Settings | Test voltage, test current, duration |
| Measured value | Numeric result with unit |
| Acceptance criterion | Limit or expected value |
| Result | Pass or fail |
| Tester and witness | Name, signature, date |
| Deviations | Corrective action and re-test reference |

#### Example Test Record Template

```markdown
# Panel Test Record

Project: ______  Panel tag: ______  Serial no.: ______
Schematic rev.: ___  PLC program ver.: ___  HMI ver.: ___
Tester: ______  Witness: ______  Date: ______

| Step | Test | Criterion | Instrument (ID / cal due) | Result | Pass/Fail | Initials |
|------|------|-----------|---------------------------|--------|-----------|----------|
| 1.1  | Drawing revision check | Matches release | n/a | ___ | ___ | ___ |
| 3.1  | Protective bonding | per standard | ___ / ___ | ___ mΩ | ___ | ___ |
| 3.3  | Insulation resistance | ≥ 1 MΩ at 500 V DC | ___ / ___ | ___ MΩ | ___ | ___ |
| 4.2  | Phase sequence | L1-L2-L3 | ___ / ___ | ___ | ___ | ___ |
| 5.1  | DI checkout | 100% points | n/a | ___/___ | ___ | ___ |
| 6.1  | E-stop validation | Safe state, no auto restart | n/a | ___ | ___ | ___ |

Deviations / punch list: ____________________________________________
Disposition:  [ ] Released   [ ] Released with conditions   [ ] Rejected
Signatures: Manufacturer ______  Customer ______
```

#### Retention and Traceability

- Keep records for the period required by contract, quality system, or regulation, which is commonly the life of the equipment or many years.
- Store signed copies with the as-built drawings and the verified program backup.
- Record the program checksum or hash, so any unauthorized change can be detected later. For example, a SHA-256 hash of the exported project file can be recorded and verified on site:

```bash
sha256sum PLC_Project_v1.4.zap > PLC_Project_v1.4.zap.sha256
sha256sum -c PLC_Project_v1.4.zap.sha256
```

---

### Final Documentation and Handover Package

Before shipping, assemble the documents the customer and installer need.

| Item | Content |
| --- | --- |
| As-built drawings | Schematic, layout, wire list, terminal plan, and I/O list at the final revision |
| Bill of materials | With manufacturers, part numbers, and ratings |
| Software package | Verified PLC program, HMI project, drive parameter files, network and device configurations, and backups with hashes |
| Test reports | Signed inspection, electrical test, FAT, and safety validation records |
| Certificates | Calibration certificates, component certificates, and conformity or listing documentation |
| Manuals | Device manuals, panel operation and maintenance manual |
| Spare parts list | Recommended spares with part numbers |
| Settings schedule | Breaker, overload, drive, and instrument settings |
| Security information | Network layout, IP plan, and a credentials handover procedure through a secure channel (not on the drawings) |
| Open items | Remaining punch list and SAT items |

Default passwords should be changed and credentials transferred to the owner through a controlled process, as part of the security plan.

---

### Packing, Labeling, and Shipping Preparation

Good testing is wasted if the panel is damaged in transit.

- **Secure internal components:** tie down or immobilize heavy items, remove or secure loose parts, and protect delicate devices such as HMI screens and displays.
- **Protect against moisture:** place desiccant or vapor-corrosion-inhibitor material inside the enclosure, close and seal all openings, and wrap the panel in moisture-barrier film where the route includes humid or marine conditions.
- **Protect against shock and vibration:** use shock-absorbing blocking, a crate or pallet suited to the weight, and lifting points rated for the load. Mark the center of gravity, and consider shock indicators and tilt indicators.
- **Disconnect batteries and sensitive components** if the manufacturer recommends, and note them on the checklist so the installer restores them.
- **Install shipping braces** for transformers, drives, and floor-standing sections as needed.
- **Mark the packaging:** panel tag, project, orientation arrows, weight, "fragile", and handling instructions.
- **Attach the documents:** include a copy of the documentation package in a protective envelope, with the master set sent separately or electronically.
- **Photograph the panel** before closing the crate (interior, exterior, and nameplates), as evidence of condition and as a record of the shipped configuration.
- **Complete export paperwork** where relevant: packing list, certificate of origin, and any hazardous-goods declaration for batteries.
- **Confirm the transport conditions:** temperature limits, humidity, stacking, and crating that fit the transport mode.

---

### Common Defects Found During Pre-Shipment Testing

| Defect | Typical Cause | Detection Stage |
| --- | --- | --- |
| Loose terminal | Under-torqued screw, wire not fully inserted | Torque check, thermography |
| Wrong wire connection | Drawing or wiring error | Continuity and I/O checkout |
| Cross-wired or swapped I/O | Terminal misplacement | I/O checkout |
| Low insulation resistance | Nicked insulation, metal chip, moisture | Insulation test |
| Missing or broken PE bond | Paint under bonding point, missing strap | Bonding continuity test |
| Wrong breaker or overload setting | Settings not applied or misread | Document and setting verification |
| Reversed phase sequence | Wiring order error | Phase rotation test |
| Incorrect I/O scaling | Wrong range in program | Analog checkout |
| Interlock logic gap | Logic not matched to the specification | Cause-and-effect test |
| E-stop or safety function not as designed | Wiring or configuration error | Safety validation |
| Wrong firmware or program version | Version control lapse | Software verification |
| Mislabeling | Label not updated after change | Visual inspection |
| Damaged component | Handling or ESD | Visual and functional tests |
| Communication fault | Wrong IP or address, bad cable | Network test |

---

### Quality Management Practices

- **Use checklists and signed data sheets** for each stage, so no step depends on memory.
- **Apply a hold-point system:** certain stages (for example, before first energization and before shipping) cannot proceed until a qualified person signs off.
- **Separate roles** where possible: the person who built the panel is not the only person who inspects it.
- **Log nonconformances and root causes**, and feed the findings back to engineering and the shop floor, so repeated defects are designed out.
- **Control revisions:** only released documents and software enter the test.
- **Calibration discipline:** track instruments, and quarantine anything out of date.
- **Re-test after rework:** every repair requires re-testing the affected circuit and any circuit that could be influenced by the change.
- **Metrics:** track first-pass yield, defects per panel, and time to close punch items for continuous improvement.

---

### Common Pitfalls

- **Energizing before electrical safety tests:** a wiring fault turns into a damaged component or a safety event.
- **Applying megger or hi-pot voltage to electronics:** this destroys modules, power supplies, and surge devices that were not disconnected.
- **Forgetting to restore disconnected devices:** SPDs, links, and fuses left removed after testing leave the panel unprotected or non-functional.
- **Testing against the program rather than the specification:** the logic passes its own test while still not matching customer requirements.
- **Forcing I/O in software and calling it a test:** this does not prove field wiring.
- **Skipping the safety validation:** assuming a certified safety relay makes the circuit correct, without testing the installed wiring and configuration.
- **Unrecorded or unsigned tests:** no proof the test occurred, so it may be repeated at the customer's request.
- **Using uncalibrated instruments:** results are not defensible.
- **Changing software after FAT without re-testing:** the delivered version differs from the tested one.
- **Poor version control:** wrong program, firmware, or drawing revision shipped.
- **Ignoring a "minor" punch item that affects safety or compliance.**
- **Inadequate packing:** damage in transit negates the test, and devices fail on arrival.
- **Leaving default credentials and open ports:** security weaknesses ship with the panel.
- **Not listing untested items:** things the factory could not test must be explicitly passed to the SAT plan.

---

### Pre-Shipment Release Checklist

| Item | Verified |
| --- | --- |
| Drawings, BOM, and nameplate agree with the build |  |
| Visual and mechanical inspection complete, with no open critical items |  |
| Terminal torque and wiring checks complete |  |
| Protective bonding continuity test passed and recorded |  |
| Continuity and insulation tests passed, and disconnected devices restored |  |
| Dielectric test passed, or documented as not required by the applicable standard |  |
| Controlled power-up completed, with supply and phase sequence verified |  |
| 100% of I/O points checked and recorded |  |
| PLC, HMI, drive, and network functions tested against the specification |  |
| Safety functions and E-stops validated on installed wiring |  |
| Redundancy and failover tested where applicable |  |
| Thermal behavior acceptable under load |  |
| FAT completed and signed, punch list dispositioned |  |
| Final program, parameters, and backups stored with hashes |  |
| Default credentials changed, and unused ports disabled |  |
| As-built drawings and handover package complete |  |
| Packing, protection, labeling, and documents attached |  |
| SAT items and open items listed and communicated |  |

---

**Conclusion**

Pre-shipment inspection and testing turn a built panel into a verified, documented, and accepted product. Verification progresses from documentation and visual inspection through de-energized electrical tests (protective bonding, continuity, insulation, and dielectric withstand), controlled energization, and full functional testing of I/O, logic, networks, and safety functions, ending with a formal FAT and a complete handover package. Safe sequencing, calibrated instruments, written procedures, signed records, and strict version control make the results trustworthy. Because test methods, voltages, and limits differ by standard, edition, and certification scheme, every project should anchor its test plan to the specific standards and customer specifications that apply, and carry any untested items forward explicitly to site acceptance testing.

**Related Topics**

- Site Acceptance Testing (SAT) and commissioning procedures
- Factory Acceptance Test procedure writing and cause-and-effect matrices
- Protective bonding, grounding, and insulation testing methods
- UL 508A production-line tests and panel certification
- IEC 60204-1 and NFPA 79 verification requirements
- Safety function validation (ISO 13849-2, IEC 62061, IEC 61508)
- Infrared thermography for electrical panels
- Software version control, backup, and change management for PLC projects
- Calibration management and measurement traceability
- Shipping, packaging, and installation planning for control panels