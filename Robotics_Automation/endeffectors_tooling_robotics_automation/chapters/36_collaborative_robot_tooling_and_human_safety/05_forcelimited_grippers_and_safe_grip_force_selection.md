## Force-Limited Grippers and Safe Grip Force Selection


### Overview

A force-limited gripper is an end-effector whose clamping force is bounded, by design or by control, so that a body part caught between its jaws is exposed to a force and pressure below injury or pain thresholds. In collaborative applications, selecting the grip force is a balancing act: the force must be high enough to hold the workpiece securely through acceleration, gravity, and process loads, and low enough that a person accidentally trapped in the jaws is not injured.

Power and force limiting (PFL) is a collaborative operating mode in which the robot system restricts force, pressure, speed, and energy so that contact with a person stays within permissible limits. The gripper is part of that system. The arm's own force limits do not cover the clamping force generated at the fingers, so the gripper must be assessed in its own right.

**Key Points**

- Grip force has a lower bound (what the part needs) and an upper bound (what a person can tolerate). A safe design requires a non-empty window between them.
- Both force and pressure must be checked. Contact area converts a modest force into a high pressure.
- Force limiting can be achieved mechanically (springs, pneumatic pressure regulation, compliance), electrically (motor current or torque limiting), or through monitored force sensing.
- A force limit implemented in ordinary software is not by itself a safety function. A safety-rated implementation requires an appropriate performance level or SIL, as determined by the risk assessment.
- Limit values, test methods, and normative requirements differ by standard edition and region. Verify against the current documents before using any number in this reference for compliance work.

---

### Normative Context

| Document | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles |
| ISO 10218-1 / ISO 10218-2 | Industrial robot and robot system safety requirements, including collaborative operation |
| ISO/TS 15066 | Collaborative robot guidance, including body-region force and pressure thresholds and measurement considerations [Unverified: confirm whether the current edition has been superseded or merged into ISO 10218] |
| ISO 13849-1 | Safety-related parts of control systems (performance level) |
| IEC 62061 | Functional safety of machinery control systems (SIL) |
| ISO 13854 | Minimum gaps to avoid crushing |
| ISO 11593 / ISO 9409-1 | Tool interface references relevant to robot-mounted tooling [Unverified: verify applicability to the specific gripper interface] |

---

### Gripper Force Fundamentals

#### Force Generation Methods

| Drive type | Force control method | Typical characteristics |
| --- | --- | --- |
| Pneumatic | Regulated supply pressure, pressure relief, flow control | Simple and robust; force scales with pressure and piston area; compressibility gives natural compliance; force is hard to monitor without sensors |
| Electric (servo or stepper) | Motor current or torque limit, closed-loop force control | Programmable force and speed; force accuracy depends on friction and transmission efficiency; can be monitored in firmware |
| Hydraulic | Pressure regulation | High force density; rarely used in collaborative cells because of leakage and force capability |
| Vacuum | Vacuum level regulation | No pinch between jaws, but surface and seal hazards remain |
| Soft or compliant (pneumatic fingers, fin-ray structures) | Pressure and structural compliance | Low force and large contact area by design |
| Magnetic or electroadhesive | Field strength or voltage | No mechanical clamping, with application-specific limits on payload and workpiece material |

#### Pneumatic Force Estimate

For a pneumatic gripper, the clamping force at the jaws is approximately:

$$F_{grip} = \eta \cdot p \cdot A \cdot \frac{L_{piston}}{L_{jaw}}$$

where $p$ is the gauge pressure, $A$ is the effective piston area, $\eta$ is mechanical efficiency, and the ratio term accounts for the lever or wedge geometry between the piston and the jaws. The geometry ratio and efficiency vary by gripper mechanism, so the manufacturer's force-versus-pressure chart should be treated as the authoritative source.

#### Electric Gripper Force Estimate

For an electric gripper with a screw or rack drive, the force is approximately:

$$F_{grip} = \frac{\eta \cdot k_t \cdot I}{r}$$

where $k_t$ is the effective torque constant (including any gearing), $I$ is the motor current, and $r$ is the effective lever arm or screw lead conversion. Friction and temperature shift the real value from the estimate. Electric grippers also store kinetic energy in the rotor and drive train, so the force at the moment of contact can overshoot the steady-state setting.

---

### The Safe Grip Force Window

#### Lower Bound: Force Needed to Hold the Part

The minimum grip force depends on the friction between finger and workpiece, the number of contact surfaces, the part's mass, and the acceleration of the motion.

For a two-finger friction grip, each finger contributes a normal force $F_n$ and the friction force opposes slip:

$$2 \mu F_n \geq m (g + a) \cdot S_f$$

so the required per-finger normal force is:

$$F_n = \frac{m (g + a) \cdot S_f}{2 \mu}$$

with:

- $m$: workpiece mass (kg)
- $g$: gravitational acceleration (9.81 m/s²)
- $a$: peak acceleration of the robot motion in the worst direction (m/s²)
- $\mu$: coefficient of friction between finger and workpiece
- $S_f$: safety factor (commonly 1.5 to 3 or more, depending on how uncertain the friction and process loads are) [Inference: typical design practice, not a normative value]

For a form-fit grip, where the finger geometry mechanically captures the part, much less normal force is required, because the part cannot slip regardless of friction. Form-fit gripping is therefore one of the most effective ways to widen the safe window.

#### Upper Bound: Force a Person Can Tolerate

The upper bound comes from the permitted force and pressure for the body region that could be trapped (typically fingers, hand, or back of hand for a gripper). ISO/TS 15066 provides tabulated values for body regions, distinguishing quasi-static contact (a person clamped for a sustained period) from transient contact (a brief impact). Gripper clamping is generally quasi-static.

The design condition is:

$$F_{grip,max} \leq F_{allowed}(\text{body region}) \quad \text{and} \quad p_{max} = \frac{F_{grip,max}}{A_{contact}} \leq p_{allowed}(\text{body region})$$

Here $F_{grip,max}$ is the highest force the gripper can produce under any single-fault or foreseeable condition, not only the nominal set point.

#### Window Condition

$$F_{required} \leq F_{set} \leq F_{allowed}$$

If $F_{required} > F_{allowed}$, no safe set point exists for this combination of part, finger design, and motion. The design must change.

**Example**

```python
# Illustrative values only. Use the standard's tables and measured data for real designs.

m = 0.8        # kg, workpiece mass
g = 9.81       # m/s^2
a = 3.0        # m/s^2, peak acceleration of the application
mu = 0.4       # friction coefficient, finger to part
S_f = 2.0      # safety factor
n_fingers = 2

F_required_total = m * (g + a) * S_f / mu   # total normal force across the pair
F_required_per_finger = F_required_total / n_fingers

# Hypothetical allowed quasi-static force for the target body region
F_allowed = 140.0   # N (illustrative)

print(f"Total friction-grip normal force needed: {F_required_total:.1f} N")
print(f"Per-finger normal force: {F_required_per_finger:.1f} N")
print(f"Window open: {F_required_per_finger <= F_allowed}")
```

Note that the formula above divides the friction demand across two contact faces. The equation in the previous subsection treats the total friction capacity as $2 \mu F_n$, which matches the per-finger computation below.

**Output**



```
Total friction-grip normal force needed: 51.2 N
Per-finger normal force: 25.6 N
Window open: True
```

In this example the printed total is the sum of the normal forces over both fingers when each finger carries friction $\mu F_n$ and the demand is $m(g+a)S_f$ in total. The per-finger value is the number to compare with a per-finger force limit. The result shows a comfortable window, so a force set point near the lower end of the window, with margin, is appropriate.

**Conclusion**: The safest set point is the lowest force that satisfies the holding requirement with a justified safety factor, not the maximum the gripper can produce.

---

### Visualizing the Force Window

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="12">
<title>Safe Grip Force Window (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Safe Grip Force Window (svg_diagram)</text>

<line x1="60" y1="140" x2="600" y2="140" stroke="#333" stroke-width="2" />
<text x="330" y="175" text-anchor="middle">Grip force (N)</text>

<rect x="60" y="90" width="170" height="50" fill="#f4a6a6" stroke="#333" />
<text x="145" y="120" text-anchor="middle">Part slips or drops</text>

<rect x="230" y="90" width="190" height="50" fill="#a8d5a2" stroke="#333" />
<text x="325" y="120" text-anchor="middle">Safe window</text>

<rect x="420" y="90" width="180" height="50" fill="#f4a6a6" stroke="#333" />
<text x="510" y="120" text-anchor="middle">Exceeds body-region limit</text>

<line x1="230" y1="75" x2="230" y2="145" stroke="#333" stroke-dasharray="4" />
<text x="230" y="68" text-anchor="middle">F_required</text>
<line x1="420" y1="75" x2="420" y2="145" stroke="#333" stroke-dasharray="4" />
<text x="420" y="68" text-anchor="middle">F_allowed</text>

<polygon points="265,85 275,85 270,95" fill="#1a5fb4" />
<text x="270" y="200" text-anchor="middle" fill="#1a5fb4">Chosen set point (with margin above F_required)</text>
<line x1="270" y1="97" x2="270" y2="190" stroke="#1a5fb4" stroke-dasharray="3" />

<text x="320" y="235" text-anchor="middle" fill="#a00">Fault-case maximum force must also remain below F_allowed</text>
</svg>

**Key Points**

- The left boundary is set by physics of holding the part.
- The right boundary is set by human injury and pain tolerance.
- The set point is chosen inside the window with margin on both sides.
- The fault-case maximum (regulator failure, current-limit failure, software error) must also stay below the right boundary, otherwise the nominal set point is not what protects the person.

---

### Contact Pressure, Not Only Force

Force limits alone do not protect against localized damage. The pressure experienced by tissue depends on the contact area:

$$p = \frac{F}{A}$$

**Example**

A finger pad that contacts a person over a 20 mm × 10 mm area, with a 60 N clamping force:

$$A = 20\ \text{mm} \times 10\ \text{mm} = 200\ \text{mm}^2 = 2\ \text{cm}^2$$



$$p = \frac{60\ \text{N}}{2\ \text{cm}^2} = 30\ \text{N/cm}^2$$

The same 60 N applied through a 2 mm wide edge, 10 mm long, gives an area of 0.2 cm² and a pressure of 300 N/cm², ten times higher. Finger geometry therefore determines whether a force set point is acceptable.

Design measures that lower contact pressure:

- Wide, flat, or gently curved finger pads rather than ridges or points
- Radiused edges on all finger surfaces that could contact a person
- Elastomer or foam pad layers that deform and spread load
- Spreader plates behind compliant pads
- Avoiding serrations or teeth on fingers except where the workpiece requires them, and shrouding them if so

---

### Force-Limiting Strategies

#### Mechanical and Pneumatic Limiting

- **Pressure regulator with a locked or tamper-resistant setting**: limits supply pressure. A regulator failure can raise pressure to the supply level, so the fault-case force must be assessed at supply pressure unless a pressure relief valve or a second limiting device is fitted.
- **Pressure relief valve in the gripper circuit**: caps the pressure independently of the regulator.
- **Mechanical force-limiting element (spring or slip clutch in the finger linkage)**: the jaw force cannot exceed the spring preload regardless of drive command. This is an inherently limited design and is generally easier to defend in a risk assessment than a software limit.
- **Compliant fingers**: structural flexibility limits the force transmitted for a given displacement.

#### Electric Gripper Limiting

- **Current or torque limit in the drive**: limits motor output. Verify the limit is enforced by the drive hardware or firmware, and whether it is monitored.
- **Force-controlled closing**: the controller closes the jaws until a force set point is reached, then holds. Contact detection logic should ensure the jaws do not accelerate into the object and overshoot the set point.
- **Velocity limit near contact**: reduces impact force and dynamic overshoot.
- **Integrated force or torque sensing**: measures actual force and enables monitoring against a limit.
- **Safety-rated limiting**: for applications where the risk assessment requires it, the force limit is implemented as a safety function with a defined performance level, with redundancy and diagnostics. The manufacturer's safety documentation specifies which functions are certified.

#### Comparison

| Approach | Strength | Weakness |
| --- | --- | --- |
| Fixed mechanical limiter | Independent of software; simple to justify | Fixed force, so less flexible across parts |
| Regulated pneumatics | Adjustable, low cost | Regulator or supply faults can raise force; compressibility affects force repeatability |
| Electric, non-safety-rated limit | Programmable and repeatable | Limit relies on standard control software; may not qualify as a safety function |
| Electric, safety-rated force monitoring | Programmable and defensible when certified | Higher cost and complexity; certification scope must be checked |
| Soft or compliant gripper | Low force and large contact area by design | Lower payload and positioning precision |

---

### Safe Grip Force Selection Procedure

```mermaid
flowchart TD
    A[Define workpiece: mass, geometry, surface, hazards] --> B[Define motion: speed, acceleration, orientation]
    B --> C[Compute F_required with friction or form fit and safety factor]
    C --> D[Identify body regions that could be trapped]
    D --> E[Look up F_allowed and p_allowed for each region]
    E --> F[Design finger geometry to set contact area A]
    F --> G{F_required <= F_allowed and p within limit?}
    G -- No --> H[Change design:<br/>form-fit fingers, softer pads, lower acceleration,<br/>more contact surfaces, guarding]
    H --> C
    G -- Yes --> I[Choose set point with margin]
    I --> J[Evaluate fault-case maximum force]
    J --> K{Fault force below F_allowed?}
    K -- No --> L[Add independent limiter or safety-rated monitoring]
    L --> J
    K -- Yes --> M[Measure force and pressure on the real tool]
    M --> N[Document, approve, and define re-assessment triggers]
```

#### Step-by-Step

1. **Characterize the workpiece**: mass, center of gravity, surface finish, material, rigidity, and fragility. A fragile part imposes its own maximum force, which can be lower than the human limit.
2. **Characterize the motion**: peak acceleration and orientation of the grip relative to gravity (a vertical grip carrying weight through friction is the worst case).
3. **Compute the required grip force**: use the friction or form-fit model, include a justified safety factor, and add allowances for process loads (insertion force, screwing torque, pulling from a fixture).
4. **Identify the exposure**: which body regions could realistically enter the jaw gap, and whether the contact is quasi-static.
5. **Obtain allowed values**: from the current edition of the applicable standard or from the organization's risk assessment, for each region.
6. **Design the contact geometry**: set the contact area and edge radii so the pressure criterion is met at the proposed force.
7. **Check the window**: confirm the required force is below the allowed force with margin.
8. **Select the set point and the limiting method**: closer to the lower bound, with the limiting method matched to the risk level.
9. **Analyze faults**: regulator failure, current-limit failure, software defects, power loss, sensor drift.
10. **Validate by measurement**: with calibrated equipment on the real gripper.
11. **Record and monitor**: store the set point, the verification data, and the change-control rules.

---

### Dynamic Effects and Overshoot

A static force set point does not describe everything a person experiences. Several dynamic effects can produce higher peak forces:

- **Closing impact**: jaws closing at speed deliver kinetic energy. Reducing approach speed lowers the peak.
- **Controller overshoot**: a force controller tuned for fast response can overshoot the set point momentarily.
- **Drive-train stored energy**: motor rotor inertia and spring elements release energy on contact.
- **Pneumatic pressure rise**: the pressure in the cylinder rises over time after the valve opens, so force can continue to grow if the jaws are blocked and the supply is unrestricted.
- **Combined motion**: the robot arm moving while the gripper closes adds the arm's own contact force to the clamping force.
- **Pre-load and wear**: spring preload drifts and friction changes with wear, shifting the real force from the nominal setting.

**Key Points**

- Measure the peak force as well as the steady-state force.
- Test at the worst-case approach speed and the worst-case supply pressure or current limit.
- Treat a manufacturer's nominal force rating as a starting point rather than a verified value for the finished application.

---

### Verification and Validation

#### Measurement Methods

| Method | Purpose | Notes |
| --- | --- | --- |
| Collaborative-application force/pressure measurement device | Measures force and pressure with a defined spring stiffness representing a body region | Use a device that can be calibrated and configured for the relevant stiffness values |
| Pressure-sensitive film | Shows contact area and local pressure hot spots | Useful for spotting edge loading from misaligned fingers |
| Load cell between jaws | Measures static clamping force | Does not capture dynamic effects unless sampling is fast enough |
| Motor current logging | Estimates electric gripper force indirectly | Depends on calibration and efficiency assumptions |
| Pressure transducer in the pneumatic line | Verifies supply and cylinder pressure | Confirms the regulator setting and fault behavior |

#### Test Plan Considerations

- Measure at several points on the finger (center, corners, and edges), because alignment and compliance change the local result.
- Test at the highest speed and payload the application permits.
- Repeat measurements, because results vary with approach angle, finger alignment, and temperature.
- Test the fault cases that can be safely induced (for example, regulator set to supply pressure with a pressure-limited test setup).
- Test power-loss and air-loss behavior with a dummy workpiece.
- Record the device model, stiffness setting, measurement location, set point, and date.
- Re-test after pad replacement, wear, software updates, or any change in payload.

*Measured results vary with equipment, setup, and conditions. A passing measurement applies to the tested configuration, and does not guarantee safety if the configuration changes.*

---

### Worked Example: Selecting Grip Force for a Handover Gripper

**Scenario**: A cobot hands small plastic housings (0.5 kg) to an operator at a loading station. The two-finger electric gripper has flat aluminum fingers, and the operator reaches in to take the part while the gripper is still closed.

**Step 1: required force**

With $\mu = 0.3$ between aluminum and the housing, peak acceleration $a = 2\ \text{m/s}^2$, and safety factor $S_f = 2.5$:

$$F_{total} = \frac{m (g + a) S_f}{\mu} = \frac{0.5 \times (9.81 + 2) \times 2.5}{0.3} \approx 49.2\ \text{N}$$

This is the total normal force across the pair, so about 24.6 N per finger.

**Step 2: improve the window by design**

- Add elastomer pads on the fingers to raise the friction coefficient (for example, to roughly 0.6, which is application and material dependent and must be verified for the real pair). The required force falls to roughly half.
- Add a shallow form-fit pocket matched to the housing, so the part is captured geometrically and friction carries less of the load.
- Reduce handover acceleration.

**Step 3: pressure check**

With pad contact area of 3 cm² per finger and about 25 N of force, the pressure on a trapped finger is roughly 8 N/cm², comfortably below typical body-region pressure thresholds [Unverified: confirm with the applicable standard table for the hand and finger region].

**Step 4: fault case**

If the drive current limit failed and the motor could output its peak current, the jaw force might reach several times the set point. This fault case is checked against the allowed value. If it exceeds that value, add a mechanical limiter or a safety-rated force monitor.

**Step 5: handover logic**

- Use a handover mode in which the gripper opens on a detected pull from the operator (a pull-detection threshold based on force or position change), rather than relying on the operator to overcome the full clamping force.
- Keep the open position bounded so the gap does not pass through the finger-crush range during normal operation.

**Conclusion**: The selected set point is near the lower end of the window, the contact pressure is low because of the pads and flat geometry, and the fault case is covered by an independent limiter. The risk no longer depends on operator behavior alone.

---

### Common Mistakes

1. **Choosing the maximum available force "to be safe" for the part**: this expands the human hazard and often is not needed.
2. **Checking force and ignoring pressure**: sharp or narrow finger geometry defeats a force-based approval.
3. **Treating the nominal set point as the maximum**: the fault-case maximum is what determines worst-case exposure.
4. **Relying on a software limit without assessing its safety integrity**: a limit in ordinary control code can be changed or fail, so its role in the risk assessment should be justified.
5. **Ignoring dynamics**: closing speed, overshoot, and arm motion raise the peak force above the static value.
6. **Using an uncalibrated friction coefficient**: oily, dusty, or worn surfaces can change the required force substantially.
7. **Forgetting the workpiece limit**: a fragile part may impose a lower force limit than the human threshold.
8. **Not re-validating after changes**: pad wear, a new part, a higher acceleration, or a firmware update can change the window.
9. **Assuming a collaborative-rated gripper makes the application collaborative**: the whole application, including the part and the finger design, must be assessed.

---

### Design Checklist

**Force window**

- [ ] Required grip force computed with friction or form-fit model and a justified safety factor
- [ ] Process loads included (insertion, pulling, torque)
- [ ] Allowed force and pressure identified for each reachable body region
- [ ] Set point chosen with margin on both sides of the window

**Contact geometry**

- [ ] Wide, radiused finger pads; no sharp ridges at accessible surfaces
- [ ] Compliant layers where possible
- [ ] Form-fit features used to reduce the friction-based force requirement

**Limiting and faults**

- [ ] Limiting method identified (mechanical, pneumatic, electric, safety-rated)
- [ ] Fault-case maximum force evaluated and below the allowed value
- [ ] Safety integrity of any force-limiting function matched to the risk assessment
- [ ] Power-loss and air-loss behavior decided and tested

**Verification**

- [ ] Force and pressure measured on the real gripper with calibrated equipment
- [ ] Peak and quasi-static values both recorded
- [ ] Multiple contact locations tested
- [ ] Re-assessment triggers defined for tool, payload, speed, or software changes

---

### Related Topics

**Next Steps**

- Body-region force and pressure thresholds and how to interpret them
- Force/pressure measurement devices and calibration practice
- Safety-rated gripper controllers and monitored force functions (ISO 13849-1 performance levels)
- Form-fit and adaptive finger design to reduce clamping force
- Soft robotic and fin-ray style grippers for human-safe handling
- Handover and pull-detection strategies for human-robot object transfer
- Tool changer interlocks and safety-rated I/O
- Fault analysis (FMEA) for pneumatic and electric gripper circuits
- Gripper pad materials, friction characterization, and wear management
- Risk assessment documentation for collaborative applications