## Site Acceptance Testing

### Definition and Purpose

**Site Acceptance Testing (SAT)** is the formal, documented verification, performed at the installation site, that a PLC-based automation system works correctly as installed, with the real field devices, real wiring, real utilities, and real interfaces to the surrounding plant or machine. It is typically witnessed by the customer or the customer's representative, and its successful completion leads to a signed acceptance record and a handover from the project team to operations.

SAT answers a different question than earlier test stages. A **Factory Acceptance Test (FAT)** verifies the delivered control system at the supplier's workshop against simulated field signals. SAT verifies that the same system, now installed, behaves correctly in its true environment.

The purposes of SAT are:

- **Confirm installed correctness.** Field wiring, instrument installation, loop integrity, and device configuration match the design.
- **Demonstrate integrated operation.** The control system works with the real field devices, drives, skids, third-party systems, and utilities.
- **Verify what a workshop cannot.** Real process dynamics, real signal noise, grounding, network topology, environmental effects, and plant-wide interfaces.
- **Validate performance against the contract.** Functional, throughput, response-time, and availability requirements are measured on the real system.
- **Establish the operational baseline.** Software, configuration, and documentation are archived as the as-accepted state used for operation, maintenance, and future change control.
- **Support contractual, safety, and regulatory milestones**, including payment release, warranty start, and qualification records.

> Practices, templates, and numeric acceptance values vary by industry, contract, and vendor tooling. Treat values in this material as examples and confirm them against the project specification, applicable standards, and vendor documentation.

### Position Among Related Activities

| Activity | Location | Environment | Typical objective |
| --- | --- | --- | --- |
| Unit and module testing | Developer workstation | Soft PLC or IDE | Verify individual blocks against design |
| Factory Acceptance Test (FAT) | Supplier workshop | Real panel, simulated field and process | Witnessed proof of conformance before shipment |
| Installation inspection and loop checks | Installed plant | Real field devices, no process | Verify that installation and wiring match the design |
| Pre-commissioning (cold commissioning) | Installed plant | Real equipment, utilities, no product | Verify device-level operation, directions of rotation, and safe energization |
| Site Integration Test (SIT) | Installed plant | Multiple systems connected | Verify interfaces between independently delivered systems |
| **SAT** | Installed plant | Real field, real utilities, often water or inert test media | Formal, witnessed proof the installed system meets requirements |
| Hot commissioning and start-up | Installed plant | Real process and product | Introduce product, tune, and reach stable production |
| Performance and reliability test | Installed plant | Normal production | Demonstrate throughput, quality, and availability |
| Qualification (IQ/OQ/PQ) | Installed plant, regulated industries | Real process | Documented evidence of correct installation, operation, and performance |

The boundaries between SAT, pre-commissioning, and commissioning are defined by the project contract and differ between industries. Some projects fold SAT into commissioning, while others hold SAT as a formal gate before introducing hazardous or valuable product. The international standard **IEC 62381** addresses FAT, SAT, and SIT for automation systems in the process industry, and **IEC 62382** addresses electrical and instrumentation loop checks. Confirm the current editions and applicability.

### Differences Between FAT and SAT

| Aspect | FAT | SAT |
| --- | --- | --- |
| Location | Supplier facility | Customer site |
| Field devices | Simulated | Real |
| Process | Simulated or modeled | Real, often with substitute media |
| Utilities (power, air, water, network) | Workshop supply | Site supply |
| Main risk exposed | Software, panel build, and configuration defects | Installation, integration, environmental, and interface defects |
| Safety exposure | Low (no hazardous energy in the process) | Higher (real energy, moving equipment, live plant) |
| Schedule pressure | Moderate | High (construction delays compress the test window) |
| Stakeholders | Supplier and customer | Customer operations, maintenance, contractors, third-party suppliers, and often the authorities |
| Change cost | Low | High |
| Outcome | Release for shipment | Acceptance for operation |

SAT should not repeat every FAT test. It concentrates on what only the site can prove, and it selectively repeats FAT tests where the installed environment could change the result or where FAT coverage was limited by simulation.

### Roles and Responsibilities

| Role | Responsibility during SAT |
| --- | --- |
| Customer representative (witness) | Approves the SAT protocol, witnesses tests, accepts or rejects results, signs off |
| Customer operations and maintenance | Provide process knowledge, take over the system, and receive training |
| Supplier project manager | Owns schedule, entry and exit criteria, resources, and deviation closure |
| SAT test lead | Runs the sessions, controls the test log, maintains the configuration baseline |
| Control and automation engineers | Operate the system, diagnose faults, and implement fixes under change control |
| Electrical and instrumentation contractors | Resolve wiring, device, and loop issues |
| Mechanical and process contractors | Provide equipment readiness and process support |
| Third-party system suppliers | Support interface tests with their systems |
| Safety officer or permit authority | Controls permits, isolation, and the safe conduct of testing |
| Safety engineer | Witnesses and approves safety function validation |
| Cybersecurity or IT representative | Verifies site network integration, accounts, and remote access controls |
| Regulatory or third-party inspector (optional) | Independent verification for regulated or high-integrity systems |

### SAT Lifecycle

(svg_diagram) The following figure shows the phases from planning to handover.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="100%" role="img" aria-label="SAT lifecycle (svg_diagram)">
<title>Site Acceptance Test Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="900" height="230" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Site Acceptance Test Lifecycle (svg_diagram)</text>
<rect x="10" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="65" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">1. Plan</text>
<text x="65" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">scope, permits</text>
<rect x="138" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="193" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">2. Install</text>
<text x="193" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">verify readiness</text>
<rect x="266" y="60" width="110" height="70" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="321" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">3. Pre-</text>
<text x="321" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">commission</text>
<text x="321" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">loops, devices</text>
<rect x="394" y="60" width="110" height="70" rx="6" fill="#fff8e1" stroke="#b28704" />
<text x="449" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">4. Formal SAT</text>
<text x="449" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">witnessed tests</text>
<rect x="522" y="60" width="110" height="70" rx="6" fill="#fff8e1" stroke="#b28704" />
<text x="577" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">5. Close-out</text>
<text x="577" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">deviations, retest</text>
<rect x="650" y="60" width="110" height="70" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="705" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">6. Accept</text>
<text x="705" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">certificate, backup</text>
<rect x="778" y="60" width="110" height="70" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="833" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">7. Handover</text>
<text x="833" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">training, warranty</text>
<line x1="120" y1="95" x2="136" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<line x1="248" y1="95" x2="264" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<line x1="376" y1="95" x2="392" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<line x1="504" y1="95" x2="520" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<line x1="632" y1="95" x2="648" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<line x1="760" y1="95" x2="776" y2="95" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<path d="M577,130 L577,150 L449,150 L449,132" fill="none" stroke="#333333" stroke-width="1.5" marker-end="url(#arrSat)" />
<text x="513" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">retest on failure</text>
<rect x="266" y="182" width="622" height="34" rx="6" fill="#f3f3f3" stroke="#888888" stroke-dasharray="5,3" />
<text x="577" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Permit-to-work, change control, and the FAT-released baseline apply throughout</text>
</svg>

The following flowchart shows how a failed SAT step is investigated, because on site the cause can lie in software, wiring, a field device, a utility, or a third-party system.

```mermaid
flowchart TD
    A["SAT step executed"] --> B{"Actual equals expected?"}
    B -->|"Yes"| C["Record PASS, witness initials"]
    B -->|"No"| D["Record FAIL and raise deviation"]
    D --> E{"Locate root cause domain"}
    E -->|"Control software or configuration"| F["Fix under change control"]
    E -->|"Wiring or installation"| G["Rework by electrical contractor"]
    E -->|"Field device or instrument"| H["Calibrate, repair, or replace"]
    E -->|"Third-party system or interface"| I["Joint diagnosis with the other supplier"]
    E -->|"Specification or process change"| J["Raise formal change request"]
    F --> K{"Safe to continue testing?"}
    G --> K
    H --> K
    I --> K
    J --> K
    K -->|"Yes"| L["Retest failed step and affected tests"]
    K -->|"No"| M["Isolate, make safe, and re-plan"]
    M --> L
    L --> N{"Retest passed?"}
    N -->|"Yes"| O["Close deviation, update baseline"]
    N -->|"No"| E
    C --> P["Next step"]
    O --> P
```

### Entry and Exit Criteria

**Entry criteria (site readiness review).** SAT should not start until these are satisfied:

| Item | Verification |
| --- | --- |
| FAT completed and accepted | FAT certificate signed, with open items listed and a plan for closure |
| Software baseline identified | Version identifiers and checksums match the FAT-released package |
| Mechanical completion | Equipment installed, aligned, and released by the responsible contractor |
| Electrical installation complete | Cables terminated, verified, and released |
| Instrument installation complete | Devices installed, calibrated, and tagged |
| Loop checks complete (or scheduled within SAT scope) | Loop check sheets signed |
| Utilities available | Power, instrument air, cooling water, network, and test media ready |
| Safety systems and permits in place | Isolation, lock-out and tag-out, permit-to-work, and emergency arrangements confirmed |
| SAT protocol approved by the customer | Signed revision under document control |
| Test equipment calibrated | Calibration certificates valid for the test dates |
| Third-party participants confirmed | Interface partners scheduled and prepared |
| Operators and maintenance staff available | Attendance planned for witnessing and training |
| Site network and security integration approved | Addresses, firewalls, and remote access are as specified |

**Exit criteria.**

- All planned tests are executed, with results recorded and witnessed.
- No open Category A deviations, and every Category B deviation is closed or covered by a signed concession.
- Open items carry an owner and due date, and any that remain after acceptance are recorded on an agreed punch list.
- Final software, configuration, HMI/SCADA, and network device backups are taken, with checksums recorded.
- Documentation is updated to as-built and as-accepted status.
- The SAT report and certificate are signed by both parties.
- Operations and maintenance training and handover items are complete as the contract requires.

### SAT Documentation Package

| Document | Content |
| --- | --- |
| SAT plan | Scope, objectives, schedule, roles, entry and exit criteria, safety arrangements, deviation process |
| SAT protocol (test procedures) | Test cases with preconditions, steps, expected results, acceptance criteria, signature fields |
| Requirements traceability matrix | Requirement to FAT test to SAT test to result |
| Loop check and I/O verification sheets | Every field signal with test points, tolerances, and signatures |
| Cause and effect matrix | Interlock and trip logic expressed as causes and effects |
| Permit and isolation register | Permits, lock-out and tag-out, and safe-state records for the test period |
| Configuration baseline record | Software versions, firmware revisions, network addresses, checksums |
| Test log | Chronological record of actions and observations |
| Deviation and punch list | Each failure with category, owner, status, and closure evidence |
| Concession record | Formally accepted departures from specification with justification |
| Performance test records | Measured throughput, response times, and availability data |
| SAT report and certificate | Summary, statistics, open items, acceptance statement |
| As-built documentation and archives | Updated drawings, manuals, backups, and the final software package |
| Training and handover records | Attendance lists, materials, and sign-offs |

### Site Readiness and Safety

SAT involves energized equipment, moving machinery, pressurized systems, and often other contractors working nearby. Test planning must treat site safety as a first-class requirement.

- **Permit-to-work and isolation.** Work follows the site's permit system, with lock-out and tag-out for equipment being modified or inspected.
- **Hazard analysis of the test itself.** Review each test for hazards such as unexpected start-up, stored energy, release of fluids, and interaction with live adjacent systems. Define the safe state and the abort criteria before executing.
- **Test media.** Use water, air, or inert media in place of hazardous or valuable product wherever the test objective allows.
- **Staged energization.** Verify low-risk items first, such as direction of rotation with the driven equipment uncoupled, before running coupled equipment.
- **Communication.** Use a clear call-out protocol between the control room and field personnel. No remote-commanded motion without confirmation that the area is clear.
- **Emergency arrangements.** Confirm the location and function of emergency stops, evacuation routes, and first-aid provision before testing begins.
- **Stop-work authority.** Any participant can stop the test for a safety concern, and the event is recorded.

### Test Categories

| Category | Typical content | Method |
| --- | --- | --- |
| Installation and documentation verification | As-built drawings, device tagging, panel condition after transport | Inspection checklist |
| Hardware and configuration verification | Module order numbers, firmware revisions, IP addresses, parameters after transport and installation | Compare to configuration record |
| Power-up and grounding verification | Supply voltages, protective earth, shield terminations, noise | Instruments and inspection |
| Field I/O and loop verification | Every field signal from device to HMI, ranges, polarity, alarm limits | Signal injection or process simulation at the field device |
| Field device and drive checks | Rotation direction, limit switch positions, valve stroke, feedback, drive parameters | Device-level tests |
| Communications and network | Fieldbus devices, plant network, third-party links, redundancy, time synchronization | Cable pulls, device power-off, protocol analysis |
| Functional logic with real equipment | Modes, sequences, permissives, interlocks, recipes | Scripted scenarios, often with test media |
| Alarms and events | Priority, delay, acknowledgment, return to normal, alarm load | Triggered conditions |
| HMI and SCADA | Tag binding to real data, navigation, trends, security, reports | Operator walk-through |
| Safety function validation | End-to-end tests from sensor to final element | Procedure per safety plan |
| Power failure and recovery | UPS behavior, restart, retentive data, process recovery | Controlled power interruption |
| Interfaces to external systems | MES, historian, ERP, other PLCs, packaged equipment | Data exchange verification |
| Performance and capacity | Cycle time, response time, throughput, network load | Measurement over defined periods |
| Cybersecurity | Site firewall rules, accounts, remote access, backup and restore | Checklist and tools |
| Operability and maintainability | Operator ergonomics, diagnostics, spare parts, backup procedure | Walk-through with operations |
| Documentation and handover | As-built updates, archives, training materials | Document review |

### Installation and Configuration Verification After Transport

Equipment that passed FAT has been shipped, lifted, and reinstalled. The first SAT task is confirming that it is still the system that was accepted.

**Checks.**

- Inspect the panel for transport damage, loosened terminals, dislodged modules, and moisture ingress.
- Confirm hardware part numbers and firmware revisions against the configuration record. Any difference, including a replacement module changed during shipment, is recorded.
- Compare the software loaded on the controller with the FAT-released archive. The comparison method depends on the platform: online and offline project comparison tools, program signatures, or checksums of exported files.
- Verify the network address plan, switch configuration, and device naming against the approved design.
- Confirm real-time clock settings, time zone, and time synchronization sources.
- Verify retentive and parameter data are as intended, since transport and storage can leave data in unexpected states.

**Example**

A script that verifies the on-site archive against the manifest recorded at FAT release:

```python
import hashlib
import json
import pathlib

def sha256_file(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def verify_against_manifest(manifest_path: str, root: str) -> list[str]:
    manifest = json.loads(pathlib.Path(manifest_path).read_text())
    expected = manifest["files"]
    base = pathlib.Path(root)
    findings = []
    for rel, digest in sorted(expected.items()):
        p = base / rel
        if not p.is_file():
            findings.append(f"MISSING  {rel}")
        elif sha256_file(p) != digest:
            findings.append(f"CHANGED  {rel}")
    present = {str(p.relative_to(base)) for p in base.rglob("*") if p.is_file()}
    findings += [f"ADDED    {rel}" for rel in sorted(present - expected.keys())]
    return findings

issues = verify_against_manifest("manifest_fat_release.json", "site_software_archive")
print("Baseline verified: no differences" if not issues else "\n".join(issues))
```

**Output**



```
CHANGED  hmi/Screens_Alarms.xml
ADDED    plc/Temp_Backup_2.zap
```

An unexplained change or an unexpected extra file must be investigated, and the baseline either restored or the change formally approved before SAT proceeds.

### Field I/O and Loop Verification

Loop checks verify the complete path from the field device through cabling, marshalling, input or output module, and control program to the HMI or downstream destination. At SAT the field device is real, so the test exposes problems that FAT simulation cannot show: wrong tag on a device, reversed wiring, incorrect transmitter range, a failed instrument, or a miswired junction box.

**Digital points.**

| Check | Pass condition |
| --- | --- |
| Actual device actuation | Operating the real switch, limit, or pushbutton changes the correct tag and HMI indication |
| Polarity and fail-safe sense | A wire break or power loss to the device produces the specified state |
| Output action | Commanding the output operates the correct real device and no other |
| Identity | Device tag, description, and address agree with the I/O list and the physical label |

**Analog inputs.** Where the process cannot be exercised across the range, the transmitter is stimulated with a calibrator, pressure source, or simulated input at the device, ideally at 0, 25, 50, 75, and 100 percent of span for a 4–20 mA signal. Where a process variable is available (for example, tank level filled with water), a comparison against an independent reference measurement adds confidence.

For a linear 4–20 mA input with engineering range $EU_{min}$ to $EU_{max}$:

$$EU_{exp} = EU_{min} + \frac{I - 4}{16}\,\left(EU_{max} - EU_{min}\right)$$

where $I$ is the loop current in mA. The error as a percentage of span is:

$$e_{\%span} = \frac{EU_{read} - EU_{exp}}{EU_{max} - EU_{min}} \times 100$$

Independent error contributions across the measurement chain are often combined by root-sum-square:

$$e_{total} = \sqrt{e_1^2 + e_2^2 + \dots + e_n^2}$$

Acceptance tolerances are project-specific and often differ between the control-system portion and the complete loop including the instrument [Inference: any example tolerance quoted in a procedure is illustrative and not a standard value].

**Additional field checks.**

- **Wire-break and under-range behavior** using the real loop, with thresholds from the module documentation and specification.
- **Alarm and trip setpoints** confirmed at the field device where the instrument has its own switch outputs or local trip configuration.
- **Control valve stroke and feedback**: command 0, 25, 50, 75, and 100 percent, confirm position feedback against local indication, and check fail position on loss of signal or air.
- **Drive and motor feedback**: speed reference scaling, rotation direction, current feedback, and fault signals.
- **Shield and noise checks**: observe analog signals for noise or offset that appears only on site, and trace it to grounding or routing problems.

**Example**

Evaluating recorded loop check readings:

```python
from dataclasses import dataclass

TEST_MA = (4.0, 8.0, 12.0, 16.0, 20.0)

@dataclass(frozen=True)
class Loop:
    tag: str
    eu_min: float
    eu_max: float
    unit: str
    tol_pct_span: float

def expected_eu(loop: Loop, ma: float) -> float:
    return loop.eu_min + (ma - 4.0) / 16.0 * (loop.eu_max - loop.eu_min)

def evaluate(loop: Loop, readings):
    span = loop.eu_max - loop.eu_min
    print(f"{loop.tag}  range {loop.eu_min} to {loop.eu_max} {loop.unit}  tolerance ±{loop.tol_pct_span}% span")
    print(f"{'mA':>6} {'expected':>10} {'HMI':>10} {'err %span':>10}  result")
    for ma, hmi in zip(TEST_MA, readings):
        err = (hmi - expected_eu(loop, ma)) / span * 100.0
        verdict = "PASS" if abs(err) <= loop.tol_pct_span else "FAIL"
        print(f"{ma:6.1f} {expected_eu(loop, ma):10.2f} {hmi:10.2f} {err:10.3f}  {verdict}")
    print()

evaluate(Loop("PT-301", 0.0, 16.0, "bar", 0.25), [0.00, 4.01, 8.00, 12.02, 16.00])
evaluate(Loop("FT-410", 0.0, 120.0, "m3/h", 0.25), [0.0, 30.1, 60.4, 90.3, 120.0])
```

**Output**



```
PT-301  range 0.0 to 16.0 bar  tolerance ±0.25% span
    mA   expected        HMI  err %span  result
   4.0       0.00       0.00      0.000  PASS
   8.0       4.00       4.01      0.063  PASS
  12.0       8.00       8.00      0.000  PASS
  16.0      12.00      12.02      0.125  PASS
  20.0      16.00      16.00      0.000  PASS

FT-410  range 0.0 to 120.0 m3/h  tolerance ±0.25% span
    mA   expected        HMI  err %span  result
   4.0       0.00       0.00      0.000  PASS
   8.0      30.00      30.10      0.083  PASS
  12.0      60.00      60.40      0.333  FAIL
  16.0      90.00      90.30      0.250  PASS
  20.0     120.00     120.00      0.000  PASS
```

The failing mid-range point on FT-410 becomes a deviation. The test lead first checks the injection source and the transmitter configuration (for example, a square-root extraction setting) before concluding the control software is at fault.

### Functional and Process Testing on Real Equipment

SAT functional tests exercise the control logic against real mechanical equipment, real response times, and real process dynamics.

**Execution principles.**

- **Staged progression.** Move from individual devices, to equipment groups, to sequences, to the complete plant or line. A fault in a lower stage blocks the higher stage.
- **Substitute media where possible.** Water trials, empty runs, dummy products, or inert gas reduce risk. Record that the test used substitute media and which behaviors could not be proven.
- **Verify FAT-limited coverage.** Any behavior that FAT could only simulate (real process lag, real device timing, real interlocks with other plant areas) is explicitly listed for SAT.
- **Operate through the operator interface.** Run tests through the HMI or SCADA as operators will, in addition to direct tag manipulation.
- **Use the real alarm and interlock paths.** Where a trip would shut down the actual plant, plan the consequences (shutdown, restart, product loss) in the test procedure.

**Example**

| Step | Action | Expected result | Actual | Result |
| --- | --- | --- | --- | --- |
| 1 | With the tank filled to 60 percent with water, place pump P-101 in Auto | HMI shows P-101 duty, P-102 standby |  |  |
| 2 | Raise the level setpoint above the start level | P-101 starts and run feedback arrives within 3 s |  |  |
| 3 | Close the pump discharge hand valve slightly to raise discharge pressure beyond the high alarm | High-pressure alarm appears after the configured delay and is displayed with the correct priority and text |  |  |
| 4 | Continue to raise pressure beyond the high-high trip limit | P-101 trips, discharge valve closes, critical alarm raised, standby pump remains inhibited by the trip condition |  |  |
| 5 | Restore normal conditions, acknowledge, and reset | Alarms clear when healthy and acknowledged, permissives return, system returns to Auto operation |  |  |

**Coverage techniques.**

- **Cause and effect coverage** against the matrix, with real devices as initiators wherever it is safe, and simulated or overridden initiators only where a real demand would be hazardous (documented and approved).
- **Sequence coverage** including abort, hold, restart, recovery from fault, and changeover between products or recipes.
- **Mode coverage**: Auto, Manual, Local, Maintenance, and bypass modes with the real interlocks.
- **Process response**: measured control loop behavior, such as overshoot and settling time, against the specification where the contract requires it. Tuning is typically a commissioning task, and the SAT protocol states whether tuning is in or out of scope.
- **Disturbance cases**: loss of utility (air, cooling water), device trip, and operator error.
- **Negative testing**: invalid commands and out-of-sequence requests are rejected safely.

### Communications, Network, and Interface Tests

| Test | Method | Expected behavior |
| --- | --- | --- |
| Device online status | Power up all networked devices | Every device reports healthy in controller diagnostics and the HMI |
| Address and topology verification | Compare actual addresses and cabling with the plan | No conflicts, topology as designed |
| Cable removal and device power loss | Remove cables at field devices, power down devices | Specified alarm, fail-safe or hold-last-value behavior, and recovery on reconnect |
| Network redundancy | Break a ring segment, power off a switch, or fail a controller | Bumpless switchover within the specified time, no spurious outputs |
| Third-party interface | Exchange all specified data points with the real external system | Data types, scaling, byte order, and quality flags are correct, and loss-of-communication handling is as specified |
| Plant network integration | Observe traffic and latency during full operation | Within the specified utilization limits, with no interference to other systems |
| Time synchronization | Verify clock sources across controllers, HMI, historian, and other systems | Timestamps are consistent |
| Historian, MES, or ERP links | Verify data flow and store-and-forward behavior | Complete, correct, and buffered during outages |
| Remote access | Verify access method, authentication, and logging | Matches the cybersecurity design |

Interface problems at SAT often involve two suppliers. The test plan should assign a coordinator and define in advance who has authority to change which side of the interface.

### HMI and SCADA Tests

- **Tag binding to real data**: every value and command maps to the correct tag, verified against the real device response.
- **Navigation and layout** on the actual operator stations and control room displays.
- **Alarms**: priority, text, area filtering, shelving, acknowledgment, return to normal, and alarm load under realistic disturbance.
- **Trends and history** with real data, including retention and archive behavior.
- **Security**: user groups, permissions, automatic log-off, and audit trail as specified.
- **Reports and recipes**: generation, download, upload, and range checks.
- **Redundant servers and clients** (where used): failover and resynchronization in the real network.
- **Operator workflow**: representative operators run typical tasks and report usability issues, which are recorded as observations or deviations as the protocol defines.

### Safety Function Validation

For safety instrumented systems and machine safety functions, SAT is part of the validation of the installed safety function, defined by the safety plan. Standards such as IEC 61511 (process industry) and IEC 61508 (functional safety) address verification and validation, and for machinery, standards such as ISO 13849-2 and IEC 62061 address validation. Confirm clause references and applicability for the editions in force.

Typical safety-related SAT content:

- **End-to-end validation** from real sensor through logic solver to the real final element, confirming that the function reaches the safe state for each defined demand.
- **Response time measurement** from the actual demand to the final element action, compared with the process safety time, using a data logger, oscilloscope, or the safety controller's diagnostics.
- **Diagnostics and fault reactions**: wire break, sensor discrepancy, module fault, and communication failure produce the specified safe reaction in the installed system.
- **Bypass and override handling**: permissions, timeouts, alarms, and logging.
- **Verification of safety program identity**: record the safety program signature, checksum, or version identifier produced by the vendor tool, and confirm it matches the validated version.
- **Independence**: the person validating the function is independent from the person who implemented it, as the safety plan requires.
- **Initial proof test baseline**: the SAT results often form the baseline for the later proof-test procedure and interval.

Where a real demand would create a hazard, the safety plan defines acceptable alternatives, such as testing the sensor and final element separately with a controlled, approved overlap of the full chain. These alternatives are documented as limitations.

### Power Failure, Restart, and Recovery Tests

| Test | Procedure | Acceptance |
| --- | --- | --- |
| Controlled power cycle | Switch off and on at the supply, in each running mode and with the process in a representative state | Defined restart state, retentive data preserved, no unexpected equipment start |
| UPS and supply transfer | Interrupt mains to the UPS or transfer to the standby supply | System continues or shuts down as specified, with the specified ride-through |
| Controller mode changes | Stop to run, warm and cold restart | Initialization logic behaves as specified |
| Loss of utilities | Remove instrument air, cooling water, or other utilities in a controlled manner | Defined safe reaction, alarms, and recovery |
| Recovery after trip | Restore conditions after a plant trip and restart | Restart permissives and sequences operate as specified |
| Backup and restore | Restore the controller and HMI from archives in a controlled test | System returns to the accepted baseline |

Restart tests carry more risk on site than in the workshop, because equipment can start or restore process flow. The test procedure should define the isolation state before the test and the expected equipment state after it.

### Performance and Reliability Tests

Many contracts require demonstrated performance over a period.

| Test | Typical content | Typical criterion |
| --- | --- | --- |
| Response time | Input change to output change, operator command to action | Within the specified times |
| Scan and task time | Controller diagnostics under maximum load | Within the maximum, with margin below the watchdog limit |
| Throughput or capacity | Line speed, batch cycle time, flow rate | Meets the contractual rate over a defined period |
| Network performance | Utilization, latency, and packet loss | Within limits |
| Availability or reliability run | Continuous operation for a defined duration | Fewer than the allowed number of stops or faults |
| Alarm performance | Alarm rates under normal and upset conditions | Within the agreed limits |

A worst-case response estimate for an input-to-output path is:

$$T_{resp,max} \approx T_{in,filter} + 2\,T_{scan} + T_{out,delay}$$

where $T_{in,filter}$ is the input module filter time, $T_{scan}$ the controller scan time, and $T_{out,delay}$ the output module delay. Network, task structure, and field device delays add terms in real systems, and measured values take precedence over estimates.

For a reliability run, a simple availability measure is:

$$A = \frac{T_{up}}{T_{up} + T_{down}}$$

where $T_{up}$ is the time the system operated as required and $T_{down}$ is the time lost to faults attributable to the system under test. The contract defines which downtime counts, since causes outside the supplier's scope (for example, a utility outage) are normally excluded.

For a reliability demonstration with an agreed number of allowed failures, a common planning model assumes a constant failure rate, so the probability of observing no failures in time $t$ is:

$$R(t) = e^{-\lambda t}$$

where $\lambda$ is the failure rate. [Inference: a constant failure rate model is an approximation, and many contracts use a simple pass or fail run duration rather than a statistical demonstration.]

### Cybersecurity and Site Integration Verification

Where the project specifies cybersecurity requirements (often derived from the IEC 62443 series), SAT verifies the installed configuration:

- Default and vendor passwords are changed or disabled, and account roles match the specification.
- Unused ports and services are disabled on controllers, switches, and workstations.
- Network segmentation, firewall rules, and addressing match the approved site design.
- Remote access paths, authentication, and logging are configured and approved.
- Removable media and engineering access follow the site rules.
- Backup and restore of controller, HMI, and network device configurations are demonstrated.
- Time synchronization and logging reach the site's monitoring infrastructure where specified.
- Software and firmware versions are recorded for the site's vulnerability management process.

### Configuration Management and Baseline Control

The FAT-released baseline is the starting point for SAT. Changes on site are common, because installation reveals discrepancies, the process differs from assumptions, and requirements evolve. Without control, the system that is accepted can differ from the system that was tested.

**Practices.**

1. **Start from the verified FAT baseline.** Confirm identity by checksum, program signature, or project comparison before testing begins.
2. **Control every change.** Each change has a request, impact analysis, authorization, implementation record, and retest record.
3. **Manage online changes carefully.** Changes made while the controller runs must be uploaded back into the master project, otherwise the controller and the archive diverge. Verify the platform's online-change behavior and any limits it has.
4. **Log all forced values and overrides** with the reason, the authorizer, and the time of removal.
5. **Retest after changes.** After any change, repeat the failed test and every test that the change could affect. This is **regression testing**, which re-executes previously passed tests after a change to confirm that existing behavior was not broken.
6. **Record as-found and as-left conditions** for parameters adjusted during SAT, such as limits, tuning, and delay times.
7. **Archive the final package.** Software, HMI and network configurations, documentation, and reports are checksummed, stored in the customer's repository, and cross-checked against the live system.
8. **Reconcile with the FAT.** Differences between the FAT-released and SAT-accepted baselines are listed, with the justification and the approval for each.

### Deviation, Punch List, and Concession Management

| Category | Definition | Typical handling |
| --- | --- | --- |
| A (critical) | Safety impact, major functional failure, or a requirement that blocks acceptance | Must be fixed and retested before SAT is closed |
| B (major) | Functional defect with workaround or limited impact | Fix and retest before acceptance, or agree a signed concession with a due date |
| C (minor) | Cosmetic or documentation issue with no effect on operation | Added to the punch list for closure by an agreed milestone |
| Observation | Suggestion or clarification, not a failure | Recorded and assigned for consideration |

[Inference: category names and handling rules vary by organization and contract, and the above is a common pattern rather than a standard.]

**SAT-specific considerations.**

- **Responsibility attribution.** A single symptom can come from software, wiring, instruments, mechanical equipment, utilities, or a third-party system. The deviation record names the root-cause domain and the responsible party, since this determines who repairs it and who bears the cost.
- **Distinguish a defect, a specification change, and a test or site condition problem.** Each has different contractual consequences.
- **Safe retest.** The retest procedure considers what the fix could have affected and whether the plant state allows a safe repeat.
- **Pattern analysis.** A wrong tag mapping, a swapped cable pair, or a misconfigured device often means other instances exist, so the team searches for the same pattern.
- **Preserve the record.** Failed results are never deleted after retest, and the record shows fail, fix, and pass.
- **Punch list discipline.** Each open item has an owner, a due date, and a closure method. Acceptance with open items requires an explicit statement of which items remain and their consequences.

### Training and Handover

SAT usually coincides with the transfer of responsibility to the customer's operations and maintenance teams.

- **Operator training** on normal operation, alarm response, abnormal situations, and recovery procedures.
- **Maintenance training** on diagnostics, device replacement, backup and restore, and the safe use of engineering tools.
- **Documentation handover**: as-built drawings, manuals, functional description, I/O lists, cause and effect matrices, network diagrams, and test records.
- **Software and archive handover**: final project files, backups, licenses, passwords and keys under the customer's secret-management process, and the baseline checksum record.
- **Spare parts and tools list** with recommended spares and required engineering software.
- **Support arrangements**: warranty period, response times, and escalation contacts.
- **Operating and change procedures**: how future changes are requested, tested, approved, and archived.

### Remote and Staged Acceptance

Large or geographically distributed projects often run SAT in stages.

| Approach | Description | Considerations |
| --- | --- | --- |
| Area-by-area SAT | Acceptance by plant area or line as each becomes ready | Interfaces between areas need a defined integration test at the end |
| Phased SAT | Acceptance of a subset of functions at defined project milestones | Each phase has its own baseline and regression scope |
| Parallel SAT of independent skids | Separate skid packages accepted in parallel | A coordinator manages shared interfaces |
| Remote witnessing | Customer witnesses via video and shared screens | Evidence must be time-stamped and secure, and physical inspection remains necessary for installation checks |
| Seasonal or conditional tests | Tests dependent on process conditions that occur later | The open conditions are recorded as acceptance conditions |

Each stage should define what is accepted, what remains open, and how the stage baseline carries forward. [Inference: contract terms for partial acceptance and warranty start differ widely, so the commercial effect of staged acceptance should be confirmed against the contract.]

### Metrics and Planning

**Test effort.** A planning estimate for the field I/O verification can be built from point counts:

$$T_{IO} = \sum_k N_k\,t_k$$

where $N_k$ is the number of points of type $k$ and $t_k$ the time per point.

**Example**

[Inference: per-point times below are planning assumptions that depend on site distances, access, and crew size.]

| Point type | Count | Time per point | Subtotal |
| --- | --- | --- | --- |
| Digital inputs | 400 | 1.5 min | 600 min |
| Digital outputs | 200 | 2.0 min | 400 min |
| Analog inputs (5 test points each) | 100 | 8.0 min | 800 min |
| Analog outputs and control valves (5 test points each) | 40 | 12.0 min | 480 min |
| **Total** | 740 |  | **2280 min (38 h)** |

With two parallel crews, the field I/O phase takes about 19 hours before deviations and retests. This is considerably longer than the same count in a workshop, because field distances, access, device settling, and coordination add time per point.

**Quality metrics.**

$$FPY = \frac{N_{pass,1st}}{N_{executed}} \times 100$$

where $FPY$ is the first-pass yield, the share of tests that passed on the first execution.

$$\rho_{dev} = \frac{N_{dev}}{N_{IO}/100}$$

where $\rho_{dev}$ is the deviation density per 100 I/O points.

$$C_{req} = \frac{N_{req,tested}}{N_{req,total}} \times 100$$

where $C_{req}$ is requirements coverage.

| Metric | Interpretation |
| --- | --- |
| First-pass yield | A low value suggests incomplete pre-commissioning or an immature installation |
| Deviation density and root-cause domain mix | Shows whether defects lie in software, installation, instruments, or interfaces |
| Open deviation age and closure rate | Indicates whether the project can close on schedule |
| FAT-escaped defects | Defects found at SAT that a FAT test should have caught, which feeds back into FAT protocol quality |
| Requirements coverage | Untested requirements remain unverified |
| Retest ratio | A high ratio can signal weak change control or fixes that disturb existing behavior |

### Standards and Regulatory Context

| Reference | Relevance to SAT | Note |
| --- | --- | --- |
| IEC 62381 | Automation systems in the process industry: FAT, SAT, and SIT | Confirm current edition |
| IEC 62382 | Electrical and instrumentation loop check | Basis for loop check procedures |
| IEC 61511 and IEC 61508 | Functional safety: validation of safety instrumented systems | Follow the safety plan and the clause numbering in the applicable edition |
| ISO 13849-2 and IEC 62061 | Machinery safety control system validation | Applies to machine safety functions |
| IEC 60204-1 and NFPA 79 | Electrical equipment of machines, including verification | Local edition and amendments apply |
| IEC 62443 series | Industrial cybersecurity requirements | Project-specific selection of requirements |
| GAMP 5 and related regulations (for example, electronic records requirements) | Computerized system validation in regulated life-science industries | SAT evidence is often leveraged into qualification |
| ISO/IEC/IEEE 29119 | Software testing concepts and documentation | Useful for structuring test documentation |

In validated environments, SAT protocols are formally reviewed and approved before execution, deviations follow a controlled procedure, and results enter the validation package with traceability from requirement through test to evidence. Site-specific regulations, such as hazardous-area and local electrical codes, may impose inspection and certification requirements that run alongside SAT.

### Worked Scenario

**Context.** A water treatment plant installs a new control system for a three-pump booster station, with a level transmitter in the reservoir, discharge pressure and flow transmitters, motorized isolation valves, a variable frequency drive on each pump, and a link to the plant SCADA through a third-party gateway. The FAT was completed at the integrator's workshop with simulated field signals. SAT runs over four days.

**Day 1: readiness and installation verification.**

1. Site readiness review: mechanical and electrical completion certificates, permits, and calibration certificates verified.
2. Baseline check: controller program and HMI project compared with the FAT-released archive, with checksums matching the manifest.
3. Hardware inspection and configuration verification after transport.
4. Field I/O and loop verification of 520 points against the field devices.

**Day 2: device and functional testing.**

1. Drive and valve checks (direction of rotation, stroke, feedback).
2. Pump sequencing, duty and standby changeover, using water from the reservoir.
3. Alarm and interlock tests with real initiators.

**Day 3: interfaces and safety.**

1. Gateway and SCADA data exchange tests with the plant system supplier.
2. Network redundancy and device failure tests.
3. Safety function validation for the high-high pressure trip and the emergency stop.

**Day 4: recovery, performance, and handover.**

1. Power failure, UPS transfer, and restart tests.
2. A continuous eight-hour demonstration run.
3. Backup and restore demonstration, final archive, and operator training sign-off.

**Output**



```
SAT RESULT SUMMARY — Booster Station (software v2.1.0, FAT baseline v2.1.0)

Category                            Executed  Passed 1st  Failed  Final
--------------------------------------------------------------------
Installation and configuration            14          13       1   PASS
Field I/O and loops (points)             520         498      22   PASS
Device and drive checks                   30          27       3   PASS
Functional logic with water               38          33       5   PASS
Interfaces to external systems            16          12       4   PASS
Safety function validation                10           9       1   PASS
Communications and redundancy             12          11       1   PASS
HMI and SCADA                             24          22       2   PASS
Power failure and recovery                 9           9       0   PASS
Performance and reliability run            3           3       0   PASS
--------------------------------------------------------------------
Total test cases (excl. I/O points)      156         139      17

First-pass yield (test cases):  89.1 %
Open deviations at close:       Category C = 3 (punch list, due within 30 days)
```

**Selected deviations.**

| ID | Category | Root-cause domain | Description | Resolution |
| --- | --- | --- | --- | --- |
| SAT-003 | A | Wiring | Discharge pressure transmitter PT-302 value was displayed on the tag of PT-303 because the cores were swapped in a junction box | Cables corrected by the electrical contractor, loop retested, and related loops in the same junction box rechecked |
| SAT-009 | B | Software | Pump 3 did not restart automatically after power recovery because a restart permissive depended on a retentive bit that was cleared on cold restart | Logic corrected under change control, restart tests and duty/standby tests repeated and passed |
| SAT-012 | B | Interface | Flow value sent to the plant SCADA was scaled in m³/h, while the SCADA expected l/s | Mapping agreed jointly and corrected on the SCADA side, with data retested end-to-end |
| SAT-014 | A | Safety | Measured response time of the high-high pressure trip (valve closure command) was above the specified limit because the trip used a slow task | Logic moved to a faster task, response remeasured with a logger and confirmed within the requirement |
| SAT-018 | C | Documentation | Network diagram did not show the added managed switch | Added to the punch list and corrected in the as-built package |

After closure, the integrator generated a new checksum manifest of the archive, which listed changes corresponding exactly to the approved fixes. The final software, HMI project, and switch configurations were archived, the SAT certificate was signed by both parties, and the system was handed over for operation with three Category C items carried on the punch list.

### Pitfalls and Remedies

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Starting SAT before installation is complete | Test time is spent on construction defects, schedule overruns | Enforce readiness criteria and sign-offs from contractors |
| Treating SAT as a repeat of FAT | Wasted time and missed site-specific risks | Focus on the installed field, utilities, interfaces, and process behavior |
| Uncontrolled site changes | The accepted system differs from the tested system | Change control, retesting, and checksum comparison |
| Online changes not saved to the master project | Archive does not match the running controller | Upload and reconcile after each change, then verify by comparison |
| Forces and overrides left active | Hazardous or unexpected behavior in operation | Maintain an override register and verify removal before acceptance |
| Third-party supplier unavailable | Interface tests blocked or incomplete | Schedule interface partners in advance and agree a coordinator |
| Testing with real hazardous product too early | Safety and product risk | Use substitute media and stage the introduction of product |
| Safety validation by simulation only | False confidence in the installed safety function | Validate end-to-end with real devices where the safety plan requires, and document any limitation |
| Vague acceptance criteria | Disputes over pass and fail | Define measurable criteria and tolerances in the approved protocol |
| Unclear responsibility for site defects | Delayed repairs and cost disputes | Record the root-cause domain and responsible party in each deviation |
| Compressed schedule drives corners cut | Hidden defects reach operation | Protect critical tests, prioritize by risk, and record any deferred tests as open items |
| Operators not involved | Poor usability and weak ownership | Include operations in witnessing and training |
| No final archive reconciliation | Cannot trust the as-accepted baseline | Compare the live system with the archive before sign-off |

### Best Practices Checklist

1. Start from a verified FAT baseline, and confirm its identity on site before testing.
2. Define SAT scope around what only the site can prove, and list FAT-limited items explicitly.
3. Enforce readiness criteria, permits, and isolation before any test that could move equipment.
4. Test in stages, from devices to groups to sequences to the whole plant.
5. Use real initiators and real equipment wherever it is safe, and document every substitution.
6. Use substitute media for early process trials.
7. Make every test objective, repeatable, and traceable to a requirement.
8. Record the root-cause domain and responsible party of each deviation.
9. Control every change, update the master project, and repeat affected tests after a fix.
10. Maintain registers of forced values, overrides, and temporary changes, and clear them before acceptance.
11. Validate safety functions end to end and record the baseline for later proof testing.
12. Involve operations and maintenance in testing and training.
13. Archive the as-accepted software and documentation, and verify it against the live system.
14. Keep a visible punch list with owners and dates, and do not mix it with accepted evidence.

**Key Points**

- SAT is the formal, witnessed verification that the installed PLC-based system, with real field devices, utilities, and interfaces, meets its requirements and can be accepted for operation.
- SAT complements FAT: FAT proves the delivered control system in the workshop, while SAT proves installation, integration, and real-environment behavior.
- Entry criteria (mechanical and electrical completion, verified baseline, permits, calibrated equipment) and exit criteria (no open critical deviations, signed report, final archives) control the test window.
- Site safety, permit-to-work, staged energization, and substitute media are essential parts of SAT planning.
- Loop checks with real devices expose wiring, instrument, and tagging errors that workshop simulation cannot find.
- Functional, communication, interface, and recovery tests are run on real equipment, with attention to third-party systems and utilities.
- Safety functions are validated end to end against the safety plan, with response times measured and the safety program identity recorded.
- Configuration control through checksums, change records, online-change reconciliation, and regression retesting keeps the accepted baseline trustworthy.
- Deviations are categorized, attributed to a root-cause domain, retested, and closed, with concessions and punch lists recorded formally.
- SAT leads into commissioning, performance proving, and qualification, and it does not replace them.

**Conclusion**

Site Acceptance Testing is the point at which a control system proves itself in the environment it was built to serve. Its value depends on thorough readiness checks, a safe and staged test approach, objective protocols, disciplined configuration control, and clear responsibility for every defect found. A well-run SAT closes the gap between a system that passed in the workshop and a system the operations team can trust, and it leaves a verified baseline, complete records, and trained people behind for the plant's operating life.

**Next Steps**

- Build a SAT protocol template with traceability fields, root-cause domain, responsible party, and signature blocks.
- Create a site readiness checklist that gates the start of formal testing.
- Automate loop check sheet generation and result evaluation from the I/O list.
- Prepare a baseline verification procedure that compares the live controller, HMI, and archives with the FAT manifest.
- Establish an override and force register with a mandatory clearance step before acceptance.
- Define the performance and reliability demonstration criteria with the customer before SAT begins.

**Related Topics**

- Factory Acceptance Testing
- Site Integration Testing
- Pre-Commissioning and Cold Commissioning
- Loop Check Procedures
- Cause and Effect Matrix Development
- Functional Safety Validation of Safety Instrumented Systems
- Regression Testing for PLC Programs
- Software Configuration Management and Change Control for PLC Projects
- Cybersecurity Hardening and Verification for Control Systems
- Computerized System Validation in Regulated Industries
- Commissioning and Start-up Procedures
- Operator and Maintenance Training for Control Systems