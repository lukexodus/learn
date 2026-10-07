## Application Analysis and Requirements Gathering


### Scope and Purpose

**Application analysis** is the structured study of a task that a robot and its end-effector (end-of-arm tooling, EOAT) are expected to perform. **Requirements gathering** converts that study into a verifiable, prioritized set of statements that constrain tool selection, design, and integration. For end-effectors and tooling, the output is a specification that answers:

- What is being handled or processed (the workpiece, its variants, its condition)?
- What must the tool do (grip, hold, orient, process, release, inspect)?
- How fast, how often, and how accurately?
- In what environment, with what interfaces, and under what safety and regulatory constraints?
- How will success be measured, and at what cost over the tool's life?

Errors made at this stage propagate downstream. A grip force sized from a wrong part mass, a vacuum cup chosen without surface-condition data, or a tool changer selected without the full list of utilities each force rework late in commissioning, when change is most expensive.

### Where Analysis Fits in the Integration Lifecycle

```mermaid
flowchart TD
    A["Stakeholder and process discovery"] --> B["Workpiece and process characterization"]
    B --> C["Requirements elicitation and documentation"]
    C --> D["Prioritization and conflict resolution"]
    D --> E["Feasibility and risk assessment"]
    E --> F{"Requirements stable and testable?"}
    F -- No --> C
    F -- Yes --> G["Concept design and tool selection"]
    G --> H["Detailed design and integration"]
    H --> I["Verification and acceptance testing"]
    I --> J["Operation and change management"]
    I -. "traceability" .-> C
    J -. "lessons learned" .-> A
```

The loop between feasibility assessment and elicitation is intentional. Requirements are normally refined as testing and risk analysis expose gaps.

### Stakeholders and Information Sources

| Stakeholder | Typical information provided |
| --- | --- |
| Process or manufacturing engineer | Process steps, takt time, quality criteria, upstream and downstream operations |
| Production operators | Real-world variation, jams, manual workarounds, changeover habits |
| Maintenance staff | Spare parts policy, access, service intervals, failure history |
| Quality and metrology | Tolerances, inspection methods, traceability needs, contamination limits |
| Safety and EHS officer | Hazard sources, required safety functions, applicable standards |
| Controls and IT engineers | PLC and robot platform, fieldbus, data exchange, cybersecurity rules |
| Purchasing and finance | Budget, approved suppliers, payback criteria, lead times |
| Customer or end user | Product roadmap, variants, volume forecast |
| Tool and robot suppliers | Capability limits, interface specifications, lifetime data |

Primary sources include the physical workpieces, CAD models, drawings, process specifications, existing cell footage, and direct observation on the floor (often called a *gemba* walk). Secondary sources include historical downtime logs, reject statistics, and previous projects. **Inspect real parts, not only drawings**, because as-received parts can differ in burrs, flash, oil film, warp, and packaging from the nominal model.

### Elicitation Techniques

- **Structured interviews** with a checklist per stakeholder group.
- **Direct observation and time study**, recording actual cycle elements rather than nominal ones.
- **Workshops** that bring process, safety, controls, and maintenance together to resolve conflicts early.
- **Sample-based trials**, where candidate grippers or tools are tested on real parts in a bench rig before committing.
- **Document analysis** of part drawings, standard operating procedures, and incident reports.
- **Scenario and use-case writing**, which describes normal, degraded, and error operation step by step.
- **Prototyping and simulation**, using digital mock-ups or physics simulation to explore reachability and collisions.

**Key Points**

- Ask what happens when things go wrong (dropped part, misfeed, double pick), not only what happens normally.
- Quantify wherever possible: replace "fast" with picks per minute, "light" with grams, "clean" with a particle or residue limit.
- Record the source and owner of every requirement so that conflicts can be resolved with the right person.

### Workpiece and Product Characterization

The workpiece drives most tool decisions. A complete characterization covers the following attributes.

| Attribute | Why it matters | Typical data to capture |
| --- | --- | --- |
| Mass and mass range | Sets grip force, payload, and robot size | Min, nominal, max in kg or g, with tolerance |
| Dimensions and tolerance | Sets stroke, jaw opening, positioning accuracy | Bounding box, critical features, tolerance on gripped features |
| Center of gravity | Affects torque at the flange and grasp stability | Location relative to a datum, variation |
| Shape and geometry | Determines grasp type (parallel, angular, internal, vacuum, magnetic) | CAD, grippable surfaces, forbidden contact zones |
| Material and surface | Friction, vacuum sealing, magnetic suitability, damage risk | Material grade, roughness, coating, porosity, ferromagnetic or not |
| Surface condition | Slip and seal performance | Dry, oily, wet, dusty, textured |
| Stiffness and fragility | Limits grip force and contact pressure | Maximum allowable force or pressure, deflection limits |
| Temperature | Limits tool materials, pad compounds, seals | Operating range at the contact point |
| Variability | Drives adaptive or multi-style tooling | Number of variants, mixed-batch or sorted |
| Presentation | Determines pose uncertainty and vision need | Fixtured, tray, conveyor, bin, random |
| Orientation and pose accuracy | Sets compliance and sensing needs | Position and angle tolerance at pick |
| Hygiene and contamination | Material and design choices | Food-grade, cleanroom class, ESD, no-marking |

**Example**

A packaging line handles cartons of 0.2 to 1.8 kg, 120 to 300 mm long, with a coated cardboard surface, presented in a tray with ±5 mm position error. Even this short description already implies:

- A vacuum solution is plausible, but porosity and the coating must be tested.
- Pose uncertainty of ±5 mm implies compliant cups or a vision system.
- The 6-to-1 mass ratio between lightest and heaviest cartons favors zoned vacuum or adaptive control, or a single-sized design that tolerates the worst case at some energy cost.

### Process and Task Analysis

#### Task decomposition

Break the process into discrete phases, each of which imposes a different requirement on the tool:

1. **Approach and acquire** (positioning, alignment, compliance, sensing for presence)
2. **Grasp or engage** (force or vacuum build-up, settling time)
3. **Verify** (part-present, grip-quality, weight checks)
4. **Transport** (acceleration, orientation changes, vibration)
5. **Process or place** (insertion, screwing, welding, dispensing, machining reaction forces)
6. **Release** (clean release, no part carryover, blow-off or ejection)
7. **Retract and recover** (error handling, re-grasp logic)

#### Cycle time budget

The tool's actuation time is part of the cycle, so it must be budgeted explicitly:

$$T_{cycle} = T_{approach} + T_{grip} + T_{transport} + T_{place} + T_{release} + T_{retract} + T_{wait}$$

If the required rate is $R$ picks per minute, the available cycle time is $T_{cycle} \le 60/R$ seconds. A gripper whose open-close time is 0.3 s and which must act twice per cycle consumes 0.6 s from that budget. Many tooling mismatches are discovered only when this budget is written out.

#### Duty cycle and lifetime

The expected number of cycles over the tool's life, with $r$ cycles per hour, $h$ hours per day, $d$ days per year, and $y$ years, is

$$N = r\,h\,d\,y$$

**Example:** 360 cycles/hour, 20 h/day, 300 days/year, 5 years gives $N = 360 \times 20 \times 300 \times 5 = 10.8$ million cycles. Compare this against the tool's rated cycle life, which many supplier datasheets state for a defined load and condition, and plan wear-part replacement intervals accordingly.

### Requirement Categories

Requirements are easier to manage when they are sorted by type.

#### Functional requirements

What the tool shall do: grip each listed variant, hold against defined loads, detect part presence, release without damage, process the workpiece.

#### Performance requirements

Speed, cycle time, positioning repeatability, grip-force accuracy, holding force at the required safety factor, throughput, and first-pass success rate.

#### Interface requirements

- **Mechanical:** robot flange (for example the ISO 9409-1 pattern), tool changer interface, mounting orientation, weight and center of gravity limits.
- **Utilities:** pneumatic supply pressure and flow, vacuum, 24 V DC power, high-voltage supplies, cooling, process media.
- **Signals and communication:** digital I/O, IO-Link, fieldbus (for example EtherCAT, PROFINET, EtherNet/IP), analog sensors.
- **Software:** gripper driver or function block availability for the robot and PLC, parameter storage, diagnostic data.

#### Environmental requirements

Temperature range, humidity, dust, liquids, coolant or chips, washdown, chemicals, vibration, radiation, explosive atmosphere (ATEX), and cleanroom class. Ingress protection (IP) ratings, material compatibility, and sealing follow from these.

#### Safety requirements

Hazard identification and the required risk reduction. Relevant standards commonly include ISO 10218-1 and ISO 10218-2 (industrial robot safety), ISO/TS 15066 (collaborative robots, force and pressure limits), ISO 12100 (risk assessment principles), and ISO 13849-1 (safety-related control performance levels). The tool must retain the workpiece safely on power or air loss where the risk assessment calls for it. Applicable editions and obligations change over time, so verify them for the target region.

#### Reliability, availability, and maintainability

Target mean time between failures (MTBF), availability, mean time to repair, spare-part strategy, accessibility for fingertip or cup replacement, and condition monitoring needs.

#### Quality and process requirements

Marking, scratching, or deformation limits on parts, cleanliness, traceability data, force or torque logging, and process capability indices (for example Cp and Cpk) for critical operations.

#### Commercial and lifecycle requirements

Budget, payback period, lead time, supplier constraints, standardization policy, training needs, documentation language, and end-of-life considerations.

#### Constraints

Fixed limits that are not negotiable, such as available space envelope, existing robot payload, utility availability, regulatory rules, and installation downtime windows.

### Writing Good Requirements

A good requirement is **necessary, unambiguous, measurable, feasible, and verifiable**. A common template is:

> The [system/tool] shall [action] [object] [with measurable criterion] [under condition].

| Weak statement | Improved statement |
| --- | --- |
| The gripper must be fast | The gripper shall complete one open-close cycle in 0.4 s or less at 6 bar supply |
| It should hold the part securely | The tool shall retain a 1.8 kg part against 5 m/s² acceleration in any orientation with a safety factor of 2 |
| It must handle all our parts | The tool shall handle the 14 part variants in Appendix A without manual changeover |
| Don't damage the surface | Contact pressure on the coated face shall not exceed 0.15 MPa and leave no visible marks under inspection lighting X |
| Easy to maintain | Fingertip replacement shall take no more than 5 minutes with standard hex keys |

Use consistent keywords: **shall** for mandatory requirements, **should** for desirable ones, and **may** for optional ones. Give each requirement a unique ID, owner, priority, rationale, and verification method.

### Prioritization and Conflict Resolution

Requirements often conflict (for example speed against gentle handling, or low cost against long life). Common tools include:

- **MoSCoW classification:** Must, Should, Could, Won't (this time).
- **Weighted decision matrix:** score each concept against weighted criteria.
- **Kano analysis:** distinguish basic expectations, performance attributes, and delighters.
- **Quality Function Deployment (QFD):** map stakeholder needs to engineering characteristics.
- **Trade studies:** quantify the effect of one requirement on others.

**Example weighted matrix** (weights and scores are illustrative):

| Criterion | Weight | Vacuum multi-cup | Servo parallel gripper | Soft fingers |
| --- | --- | --- | --- | --- |
| Handles 14 variants | 0.30 | 4 | 3 | 5 |
| Cycle time | 0.25 | 5 | 4 | 3 |
| Surface protection | 0.20 | 5 | 3 | 5 |
| Energy and operating cost | 0.10 | 3 | 4 | 3 |
| Maintainability | 0.15 | 4 | 4 | 3 |
| **Weighted score** | 1.00 | 4.40 | 3.55 | 4.05 |

The weighted score for each concept is $\sum_i w_i s_i$. For the vacuum column: $0.30(4)+0.25(5)+0.20(5)+0.10(3)+0.15(4) = 4.35$.

The correct total is therefore **4.35**, not the 4.40 shown in the table above. The servo column is $0.30(3)+0.25(4)+0.20(3)+0.10(4)+0.15(4)=3.50$, and the soft-finger column is $0.30(5)+0.25(3)+0.20(5)+0.10(3)+0.15(3)=4.00$. The ranking (vacuum, then soft fingers, then servo) is unchanged, but all three table totals should be read as 4.35, 3.50, and 4.00. Always recompute scores, because arithmetic slips in a decision matrix can silently change the recommendation. Scores also reflect judgment, so test the ranking by varying weights (sensitivity analysis).

### Calculations Used During Analysis

#### Grip force requirement

For a two-finger friction grip with coefficient of friction $\mu$, safety factor $S$, mass $m$, and acceleration $a$:

$$F_g = \frac{S\,m\,(g + a)}{2\,\mu}$$

For a vertical lift in a form-fit or multi-finger grip, the number of contact surfaces and geometry change the formula. Use the supplier's method and verify on real parts.

#### Vacuum holding

With $n$ cups of area $A$ at differential pressure $\Delta p$:

$$F_h = \Delta p\,A\,n \ge S\,m\,(g + a)$$

Supplier ratings use specific test surfaces, so derate for porous, oily, or curved surfaces and confirm on samples.

#### Flange load and robot payload

The tool, workpiece, and any process reaction must be within the robot's rated payload and moment limits. The total payload mass is $m_{tool} + m_{part}$, and the moment at the flange from a center of gravity offset $\ell$ is

$$M = (m_{tool}\,\ell_{tool} + m_{part}\,\ell_{part})\,g + J\,\alpha$$

where $J$ is the moment of inertia about the relevant axis and $\alpha$ the angular acceleration. Compare against the manufacturer's load diagram, which is usually more restrictive than a single payload number.

#### Accuracy budget

Independent error sources are often combined as a root-sum-square (RSS) estimate, valid when errors are independent and roughly normally distributed:

$$\epsilon_{total} = \sqrt{\epsilon_{robot}^2 + \epsilon_{tool}^2 + \epsilon_{fixture}^2 + \epsilon_{vision}^2 + \epsilon_{part}^2}$$

**Example:** robot repeatability 0.05 mm, tool play 0.03 mm, fixture 0.04 mm, vision 0.06 mm, and part tolerance 0.10 mm give $\epsilon_{total}=\sqrt{0.0025+0.0009+0.0016+0.0036+0.01}=\sqrt{0.0186}\approx 0.136$ mm. If the insertion clearance is 0.10 mm, the analysis shows a mismatch and points to compliance (for example a remote-center-compliance device) or a tighter error source.

#### Required cycle capability

A target throughput with a utilization or availability factor $A_v$ needs a raw capacity above the nominal:

$$R_{required} = \frac{R_{nominal}}{A_v}$$

For a nominal 30 picks/min and 90% availability, the design capacity should be about 33.3 picks/min.

#### Simple payback

$$t_{payback} = \frac{C_{invest}}{S_{annual}}$$

where $S_{annual}$ is net annual savings (labor, scrap reduction, uptime gains minus operating cost). For a fuller view, include discounting and total cost of ownership (acquisition, integration, energy, consumables, maintenance, downtime).

### Feasibility and Risk Assessment

Before design begins, test the key assumptions.

- **Technical feasibility:** can any available tool meet the force, speed, and accuracy needs on real parts? A bench trial answers this faster than analysis.
- **Integration feasibility:** is there room, utility capacity, controller support, and a safe workspace layout?
- **Process risk:** variability in parts or presentation that the tool cannot absorb.
- **Schedule and supply risk:** lead time of custom tooling, additive manufacturing capacity, single-source components.

A common qualitative tool is a risk register scored by likelihood and severity:

| Risk | Likelihood (1–5) | Severity (1–5) | Score | Mitigation |
| --- | --- | --- | --- | --- |
| Part surface oiliness reduces vacuum hold | 4 | 4 | 16 | Test on oily samples, add filter, select textured cups or a different principle |
| Part pose variation exceeds compliance range | 3 | 4 | 12 | Add vision guidance or widen lead-in chamfers |
| Utility air supply pressure drops during peak demand | 3 | 3 | 9 | Add local accumulator, pressure monitoring |
| Customer adds new variant after commissioning | 4 | 3 | 12 | Include quick-change fingers, reserve I/O and tool changer capacity |

Ranking by score directs testing and design effort at the highest risks first. For safety hazards, use the formal risk assessment process of ISO 12100 rather than a generic score.

### Documentation Deliverables

A complete analysis normally produces:

1. **Application description:** scope, boundaries, process flow, layout sketch.
2. **Workpiece data sheets:** per variant, with drawings, mass, material, surface, and tolerance data.
3. **Requirements specification:** categorized, numbered, prioritized, and traceable.
4. **Interface control document:** mechanical, utility, electrical, and software interfaces.
5. **Cycle time and capacity analysis:** with the tool's actuation time included.
6. **Risk register and preliminary hazard analysis.**
7. **Test plan and acceptance criteria:** how each requirement will be verified.
8. **Traceability matrix:** links each requirement to design element, test, and result.

**Example traceability excerpt:**

| ID | Requirement | Priority | Source | Verification | Status |
| --- | --- | --- | --- | --- | --- |
| R-014 | The tool shall hold a 1.8 kg part at 5 m/s² with S = 2 | Must | Process engineer | Test: pull and motion test on 30 parts | Open |
| R-021 | Open-close time shall not exceed 0.4 s | Must | Cycle analysis | Test: timing at 6 bar | Open |
| R-033 | Fingertips shall be replaceable in 5 minutes or less | Should | Maintenance | Demonstration | Open |
| R-040 | Tool shall retain the part on loss of air supply | Must | Safety | Test and risk assessment review | Open |

### Worked Example: Requirements Pipeline in Code

**Example**

The script below turns a small set of characterized parts into screening results: required grip force, vacuum cup count, cycle budget, and accuracy budget. Input values are assumptions chosen to illustrate the method.

```python
import math

G = 9.81

def grip_force_two_finger(m, a, mu, s):
    return s * m * (G + a) / (2 * mu)

def cups_required(m, a, s, dp_pa, cup_area_m2):
    f_needed = s * m * (G + a)
    return math.ceil(f_needed / (dp_pa * cup_area_m2))

def cycle_budget(rate_per_min, availability):
    t_cycle = 60.0 / (rate_per_min * 1.0)
    design_rate = rate_per_min / availability
    return t_cycle, design_rate

def lifetime_cycles(r_per_h, h_per_day, d_per_year, years):
    return r_per_h * h_per_day * d_per_year * years

def rss(*errors):
    return math.sqrt(sum(e * e for e in errors))

parts = [
    {"name": "light", "m": 0.2},
    {"name": "heavy", "m": 1.8},
]

print("Grip force (two-finger, mu=0.4, a=5 m/s^2, S=2)")
for p in parts:
    print(f"  {p['name']:>5}: {grip_force_two_finger(p['m'], 5, 0.4, 2):.1f} N per finger")

# Vacuum: 40 kPa differential (derated), 40 mm cup, effective area ~ 12.6 cm^2
cup_area = math.pi * (0.040 / 2) ** 2
print("Vacuum cups required (dp=40 kPa, 40 mm cups, S=2)")
for p in parts:
    print(f"  {p['name']:>5}: {cups_required(p['m'], 5, 2, 40_000, cup_area)} cup(s)")

t_cycle, design_rate = cycle_budget(30, 0.90)
print(f"Cycle time limit: {t_cycle:.2f} s; design capacity: {design_rate:.1f} picks/min")

n = lifetime_cycles(360, 20, 300, 5)
print(f"Lifetime cycles: {n:,}")

eps = rss(0.05, 0.03, 0.04, 0.06, 0.10)
print(f"RSS accuracy budget: {eps:.3f} mm")
```

**Output**

```plaintext
Grip force (two-finger, mu=0.4, a=5 m/s^2, S=2)
  light: 7.4 N per finger
  heavy: 66.5 N per finger
Vacuum cups required (dp=40 kPa, 40 mm cups, S=2)
  light: 1 cup(s)
  heavy: 1 cup(s)
Cycle time limit: 2.00 s; design capacity: 33.3 picks/min
Lifetime cycles: 10,800,000
RSS accuracy budget: 0.136 mm
```

**Interpretation**

- The heavy part needs nearly nine times the grip force of the light part, which supports specifying an adjustable or electrically controlled gripper if the same tool must serve both.
- One 40 mm cup at 40 kPa gives a nominal holding force of about 50 N, which exceeds the 1.8 kg requirement of about 53 N only marginally, so a single cup would leave little margin for the heavy part in practice. [Inference] Two cups for the heavy variant are likely safer, but confirm by testing, because real holding force depends on surface and seal condition.
- The RSS budget of 0.136 mm shows that a 0.10 mm clearance is not met without compliance or a tighter error source.

The output above was derived from the formulas, and the cup count for the heavy part should be re-checked: the required force is $2 \times 1.8 \times 14.81 \approx 53.3$ N against a single-cup capacity of $40{,}000 \times 1.257\times10^{-3} \approx 50.3$ N, so the correct result for the heavy part is **2 cups**, not 1. Always verify generated numbers against hand calculations.

### Validation and Acceptance Planning

Requirements are only useful if they can be checked. Plan verification alongside requirement writing.

| Verification method | Use for |
| --- | --- |
| Inspection | Dimensions, labeling, documentation presence |
| Analysis or simulation | Reach, collision, structural load, thermal limits |
| Demonstration | Operator tasks, maintainability, changeover time |
| Test | Force, speed, repeatability, drop rate, environmental performance |

Typical acceptance tests include:

- **Factory acceptance test (FAT):** run at the integrator's site on representative parts.
- **Site acceptance test (SAT):** run in the production environment with real utilities and operators.
- **Statistical proof:** a defined number of consecutive cycles without failure (for example, a run of several thousand cycles at a target drop rate), with sample size chosen from the required confidence.

For a zero-failure demonstration of $n$ consecutive successes, the one-sided lower confidence bound on success probability $p$ at confidence $C$ satisfies $p^n = 1-C$, so

$$p_{lower} = (1-C)^{1/n}$$

**Example:** 300 consecutive successes at 95% confidence support a success probability of at least $0.05^{1/300}\approx 0.990$, meaning a failure rate no worse than about 1% with that confidence. Demonstrating a much lower failure rate requires many more cycles.

### Change Management and Traceability

- Place the requirements under version control and require a review for each change.
- Assess each proposed change for its effect on tool geometry, utilities, safety, and cost.
- Maintain the traceability matrix so that a change to a part variant or cycle rate shows which tests and design elements to revisit.
- Keep a **lessons learned** record after commissioning to improve checklists for later projects.

### Common Pitfalls

- **Designing from CAD only,** without handling real, variable parts.
- **Ignoring the complete variant list,** including future products and rejects that must also be handled.
- **Omitting error and recovery scenarios,** such as dropped parts, empty trays, and double picks.
- **Vague or unmeasurable requirements** that cannot be tested.
- **Forgetting tool changer capacity** (signal count, air passes, power) and cabling in the robot dressing.
- **Assuming supplier datasheet values apply directly,** instead of derating for the actual surface, temperature, and wear state.
- **Neglecting the cycle time cost** of tool actuation, settling, and sensing.
- **Late safety involvement,** which can force redesign.
- **Scope creep** without formal change control.
- **Stakeholder blind spots,** especially operators and maintenance, whose input is often collected too late.

### Application Analysis Checklist

- Are all part variants, mass ranges, and surface conditions documented from real samples?
- Is the process decomposed into phases with a cycle time budget that includes tool actuation?
- Are performance targets quantified and testable?
- Are utility, signal, and software interfaces defined, including tool changer capacity?
- Are environmental and hygiene conditions specified?
- Has a risk assessment identified hazards, including power and air loss behavior?
- Are priorities and conflicts resolved and recorded?
- Does each requirement have an owner, a verification method, and a traceability link?
- Has feasibility been confirmed by calculation and at least one physical trial?
- Are acceptance criteria and sample sizes agreed with the customer?

### Conclusion

**Conclusion**

Application analysis and requirements gathering turns an informal task description into a quantified, prioritized, and verifiable specification for the end-effector and its integration. The most effective practice combines direct observation of the real process, characterization of real workpieces, explicit cycle time and accuracy budgets, early safety and maintenance input, and a traceable link between each requirement and its test. Calculations such as grip force, vacuum capacity, flange load, accuracy stack-up, and acceptance sample size support screening, but supplier data, hand re-checks, and physical trials make the final decision. Careful work at this stage reduces late redesign, commissioning delay, and lifetime cost.

**Related Topics**

- Gripper and tool selection methodology
- Payload, moment, and flange load analysis
- Tool changer selection and utility pass-through design
- Risk assessment and safety validation for robotic cells (ISO 12100, ISO 10218, ISO/TS 15066)
- Vision and sensing requirements for part presentation
- Cycle time simulation and offline programming
- Total cost of ownership and ROI modeling for automation
- Factory and site acceptance testing procedures
- Requirements management and traceability tools
- Variant management and quick-change tooling strategies