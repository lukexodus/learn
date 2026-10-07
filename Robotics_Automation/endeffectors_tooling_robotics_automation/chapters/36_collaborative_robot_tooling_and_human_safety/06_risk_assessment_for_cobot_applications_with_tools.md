## Risk Assessment for Cobot Applications with Tools


### Overview

A risk assessment for a collaborative robot (cobot) application is a documented, iterative analysis of every hazard the complete application can present to people, followed by risk reduction and verification. The unit of assessment is the **application**, not the robot. The application includes the arm, the end-effector (the tool at the robot flange, such as a gripper, screwdriver, or dispensing nozzle), the workpiece, the fixtures, the layout, the task sequence, and the people who interact with it.

A cobot's built-in safety features cannot make a hazardous tool safe. Joint torque limiting does not constrain the pressure from a sharp blade, the clamping force of a gripper, or the heat of a nozzle. The tool and workpiece usually dominate the residual risk of a collaborative cell, so the tool is a primary subject of the assessment.

**Key Points**

- Risk assessment is a process that repeats until residual risk is acceptable. It is not a one-time form.
- The assessment covers the whole application, and the tool and workpiece are mandatory scope items.
- Hazards are identified per task and per machine state, not per component.
- Risk reduction follows a hierarchy: inherently safe design first, safeguarding second, information for use last.
- Collaborative operation (power and force limiting, speed and separation monitoring, hand guiding, safety-rated monitored stop) is a risk reduction measure that must itself be validated.
- Limit values, required methods, and legal obligations vary by standard edition and jurisdiction. Verify against current documents before relying on any figure in this reference.

---

### Normative and Legal Context

| Document | Role in the assessment |
| --- | --- |
| ISO 12100 | Core principles for risk assessment and risk reduction on machinery, including the three-step method |
| ISO 10218-1 / ISO 10218-2 | Safety requirements for industrial robots and for robot systems and integration, including collaborative operation [Unverified: confirm the scope and numbering of the current editions] |
| ISO/TS 15066 | Collaborative robot guidance, including body-region force and pressure thresholds [Unverified: confirm whether the content has been superseded or absorbed in the current edition of ISO 10218] |
| ISO 13849-1 | Safety-related parts of control systems, with required Performance Level (PL a to e) |
| IEC 62061 | Functional safety of machinery control systems, with Safety Integrity Level (SIL) |
| ISO 13854 | Minimum gaps to avoid crushing of body parts |
| ISO 13855 | Positioning of safeguards relative to approach speeds of body parts |
| ISO 13857 | Safety distances to prevent hazard zones being reached |
| ISO 13732-1 | Surface temperature thresholds for burn hazards |
| IEC 60204-1 | Electrical equipment of machines |
| ISO 4414 | General rules for pneumatic fluid power systems |
| ANSI/RIA R15.06 and RIA TR R15.806 | North American robot safety standard and collaborative testing guidance [verify applicability by region] |
| EU Machinery Directive 2006/42/EC and Regulation (EU) 2023/1230 | European legal framework for machinery [Unverified: confirm the application date of the Regulation and transition arrangements] |

*A standard describes a method. The legal duty to assess risk and demonstrate conformity comes from the applicable regulation in the jurisdiction of use.*

---

### The Risk Assessment Process

The method in ISO 12100 is iterative: determine limits, identify hazards, estimate risk, evaluate risk, reduce risk, then repeat until the residual risk is acceptable.

```mermaid
flowchart TD
    A[1. Determine limits of the application<br/>use, space, time, foreseeable misuse] --> B[2. Identify hazards<br/>per task, per state, per tool]
    B --> C[3. Estimate risk<br/>severity, probability of occurrence, avoidance]
    C --> D[4. Evaluate risk<br/>is risk reduction required?]
    D -- No --> H[Document and approve]
    D -- Yes --> E[5. Reduce risk]
    E --> E1[Step 1: Inherently safe design]
    E1 --> E2[Step 2: Safeguarding and protective measures]
    E2 --> E3[Step 3: Information for use]
    E3 --> F[6. Verify and validate measures]
    F --> G{Residual risk acceptable<br/>and no new hazards created?}
    G -- No --> B
    G -- Yes --> H
    H --> I[Re-assess on any change]
```

---

### Step 1: Determine the Limits of the Application

The limits define the scope. An assessment based on an incomplete or optimistic description will miss hazards.

| Limit category | What to define |
| --- | --- |
| Use limits | Intended tasks, operating modes, who interacts (trained operator, maintenance, visitor), whether vulnerable persons could be present |
| Space limits | Robot reach and workspace, tool envelope including the largest workpiece, operator positions, walls, fixtures, and tables that create crush surfaces |
| Time limits | Expected life of wear parts such as finger pads and cables, inspection and replacement intervals |
| Other limits | Environment (dust, oil, temperature), payload range, speeds, supply pressure, tool-changer inventory |
| Foreseeable misuse | Reaching into a closing gripper, leaning on the arm, bypassing a guard, loading an unapproved part, adjusting speed to improve cycle time |

**Tool-specific limit data to record:**

- Tool mass, centre of gravity, and maximum payload including the workpiece
- Maximum clamping force or process force, and how it is generated and limited
- Open and closed dimensions of the tool, stroke range, and closing speed
- Edge, corner, and point geometry on all accessible surfaces
- Process energy: heat, rotation, cutting, laser, high-pressure fluid, electrical
- Behavior on loss of power, air pressure, or signal
- Tool-changer behavior and the set of tools that may be mounted

---

### Step 2: Hazard Identification

#### Task-Based Method

Identify hazards by walking through each task and each machine state. A hazard that exists only during tool change, jam clearing, or teaching is still a hazard.

**Machine and tool states to walk through:**

1. Commissioning and teaching (including hand guiding)
2. Normal automatic operation
3. Human-robot interaction steps (loading, handover, inspection, adjustment)
4. Tool change and tool setup
5. Fault and jam recovery
6. Cleaning, maintenance, and calibration
7. Power loss, air loss, and emergency stop
8. Restart after a stop
9. Decommissioning and transport

#### Hazard Categories for Tool-Equipped Cobot Applications

| Category | Typical sources in the tool or application | Example consequence |
| --- | --- | --- |
| Crushing and pinching | Gripper jaws, tool to fixture, tool to arm link, tool-changer coupling | Finger fracture, hand crush |
| Shearing | Sliding gripper slots, rack-and-pinion jaws | Laceration, amputation |
| Cutting and puncture | Blades, needles, drill bits, sharp workpiece edges, exposed fasteners | Cuts, punctures |
| Impact | Arm or tool striking a person, dropped or ejected workpiece, released tool | Bruising, fractures |
| Entanglement and drawing-in | Rotating spindles, screwdriver bits, loose cables, hair, clothing | Entrapment, wounds |
| Thermal | Hot nozzles, welding tips, heated fixtures, hot workpieces | Burns |
| Electrical | Damaged cables, tool power supplies, welding equipment | Shock, burns |
| Pneumatic and hydraulic | Stored pressure, hose whip, sudden actuation on pressure restoration | Impact, injection injury |
| Radiation | Laser tools, UV curing, welding arc | Eye and skin injury |
| Substances | Adhesive, solvent, fumes, dust, coolant mist | Irritation, poisoning, respiratory harm |
| Noise and vibration | Pneumatic exhaust, spindles, ultrasonic tools | Hearing loss |
| Ergonomics | Awkward loading height, repetitive handover, reach distance | Musculoskeletal strain |
| Control system | Software errors, sensor failure, loss of safety function | Unexpected motion or force |
| Human factors | Habituation to a "safe" robot, rushed use, unclear status indication | Unsafe behavior |

#### Collaborative Contact Types

Collaborative assessment distinguishes the kinds of contact that can occur:

| Contact type | Description | Typical tool relevance |
| --- | --- | --- |
| Transient contact | Short impact in which the body part can recoil or move away | Arm or tool strikes a person during motion |
| Quasi-static contact | Sustained clamping or squeezing in which the body part cannot escape | Finger caught in gripper jaws, hand trapped between tool and fixture |
| Intended contact | Contact that is part of the task | Handover, hand guiding |
| Unintended contact | Contact that arises from error, misuse, or unforeseen position | Reaching into the workspace at the wrong moment |

Quasi-static clamping is generally the dominant tool hazard because the force persists for as long as the tool remains closed.

---

### Step 3: Risk Estimation

Risk combines the **severity** of possible harm with the **probability** that the harm occurs. Probability is built from exposure frequency, the likelihood of the hazardous event, and the possibility of avoiding or limiting the harm.

$$R = f(S,\ P_{occ})\quad\text{with}\quad P_{occ} = f(\text{exposure},\ \text{event likelihood},\ \text{avoidance})$$

#### Factors for Probability

| Factor | Question | Tool example |
| --- | --- | --- |
| Exposure | How often and for how long is a person in the hazard zone? | Operator loads the gripper every cycle versus once per shift |
| Event likelihood | How likely is the hazardous event while exposed? | Probability the gripper closes while a hand is in the gap |
| Avoidance | Can the person perceive the hazard and escape or limit the harm? | Slow closing jaws versus fast; presence of an accessible manual release |

#### Severity Considerations

Severity depends on the body region reachable, the energy, and the contact geometry. Consider:

- Reversible versus irreversible injury (bruise versus fracture or amputation)
- Whether harm is limited to one person or could affect several
- Body regions with lower tolerance thresholds, such as the head and neck
- Secondary consequences, such as a dropped workpiece or a fall caused by a startle response

#### Method A: Scored Risk Matrix

A matrix assigns severity ($S$) and likelihood ($L$) scores and multiplies them. The scale below is illustrative. Organizations define their own scales and acceptance criteria, and the scales must be applied consistently.

| Score | Severity (S) | Likelihood (L) |
| --- | --- | --- |
| 1 | Negligible, first-aid only | Very unlikely |
| 2 | Minor, reversible, medical treatment | Unlikely |
| 3 | Serious, possibly irreversible | Possible |
| 4 | Fatal or permanent disabling | Likely |

$$R = S \times L$$

| Risk index | Rating | Typical action |
| --- | --- | --- |
| 1 to 4 | Low | Acceptable if the hazard is documented and the controls are maintained |
| 5 to 8 | Medium | Reduce further where reasonably practicable, with documented justification |
| 9 to 16 | High | Not acceptable without further risk reduction |

[Inference: the thresholds above are a common internal convention and are not defined by ISO 12100. The acceptable level of risk is set by the organization within legal requirements.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" font-family="sans-serif" font-size="12">
<title>Risk Matrix, Severity by Likelihood (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-size="14" font-weight="bold">Risk Matrix, Severity by Likelihood (svg_diagram)</text>

<text x="160" y="46" text-anchor="middle">L1</text>
<text x="240" y="46" text-anchor="middle">L2</text>
<text x="320" y="46" text-anchor="middle">L3</text>
<text x="400" y="46" text-anchor="middle">L4</text>
<text x="280" y="290" text-anchor="middle">Likelihood (increasing to the right)</text>

<text x="95" y="80" text-anchor="end">S4</text>
<text x="95" y="130" text-anchor="end">S3</text>
<text x="95" y="180" text-anchor="end">S2</text>
<text x="95" y="230" text-anchor="end">S1</text>
<text x="30" y="150" transform="rotate(-90 30 150)" text-anchor="middle">Severity</text>

<rect x="120" y="55" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="160" y="85" text-anchor="middle">4</text>
<rect x="200" y="55" width="80" height="50" fill="#f7e08a" stroke="#333" /><text x="240" y="85" text-anchor="middle">8</text>
<rect x="280" y="55" width="80" height="50" fill="#f4a6a6" stroke="#333" /><text x="320" y="85" text-anchor="middle">12</text>
<rect x="360" y="55" width="80" height="50" fill="#f4a6a6" stroke="#333" /><text x="400" y="85" text-anchor="middle">16</text>

<rect x="120" y="105" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="160" y="135" text-anchor="middle">3</text>
<rect x="200" y="105" width="80" height="50" fill="#f7e08a" stroke="#333" /><text x="240" y="135" text-anchor="middle">6</text>
<rect x="280" y="105" width="80" height="50" fill="#f4a6a6" stroke="#333" /><text x="320" y="135" text-anchor="middle">9</text>
<rect x="360" y="105" width="80" height="50" fill="#f4a6a6" stroke="#333" /><text x="400" y="135" text-anchor="middle">12</text>

<rect x="120" y="155" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="160" y="185" text-anchor="middle">2</text>
<rect x="200" y="155" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="240" y="185" text-anchor="middle">4</text>
<rect x="280" y="155" width="80" height="50" fill="#f7e08a" stroke="#333" /><text x="320" y="185" text-anchor="middle">6</text>
<rect x="360" y="155" width="80" height="50" fill="#f7e08a" stroke="#333" /><text x="400" y="185" text-anchor="middle">8</text>

<rect x="120" y="205" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="160" y="235" text-anchor="middle">1</text>
<rect x="200" y="205" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="240" y="235" text-anchor="middle">2</text>
<rect x="280" y="205" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="320" y="235" text-anchor="middle">3</text>
<rect x="360" y="205" width="80" height="50" fill="#a8d5a2" stroke="#333" /><text x="400" y="235" text-anchor="middle">4</text>

<rect x="465" y="70" width="18" height="18" fill="#a8d5a2" stroke="#333" /><text x="490" y="84">Low</text>
<rect x="465" y="100" width="18" height="18" fill="#f7e08a" stroke="#333" /><text x="490" y="114">Medium</text>
<rect x="465" y="130" width="18" height="18" fill="#f4a6a6" stroke="#333" /><text x="490" y="144">High</text>
</svg>

#### Method B: Risk Graph for Required Performance Level

When a risk reduction measure is a safety function implemented by a control system (for example, a monitored force limit, a safety-rated speed limit, or a tool-changer interlock), ISO 13849-1 offers a risk graph that yields the **required Performance Level** ($PL_r$) from three parameters:

- **S**: severity of injury (S1 slight and normally reversible, S2 serious and normally irreversible, including death)
- **F**: frequency and duration of exposure (F1 seldom to less often or short, F2 frequent to continuous or long)
- **P**: possibility of avoiding or limiting the harm (P1 possible under specific conditions, P2 scarcely possible)

| S | F | P | Required PL |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

The designed system must then achieve a PL at or above $PL_r$, which depends on the architecture category, diagnostic coverage, mean time to dangerous failure of components, and common cause failure measures. The graph is a starting point, and the standard's assessment procedure and the component manufacturer's safety data govern the verification. IEC 62061 offers an alternative route using SIL.

#### Worked Scoring Example

```python
# Illustrative scoring of a tool-equipped cobot cell using the S x L matrix.
# Scales and thresholds are organizational conventions, not normative values.

def rating(r):
    if r <= 4:
        return "Low"
    if r <= 8:
        return "Medium"
    return "High"

# (id, hazard, S_initial, L_initial, S_residual, L_residual)
hazards = [
    ("H1", "Finger pinch between jaws",      3, 3, 2, 2),
    ("H2", "Cut from workpiece edge",        2, 3, 2, 1),
    ("H3", "Forearm crush, tool to fixture", 3, 2, 3, 1),
    ("H4", "Workpiece drop on air loss",     2, 2, 2, 1),
    ("H5", "Burn from hot nozzle",           2, 3, 2, 1),
]

above_low = 0
for hid, name, s0, l0, s1, l1 in hazards:
    r0, r1 = s0 * l0, s1 * l1
    if rating(r1) != "Low":
        above_low += 1
    print(f"{hid} | {name} | initial {r0} ({rating(r0)}) | residual {r1} ({rating(r1)})")

print(f"Hazards still above Low after reduction: {above_low}")
```

**Output**



```
H1 | Finger pinch between jaws | initial 9 (High) | residual 4 (Low)
H2 | Cut from workpiece edge | initial 6 (Medium) | residual 2 (Low)
H3 | Forearm crush, tool to fixture | initial 6 (Medium) | residual 3 (Low)
H4 | Workpiece drop on air loss | initial 4 (Low) | residual 2 (Low)
H5 | Burn from hot nozzle | initial 6 (Medium) | residual 2 (Low)
Hazards still above Low after reduction: 0
```

The scores in this example are only meaningful if each reduction measure has a recorded justification and a verification result. A lower number on a spreadsheet is not evidence that the risk went down.

---

### Step 4: Risk Evaluation

Risk evaluation decides whether risk reduction is required. Questions to ask:

- Does the estimated risk exceed the organization's acceptance criteria?
- Are legal or standard-based requirements (for example, specific protective measures) triggered regardless of the score?
- Have all hazards, states, and persons been considered, including those outside the intended-use description?
- Does a risk reduction measure for one hazard introduce a new one? (For example, a guard that blocks the operator's view, or a slower closing speed that tempts users to bypass the tool.)

---

### Step 5: Risk Reduction

#### Three-Step Method

| Step | Principle | Tool examples |
| --- | --- | --- |
| 1. Inherently safe design | Remove the hazard or reduce it at the source | Radiused edges, gaps outside the crush range, form-fit fingers that need lower clamping force, lower tool mass, retractable or shrouded blades, mechanical force limiter, tool with no hazardous process energy |
| 2. Safeguarding and complementary protective measures | Protect people from hazards that cannot be designed out | Finger shrouds, presence-sensing skins, speed and separation monitoring, safety-rated force or speed monitoring, interlocked tool changer, guarding of a hazardous process zone, emergency stop and enabling device |
| 3. Information for use | Inform and instruct about residual risk | Warning labels at the hazard, work instructions, operator training, PPE |

Step 3 measures depend on human behavior and do not substitute for Steps 1 and 2.

#### Selecting the Collaborative Operating Mode

Collaborative operation, as described in ISO 10218 and ISO/TS 15066, uses one or more of four modes. Each shifts the assessment burden differently.

| Mode | Principle | Assessment focus for tools |
| --- | --- | --- |
| Safety-rated monitored stop (SMS) | The robot stops when a person enters the collaborative workspace and may resume when the person leaves | Stopping time and distance with the actual tool and payload, stored-energy behavior of the tool on stop, hazards that remain active in a stop (hot or rotating tool) |
| Hand guiding (HG) | The operator guides the robot by direct physical input | Enabling device, safety-rated monitored speed, tool geometry near the operator's hands, tool mass effect on guiding force |
| Speed and separation monitoring (SSM) | The robot slows or stops based on the measured distance to the person | Protective separation distance that includes the tool's reach and stopping behavior, sensor coverage of the tool extremities |
| Power and force limiting (PFL) | The robot restricts force, pressure, speed, and energy so that contact stays below permissible thresholds | Contact force and pressure at every accessible tool surface, effective mass including tool and workpiece, clamping (quasi-static) hazards, dangerous workpieces |

A single application often combines modes, for example PFL while the operator loads parts and SSM for a hazardous process step.

**Key Points**

- PFL depends on the tool's geometry and mass because they set the contact area and the effective mass at the point of contact.
- A hazardous process tool (knife, spindle, laser, hot nozzle) often cannot be made acceptable in PFL. The usual outcome is to separate the process from people by guarding or SSM, or to limit collaboration to loading and unloading with the process stopped.
- Define the transition between modes explicitly. The assessment should show that no hazardous state persists when a person is in the collaborative workspace.

---

### Tool-Specific Assessment Topics

#### Pinch, Crush, and Clamping

- Identify every closing gap in the tool and between the tool and surrounding surfaces, and compare the gap against ISO 13854 values for the body parts that could reach them.
- Assess quasi-static clamping force and contact pressure against body-region thresholds. Pressure is the force divided by the contact area:

$$p = \frac{F}{A}$$

- Include the fault-case maximum force (regulator failure, current limit failure, software error), not only the nominal set point.
- Decide the power-loss behavior of the tool (fail-open, fail-closed, or locked) by analysis. Fail-closed keeps the workpiece but holds a trapped finger. Fail-open releases a finger but may drop the part.
- Provide a manual release that can be operated without entering the hazard zone, where trapping is credible.

#### Effective Mass and Speed

For transient contact in PFL, ISO/TS 15066 relates the permitted relative speed to the permitted force, the stiffness and effective mass of the body region, and the effective mass of the robot, which includes the tool and workpiece:

$$v_{rel,max} = \frac{F_{max}}{\sqrt{\mu k}},\qquad \mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1},\qquad M = \frac{m_M}{2} + m_L$$

where $F_{max}$ is the permitted force, $k$ is the body-region spring constant, $m_H$ is the effective body-region mass, $m_M$ is the moving mass of the robot, and $m_L$ is the load mass, which includes tool and workpiece. A heavier tool therefore lowers the permitted speed, and tool mass reduction is a risk reduction measure. The calculation gives a design-stage estimate, and measured validation is still required.

#### Sharp Edges and Cutting Tools

- Break and deburr all accessible edges, and cover fastener ends.
- Treat sharp tools and workpieces as hazards that force limits do not address.
- Include the workpiece edge condition in the assessment. A safe gripper that carries a sharp part presents the part's hazard.

#### Process Energy

- **Thermal**: compare accessible surface temperatures and contact times against ISO 13732-1, and consider cool-down time before manual intervention.
- **Rotating tools**: assess entanglement, torque limiting, and stopping time.
- **Pneumatic energy**: provide a means of safe release, and assess unexpected motion on pressure restoration.
- **Laser, welding, UV**: these usually require protective housings and eye protection, and typically are not compatible with unprotected collaborative operation.

#### Tool Changers

- Assess unintended release (loaded tool dropping), unintended motion during coupling, finger access to coupling gaps, and the tool rack as a hazard zone.
- Interlock tool release with a verified safe state, and confirm coupling lock status before robot motion.

#### Cables, Hoses, and Dress Pack

- Check for loops and snag points through the full range of wrist motion, and for pinch points between cable bundles and the arm.

---

### Step 6: Verification and Validation

**Verification** confirms that the measure was implemented as designed. **Validation** confirms that the measure achieves the intended risk reduction in the real application.

| Activity | Purpose |
| --- | --- |
| Design review and inspection | Confirm edges, gaps, guards, labels, and tool geometry against the design |
| Force and pressure measurement | Measure peak and quasi-static force and pressure at defined body-region stiffness settings at the real tool surfaces |
| Pressure-sensitive film | Reveal contact hot spots from edge loading |
| Gap measurement | Confirm gaps through the full range of wrist and joint motion |
| Stopping time and distance test | Verify stopping behavior with real tool and payload, at maximum speed |
| Safety function test | Confirm safety functions trigger and the stopped state is reached, including fault injection where safe |
| Power-loss and air-loss test | Verify tool behavior with a dummy workpiece |
| Functional safety verification | Calculate or confirm PL or SIL against the required value using component safety data |
| User trial | Observe real users for misuse, bypassing, and unexpected behavior |

**Test planning considerations:**

- Measure at several points on each accessible tool surface, including corners and edges, not only at pad centres.
- Test at the highest speed, payload, and force the application allows.
- Repeat measurements, because results vary with approach angle, alignment, and temperature.
- Record the device model, calibration status, stiffness setting, measurement location, and date.
- Re-test after wear, pad replacement, firmware changes, or tool changes.

*Measured results vary with equipment, setup, and conditions. A passing result applies to the tested configuration and does not guarantee safety if the configuration changes.*

---

### Documentation

Documentation is the evidence that the assessment was performed and that the decisions are traceable. A typical record contains the following.

| Section | Content |
| --- | --- |
| Application description | Purpose, layout, tasks, modes, users, and limits |
| Tool and workpiece data | Mass, forces, geometry, energies, power-loss behavior, tool inventory |
| Hazard register | Each hazard with task, state, body region, cause, and consequence |
| Initial risk estimate | Method, scales, and scores with rationale |
| Risk reduction measures | Measure, hierarchy step, and the standard or reference behind it |
| Residual risk estimate | Scores after reduction with justification |
| Safety functions | Description, required PL or SIL, achieved PL or SIL, and verification evidence |
| Validation records | Measurements, test reports, and observation results |
| Information for use | Labels, manual sections, training requirements |
| Approval | Assessors, reviewers, and sign-off with dates |
| Change log | Every change and the re-assessment outcome |

**Hazard register entry format:**



```
ID: H1
Task / state: Operator loads part into gripper during automatic cycle
Hazard: Finger pinch between closing jaws (quasi-static clamping)
Body region: Fingers, back of hand
Initial risk: S3 x L3 = 9 (High)
Measures: Radiused elastomer pads (Step 1), force limited by mechanical
          limiter (Step 1), stroke limited to part width (Step 1),
          closing speed reduced (Step 1), label at tool (Step 3)
Residual risk: S2 x L2 = 4 (Low)
Verification: Force and pressure measured at pad center and corners;
              fault-case force below limit; report ref. ____
```

---

### Re-Assessment Triggers

The assessment is a living document. Re-assess when any of the following changes:

- Tool, finger pads, or tool-changer inventory
- Payload, workpiece geometry, or workpiece material
- Programmed speed, acceleration, path, or task sequence
- Layout, fixtures, or nearby equipment
- Control software, safety configuration, or firmware
- Gripper force settings, supply pressure, or limiter settings
- Number, training, or role of people interacting with the cell
- Incidents, near misses, or user feedback indicating unexpected behavior
- Wear or ageing of parts that affect the safety function
- Revisions of applicable standards or regulations

---

### Common Mistakes

1. **Assessing the robot instead of the application**: treating the cobot's rating as the safety case and ignoring the tool and workpiece.
2. **Checking force but not pressure**: a small contact area can exceed pressure limits at a low force.
3. **Evaluating only the programmed poses**: missing gaps and crush zones that appear at other wrist angles, in hand guiding, or during fault recovery.
4. **Ignoring non-normal states**: tool change, jam clearing, teaching, and restart often carry the highest exposure.
5. **Assuming PFL covers hazardous processes**: force limiting does not make a blade, nozzle, spindle, or laser safe.
6. **Counting warnings as risk reduction at Step 1 or 2**: labels and training do not replace design or safeguarding.
7. **Using the nominal set point as the maximum**: the fault-case maximum determines worst-case exposure.
8. **Using software limits without evaluating their integrity**: a limit in standard control code may not qualify as a safety function.
9. **Scoring without justification**: numbers in a matrix without recorded reasoning cannot be reviewed.
10. **Skipping validation**: a calculated value is not a measured value.
11. **Neglecting foreseeable misuse**: users bypass slow or inconvenient safeguards.
12. **Not re-assessing after changes**: a heavier tool, a faster cycle, or a firmware update can invalidate earlier results.

---

### Assessment Checklist

**Scope and limits**

- [ ] Application limits defined, including all users and foreseeable misuse
- [ ] Tool and workpiece data recorded (mass, force, geometry, energy, power-loss behavior)
- [ ] All machine and tool states identified, including tool change, teaching, fault recovery, and restart

**Hazards and risk**

- [ ] Hazards identified for each task and state across all categories (mechanical, thermal, electrical, pneumatic, radiation, substances, ergonomic, control, human factors)
- [ ] Contact types classified (transient, quasi-static, intended, unintended)
- [ ] Risk estimated with a documented method and scales
- [ ] Required PL or SIL determined for each safety function

**Reduction**

- [ ] Inherently safe design measures applied first
- [ ] Collaborative mode selected and justified for each task
- [ ] Safeguarding added for hazards that remain, with no new hazards introduced
- [ ] Information for use provided as the last layer

**Verification and records**

- [ ] Force, pressure, gap, and stopping measurements recorded for the real tool
- [ ] Safety functions tested, including power-loss and fault behavior
- [ ] Residual risk accepted and approved with named reviewers
- [ ] Hazard register, validation records, and change log retained
- [ ] Re-assessment triggers defined and communicated

---

### Related Topics

**Next Steps**

- Body-region force and pressure thresholds and how to interpret them
- Force and pressure measurement devices, calibration, and test methods
- Protective separation distance calculation for speed and separation monitoring
- Safety-rated functions: Performance Level and SIL verification of tool controllers
- Failure Mode and Effects Analysis for gripper and tool-changer circuits
- Hazardous process tools (cutting, welding, laser, dispensing) in collaborative cells
- Safe handover and hand-guiding design with tools
- Presence-sensing skins and proximity sensors on end-effectors
- Operator training, signage, and information-for-use design
- Regulatory conformity and technical file preparation for robot applications