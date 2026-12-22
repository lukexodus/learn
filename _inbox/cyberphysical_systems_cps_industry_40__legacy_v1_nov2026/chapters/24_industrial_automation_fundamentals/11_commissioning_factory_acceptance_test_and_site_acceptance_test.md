## Commissioning, Factory Acceptance Test, and Site Acceptance Test


### Overview

**Commissioning** is the structured process of verifying, testing, adjusting, and documenting that an installed automation system (instrumentation, PLC/DCS control, SCADA/HMI, drives, robots, networks, safety systems) performs according to its design intent and the owner's requirements, and of handing it over in a state ready for operation. **Factory Acceptance Test (FAT)** is the formal test of the system at the supplier's premises, before shipment, against the approved specification. **Site Acceptance Test (SAT)** is the formal test of the system after installation at the owner's site, with real field devices, utilities, and (where possible) real process conditions.

The three activities form a verification chain. FAT finds defects while they are cheap to fix and while the system is still under the supplier's control. Pre-commissioning and commissioning prove the installation. SAT proves that the complete system, in its real environment, meets the contractual and operational criteria. In **Cyber-Physical Systems (CPS)** and **Industry 4.0** plants, this chain increasingly includes **virtual commissioning** (testing control software against a simulation model), network and cybersecurity verification, and structured digital handover.

**Key Points**

- Each test level has a distinct purpose: FAT verifies the **system against specification**, SAT verifies the **system in its operating environment**, and commissioning verifies the **installation and process behavior**.
- Tests are **planned, written, approved, witnessed, and recorded**. An unwritten test provides no contractual or regulatory evidence.
- Every test case traces to a **requirement** (URS, FDS, safety requirements, and cybersecurity requirements).
- Defects are managed through a **punch list** with categories, owners, and closure evidence, and changes are managed through **Management of Change (MOC)**.
- Safety functions, alarms, interlocks, and failure behavior receive more test effort than normal-operation behavior, because they are rarely exercised in operation.
- The software baseline tested at FAT must be the baseline installed at site, with any difference controlled and regression-tested.

---

### Foundational Terms

| Term | Concise Definition |
| --- | --- |
| **Pre-commissioning** | Static checks (no process medium, often de-energized or low energy) of installation correctness: wiring, continuity, insulation, calibration, loop checks. |
| **Commissioning** | Dynamic checks with energy or process medium: equipment run tests, loop tuning, sequence and interlock verification, start-up. |
| **Mechanical completion** | Formal state in which installation is complete and inspected against drawings, ready to begin pre-commissioning. |
| **Ready for Start-Up (RFSU)** | Gate confirming that all prerequisites (safety, permits, training, procedures, punch items) are in place before introducing hazardous energy or material. |
| **FAT** | Factory Acceptance Test at the supplier site. |
| **SAT** | Site Acceptance Test at the owner site. |
| **SIT** | Site Integration Test: verification of interfaces between multiple systems or packages. |
| **IQ / OQ / PQ** | Installation, Operational, and Performance Qualification in regulated (GxP) industries. |
| **Loop check** | End-to-end verification of the signal path from field device to operator display (and back for outputs). |
| **Functional test** | Verification of a function (interlock, sequence, alarm) against its specification. |
| **Punch list** | Register of defects and incomplete items with owner, priority, and closure status. |
| **Deviation / non-conformance** | A test result that differs from the expected result. |
| **Witness / hold point** | A test step that the owner or an inspector must observe (witness) or approve before work continues (hold). |
| **Simulation (SIL/HIL)** | Software-in-the-loop (controller code runs against a software plant model) and hardware-in-the-loop (real controller hardware runs against a real-time model). |
| **Baseline** | Approved, version-controlled snapshot of software and documents. |
| **URS / FDS / SDS** | User Requirement, Functional Design, and Software Design Specifications. |
| **SIF / SIL** | Safety Instrumented Function / Safety Integrity Level. |
| **As-built** | Documentation updated to match the installed system. |

---

### Position in the Project Lifecycle

```mermaid
flowchart LR
    DES[Detailed design: FDS, SDS, I/O list] --> BUILD[Build: panels and software]
    BUILD --> UT[Module and integration tests, simulation]
    UT --> FATPREP[FAT preparation: protocol, rig, approvals]
    FATPREP --> FAT[Factory Acceptance Test]
    FAT --> REL[Release for shipment]
    REL --> INST[Installation and mechanical completion]
    INST --> PRE[Pre-commissioning: static checks, loop checks]
    PRE --> COM[Commissioning: dynamic checks, tuning, safety tests]
    COM --> RFSU[Ready for start-up gate]
    RFSU --> SU[Start-up and performance test]
    SU --> SAT[Site Acceptance Test]
    SAT --> ACC[Acceptance and handover]
    ACC --> OPS[Operation and warranty]
```

In practice, SAT is sometimes executed in stages interleaved with commissioning, with the final signed SAT performed after the performance run. The contract should state whether SAT precedes or follows the performance test and what constitutes acceptance [Unverified: sequencing differs between industries and contracts].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 300" width="100%" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="530" y="20" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Test and Acceptance Chain (svg_diagram)</text>
<rect x="20" y="40" width="300" height="200" fill="#eef3fb" stroke="#333" stroke-width="1.5" />
<rect x="380" y="40" width="300" height="200" fill="#e9f6ec" stroke="#333" stroke-width="1.5" />
<rect x="740" y="40" width="300" height="200" fill="#f6eaf6" stroke="#333" stroke-width="1.5" />
<line x1="320" y1="140" x2="378" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#tc_arr)" />
<line x1="680" y1="140" x2="738" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#tc_arr)" />
<g fill="#111" text-anchor="middle" font-weight="bold" font-size="14">
<text x="170" y="64">Supplier site: FAT</text>
<text x="530" y="64">Owner site: Commissioning</text>
<text x="890" y="64">Owner site: SAT and Handover</text>
</g>
<g fill="#111" font-size="12">
<text x="36" y="92">- Real controllers and HMI</text>
<text x="36" y="112">- Simulated field signals</text>
<text x="36" y="132">- Full functional and alarm tests</text>
<text x="36" y="152">- Safety logic and C&amp;E tests</text>
<text x="36" y="172">- Communication and redundancy</text>
<text x="36" y="192">- Punch list and signed release</text>
<text x="36" y="222" font-style="italic">Defects are cheapest to fix here</text>
<text x="396" y="92">- Installation inspection</text>
<text x="396" y="112">- Wiring, insulation, calibration</text>
<text x="396" y="132">- Loop checks, valve and motor tests</text>
<text x="396" y="152">- Loop tuning, sequence runs</text>
<text x="396" y="172">- Safety function validation</text>
<text x="396" y="192">- Ready-for-start-up review</text>
<text x="396" y="222" font-style="italic">Proves the installation</text>
<text x="756" y="92">- End-to-end functional proof</text>
<text x="756" y="112">- Real devices and utilities</text>
<text x="756" y="132">- Performance and availability run</text>
<text x="756" y="152">- Documentation and training audit</text>
<text x="756" y="172">- Final punch list closure</text>
<text x="756" y="192">- Signed acceptance certificate</text>
<text x="756" y="222" font-style="italic">Proves the system in its environment</text>
</g>
<text x="530" y="272" text-anchor="middle" fill="#333">Traceability: every test case links to a requirement; every deviation links to a punch item or MOC record</text>
</svg>

---

### Factory Acceptance Test (FAT)

#### Purpose and Scope

FAT demonstrates, under controlled conditions and before shipment, that the delivered hardware and software satisfy the approved functional specification. Its main benefits are early defect detection, the opportunity for the owner's operators and maintainers to see and learn the system, and a documented baseline for later comparison at site.

**Typical FAT scope**

- **Hardware inspection**: panel construction against drawings, component identification, labeling, wiring quality, earthing and bonding, IP rating, cleanliness, nameplates, and bill-of-materials comparison.
- **Power-up and diagnostics**: power supply redundancy, controller and network module health, firmware versions, time synchronization.
- **I/O verification**: every I/O point exercised through simulation (switches, resistor or signal-injection boxes, or a field-signal simulator) and verified at the HMI and in the controller.
- **Functional testing**: control loops (open and closed), sequences, modes (automatic, semi-automatic, manual, maintenance), interlocks, permissives, alarms, trips, and recipes.
- **Safety function testing**: every safety instrumented function and emergency stop path tested against the Cause and Effect (C&E) matrix, including response time where specified.
- **HMI and SCADA**: screen navigation, faceplates, trends, alarm lists, acknowledgement, user privileges, reports, and historian data collection.
- **Communications**: fieldbus and Ethernet networks, gateways, OPC UA and MQTT interfaces, redundancy failover, and interface to third-party packages (simulated or real).
- **Redundancy and failure behavior**: controller switchover, network cable removal, power loss and recovery, communication loss, and bad-signal handling (wire break, out-of-range).
- **Cybersecurity**: hardening baseline, default accounts removed, firewall rules, role-based access, logging, and backup and restore.
- **Documentation review**: drawings, manuals, datasheets, software documentation, and the traceability matrix.

#### FAT Preparation

1. **Agree on the FAT plan** early: scope, location, schedule, attendees, test environment, acceptance criteria, and the handling of deviations.
2. **Write the FAT protocol** from the FDS and C&E matrices, with each test case containing an ID, requirement reference, prerequisites, procedure steps, expected result, a space for actual result, pass/fail, tester and witness signatures, and date.
3. **Obtain owner approval of the protocol** before execution.
4. **Perform a pre-FAT (internal dry run)** by the supplier. Defects found in the dry run are fixed before the owner arrives, so witness time is spent on verification and not on debugging.
5. **Freeze the software baseline** and record version identifiers of controller programs, HMI projects, libraries, firmware, and configuration files. Changes after freeze go through change control.
6. **Prepare the test environment**: a process or machine simulator where practical, signal simulation hardware, network test tools, calibrated meters, and a test data set.
7. **Prepare attendees**: operator, maintenance, process, safety, and IT/OT security representatives.

#### FAT Execution

- Run tests in the **order of protocol**, record actual results, and take evidence (screenshots, trend exports, logs, photographs).
- Classify each deviation. A common scheme is:

| Category | Meaning | Treatment |
| --- | --- | --- |
| **A** | Safety-critical or blocks operation or further testing | Must be corrected and retested before shipment |
| **B** | Functional defect with workaround or limited impact | Must be closed before site start-up or handover (as agreed) |
| **C** | Minor, cosmetic, or documentation | Closed within an agreed period |

The scheme is project-specific; contracts define the exact categories and closure deadlines.

- **Regression rule**: after any correction, retest the failed test and all tests that could be affected by the change. Record the affected scope.
- **Daily review**: summarize passed, failed, and open tests, and agree the next day's plan.

#### FAT Completion and Release

- All Category A items closed and retested. Open B and C items listed with owners and dates.
- **Signed FAT report** with attached protocols, deviation log, and evidence.
- **Software baseline archived** (project files, libraries, configuration, hash values) and tagged as the FAT release.
- **Shipping inspection and packaging**: protective measures, shock and humidity indicators if required, and documentation.
- **Release for shipment** certificate signed by supplier and owner.

#### FAT Protocol Template

| ID | Requirement | Prerequisite | Procedure | Expected result | Actual result | Pass/Fail | Tester / Witness / Date |
| --- | --- | --- | --- | --- | --- | --- | --- |
| FAT-010 | REQ-002 | Tank T-101 in Automatic, XV-101 open | Force LSHH-102 to tripped state | XV-101 de-energizes within 2 s; alarm "T-101 level high-high" at HMI with correct priority and time stamp |  |  |  |
| FAT-011 | REQ-004 | P-101A running as duty | Inject motor fault on P-101A | High priority alarm; P-101B starts within 5 s; HMI shows duty change |  |  |  |
| FAT-012 | REQ-007 | Redundant controllers in sync | Remove power from primary controller | Standby takes over without output bumps; diagnostic alarm raised |  |  |  |
| FAT-013 | REQ-009 | Operator logged in | Attempt to change a setpoint limit without Engineer privilege | Change rejected; event logged with user ID |  |  |  |

#### Simulation-Based FAT

For large systems, field signals are provided by a **plant simulator**: a model of the process or machine that responds to controller outputs and generates sensor inputs. Levels of fidelity range from simple signal replay to dynamic first-principles models. Simulation allows testing of scenarios that are dangerous or impractical on real equipment (overfill, runaway, loss of cooling), repeatable regression runs, and operator training before start-up. Model validity limits what simulation proves, so FAT results must be confirmed on the real plant at SAT [Inference: simulation fidelity is project-dependent].

---

### Installation and Pre-Commissioning

Pre-commissioning checks verify that the installation matches the design before energy or process medium is introduced.

| Check | Purpose | Typical Method |
| --- | --- | --- |
| **Visual and construction inspection** | Equipment installed per drawings, supports, orientation, accessibility | Walkdown with marked-up drawings |
| **Cable continuity and identification** | Correct termination, tag identification | Continuity tester, ferrule and label inspection |
| **Insulation resistance** | Detect damaged insulation, moisture | Insulation tester at a voltage appropriate for the cable and equipment rating (the test voltage and minimum value follow the applicable standard and manufacturer limits) |
| **Earthing and bonding** | Safety and EMC | Earth resistance and bonding continuity measurement |
| **Power supply checks** | Voltage, polarity, phase rotation, protection settings | Multimeter, phase sequence meter, relay settings review |
| **Instrument calibration** | Accuracy of field devices | Calibrator against reference standard, as-found and as-left records |
| **Network verification** | Link quality, topology, addressing, speed, duplex | Cable certifier, switch diagnostics, IP plan check |
| **Loop checks** | Signal path, scaling, units, alarms | Signal injection or process simulation |
| **Valve and actuator checks** | Direction, stroke, travel time, fail-safe position | Manual and commanded stroke, stopwatch or trend capture |
| **Motor checks** | Rotation direction (uncoupled), protection, feedback | Bump test, protection injection |
| **Safety device checks** | Emergency stop, interlock switches, light curtains, safety relays | Functional test per safety plan |

#### Loop Check

A loop check verifies the complete path of one signal. For an **analog input** loop with calibrated range $LRV$ to $URV$ and 4–20 mA signal $I$:

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

The percent error against the expected value, expressed as a percent of span, is:

$$e_{\%} = \frac{PV_{measured} - PV_{expected}}{URV - LRV}\times 100$$

**Example**

A level transmitter LT-101 is ranged 0–5 m. Injecting 12 mA should display 2.5 m. If the HMI shows 2.52 m, the error is $(2.52 - 2.50)/5 \times 100 = 0.4\%$ of span, which passes a ±0.5% of span tolerance (tolerance values are set per project). A 5-point check at 4, 8, 12, 16, and 20 mA confirms linearity.

For **analog outputs** (for example a control valve), command 0%, 25%, 50%, 75%, and 100% from the HMI, measure the output current and confirm valve position feedback. For **digital signals**, toggle each contact or command and confirm the state change, tag, description, and alarm text at the HMI.

**Fail-safe checks** are part of the loop check: disconnect the signal and confirm that a wire-break alarm is raised and that the controller takes the defined safe action. Under NAMUR NE 43 style conventions, signals below roughly 3.6 mA or above 21 mA are treated as failures, with exact thresholds depending on the device [Unverified: thresholds vary by device and configuration].

**Example**

A script that checks a recorded loop-check data set against tolerance and prints a summary:

```python
LRV, URV = 0.0, 5.0          # meters
TOL_PCT_SPAN = 0.5           # allowed error, percent of span

# (injected mA, displayed value at HMI in meters)
readings = [(4.0, 0.00), (8.0, 1.25), (12.0, 2.52), (16.0, 3.74), (20.0, 5.03)]

def expected_pv(i_ma):
    return LRV + (i_ma - 4.0) / 16.0 * (URV - LRV)

all_pass = True
for i_ma, shown in readings:
    exp = expected_pv(i_ma)
    err = (shown - exp) / (URV - LRV) * 100.0
    ok = abs(err) <= TOL_PCT_SPAN
    all_pass &= ok
    print(f"{i_ma:5.1f} mA  expected {exp:5.2f} m  shown {shown:5.2f} m  "
          f"error {err:+5.2f}% span  {'PASS' if ok else 'FAIL'}")

print("LOOP RESULT:", "PASS" if all_pass else "FAIL")
```

**Output**

```text
  4.0 mA  expected  0.00 m  shown  0.00 m  error +0.00% span  PASS
  8.0 mA  expected  1.25 m  shown  1.25 m  error +0.00% span  PASS
 12.0 mA  expected  2.50 m  shown  2.52 m  error +0.40% span  PASS
 16.0 mA  expected  3.75 m  shown  3.74 m  error -0.20% span  PASS
 20.0 mA  expected  5.00 m  shown  5.03 m  error +0.60% span  FAIL
LOOP RESULT: FAIL
```

The 20 mA point exceeds the ±0.5% tolerance, so the loop fails. Typical causes are an incorrect scaling parameter, a transmitter calibration error, or input module offset. The fix is applied, and the whole loop is retested, since a scaling correction changes the whole curve.

---

### Commissioning (Dynamic Phase)

#### Typical Sequence

1. **Energization and utilities**: power distribution, UPS, instrument air, cooling water, and network infrastructure brought into service in a defined order with permits and isolation records.
2. **Subsystem run tests**: individual motors, pumps, conveyors, drives, and actuators run uncoupled or without product, then coupled and loaded.
3. **Water or inert-medium runs** (process plants): the plant is operated with a safe surrogate medium to verify hydraulics, instrument response, control loops, and sequences without hazardous product.
4. **Control loop tuning**: loops are tuned against real dynamics, with step tests recorded.
5. **Sequence and interlock verification**: sequences run step by step, including abort, hold, and restart behavior.
6. **Safety function validation**: each SIF is triggered end to end (sensor to final element) and its action and response time measured, as part of the overall safety validation.
7. **Alarm verification**: alarm limits, priorities, and suppression logic checked against the alarm philosophy.
8. **Ready for Start-Up (RFSU) review**: a gate confirming that mechanical, electrical, safety, operations, and documentation prerequisites are met.
9. **Start-up with product** and ramp to design rates.
10. **Performance test**: sustained operation at target conditions to prove capacity, quality, and availability.

#### Control Loop Tuning During Commissioning

For a process modeled as first-order plus dead time (FOPDT), the plant has gain $K$, time constant $\tau$, and dead time $\theta$. A step test on the controller output yields these parameters. One widely used set of PI tuning rules (a lambda or IMC style) is:

$$K_c = \frac{\tau}{K\,(\lambda + \theta)},\qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant (a larger $\lambda$ gives a slower but more robust response). A common starting guideline is $\lambda \ge \theta$ to $3\tau$ depending on robustness needs [Unverified: choice of λ is application dependent].

**Example**

A step test on a flow loop gives $K = 0.8$ (% PV per % output), $\tau = 6$ s, $\theta = 1$ s. Choosing $\lambda = 3$ s: $K_c = 6/(0.8 \times (3+1)) = 1.875$ and $T_i = 6$ s. The tuning is verified with a setpoint step and a disturbance step, checking overshoot, settling time, and output saturation, and the final tuning parameters are recorded in the as-built documentation.

#### Safety Function Validation

Safety validation proves that each safety function achieves its specified safe state within the required time under realistic conditions. For each SIF the record includes:

- trigger condition and how it was initiated (real process condition, simulated at the sensor, or injected at the logic solver),
- actions observed at each final element,
- measured **response time** compared with the process safety time requirement,
- bypass and reset behavior,
- alarm and logging behavior,
- proof-test procedure confirmed to be executable.

The response time budget must satisfy:

$$t_{sensor} + t_{logic} + t_{actuator} \le t_{process\ safety\ time}$$

(with the allowance and margin defined in the safety requirements specification).

**Example**

If the process safety time for a high-high level trip is 5 s, with sensor and transmitter response 0.5 s, logic solver scan and processing 0.1 s, and valve closing time measured at 2.6 s, the total is 3.2 s, which is within the limit. A valve closing time of 4.8 s would give 5.4 s and fail, requiring a faster valve or different design.

Testing is done to a **safety validation plan**, with the safety system's override and bypass states recorded and restored. Validation must also confirm that the as-installed configuration matches the verified design, including voting arrangements and trip setpoints.

#### Start-Up Prerequisites

| Area | Typical Prerequisite |
| --- | --- |
| **Construction** | Mechanical completion certificates, punch items of Category A closed |
| **Safety** | Hazard review actions closed, safety systems validated, permits and isolation procedures in place, emergency response briefed |
| **Operations** | Operating procedures approved, operators trained, staffing planned |
| **Maintenance** | Spares available, maintenance plans loaded |
| **Control system** | Software baseline verified, backups taken, alarm configuration approved, cybersecurity measures active |
| **Regulatory** | Required permits, certificates, and notifications obtained |

---

### Site Acceptance Test (SAT)

#### Purpose and Scope

SAT confirms that the installed and commissioned system meets the contractual acceptance criteria in its real environment: real field devices, real utilities, real operators, and real process or product. It is the owner's formal decision point for accepting the system.

**SAT focuses on aspects FAT could not prove:**

- correct behavior with real field signals, noise, timing, and real process dynamics;
- integration with other site systems (plant network, MES, historian, other packages);
- environmental effects (temperature, vibration, EMC);
- performance at target throughput and quality;
- availability over the agreed test window;
- operator interaction under realistic conditions;
- completeness of documentation, training, and spares.

#### SAT Structure

| Stage | Content |
| --- | --- |
| **SAT preparation** | Confirm commissioning completion, closure of agreed punch items, availability of protocol, personnel, and process conditions |
| **Baseline verification** | Compare the installed software, firmware, and configuration with the FAT-released baseline and any approved changes |
| **Repeat of key FAT tests** | Safety functions, alarms, redundancy, and critical sequences re-run with real devices (a subset, selected by risk) |
| **Integration tests (SIT)** | Interfaces to other systems exercised end to end, including data content, timing, and failure behavior |
| **Operational scenarios** | Start-up, normal operation, product or recipe change, shutdown, emergency shutdown, restart after trip, power failure recovery |
| **Performance test** | Run at target conditions for a defined duration; measure throughput, quality, energy, and availability |
| **Documentation and training audit** | As-built accuracy, manuals, backups, training records |
| **Acceptance** | Signed SAT report and acceptance certificate, with the remaining punch list and warranty terms |

#### Software Baseline Verification

Before SAT, confirm that what runs on the controller is the approved release. Approaches include comparing the controller's program with the archived baseline using the engineering tool's comparison function, checking version and checksum identifiers recorded at FAT, and reviewing the change log between FAT release and SAT.

**Example**

A script that compares a manifest of file hashes recorded at FAT with hashes computed at site:

```python
import hashlib, json, pathlib

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def verify(manifest_path, root):
    manifest = json.loads(pathlib.Path(manifest_path).read_text())
    problems = []
    for rel, expected in manifest["files"].items():
        p = pathlib.Path(root) / rel
        if not p.exists():
            problems.append(f"MISSING  {rel}")
        elif sha256(p) != expected:
            problems.append(f"MODIFIED {rel}")
    return problems

# manifest.json example content:
# {"release": "FAT-1.4.0", "files": {"plc/main.project": "ab12...", "hmi/screens.bin": "cd34..."}}
issues = verify("manifest.json", "./site_backup")
print("BASELINE MATCH" if not issues else "\n".join(issues))
```

Any difference must have an approved change record, and the affected functions must be regression-tested. Engineering tool comparison remains the primary method for live controller content, and hash checks verify the archived exports.

#### Performance and Availability Testing

Contracts commonly specify a **performance test** at design rate for a continuous period, and an **availability** target. Availability is:

$$A = \frac{T_{up}}{T_{up} + T_{down}}$$

or, from reliability data, $A = MTBF/(MTBF + MTTR)$.

**Example**

During a 72 h test, the plant ran 70.2 h at or above the required rate. Downtime of 1.8 h was due to a pump trip. Then $A = 70.2/72 = 97.5\%$. If the contract requires 98%, the test fails or is extended, unless the downtime is classified as excluded (for example, external utility failure or an owner-caused stop). The **definition of downtime, exclusions, and test duration** must be written in the contract before testing.

For discrete machines, the test often uses **Overall Equipment Effectiveness (OEE)** components or a **run-at-rate test**:

$$OEE = A \times P \times Q,\quad P = \frac{\text{produced count}}{\text{ideal rate}\times \text{run time}},\quad Q = \frac{\text{good count}}{\text{produced count}}$$

**Example**

A packaging line runs 480 min with 30 min of stops (so $A = 450/480 = 0.9375$), produces 52,000 packs at an ideal rate of 120 packs/min ($P = 52{,}000/(120\times450) = 0.963$), of which 51,300 are good ($Q = 0.987$). Then $OEE \approx 0.9375\times0.963\times0.987 \approx 0.891$ (89.1%).

Statistical acceptance may be used for quality outputs, such as sampling plans or process capability. A capability index is:

$$C_{pk} = \min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ the process mean, and $\sigma$ the process standard deviation. A target such as $C_{pk} \ge 1.33$ is common, but the required value is contract- and industry-specific [Unverified: target varies by industry].

#### Acceptance Criteria and Certificates

Acceptance criteria are objective, measurable, and agreed in advance. Typical criteria:

- all Category A and B punch items closed (or accepted with owner's written concession);
- all mandatory SAT test cases passed, with traceable evidence;
- performance and availability targets met within the agreed test window;
- documentation, software backups, and training delivered and accepted;
- safety validation and cybersecurity checks completed and signed.

Outcome types: **accepted**, **accepted with conditions** (remaining items with dates and owners), or **rejected** (retest required). Acceptance usually triggers the start of the **warranty period** and the transfer of risk and custody, so legal and commercial terms should be reviewed by the responsible parties [Unverified: contract-specific].

---

### Comparison of FAT, Commissioning, and SAT

| Aspect | FAT | Commissioning | SAT |
| --- | --- | --- | --- |
| **Location** | Supplier site | Owner site | Owner site |
| **Field devices** | Simulated (or a sample of real devices) | Real | Real |
| **Process medium** | None (simulation) | Surrogate or real | Real |
| **Primary goal** | Verify against specification before shipment | Prove installation and bring into operation | Prove system in operating environment and accept |
| **Main evidence** | Signed FAT report, deviation log | Checksheets, loop checks, tuning records, safety validation records | Signed SAT report, performance results, acceptance certificate |
| **Typical findings** | Logic errors, missing alarms, HMI faults, wiring errors in panels | Installation faults, calibration, wiring, tuning, mechanical issues | Integration issues, performance shortfalls, documentation gaps |
| **Cost of correction** | Lowest | Medium to high | Highest |
| **Who leads** | Supplier, witnessed by owner | Contractor or integrator with owner | Owner with supplier support |
| **Contractual effect** | Release for shipment | Readiness for start-up | Acceptance, warranty start |

---

### Test Design and Management

#### Test Case Quality

A good test case is **specific, repeatable, traceable, and verifiable**:

- a unique ID and a reference to the requirement;
- explicit prerequisites and initial conditions;
- numbered steps that any competent tester can follow;
- an expected result with measurable values (time, level, state, message text);
- clear pass/fail criteria and a place for evidence references.

Weak: "Check that pump alarm works." Strong: "With P-101A running, inject a motor protection trip. Expected: alarm 'P-101A FAULT' with priority High appears at the HMI within 2 s, P-101B starts within 5 s."

#### Test Techniques for Control Software

| Technique | Application |
| --- | --- |
| **Requirements-based testing** | Each requirement has at least one test |
| **Boundary value testing** | Limits of ranges, thresholds, timers (just below, at, just above) |
| **State and transition testing** | Sequence steps, mode changes, abort and restart paths |
| **Fault injection** | Wire break, sensor out of range, communication loss, power cycle |
| **Negative testing** | Invalid operator entries, wrong sequence commands, unauthorized access |
| **Regression testing** | Re-run affected tests after a change |
| **Endurance / soak testing** | Long runs to expose memory, timer, or data-log issues |
| **Timing and load testing** | Scan time, network load, alarm floods, historian throughput |

**Alarm flood check.** A typical benchmark practice checks the number of alarms per operator per 10-minute window against guidance in alarm management standards (ISA-18.2 / IEC 62682), where a long-term average of roughly one alarm per 10 minutes is often cited as manageable [Unverified: benchmarks are guidance and vary by industry].

#### Coverage Tracking

Test coverage by requirement is:

$$Coverage = \frac{N_{requirements\ with\ passed\ tests}}{N_{requirements}}\times 100\%$$

**Example**

A project tracks pass status per requirement:

```python
tests = {                      # test id -> (requirements covered, result)
    "FAT-010": (["REQ-002"], "PASS"),
    "FAT-011": (["REQ-004"], "PASS"),
    "FAT-012": (["REQ-007"], "FAIL"),
    "FAT-013": (["REQ-009", "REQ-010"], "PASS"),
}
requirements = ["REQ-002", "REQ-004", "REQ-007", "REQ-009", "REQ-010", "REQ-011"]

status = {}
for tid, (reqs, res) in tests.items():
    for r in reqs:
        status.setdefault(r, []).append(res)

passed = [r for r in requirements if r in status and all(x == "PASS" for x in status[r])]
untested = [r for r in requirements if r not in status]
failed = [r for r in requirements if r in status and "FAIL" in status[r]]

print(f"Passed: {len(passed)}/{len(requirements)} "
      f"({len(passed)/len(requirements):.0%})")
print("Failed:", failed)
print("Untested:", untested)
```

**Output**

```text
Passed: 4/6 (67%)
Failed: ['REQ-007']
Untested: ['REQ-011']
```

Untested requirements are the highest hidden risk, since nothing demonstrates that they work.

#### Punch List and Deviation Management

```mermaid
stateDiagram-v2
    [*] --> Raised: Deviation found during test
    Raised --> Classified: Category A, B, or C assigned
    Classified --> Assigned: Owner and due date set
    Assigned --> Corrected: Fix implemented under change control
    Corrected --> Retest: Failed test and affected tests re-run
    Retest --> Closed: Pass with evidence attached
    Retest --> Assigned: Fail again
    Classified --> Concession: Owner accepts with written justification
    Concession --> Closed
    Closed --> [*]
```

A punch register records ID, description, location or tag, category, raised-by, date, owner, due date, status, closure evidence, and the linked test case. Metrics tracked during acceptance include the number of open items by category, closure rate, and retest failure rate.

**Example**

Deviation record:

| Field | Entry |
| --- | --- |
| ID | PL-0147 |
| Test case | FAT-012 |
| Description | Standby controller took 1.8 s to assume outputs after primary power loss; requirement is bumpless transfer within 0.5 s |
| Category | A |
| Root cause (preliminary) | Redundancy synchronization interval configured incorrectly |
| Corrective action | Correct configuration, document in change record CR-0058 |
| Retest scope | FAT-012 plus all redundancy and communication tests |
| Status | Closed after retest, evidence reference FAT-R-023 |

---

### Specific Domains

#### Process Plants (DCS/PLC and Instrumentation)

- Large I/O counts mean loop checks dominate effort. Planning uses a **loop check progress tracker** (by system or subsystem), and tooling often links the I/O list directly to checksheets.
- **Wet or surrogate-medium runs** commonly precede hazardous product introduction.
- **Hazardous area** installations require inspection of equipment markings, glands, bonding, and intrinsic safety loops before energization, following the applicable inspection standards.
- **Safety instrumented systems** are validated end to end, with proof-test procedures finalized at this point.

#### Discrete Manufacturing and Machines

- Motion axes require **homing, limit, direction, and tuning** verification, with following-error and resonance checks.
- **Robots**: tool center point and user frames, speed and zone limits, collision checks, and safety zone configuration are verified. Collaborative applications require validation of power and force limits against the risk assessment.
- **Vision systems**: lighting stability, calibration, and false reject and false accept rates over a representative sample.
- **Packaging and assembly lines**: format changeover, buffer behavior, and run-at-rate with production-grade materials.
- **Machine safety**: validation of guards, interlocks, light curtains, safe speed and torque limiting, and stopping time and distance measurements.

For a protective device, stopping performance is verified and the minimum safety distance is checked against:

$$S = K\,T + C$$

where $K$ is the approach speed, $T$ the total stopping time (device response plus machine stopping time), and $C$ an intrusion allowance (constants per ISO 13855 and edition-specific [Unverified: verify constants in the current standard]).

**Example**

A light curtain is mounted at 650 mm from the hazard. With $K = 1600$ mm/s and $C = 128$ mm, the maximum allowed total stopping time is $T = (650 - 128)/1600 = 0.326$ s. The measured stopping time (including response of the safety device and machine overrun) of 0.28 s passes. Stopping time is re-measured periodically because brake wear increases it.

#### Regulated (GxP) Environments

- Qualification is organized as **IQ** (installed as specified), **OQ** (operates as specified across operating ranges), and **PQ** (consistent performance under real conditions), following the approved validation plan and risk assessment.
- FAT and SAT results may be **leveraged** into qualification when the supplier's quality system and documentation meet the owner's requirements (a risk-based approach in line with GAMP 5 principles) [Unverified: leverage rules depend on the quality system and regulator expectations].
- Evidence meets **data integrity** expectations (attributable, legible, contemporaneous, original, accurate), with controlled test scripts, signed and dated entries, and audit trails for electronic records.

#### Network and Cybersecurity Acceptance

- **Network verification**: topology matches the architecture drawing, IP and VLAN plan implemented, redundancy protocols (such as RSTP, MRP, PRP, or HSR) tested by cable pull and device power-off with measured recovery time.
- **Network load test**: traffic and CPU load measured against design margins.
- **Security verification**: firewall rules match the approved rule set, unused ports and services disabled, default credentials removed, role-based access tested, remote access path tested, logging and time synchronization verified, and backups restored successfully on test hardware.
- **Interface tests** for OPC UA, MQTT, and similar links include certificate handling, authentication, and behavior on connection loss and reconnect.

Security acceptance follows the IEC 62443 approach to zones, conduits, and target security levels. Standard parts and editions should be confirmed for the contract [Unverified: edition-specific].

---

### Virtual Commissioning and Digital Tools

**Virtual commissioning** tests control software against a simulation model of the plant or machine before hardware exists or before shutdown windows open.

| Approach | Description | Typical Use |
| --- | --- | --- |
| **Model-in-the-loop (MiL)** | Control algorithm model tested against a plant model | Early control design |
| **Software-in-the-loop (SiL)** | Real control code (emulated controller) tested against a plant model | Logic and sequence verification, regression automation |
| **Hardware-in-the-loop (HiL)** | Real controller hardware connected to a real-time plant model through I/O or fieldbus | Timing, communications, and I/O-level checks |
| **Operator-in-the-loop** | Real HMI connected so operators train and review scenarios | Training, procedure validation |

**Benefits**: earlier defect detection, shorter site commissioning, safe testing of hazardous scenarios, repeatable regression tests, and early operator training. **Limits**: model effort and fidelity, and unmodeled effects such as real sensor noise, mechanical backlash, and installation faults. Simulation does not replace loop checks or SAT.

**Other digital tools**

- **Electronic test management**: test cases, results, evidence, and punch items stored in a database linked to requirements, with dashboards for progress and automatic report generation.
- **Tablet-based checksheets and loop-check apps** capture results at the instrument with timestamps and photos, reducing transcription errors.
- **Automated regression testing**: test scripts drive the simulation or the HMI, and results are compared automatically after every software change.
- **Digital twin synchronization**: commissioning data (as-left calibration, tuning parameters, device firmware) updates the twin and the asset register, producing an accurate as-built digital record.
- **Remote FAT/SAT participation**: video, screen sharing, and remote witnessing reduce travel but require secure access, clear evidence capture, and agreement from all parties that remote witnessing satisfies contractual requirements [Unverified: acceptance of remote witnessing varies by contract and regulator].
- **Data-driven commissioning analytics**: trends of valve travel times, motor currents, vibration baselines, and loop performance recorded at commissioning serve as the **baseline signature** for later condition monitoring and predictive maintenance.

---

### Roles and Responsibilities

| Role | Typical Responsibilities |
| --- | --- |
| **Owner / operator** | Defines acceptance criteria, witnesses tests, provides operators and maintenance staff, accepts the system |
| **Supplier / system integrator** | Prepares and executes FAT, supports SAT, corrects defects, delivers documentation |
| **Contractor (installation)** | Mechanical and electrical installation, pre-commissioning support, punch closure |
| **Commissioning manager** | Plans and coordinates activities, controls the commissioning schedule and permits |
| **Control/software engineer** | Software baseline, tuning, defect correction, test support |
| **Instrument technician** | Calibration, loop checks, device fault finding |
| **Safety engineer / functional safety assessor** | Validation plan, safety function tests, assessment of results |
| **Process / production engineer** | Process performance verification, recipes, operating procedures |
| **Operations and maintenance staff** | Operability review, training, acceptance of procedures and spares |
| **IT/OT security specialist** | Network and security verification, access and remote-access control |
| **Quality / validation (regulated)** | Protocol approval, deviation review, qualification reports |

A **RACI matrix** assigns who is Responsible, Accountable, Consulted, and Informed for each test phase and deliverable. Authority to approve deviations and concessions should be defined before testing begins.

---

### Safety and Permit-to-Work During Testing

Commissioning and testing introduce hazards that normal operation controls do not cover: energization of new equipment, forced signals and bypasses, moving machinery under test, release of stored energy, and people working in unfamiliar conditions.

- **Permit-to-work and lockout/tagout** govern energization, isolation, and entry into hazardous areas.
- **Forced signals and bypasses** are logged in a **register**, kept to the minimum, time-limited, and removed with verification before start-up. A forgotten bypass or simulation flag is a classic cause of incidents.
- **Test modes** must not leave safety functions disabled. Where a safety function must be bypassed for testing, compensating measures (for example, additional personnel or temporary protection) are defined and approved.
- **Communication** between control room and field is controlled (radio protocol, clear stop-work authority).
- **Hazardous area rules** apply during testing: only appropriately certified test equipment in classified areas, with hot-work and gas-testing permits as required.
- **Start-up hazard review** confirms that residual risks have owners and controls before hazardous energy or material is introduced.

---

### Documentation and Handover

#### Evidence Package

| Item | Content |
| --- | --- |
| FAT protocol and report | Approved protocol, executed results, deviation log, signatures, evidence |
| Pre-commissioning checksheets | Insulation, continuity, earthing, calibration records |
| Loop check records | Per-loop results with tolerance and signatures |
| Equipment run test records | Motor, valve, drive, and conveyor tests |
| Tuning records | Loop parameters, step response evidence |
| Safety validation records | SIF test results, response times, bypass restoration confirmation |
| SAT protocol and report | Executed results, performance and availability data |
| Punch list | Closed items with evidence, open items with owners and dates |
| Software baseline | Archived source, projects, libraries, firmware, configuration, checksums |
| Backups | Verified controller, HMI, drive, and network device backups with restore procedure |
| As-built documents | Updated drawings, I/O list, loop diagrams, network diagrams, FDS and SDS as needed |
| Training records | Attendance, content, competence confirmation |
| Acceptance certificates | Mechanical completion, RFSU, SAT acceptance |

#### As-Built Reconciliation

During commissioning, many small changes are made (rewiring, scaling, parameter tuning, program fixes). The as-built process **captures every change** in a redline set, reconciles redlines against the controlled documents, and re-issues drawings and specifications with revision control. The final check compares the **running software and configuration** with the archived baseline and the **field installation** with drawings (a spot-check audit). Mismatches found later, during a fault or a migration project, are costly.

**Example**

Reconciliation summary by discipline:

| Discipline | Redlines collected | Incorporated | Open |
| --- | --- | --- | --- |
| Electrical schematics | 42 | 42 | 0 |
| Instrument loop diagrams | 31 | 29 | 2 |
| Software (change records) | 18 | 18 | 0 |
| HMI and alarm database | 9 | 9 | 0 |
| Network drawings | 5 | 4 | 1 |

Open items (3) remain on the handover list with owners and dates.

---

### Common Pitfalls and Remedies

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Untestable or missing requirements | Disputes at acceptance | Write measurable requirements and trace each to a test |
| FAT scheduled before software is stable | Witnessed tests turn into debugging | Pre-FAT dry run and entry criteria for starting FAT |
| Software changed after FAT without control | Unknown running version at site | Baseline freeze, change control, hash verification, regression tests |
| FAT shortened under schedule pressure | Defects found at site at higher cost | Defend FAT scope; prioritize by risk instead of cutting blindly |
| Simulation flags or bypasses left active | Safety functions disabled in operation | Bypass register, formal removal and verification before start-up |
| Loop checks done on paper only | Wrong scaling or tag mismatch in operation | End-to-end signal injection and HMI verification |
| Safety functions tested only by simulating at the logic solver | Sensor or final element faults missed | Test end to end, including the final element and response time |
| Incomplete punch list management | Open defects at handover | Central register, categories, owners, closure evidence |
| Undefined acceptance criteria | Argument over whether the system is "done" | Define measurable criteria and test windows in the contract |
| Performance test under unrepresentative conditions | Hidden capacity or quality problems | Test with real product, rates, and operators |
| No backups or untested backups | Long recovery after failure | Verified backup and restore test as an acceptance item |
| Documentation not updated | Inaccurate as-builts | As-built reconciliation as a gated deliverable |
| Insufficient operator involvement | Poor operability and low acceptance | Operators witness FAT, participate in SAT, and sign off procedures |
| Security checks skipped | Insecure system in service | Include hardening verification and security tests in FAT and SAT |

---

### Best Practices

**Key Points**

- Treat FAT, commissioning, and SAT as a **planned verification chain** with defined entry and exit criteria for each stage.
- Write and approve **test protocols before execution**, trace each test to a requirement, and keep objective evidence.
- Run an **internal dry run** before the witnessed FAT, and use simulation to test dangerous scenarios and enable regression testing.
- Put **safety functions, alarms, redundancy, and failure modes** first in the test priority, since they matter most and are least exercised in normal operation.
- Control the **software baseline**: freeze at FAT, verify at SAT, and regression-test every change.
- Manage defects through a **central punch register** with categories, owners, due dates, and retest evidence.
- Define **acceptance criteria, test durations, and downtime exclusions** in the contract, before testing begins.
- Keep a **register of forced signals and bypasses**, and verify their removal before start-up.
- Include **cybersecurity and network verification** as formal test items, and confirm that backups restore.
- Involve **operators, maintenance, and security staff** in test witnessing and procedure review.
- Capture **baseline signatures** (valve times, motor currents, vibration, loop performance) at commissioning for later condition monitoring.
- Close the loop with **as-built reconciliation**, structured digital handover, and lessons learned fed back into templates and libraries.

---

**Conclusion**

Commissioning, FAT, and SAT convert a design into a proven, accepted, operating system. FAT verifies the delivered system against its specification while correction is cheap, pre-commissioning and commissioning prove the installation and bring the plant or machine into controlled operation, and SAT demonstrates, with real devices and real process conditions, that acceptance criteria are met. Rigorous protocols, traceability to requirements, disciplined baseline and change control, thorough safety and security verification, and complete as-built documentation make the difference between a smooth start-up and a prolonged, costly stabilization. In Industry 4.0 and CPS contexts, virtual commissioning, automated regression testing, electronic test management, and structured digital handover extend these practices, turning the commissioning record into a living data asset that supports operations, maintenance, and future modernization.

**Related Topics**

- Test protocol design and requirements traceability
- Virtual commissioning, plant simulation, and hardware-in-the-loop testing
- Loop checking tools and instrument calibration practice
- Control loop tuning methods (FOPDT, IMC, lambda tuning)
- Functional safety validation (IEC 61511, IEC 61508) and proof testing
- Machine safety validation (ISO 13849-1, ISO 13855, stopping time measurement)
- Alarm management and rationalization (ISA-18.2 / IEC 62682)
- Network redundancy and performance testing (RSTP, MRP, PRP, HSR)
- IEC 62443 security verification during integration and acceptance
- GAMP 5 qualification (IQ/OQ/PQ) and data integrity
- Configuration management, baselines, and software change control
- Performance testing, availability contracts, and OEE verification