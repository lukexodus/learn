## Pinch Points, Sharp Edges, and Hazard Elimination in Tool Design


### Overview

An end-effector is the part of a robot that touches both the workpiece and, in collaborative settings, potentially the human operator. A cobot's arm can have rounded links, joint torque limiting, and padded covers, but a tool with a pinching gripper, an exposed blade, or a sharp corner can still injure someone. The tool is often the most hazardous part of a collaborative cell.

This reference covers how to find mechanical hazards in tooling (pinch/crush points, sharp edges, entanglement, stored energy), how to eliminate or reduce them through design, and how to verify the result.

**Key Points**

- Collaborative operation is a property of the application (robot, tool, workpiece, layout, task), not of the robot alone.
- Under the hierarchy of risk reduction, eliminating a hazard by design is preferred over guarding, which is preferred over warnings and training.
- Most injuries from collaborative tooling come from clamping/crushing between tool and fixture, high contact pressure from small contact areas, and cut/puncture from edges.
- Power and force limiting (PFL) is a collaborative mode in which the robot limits force, pressure, speed, and energy so that contact with a person stays below pain/injury thresholds. It is only as safe as the tool's geometry allows, because the tool determines the contact area and the effective mass at the point of contact.
- Standards and limit values differ by edition and jurisdiction. Verify against the current editions of the documents referenced here.

---

### Regulatory and Normative Context

| Document | Relevance to tool hazards |
| --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction, including the three-step method (inherently safe design, safeguarding, information for use) |
| ISO 10218-1 / ISO 10218-2 | Safety requirements for industrial robots and robot systems/integration; the 2025 revisions are reported to incorporate collaborative-operation content [Unverified: confirm the exact scope of the current editions] |
| ISO/TS 15066 | Collaborative robot safety, including body-region contact force/pressure thresholds and the speed-limit method (may be superseded or absorbed depending on edition) |
| ISO 13854 | Minimum gaps to avoid crushing of parts of the human body |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts |
| ISO 13732-1 | Surface temperature thresholds for burn hazards |
| ISO 14120 | General requirements for guards |
| ANSI/RIA R15.06 and RIA TR R15.806 | North American adoption and collaborative testing guidance [verify applicability by region] |

*Behavior and limit values vary by edition, body region, and national adoption. Treat the figures below as design-stage guidance, not as compliance evidence.*

---

### Hazard Taxonomy for End-Effectors

#### Pinch, Shear, and Crush Points

Hazards arise wherever two surfaces move toward each other, or one moves toward a fixed surface, and a body part can be caught between them.

| Hazard source | Mechanism | Typical location |
| --- | --- | --- |
| Gripper finger to finger | Closing jaws trap a finger or hand | Parallel and angular grippers |
| Finger to workpiece | Workpiece acts as the opposing surface | Part picking, handoff to a human |
| Tool to fixture, table, or wall | Reaching motion traps a body part against a static object | Part placement, screwing, inserting |
| Tool flange to robot link | Wrist rotation closes a gap between tool body and forearm | Wrist and flange area |
| Tool changer coupling | Locking balls/pistons move during engagement | Quick-change interface |
| Shear between sliding elements | Linear slides, rack-and-pinion jaws, cam-driven fingers | Gripper body slots |
| Vacuum cup to surface | Bellows collapse trapping skin (low severity, but possible bruising) | Suction tooling |

#### Sharp Edges, Corners, and Points

- Machined edges, burrs, and sheared stock on finger pads or brackets
- Exposed fasteners and bolt ends
- Cutting tools: blades, knives, deburring tools, drill bits, dispensing needles
- Workpiece edges (a sharp part carried by a safe gripper is still a hazard)
- Sheet-metal covers with unbroken edges

#### Other Mechanical and Related Hazards

- **Entanglement and drawing-in**: rotating spindles, screwdriver bits, cable loops, hair/clothing catch points
- **Impact and ejection**: dropped workpieces, released tool from a failed changer, flying chips
- **Stored energy**: springs, pressurized pneumatic lines, vacuum reservoirs, pre-loaded gripper fingers
- **Thermal**: hot nozzles, welding tips, heated fixtures (see ISO 13732-1 for burn thresholds)
- **Cable and hose snagging**: dress packs that create loops or pinch zones against the arm

---

### Hierarchy of Risk Reduction Applied to Tooling

```mermaid
flowchart TD
    A[Identify tool hazard] --> B{Can it be removed by design?}
    B -- Yes --> C[Step 1: Inherently safe design<br/>Eliminate pinch gap, round edge, limit force]
    B -- No --> D{Can it be reduced at source?}
    D -- Yes --> C
    D -- No --> E[Step 2: Safeguarding<br/>Guards, shrouds, sensors, speed and separation monitoring]
    E --> F{Residual risk acceptable?}
    F -- No --> A
    F -- Yes --> G[Step 3: Information for use<br/>Labels, manuals, training, PPE]
    G --> H[Validate with measurement and document]
```

**Step 1, inherently safe design**: remove the hazard physically (for example, a gap too large to trap a finger, or a radiused edge).

**Step 2, safeguarding**: add protective measures that do not rely on operator behavior (a finger shroud, a presence-sensing skin, a light-curtain-triggered stop).

**Step 3, information for use**: warning labels, signage, work instructions, training, and PPE. This is the weakest layer and should never be used to justify skipping the first two.

---

### Pinch Points and Crush Hazards

#### Gap Dimensioning

ISO 13854 gives minimum gaps that prevent a body part from being crushed because it cannot be fully inserted. Commonly cited values:

| Body part | Minimum gap (mm) |
| --- | --- |
| Whole body | 500 |
| Head | 300 |
| Leg | 180 |
| Foot | 120 |
| Arm | 120 |
| Hand, wrist, fist | 100 |
| Toes | 50 |
| Finger | 25 |

[Unverified: confirm against the current edition of ISO 13854. The standard also treats very small gaps differently for fingers, and values depend on the body part and the intended protection.]

Two design strategies follow from this table:

1. **Gap greater than or equal to the table value**: the body part fits without being squeezed.
2. **Gap small enough to prevent entry**: the body part cannot enter at all.

The dangerous range is the one in between, where a fingertip enters but cannot withdraw. For gripper jaws this means the closing stroke should not pass through that range with enough force to injure, or a mechanical guard should keep fingers out of it.

#### Force and Pressure Limits

Under collaborative operation, contact can be:

- **Transient contact**: short impact, with the body part free to recoil.
- **Quasi-static contact**: sustained clamping, with the body part unable to escape (the typical gripper pinch).

Quasi-static clamping is the dominant tooling hazard because the force is applied for as long as the gripper stays closed.

ISO/TS 15066 defines body-region thresholds for force $F$ (N) and pressure $p$ (N/cm²). The hand and finger regions are typically in the low hundreds of newtons for force, while pressure thresholds are in the hundreds of N/cm² [Unverified: exact values vary by region and edition; use the standard's table for the final design].

Pressure is determined by contact area:

$$p = \frac{F}{A}$$

**Example**

A fingertip contacts a small tool edge with an effective area of 1 mm², which is 0.01 cm². With a clamping force of 50 N:

$$p = \frac{50\ \text{N}}{0.01\ \text{cm}^2} = 5000\ \text{N/cm}^2$$

This is far above typical body-region pressure thresholds, even though 50 N is well below typical force thresholds. A gripper that is acceptable by force can still fail by pressure if its contact geometry is small or sharp.

**Conclusion**: Both force and pressure limits must be met. Increasing contact area (radiused pads, soft covers, spreader plates) is often the cheapest way to reduce pressure.

#### Speed Limitation from Effective Mass (Transient Contact)

For transient contact, ISO/TS 15066 uses an energy-transfer model in which the maximum relative speed depends on the force limit, the effective masses of human and robot, and the body-region stiffness:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{\mu k}}$$

where the reduced mass is

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}$$

and the effective robot mass is

$$M = \frac{m_M}{2} + m_L$$

with:

- $F_{max}$: permitted contact force for the body region (N)
- $k$: effective spring constant of the body region (N/m)
- $m_H$: effective mass of the human body region (kg)
- $m_M$: total mass of the moving robot parts (kg)
- $m_L$: load mass, which includes the tool and workpiece (kg)

The tool and payload enter $M$ directly, so a heavier end-effector forces a lower permitted speed. This is why tool mass reduction is a safety measure as well as a performance measure.

**Example**

```python
from math import sqrt

# Illustrative values only. Use the standard's tables for real designs.
F_max = 140.0      # N, permitted force for the body region
k = 75_000.0       # N/m, effective spring constant of the body region
m_H = 2.0          # kg, effective mass of the human body region
m_M = 20.0         # kg, moving mass of the robot arm
m_L = 3.0          # kg, tool plus workpiece

M = m_M / 2 + m_L                     # effective robot mass
mu = 1.0 / (1.0 / m_H + 1.0 / M)      # reduced mass
v_rel_max = F_max / sqrt(mu * k)      # m/s

print(f"M = {M:.2f} kg")
print(f"mu = {mu:.3f} kg")
print(f"v_rel_max = {v_rel_max:.3f} m/s")
```

**Output**



```
M = 13.00 kg
mu = 1.733 kg
v_rel_max = 0.388 m/s
```

If the tool mass $m_L$ rose from 3 kg to 6 kg, $M$ would increase and the allowed speed would fall. The calculation is only a design-stage estimate. Measured validation is still required.

---

### Parallel Gripper Pinch Zones

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="sans-serif" font-size="12">
<title>Parallel Gripper Pinch Zones (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Parallel Gripper Pinch Zones (svg_diagram)</text>

<rect x="250" y="40" width="140" height="30" fill="#bbb" stroke="#333" />
<text x="320" y="60" text-anchor="middle">Robot flange</text>

<rect x="230" y="70" width="180" height="60" fill="#ddd" stroke="#333" />
<text x="320" y="105" text-anchor="middle">Gripper body (slides)</text>

<rect x="230" y="130" width="30" height="110" fill="#9bc" stroke="#333" />

<rect x="380" y="130" width="30" height="110" fill="#9bc" stroke="#333" />

<rect x="285" y="190" width="70" height="50" fill="#e9c46a" stroke="#333" />
<text x="320" y="220" text-anchor="middle">Workpiece</text>

<rect x="260" y="190" width="25" height="50" fill="none" stroke="#d00" stroke-width="2" stroke-dasharray="4" />
<rect x="355" y="190" width="25" height="50" fill="none" stroke="#d00" stroke-width="2" stroke-dasharray="4" />
<text x="95" y="215" fill="#d00">A: finger-to-workpiece gap</text>
<line x1="215" y1="213" x2="262" y2="213" stroke="#d00" />

<rect x="230" y="125" width="30" height="10" fill="none" stroke="#d00" stroke-width="2" stroke-dasharray="4" />
<text x="30" y="150" fill="#d00">B: slide-slot shear</text>
<line x1="130" y1="147" x2="228" y2="132" stroke="#d00" />

<rect x="150" y="270" width="340" height="14" fill="#888" stroke="#333" />
<text x="320" y="302" text-anchor="middle">Fixture / table</text>
<text x="440" y="262" fill="#d00">C: tool-to-fixture crush</text>
<line x1="440" y1="266" x2="400" y2="268" stroke="#d00" />

<text x="430" y="55" fill="#d00">D: flange-to-link gap</text>
<line x1="428" y1="52" x2="392" y2="52" stroke="#d00" />
</svg>

**Key Points**

- Zone A is the classic gripper pinch, a finger caught between a jaw and the part.
- Zone B is a shear hazard where the finger slides through a body slot.
- Zone C is a crush hazard between the tool and any static surface when the arm moves down.
- Zone D is a gap between tool and arm that can change size as the wrist rotates.

---

### Pinch Point Elimination Strategies

#### Gripper-Level Measures

| Measure | How it works | Trade-off |
| --- | --- | --- |
| Force-limited gripper | Motor current or pneumatic pressure limits clamp force below the body-region threshold | Reduces payload holding capacity |
| Stroke limiting | Jaws open only as far as needed for the part family | Requires changeover for different parts |
| Soft or compliant finger pads | Larger contact area and deformation reduce pressure | Reduced positional accuracy, wear |
| Radiused finger geometry | Eliminates sharp contact lines | Slightly lower grip stability |
| Finger shrouds or guards | Cover the closing gap | May reduce access to the workpiece |
| Slow closing speed | Reduces impact and gives time to withdraw | Increases cycle time |
| Gap-based design | Maintain gaps outside the crush range (for example, hand-sized gaps of about 100 mm or more where feasible, per ISO 13854) | Constrains tool size |
| Covered slide mechanisms | Bellows or sealed housings over the slides | Added mass and cleaning needs |
| Back-drivable or compliant actuation | A person can push jaws open under moderate force | Reduced holding under power loss |

#### Power-Loss Behavior: A Design Trade-Off

The gripper's state on loss of power or air creates opposing hazards:

- **Spring-closed (fail-closed)**: the part stays held, so there is no dropped workpiece, but the closing force on a trapped finger persists.
- **Spring-open (fail-open)**: a trapped finger is released, but the workpiece drops.

The correct choice depends on the application's risk assessment (workpiece mass and hazard versus likelihood of finger entrapment). Some designs use a mechanical lock (a self-locking mechanism that maintains holding force) combined with a manual release for trapped-person scenarios. A manual release must be reachable without tools and without entering the hazard zone.

#### Tool-Changer Safety

- Use coupling designs that require both a mechanical lock confirmation and a sensor signal before the robot may move.
- Do not allow the coupling to unlock while the tool is loaded or the robot is in motion (an interlock, typically via a safety-rated input).
- Keep finger-accessible gaps at the coupling outside the crush range, or cover them.
- Keep the master and tool plates well aligned so that insertion does not create a shear zone.
- Treat the tool rack as a hazard area as well, since the arm moves into it automatically.

#### Wrist and Flange Gaps

- Choose tool shapes that do not create a closing wedge between the tool body and the forearm at any wrist angle.
- Check the full range of wrist motion, not only the programmed poses, because singularity recovery and manual hand-guiding can reach unexpected configurations.
- Fill or cover variable gaps that lie in the crush range.

---

### Sharp Edges and Cutting Hazards

#### Design Principles

1. **Break all edges**: chamfer or radius every exposed edge and corner on finger bodies, brackets, and covers. As a rule of thumb, designers often specify a minimum radius of roughly 1 to 2 mm on contact-accessible edges [Inference: this is a common design practice, not a universal requirement; the necessary radius depends on the force, the material, and the risk assessment].
2. **Remove burrs**: specify deburring on drawings, because stamped, laser-cut, and machined parts often leave burrs that cut skin.
3. **Cover fastener ends**: use cap nuts, low-profile button-head screws, or recessed pockets.
4. **Avoid points**: replace pointed pins with rounded or ball-ended tips where function allows.
5. **Use soft interfaces**: elastomer sleeves or pads over metal edges that people might contact.
6. **Prefer non-metallic contact parts** (polymer fingertips) where strength allows.

#### Cutting and Pointed Process Tools

Some tools are inherently hazardous (knives, deburring spindles, dispensing needles, drills). Options include:

- **Retractable or shrouded blades**: the cutting element is exposed only during the cut and only inside a guarded zone.
- **Stop-before-approach logic**: the tool must be stopped or retracted before the robot enters a person-reachable zone.
- **Separation of function**: perform the hazardous process inside a guarded cell (non-collaborative mode) and use collaborative mode only for loading and unloading.
- **Speed and separation monitoring**: when a person enters a zone, the robot slows or stops (safety-rated sensing and a verified stopping distance are required).
- **Needle and tip covers**: spring-loaded protective covers for dispensing or probing tips.

A knife on a collaborative arm is not made safe by the arm's force limits, because the force limit does not constrain the contact pressure from a sharp edge. In such applications the risk assessment typically concludes that guarding or full separation is needed.

#### Workpiece Hazards

The tool may be safe while the part it carries is not (sheet metal, glass, castings with flash). Options:

- Request deburred or edge-protected parts from upstream.
- Use handoff positions that present the part by a safe zone.
- Add edge guards or carriers to the workpiece.
- Include the workpiece in the risk assessment as part of the tool system.

---

### Entanglement, Stored Energy, and Other Tooling Hazards

#### Rotating Tools

- Shroud rotating bits and spindles.
- Use torque limiting or clutch mechanisms so a caught item is not wound in.
- Avoid exposed set screws and keys on rotating parts.
- Stop rotation on loss of position or when the safety function triggers.

#### Cables and Hoses

- Use a dress pack that keeps routing within the arm's envelope.
- Keep cable loops from forming pinch points against the arm during wrist rotation.
- Provide strain relief and adequate slack for the full motion range, but not so much that it snags.

#### Stored Energy

- Provide a way to release pneumatic pressure safely (an exhaust valve or a dump valve) before maintenance.
- Make spring-loaded mechanisms safe to service (retaining pins, spring-release procedures).
- Mark stored-energy sources visibly.

#### Thermal Hazards

- Keep touchable surfaces below burn thresholds as defined by ISO 13732-1, which depend on material and contact time.
- Insulate or shield hot tools, and add guard covers or standoffs.
- Account for cool-down time before hand-guiding or manual intervention.

---

### Hazard Elimination Workflow

```mermaid
flowchart LR
    A[Define task and tool concept] --> B[Identify hazards<br/>pinch, shear, sharp, entangle, thermal]
    B --> C[Estimate severity and likelihood]
    C --> D[Apply design elimination]
    D --> E[Apply guarding or sensing]
    E --> F[Define information for use]
    F --> G[Measure force and pressure<br/>at defined body locations]
    G --> H{Within limits?}
    H -- No --> D
    H -- Yes --> I[Document and approve]
    I --> J[Re-assess on any tool change]
```

#### Step-by-Step Procedure

1. **Define the application**: payload, cycle, operator interaction frequency, reachable zones, and who may be present (trained operator versus visitor).
2. **Identify hazards**: walk through each tool state (open, closing, closed, holding, releasing, changing, idle, power-off) and each robot pose range.
3. **Locate contact points**: determine which body regions could be reached, in which postures, and with what likely motion.
4. **Rate the risk**: use a consistent method (for example, severity by likelihood by avoidance possibility) as per the organization's risk assessment practice.
5. **Eliminate first**: change geometry, reduce force, and increase gaps, using the strategies above.
6. **Safeguard what remains**: add shrouds, sensors, and protective stops.
7. **Specify information for use**: labels at the hazard, manual sections, and training.
8. **Validate by measurement**: measure the real tool in the real cell.
9. **Document**: record hazards, decisions, and measurements.
10. **Re-assess on change**: any change to the tool, payload, speed, program, or layout can invalidate the earlier results.

---

### Verification and Validation

#### Measurement Approaches

| Method | Purpose | Notes |
| --- | --- | --- |
| Force/pressure measurement device with calibrated spring stiffness | Measures peak and quasi-static force at defined body-region stiffness settings | Use a device that can emulate the stiffness of the target body region |
| Pressure-sensitive film | Visualizes the contact area and pressure distribution | Good for identifying hot spots from sharp geometry |
| Gap measurement | Confirms gaps against ISO 13854 values across the full motion range | Check at extreme joint angles |
| Closing-speed and stroke measurement | Verifies jaw speed and travel | Compare against the design limits |
| Power-loss test | Verifies tool behavior on loss of power or air | Test in a safe configuration with a dummy workpiece |
| Edge inspection | Verifies radius and deburring | Visual and tactile check, with a go/no-go radius gauge where practical |

#### Test Planning Considerations

- Test at multiple locations on the tool, particularly at corners, finger tips, and edges, not just at the center of the pad.
- Test at the highest speed and highest payload the application permits.
- Repeat measurements, because contact results vary with approach angle and position.
- Record the measurement device model, the stiffness setting, the measuring point, and the date.
- Re-test after any tool wear, pad replacement, or software update.

*Measured results vary with equipment, setup, and conditions. A single passing measurement does not guarantee safety across all configurations.*

---

### Design Checklist

**Pinch and crush**

- [ ] All gaps are either outside the crush range or physically inaccessible
- [ ] Clamping force is limited and verified against body-region thresholds
- [ ] Contact pressure is verified, not only force
- [ ] Closing speed and stroke are limited to what the part needs
- [ ] Tool-to-flange and tool-to-link gaps are checked through the full wrist range
- [ ] Power-loss behavior was decided by risk assessment, and a manual release exists if needed

**Edges and points**

- [ ] All accessible edges and corners are radiused or chamfered
- [ ] Burrs are removed and specified on drawings
- [ ] Fasteners are covered or recessed
- [ ] Cutting or pointed tools are shrouded, retractable, or separated from people
- [ ] Workpiece edges are considered

**Other**

- [ ] Rotating parts are shrouded and torque-limited
- [ ] Cables and hoses are routed without loops or pinch points
- [ ] Stored energy can be released safely
- [ ] Surface temperatures are within burn thresholds
- [ ] Tool mass is minimized, and its effect on allowed speed is calculated

**Documentation**

- [ ] Risk assessment covers all tool states
- [ ] Measurement results are recorded
- [ ] Labels and instructions are provided
- [ ] A re-assessment trigger is defined for tool or program changes

---

### Common Mistakes

1. **Assuming a "cobot" is safe by itself**: the force limits of the arm do not account for the tool's pinch zones or sharp geometry.
2. **Checking force but not pressure**: a small contact area can produce unacceptable pressure at a low force.
3. **Validating the wrong poses**: testing only at programmed positions and missing gaps that appear at other wrist angles or during hand-guiding.
4. **Ignoring the workpiece**: a safe gripper carrying a sharp or hot part is still hazardous.
5. **Relying on warnings**: labels do not replace design measures.
6. **Choosing power-loss behavior by default**: the fail-open versus fail-closed decision needs explicit analysis.
7. **Skipping re-assessment**: a heavier tool, a higher speed, or a new payload changes the permitted limits.
8. **Overly stiff finger pads**: hard materials increase peak pressure, while compliant ones spread it.

---

### Worked Example: Redesigning a Gripper Finger

**Scenario**: A parallel gripper with machined aluminum fingers has 90° square edges and a 3 mm wide contact tip. It picks small housings and may close on an operator's fingers during manual part loading.

**Identified problems**

- The narrow tip produces high pressure from a modest clamping force.
- The square edges are a cut and bruise hazard.
- The gap between the fingers at partial opening passes through the finger-crush range.

**Design changes**

1. Replace the 3 mm tip with a wider, radiused pad made of an elastomer over an aluminum core, increasing contact area.
2. Radius all outer edges and deburr.
3. Reduce the clamping force setting to the minimum that holds the housing with a margin, and verify against the pressure thresholds.
4. Limit the open stroke to the housing width plus a small clearance, avoiding the finger-crush gap range during normal operation.
5. Add a small finger guard on the closing side that keeps fingers from entering the closing gap.
6. Specify slow closing speed in the final approach.

**Validation**

Measure force and pressure at the pad center and at both corners, at the maximum clamping force, with a stiffness setting for the finger/hand region. Then repeat after 10,000 cycles to check wear effects on the pad.

**Conclusion**: The redesign eliminates the sharp edges, lowers the contact pressure by increasing area, and removes most of the finger-entry geometry, so the remaining risk depends less on warnings and operator behavior.

---

### Related Topics

**Next Steps**

- Contact force and pressure thresholds by body region, and how to read them
- Power and force limiting versus speed and separation monitoring versus hand guiding
- Safety-rated gripper controllers and monitored force functions
- Tool changer safety interlocks and safety-rated I/O
- Soft robotics and compliant grippers for human-safe handling
- Pressure-sensitive skin and capacitive proximity sensing on end-effectors
- Risk assessment methods and documentation for robot applications
- Thermal hazard evaluation for hot process tools
- Cable management and dress pack design
- Safe handling of sharp and hazardous workpieces