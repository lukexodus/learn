## Robot Cell Commissioning and Handover


### Scope and Definitions

**Commissioning** is the structured process of proving that an installed robot cell (robots, end-effectors, fixtures, conveyors, PLC, safety system, vision, network, HMI) works as specified, is safe, and meets its process and throughput targets. **Handover** is the formal transfer of the cell, its software, its documentation, and its responsibility from the integrator/project team to the operating organization.

| Term | Meaning |
| --- | --- |
| FAT (Factory Acceptance Test) | Acceptance testing at the integrator's site before shipment |
| SAT (Site Acceptance Test) | Acceptance testing in the final installation with real utilities, products, and operators |
| SIT (Site Integration Test) | Verification of the cell's interfaces to the line, MES, and neighboring equipment |
| Virtual commissioning | Testing control logic and robot programs against a simulated cell before hardware exists |
| Cold commissioning | Checks with energy partially or fully on but without process or motion at speed (wiring, I/O, network, safety circuits) |
| Hot commissioning | Powered motion and process tests: dry runs, speed ramp-up, process tuning, real parts |
| TCP (Tool Center Point) | The reference point on the tool whose pose the robot controls |
| PAC / FAC | Provisional / Final Acceptance Certificate |
| Punch list | Register of open items found during commissioning, each with severity and owner |
| Hypercare | Short, intensified support period after start of production |

**Key Points**

- Commissioning produces **evidence**. A cell is "done" when documented tests demonstrate that each requirement is met, not when it runs once.
- Handover is a contractual and safety event: responsibility for operation, change control, and safety validity transfers to the owner.
- Every artifact (robot backups, PLC projects, safety configuration, network settings, test reports) must be versioned and restorable by someone who was not on the project team.

### Standards and Regulatory Context

| Standard / regulation | Relevance to commissioning and handover |
| --- | --- |
| ISO 10218-2 | Safety requirements for robot systems and integration, including verification and validation of the cell |
| ISO 12100 | Risk assessment and risk reduction; residual risk feeds the user information |
| ISO 13849-1 / ISO 13849-2 | Performance level of safety-related control parts; Part 2 defines validation of safety functions |
| IEC 62061 / IEC 61508 | Functional safety (SIL-based) alternatives |
| IEC 60204-1 | Electrical equipment of machines, including verification tests (protective bonding continuity, insulation resistance, functional tests) |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of the human body |
| ISO/TS 15066 | Collaborative operation limits where the cell includes collaborative modes |
| ISO 9283 | Performance criteria and test methods for manipulating industrial robots (pose accuracy, repeatability) |
| IEC 62443 | Industrial cybersecurity, relevant to credentials, remote access, and network handover |
| EU Machinery Directive 2006/42/EC, Regulation (EU) 2023/1230 | CE marking, technical file, declaration of conformity; the Regulation is scheduled to replace the Directive from January 2027 |
| ANSI/A3 R15.06, CSA Z434, OSHA requirements | North American equivalents and workplace requirements |

[Unverified] Newer editions of ISO 10218 (parts 1 and 2) and the transition timeline for the EU Machinery Regulation affect clause numbers and documentation expectations. Confirm which editions and legal instruments apply to the specific delivery date and jurisdiction before citing them in a contract or declaration.

### Commissioning Lifecycle

```mermaid
flowchart TD
    A[Design freeze and virtual commissioning] --> B[Factory Acceptance Test]
    B --> C{FAT gate passed?}
    C -- No --> A2[Rework at supplier] --> B
    C -- Yes --> D[Shipping, installation, utilities]
    D --> E[Cold commissioning: electrical, I/O, network, safety wiring]
    E --> F[Robot setup: mastering, TCP, payload, frames, limits]
    F --> G[Safety validation]
    G --> H{Safety gate passed?}
    H -- No --> F
    H -- Yes --> I[Hot commissioning: dry run, speed ramp, process tuning]
    I --> J[Capability study and run-at-rate]
    J --> K[Site Acceptance Test]
    K --> L{SAT passed?}
    L -- No --> I
    L -- Yes --> M[Training and documentation handover]
    M --> N[Provisional acceptance]
    N --> O[Hypercare and warranty period]
    O --> P[Final acceptance]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="11">
<title>Commissioning and Handover Phases with Release Gates (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" font-size="14">Commissioning and Handover Phases with Release Gates (svg_diagram)</text>
<rect x="20" y="45" width="135" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="87" y="75" text-anchor="middle" font-weight="bold">1. Design and</text>
<text x="87" y="92" text-anchor="middle" font-weight="bold">Virtual Commissioning</text>
<rect x="165" y="45" width="135" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="232" y="84" text-anchor="middle" font-weight="bold">2. FAT</text>
<rect x="310" y="45" width="135" height="70" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="377" y="84" text-anchor="middle" font-weight="bold">3. Installation</text>
<rect x="455" y="45" width="135" height="70" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="522" y="75" text-anchor="middle" font-weight="bold">4. Cold Commissioning</text>
<text x="522" y="92" text-anchor="middle">I/O, network, safety wiring</text>
<rect x="600" y="45" width="135" height="70" rx="8" fill="#fde8e8" stroke="#c53030" />
<text x="667" y="68" text-anchor="middle" font-weight="bold">5. Robot Setup and</text>
<text x="667" y="85" text-anchor="middle" font-weight="bold">Safety Validation</text>
<text x="667" y="102" text-anchor="middle">mastering, TCP, limits</text>
<line x1="155" y1="80" x2="165" y2="80" stroke="#333" marker-end="url(#ar)" />
<line x1="300" y1="80" x2="310" y2="80" stroke="#333" marker-end="url(#ar)" />
<line x1="445" y1="80" x2="455" y2="80" stroke="#333" marker-end="url(#ar)" />
<line x1="590" y1="80" x2="600" y2="80" stroke="#333" marker-end="url(#ar)" />
<text x="232" y="135" text-anchor="middle" fill="#c05621">Gate G1: FAT release</text>
<text x="667" y="135" text-anchor="middle" fill="#c05621">Gate G2: Safety release</text>
<polyline points="667,115 667,155 87,155 87,185" fill="none" stroke="#333" marker-end="url(#ar)" />
<rect x="20" y="185" width="135" height="70" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="87" y="215" text-anchor="middle" font-weight="bold">6. Hot Commissioning</text>
<text x="87" y="232" text-anchor="middle">dry run, speed ramp</text>
<rect x="165" y="185" width="135" height="70" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="232" y="215" text-anchor="middle" font-weight="bold">7. Capability and</text>
<text x="232" y="232" text-anchor="middle" font-weight="bold">Run-at-Rate</text>
<rect x="310" y="185" width="135" height="70" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="377" y="224" text-anchor="middle" font-weight="bold">8. SAT</text>
<rect x="455" y="185" width="135" height="70" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="522" y="215" text-anchor="middle" font-weight="bold">9. Handover and</text>
<text x="522" y="232" text-anchor="middle" font-weight="bold">Provisional Acceptance</text>
<rect x="600" y="185" width="135" height="70" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="667" y="215" text-anchor="middle" font-weight="bold">10. Hypercare and</text>
<text x="667" y="232" text-anchor="middle" font-weight="bold">Final Acceptance</text>
<line x1="155" y1="220" x2="165" y2="220" stroke="#333" marker-end="url(#ar)" />
<line x1="300" y1="220" x2="310" y2="220" stroke="#333" marker-end="url(#ar)" />
<line x1="445" y1="220" x2="455" y2="220" stroke="#333" marker-end="url(#ar)" />
<line x1="590" y1="220" x2="600" y2="220" stroke="#333" marker-end="url(#ar)" />
<text x="377" y="275" text-anchor="middle" fill="#c05621">Gate G3: SAT</text>
<text x="522" y="275" text-anchor="middle" fill="#c05621">Gate G4: PAC</text>
<text x="667" y="275" text-anchor="middle" fill="#c05621">Gate G5: FAC</text>
<text x="380" y="310" text-anchor="middle">Failed gate: return to the preceding phase, fix, retest, re-issue evidence</text>
</svg>

**Key Points**

- Gates are binary and evidence-based: each has entry criteria, a test set, a sign-off authority, and a defined failure path.
- Findings are cheapest to fix at FAT (tools, spares, and engineers are at hand), so effort moved earlier through virtual commissioning and thorough FAT pays off at site.

### Roles and Responsibilities

| Role | Responsibility during commissioning | Responsibility at handover |
| --- | --- | --- |
| Project/commissioning lead (integrator) | Plan, schedule, gates, punch list | Issues handover package, requests acceptance |
| Robot/controls engineers | Setup, programming, tuning, test execution | Backups, as-built software, knowledge transfer |
| Electrical/mechanical technicians | Wiring checks, alignment, pneumatics | As-built drawings, spare parts list |
| Safety engineer | Safety verification and validation, residual risk | Validation report, safety configuration record |
| Owner's operations/maintenance | Witness tests, provide process knowledge and parts | Accepts the cell, operates, maintains |
| Owner's EHS/safety officer | Reviews risk assessment and validation | Accepts residual risk and operating procedures |
| Owner's IT/OT | Network integration, access control | Credentials, patching, backup responsibility |

A RACI matrix agreed before FAT prevents the most common handover dispute: unclear ownership of an open item.

### Pre-Commissioning Readiness

Entry criteria for each phase should be written down and checked, not assumed.

| Area | Readiness checks |
| --- | --- |
| Mechanical | Robot base torque and leveling, anchoring, fixture alignment, guarding installed and fastened, hard stops and mechanical limits set, cable routing and strain relief |
| Electrical | As-built schematics available, supply voltage and phase rotation, protective bonding continuity, insulation resistance, fuse and breaker ratings against drawings |
| Pneumatic/hydraulic | Pressure, leakage, regulator settings, valve states on power loss |
| Network | IP plan and device naming, switch configuration, topology matches design, time synchronization if required |
| Software | Release candidate frozen and tagged, version identifiers recorded, simulator results available |
| Safety | Risk assessment current, safety configuration documented, test pieces and instruments calibrated |
| Site | Lockout/tagout procedure, permits, trained personnel, emergency access, lighting |

#### Electrical Verification (IEC 60204-1 style)

Typical tests before first power-up, with exact limits taken from the applicable edition and the equipment manuals:

- Protective bonding continuity of exposed conductive parts.
- Insulation resistance between power circuits and the protective circuit (a common acceptance value is 1 MΩ at 500 V DC [Unverified for a given edition; confirm]).
- Verification that discharge of stored energy and residual voltages reach safe levels within the required time.
- Functional tests of E-stop circuits, contactors, and safe torque off before enabling motion.

### Cold Commissioning

#### I/O and Fieldbus Checkout

Every physical signal is verified end to end: field device, wiring, I/O module, PLC tag, robot signal, and back.

| Column | Example |
| --- | --- |
| Signal ID | `DI_PART_PRESENT_01` |
| Direction | Input / Output |
| Physical address | `I2.3` or `Slot4.Ch7` |
| Field device | Photoelectric sensor B12 |
| Expected state / action | HIGH when part present |
| Tester / date / result | Initials, timestamp, PASS/FAIL |

**Example**

A guided loop test that drives outputs, reads inputs, and records results in a CSV. The `plc` object is any adapter exposing `read(tag)` and `write(tag, value)`. Adapter details vary by PLC and protocol.

```python
# io_checkout.py
import csv
import datetime as dt
import time


def io_checkout(io_list_csv, plc, result_csv, tester, timeout_s=15.0):
    """Walk an I/O list. Outputs: energize, ask tester to confirm physical effect.
    Inputs: ask tester to actuate the device, poll the PLC tag for the change."""
    with open(io_list_csv, newline="") as f:
        rows = list(csv.DictReader(f))

    results = []
    for row in rows:
        tag, direction = row["tag"], row["direction"].upper()
        ok, note = False, ""
        if direction == "OUTPUT":
            plc.write(tag, True)
            ans = input(f"[{tag}] {row['expected']} - did it happen? (y/n): ").strip().lower()
            plc.write(tag, False)                       # always return to a safe state
            ok = ans == "y"
            if not ok:
                note = input("  note: ")
        elif direction == "INPUT":
            input(f"[{tag}] Actuate: {row['field_device']} then press Enter...")
            t_end = time.monotonic() + timeout_s
            while time.monotonic() < t_end:
                if bool(plc.read(tag)) is True:
                    ok = True
                    break
                time.sleep(0.02)
            if not ok:
                note = "no change observed within timeout"
        results.append({**row, "result": "PASS" if ok else "FAIL",
                        "note": note, "tester": tester,
                        "timestamp": dt.datetime.now(dt.timezone.utc).isoformat()})

    with open(result_csv, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(results[0].keys()))
        w.writeheader()
        w.writerows(results)
    return sum(r["result"] == "FAIL" for r in results)
```

**Key Points**

- Drive outputs only after confirming the area is clear and the outputs cannot cause hazardous motion (for example, disable actuators or use maintenance mode where appropriate).
- Test fail-safe behavior too: unplug a sensor, break a wire, or drop a fieldbus node and confirm the defined reaction (hold, stop, fault message).

#### Network and Fieldbus Verification

- Compare the scanned topology against the design topology and investigate every discrepancy.
- Verify device naming and addressing; duplicate IPs and name mismatches are frequent causes of intermittent faults.
- Measure cycle jitter and diagnostics counters (lost frames, CRC errors) under load.
- Verify behavior on cable break and node loss: every dependent device must go to its defined fault state.
- Confirm time synchronization where logs from several controllers must be correlated.

### Robot Setup and Calibration

#### Mastering (Zeroing)

Each joint's encoder is referenced to a known mechanical position. The procedure is vendor-specific (mastering marks, calibration pins, or calibration fixtures), and the result must be recorded and backed up. Re-mastering is required after motor or encoder replacement, gearbox work, or a collision that may have moved a joint relative to its encoder.

#### Payload, Tool, and Frames

| Item | What to set | Why it matters |
| --- | --- | --- |
| Payload mass and center of gravity | From CAD, weighing, or the controller's identification routine | Dynamics, collision detection, force estimation |
| TCP | Tool pose relative to the flange | Path accuracy, orientation moves, process quality |
| Base frame / world frame | Pose of the robot base in the cell frame | Multi-robot coordination, shared fixtures |
| Workpiece / user frames | Fixture or table frames, taught or measured | Program portability, quick re-teach after fixture changes |

#### TCP Calibration by Pivot Point

The robot touches one fixed point with the tool in several different orientations. With flange poses $(\mathbf{R}_i,\mathbf{p}_i)$ and unknown tool offset $\mathbf{t}$ (in the flange frame) and fixed point $\mathbf{q}$ (in the base frame):

$$\mathbf{R}_i\,\mathbf{t} + \mathbf{p}_i = \mathbf{q}, \qquad i = 1,\dots,N$$

Rearranged as a linear least-squares problem $\left[\mathbf{R}_i \;\; -\mathbf{I}\right]\begin{bmatrix}\mathbf{t}\\ \mathbf{q}\end{bmatrix} = -\mathbf{p}_i$, stacked over all poses. Use at least four poses with well-spread orientations, and more to average out noise.

**Example**

```python
# tcp_calibration.py
import numpy as np


def calibrate_tcp(rotations, positions):
    """
    rotations: list of 3x3 flange rotation matrices (base <- flange)
    positions: list of 3-vectors, flange origin in base frame (metres)
    Returns (t, q, rms): tool offset in flange frame, fixed point in base frame, RMS residual.
    """
    A, b = [], []
    for R, p in zip(rotations, positions):
        A.append(np.hstack([R, -np.eye(3)]))
        b.append(-np.asarray(p, float))
    A, b = np.vstack(A), np.concatenate(b)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    t, q = x[:3], x[3:]
    res = (A @ x - b).reshape(-1, 3)
    rms = float(np.sqrt(np.mean(np.sum(res ** 2, axis=1))))
    return t, q, rms


def _rot(axis, ang):
    axis = np.asarray(axis, float) / np.linalg.norm(axis)
    K = np.array([[0, -axis[2], axis[1]], [axis[2], 0, -axis[0]], [-axis[1], axis[0], 0]])
    return np.eye(3) + np.sin(ang) * K + (1 - np.cos(ang)) * (K @ K)


if __name__ == "__main__":
    rng = np.random.default_rng(1)
    t_true = np.array([0.0, 0.02, 0.15])         # metres
    q_true = np.array([0.5, 0.1, 0.3])
    Rs = [_rot(rng.normal(size=3), rng.uniform(0.3, 1.2)) for _ in range(8)]
    ps = [q_true - R @ t_true for R in Rs]       # noiseless synthetic poses
    t, q, rms = calibrate_tcp(Rs, ps)
    print(np.allclose(t, t_true, atol=1e-9), np.allclose(q, q_true, atol=1e-9), rms < 1e-9)
```

**Output**

```plaintext
True True True
```

**Key Points**

- Always inspect the residual RMS. A residual much larger than the robot's repeatability signals a bent tool, loose mounting, or poses that are too similar.
- Verify the TCP by a reorientation test: rotate the tool around the TCP at a reference point and confirm the tip stays put within tolerance.
- Re-verify the TCP after any tool change, collision, or maintenance on the tool.

#### Software Limits and Reduced Space

Configure axis limits, Cartesian zones, tool orientation limits, and speed limits to the smallest space and speed the process requires. Where these limits protect people, they belong in the certified safety configuration (not only in the application program), and their parameter checksum is recorded in the validation report.

### Performance Verification

#### Pose Repeatability (ISO 9283 style)

Repeatability is evaluated by repeatedly returning to the same commanded pose and measuring the achieved positions. With $n$ measured points, barycenter $(\bar{x},\bar{y},\bar{z})$ and distances $l_j$ from the barycenter:

$$l_j = \sqrt{(x_j-\bar{x})^2 + (y_j-\bar{y})^2 + (z_j-\bar{z})^2}, \qquad RP_l = \bar{l} + 3S_l$$

with $\bar{l}=\frac{1}{n}\sum_{j} l_j$ and $S_l=\sqrt{\frac{\sum_j (l_j-\bar{l})^2}{n-1}}$. The standard specifies the test conditions (load, speed, number of cycles, test poses), so cell-level verification should reference the standard for method and the robot datasheet for the expected value.

```python
# repeatability.py
import numpy as np


def iso9283_rp(points_mm):
    """Position repeatability RP_l from an (n,3) array of measured positions in mm."""
    P = np.asarray(points_mm, float)
    c = P.mean(axis=0)
    l = np.linalg.norm(P - c, axis=1)
    return float(l.mean() + 3.0 * l.std(ddof=1))
```

**Key Points**

- Cell-level repeatability can be worse than the robot's datasheet value because of tooling compliance, thermal growth, and fixture variation, so acceptance criteria must target what the process needs.
- Warm up the robot (thermal drift) before accuracy or repeatability measurements, and record ambient conditions.

#### Stopping Distance and Time

For every protective-stop type the cell relies on, measure stopping distance and time at worst-case payload, tool, extension, and speed, and use the results to verify safeguarding distances and zone buffers.

**Example**

```python
# stop_distance.py
import statistics as st


def stop_summary(samples_mm, allowed_mm, margin=0.10):
    """samples_mm: measured stopping distances. Passes if worst case plus margin fits."""
    worst = max(samples_mm)
    return {
        "n": len(samples_mm),
        "mean_mm": round(st.mean(samples_mm), 1),
        "stdev_mm": round(st.stdev(samples_mm), 1) if len(samples_mm) > 1 else 0.0,
        "worst_mm": worst,
        "worst_with_margin_mm": round(worst * (1 + margin), 1),
        "allowed_mm": allowed_mm,
        "pass": worst * (1 + margin) <= allowed_mm,
    }
```

**Key Points**

- Use the worst observed value with a margin rather than a mean. [Inference] A normal distribution is not guaranteed for stopping distances, so mean-plus-sigma bounds can understate the tail.
- Repeat the test after brake maintenance and periodically, since brake wear changes stopping behavior.

### Safety Verification and Validation

**Verification** asks "was the safety function built as specified?" **Validation** asks "does the implemented set of safety functions reduce the risks identified in the risk assessment as intended?" Both are required and both leave evidence.

#### Safety Function Test Matrix

| Safety function | Test | Evidence |
| --- | --- | --- |
| Emergency stop (each button, each stop category used) | Press, confirm stop category and time, confirm reset requires deliberate action | Stop time record, reset behavior notes |
| Guard door interlock | Open during motion; verify stop; verify restart requires acknowledgement | Test log, door switch diagnostics |
| Light curtain / area scanner | Test-piece penetration at defined positions; verify detection and stop | Test-piece log, response time |
| Safe zone limiting / axis limiting | Attempt to command motion beyond the limit; verify stop or reaction | Limit values, trigger log |
| Reduced-speed and enabling-device modes | Verify speed cap and that releasing/over-pressing the enabling device stops motion | Measured TCP speed |
| Mode selector | Verify behavior in each mode, and that mode change cannot cause motion | Mode transition log |
| Safe torque off / brake test | Trigger and verify drive de-energization and brake engagement | Brake test result |
| Inter-robot zone interlocks | Force conflicting requests; verify the safety layer prevents simultaneous entry | Interlock test log |
| Fault reactions | Break wires, drop a safety fieldbus node, lose power and restore | Reaction records |
| Restart and reset | Verify no unexpected restart after power loss or safety reset | Test log |

#### Safeguard Positioning

For a safeguard that detects approach (a light curtain, a scanner, an interlocked opening), the minimum distance from the hazard follows ISO 13855:

$$S = K \cdot T + C, \qquad T = t_1 + t_2$$

where $K$ is the assumed approach speed of the body (commonly 2000 mm/s for distances up to 500 mm and 1600 mm/s beyond, per the standard's guidance), $t_1$ is the maximum response time of the protective device and its interface, $t_2$ is the machine's stopping time, and $C$ is an intrusion allowance depending on the detection capability (for light curtains with resolution $d \le 40$ mm, $C = 8\,(d-14)$ mm, with a floor defined by the standard). Use the standard's current text for exact applicability and minimum values.

**Key Points**

- The measured $t_2$ comes from the stopping tests above, so a change of payload, speed, or brake condition changes the required distance.
- Record the safety configuration checksum (or equivalent identifier) and the safety-related parameter values in the validation report, and re-check them at SAT and after every service.
- Safety test personnel should be independent from the people who implemented the function where the project's safety process requires it.

### Hot Commissioning

#### Staged Motion Strategy

```mermaid
stateDiagram-v2
    [*] --> JogCheck
    JogCheck --> DryRunLow: limits and frames verified
    DryRunLow --> DryRunMid: path clearance confirmed
    DryRunMid --> DryRunFull: no unexpected stops
    DryRunFull --> PartTrials: cycle verified without parts
    PartTrials --> RunAtRate: process quality accepted
    RunAtRate --> [*]: capability criteria met
    DryRunLow --> JogCheck: fault found
    DryRunMid --> DryRunLow: fault found
    DryRunFull --> DryRunMid: fault found
    PartTrials --> DryRunFull: collision or quality fault
```

A conventional progression is manual jogging, then automatic mode at a small speed override (for example 10 percent), then increasing steps (for example 25, 50, 100 percent), each with a hand on the stop and a clear area. Move on only when the current step runs without unexpected behavior, and re-verify after every program change.

#### Program Review Before Full Speed

- Check approach and retract motions for clearance to fixtures, cables, and other robots.
- Verify tool orientation limits and cable wrap around wrist axes.
- Confirm that every motion has a defined behavior on stop, fault, or resume.
- Verify singularity and joint-limit margins on all taught points.
- Confirm that tuned process parameters (speed, force, dwell, dispense rate) are stored in the recipe rather than hard-coded.

#### Process Tuning

Tune one variable at a time and log the change. Typical tuning targets include path blending and zone radii, acceleration limits, gripper timing, vision latency compensation, force or torque thresholds, and sensor debounce values. Each tuned value should be traceable to a test and recorded in the configuration baseline.

### Capability Studies and Run-at-Rate

#### Process Capability

For a measured quality characteristic with mean $\mu$, standard deviation $\sigma$, and specification limits LSL and USL:

$$C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\; \frac{\mu-LSL}{3\sigma}\right)$$

Many industries require $C_{pk}$ values such as 1.33 or higher for acceptance, but the threshold is set by the customer specification, not by this formula. A representative sample size, stable process, and a measurement system whose own variation is small compared with the tolerance are prerequisites.

#### Reliability and Availability

$$A = \frac{MTBF}{MTBF + MTTR}, \qquad OEE = A \times P \times Q$$

with $P$ the performance (speed) ratio and $Q$ the quality ratio. A cell demonstrating $A$ over a short run-at-rate gives only a point estimate, so state the confidence in the acceptance criteria.

#### Demonstrating a Success Rate

For a pass/fail attribute (for example, grasp success), a zero-failure demonstration test of $n$ consecutive successes shows that the true success probability is at least $R$ with confidence $C$ when

$$n \ge \frac{\ln(1-C)}{\ln R}$$

For example, $R=0.99$ and $C=0.95$ require $n \ge 299$ consecutive successes. Higher required rates need sharply larger samples, which is why acceptance clauses should specify both the rate and the confidence.

#### Typical Acceptance Criteria Structure

| Criterion | Example form (values are contract-specific) |
| --- | --- |
| Cycle time | Mean at or below target, maximum at or below a stated limit, over a stated number of cycles |
| Availability | At or above target over a continuous run, excluding agreed external causes |
| Quality | Defect rate or $C_{pk}$ at or above target on a stated sample |
| Safety | All safety function tests passed, validation report signed |
| Interface | Handshakes with upstream and downstream equipment pass fault-injection tests |
| Recovery | Recovery from each defined fault class demonstrated within a stated time |

### Acceptance Test Automation and Evidence

Automating the repeatable tests and attaching hashes of the configuration under test makes results reproducible and auditable.

**Example**

```python
# acceptance.py
import datetime as dt
import hashlib
import json
import statistics as st
from dataclasses import dataclass, asdict
from pathlib import Path
from typing import Callable

REGISTRY = {}


def acceptance_test(test_id, title, criteria):
    def deco(fn):
        REGISTRY[test_id] = (title, criteria, fn)
        return fn
    return deco


@dataclass
class Ctx:
    repeatability_mm: Callable[[], float]
    stop_distances_mm: Callable[[], list]
    cycle_times_s: Callable[[], list]


@acceptance_test("AT-010", "Pose repeatability (ISO 9283 style)", "RP_l <= 0.05 mm")
def at_repeatability(ctx):
    rp = ctx.repeatability_mm()
    return rp <= 0.05, {"rp_mm": rp}


@acceptance_test("AT-020", "Worst-case stopping distance", "worst * 1.10 <= 250 mm")
def at_stop(ctx):
    s = ctx.stop_distances_mm()
    worst = max(s)
    return worst * 1.10 <= 250.0, {"n": len(s), "worst_mm": worst}


@acceptance_test("AT-030", "Cycle time at rate", "mean <= 12.0 s and max <= 12.5 s")
def at_cycle(ctx):
    c = ctx.cycle_times_s()
    mean, mx = st.mean(c), max(c)
    return (mean <= 12.0 and mx <= 12.5), {"n": len(c), "mean_s": round(mean, 2), "max_s": mx}


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def run_all(ctx, tester, artifacts, out="acceptance_report.json"):
    results = []
    for tid, (title, criteria, fn) in sorted(REGISTRY.items()):
        passed, measured = fn(ctx)
        results.append({"test_id": tid, "title": title, "criteria": criteria,
                        "passed": bool(passed), "measured": measured, "tester": tester,
                        "timestamp": dt.datetime.now(dt.timezone.utc).isoformat()})
        print(f"{tid} {'PASS' if passed else 'FAIL'} {title}")
    report = {"artifact_hashes": {k: sha256_file(v) for k, v in artifacts.items()},
              "results": results}
    Path(out).write_text(json.dumps(report, indent=2))
    n_ok = sum(r["passed"] for r in results)
    print(f"Overall: {'PASS' if n_ok == len(results) else 'FAIL'} ({n_ok}/{len(results)})")
    return n_ok == len(results)


if __name__ == "__main__":
    Path("safety_config.bak").write_bytes(b"demo safety configuration export")
    ctx = Ctx(repeatability_mm=lambda: 0.032,
              stop_distances_mm=lambda: [212.0, 218.5, 221.0, 215.2, 219.8],
              cycle_times_s=lambda: [11.6, 11.8, 11.7, 11.9, 11.7])
    run_all(ctx, tester="J. Doe", artifacts={"safety_config": "safety_config.bak"})
```

**Output**

```plaintext
AT-010 PASS Pose repeatability (ISO 9283 style)
AT-020 PASS Worst-case stopping distance
AT-030 PASS Cycle time at rate
Overall: PASS (3/3)
```

**Key Points**

- The report binds results to exact configuration hashes. If the safety configuration, robot backup, or PLC project changes later, the hash no longer matches and the evidence no longer applies.
- Automated checks complement but do not replace witnessed safety tests, which often require physical actions and signed records.

### Virtual Commissioning and FAT

| Activity | Purpose | Notes |
| --- | --- | --- |
| Kinematic simulation | Reachability, collision, cycle time estimate | Vendor offline-programming or general simulation tools |
| PLC-in-the-loop | Run real PLC logic against simulated devices | Finds interlock and sequence defects before hardware |
| Robot virtual controller | Run actual robot code on the vendor's emulator | Behavior is close to, but not identical to, the real controller |
| FAT at the integrator | Full cell assembled, tested with representative parts | Customer witnesses; defects fixed before shipment |

**Key Points**

- Simulation validates logic and geometry. It does not measure stopping distances, sensor latency, real cycle times, or contact behavior, so these remain site tests.
- FAT scope is a negotiated list. Anything that cannot be tested at FAT (utilities, line interfaces, real product variants) is moved explicitly to SAT with a documented reason.
- Disassembly, shipping, and reassembly can change calibration, so FAT results for calibration-dependent items are re-verified at site.

### Punch List Management

Every defect or open item receives a record:

| Field | Purpose |
| --- | --- |
| ID, date found, found by | Traceability |
| Description and location | Reproducibility |
| Severity | A: blocks start of production or affects safety; B: must be fixed within an agreed period; C: cosmetic or minor |
| Owner, due date | Accountability |
| Verification | Who confirms closure, and how |

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> InProgress: assigned
    InProgress --> ReadyForVerification: fix_complete
    ReadyForVerification --> Closed: verified_by_owner
    ReadyForVerification --> InProgress: verification_failed
    Open --> Deferred: agreed_with_owner
    Deferred --> InProgress: scheduled
    Closed --> [*]
```

**Key Points**

- Provisional acceptance should allow no open severity A items. Severity B items need named owners and dates, and any deferral to C requires the owner's written agreement.
- A safety-related item is never deferred by default. It stays open until a documented decision by the responsible safety authority.

### Software, Configuration, and Backup Management

#### Baseline Contents

| Artifact | Notes |
| --- | --- |
| Robot controller backups | Full system backups plus exported programs and parameter files, including tool, payload, frames, I/O mapping |
| PLC and safety PLC projects | Source project, compiled/downloaded version identifier, safety program signature or checksum |
| Drive and external axis parameters | Positioners, linear axes, servo drives |
| Vision, HMI, and SCADA projects | Camera calibration files, models, recipes |
| Network configuration | Switch and router configs, IP plan, firewall rules |
| Recipes and process parameters | Versioned, with change history |
| Simulation model | Digital twin kept consistent with the as-built cell |

#### Practices

- Store text-based sources (scripts, configuration, recipes) in version control and binary exports in an artifact repository with immutable tags and SHA-256 hashes.
- Perform a **restore drill**: restore the backup onto a spare or the same controller and verify that the cell behaves identically. A backup that has never been restored is unverified.
- Record exactly which software versions (controller firmware, PLC firmware, drivers, libraries) were validated, because a firmware update can change behavior and may invalidate validation.
- Keep a "golden" backup at the PAC point, separate from later operational backups.

### Documentation and Handover Package

| Category | Contents |
| --- | --- |
| Safety | Risk assessment, safety requirement specification, validation report, safety configuration record with checksums, stopping-distance test results, declaration of conformity and technical file where required, residual risk information |
| Electrical | As-built schematics, cable list, I/O list, terminal plans, protection settings, test records |
| Mechanical/pneumatic | As-built layout, fixture and tooling drawings, pneumatic diagrams, bill of materials |
| Software | Backups and source with version identifiers, program descriptions, state machine/sequence documentation, fault code list, recipe documentation |
| Network and cybersecurity | IP plan, topology diagram, firewall rules, account list, remote access method, default-credential change record |
| Operation | Operator manual, start-up and shutdown procedures, mode descriptions, recovery procedures per fault class |
| Maintenance | Preventive maintenance schedule, lubrication, brake test procedure, calibration verification, spare parts list with part numbers, consumables |
| Test records | FAT, SAT, I/O checkout, calibration, capability, run-at-rate, punch list history |
| Contract | Acceptance certificates, warranty terms, support and escalation contacts |
| Training | Attendance records, materials, competency sign-offs |

**Example**

A manifest builder that fails if any required deliverable is missing and records hashes for the handover record.

```python
# handover_manifest.py
import datetime as dt
import hashlib
import json
import sys
from pathlib import Path

REQUIRED = {
    "risk_assessment": "docs/safety/risk_assessment.pdf",
    "safety_validation": "docs/safety/validation_report.pdf",
    "safety_config": "backups/safety_config.export",
    "robot_backup": "backups/robot_controller_full.bak",
    "plc_project": "backups/plc_project.zip",
    "electrical_asbuilt": "docs/electrical/asbuilt_schematics.pdf",
    "io_list": "docs/electrical/io_list.csv",
    "network_plan": "docs/network/ip_plan_and_topology.pdf",
    "operator_manual": "docs/operation/operator_manual.pdf",
    "maintenance_plan": "docs/maintenance/pm_schedule.pdf",
    "spares_list": "docs/maintenance/spare_parts.csv",
    "sat_report": "tests/sat_report.pdf",
    "punch_list": "tests/punch_list_final.csv",
    "training_records": "docs/training/records.pdf",
}


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def build_manifest(root):
    root = Path(root)
    missing, entries = [], {}
    for key, rel in REQUIRED.items():
        p = root / rel
        if not p.is_file():
            missing.append(rel)
            continue
        entries[key] = {"path": rel, "bytes": p.stat().st_size, "sha256": sha256(p)}
    if missing:
        print("MISSING deliverables:\n  " + "\n  ".join(missing))
        return None
    manifest = {"generated_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
                "files": entries}
    (root / "HANDOVER_MANIFEST.json").write_text(json.dumps(manifest, indent=2))
    print(f"Manifest written: {len(entries)} files")
    return manifest


if __name__ == "__main__":
    sys.exit(0 if build_manifest(sys.argv[1] if len(sys.argv) > 1 else ".") else 1)
```

**Output**

When any required file is absent, the script prints a `MISSING deliverables:` list and exits with status 1. When all are present it prints `Manifest written: 14 files` and writes `HANDOVER_MANIFEST.json`.

### Training and Knowledge Transfer

| Audience | Content | Evidence |
| --- | --- | --- |
| Operators | Start/stop, modes, recovery after stops, jam clearing, hazards, restart procedure, fault reading | Attendance and practical sign-off |
| Maintenance technicians | Lockout/tagout, brake and calibration checks, backups and restore, part replacement, re-mastering, diagnostics | Practical assessment |
| Programmers/process engineers | Program structure, tuning parameters, change procedure, simulation use, safety configuration protection | Supervised change exercise |
| Safety/EHS staff | Safety functions, validation results, residual risk, re-validation triggers | Briefing record |

Training should use the real cell and real fault scenarios, including at least one supervised recovery from a protective stop and one from a communication fault.

### Cybersecurity at Handover

- Change all default passwords and document an access control scheme with named roles; store credentials in the owner's secrets manager rather than in handover documents.
- Disable unused services and ports on robot controllers, PLCs, and switches; document those that remain with reasons.
- Verify network segmentation between the cell and enterprise networks, and test the firewall rules.
- Define the remote-support method (VPN, jump host, session recording, approval procedure) and remove temporary commissioning access.
- Protect safety configuration and robot parameter changes with passwords or equivalent controls, and log changes.
- Record the software inventory (versions, known vulnerabilities, patch process) so the owner can maintain it.

### Handover Acceptance Process

```mermaid
sequenceDiagram
    participant I as Integrator
    participant O as Owner Operations
    participant S as Owner Safety Officer
    I->>O: Submit SAT report, package manifest, punch list
    O->>I: Witness verification of selected tests
    I->>S: Submit safety validation report and residual risk
    S-->>I: Accept or return with findings
    I->>O: Request Provisional Acceptance Certificate
    O-->>I: Sign PAC with agreed open items
    Note over I,O: Hypercare period begins, warranty clock as per contract
    I->>O: Close agreed items, deliver final backups
    O-->>I: Sign Final Acceptance Certificate
```

**Key Points**

- Provisional acceptance transfers operational responsibility and starts warranty and hypercare periods. Final acceptance occurs after agreed open items are closed and the cell has demonstrated stable operation.
- The owner should receive the "as-handed-over" backup set at PAC and a final set at FAC, each with hashes.

### Hypercare and Early Life Support

During the first weeks of production:

- Staff or on-call support from the integrator responds on defined timescales.
- Daily review of stops, faults, and nuisance trips; classify by cause (mechanical, sensor, program, operator, upstream/downstream).
- Track metrics: availability, mean time to recover, first-pass yield, cycle time drift, operator interventions per shift.
- Use data to tune sensors, recovery routines, and operator procedures through controlled changes.
- Conduct a lessons-learned review, update documentation, and feed findings back into integrator templates.

### Change Management After Handover

Any change to the cell can invalidate prior evidence. Treat these as triggers for re-assessment and, where relevant, re-validation:

| Change | Likely re-checks |
| --- | --- |
| Different gripper, tool, or payload | TCP, payload data, stopping distances, safeguarding distance, force/speed limits |
| New or relocated fixtures, guards, or operator positions | Risk assessment, collision checks, safety distances |
| Robot program or speed change | Path clearance, cycle time, stop behavior, safety zones |
| Firmware, controller, or PLC update | Regression tests, safety function tests, hash updates |
| Replaced motor, gearbox, encoder, or after collision | Mastering, calibration verification, brake test |
| Network or access changes | Segmentation, credentials, remote access review |

Maintain a change log linking each change to its approval, test evidence, and updated backup identifier.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating FAT as optional | Defects found at site cost far more to fix | Rigorous FAT with witnessed tests and a clear scope |
| Incomplete or unverified backups | Cell cannot be restored after failure | Restore drill; hashes; separate golden set |
| Payload or TCP not matching reality | Poor accuracy, false or missed collision detection | Verify with measurement and identification routines |
| Safety validated before final program and tooling | Evidence does not apply to the delivered cell | Re-validate after any material change; bind evidence to config hash |
| Hard-coded process parameters | Slow tuning, undocumented changes | Recipes in versioned configuration |
| Missing fault-injection tests | Unexpected behavior in field faults | Break wires, drop nodes, lose power during commissioning |
| Handover without trained staff | Workarounds, bypassed safeguards | Practical training with sign-off before PAC |
| Open safety items deferred informally | Latent hazard at start of production | Safety items cannot close without documented decisions |
| Default credentials left in place | Security exposure | Credential change record in the handover checklist |
| Documentation not updated to as-built | Troubleshooting errors | As-built review as a handover gate |
| Acceptance criteria stated vaguely | Disputes over completion | Measurable criteria with method, sample size, and confidence |

### Handover Checklist

- [ ] Entry criteria checked for every phase; FAT closed with documented gate decision
- [ ] Electrical verification tests completed and recorded
- [ ] I/O, network, and fieldbus checkout complete with fail-safe behavior verified
- [ ] Mastering, TCP, payload, base, and user frames verified and recorded
- [ ] Software limits and safety zones configured; safety configuration checksum recorded
- [ ] Stopping distance and time measured at worst case; safeguard distances recalculated
- [ ] Safety function verification and validation signed
- [ ] Staged speed ramp-up and path review completed
- [ ] Capability study and run-at-rate meet agreed criteria with stated confidence
- [ ] SAT passed; punch list has no severity A items and named owners and dates for the rest
- [ ] Backups of all programmable devices taken, hashed, and restore-tested
- [ ] Documentation set complete, as-built, and listed in the handover manifest
- [ ] Operators, maintenance, and process staff trained and signed off
- [ ] Credentials changed and delivered through the agreed channel; remote access defined
- [ ] Change management procedure and re-validation triggers handed over
- [ ] PAC signed; hypercare plan and contacts in place

**Conclusion**

Robot cell commissioning and handover convert a collection of installed equipment into a demonstrably safe, capable, and maintainable production asset. The work succeeds when each phase has explicit entry and exit criteria, when tests produce evidence bound to a specific configuration, and when the owner receives restorable software, accurate documentation, trained people, and a change process that protects the validated state. Front-loading effort into virtual commissioning and FAT, treating safety validation and security as first-class acceptance items, and keeping a disciplined punch list and baseline are the practices that most reduce late surprises. Test methods, limits, and legal requirements vary by robot vendor, industry, jurisdiction, and standard edition, so confirm them against vendor documentation, the contract, and the applicable standards for each project.

**Related Topics**

- Risk assessment and safety validation under ISO 12100, ISO 13849-2, and ISO 10218-2
- Safety PLC programming, safety fieldbuses, and zone interlock verification
- Robot calibration methods: kinematic calibration, hand-eye calibration, and laser-tracker measurement
- Performance testing per ISO 9283 and cell-level accuracy budgets
- Virtual commissioning and digital twin synchronization
- Process capability, measurement system analysis, and run-at-rate protocols
- Preventive maintenance planning, brake testing, and spare parts strategy for robot cells
- Industrial cybersecurity for OT environments (IEC 62443) and remote support models
- Configuration management, backup automation, and version control for industrial software
- Management of change and periodic re-validation of safety functions
- Operator training design, competency assessment, and standard work for robot cells
- Cell performance monitoring, OEE analysis, and continuous improvement after handover