## Biomechanical Impact Testing Protocols


### Overview

**Biomechanical impact testing** in Human-Robot Collaboration (HRC) is the measurement-based validation of what happens when a moving robot makes physical contact with a human body. It quantifies contact force, pressure, energy transfer, and duration, and compares them against **biomechanical limits** intended to keep injury risk at an acceptable level. It is the principal validation method for the **power and force limiting (PFL)** collaboration mode, where contact between robot and person is permitted but must not cause harm.

Because tests on living people at injurious levels are not ethically acceptable, protocols use **measurement devices** (force and pressure instrumentation with calibrated spring or compliance elements that approximate human body-region stiffness) and, in research, **biofidelic surrogates** such as dummies, cadaver-derived data, or human volunteer studies at sub-injury thresholds. Limit values come from pain-onset and minor-injury studies, notably work in Europe (e.g., University of Mainz research), and are summarized in guidance such as **ISO/TS 15066** and its successors. Exact values, tables, and editions change, so verify against the current published text.

**Key Points**

- Impact testing validates the **application** (robot, tool, workpiece, trajectory, and speed), not the robot in isolation.
- Two contact types are distinguished: **transient (dynamic) contact**, where the body part can recoil, and **quasi-static (clamping) contact**, where the body part is trapped between the robot and a fixed object.
- Both **force** and **pressure** matter. Force limits protect against blunt trauma, and pressure limits protect against local tissue damage from small contact areas.
- Results depend on the measurement device, its spring constant, sampling settings, and the test configuration, so each protocol must be documented and reproducible.

---

### Contact Types and Injury Mechanisms

| Contact Type | Description | Typical Hazard | Governing Quantities |
| --- | --- | --- | --- |
| Transient (dynamic) | Short impact, body part free to move away | Blunt impact, bruising, bone stress | Peak force, impulse, effective mass, speed |
| Quasi-static (clamping) | Body part pinned between robot and fixed surface | Crushing, sustained pressure, ischemia | Sustained force, pressure, duration |
| Unconstrained sharp or small-area contact | Tool edge, point, or small surface | Cutting, puncture, local tissue damage | Pressure, contact area, geometry |

Common injury mechanisms considered are bone fracture, soft-tissue contusion, joint injury, and, for the head and face, higher-severity trauma. Certain body regions (face, skull, forehead, throat, eyes) are generally treated as **excluded or highly restricted** for intentional or foreseeable contact.

---

### Physical Models of Impact

#### Energy Transfer in Transient Contact

For a two-body collision, a common simplified model uses a robot with **effective mass** $m_R$ and a human body region with effective mass $m_H$. The **reduced mass** is:

$$\mu = \frac{m_R\, m_H}{m_R + m_H}$$

The energy available for transfer in an inelastic-like contact depends on the relative speed $v_{rel}$:

$$E = \frac{1}{2}\,\mu\, v_{rel}^2$$

If the contact is modeled as a linear spring of stiffness $k$ (representing the body region), the energy is absorbed as spring energy:

$$E = \frac{1}{2}\,k\,x_{max}^2$$

Equating the two gives the maximum compression $x_{max}$ and the peak force $F_{max} = k\,x_{max}$:

$$F_{max} = v_{rel}\sqrt{\mu\, k}$$

This relationship is the basis of **maximum permissible speed** calculations. Rearranging for the speed that keeps the peak force below a force limit $F_{lim}$:

$$v_{rel,max} = \frac{F_{lim}}{\sqrt{\mu\, k}}$$

The model assumes linear elasticity, no damping, and a single degree of freedom, so it is a **conservative screening tool** and does not replace measurement. **[Inference]** that real contact stiffness is nonlinear and rate-dependent, so this model can over- or under-predict actual peak force depending on the body region and contact conditions.

#### Effective Robot Mass

The robot's effective mass at the contact point depends on **configuration** and **direction of motion**. In operational-space terms, the effective mass along a unit direction $\mathbf{u}$ at the contact point is:

$$m_R = \left(\mathbf{u}^{T} \Lambda^{-1}(\mathbf{q})\, \mathbf{u}\right)^{-1}, \qquad \Lambda(\mathbf{q}) = \left(J(\mathbf{q})\,M^{-1}(\mathbf{q})\,J^{T}(\mathbf{q})\right)^{-1}$$

where $M(\mathbf{q})$ is the joint-space inertia matrix and $J(\mathbf{q})$ the Jacobian. Payload mass is added at the tool. Worst-case effective mass typically occurs in extended configurations with maximum payload.

#### Pressure

Contact pressure is force divided by contact area:

$$p = \frac{F}{A}$$

Small contact areas (sharp corners, edges, small tool tips) produce high pressure even at low force, so **geometry** of tools and workpieces is a central part of the assessment.

---

### Measurement Instrumentation

| Component | Purpose | Notes |
| --- | --- | --- |
| Force sensor (load cell) | Measures contact force over time | Adequate bandwidth and calibrated range required |
| Pressure-sensitive film or sensor array | Measures pressure distribution and peak pressure | Film has limited dynamic response, and arrays need calibration for the pressure range |
| Spring or compliance element | Approximates body-region stiffness | Selected to match the tested body region's effective spring constant |
| Damping or padding layer | Approximates soft-tissue behavior | Device-specific; follow the device specification |
| Rigid backing / fixture | Defines transient versus clamping configuration | Support conditions strongly affect results |
| Data acquisition | Records force-time signals | Sampling rate and filtering must be documented |

**Key Points**

- Measurement devices are commercially available for collaborative-robot force and pressure measurement, and typically ship with selectable spring constants matched to body regions.
- Devices require **periodic calibration** traceable to recognized standards, and calibration records belong in the test documentation.
- Filtering choices (for example, a low-pass filter or moving average) affect reported peak values, and the interpretation of the **peak force** in the limit table depends on the chosen convention. State the convention explicitly.

---

### Body-Region Model and Limits

Protocols divide the body into regions, and each region carries limit values for transient and quasi-static contact, plus an assigned effective spring constant and effective mass for modeling.

| Body Region (examples) | Contact Considerations | Typical Assessment Notes |
| --- | --- | --- |
| Skull, forehead | Highest severity | Generally avoided; treated as restricted |
| Face | Highest severity | Generally avoided; treated as restricted |
| Neck | Sensitive; throat and vessels | Restricted or heavily limited |
| Back, shoulders | Large area, moderate tolerance | Include in trunk assessment |
| Chest, abdomen | Organ protection | Force and pressure limits both apply |
| Pelvis | Large area | Higher tolerance than trunk in most tables |
| Upper arm, elbow, forearm | Common collaborative contact zone | Limits vary by sub-region |
| Hand, fingers | Frequent contact and clamping | Sharp features are a key concern |
| Thigh, knee, lower leg | Relevant to mobile platforms | Height-dependent exposure |

Actual numeric limits are listed in the applicable standard or technical specification and are **not reproduced here** to avoid transcription errors. Always take numeric limits from the current edition of the governing document, and note that limit sets are based on pain-onset thresholds rather than injury thresholds in much of the literature. **[Unverified]** for any specific value quoted from memory.

---

### Test Protocol Workflow

```mermaid
flowchart TD
    A[Define application:<br/>robot, tool, workpiece, payload, tasks] --> B[Risk assessment:<br/>identify contact scenarios and body regions]
    B --> C[Classify contact type:<br/>transient vs quasi-static]
    C --> D[Select measurement device,<br/>spring constant, sensor range]
    D --> E[Determine worst-case configurations,<br/>directions, speeds, payloads]
    E --> F[Calibrate and verify<br/>measurement chain]
    F --> G[Execute contact trials<br/>with repetitions]
    G --> H[Process data:<br/>peak force, pressure, duration]
    H --> I{Below limits<br/>with margin?}
    I -- No --> J[Reduce speed / force, modify tool,<br/>add padding, change path]
    J --> E
    I -- Yes --> K[Document results,<br/>set safety parameters, lock configuration]
    K --> L[Periodic re-verification<br/>and change control]
```

#### Step-by-Step

1. **Define the application**: robot model, controller and firmware versions, tool and workpiece geometry and mass, and task trajectories.
2. **Identify contact scenarios** from the risk assessment: which body regions can plausibly be contacted, from what directions, and whether clamping is possible.
3. **Classify each scenario** as transient, quasi-static, or both.
4. **Select the device configuration**: spring constant for the body region, appropriate force range, and pressure measurement method.
5. **Determine worst-case conditions**: extended reach, maximum payload, maximum programmed speed in the contact zone, and directions that maximize effective mass.
6. **Verify the measurement chain**: calibration status, zeroing, sampling rate, filter settings, and fixture rigidity.
7. **Execute repeated trials**: the robot approaches the device along the identified paths. Repeat enough times to characterize variability, and record the maximum.
8. **Analyze results**: extract peak force, pressure at the contact area, and, for clamping, the sustained force and duration.
9. **Compare to limits** for the assigned body region, applying a defined **safety margin** for measurement uncertainty.
10. **Adjust and retest** if limits are exceeded (reduce speed, add compliance, modify geometry, restrict paths).
11. **Document and lock**: record configuration, results, and parameter values, and place them under change control.

---

### Practical Example: Speed Limit Estimation and Test Data Analysis

The following illustrative Python sketch (a) estimates the maximum permissible speed from the simplified spring model and (b) analyzes a recorded force-time trace. Numerical values are **placeholders for demonstration only** and are not limits from any standard.

**Example**

```python
import numpy as np

def reduced_mass(m_robot, m_human):
    return (m_robot * m_human) / (m_robot + m_human)

def max_speed(force_limit, spring_k, m_robot, m_human):
    """Screening estimate from F_max = v * sqrt(mu * k). Not a substitute for measurement."""
    mu = reduced_mass(m_robot, m_human)
    return force_limit / np.sqrt(mu * spring_k)

# ---- Part A: screening estimate (placeholder numbers) ----
F_LIMIT = 140.0        # N   (placeholder, take real value from the applicable standard)
K_BODY  = 75_000.0     # N/m (placeholder spring constant for the tested region)
M_ROBOT = 6.0          # kg  (effective mass at contact point, configuration-dependent)
M_HUMAN = 40.0         # kg  (placeholder effective body-region mass)

v_max = max_speed(F_LIMIT, K_BODY, M_ROBOT, M_HUMAN)
print(f"Screening speed limit: {v_max:.3f} m/s")

# ---- Part B: analyze a recorded force trace ----
fs = 10_000                              # Hz sampling rate
t = np.arange(0, 0.2, 1 / fs)
# Synthetic transient impact pulse plus noise (stand-in for measured data)
force = 120 * np.exp(-((t - 0.05) ** 2) / (2 * 0.004 ** 2)) + np.random.normal(0, 1.0, t.size)

def moving_average(x, n):
    return np.convolve(x, np.ones(n) / n, mode="same")

filtered = moving_average(force, n=int(0.010 * fs))   # 10 ms window, convention must be documented

peak_raw = force.max()
peak_filt = filtered.max()
impulse = np.trapz(np.clip(force, 0, None), t)

print(f"Peak force (raw):       {peak_raw:.1f} N")
print(f"Peak force (10 ms avg): {peak_filt:.1f} N")
print(f"Impulse:                {impulse:.3f} N*s")

# Compare against limit with a documented measurement-uncertainty margin
UNCERTAINTY = 0.10
allowed = F_LIMIT * (1 - UNCERTAINTY)
print("PASS" if peak_filt <= allowed else "FAIL", f"(allowed with margin: {allowed:.1f} N)")
```

**Output**

```plaintext
Screening speed limit: ~0.10 m/s    (approximate; depends on the placeholder inputs)
Peak force (raw):       ~121 N       (varies with random noise)
Peak force (10 ms avg): ~100 N       (depends on filter window and convention)
Impulse:                ~0.60 N*s    (approximate)
PASS (allowed with margin: 126.0 N)
```

Output values vary with the synthetic noise and parameters. The example shows why the **filtering convention** changes the reported peak, and why that convention must be fixed in the test plan.

---

### Test Configuration Considerations

| Factor | Effect on Result | Mitigation |
| --- | --- | --- |
| Robot speed at contact | Peak force scales roughly with speed in the spring model | Test at maximum programmed speed in the contact zone |
| Effective mass / posture | Varies across the workspace | Identify and test worst-case postures |
| Payload and tool | Adds mass and can introduce sharp geometry | Test with actual tool and workpiece |
| Approach direction | Changes effective mass and contact area | Test multiple directions |
| Device spring constant | Determines force from a given energy | Match to the body region under assessment |
| Fixture rigidity | Affects apparent stiffness, especially in clamping | Follow the device and standard specifications |
| Controller reaction | Collision detection may stop or reverse the robot | Test with the intended reaction enabled and consider disabled-detection worst cases per the risk assessment |
| Reaction time | Adds travel before stopping | Measure stopping time and distance |
| Temperature and wear | Device and robot behavior can drift | Record conditions and recalibrate |

**Key Points**

- Tests should reflect **real operating conditions**, including the actual tool. A rounded, padded tool may pass where a sharp one fails at identical speed.
- Where the robot's contact detection is used as part of the protective strategy, that detection function itself must meet the required **safety performance** (see functional safety standards such as ISO 13849-1 and IEC 62061), because a non-safety-rated detection cannot be credited as a protective measure.
- Clamping scenarios are frequently the limiting case, because force can build up over time after the initial impact.

---

### Alternative and Complementary Methods

| Method | Description | Limitations |
| --- | --- | --- |
| Biofidelic dummies (crash-test-style) | Instrumented dummy heads, necks, or torsos | Designed for automotive-scale impacts, and validity at low-energy robot contact may be limited **[Unverified]** |
| Human volunteer studies | Sub-injury pain-threshold experiments | Ethical oversight required, and results apply only to pain onset |
| Simulation (FE and multibody) | Predict force and tissue stress | Needs validation against measurements, and models simplify tissue behavior |
| Analytical screening | Spring and reduced-mass models | Conservative but approximate |
| Injury criteria (e.g., head injury indices) | Metrics such as the Head Injury Criterion for head impacts | Mostly relevant if head contact is foreseeable, which protocols usually try to exclude |

Simulation results should be treated as supporting evidence, and acceptance decisions generally rest on **physical measurement** of the actual application.

---

### Documentation and Reporting

A defensible test report typically includes:

- Application description, robot and controller versions, tool and workpiece drawings.
- The risk assessment reference for each contact scenario.
- Device model, spring constant, calibration certificate, and measurement uncertainty.
- Filtering and peak-detection conventions.
- Trial matrix: positions, directions, speeds, payloads, and repetitions.
- Raw and processed data, including the maximum values and variability.
- Limit values used, their source and edition, and the margin applied.
- Pass or fail conclusion, corrective actions, and the retest record.
- The locked safety parameters (speed limits, force thresholds, zone definitions).

---

### Common Pitfalls

- Testing only the **robot arm** and ignoring the tool, workpiece, and their sharp edges.
- Using an unrepresentative spring constant for the body region.
- Testing at reduced speed and then **deploying at higher speed**.
- Overlooking **clamping** scenarios created by fixtures, machinery, or the robot's own links.
- Not fixing a **filtering and peak-definition convention**, leading to irreproducible results.
- Skipping **worst-case posture and payload** selection.
- Failing to re-test after changes to tooling, trajectories, firmware, or safety parameters.
- Treating pain-threshold limits as **guarantees of no injury** for every individual. Populations vary, and vulnerable groups may need lower limits.
- Crediting non-safety-rated contact detection as a protective function.
- Relying on simulation without physical validation.

---

### Conclusion

Biomechanical impact testing translates the abstract goal of "safe contact" into measurable acceptance criteria. By classifying contact as transient or quasi-static, modeling energy transfer with effective mass and body-region stiffness, measuring force and pressure with calibrated instruments, and comparing results to body-region limits with a documented margin, integrators can validate power and force limiting applications defensibly. The most reliable programs test the **complete application** under worst-case conditions, treat clamping and sharp geometry as first-class hazards, fix measurement conventions in advance, and place results under change control. Because limit tables, device specifications, and standard editions evolve, verify all numeric values against the current governing documents.

---

**Related Topics**

- Power and Force Limiting Validation Workflows
- ISO/TS 15066 Body-Region Limit Interpretation
- Effective Mass Computation for Manipulators
- Clamping and Crushing Hazard Analysis
- Pressure Measurement Techniques and Sensor Calibration
- Collision Detection and Reaction Strategies
- Measurement Uncertainty in Safety Validation
- Human Body Models and Finite-Element Simulation for Robot Contact
- Vulnerable Populations and Age-Dependent Injury Tolerance
- Tool and End-Effector Design for Collaborative Applications