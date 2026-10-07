## Pressure Mapping and Collision Force Measurement


### Overview

**Pressure mapping** and **collision force measurement** are the empirical methods used to verify that a collaborative robot application, including its end-effector and workpiece, keeps contact forces and pressures below the limits set by the risk assessment. Calculations and datasheet values give design-stage estimates. Measurement on the real tool, in the real cell, at the real speeds and payloads shows what a body part would actually experience.

Two quantities matter:

- **Force** $F$ (N): the total load transmitted through the contact.
- **Pressure** $p$ (N/cm²): the force distributed over the contact area, $p = F/A$. A sharp or narrow tool surface can exceed pressure limits at a force well below the force limit.

Two contact types must be distinguished because they are measured differently:

| Contact type | Description | Typical tool example |
| --- | --- | --- |
| Transient (dynamic) | Short impact in which the body part can recoil or move away | Arm or tool strikes a person during motion |
| Quasi-static (clamping) | Sustained squeezing in which the body part cannot escape | Finger trapped in gripper jaws, hand trapped between tool and fixture |

**Key Points**

- Measurement validates the application as built. It does not replace the risk assessment, and a passing result applies only to the tested configuration.
- Both peak force and pressure must be evaluated, at every accessible tool surface, not only at the pad center.
- A measurement device is only meaningful if it represents the stiffness of the body region under consideration and is calibrated.
- Results vary with equipment, setup, approach angle, speed, temperature, and wear. Repeat measurements and record conditions.
- Limit values, test methods, and device requirements vary by standard edition and jurisdiction. Verify against current documents before using any figure in this reference for compliance work.

---

### Normative Context

| Document | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction; measurement is a validation step |
| ISO 10218-1 / ISO 10218-2 | Robot and robot-system safety requirements, including collaborative operation [Unverified: confirm current edition and how it treats contact-force validation] |
| ISO/TS 15066 | Collaborative robot guidance, including body-region force and pressure thresholds and measurement considerations [Unverified: confirm whether content has been superseded or absorbed in the current ISO 10218 edition] |
| RIA TR R15.806 | North American technical report on testing methods for collaborative applications [Unverified: verify applicability and current status by region] |
| ISO 13854 | Minimum gaps to avoid crushing of body parts |
| ISO 13849-1 | Safety-related parts of control systems, relevant where a monitored force function is part of the safety case |

---

### Physical Model of a Contact

#### Body Region as a Spring-Mass System

For transient contact, the body region is commonly modeled as a spring of stiffness $k$ (N/m) attached to an effective mass $m_H$ (kg). The robot, with effective mass $M$, strikes this system. The reduced mass is:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}$$

and the effective robot mass is:

$$M = \frac{m_M}{2} + m_L$$

where $m_M$ is the total moving mass of the robot and $m_L$ is the load mass, which includes the tool and workpiece.

Treating the contact as a plastic collision in which the kinetic energy of the relative motion is absorbed by the spring, the peak force is:

$$F_{peak} = v_{rel}\sqrt{\mu k}$$

Rearranging for the maximum permissible relative speed given a force limit $F_{max}$:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{\mu k}}$$

**Example**

```python
from math import sqrt

# Illustrative values only. Use the standard's tables and the measured
# stiffness of the actual measurement device for real work.
k = 75_000.0     # N/m, effective spring constant of the body region
m_H = 2.0        # kg, effective mass of the body region
m_M = 20.0       # kg, moving mass of the robot
m_L = 3.0        # kg, tool plus workpiece
v_rel = 0.25     # m/s, relative approach speed

M = m_M / 2 + m_L
mu = 1.0 / (1.0 / m_H + 1.0 / M)
F_peak = v_rel * sqrt(mu * k)

print(f"M = {M:.2f} kg")
print(f"mu = {mu:.3f} kg")
print(f"Predicted peak force = {F_peak:.1f} N")
```

**Output**



```
M = 13.00 kg
mu = 1.733 kg
Predicted peak force = 90.1 N
```

This is a design-stage prediction. The model neglects robot compliance, controller reaction, tool geometry, and damping, so measured values commonly differ from it [Inference: the model is generally treated as conservative, but the direction and size of the difference depend on the application and must be confirmed by measurement].

#### Quasi-Static Clamping

In clamping, the force is applied for as long as the tool stays closed, and the relevant quantity is the sustained force the actuator produces against the body region's stiffness. The steady-state force is set by the actuator limit (pneumatic pressure and piston area, motor current limit, or a mechanical limiter), not by the relative speed. The measurement should therefore capture both the peak during closing and the held value afterward.

#### Why Pressure Needs Its Own Measurement

The same force produces very different pressure depending on contact area:

$$p = \frac{F}{A}$$

**Example**

A 60 N force applied over a pad of 2 cm² gives 30 N/cm². The same 60 N applied through an edge contact of 0.2 cm² gives 300 N/cm², ten times higher. Force-only measurement cannot reveal this, which is why pressure-sensitive film or a pressure-mapping array is used alongside a force device.

---

### Measurement Equipment

| Equipment | Quantity measured | Strengths | Limitations |
| --- | --- | --- | --- |
| Collaborative-application force/pressure measurement device (spring-loaded load cell with selectable stiffness and a pressure-sensing surface) | Force over time, peak force, quasi-static force, and pressure | Represents body-region stiffness; designed for this purpose; logs time series | Cost; the stiffness setting must match the region under test; must be calibrated |
| Load cell with fixed backing | Force | Simple and accurate for static clamping force | Does not represent body-region compliance, so transient peaks are typically overestimated or distorted |
| Pressure-sensitive film | Pressure distribution, peak pressure range | Thin; visualizes hot spots from edge loading; low cost | One-time use; limited range per film grade; sensitive to temperature, humidity, and loading rate; not time-resolved |
| Tactile pressure-mapping array (matrix of sensing elements) | Spatial pressure distribution, time-resolved | Shows contact area and its change over time | Spatial resolution limits; calibration and drift; thickness changes the contact; range limits |
| Wrist force/torque sensor | Resultant force and moment at the flange | Useful for dynamic checks and tool-side comparison | Not a body-region model; inertia and tool dynamics affect the signal |
| Motor current or joint torque logging | Indirect force estimate | Available without extra hardware | Depends on friction and model accuracy; not a measurement of contact force |
| High-speed camera | Contact timing, deformation, approach speed | Verifies approach speed and contact location | Does not measure force directly |

#### Measurement Device Considerations

- **Stiffness representation**: the device should offer spring constants that correspond to the body regions in the applicable standard, so that the measured force reflects the energy absorbed by tissue and not a rigid wall. A rigid backing increases measured transient force for the same impact.
- **Bandwidth and sampling rate**: transient impacts last milliseconds to tens of milliseconds. The sampling rate and the sensor's mechanical bandwidth must be high enough to capture the peak. Filtering changes the peak value, so the filter settings must be documented and consistent with the applicable method [Unverified: the required sampling rate and filtering are defined by the applicable standard or the device manufacturer. Confirm the current requirements].
- **Calibration**: use a traceable calibration, and check it at intervals defined by the quality system and the manufacturer. Record the calibration date and any verification before each campaign.
- **Overlay surfaces**: a pressure film or mapping sheet placed on the measurement face changes the contact and can add compliance. Apply the method the device manufacturer or the standard describes, and note it in the record.
- **Range**: select the film grade or sensor range to bracket the expected pressure. A saturated or under-range sensor gives no usable peak.

---

### Measurement Setup

```mermaid
flowchart LR
    A[Robot with tool<br/>and workpiece] -- approaches or closes --> B[Pressure-sensitive layer<br/>film or mapping sheet]
    B --> C[Measurement face<br/>force/pressure device]
    C --> D[Spring element<br/>selected stiffness k]
    D --> E[Rigid mount to fixture]
    C -- force signal --> F[Data acquisition<br/>sampling, filtering, logging]
    B -- spatial pressure --> F
    F --> G[Analysis<br/>peak force, quasi-static force, peak pressure, contact area]
    G --> H{Within limits for body region?}
    H -- No --> I[Modify tool, speed, force setting,<br/>or add safeguarding]
    I --> A
    H -- Yes --> J[Record and approve]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<title>Contact Force Measurement Setup (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Contact Force Measurement Setup (svg_diagram)</text>

<rect x="80" y="110" width="120" height="50" fill="#9bc" stroke="#333" />
<text x="140" y="140" text-anchor="middle">Tool on robot</text>

<line x1="205" y1="135" x2="270" y2="135" stroke="#1a5fb4" stroke-width="2" />
<polygon points="270,129 282,135 270,141" fill="#1a5fb4" />
<text x="240" y="100" text-anchor="middle" fill="#1a5fb4">v_rel</text>

<rect x="282" y="105" width="8" height="60" fill="#f4a6a6" stroke="#333" />
<text x="286" y="95" text-anchor="middle">Film / map</text>

<rect x="290" y="105" width="40" height="60" fill="#e9c46a" stroke="#333" />
<text x="310" y="190" text-anchor="middle">Load cell face</text>

<polyline points="330,135 345,120 360,150 375,120 390,150 405,120 420,135" fill="none" stroke="#333" stroke-width="2" />
<text x="375" y="175" text-anchor="middle">Spring k</text>

<rect x="420" y="90" width="20" height="90" fill="#888" stroke="#333" />
<text x="430" y="205" text-anchor="middle">Rigid mount</text>

<rect x="470" y="110" width="130" height="50" fill="#ddd" stroke="#333" />
<text x="535" y="140" text-anchor="middle">Data acquisition</text>
<line x1="440" y1="135" x2="470" y2="135" stroke="#333" stroke-dasharray="4" />

<text x="320" y="260" text-anchor="middle">Force and pressure signals are logged; the spring represents body-region stiffness</text>
</svg>

**Key Points**

- The spring and mass in the device stand in for tissue compliance, so the same impact reads lower than against a rigid load cell.
- The pressure layer sits between the tool and the measurement face, so it records the contact area that the tool actually produces.
- The approach speed and the direction of contact must be controlled and recorded, because both affect the result.

---

### Test Planning

#### Selecting Measurement Locations

Choose locations from the hazard identification in the risk assessment, not from convenience.

| Location class | Examples | Rationale |
| --- | --- | --- |
| Clamping points | Gripper pads at center and corners, jaw to jaw, jaw to workpiece | Quasi-static hazard with persistent force |
| Tool-to-fixture and tool-to-arm gaps | Tool body to table, tool to forearm link, tool-changer coupling | Crush hazards that depend on pose |
| Leading surfaces in motion | Tool front face, corners, edges, protruding fasteners, cables | Transient impact from the direction of travel |
| Smallest radius features | Edges, corners, points, exposed screw heads | Highest pressure for a given force |
| Workpiece features | Corners and edges of the carried part | The part is part of the contact system |

#### Selecting Body Regions and Limits

For each location, identify which body region could realistically be contacted, and obtain the permitted force and pressure for that region from the applicable standard or the organization's risk assessment. Distinguish transient and quasi-static limits, because they are not the same. If the tool can reach the head, face, or neck, the permissible values are typically far lower, and the assessment may require that such contacts be avoided by design or by safeguarding rather than tolerated.

#### Selecting Test Conditions

| Parameter | Choice |
| --- | --- |
| Robot speed | The highest speed the application allows near the measured location, and any speeds reached during recovery or hand guiding |
| Payload | The heaviest workpiece and tool configuration |
| Approach direction | Each credible direction, including directions that put the tool edge forward |
| Robot pose | Poses at the extremes of reach and wrist angle, where effective mass and gap geometry are least favorable |
| Tool state | Open, closing, closed, holding, releasing, during tool change |
| Force setting | The nominal set point and the fault-case maximum that can be safely induced |
| Environment | Temperature and pad condition (new and worn) |

#### Repetition and Statistics

A single reading is not a result. Contact outcomes vary with alignment, approach angle, and controller timing. Repeat each condition enough times to characterize the spread, and base the pass/fail decision on the highest value, or on a high percentile with documented rationale, and not on the mean.

$$F_{reported} = \max\left(F_1, F_2, \ldots, F_n\right)$$

**Example**

```python
import statistics

# Illustrative peak force readings (N) from repeated impacts at one location.
readings = [78.4, 85.1, 81.9, 92.3, 80.2, 88.7, 83.5, 90.1, 79.8, 86.4]

mean = statistics.mean(readings)
stdev = statistics.stdev(readings)   # sample standard deviation
peak = max(readings)

F_allowed = 140.0   # N, illustrative permitted value for the region

print(f"n = {len(readings)}")
print(f"mean = {mean:.1f} N, stdev = {stdev:.1f} N")
print(f"max = {peak:.1f} N")
print(f"margin to limit (using max) = {F_allowed - peak:.1f} N")
```

**Output**



```
n = 10
mean = 84.6 N, stdev = 4.6 N
max = 92.3 N
margin to limit (using max) = 47.7 N
```

The decision uses the maximum reading and its margin to the limit. The mean would understate the worst case. How many repetitions are enough, and whether a statistical bound is acceptable, depends on the applicable method and the risk assessment [Unverified: confirm the minimum number of repetitions required by the method you follow].

---

### Procedure

```mermaid
flowchart TD
    A[Pre-test: confirm risk assessment locations<br/>and limits] --> B[Prepare device: calibration check,<br/>stiffness setting, pressure layer, DAQ settings]
    B --> C[Define test matrix: location, speed,<br/>payload, pose, direction, tool state]
    C --> D[Safety for the test itself:<br/>clear area, e-stop at hand, reduced speed first]
    D --> E[Run at reduced speed and check signals]
    E --> F[Step up to maximum permitted speed]
    F --> G[Record force-time curve, peak,<br/>quasi-static value, pressure map]
    G --> H[Repeat for statistics]
    H --> I{More conditions or locations?}
    I -- Yes --> C
    I -- No --> J[Analyze against body-region limits]
    J --> K[Report and decide on measures]
    K --> L[Re-test after any change]
```

#### Step-by-Step

1. **Review the risk assessment** to list the contact scenarios, body regions, and limits to be verified.
2. **Prepare the device**: verify calibration status, set the spring stiffness for the region under test, install the pressure layer if used, and configure sampling and filtering as the method requires.
3. **Build the test matrix** covering locations, speeds, payloads, poses, approach directions, and tool states.
4. **Make the test itself safe**: keep personnel clear of the workspace, have an emergency stop within reach, and begin at reduced speed. A measurement campaign is itself a hazardous operation.
5. **Run a low-speed check** to confirm that the device registers, the trigger and timing work, and the contact lands on the intended spot.
6. **Increase to the maximum permitted conditions** in steps, stopping if a reading approaches the limit and reviewing before continuing.
7. **Record data** for every run, including the force-time curve, peak force, quasi-static force where relevant, pressure map, contact area, and the exact conditions.
8. **Repeat** each condition to build the statistics.
9. **Analyze** the results against force and pressure limits for the region, using the highest values.
10. **Report and decide**: accept, modify the design, reduce speed or force, or add safeguarding.
11. **Re-test** after any modification and after any trigger for re-assessment.

---

### Measuring Clamping Force and Pressure at a Gripper

Clamping is a quasi-static hazard, and the procedure differs from transient impact testing.

1. Place the measurement face between the jaws, with the pressure layer on the contact surface.
2. Close the gripper at its normal closing speed and at the maximum speed the controller allows.
3. Record the **peak** during closing and the **held value** after the force settles.
4. For electric grippers, record behavior over a hold period, because thermal effects and controller behavior can change the force over time.
5. For pneumatic grippers, test at the regulator set point and at supply pressure to reveal the fault-case maximum, using a method that keeps the test safe.
6. Repeat at pad center and at corners, with jaws partially closed and fully closed, because misalignment shifts the load to an edge.
7. Test the power-loss and air-loss behavior with a dummy workpiece, and measure the force a trapped body part would experience in the resulting state.
8. Repeat with worn pads, because friction and compliance change with wear.

**Example**

```python
# Illustrative evaluation of a gripper clamping test.
# Pad area from the pressure map; forces from the device log.

peak_force_N = 62.0       # peak during closing
held_force_N = 48.0       # settled value
pad_area_cm2 = 3.0        # contact area read from the pressure map
corner_area_cm2 = 0.6     # contact area when loaded at a corner

p_center = held_force_N / pad_area_cm2
p_corner = held_force_N / corner_area_cm2

p_allowed = 150.0         # N/cm^2, illustrative permitted pressure
F_allowed = 140.0         # N, illustrative permitted quasi-static force

print(f"Pressure at pad center: {p_center:.1f} N/cm^2")
print(f"Pressure at corner:     {p_corner:.1f} N/cm^2")
print(f"Force within limit:     {peak_force_N <= F_allowed}")
print(f"Center pressure ok:     {p_center <= p_allowed}")
print(f"Corner pressure ok:     {p_corner <= p_allowed}")
```

**Output**



```
Pressure at pad center: 16.0 N/cm^2
Pressure at corner:     80.0 N/cm^2
Force within limit:     True
Center pressure ok:     True
Corner pressure ok:     True
```

The corner pressure is five times the center pressure for the same force. A passing result at the corner may still leave little margin, and the margin is worth noting in the report. If the pad wears or the jaws misalign, the effective area can shrink further.

**Conclusion**: Force and pressure pass in this illustrative case, but the corner shows where the margin is thinnest. A radiused or softer pad edge would increase the contact area and restore margin.

---

### Measuring Transient Collision Force

1. Mount the device so that the tool strikes the measurement face along a credible approach direction, with the contact point on the feature under test (flat face, edge, corner, or protruding fastener).
2. Program the robot to approach at a controlled speed. Verify the actual speed at contact, for example with the robot's reported tool-center-point speed or an external measurement, because a programmed speed is not necessarily the contact speed.
3. Allow the robot's own protective function (force or torque limit, collision detection) to operate as it would in production. Note whether the protective stop triggers, and measure the peak force before and after the stop takes effect. The peak often occurs before the stop completes.
4. Record the time series and extract the peak. Note whether a secondary peak appears when the robot pushes after the first contact or when it retreats.
5. Repeat across directions, poses, and speeds.

**Relationship between reaction delay and force**

If the system detects contact and begins to stop after a delay $t_d$, the tool continues to advance by approximately:

$$s_{delay} = v \cdot t_d$$

This extra travel compresses the body-region spring further and raises the force. Measurement under real timing captures this effect, which a static threshold does not.

**Example**

For $v = 0.25\ \text{m/s}$ and $t_d = 40\ \text{ms}$, $s_{delay} = 10\ \text{mm}$. Against a spring of $k = 75{,}000\ \text{N/m}$, a further 10 mm of compression corresponds to an additional $75{,}000 \times 0.010 = 750\ \text{N}$ if the spring could be compressed that far without yielding. In practice the contact stops long before such a compression, because the model's assumptions break down and the robot's stopping and compliance limit the load. The point of the calculation is that detection delay matters and must be measured, not that the number applies directly [Inference: simplified spring model; real contact, damping, and tissue behavior differ].

---

### Interpreting Pressure Maps

A pressure map shows where the load concentrates.

| Observation | Meaning | Typical response |
| --- | --- | --- |
| Load concentrated at an edge or corner | Geometry or misalignment concentrates force | Radius the edge, widen the pad, add compliant layer |
| Several small hot spots | Serrations, fasteners, or surface texture dominate | Cover or recess features, change the pad surface |
| Contact area shrinks over repeated cycles | Pad wear or deformation | Define a replacement interval, retest after wear |
| Contact area much smaller than the designed pad | Misalignment or tilt of the tool | Improve alignment, add compliance, recheck the mount |
| Uniform load across the pad | Geometry distributes load well | Verify margin against the limit and document |

**Reading peak pressure from film**: film grades have stated pressure ranges, and the color intensity maps to pressure through a calibration chart or an optical scanning system. Environmental conditions and loading rate affect the reading, so the film's instructions for use govern the evaluation. A scanned map provides a more repeatable reading than visual comparison.

---

### Acceptance Criteria and Decision

The acceptance criteria come from the risk assessment, with limit values from the applicable standard for the body region and contact type.

Typical decision logic:

| Result | Action |
| --- | --- |
| Force and pressure below limits with documented margin | Accept for the tested configuration and record |
| Force below limit, pressure above limit | Redesign contact geometry (larger area, radiused edges, compliant layer) and retest |
| Force above limit at transient contact | Reduce speed, reduce tool or payload mass, add compliance, or add a protective-stop or separation measure and retest |
| Force above limit at quasi-static contact | Reduce actuator force, add a mechanical limiter, change the gap geometry, or add safeguarding and retest |
| Results near the limit | Treat the margin as insufficient unless justified, and consider further reduction |
| Contact with head, face, or neck possible | Prefer to prevent the contact by design or safeguarding |

Some body regions are excluded or treated specially in the guidance, and some contact types, such as contact with sharp or pointed features, cannot be made acceptable by force limiting at all. A sharp blade or needle should be addressed by shrouding, retraction, or separation from people, not by a force result.

[Unverified: which body regions are covered, and how face and neck contact are treated, differs by edition. Confirm in the current document.]

---

### Uncertainty and Limitations

| Source | Effect | Mitigation |
| --- | --- | --- |
| Device stiffness not matching the body region | Over- or under-estimates transient force | Select the proper spring setting and record it |
| Sampling rate and filtering | Peak underestimated or distorted | Use sufficient bandwidth and consistent, documented filtering |
| Calibration drift | Systematic error | Calibrate and verify before the campaign |
| Overlay layer | Changes contact stiffness and area | Follow the device and film instructions and record the setup |
| Speed at contact differs from programmed speed | Wrong test condition | Verify actual speed at contact |
| Alignment and approach angle | Run-to-run spread | Repeat, control fixtures, test credible directions |
| Pad and tool wear | Results valid only for the tested state | Test new and worn states, retest at intervals |
| Temperature | Changes pad stiffness, film response, and sensor offset | Test across the operating range, or note limits of validity |
| Model of tissue | A spring-mass device is a simplified surrogate for biological tissue | Treat results as a standardized comparison against limits, not a prediction of any individual injury |

*Measured results vary with equipment, setup, and conditions. A passing result applies to the tested configuration and does not guarantee safety if the configuration changes.*

---

### Documentation

A measurement report should allow another engineer to reproduce the test.

| Section | Content |
| --- | --- |
| Scope | Application, tool, workpiece, and risk assessment reference |
| Equipment | Device model and serial number, stiffness setting, pressure layer type and range, calibration date |
| Acquisition settings | Sampling rate, filter type and cutoff, trigger |
| Test matrix | Locations, body regions, speeds, payloads, poses, directions, tool states |
| Conditions | Robot program version, safety configuration checksum, force settings, supply pressure, temperature, pad condition |
| Raw data | Force-time curves, pressure maps, photographs of setup |
| Results | Peak force, quasi-static force, peak pressure, contact area, per run and in summary |
| Evaluation | Comparison against limits with margins and rationale |
| Conclusion | Accept, modify, or reject, with required follow-up |
| Approval | Tester, reviewer, and dates |

**Measurement record format:**



```
Run ID: M-014
Location: Gripper finger A, outer corner
Body region: Hand / finger (quasi-static)
Tool state: Closing at max speed, then held
Robot program / safety checksum: ____ / ____
Device: model ____, k setting ____, calibration date ____
Film: type ____, range ____
Peak force: ____ N   Held force: ____ N
Peak pressure: ____ N/cm2   Contact area: ____ cm2
Limit (force / pressure): ____ N / ____ N/cm2
Margin: ____
Result: Pass / Fail / Marginal
```

---

### Re-Test Triggers

Repeat the affected measurements when any of the following changes:

- Tool geometry, finger pads, covers, or tool-changer inventory
- Payload or workpiece geometry
- Programmed speed, acceleration, path, or approach direction
- Gripper force settings, supply pressure, regulator, or limiter
- Robot or tool firmware, safety configuration, or collision-detection thresholds
- Layout, fixtures, or surfaces near the tool that create clamping geometry
- Wear or replacement of pads and compliant parts
- Measurement equipment or method, including recalibration

---

### Common Mistakes

1. **Measuring force only**: edge and corner pressure can exceed limits when total force passes.
2. **Using a rigid load cell for transient tests**: results do not represent tissue compliance and can mislead in either direction.
3. **Testing only at the pad center**: corners, edges, and fasteners usually set the worst case.
4. **Trusting the programmed speed**: contact speed can differ from the commanded value.
5. **Ignoring the reaction delay**: the peak often occurs before the protective stop completes.
6. **Reporting the mean**: the decision should use the worst-case reading with its margin.
7. **Skipping fault cases**: a regulator or limiter fault that raises the force is not captured by nominal testing.
8. **Testing only new parts**: worn pads change area and compliance.
9. **Insufficient bandwidth or heavy filtering**: the real peak is smoothed away.
10. **Treating a pass as permanent**: any change in the re-test list invalidates the result.
11. **Applying force limits to sharp tools**: a force result cannot make a blade or needle safe.
12. **Neglecting safety during the test**: the measurement campaign is a collision test and needs its own precautions.

---

### Checklist

**Preparation**

- [ ] Contact scenarios, body regions, and limits taken from the risk assessment
- [ ] Device calibrated, stiffness set for each region, pressure layer range suitable
- [ ] Sampling rate and filtering documented and appropriate
- [ ] Test safety measures in place (clear area, emergency stop, reduced-speed first run)

**Test coverage**

- [ ] Clamping points, tool-to-fixture gaps, leading surfaces, and smallest-radius features covered
- [ ] Maximum speed, payload, and extreme poses included
- [ ] Credible approach directions tested
- [ ] Fault-case force settings tested where safe
- [ ] Power-loss and air-loss behavior tested with a dummy workpiece
- [ ] New and worn pad conditions tested

**Data and evaluation**

- [ ] Peak, quasi-static force, and pressure all recorded
- [ ] Actual contact speed verified
- [ ] Repeated runs with worst-case values used for decisions
- [ ] Margins to limits stated, with marginal results flagged

**Records**

- [ ] Report reproducible, with equipment, settings, conditions, and raw data
- [ ] Safety configuration checksum and program version recorded
- [ ] Re-test triggers defined and communicated

---

### Related Topics

**Next Steps**

- Body-region force and pressure thresholds and how to interpret them
- Selecting spring stiffness and effective mass settings for measurement devices
- Calibration and traceability of force and pressure measurement equipment
- Pressure-sensitive film grades, scanning, and evaluation methods
- Tactile sensor arrays and time-resolved pressure mapping
- Protective separation distance and stopping distance measurement
- Force-limited gripper design and safe grip force selection
- Safety-rated force monitoring and reaction-time budgeting
- Statistical treatment of repeated contact measurements
- Reporting and documentation of collaborative application validation