## Factory Acceptance Test and Site Acceptance Test


### Purpose and Position in the Project Lifecycle

A **Factory Acceptance Test (FAT)** is a formal, documented verification, performed at the supplier's or integrator's premises, that a robotic or automation system conforms to the contractual specification before it is shipped. A **Site Acceptance Test (SAT)** is the corresponding formal verification, performed at the customer's installation site after installation, that the system still conforms once integrated with real infrastructure, utilities, products, operators, and neighboring equipment.

Both are *acceptance* tests: they are customer-witnessed, run against agreed criteria, and end in a signed decision that triggers a contractual consequence (shipment release, payment milestone, handover, start of warranty). They differ from developer testing, which aims to find defects, in that acceptance testing aims to demonstrate conformance against pre-agreed criteria.

| Aspect | FAT | SAT |
| --- | --- | --- |
| Location | Supplier workshop or integration hall | Customer plant or installation site |
| Timing | After build, internal testing, and pre-FAT; before shipment | After mechanical, electrical, and utility installation and commissioning; before handover |
| Primary question | "Was the system built and programmed to specification?" | "Does the system work as specified in the real environment, with real products and people?" |
| Environment | Controlled; simulated or surrogate inputs, mock-ups, test products | Real utilities, real network, real products, real upstream and downstream equipment |
| Cost of fixing a defect | Lower: tools, engineers, and spares at hand | Higher: site access limits, production downtime, remote engineers |
| Contract consequence | Release for shipment; often a payment milestone | Handover, performance guarantee period, final payment |
| Typical witnesses | Customer project and quality engineers, integrator test lead | Customer operations, maintenance, EHS (environment, health and safety), integrator commissioning lead |

**Key Points**

- FAT and SAT are complementary. FAT de-risks the build before transport; SAT proves the installation in context. Neither replaces the other.
- Acceptance criteria must be objective, measurable, and agreed *before* testing begins, ideally in the contract or a referenced specification.
- Anything verifiable at the factory should be verified there, because correction on site is more expensive. Anything that depends on the site (utilities, network, real product variability, interfaces to existing equipment) can only be proven at SAT.
- Both tests produce records. The signed protocol, the punch list, and the evidence are contractual artifacts.
- Requirements for these tests vary by industry, jurisdiction, and contract. Treat the structures below as widely used practice, and defer to the contract and applicable standards for binding requirements.

### Where FAT and SAT Fit in the V-Model

```mermaid
flowchart LR
    A["User Requirements Specification"] --> B["Functional Specification"]
    B --> C["Detailed Design: mechanical, electrical, software"]
    C --> D["Build and Programming"]
    D --> E["Internal Tests: unit, integration, pre-FAT"]
    E --> F["FAT at supplier site"]
    F --> G["Disassembly, packing, shipping"]
    G --> H["Installation and commissioning on site"]
    H --> I["SAT at customer site"]
    I --> J["Handover, training, warranty period"]
    A -. "acceptance criteria derive from" .-> I
    B -. "verified by" .-> F
```

Requirements flow down the left side and verification flows up the right side. FAT primarily verifies the functional specification and design. SAT primarily verifies the user requirements in the operating environment.

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Customer project manager | Approves protocol, schedules witnesses, signs acceptance |
| Customer operations representative | Confirms operability, ergonomics, and procedures from a user perspective |
| Customer maintenance representative | Confirms access, diagnostics, spare parts, and documentation adequacy |
| Customer EHS / safety representative | Witnesses safety function verification and risk assessment conformance |
| Customer quality / validation representative | Verifies documentation, traceability, and compliance evidence (critical in regulated industries) |
| Integrator test lead | Owns the test protocol, runs the test, records results, manages deviations |
| Integrator software and controls engineers | Operate tools, make authorized software corrections, maintain version control |
| Integrator mechanical and electrical engineers | Support hardware verification and rework |
| Third-party component vendors | Support site-specific interfaces (vision, safety PLC, MES, robot OEM) when needed |

Define in advance who may authorize a deviation, who may change software during a test, and who has the authority to stop the test.

### Documentation Structure

A typical documentation package, with terminology varying by company and industry:

- **User Requirements Specification (URS):** what the customer needs
- **Functional Design Specification (FDS):** how the supplier will meet it
- **Hardware and software design specifications**
- **FAT protocol (test procedure):** step-by-step test cases with expected results
- **SAT protocol:** same structure, with site-specific tests
- **Traceability matrix:** requirement to design element to test case to result
- **Deviation / punch list register:** open items with severity, owner, and due date
- **Test evidence:** logs, screenshots, trend exports, photos, calibration certificates
- **Acceptance certificate:** the signed outcome

**Example: test case template**

| Field | Content |
| --- | --- |
| Test ID | FAT-SAF-004 |
| Title | Light curtain muting during pallet exit |
| Requirement reference | URS-SAF-012, FDS 6.3.2 |
| Objective | Verify muting allows pallet to exit without stopping the cell while rejecting human intrusion |
| Preconditions | Cell in automatic mode, safety PLC running released program v1.4.2, muting sensors verified |
| Equipment and tools | Test pallet, calibrated test rod, stopwatch, laptop with diagnostic tool |
| Procedure | 1. Send pallet to exit station. 2. Observe muting lamp. 3. Insert test rod during muting. 4. Record cell state. |
| Expected result | Muting active only during valid sensor sequence. Test rod insertion outside the valid window causes a safe stop within the specified response time. |
| Acceptance criterion | Pass: all expected results observed. Fail: any deviation |
| Actual result | (recorded at test time) |
| Evidence | Log file reference, photo reference |
| Tester / Witness / Date | (signatures) |
| Status | Pass / Fail / Pass with comments / Not tested (with reason) |

### Acceptance Criteria Design

Criteria must be testable. Compare:

| Weak criterion | Testable criterion |
| --- | --- |
| "The robot is fast" | "Cycle time for the reference pick-and-place sequence is at most 4.2 s, averaged over 500 consecutive cycles" |
| "Vision is accurate" | "Position error of part centroid in the robot base frame is within ±0.3 mm at 95% of 200 presentations of the reference part" |
| "System is reliable" | "No more than 2 unplanned stops per 8-hour run, with OEE (overall equipment effectiveness) at or above a stated value over the run" |
| "Safe" | "Each safety function stops the hazardous motion within the response time and stopping distance verified in the risk assessment" |

**Elements to specify for each performance criterion**

- Metric definition and formula
- Measurement method and instrument, including calibration status
- Sample size or run duration
- Test material (reference parts, real product, or surrogate)
- Conditions (speed override, payload, environmental)
- Treatment of stops, micro-stops, and operator interventions
- Pass/fail threshold and any tolerance for retest

**Statistical considerations.** A repeatability or success-rate claim from a small sample has wide uncertainty. If a pick success rate of at least 99.5% is required, the number of trials determines what can be demonstrated. With zero failures in $n$ independent trials, the one-sided 95% upper bound on the failure probability is approximately $3/n$ (rule of three), so demonstrating a failure rate below $0.5\%$ requires roughly $600$ failure-free trials. A single failure in the sample changes the bound substantially. Agree on sample size and failure allowance in advance rather than debating them after a miss.

$$\text{OEE} = \text{Availability} \times \text{Performance} \times \text{Quality}$$

where Availability is run time divided by planned production time, Performance is actual rate divided by ideal rate, and Quality is good units divided by total units. Definitions of planned time and ideal rate vary between organizations and must be fixed in the contract.

### FAT Phases

```mermaid
flowchart TD
    A["Pre-FAT: internal dry run, defects cleared"] --> B["Readiness review: documents, software freeze, calibration certificates"]
    B --> C["FAT execution with customer witnesses"]
    C --> D["Deviation classification and rework"]
    D --> E["Retest of failed items and regression checks"]
    E --> F{"All critical items closed?"}
    F -->|"yes"| G["FAT sign-off: conditional or full"]
    F -->|"no"| D
    G --> H["Release for shipment"]
```

#### Pre-FAT

The supplier runs the full protocol internally before inviting the customer. A customer who witnesses an unprepared FAT loses time and trust. Pre-FAT should end with a clean pass of the entire protocol, a frozen and tagged software baseline, and an internal punch list.

#### Readiness Review

Before the customer arrives, confirm:

- Protocol approved and versioned by both parties
- Software and configuration frozen, with checksums and version identifiers recorded
- Measurement instruments calibrated and certificates available
- Test materials and reference parts available
- Test environment configured (simulators, mock signals, surrogate loads)
- Safety precautions for visitors and testers in place

#### Execution

Execute test cases in the agreed order. For each: record the actual result, attach evidence, and obtain witness signature. Record any observation even if the test passes, such as slow response, awkward operator interaction, or an alarm text typo.

#### Deviation Handling

Classify each deviation. A common scheme:

| Category | Definition | Typical consequence |
| --- | --- | --- |
| Critical (A) | Safety impact, or core function fails | Blocks acceptance. Fix and retest before shipment |
| Major (B) | Important function impaired, workaround exists | Fix before shipment, or agreed fix date with documented risk acceptance |
| Minor (C) | Cosmetic or low-impact defect | Closed before SAT or during warranty |
| Observation | Improvement suggestion | Logged, no obligation |

Category names and consequences vary by contract. Each item needs an owner, a due date, a root-cause note, and a closure verification step.

#### Retest and Regression

A fix can break something else. Define a regression policy: after a software change, re-run the affected test cases and a defined set of dependent ones. Any software change after freeze requires a new version identifier, a change record, and customer visibility.

#### Sign-Off Outcomes

- **Pass:** all criteria met, shipment released
- **Conditional pass:** release with a documented open-item list, owners, and dates, and a statement of which items must close before SAT
- **Fail:** repeat the affected portion after rework

### FAT Test Categories for Robotic and Automation Systems

| Category | Typical verification | Notes |
| --- | --- | --- |
| Documentation and compliance | Drawings match as-built, bill of materials, manuals, declarations, certificates | Check documents against the physical build |
| Mechanical inspection | Dimensions, alignment, guarding, fasteners, labeling, cable routing, accessibility | Use checklists with photos |
| Electrical inspection | Wiring versus schematic, grounding and protective earth continuity, insulation resistance, labeling, panel layout | Safety-related electrical tests should follow the applicable electrical safety standard |
| Pneumatic and hydraulic | Pressure, leak check, valve function, flow | Record pressures and hold times |
| I/O verification | Every digital and analog input and output toggled and confirmed end to end | See I/O checkout below |
| Motion and kinematics | Axis ranges, speed, acceleration, homing, soft limits, brake test, repeatability | Include end-of-travel behavior |
| Robot performance | Pose repeatability, payload, tool center point (TCP) accuracy, cycle time | Use the same metric definitions as the specification. Vendor datasheet values refer to specific test conditions |
| Safety functions | E-stop, protective stop, guard interlocks, light curtains, safety-rated speed and position monitoring, enabling device, safe restart behavior | Safety function tests are witnessed and recorded individually |
| Control logic | State machine transitions, modes (manual, automatic, maintenance), sequence behavior, interlocks | Includes illegal state transition attempts |
| Fault handling | Sensor failure, communication loss, power loss and recovery, jam recovery, operator abort mid-cycle | Verify safe state and recoverability |
| HMI and alarms | Alarm text, priority, acknowledgment, reset behavior, access levels, language, event log | Check that alarm text matches the alarm list |
| Vision and sensing | Calibration, detection accuracy on reference parts, lighting sensitivity, latency | Use reference samples including known-bad parts |
| Communications | Fieldbus and industrial Ethernet configuration, network topology, interface to supervisory systems using simulators | Real interfaces confirmed at SAT |
| Data and traceability | Recipe or product-change management, data logging, barcode or tag reading, report generation | Verify data content, not only presence |
| Performance and endurance | Throughput run with defined duration and part count, stop statistics | Often the longest part of FAT |
| Maintainability | Access to wear parts, calibration procedures, diagnostic screens, backup and restore of controller programs | Perform an actual backup and restore |

#### I/O Checkout

I/O checkout verifies the full signal path: field device, wiring, terminal, I/O module, PLC tag, and HMI representation. Automating the bookkeeping with a signal list reduces transcription errors.

**Example: I/O list structure and checkout script**

```python
import csv
from dataclasses import dataclass
from datetime import datetime, timezone


@dataclass
class IOPoint:
    tag: str           # PLC symbol, e.g. "Cell1.DI_LightCurtain_OK"
    address: str       # e.g. "%I0.3"
    description: str
    io_type: str       # DI, DO, AI, AO
    expected: str      # e.g. "TRUE when beam clear"
    result: str = ""   # "PASS", "FAIL", or ""
    tester: str = ""
    timestamp: str = ""
    comment: str = ""


def load_io_list(path: str) -> list[IOPoint]:
    with open(path, newline="") as f:
        return [IOPoint(**row) for row in csv.DictReader(f)]


def record(point: IOPoint, passed: bool, tester: str, comment: str = "") -> None:
    point.result = "PASS" if passed else "FAIL"
    point.tester = tester
    point.timestamp = datetime.now(timezone.utc).isoformat(timespec="seconds")
    point.comment = comment


def summarize(points: list[IOPoint]) -> dict:
    done = [p for p in points if p.result]
    return {
        "total": len(points),
        "tested": len(done),
        "passed": sum(p.result == "PASS" for p in done),
        "failed": [p.tag for p in done if p.result == "FAIL"],
        "untested": [p.tag for p in points if not p.result],
    }
```

For analog points, test at least zero, mid, and full scale, and record both the raw and engineering-unit values.

#### Safety Function Verification

Safety function testing confirms that each function documented in the safety requirements specification performs as designed, including response time. Practice varies by region and machine type, and the applicable framework includes the machinery regulation of the destination market and standards such as ISO 10218 for industrial robots, ISO 13849-1 or IEC 62061 for safety-related control system performance, and ISO 13855 for positioning of protective equipment. Verify which edition and regional requirements apply before relying on any of them.

A safety function test record should capture:

- Function identifier and the hazard it addresses
- Trigger (for example, interlock opened while robot at speed)
- Expected safe state and expected response or stopping time
- Measured result with the instrument used
- Confirmation that restart requires a deliberate reset where specified
- Confirmation that a single fault in the checked channel results in a safe state, where the architecture claims fault detection

Safety validation also checks that the safety program version loaded in the controller matches the version and checksum documented in the validation record.

### Simulation, Virtual Commissioning, and Digital Twins at FAT

Some functionality is difficult to prove at the factory because the real environment is absent: upstream conveyors, customer MES, existing production lines. Common techniques:

- **Signal simulation:** forcing inputs from a test rig or software tool to emulate sensors
- **Plant simulation (virtual commissioning):** running the real control program against a simulated plant model, so sequences and interlocks are exercised before hardware is available
- **Hardware-in-the-loop:** real controller connected to simulated field devices through real I/O hardware
- **Interface simulators:** mock MES, WMS, or ERP endpoints to verify message formats and error handling

Simulated results prove logic, not physics. Simulated timing, friction, sensor noise, and product variability are approximations, so [Inference] results involving real-world dynamics should be re-verified at SAT. Record in the FAT report which tests used simulation and which used real hardware, so the SAT scope can compensate.

**Example: interface simulator for a supervisory-system handshake test**

```python
import json
import socketserver


class MESSimulator(socketserver.StreamRequestHandler):
    """Minimal line-delimited JSON endpoint emulating a work-order service."""

    def handle(self):
        for raw in self.rfile:
            try:
                msg = json.loads(raw)
                if msg.get("type") == "request_work_order":
                    reply = {"type": "work_order", "order_id": "WO-0001",
                             "recipe": "RCP-A", "quantity": 10}
                elif msg.get("type") == "report_complete":
                    reply = {"type": "ack", "order_id": msg.get("order_id")}
                else:
                    reply = {"type": "error", "reason": "unknown_message"}
            except json.JSONDecodeError:
                reply = {"type": "error", "reason": "malformed"}
            self.wfile.write((json.dumps(reply) + "\n").encode())


if __name__ == "__main__":
    with socketserver.ThreadingTCPServer(("0.0.0.0", 9100), MESSimulator) as srv:
        srv.serve_forever()
```

A FAT test case then drives the cell against this simulator, including deliberate error replies, malformed messages, and timeouts, and records the cell's behavior.

### Transport and the FAT-to-SAT Handover

Between FAT and SAT, the system is disassembled, shipped, and reassembled. Risks include transport damage, lost or swapped components, software drift, and undocumented rework.

**Controls**

- **Baseline record:** software versions, parameter files, robot program backups, and configuration checksums captured at FAT sign-off
- **Pre-shipment inspection:** photos, shock and tilt indicators where relevant, packing list
- **Match marking:** labeled cables, connectors, and mechanical interfaces to speed reassembly and prevent miswiring
- **Open items transfer:** FAT punch list carried into the SAT plan with owners
- **Change control:** any change between FAT and SAT is recorded and either re-verified or justified

**Example: baseline manifest with integrity checking**

```python
import hashlib
import json
from pathlib import Path


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def build_manifest(root: Path) -> dict:
    return {str(p.relative_to(root)): sha256(p)
            for p in sorted(root.rglob("*")) if p.is_file()}


def verify(root: Path, manifest_path: Path) -> list[str]:
    expected = json.loads(manifest_path.read_text())
    actual = build_manifest(root)
    problems = []
    for name, digest in expected.items():
        if name not in actual:
            problems.append(f"missing: {name}")
        elif actual[name] != digest:
            problems.append(f"changed: {name}")
    problems += [f"added: {n}" for n in actual if n not in expected]
    return problems


# At FAT sign-off:   json.dump(build_manifest(Path("release/")), open("fat_manifest.json", "w"))
# At SAT start:      verify(Path("release/"), Path("fat_manifest.json"))
```

Controller programs are often stored on devices rather than in files, so the manifest should reference exported backups of each controller, robot, drive, and HMI project, with the export date and tool version.

### SAT Phases

```mermaid
flowchart TD
    A["Installation complete: mechanical, electrical, utilities"] --> B["Pre-power checks and safety lockout verification"]
    B --> C["Power-up and baseline restore from FAT manifest"]
    C --> D["Commissioning: I/O, motion, calibration, interfaces"]
    D --> E["Integration checks with site systems"]
    E --> F["Pre-SAT dry run"]
    F --> G["SAT execution with customer witnesses"]
    G --> H["Performance and endurance run on real product"]
    H --> I["Operator training and procedure validation"]
    I --> J["Punch list closure"]
    J --> K{"Acceptance criteria met?"}
    K -->|"yes"| L["SAT sign-off and handover"]
    K -->|"no"| M["Rework and retest"]
    M --> G
    L --> N["Warranty and performance guarantee period"]
```

#### Installation Inspection and Commissioning

Commissioning is the supplier's activity of making the installed system work; SAT is the formal demonstration. Do not blur the two. Commissioning includes level and anchor checks, utility connections (power quality, air supply pressure and cleanliness, network), safety circuit checkout, re-calibration of robot, tools, and vision in the actual workspace, and tuning for real product.

#### Site-Specific Verification

| Area | What can only be proven at SAT |
| --- | --- |
| Utilities | Voltage stability, ground quality, compressed air pressure and flow under real load, network latency and bandwidth |
| Interfaces | Real MES, WMS, ERP, SCADA, and neighboring-machine handshakes, including unusual and error conditions |
| Product variability | Real product tolerance, surface finish, packaging variation, supplier lot changes |
| Environmental effects | Ambient light on vision, temperature, dust, vibration, electromagnetic interference |
| Layout and flow | Material flow with upstream and downstream equipment, buffering, starvation, and blocking behavior |
| Human factors | Operator access, reach, procedures, shift handover, changeover |
| Safety integration | Interaction with plant-wide safety systems, emergency stop propagation, area guarding, access control, local requirements |
| Cybersecurity | Network segmentation, account management, remote access, patch state, backup procedures |

#### Performance and Endurance Run

The throughput or OEE demonstration on real product is usually the commercially decisive part of SAT. Define in advance:

- Run duration and number of shifts
- Which operators run the system
- What counts as a failure and a stop, including who attributes the cause (system, upstream supply, operator, external)
- Treatment of planned stops, product jams caused by out-of-spec material, and customer-caused downtime
- How data are collected: PLC counters, MES records, or manual logs

Attribution disputes are the most common source of SAT conflict, so agree stop-cause classification rules beforehand.

**Example: stop classification and OEE computation**

```python
from dataclasses import dataclass
from enum import Enum


class Cause(Enum):
    SYSTEM = "system"             # counts against the supplier
    EXTERNAL = "external"         # upstream/downstream, utilities, customer-supplied material
    OPERATOR = "operator"         # procedure or misuse
    PLANNED = "planned"           # changeover, breaks, scheduled maintenance


@dataclass
class Stop:
    start_s: float
    end_s: float
    cause: Cause

    @property
    def duration(self) -> float:
        return self.end_s - self.start_s


def oee(planned_time_s: float, stops: list[Stop], ideal_cycle_s: float,
        total_count: int, good_count: int, count_external_against_supplier=False) -> dict:
    counted = [s for s in stops if s.cause is Cause.SYSTEM
               or (count_external_against_supplier and s.cause is Cause.EXTERNAL)
               or s.cause is Cause.OPERATOR]
    downtime = sum(s.duration for s in counted)
    run_time = planned_time_s - downtime
    availability = run_time / planned_time_s
    performance = (ideal_cycle_s * total_count) / run_time if run_time > 0 else 0.0
    quality = good_count / total_count if total_count else 0.0
    return {"availability": availability, "performance": min(performance, 1.0),
            "quality": quality, "oee": availability * min(performance, 1.0) * quality}
```

Whether operator-caused and external stops count against the OEE target is a contractual choice that this function exposes as an explicit parameter rather than a hidden assumption. The code is an illustration, and the contract definitions govern.

#### Training and Documentation Acceptance

SAT commonly includes verification that operators and maintenance staff can perform defined tasks with the delivered procedures: start-up, shutdown, changeover, error recovery, and routine maintenance. Record who was trained, what was covered, and whether the staff could execute the tasks. Documentation is verified as delivered and as usable.

### Handling Differences Between FAT and SAT Results

| Observation | Typical causes | Response |
| --- | --- | --- |
| Passed at FAT, fails at SAT on same test | Site utility difference, transport damage, drift in calibration, undocumented change, different test material | Compare the FAT baseline manifest, review change records, re-calibrate, review the test conditions |
| Performance lower at SAT | Real product variability, ambient conditions, operator handling, upstream supply quality | Characterize with data, classify cause per agreed rules, tune within contract scope |
| Interface failure only at SAT | Simulator did not model real behavior | Capture real message traces, extend the simulator, retest |
| New defect not covered at FAT | Test coverage gap | Add the case to the protocol baseline for future projects |

### Regulated and Safety-Critical Contexts

In regulated industries (pharmaceutical, medical device, food, aerospace, nuclear), FAT and SAT sit inside a broader qualification or validation framework, for example installation qualification (IQ), operational qualification (OQ), and performance qualification (PQ), where FAT and SAT results may be leveraged as supporting evidence under a risk-based approach. Documentation rigor, electronic record controls, change control, and independent review requirements vary by regulator, so confirm the applicable framework with the customer's quality organization.

Common expectations in such contexts include controlled and approved protocols before execution, contemporaneous recording of results, attributable and legible records, formal deviation management, and traceability from requirement to evidence.

### Software-Centric Acceptance Considerations

Robotic systems contain substantial software. For acceptance of software behavior:

- Freeze and identify the software baseline by version and checksum before FAT
- Maintain a requirement-to-test traceability matrix
- Define a regression suite that is re-run after every approved change
- Test negative paths: invalid inputs, unauthorized actions, network loss, power cycling at arbitrary points
- Test recovery: restart after power loss mid-cycle with product in process
- Verify logging and diagnostic capability
- Verify backup and restore of all programs and parameters
- Specify escrow, source code delivery, and license terms where the contract requires them

**Example: traceability matrix check**

```python
import csv
from collections import defaultdict


def load_trace(path: str) -> tuple[dict, dict]:
    req_to_tests, test_result = defaultdict(list), {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f):   # columns: requirement_id,test_id,result
            req_to_tests[row["requirement_id"]].append(row["test_id"])
            test_result[row["test_id"]] = row["result"]
    return req_to_tests, test_result


def coverage_report(all_requirements: list[str], path: str) -> dict:
    req_to_tests, result = load_trace(path)
    untested = [r for r in all_requirements if r not in req_to_tests]
    failing = {r: [t for t in req_to_tests[r] if result[t] != "PASS"]
               for r in req_to_tests if any(result[t] != "PASS" for t in req_to_tests[r])}
    return {"requirements": len(all_requirements), "untested": untested, "failing": failing}
```

### Planning Checklist

#### Before FAT

1. Contract and URS reviewed. Acceptance criteria are measurable.
2. FAT protocol approved by both parties, with test materials and sample size defined.
3. Pre-FAT completed with a clean pass.
4. Software frozen, tagged, and checksummed.
5. Calibration certificates available for measurement instruments.
6. Visitor safety briefing prepared. Witness schedule confirmed.
7. Deviation classification scheme and sign-off authority agreed.

#### Before SAT

1. FAT open items carried into SAT plan with owners.
2. Site readiness confirmed: foundations, utilities, network, access routes, permits.
3. Baseline manifest verified after reinstall.
4. Site-specific interface partners available and scheduled.
5. Real product and consumables in stock. Operators nominated.
6. Safety lockout and site rules agreed with customer EHS.
7. Stop-cause classification rules and data collection method confirmed.

#### Closing

1. Punch list closed or accepted with dated actions.
2. As-built documentation updated and delivered.
3. Backups of all controller, robot, drive, vision, and HMI projects delivered and verified.
4. Training records and spare parts list delivered.
5. Acceptance certificate signed and warranty period start date recorded.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Vague acceptance criteria | Disputes about pass or fail | Metric, method, sample size, and threshold agreed before testing |
| Skipping pre-FAT | Failures in front of the customer, schedule loss | Mandatory internal full-protocol dry run |
| Software changes after freeze without records | Unverifiable behavior, broken traceability | Change control with version identifiers and regression runs |
| Over-reliance on simulation | Physical-world defects surface at SAT | Document simulated versus real coverage; plan compensating SAT tests |
| Testing with ideal parts only | Failure on real product variability | Include worst-case, known-bad, and boundary samples |
| Unrecorded observations | Lost evidence, repeated mistakes | Log every anomaly, including on passing tests |
| No stop-cause rules for endurance runs | Attribution conflict | Agree classification and data source in advance |
| Treating SAT as commissioning | System not ready, witnesses wasted | Complete commissioning and a pre-SAT dry run first |
| Safety tests combined or abbreviated | Unverified safety functions | Test and sign each safety function individually |
| Configuration drift between FAT and SAT | Unexplained failures | Baseline manifest and integrity check at SAT start |
| Signing under pressure with open critical items | Accepted risk without documentation | Conditional acceptance with explicit owners, dates, and risk statements |
| Missing backups at handover | Unrecoverable systems after failure | Verified backup and restore as an acceptance criterion |

**Conclusion**

FAT proves the system as built under controlled conditions; SAT proves the system as installed under real conditions. Their value depends on the quality of the acceptance criteria, the discipline of baseline and change control, the rigor of evidence capture, and the clarity of the contractual consequences of each outcome. Teams that treat both as structured verification activities, with traceable requirements, seeded and recorded results, and explicit deviation handling, reduce schedule and commercial risk at handover.

**Related Topics**

- Virtual commissioning and plant simulation tooling
- Hardware-in-the-loop test benches for PLC and robot controllers
- Requirements traceability and test management tools
- Safety validation of robot cells (ISO 10218, ISO 13849-1, IEC 62061)
- Qualification frameworks (IQ/OQ/PQ) and computerized system validation
- OEE definitions and production performance measurement
- Industrial cybersecurity acceptance (IEC 62443 concepts)
- Change management and configuration baselines for control software
- Punch list and deviation management workflows
- Reliability demonstration and statistical sampling plans
- Operator training and procedure validation
- Warranty, performance guarantees, and handover documentation