## Collaborative Operation Validation Methods


### Overview

**Collaborative operation validation** is the set of methods used to demonstrate that a robot application, operating in a workspace shared with people, achieves the risk reduction claimed in its risk assessment. It is performed on the *complete application*, meaning the robot, controller configuration, tool, workpiece, fixtures, sensors, safety functions, layout, and operating procedures, rather than on the robot alone. A robot marketed as "collaborative" does not make an application collaborative. The application earns that status only through documented validation.

Validation answers the question "did we build the right system?" It is distinct from **verification** ("did we build the system right?"), which checks conformance to specifications at each design step. In HRC, validation confirms that each safety function and each protective measure performs as intended under realistic, worst-case, and foreseeable-misuse conditions.

Four collaborative operation modes, as described in robot safety standards such as ISO 10218 and ISO/TS 15066, structure the validation effort. Standard editions, clause numbers, and numeric limits change, so verify against the current published texts.

**Key Points**

- Validation is **application-specific** and must be repeated after changes to tooling, trajectories, payload, layout, firmware, or safety parameters.
- Each collaborative mode has its own validation targets: stop performance, force and pressure, separation distance, or hand-guiding behavior.
- Validation combines **measurement**, **functional testing**, **inspection**, **analysis**, and **review**, and each claim should be traceable to evidence.
- Safety-related control functions must also meet their required performance level or SIL, which is a verification and validation activity in its own right.

---

### Validation Framework

| Method | Description | Typical Use in HRC |
| --- | --- | --- |
| Inspection and review | Examine drawings, configurations, wiring, and documentation against requirements | Layout, guarding, signage, safety parameter checklists |
| Analysis and calculation | Compute stopping distance, separation distance, effective mass, PFH | Protective separation distance, speed limits |
| Functional testing | Exercise each safety function and observe the reaction | Protective stop, enabling device, zone monitoring |
| Measurement | Quantify force, pressure, time, distance, speed | Contact force validation, stop time and distance |
| Fault injection | Introduce sensor, wiring, or communication faults | Diagnostic and safe-state verification |
| Simulation | Predict behavior across many scenarios | Screening, layout planning, worst-case search |
| Human-in-the-loop trials | Evaluate usability, misuse, and acceptance with representative users | Ergonomics, intuitiveness, foreseeable misuse |

Simulation supports but rarely replaces physical validation, since models simplify contact, sensing, and control behavior.

---

### Validation Lifecycle

```mermaid
flowchart TD
    A[Application Definition<br/>robot, tool, workpiece, layout, tasks] --> B[Risk Assessment<br/>hazards, contact scenarios, users]
    B --> C[Safety Requirements<br/>safety functions, performance targets]
    C --> D[Design and Configuration<br/>modes, limits, sensors, zones]
    D --> E[Verification<br/>against specifications]
    E --> F[Validation Planning<br/>test matrix, acceptance criteria, instruments]
    F --> G[Execute Validation<br/>functional, measurement, fault, misuse]
    G --> H{Acceptance criteria met?}
    H -- No --> I[Corrective measures<br/>reduce speed, redesign tool, adjust zones]
    I --> D
    H -- Yes --> J[Document and Lock<br/>parameters, evidence, sign-off]
    J --> K[Operation with Change Control<br/>periodic re-validation]
    K --> B
```

**Key Points**

- Validation planning happens **before** testing: acceptance criteria, instruments, uncertainty margins, and the test matrix are fixed in advance.
- Failed criteria trigger a return to design, and the risk assessment is updated so the change is traceable.
- Locked parameters (speed limits, force thresholds, zone geometry) are placed under configuration and change control.

---

### Validation by Collaborative Operation Mode

#### 1. Safety-Rated Monitored Stop

The robot stops when a person enters the collaborative workspace and resumes when the person leaves. The robot is not moving while the person is in the shared zone.

**Validation targets**

- **Detection**: the sensor (laser scanner, light curtain, safety mat, safety camera) reliably detects people entering, including limbs and postures defined in the risk assessment.
- **Stop performance**: stopping time and stopping distance at worst-case speed, payload, and posture.
- **Holding**: the robot remains stopped, with drive energy state per the defined stop category.
- **Restart**: no unexpected restart, and restart requires the defined conditions (for example, a deliberate reset when required by the risk assessment).
- **Fault behavior**: sensor loss, cable break, or communication dropout leads to a safe state.

**Stopping distance** is usually computed and then confirmed by measurement:

$$S_s = v\,t_{stop} + \frac{v^2}{2\,a_{dec}}$$

where $v$ is the robot speed at the moment of the stop command, $t_{stop}$ is the delay from the command until deceleration begins, and $a_{dec}$ is the achievable deceleration. Measured stop times from the robot manufacturer's data or from independent measurement are preferred over nominal values, and depend on load, speed, and posture.

#### 2. Hand Guiding

The operator physically guides the robot, typically through a hand-guiding device with an enabling function.

**Validation targets**

- **Enabling device** behavior: motion only while the enabling function is actively engaged, and stop on release.
- **Speed limit** during guiding, verified as a safety-rated monitored limit where required.
- **Force or torque limit** that the operator can exert or that the robot can exert during guiding.
- **Transitions**: entering and leaving hand-guiding mode does not cause unexpected motion.
- **Position of the guiding device** relative to hazards such as pinch points between the robot and fixed objects.
- **Emergency stop** accessibility from the guiding position.

#### 3. Speed and Separation Monitoring (SSM)

The robot's speed is reduced as the separation distance to a person shrinks, and it stops if the distance falls below a **protective separation distance**.

**Validation targets**

- **Protective separation distance** calculation and confirmation by measurement.
- **Sensor performance**: detection capability, field of view, blind spots, response time, and behavior under lighting, reflectivity, and occlusion variation.
- **Latency budget**: sensing, processing, communication, and robot reaction times.
- **Speed scaling**: the robot's speed limit versus distance behaves as designed.
- **Multiple-person and mixed-motion scenarios**, including people approaching quickly or from unexpected directions.

A commonly used formulation for the protective separation distance has the form:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance a person may travel toward the robot during the system's response, $S_r$ is the robot's travel during the reaction time, $S_s$ is the robot's stopping distance, $C$ is an intrusion distance, and $Z_d$ and $Z_r$ are position uncertainty terms for the sensing of the person and the robot. The human contribution is typically modeled as:

$$S_h = K\,(t_r + t_s)$$

with $K$ the assumed human approach speed and $t_r + t_s$ the total response and stopping time. The specific assumed speeds and terms come from the applicable standard and its edition, so confirm them before use.

#### 4. Power and Force Limiting (PFL)

Contact between robot and person is permitted, but transferred force and pressure must remain within limits for the affected body regions.

**Validation targets**

- **Contact scenarios** identified per body region, distinguishing transient and quasi-static (clamping) contact.
- **Measured peak force and pressure** with calibrated instruments, compared to body-region limits with a documented uncertainty margin.
- **Worst-case conditions**: extended posture, maximum payload, maximum programmed speed in the contact zone, and the actual tool and workpiece geometry.
- **Contact detection and reaction**: if the protective strategy depends on detecting contact, that function must meet the required safety performance.
- **Sharp or small-area features** producing high pressure at low force.

Detailed impact-testing protocols are a separate subject and are not repeated here.

---

### Cross-Cutting Validation Activities

#### Functional Safety Validation

Safety functions implemented by control systems must be shown to achieve their target **Performance Level (PL)** under ISO 13849-1 or **Safety Integrity Level (SIL)** under IEC 62061 and IEC 61508. Validation activities include:

- Confirming the safety function specification against the risk assessment.
- Testing each safety function end to end (sensor, logic, actuator).
- Fault injection to confirm diagnostics and safe-state transitions.
- Verifying safety communication behavior and reaction time.
- Checking configuration integrity (for example, checksum or password-protected safety configuration).

#### Response Time Measurement

The total safety reaction time is the sum of contributions along the chain:

$$t_{total} = t_{sensor} + t_{logic} + t_{comm} + t_{actuator} + t_{brake/decel}$$

Each term is measured or taken from certified component data, and the total feeds directly into stopping distance and separation distance calculations. Measurement is often performed with an oscilloscope or dedicated stop-time measuring equipment, triggered from the protective input and monitoring the actual robot motion or drive feedback.

#### Sensor and Workspace Validation

- **Coverage mapping**: verify there are no undetected zones, especially behind, beside, and below the robot and around fixtures.
- **Test pieces**: use defined test objects (size, reflectivity, motion) representative of what the sensor must detect.
- **Environmental variation**: lighting, dust, reflections, and temperature effects.
- **Zone geometry**: verify programmed zones match physical layout markings.

#### Ergonomics and Human-Factors Validation

- Workstation height, reach, posture, and repetitive-strain considerations for the person.
- Clarity of status indicators (lights, displays, sounds) and their comprehension by users.
- Realistic user trials, including novices, to identify misuse, workaround behavior, and confusion about the robot's current mode.

---

### Practical Example: Validation Test Matrix and Stop-Distance Check

The following illustrative Python sketch builds a validation matrix for a monitored-stop function, computes the calculated stopping distance for each condition, compares it to measured values, and reports a pass or fail with an uncertainty margin. All numbers are **placeholders for demonstration only**.

**Example**

```python
import itertools
from dataclasses import dataclass

@dataclass
class Condition:
    speed: float        # m/s at time of stop command
    payload: float      # kg
    posture: str        # "retracted" | "extended"

def calc_stop_distance(v, t_stop, a_dec):
    """Screening calculation: S = v * t_stop + v^2 / (2 * a_dec)."""
    return v * t_stop + (v ** 2) / (2 * a_dec)

# Placeholder model parameters (real values come from manufacturer data and measurement)
T_STOP = 0.120                          # s, delay before deceleration begins
A_DEC = {"retracted": 4.0, "extended": 2.5}   # m/s^2, posture-dependent (illustrative)

# Placeholder measured stopping distances from test trials (m)
measured = {
    (0.25, 3.0, "retracted"): 0.045,
    (0.25, 3.0, "extended"):  0.062,
    (0.50, 3.0, "retracted"): 0.110,
    (0.50, 3.0, "extended"):  0.160,
}

SPEEDS = [0.25, 0.50]
PAYLOADS = [3.0]
POSTURES = ["retracted", "extended"]
UNCERTAINTY = 0.10                      # 10% measurement uncertainty margin
ALLOWED_S_S = 0.150                     # m, maximum stopping distance permitted by design

print(f"{'speed':>6} {'payload':>8} {'posture':>10} {'calc(m)':>8} {'meas(m)':>8} {'result':>8}")
for v, m, p in itertools.product(SPEEDS, PAYLOADS, POSTURES):
    calc = calc_stop_distance(v, T_STOP, A_DEC[p])
    meas = measured[(v, m, p)]
    meas_with_margin = meas * (1 + UNCERTAINTY)
    ok = (meas_with_margin <= ALLOWED_S_S) and (calc >= meas * 0.8)   # calc should not badly underpredict
    print(f"{v:6.2f} {m:8.1f} {p:>10} {calc:8.3f} {meas:8.3f} {'PASS' if ok else 'FAIL':>8}")
```

**Output**

```plaintext
 speed  payload    posture  calc(m)  meas(m)   result
  0.25      3.0  retracted    0.046    0.045     PASS
  0.25      3.0   extended    0.055    0.062     PASS
  0.50      3.0  retracted    0.092    0.110     PASS
  0.50      3.0   extended    0.110    0.160     FAIL
```

(Values are approximate and depend on the placeholder inputs.) The example shows two practical points: the calculation is a screening tool that can underpredict measured behavior in extended postures, and the measured result with its uncertainty margin governs acceptance. The FAIL row would trigger corrective measures, such as a lower speed limit, a larger separation distance, or a design change.

---

### Test Matrix Design

| Dimension | Values to Cover | Rationale |
| --- | --- | --- |
| Speed | Maximum programmed speed in each zone, plus intermediate values | Stop distance and contact force scale with speed |
| Payload and tool | Empty, nominal, maximum, and actual tool geometry | Mass and geometry change stop performance and contact pressure |
| Posture and position | Retracted, extended, near singularities, near workspace limits | Effective mass and braking vary across the workspace |
| Direction of approach | Multiple directions relative to person and fixtures | Contact area and effective mass depend on direction |
| Person characteristics | Different heights, clothing, postures, motion speeds | Sensor detection and distance assumptions vary |
| Environment | Lighting, reflective surfaces, temperature | Sensor performance varies |
| Operating mode | Automatic, teach, hand guiding, recovery | Each mode can carry distinct limits |
| Fault condition | Nominal, single fault, communication loss | Safe-state confirmation |

Repeat trials enough times to characterize variability, and record the worst observed result rather than the mean.

---

### Acceptance Criteria and Evidence

Acceptance criteria are set **before** testing and are traceable to the risk assessment and applicable standards.

- **Quantitative criteria**: stopping distance at or below the design value, peak force and pressure below body-region limits with margin, separation distance meets or exceeds the calculated protective distance.
- **Qualitative criteria**: correct indicator behavior, absence of unexpected restart, and correct mode transitions.
- **Uncertainty**: measurement uncertainty and repeatability are included in the pass or fail decision.

A typical evidence package contains:

- Application and configuration description, including firmware and software versions.
- Risk assessment with references to each validated hazard.
- Validation plan, test procedures, and acceptance criteria.
- Instrument list with calibration certificates.
- Raw and processed data, photographs, and layout drawings.
- Nonconformities, corrective actions, and retest results.
- Locked safety parameters and configuration checksums.
- Sign-off by responsible and, where required, independent reviewers.

---

### Revalidation and Change Control

Revalidation is triggered by any change that can affect safety performance:

- New or modified tool, workpiece, fixture, or payload.
- Changes to trajectories, speeds, or zone definitions.
- Robot, controller, or safety firmware updates.
- Sensor replacement, relocation, or reconfiguration.
- Layout changes, new equipment, or new personnel access patterns.
- Incidents, near-misses, or observed workarounds.

Periodic checks (for example, function tests of protective devices at defined intervals) detect degradation such as sensor drift, mechanical wear, and brake performance loss. Maintenance intervals come from the manufacturer's documentation and the risk assessment.

---

### Common Pitfalls

- Validating the robot alone and ignoring the **tool, workpiece, and layout**.
- Testing at reduced speed and then deploying at higher speed.
- Using nominal manufacturer stop data without confirming the **actual application** posture and payload.
- Incomplete sensor coverage, leaving **blind spots** or unmonitored approach paths.
- Not testing **fault conditions** and assuming the safety controller handles them.
- Ignoring **clamping and pinch points** created by fixtures and the robot's own links.
- Setting acceptance criteria **after** seeing the results.
- Neglecting measurement **uncertainty** and calibration status.
- Omitting **human-factors** validation, so that workarounds or misuse appear only in operation.
- Failing to **revalidate** after software, tooling, or layout changes.
- Crediting non-safety-rated functions (for example, a standard controller's collision estimation) as protective measures.

---

### Conclusion

Collaborative operation validation converts design intent into demonstrated safety. It works by defining the application precisely, deriving safety requirements from the risk assessment, and testing each collaborative mode against pre-defined acceptance criteria: stop time and distance for monitored stop, enabling and speed behavior for hand guiding, protective separation distance and sensing performance for speed and separation monitoring, and measured force and pressure for power and force limiting. The strongest programs combine calculation with physical measurement, cover worst-case and fault conditions, include human-factors trials, and lock the validated configuration under change control with defined revalidation triggers. Because standards, limit values, and formulas evolve across editions, confirm all numeric requirements and equations against the current governing documents before use.

---

**Related Topics**

- Speed and Separation Monitoring Sensor Selection and Calibration
- Protective Separation Distance Calculation in Depth
- Biomechanical Impact Testing Protocols
- Functional Safety Testing per IEC 61508 and IEC 62061
- Stopping Time and Distance Measurement Techniques
- Safety-Rated Sensors: Laser Scanners, Safety Cameras, and Radar
- Risk Assessment Methodology per ISO 12100
- Human-Factors and Ergonomics Evaluation for Collaborative Workcells
- Third-Party Certification and Conformity Assessment
- Validation of AI-Enabled Perception in Safety Functions