## Factory Acceptance Testing

### Definition and Purpose

**Factory Acceptance Testing (FAT)** is a formal, documented verification, performed at the supplier's facility (the system integrator, panel builder, or OEM) before shipment. It confirms that a PLC-based automation system meets the contractual, functional, and quality requirements. The system under test usually includes the control panel hardware, PLC program, HMI/SCADA, network configuration, instrumentation interfaces, and documentation. The customer or the customer's representative typically witnesses the test, and a successful FAT results in a signed acceptance record and release for shipment.

The purposes of FAT are:

- **Find defects where they are cheapest to fix.** Correcting logic, wiring, or configuration errors on a workshop bench costs far less than correcting them on an installed plant with production pressure.
- **Demonstrate conformance** to the user requirement specification, functional design specification, and I/O list, with objective evidence.
- **Reduce site commissioning time and risk**, so the site acceptance test and start-up concentrate on field integration instead of basic program defects.
- **Establish a software and configuration baseline** that is recorded and carried into site work.
- **Create contractual and regulatory evidence** that supports payment milestones, warranty positions, and validation records.

> Practices, templates, and acceptance thresholds vary by industry, contract, and vendor tooling. Treat the numeric values in this material as examples and confirm them against the project specification, the applicable standards, and the vendor documentation.

### Where FAT Fits Among Related Activities

| Activity | Location | Environment | Typical objective |
| --- | --- | --- | --- |
| Unit and module testing | Developer workstation | Soft PLC or IDE | Verify individual blocks against design |
| Pre-FAT (internal dry run) | Supplier workshop | Real panel and simulated field | Find and fix defects before the customer arrives |
| **FAT** | Supplier workshop | Real panel, simulated field and process | Formal, witnessed proof of conformance before shipment |
| Site Integration Test (SIT) | Site or integration facility | Multiple systems connected | Verify interfaces between systems |
| Site Acceptance Test (SAT) | Installed plant | Real field devices, real process wiring | Verify the system as installed, with the real field and utilities |
| Commissioning and start-up | Installed plant | Real process, often with product | Tune, optimize, and hand over to operations |
| Qualification (IQ/OQ/PQ) | Installed plant, regulated industries | Real process | Documented evidence of correct installation, operation, and performance |
| Virtual commissioning | Engineering office | Simulated machine or plant model | Validate control logic against a model before hardware exists |

**Virtual commissioning** runs the control program against a simulated plant model. It complements FAT but does not replace it, because FAT also covers physical hardware, wiring, and the delivered documentation. The international standard **IEC 62381** addresses FAT, SAT, and SIT for automation systems in the process industry. **IEC 62382** addresses electrical and instrumentation loop checks. Confirm the current edition and applicability for your project.

### Roles and Responsibilities

| Role | Responsibility during FAT |
| --- | --- |
| Customer representative (witness) | Approves the FAT protocol, witnesses tests, accepts or rejects results, signs off |
| Supplier project manager | Owns schedule, entry and exit criteria, deviation closure |
| Supplier test lead | Runs the test sessions, keeps the test log, controls the configuration baseline |
| Control engineer or programmer | Operates the system under test, implements fixes under change control |
| Electrical or panel engineer | Supports hardware and power tests, inspects wiring |
| Quality assurance | Verifies calibration records, document control, and traceability |
| Safety engineer | Witnesses and approves safety function tests where applicable |
| Third-party inspector (optional) | Independent verification for regulated or high-integrity systems |
| Cybersecurity or IT representative | Verifies hardening, accounts, and network configuration where specified |

### FAT Lifecycle

(svg_diagram) The following figure shows the standard phases from planning to shipment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="100%" role="img" aria-label="FAT lifecycle (svg_diagram)">
<title>Factory Acceptance Test Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="900" height="230" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Factory Acceptance Test Lifecycle (svg_diagram)</text>
<rect x="10" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="65" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">1. Plan</text>
<text x="65" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">scope, schedule</text>
<rect x="138" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="193" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">2. Prepare</text>
<text x="193" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">protocols, bench</text>
<rect x="266" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="321" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">3. Pre-FAT</text>
<text x="321" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">internal dry run</text>
<rect x="394" y="60" width="110" height="70" rx="6" fill="#fff8e1" stroke="#b28704" />
<text x="449" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">4. Formal FAT</text>
<text x="449" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">witnessed tests</text>
<rect x="522" y="60" width="110" height="70" rx="6" fill="#fff8e1" stroke="#b28704" />
<text x="577" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">5. Close-out</text>
<text x="577" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">deviations, retest</text>
<rect x="650" y="60" width="110" height="70" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="705" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">6. Release</text>
<text x="705" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">certificate, backup</text>
<rect x="778" y="60" width="110" height="70" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="833" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">7. Ship</text>
<text x="833" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">handover to SAT</text>
<line x1="120" y1="95" x2="136" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<line x1="248" y1="95" x2="264" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<line x1="376" y1="95" x2="392" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<line x1="504" y1="95" x2="520" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<line x1="632" y1="95" x2="648" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<line x1="760" y1="95" x2="776" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<path d="M577,130 L577,150 L449,150 L449,132" fill="none" stroke="#333333" stroke-width="1.5" marker-end="url(#arrFat)" />
<text x="513" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">retest on failure</text>
<rect x="266" y="182" width="622" height="34" rx="6" fill="#f3f3f3" stroke="#888888" stroke-dasharray="5,3" />
<text x="577" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Change control and configuration baseline apply from the Pre-FAT freeze onward</text>
</svg>

The following flowchart shows how a single failed test step is classified, fixed, and closed.

```mermaid
flowchart TD
    A["Test step executed"] --> B{"Actual equals expected?"}
    B -->|"Yes"| C["Record PASS, witness initials"]
    B -->|"No"| D["Record FAIL and raise deviation"]
    D --> E{"Classify severity"}
    E -->|"Category A critical"| F["Must be fixed before FAT can close"]
    E -->|"Category B major"| G["Fix before shipment or agree a formal concession"]
    E -->|"Category C minor"| H["Add to punch list with owner and due date"]
    F --> I["Implement fix under change control"]
    G --> I
    I --> J["Impact analysis, retest failed step and affected tests"]
    J --> K{"Retest passed?"}
    K -->|"Yes"| L["Close deviation, update baseline and checksums"]
    K -->|"No"| I
    C --> N["Next step"]
    H --> N
    L --> N
```

### Entry and Exit Criteria

**Entry criteria (test readiness review).** FAT should not start until these are satisfied:

| Item | Verification |
| --- | --- |
| Software complete and frozen | Version identifier, checksum, and backup recorded |
| Code and configuration reviewed | Review records exist |
| Internal pre-FAT completed | Pre-FAT report shows no open critical defects |
| Hardware assembled and inspected | Panel build inspection completed |
| FAT protocol approved by the customer | Signed revision, under document control |
| Test equipment calibrated | Calibration certificates valid for the test dates |
| Requirements traceability prepared | Each requirement maps to at least one test |
| Attendees and schedule confirmed | Witness invitations issued with agreed notice |
| Safety briefing and permits arranged | Work on energized equipment follows site rules |

**Exit criteria.**

- All planned tests executed with results recorded and witnessed.
- No open Category A deviations, and every Category B deviation closed or covered by a signed concession.
- Every open item recorded with an owner and due date.
- Final software, configuration, and HMI/SCADA backups taken, with checksums recorded.
- Documentation redlined and updated to as-tested status.
- FAT report and certificate signed by both parties.

### FAT Documentation Package

| Document | Content |
| --- | --- |
| FAT plan | Scope, objectives, schedule, roles, entry and exit criteria, deviation process |
| FAT protocol (test procedures) | Test cases with preconditions, steps, expected results, acceptance criteria, signature fields |
| Requirements traceability matrix | Requirement to test case to result |
| I/O list and loop check sheets | Every physical and communication signal with test points and tolerances |
| Cause and effect matrix | Interlock and trip logic expressed as causes and effects |
| Configuration baseline record | Software versions, firmware versions, IP address plan, checksums |
| Test log | Chronological record of what was done and observed |
| Deviation and punch list | Each failure with category, owner, status, resolution evidence |
| Concession record | Formally accepted departures from specification with justification |
| FAT report and certificate | Summary, statistics, open items, acceptance statement |
| As-tested documentation | Drawings, manuals, backups updated to reflect what was tested |

### Test Bench Architecture

(svg_diagram) The following figure shows a typical FAT bench for a PLC control panel.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" width="100%" role="img" aria-label="FAT test bench architecture (svg_diagram)">
<title>FAT Test Bench Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="350" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">FAT Test Bench Architecture (svg_diagram)</text>
<rect x="350" y="50" width="200" height="60" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="450" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">HMI and SCADA</text>
<text x="450" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">operator screens, alarms</text>
<rect x="350" y="130" width="200" height="100" rx="6" fill="#fff8e1" stroke="#b28704" />
<text x="450" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">System Under Test</text>
<text x="450" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">control panel, PLC CPU,</text>
<text x="450" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I/O modules, network gear</text>
<rect x="40" y="130" width="200" height="100" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="140" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Field I/O Simulation</text>
<text x="140" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">switch and pot boxes,</text>
<text x="140" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">loop calibrators, simulator</text>
<rect x="660" y="130" width="200" height="100" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="760" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Engineering Station</text>
<text x="760" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">programming software,</text>
<text x="760" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">diagnostics, backups</text>
<rect x="40" y="270" width="200" height="60" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="140" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Plant Model PC</text>
<text x="140" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">process and machine model</text>
<rect x="350" y="270" width="200" height="60" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="450" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Witness Table</text>
<text x="450" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">protocol, test log, deviations</text>
<line x1="450" y1="110" x2="450" y2="128" stroke="#333333" stroke-width="1.5" marker-end="url(#arrBench)" />
<text x="460" y="124" font-family="Arial, sans-serif" font-size="10" fill="#111111">HMI network</text>
<line x1="240" y1="180" x2="348" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#arrBench)" />
<text x="294" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">wired I/O</text>
<text x="294" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">4-20 mA, 24 V DC</text>
<line x1="552" y1="180" x2="658" y2="180" stroke="#333333" stroke-width="1.5" marker-end="url(#arrBench)" />
<text x="605" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">program and</text>
<text x="605" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">diagnostics</text>
<line x1="140" y1="230" x2="140" y2="268" stroke="#333333" stroke-width="1.5" marker-end="url(#arrBench)" />
<text x="150" y="254" font-family="Arial, sans-serif" font-size="10" fill="#111111">process model</text>
<line x1="450" y1="230" x2="450" y2="268" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arrBench)" />
<text x="460" y="254" font-family="Arial, sans-serif" font-size="10" fill="#111111">observe and record</text>
</svg>

**Environment principles.**

- **Use the real panel and the real PLC hardware.** FAT exists partly to prove the delivered hardware, so a soft PLC alone is insufficient for acceptance, although it is useful for pre-FAT.
- **Simulate the field, not the controller.** Field devices (valves, motors, transmitters, drives) are replaced by switch boxes, loop calibrators, simulator modules, or a plant model.
- **Wire simulation at the terminals where practical.** Injecting signals at field terminals tests the real input and output modules, wiring, and scaling, whereas injecting them in software bypasses these.
- **Use real third-party devices when feasible.** Drives, instruments, or skids with their own controllers can be connected to prove protocol integration. Otherwise, protocol simulators or emulators stand in, with the limits of the substitution recorded.

### Test Categories

| Category | Typical content | Method |
| --- | --- | --- |
| Visual and mechanical inspection | Enclosure, labeling, cable dressing, terminal tightness, nameplates, drawings versus build | Checklist |
| Electrical verification | Protective bonding continuity, insulation resistance, supply voltages, power-up sequence | Instruments, per standard |
| Hardware and configuration verification | Part numbers, firmware revisions, rack layout, IP addresses, module parameters | Compare to bill of materials and configuration drawings |
| I/O checkout and loop checks | Every digital and analog point, scaling, ranges, alarms | Signal injection at terminals |
| Communications | Fieldbus devices online, third-party links, diagnostics, network loss, redundancy | Cable pulls, device power-off |
| Functional logic | Modes, sequences, permissives, interlocks, setpoint limits, recipes | Scripted scenarios |
| Alarms and events | Priority, text, delay, acknowledge, return to normal, suppression | Triggered conditions |
| HMI and SCADA | Navigation, tag binding, trends, user levels, reports, audit trail | Operator walk-through |
| Safety functions | Trips, shutdown logic, response time, bypass handling, diagnostics | Procedure per safety plan |
| Power failure and restart | Retentive data, restart behavior, UPS, watchdog | Power cycling |
| Performance | Scan time, response time, communication load | Measurement |
| Cybersecurity | Account policy, default credentials removed, open ports, removable media rules, backup and restore | Checklist and tools, per project requirements |
| Documentation and backups | As-built drawings, manuals, software archives | Document review |

### Electrical and Hardware Verification

**Visual and build inspection.**

- Panel layout and component part numbers match the drawings and bill of materials.
- Wire numbers and terminal labels match the schematics, and ferrules and terminations are secure.
- Shielding and grounding follow the specification, including the segregation of power and signal wiring.
- Nameplates, warning labels, and device tags are present and correct.

**Electrical tests.** Typical project specifications reference a machine electrical safety standard such as IEC 60204-1 (clause on verification) or NFPA 79, together with local regulations. Check the applicable edition and limits.

| Test | Purpose | Practical precaution |
| --- | --- | --- |
| Protective bonding continuity | Confirm exposed conductive parts are bonded to the protective earth | Use a low-resistance tester at the specified current and record readings |
| Insulation resistance | Detect insulation damage and wiring faults | Disconnect or isolate electronic modules, surge protection, and drives before applying test voltage, as the test voltage can damage them; a common acceptance value for power circuits is 1 MΩ at 500 V DC, to be confirmed against the standard |
| Voltage withstand (where required) | Prove dielectric strength | Normally a type-test or manufacturing test that follows manufacturer instructions |
| Power-up and supply verification | Confirm supply voltages, polarity, and sequence | Energize in stages, with an observer at the disconnect |
| Functional check of protective devices | Confirm trip and reset behavior of breakers and overloads | Follow lock-out and tag-out rules |

**Configuration verification.** A hardware configuration check compares the installed modules to the project: order numbers, firmware revisions, slot positions, network addresses, and parameter settings. Any firmware or hardware difference from the specification is recorded. A mismatch can invalidate earlier software tests.

### I/O Checkout and Loop Checks

Every I/O point is tested from the field-side terminal through the module and program to the HMI or its downstream destination. For outputs, the test runs in reverse: command from the program or HMI, measured at the output terminal.

**Digital points.**

| Check | Pass condition |
| --- | --- |
| Input state | Opening and closing the simulated contact changes the correct tag and HMI indication |
| Signal polarity and fail-safe sense | Wire-break, de-energized, and failed conditions produce the specified state |
| Output state | Commanding the output energizes the correct terminal and no other |
| Tag identity | Tag name, description, and address agree with the I/O list |

**Analog points.** A loop calibrator injects a known current at the input terminals, typically at 0, 25, 50, 75, and 100 percent of span for a 4–20 mA signal. The engineering value shown in the PLC and HMI is compared to the expected value.

For a linear 4–20 mA input with engineering range $EU_{min}$ to $EU_{max}$:

$$EU_{exp} = EU_{min} + \frac{I - 4}{16}\,\left(EU_{max} - EU_{min}\right)$$

where $I$ is the injected current in mA. The error as a percentage of span is:

$$e_{\%span} = \frac{EU_{read} - EU_{exp}}{EU_{max} - EU_{min}} \times 100$$

For module-level raw-count checks, a module that maps 4–20 mA to a count range $N_{max}$ (for example 27648 on many Siemens analog input modules; other vendors differ) gives an expected raw value of:

$$N_{exp} = \frac{I - 4}{16}\,N_{max}$$

When the accuracy of a complete measurement chain is considered, independent error contributions are often combined by root-sum-square:

$$e_{total} = \sqrt{e_1^2 + e_2^2 + \dots + e_n^2}$$

Acceptance tolerances (for example 0.25 percent of span for the control-system portion of a loop) are project-specific [Inference: the example value is illustrative and not a standard].

**Additional analog checks.**

- **Under-range and over-range behavior**: for example, a signal below 3.8 mA should raise a wire-break or under-range diagnostic, with thresholds taken from the module and specification.
- **Alarm thresholds**: inject values just above and just below each high and low alarm limit, including deadband and delay behavior.
- **Analog outputs**: command 0, 25, 50, 75, and 100 percent and measure the output current at the terminals.
- **Engineering unit and range checks**: units, decimal places, and ranges match the instrument data sheet.

**Example**

A script that generates expected values for a loop check sheet and evaluates measured results:

```python
from dataclasses import dataclass

TEST_MA = (4.0, 8.0, 12.0, 16.0, 20.0)

@dataclass(frozen=True)
class AnalogPoint:
    tag: str
    eu_min: float
    eu_max: float
    unit: str
    tol_pct_span: float

def expected_eu(p: AnalogPoint, ma: float) -> float:
    return p.eu_min + (ma - 4.0) / 16.0 * (p.eu_max - p.eu_min)

def error_pct_span(p: AnalogPoint, ma: float, measured: float) -> float:
    return (measured - expected_eu(p, ma)) / (p.eu_max - p.eu_min) * 100.0

def print_sheet(p: AnalogPoint, readings):
    print(f"{p.tag}  range {p.eu_min} to {p.eu_max} {p.unit}  tolerance ±{p.tol_pct_span}% span")
    print(f"{'mA':>6} {'expected':>10} {'measured':>10} {'err %span':>10}  result")
    for ma, meas in zip(TEST_MA, readings):
        err = error_pct_span(p, ma, meas)
        verdict = "PASS" if abs(err) <= p.tol_pct_span else "FAIL"
        print(f"{ma:6.1f} {expected_eu(p, ma):10.2f} {meas:10.2f} {err:10.3f}  {verdict}")
    print()

lt101 = AnalogPoint("LT-101", 0.0, 10.0, "m", 0.25)
tt205 = AnalogPoint("TT-205", -50.0, 150.0, "degC", 0.25)

print_sheet(lt101, [0.00, 2.50, 5.01, 7.50, 10.00])
print_sheet(tt205, [-50.1, 0.1, 50.8, 100.2, 150.0])
```

**Output**



```
LT-101  range 0.0 to 10.0 m  tolerance ±0.25% span
    mA   expected   measured  err %span  result
   4.0       0.00       0.00      0.000  PASS
   8.0       2.50       2.50      0.000  PASS
  12.0       5.00       5.01      0.100  PASS
  16.0       7.50       7.50      0.000  PASS
  20.0      10.00      10.00      0.000  PASS

TT-205  range -50.0 to 150.0 degC  tolerance ±0.25% span
    mA   expected   measured  err %span  result
   4.0     -50.00     -50.10     -0.050  PASS
   8.0       0.00       0.10      0.050  PASS
  12.0      50.00      50.80      0.400  FAIL
  16.0     100.00     100.20      0.100  PASS
  20.0     150.00     150.00      0.000  PASS
```

The failing 12 mA point on TT-205 becomes a deviation. A single-point failure in the middle of the range often indicates a non-linear conversion, a wrong linearization table, or a faulty calibrator reading, so the test lead should check the injection equipment before raising a software defect.

### Functional Testing

**Test case structure.** Each functional test is a self-contained procedure:

| Field | Purpose |
| --- | --- |
| Test ID and title | Stable identifier, for example TC-FUN-014 |
| Requirement reference | Link to the specification clause |
| Objective | What is being demonstrated |
| Preconditions | Mode, simulated plant state, signal states, user level |
| Steps | Numbered actions, each with an expected result |
| Acceptance criteria | Objective pass and fail rules, including tolerances and times |
| Actual result and evidence | Observed values, screenshots, trend captures |
| Result | Pass, Fail, or Not Applicable with justification |
| Signatures | Tester, witness, date and time |
| Deviation reference | If failed |

**Example**

| Step | Action | Expected result | Actual | Result |
| --- | --- | --- | --- | --- |
| 1 | Place pump P-101 in Auto, P-102 in Auto, P-101 selected duty | HMI shows P-101 duty, P-102 standby |  |  |
| 2 | Start the sequence with simulated level above start level | P-101 starts, run feedback is received within 3 s |  |  |
| 3 | Remove the P-101 run feedback signal at the simulator | Alarm "P-101 Failed to Run" appears after the configured delay and P-101 command drops |  |  |
| 4 | Observe standby behavior | P-102 starts automatically and the HMI shows the duty swap |  |  |
| 5 | Acknowledge the alarm and restore the P-101 feedback | Alarm clears when acknowledged and healthy, P-101 remains standby |  |  |

**Coverage techniques for functional tests.**

- **Cause and effect coverage**: every cause in the matrix is triggered, and every associated effect is confirmed, as well as the absence of effects that should not occur.
- **Sequence coverage**: every state and every transition of a sequence is exercised, including abort, hold, restart, and illegal command paths.
- **Mode coverage**: Auto, Manual, Local, Maintenance, and Simulation modes each tested where they alter behavior.
- **Boundary coverage**: setpoint and limit values at, just inside, and just outside permitted ranges.
- **Fault coverage**: instrument failure, device trip, communication loss, and power loss.
- **Negative testing**: invalid operator commands, out-of-sequence requests, and conflicting inputs are rejected safely.

**Cause and effect example.**

| Cause | Tag | Effect on P-101 | Effect on V-210 | Effect on alarms |
| --- | --- | --- | --- | --- |
| Low-low level | LSLL-101 | Trip and inhibit | No action | Critical alarm |
| Discharge pressure high-high | PSHH-102 | Trip | Close | Critical alarm |
| Emergency stop pressed | ESTOP-01 | Trip | Close | Critical alarm |
| Motor overload | OL-101 | Trip | No action | Major alarm |

Each row yields at least two tests: one where the cause occurs (every effect observed) and one where the cause is healthy (no unintended effect). Complex permissive logic is tested with a decision table so every combination of conditions is covered.

### Simulation Techniques Used During FAT

| Technique | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Hardwired switches and potentiometers | Manual switch panels and signal sources on terminals | Simple, reliable, tests real I/O | Manual and slow for large systems |
| Loop calibrators and signal generators | Precise mA, V, RTD, and thermocouple injection | Accurate analog checks | One channel at a time |
| Simulator I/O modules or marshalling simulators | Dedicated simulation hardware driven by a PC | Automated, high point count | Cost and setup effort |
| Soft simulation within the PLC | Simulation program replaces field responses in software | Fast, scriptable, flexible | Does not exercise real I/O modules or wiring |
| Plant or machine model on a PC | Dynamic model closes the loop with PLC outputs | Realistic process behavior | Model fidelity must be documented |
| Third-party device emulation | Software emulation of protocol endpoints | Tests interfaces when devices are unavailable | May not reproduce device timing or error handling |

**Example**

A structured text simulation block for an on/off valve with travel time and a failure-injection input:

```iecst
FUNCTION_BLOCK FB_ValveSim
VAR_INPUT
    bOpenCmd     : BOOL;
    bCloseCmd    : BOOL;
    tTravel      : TIME := T#5S;
    bFaultNoMove : BOOL;            // injects a stuck-valve condition
END_VAR
VAR_OUTPUT
    bOpenLS   : BOOL;
    bClosedLS : BOOL := TRUE;       // starts closed
END_VAR
VAR
    tonOpen  : TON;
    tonClose : TON;
END_VAR

tonOpen(IN  := bOpenCmd  AND NOT bCloseCmd AND NOT bFaultNoMove, PT := tTravel);
tonClose(IN := bCloseCmd AND NOT bOpenCmd  AND NOT bFaultNoMove, PT := tTravel);

IF NOT bFaultNoMove THEN
    IF bOpenCmd AND NOT bCloseCmd THEN
        bClosedLS := FALSE;         // leaves the closed position immediately
    END_IF
    IF bCloseCmd AND NOT bOpenCmd THEN
        bOpenLS := FALSE;
    END_IF
    IF tonOpen.Q THEN
        bOpenLS := TRUE;            // reaches open after the travel time
    END_IF
    IF tonClose.Q THEN
        bClosedLS := TRUE;
    END_IF
END_IF
```

Usage at the signal mapping layer:

```iecst
IF GVL_FAT.bSimMode THEN
    fbSimV210(bOpenCmd  := V210.bOpenOut,
              bCloseCmd := V210.bCloseOut,
              bFaultNoMove := GVL_FAT.bInjectV210Stuck);
    V210.bOpenLS_In   := fbSimV210.bOpenLS;
    V210.bClosedLS_In := fbSimV210.bClosedLS;
ELSE
    V210.bOpenLS_In   := DI_V210_Open;
    V210.bClosedLS_In := DI_V210_Closed;
END_IF
```

**Simulation governance.** Simulation code changes the behavior of the delivered controller, so it is itself a risk.

- Keep simulation logic in a separate program, library, or project variant that is excluded from the release build, rather than relying on a runtime flag alone.
- Record whether each test was run with simulated or real signals.
- Verify before shipment that simulation hooks, forced values, and test tags are removed or inert, and that the shipped checksum matches the approved release.
- Do not leave forced I/O active at any time during a formal test unless the protocol explicitly calls for it and the force is documented and removed afterward.

### Communications and Redundancy Tests

| Test | Method | Expected behavior |
| --- | --- | --- |
| Device online status | Power up all networked devices | Every device reports healthy in PLC diagnostics and the HMI |
| Address plan verification | Compare actual addresses with the plan | No conflicts, all in the specified ranges |
| Cable removal at devices | Unplug a fieldbus or Ethernet cable | Specified alarm, fail-safe or hold-last-value behavior, and recovery on reconnect |
| Device power loss | Remove device power | Diagnostic alarm and defined control response |
| Controller or network redundancy | Force failover (power off primary, remove a ring cable) | Bumpless switchover within the specified time, no spurious outputs |
| Third-party link | Exchange all specified data points with the external system or emulator | Data types, scaling, and byte order are correct, with specified loss-of-communication handling |
| Time synchronization | Verify clock source | Time stamps are consistent among controller, HMI, and historian |
| Network load | Observe communication statistics under maximum activity | Within the specified utilization limits |

### HMI and SCADA Tests

- **Navigation and layout**: all screens reachable and consistent with the approved design.
- **Tag binding**: every displayed value and every command maps to the correct PLC tag, verified through both read and write.
- **Alarms**: priority, text, area filtering, shelving, acknowledgment, and return-to-normal behavior.
- **Trends and history**: configured pens, scaling, and data retention.
- **Security**: user groups, permission levels, automatic log-off, and audit trail of operator actions and configuration changes.
- **Reports and recipes**: generation, download, upload, range checks.
- **Redundant servers and clients** (where used): failover and resynchronization.

### Safety Function Testing

For safety instrumented systems and machine safety functions, FAT is part of the verification and validation process defined by the safety plan. Standards such as IEC 61511 (process industry, which includes a clause on SIS factory acceptance testing) and IEC 61508 (functional safety) govern the requirements. Confirm clause references for the edition in force.

Typical safety-related FAT content:

- **Safety requirements specification traceability**: each safety function has at least one test with a defined demand, expected safe state, and response time.
- **Trip tests**: apply each initiating condition and confirm the final element reaches its safe state.
- **Response time measurement**: measure from the simulated demand to the output change, for example with a data logger or oscilloscope, and compare to the specified process safety time.
- **Diagnostic and fault tests**: wire break, sensor discrepancy, module fault, and communication failure produce the specified safe reaction.
- **Bypass and override handling**: bypass permissions, time limits, alarms, and logging behave as specified.
- **Safety program identification**: record the safety program signature, checksum, or version identifier produced by the vendor tool.
- **Independence**: the person verifying a safety function is independent of the person who implemented it, as required by the project's safety plan.

FAT results do not replace proof testing or the site validation that the safety plan requires after installation.

### Power Failure, Restart, and Performance Tests

| Test | Procedure | Acceptance |
| --- | --- | --- |
| Controlled power cycle | Switch off and on at the supply, in each running mode | Defined restart state, retentive data preserved, no unexpected output energization |
| Brown-out or UPS transfer | Interrupt mains to the UPS | System continues or shuts down in the specified manner, with the specified ride-through |
| Controller mode changes | Stop to run, warm and cold restart | Initialization logic behaves as specified |
| Watchdog and fault handling | Induce a program fault in a test environment | Defined safe reaction and diagnostic entry |
| Scan or task time | Read vendor diagnostics, measure under maximum load | Within the specified maximum, with margin below the watchdog limit |
| End-to-end response | Measure input change to output change | Meets the specified response requirements |
| Alarm flood and burst load | Trigger many alarms rapidly | Controller and HMI remain responsive, no lost alarms |

A worst-case response estimate for an input-to-output path is:

$$T_{resp,max} \approx T_{in,filter} + 2\,T_{scan} + T_{out,delay}$$

where $T_{in,filter}$ is the input module filter time, $T_{scan}$ the controller scan time, and $T_{out,delay}$ the output module delay. Network and task-structure delays add terms on real systems, and measured values take precedence over estimates.

### Cybersecurity and Configuration Verification

Where the project specifies cybersecurity requirements (often derived from the IEC 62443 series), FAT can verify the following:

- Default and vendor passwords are changed or disabled, and account roles match the specification.
- Unused ports and services are disabled on controllers, switches, and workstations.
- Network segmentation and addressing match the approved design.
- Removable media and engineering access follow the specified rules.
- Backup and restore of controller, HMI, and network device configuration are demonstrated.
- Software and firmware revisions are recorded for vulnerability management.

### Configuration Management and Baseline Control

A FAT result applies to a specific, identifiable version of the system. Any change after the test can invalidate the evidence unless the change is controlled and re-verified.

**Practices.**

1. **Freeze before Pre-FAT.** After the freeze, all changes go through change control with an impact analysis.
2. **Record identifiers**: PLC program version, HMI/SCADA project version, firmware of every module and device, and network configuration revision.
3. **Compute checksums** for the archives and exported project files at the start of the formal FAT and again at release.
4. **Log every change made during FAT**, including who authorized it, what changed, and which tests were repeated.
5. **Retest after changes.** After a fix, repeat the failed test and every test that could be affected. This is a form of **regression testing**, which re-executes previously passed tests after a change to confirm that existing behavior was not broken.
6. **Archive the as-tested package** (software, backups, documentation, reports) and deliver it with the system.

**Example**

A script that produces a checksum manifest and compares two manifests:

```python
import hashlib
import json
import pathlib
import datetime

def sha256_file(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def build_manifest(root: str) -> dict:
    base = pathlib.Path(root)
    return {
        "created_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(timespec="seconds"),
        "files": {str(p.relative_to(base)): sha256_file(p)
                  for p in sorted(base.rglob("*")) if p.is_file()},
    }

def compare_manifests(baseline: dict, current: dict) -> list[str]:
    a, b = baseline["files"], current["files"]
    findings = []
    findings += [f"MISSING  {k}" for k in sorted(a.keys() - b.keys())]
    findings += [f"ADDED    {k}" for k in sorted(b.keys() - a.keys())]
    findings += [f"CHANGED  {k}" for k in sorted(a.keys() & b.keys()) if a[k] != b[k]]
    return findings

if __name__ == "__main__":
    manifest = build_manifest("fat_release_package")
    pathlib.Path("manifest_fat_start.json").write_text(json.dumps(manifest, indent=2))
    # At release: rebuild, then compare against the stored start-of-FAT manifest
    start = json.loads(pathlib.Path("manifest_fat_start.json").read_text())
    for line in compare_manifests(start, build_manifest("fat_release_package")):
        print(line)
```

**Output**



```
CHANGED  plc/Pump_Skid_Program.zap
CHANGED  hmi/Screens_Alarms.xml
```

Each reported change must be traceable to an approved deviation fix. An unexplained change indicates a baseline control failure that must be investigated before release.

### Deviation, Punch List, and Concession Management

| Category | Definition | Typical handling |
| --- | --- | --- |
| A (critical) | Safety impact, major functional failure, or a requirement that blocks acceptance | Must be fixed and retested before FAT is closed |
| B (major) | Functional defect with workaround or limited impact | Fix and retest before shipment, or agree a signed concession with a due date |
| C (minor) | Cosmetic or documentation issue with no effect on operation | Added to the punch list for closure by an agreed milestone |
| Observation | Suggestion or clarification, not a failure | Recorded and assigned for consideration |

[Inference: category names and handling rules vary by organization and contract, and the above is a common pattern rather than a standard.]

**Deviation record fields.** Identifier, date and time, test case and step, description, expected and actual results, category, owner, root cause, corrective action, retest reference, status, and closure signatures.

**Rules for good deviation handling.**

- Record the failure immediately and do not edit the original result after the fact.
- Distinguish a **defect** (the system is wrong), a **specification change** (the customer wants different behavior), and a **test error** (the procedure or equipment was wrong). Each has different cost and contract consequences.
- Fix root causes, not symptoms. A single defect pattern, such as a wrong tag mapping, often means other instances exist.
- Never delete a failed result after retest. The record shows fail, fix, and pass.
- A concession documents who accepted the departure, the reason, and the conditions.

### Remote and Virtual FAT

When travel is restricted or the system is large and distributed, witnesses may attend remotely, or part of the FAT may be run on an emulated controller and a virtual plant.

| Aspect | Guidance |
| --- | --- |
| Witness access | Secure video, shared screens, and live camera views of hardware and test equipment |
| Evidence | Time-stamped screenshots, trend exports, and recorded sessions attached to the test log |
| Hardware verification | Camera-based inspection and photographs, or an in-person hardware inspection at a different time |
| Virtual controller | Valid for logic verification, but an emulator may not reproduce real firmware, timing, or module behavior |
| Residual risk | Record which tests were not performed on real hardware and carry them to SAT |
| Security | Remote access to the test network follows project security rules, with no permanent connection left open |

### Metrics and Planning

**Test effort.** Planning estimates for the I/O checkout can be built from point counts:

$$T_{IO} = \sum_k N_k\,t_k$$

where $N_k$ is the number of points of type $k$ and $t_k$ the time per point (including the test points per analog loop).

**Example**

[Inference: per-point times below are planning assumptions that depend on tooling and team experience.]

| Point type | Count | Time per point | Subtotal |
| --- | --- | --- | --- |
| Digital inputs | 400 | 0.5 min | 200 min |
| Digital outputs | 200 | 0.7 min | 140 min |
| Analog inputs (5 test points each) | 100 | 4.0 min | 400 min |
| Analog outputs (5 test points each) | 40 | 5.0 min | 200 min |
| **Total** | 740 |  | **940 min (about 15.7 h)** |

With two parallel test teams the I/O phase takes about 8 hours before allowing for deviations and re-tests.

**Quality metrics.**

$$FPY = \frac{N_{pass,1st}}{N_{executed}} \times 100$$

where $FPY$ is the first-pass yield, the share of tests that passed on the first execution.

$$\rho_{dev} = \frac{N_{dev}}{N_{IO}/100}$$

where $\rho_{dev}$ is the deviation density per 100 I/O points.

$$C_{req} = \frac{N_{req,tested}}{N_{req,total}} \times 100$$

where $C_{req}$ is requirements coverage.

| Metric | Interpretation |
| --- | --- |
| First-pass yield | A low value suggests an inadequate Pre-FAT or immature software |
| Deviation density and category mix | Indicates quality and where to focus review |
| Open deviation age and closure rate | Shows whether the project can close on schedule |
| Requirements coverage | Untested requirements are unverified requirements |
| Retest ratio | A high retest load can signal poor change control or a weak fix process |

### Standards and Regulatory Context

| Reference | Relevance to FAT | Note |
| --- | --- | --- |
| IEC 62381 | Automation systems in the process industry: FAT, SAT, and SIT | Confirm current edition |
| IEC 62382 | Electrical and instrumentation loop check | Basis for loop check procedures |
| IEC 61511 and IEC 61508 | Functional safety: verification and validation, including SIS factory acceptance testing | Follow the safety plan and the clause numbering in the applicable edition |
| IEC 60204-1 and NFPA 79 | Electrical equipment of machines, including verification tests | Local edition and amendments apply |
| IEC 62443 series | Industrial cybersecurity requirements | Project-specific selection of requirements |
| GAMP 5 and related regulations (for example, electronic records requirements) | Computerized system validation in regulated life-science industries | FAT evidence is often leveraged into qualification |
| ISO/IEC/IEEE 29119 | Software testing concepts and documentation | Useful for test documentation structure |

In validated environments, FAT protocols are formally reviewed and approved before execution, deviations follow a controlled procedure, and results become part of the validation package, with traceability from requirement through test to evidence.

### Worked Scenario

**Context.** A boiler feedwater pump skid has two pumps in duty/standby arrangement, a level transmitter in the deaerator tank, discharge pressure transmitters, motorized isolation valves, and a low-low level trip. The customer's witness attends a two-day FAT at the integrator's workshop.

**Day 1: preparation and I/O.**

1. Test readiness review: software version 1.4.2 frozen, checksums recorded, calibrators valid, protocol revision C approved.
2. Hardware inspection and electrical tests: build matches drawings, protective bonding continuity and insulation checks recorded.
3. Configuration verification: all modules and firmware revisions match the configuration record.
4. I/O checkout: 740 points tested at terminals.

**Day 2: functional, safety, and communications.**

1. Pump sequencing, duty/standby changeover, and alarm behavior.
2. Low-low level trip with response time measurement.
3. Communications loss, network failover, and power cycle.
4. HMI security, alarm, and report checks.

**Output**



```
FAT RESULT SUMMARY — Feedwater Pump Skid (software v1.4.2)

Category                         Executed  Passed 1st  Failed  Final
-------------------------------------------------------------------
Visual and electrical                  18          17       1   PASS
Configuration verification              9           9       0   PASS
I/O checkout (points)                 740         731       9   PASS
Functional logic                       46          41       5   PASS
Safety functions                       12          11       1   PASS
Communications and redundancy          14          14       0   PASS
HMI and SCADA                          27          25       2   PASS
Power failure and performance           8           8       0   PASS
-------------------------------------------------------------------
Total test cases (excl. I/O points)   134         125       9

First-pass yield (test cases):  93.3 %
Open deviations at close:       Category C = 2 (punch list, due before SAT)
```

**Selected deviations.**

| ID | Category | Description | Resolution |
| --- | --- | --- | --- |
| DEV-002 | A | Standby pump P-102 did not start automatically when P-101 lost its run feedback, because the failure timer referenced the wrong tag | Fixed under change control, then the failed test and all duty/standby, trip, and alarm tests were repeated and passed |
| DEV-004 | A | Low-low level trip response time was measured at 1.4 s against a 1.0 s requirement | Logic moved to a faster task, response re-measured and confirmed within the requirement, with measurement evidence attached |
| DEV-007 | C | Alarm text typo on the discharge pressure alarm | Added to the punch list, fixed before SAT |

After closure, the integrator regenerated the checksum manifest and compared it with the start-of-FAT manifest. The listed changes corresponded exactly to the approved fixes. Final backups were archived, the certificate was signed, and the system was released for shipment with the two Category C items carried to SAT.

### Pitfalls and Remedies

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Starting FAT before software is stable | Excessive failures and wasted witness time | Enforce entry criteria and a Pre-FAT with a pass threshold |
| Vague acceptance criteria | Disputes over pass and fail | Define quantitative criteria and tolerances in the approved protocol |
| Only simulating in software | Hardware, wiring, and scaling faults are not detected | Inject signals at the terminals for I/O checks |
| Uncontrolled changes during the test | Evidence no longer matches the shipped system | Change control, retesting, and checksum comparison |
| Test hooks or forced values left in the release | Hazardous or unauthorized behavior in operation | Separate simulation code, release gate, final verification |
| No requirement traceability | Untested requirements discovered at SAT | Maintain a traceability matrix and review coverage |
| Treating FAT as a formality | Defects discovered at site, delaying start-up | Allocate time and skilled staff and test negative and fault cases |
| Ignoring documentation | Site teams work from outdated drawings | Include documentation review in the exit criteria |
| Test equipment out of calibration | Results challenged or invalid | Verify certificates before the test |
| Witnesses unfamiliar with the protocol | Delays and disagreements | Pre-circulate the protocol and run a short kick-off |
| Closing safety tests with simulation only | False confidence in safety functions | Complete the site validation required by the safety plan |

### Best Practices Checklist

1. Write the FAT protocol from the requirements, and get customer approval before execution.
2. Run a full internal Pre-FAT first, and treat FAT as a confirmation and not a discovery exercise.
3. Make every test objective, repeatable, and traceable to a requirement.
4. Use real controller hardware, and inject signals at terminals wherever practical.
5. Test fault, negative, and boundary cases and not only normal operation.
6. Freeze the software, record identifiers and checksums, and control every change.
7. After any fix, repeat the failed test and every test that could be affected.
8. Classify deviations consistently, and never delete evidence of a failed result.
9. Remove or disable simulation code, forces, and test hooks before release, and verify this.
10. Deliver the as-tested software, backups, and documentation with the equipment, together with a clear list of open items and untested items for SAT.

**Key Points**

- FAT is a formal, witnessed, documented verification performed at the supplier's site that the PLC-based automation system meets its specification before shipment.
- It differs from Pre-FAT (internal), SAT (installed plant), and commissioning (real process), and each stage answers different questions.
- Entry criteria (frozen software, approved protocol, calibrated equipment) and exit criteria (no open critical deviations, signed report, backups) control when FAT starts and ends.
- Terminal-level signal injection and real panel hardware ensure the I/O modules, wiring, and scaling are proven, which software-only simulation cannot do.
- Functional tests are built from cause and effect matrices, sequences, modes, and fault cases, with quantified acceptance criteria.
- Safety function tests, response time measurements, and independence requirements follow the project safety plan and relevant standards.
- Baseline control through version identifiers, checksums, and change control keeps the FAT evidence valid for the shipped system.
- Deviations are categorized, tracked to closure, and retested, with concessions recorded formally.
- FAT reduces site risk but does not replace SAT, proof testing, or qualification activities.

**Conclusion**

Factory Acceptance Testing converts a delivered automation system from "built" to "verified against the specification" in a controlled setting, where defects are cheap to fix and evidence is easy to collect. Success depends on disciplined preparation, objective protocols, realistic simulation, strict configuration control, and transparent deviation handling. Together they give both supplier and customer confidence to ship the system and carry a clean baseline into site acceptance and commissioning.

**Next Steps**

- Build a FAT protocol template with traceability fields, deviation categories, and signature blocks.
- Automate the generation of loop check sheets and the evaluation of recorded results from the I/O list.
- Create a reusable simulation library for valves, motors, and analog instruments, with a release gate that excludes it from shipped builds.
- Prepare a checksum manifest procedure and add it to the release checklist.
- Define a Pre-FAT pass threshold that must be met before the customer is invited.

**Related Topics**

- Site Acceptance Testing and Site Integration Testing
- Pre-FAT Internal Testing and Dry Runs
- I/O Checkout and Loop Check Procedures
- Cause and Effect Matrix Development
- Plant Modeling and I/O Simulation for Test Benches
- Virtual Commissioning Workflows
- Regression Testing for PLC Programs
- Software Configuration Management and Change Control for PLC Projects
- Functional Safety Validation of Safety Instrumented Systems
- Cybersecurity Hardening and Verification for Control Systems
- Computerized System Validation in Regulated Industries
- Commissioning and Start-up Procedures