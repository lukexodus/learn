## Functional Requirements Derivation from Task Analysis


### Overview

**Functional requirements derivation** is the engineering process of converting a description of *what work must be done* (the task) into a quantified, testable specification of *what the end-effector must do* (its functions, performance limits, and constraints). It is the bridge between process knowledge (product, operation, environment) and tool design or selection (gripper type, process head, sensing, interfaces).

Skipping or rushing this step is a leading cause of tooling rework: grippers that cannot hold a part at the cycle time's peak acceleration, process heads that exceed wrist payload, or tools that cannot be cleaned to the required hygiene level. A disciplined derivation produces a requirements set that is:

- **Traceable:** every requirement links to a task element, a part property, or a constraint.
- **Quantified:** values, tolerances, and units, not adjectives like "fast" or "strong."
- **Verifiable:** each requirement has an associated test or inspection.
- **Separated:** *functional* requirements (what the tool must do) are distinguished from *design solutions* (how it does it), so alternative concepts remain open until evaluated.

**Key Points**

- Task analysis decomposes a process into elemental actions; each action generates functional needs.
- Requirements come from four sources: the **task**, the **object** (part or material), the **environment**, and the **system** (robot, cell, safety, and business constraints).
- Requirements should be expressed in solution-neutral form first (for example, "retain a 1.2 kg part under 5 m/s² acceleration") before selecting a mechanism.
- Margins, safety factors, and worst-case cases must be made explicit, not hidden in ad hoc component choices.

---

### Derivation Workflow

```mermaid
flowchart TD
    A[1. Define task scope and goals] --> B[2. Decompose task into elemental actions]
    B --> C[3. Characterize objects and materials]
    C --> D[4. Characterize environment and cell layout]
    D --> E[5. Identify robot and system constraints]
    E --> F[6. Derive functional requirements per action]
    F --> G[7. Quantify performance targets and tolerances]
    G --> H[8. Identify constraints, hazards, and standards]
    H --> I[9. Prioritize and resolve conflicts]
    I --> J[10. Write verifiable requirement statements]
    J --> K[11. Trace to verification methods]
    K --> L{Reviewed and approved?}
    L -->|No| B
    L -->|Yes| M[Requirements baseline for concept design]
```

The process is iterative. Early concept sketches often reveal missing requirements or contradictions, which feed back into the task analysis.

---

### Step 1: Define Task Scope and Goals

State the purpose, boundaries, and success criteria before decomposing anything.

| Element | Question to Answer | Example |
| --- | --- | --- |
| **Purpose** | What outcome does the process deliver? | Load machined housings into a CNC vise |
| **Throughput target** | Required cycle time or rate | One load/unload per 18 s |
| **Quality target** | Allowed defect or scrap rate; tolerances | Placement within ±0.1 mm in the vise |
| **Duty and life** | Operating hours, expected cycles | 2 shifts, 5 years |
| **Product scope** | Part variants and volumes | 4 housing variants, changeover weekly |
| **Business constraints** | Budget, floor space, timeline | Existing robot reused |

**Key Points**

- Ambiguous scope produces ambiguous requirements. Record explicit *in-scope* and *out-of-scope* items (for example, "no packaging of finished parts").
- Distinguish **must-have** from **nice-to-have** early.

---

### Step 2: Task Decomposition

A **task analysis** breaks the process into a hierarchy of goals, sub-tasks, and elemental actions. Two common representations:

1. **Hierarchical Task Analysis (HTA):** goals broken into sub-goals with plans describing sequence and conditions.
2. **Process flow / action sequence:** ordered list of physical actions with state transitions.

```mermaid
flowchart TD
    G0[Goal: Machine tending - load and unload housing] --> S1[1. Acquire raw part]
    G0 --> S2[2. Transfer to machine]
    G0 --> S3[3. Place and clamp in vise]
    G0 --> S4[4. Retrieve finished part]
    G0 --> S5[5. Deliver to output]

    S1 --> A11[Approach feed tray]
    S1 --> A12[Locate part pose]
    S1 --> A13[Grasp part]
    S2 --> A21[Lift and clear tray]
    S2 --> A22[Move to machine door]
    S2 --> A23[Enter machine envelope]
    S3 --> A31[Align to vise datum]
    S3 --> A32[Insert with compliance]
    S3 --> A33[Release and confirm seated]
    S4 --> A41[Grasp finished part]
    S4 --> A42[Extract from vise]
    S5 --> A51[Place on output conveyor]
```

For each elemental action, capture:

- **Action verb:** grasp, lift, translate, insert, release, dispense, cut, inspect.
- **Preconditions and postconditions:** what state must hold before and after.
- **Motion and force profile:** speed, acceleration, contact forces.
- **Sensing needs:** what must be known to execute or verify it.
- **Failure modes:** what can go wrong and how it should be detected or recovered.

---

### Step 3: Object and Material Characterization

Part properties directly drive gripper and process-tool requirements. Build a data sheet for each part or material variant, including worst-case values.

| Property Category | Parameters | Impact on Requirements |
| --- | --- | --- |
| **Geometry** | Dimensions, envelope, features (bores, flats, flanges), center of mass | Stroke, finger shape, cup layout, reach |
| **Mass and inertia** | Mass, moment of inertia | Grip force, payload, wrist loading |
| **Material** | Metal, plastic, glass, food, textile; hardness | Contact pressure limits, magnetic or vacuum suitability |
| **Surface** | Roughness, coating, oil, moisture, porosity | Friction coefficient, seal quality, marking risk |
| **Fragility** | Max allowable contact force or deformation | Grip force ceiling, compliance |
| **Variability** | Tolerance stack, dimensional spread, orientation uncertainty | Capture range, self-centering, sensing |
| **Thermal state** | Temperature at handling (for example, freshly molded parts) | Material of contact surfaces, heat shielding |
| **Hygiene / cleanliness** | Food-contact, cleanroom, ESD-sensitive | Materials, sealing, cleanability |

**Key Points**

- Design to the **envelope of variation**, not the nominal part. If the smallest and largest variants differ by 20 mm, the stroke must cover both with margin, or a changeover strategy must be defined.
- Record the uncertainty in each value. A friction coefficient estimated from a datasheet has a wide range; measure it if grip force margins are tight.

---

### Step 4: Environment and Cell Characterization

The environment defines constraints on tool geometry, materials, and protection.

| Factor | Examples | Requirement Implications |
| --- | --- | --- |
| **Space / access** | Machine door opening, fixture clearance, reach into cavities | Maximum tool envelope, finger thickness, tool length |
| **Temperature** | Hot forging, cold storage, ambient variation | Materials, lubricants, seal choice, thermal drift |
| **Contaminants** | Coolant, chips, dust, oil mist, paint overspray | IP rating, sealing, wipers, air purge |
| **Cleanliness** | Cleanroom class, food-grade washdown | Materials, surface finish, particle generation |
| **Hazardous atmospheres** | Explosive gas or dust | ATEX/IECEx-rated components |
| **Vibration and shock** | Press lines, mobile platforms | Fastener retention, sensor robustness |
| **Utilities** | Available air pressure, electrical supply, network | Actuation choice, sensor interface |
| **Human interaction** | Collaborative area, operator access | Force limits, guarding, tool geometry |

---

### Step 5: Robot and System Constraints

The end-effector requirements are bounded by what the manipulator and cell can support.

| Constraint | Source | Derived Bound |
| --- | --- | --- |
| **Payload** | Robot load diagram | Maximum total tool mass and CG offset |
| **Wrist utilities** | Robot ports, dress pack | Number of signals, air lines, power |
| **Flange** | Robot mechanical interface | Mounting standard, adapter needs |
| **Speed / acceleration** | Robot capability and cycle time | Inertial loads for grip-force calculations |
| **Controller I/O** | Available inputs and outputs, fieldbus | Sensor count, communication method |
| **Safety architecture** | Cell safety design | Fail-safe behavior, force limits |
| **Reach and workspace** | Robot kinematics and layout | Tool length, orientation, singularity avoidance |

**Payload allocation** is a common early calculation. The tool's allowable mass is the rated payload minus the heaviest part, minus a margin, and subject to the center-of-gravity envelope:

$$m_{\text{tool,max}} = m_{\text{rated}} - m_{\text{part,max}} - m_{\text{margin}}$$

**Example**

A robot with a 10 kg rated payload handles parts up to 2.5 kg. Allowing a 20% payload margin ($m_{\text{margin}} = 2.0$ kg):

$$m_{\text{tool,max}} = 10 - 2.5 - 2.0 = 5.5\ \text{kg}$$

**Output**

The tool (gripper, adapter, sensors, fingers) must not exceed roughly 5.5 kg, and its combined center of gravity with the part must remain within the manufacturer's load diagram. This is a requirement *derived* from the robot and the part, not chosen arbitrarily. Actual allowable values depend on the specific robot model and its load diagram.

---

### Step 6: Deriving Functional Requirements per Elemental Action

Map each elemental action to the functions the end-effector must provide. A useful pattern is a **function decomposition table**.

| Elemental Action | Required Function | Requirement Type |
| --- | --- | --- |
| Locate part on tray | Tolerate positional uncertainty | Capture range, self-centering, or vision guidance |
| Grasp part | Apply and hold clamping force | Grip force, stroke, finger geometry |
| Lift and transfer | Retain part under acceleration | Holding force with safety factor |
| Insert into vise | Accommodate misalignment | Compliance, chamfer, force control |
| Release | Free the part cleanly | Release time, no dragging or marking |
| Verify seated | Confirm placement | Sensing: part-present, position, force |
| Detect failure | Recognize missed grasp or drop | Grip verification, diagnostics |

#### Functional Requirement Categories

```mermaid
flowchart LR
    FR[Functional Requirements] --> P[Primary Functions]
    FR --> S[Secondary Functions]
    FR --> PF[Performance]
    FR --> C[Constraints]
    FR --> Q[Quality and Reliability]
    FR --> SF[Safety]

    P --> P1[Grasp / hold / release]
    P --> P2[Process action: weld, dispense, cut]
    S --> S1[Sensing and verification]
    S --> S2[Compliance and alignment]
    S --> S3[Tool identification and changeover]
    PF --> PF1[Force, torque, stroke]
    PF --> PF2[Speed and cycle time]
    PF --> PF3[Accuracy and repeatability]
    C --> C1[Mass, envelope, interface]
    C --> C2[Environment, materials]
    C --> C3[Utilities and communication]
    Q --> Q1[Service life and MTBF]
    Q --> Q2[Maintainability and cleanability]
    SF --> SF1[Fail-safe behavior]
    SF --> SF2[Force and pressure limits]
    SF --> SF3[Standards compliance]
```

---

### Step 7: Quantifying Performance Targets

Convert each functional need into numbers, using engineering models where possible.

#### 7.1 Grip Force Derivation (Friction Grasp)

For a friction-based two-finger grasp holding a part against gravity and acceleration, the required total normal force is:

$$F_{\text{grip}} \;\ge\; \frac{m\,(g + a)\,S}{n\,\mu}$$

where $m$ is part mass, $g$ is gravitational acceleration, $a$ is the peak acceleration component acting against the grip, $S$ is a safety factor, $n$ is the number of friction contacts (surfaces) carrying the load, and $\mu$ is the friction coefficient.

Deriving the acceleration $a$ requires the motion profile. For a trapezoidal move with peak acceleration set by the cycle-time target, use the worst-case orientation of the acceleration vector relative to the grip direction. For grasp directions where acceleration acts *along* the friction plane (worst case), add the vector magnitudes:

$$a_{\text{eff}} = \sqrt{a_x^2 + a_y^2 + (a_z + g)^2}$$

Using the vector magnitude with $g$ included avoids underestimating the load when acceleration and gravity combine.

**Example**

A 0.9 kg molded part, friction coefficient $\mu = 0.25$ (rubber pads on plastic, conservative estimate), two-finger grasp with two contact surfaces total ($n = 2$), peak arm acceleration components $a_x = 6$ m/s², $a_y = 0$, $a_z = 4$ m/s² (upward), safety factor $S = 2.5$:

$$a_{\text{eff}} = \sqrt{6^2 + 0^2 + (4 + 9.81)^2} = \sqrt{36 + 190.7} \approx 15.06\ \text{m/s}^2$$



$$F_{\text{grip}} \ge \frac{0.9 \times 15.06 \times 2.5}{2 \times 0.25} = \frac{33.89}{0.5} \approx 67.8\ \text{N}$$

**Output**

The gripper must deliver about 68 N total grip force *at the finger offset and stroke used*, and the fingers must not exceed the part's allowable contact force. The requirement statement becomes: "Retain a 0.9 kg part at 15 m/s² effective acceleration with SF 2.5 and $\mu \ge 0.25$, requiring at least 68 N at the fingertip offset." Verify friction coefficients experimentally when margins are tight.

#### 7.2 Vacuum Gripper Requirement Derivation

For a vacuum gripper with $N$ cups, the minimum required vacuum-driven holding force follows the same dynamic load, but the holding mechanism differs. For a vertical lift (normal force carries the load) versus a side-loaded hold (friction carries lateral load):

$$F_{\text{vac}} = \Delta P \cdot A_{\text{eff}} \cdot N \;\ge\; m\,(g + a)\,S \quad (\text{normal-load case})$$

For lateral acceleration, friction at the cup interface must resist the shear:

$$\mu \cdot F_{\text{vac}} \;\ge\; m\,a_{\text{lat}}\,S$$

Both conditions must be satisfied; the more demanding one governs. Real cups lose effective area with leakage and surface roughness, so an **effective** area, derived from supplier data or test, should be used rather than the geometric area.

#### 7.3 Stroke and Capture Range

Stroke must cover the part variation and capture uncertainty:

$$\text{Stroke}_{\text{req}} \;\ge\; (w_{\max} - w_{\min}) + 2\,\delta_{\text{pos}} + 2\,c_{\text{clear}}$$

where $w_{\max}$ and $w_{\min}$ are the extreme part widths, $\delta_{\text{pos}}$ is the worst-case positional uncertainty of the part at pick, and $c_{\text{clear}}$ is the clearance margin per side for approach. Because this formula depends on the strategy (for example, whether the part is pre-centered), record the assumptions alongside the result.

#### 7.4 Cycle Time Budget

The tool's actuation time consumes part of the cycle. Allocate a time budget to each action:

$$T_{\text{cycle}} = T_{\text{move}} + T_{\text{grasp}} + T_{\text{release}} + T_{\text{sense}} + T_{\text{tool change}} + T_{\text{wait}}$$

If the target cycle is 18 s and robot motion requires 14.5 s, then the tool-related time ($T_{\text{grasp}} + T_{\text{release}} + T_{\text{sense}}$) must fit in the remaining budget, less any margin. This produces a requirement such as "gripper open/close time $\le$ 0.35 s each under load," derived rather than guessed.

#### 7.5 Accuracy Budget

Allocating tolerance across contributors yields the required tool accuracy. A common approach is a root-sum-square (RSS) budget for independent error sources:

$$\varepsilon_{\text{total}} = \sqrt{\varepsilon_{\text{robot}}^2 + \varepsilon_{\text{TCP}}^2 + \varepsilon_{\text{tool}}^2 + \varepsilon_{\text{part}}^2 + \varepsilon_{\text{fixture}}^2}$$

Given a placement tolerance $\varepsilon_{\text{total}} = 0.1$ mm, and known robot repeatability, TCP calibration accuracy, part variation, and fixture tolerance, the residual budget for the tool (finger play, changer repeatability, compliance) can be back-calculated:

$$\varepsilon_{\text{tool}} = \sqrt{\varepsilon_{\text{total}}^2 - \varepsilon_{\text{robot}}^2 - \varepsilon_{\text{TCP}}^2 - \varepsilon_{\text{part}}^2 - \varepsilon_{\text{fixture}}^2}$$

If the radicand is negative, the requirement is infeasible as posed, which signals the need for compliance, vision correction, or a looser tolerance. [Inference: the RSS approach assumes independent, roughly Gaussian errors; worst-case stacking is more conservative and may be preferred for safety-critical fits.]

**Example**

Placement tolerance 0.10 mm; robot repeatability 0.03 mm; TCP calibration 0.04 mm; part positional variation 0.05 mm; fixture 0.02 mm:

$$\varepsilon_{\text{tool}} = \sqrt{0.10^2 - 0.03^2 - 0.04^2 - 0.05^2 - 0.02^2} = \sqrt{0.0100 - 0.0009 - 0.0016 - 0.0025 - 0.0004} = \sqrt{0.0046} \approx 0.068\ \text{mm}$$

**Output**

The tool (finger play, changer repeatability, and in-grasp shift) may contribute up to about 0.068 mm RSS. The requirement: "In-grasp part location repeatability $\le$ 0.06 mm (with margin)." If the chosen gripper cannot meet this, add self-centering fingers or vision-based correction.

#### 7.6 Compliance Requirements for Insertion

For peg-in-hole style insertion, the lateral misalignment the tool must absorb combines robot, TCP, and part errors. A first-pass compliance requirement:

$$\delta_{\text{comp,req}} \;\ge\; k_s \sqrt{\varepsilon_{\text{robot}}^2 + \varepsilon_{\text{TCP}}^2 + \varepsilon_{\text{part}}^2 + \varepsilon_{\text{fixture}}^2}$$

with $k_s$ a coverage factor (for example, 2 to 3 for high confidence). The insertion chamfer and clearance must accommodate this lateral error without jamming; jamming conditions depend on friction and geometry and should be checked with a jamming-diagram analysis. [Inference: coverage factor selection is a judgment based on the acceptable jam rate.]

---

### Step 8: Constraints, Hazards, and Standards

Constraints are non-negotiable bounds; hazards produce protective requirements.

| Category | Typical Derived Requirement |
| --- | --- |
| **Mass / envelope** | Total tool mass $\le$ derived limit; tool must clear a 320 mm door opening |
| **Materials** | Contact surfaces food-safe or non-marring; stainless for washdown |
| **Ingress protection** | IP rating aligned to coolant or washdown exposure |
| **Explosive atmosphere** | ATEX/IECEx-rated components in classified zones |
| **Safety** | Fail-safe behavior on loss of air or power; force and pressure limits for collaborative operation |
| **Standards** | ISO 9409-1 flange; risk assessment per ISO 12100; safety functions per ISO 13849-1; system-level requirements per the ISO 10218 series |
| **Maintainability** | Finger change in under 2 minutes; tool-less jaw swap |
| **Traceability / ID** | Tool ID readable by the controller |

**Hazard-to-requirement derivation.** For each hazard from a preliminary risk assessment, define a protective requirement:

| Hazard | Cause | Derived Requirement |
| --- | --- | --- |
| Part drop | Air loss | Gripper must retain part on loss of supply (spring-held or self-locking) |
| Crushing | Finger closure near operator | Grip force limited; rounded geometry; monitored speed in collaborative mode |
| Unexpected tool release | Changer unlock | Lock-position sensing and interlock before motion |
| Sharp edge exposure | Part geometry | Guarding or finger design to shield edges |

---

### Step 9: Prioritization and Conflict Resolution

Requirements frequently conflict: higher grip force versus gentle handling, low mass versus stiffness, wide part variety versus fast cycle. Use structured methods to resolve them.

```mermaid
flowchart TD
    A[Identify conflicting requirements] --> B[Classify: must / should / could]
    B --> C{Physical trade-off?}
    C -->|Yes| D[Quantify trade-off curve]
    C -->|No| E[Resolve by priority and stakeholder decision]
    D --> F[Choose operating point with margin]
    E --> F
    F --> G[Record rationale and assumptions]
    G --> H[Update requirement baseline]
```

**MoSCoW prioritization** (Must, Should, Could, Won't) is a simple, widely used scheme. A weighted decision matrix can then compare candidate concepts:

$$\text{Score}_j = \sum_{i} w_i\, s_{ij}, \qquad \sum_i w_i = 1$$

where $w_i$ is the weight of requirement $i$ and $s_{ij}$ is the score of concept $j$ against it. Weights reflect stakeholder priorities and should be documented, since they encode judgment rather than physical law.

---

### Step 10: Writing Verifiable Requirement Statements

A good requirement is **unambiguous, measurable, feasible, and testable**. Use a consistent template:

> **[ID] The end-effector shall [function] [object] [performance value with unit and tolerance] under [conditions], verified by [method].**

#### Example Requirement Set

| ID | Requirement | Source | Verification |
| --- | --- | --- | --- |
| FR-01 | The end-effector shall grasp and retain housings of 0.6 to 0.9 kg with a grip force of at least 68 N at the fingertip contact point. | Task: grasp; Part data; Motion profile | Force gauge test at fingertip; drop test at peak acceleration |
| FR-02 | The end-effector shall accommodate part widths from 78 mm to 96 mm plus 4 mm capture clearance per side. | Part variants; tray uncertainty | Inspection and functional test with limit samples |
| FR-03 | Gripper open and close time shall not exceed 0.35 s each with a 0.9 kg part at nominal supply. | Cycle-time budget | Timed cycles with instrumented logging |
| FR-04 | In-grasp part position repeatability shall be at most 0.06 mm (2 sigma) across 1000 cycles. | Accuracy budget | Metrology measurement of placed parts |
| FR-05 | Total tool mass, including adapter and fingers, shall not exceed 5.5 kg with the combined CG within the robot load diagram. | Robot constraint | Weighing and CG calculation; controller payload check |
| FR-06 | The end-effector shall detect the presence of a part in the grasp and signal a grasp failure within 100 ms. | Task: verify; Failure mode | Functional test with missed and dropped parts |
| FR-07 | On loss of compressed air or electrical power, the end-effector shall retain a gripped part. | Hazard: part drop | Fault-injection test |
| FR-08 | The end-effector shall operate with coolant splash and metal chips without loss of function, with IP65 or better. | Environment | Ingress test per applicable procedure; endurance test |
| FR-09 | The end-effector shall provide a tool ID readable by the robot controller at mount time. | System: changeover | Functional test at controller |
| FR-10 | Finger replacement shall be achievable in under 120 s without special tools. | Maintainability | Timed maintenance trial |

Avoid vague phrasing such as "the gripper shall be strong" or "fast enough." Also avoid embedding a solution, for example "the gripper shall use a pneumatic parallel jaw," unless a constraint justifies it (such as an installed air supply mandated by the customer).

---

### Step 11: Traceability and Verification

Maintain a **traceability matrix** linking each requirement upward to its source and downward to design elements and tests.

| Requirement | Source (Task / Part / Environment / System) | Design Element | Verification Method | Status |
| --- | --- | --- | --- | --- |
| FR-01 | Task: grasp; Part mass; Motion profile | Gripper model and finger pads | Test | Planned |
| FR-05 | Robot payload | Tool mass budget | Analysis plus measurement | Planned |
| FR-07 | Hazard log item H-03 | Self-locking mechanism | Fault-injection test | Planned |

Verification methods are typically categorized as **Inspection, Analysis, Demonstration, and Test** (often abbreviated IADT). Choose the lightest method that provides adequate confidence for the risk of the requirement.

---

### Worked Example: Machine-Tending Gripper

**Task:** Load raw aluminum housings into a CNC vise and unload finished parts, one every 18 s.

**Step A: Inputs.**

- Part: 0.6 to 0.9 kg, widths 78 to 96 mm, oily aluminum after machining (worst-case $\mu \approx 0.2$ with steel-faced fingers; use serrated or soft pads to raise this if needed).
- Robot: 10 kg payload; peak arm acceleration in this cycle 6 m/s² lateral, 4 m/s² vertical.
- Environment: coolant mist, chips; machine door opening 320 mm wide.
- Placement tolerance in vise: 0.1 mm.

**Step B: Worst-case grip force** using $m = 0.9$ kg, $\mu = 0.2$, $n = 2$, $S = 2.5$, $a_{\text{eff}} \approx 15.06$ m/s²:

$$F_{\text{grip}} \ge \frac{0.9 \times 15.06 \times 2.5}{2 \times 0.2} = \frac{33.89}{0.4} \approx 84.7\ \text{N}$$

**Step C: Stroke.** With $w_{\max} - w_{\min} = 18$ mm, positional uncertainty $\delta_{\text{pos}} = 2$ mm, clearance 3 mm per side:

$$\text{Stroke}_{\text{req}} \ge 18 + 2(2) + 2(3) = 28\ \text{mm}$$

**Step D: Tool mass budget.** From the earlier payload allocation, $m_{\text{tool,max}} \approx 10 - 0.9 - 2.0 = 7.1$ kg for this case (a tighter or looser value follows from the chosen margin).

**Step E: Environment.** Coolant and chips require IP65 or better sealing, chip-shedding finger geometry, and an air-purge option; finger thickness limited to fit the 320 mm door with the part and arm clearance.

**Step F: Sensing.** Part-present and grip-width feedback to confirm correct part variant and detect drops; vise-seated confirmation via force spike or sensor.

**Output**

A requirement baseline with (i) grip force at least about 85 N at fingertip with $\mu$ verified experimentally, (ii) stroke at least 28 mm, (iii) tool mass at most about 7 kg within the load diagram, (iv) IP65 or better, (v) grip-width and part-present sensing, (vi) fail-safe hold on power or air loss, and (vii) accuracy allocation supporting the 0.1 mm placement tolerance. These requirements now support a solution-neutral evaluation of candidate concepts, such as an electric parallel gripper with serrated pads versus a pneumatic self-centering gripper. The specific values depend on the assumed friction, motion profile, and safety factor; each should be validated by test.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Designing to nominal part instead of worst case | Failures on outlier parts | Use the full variation envelope with margins |
| Ignoring dynamic loads | Undersized grip force | Include arm acceleration and orientation in the load case |
| Omitting the environment | Premature wear or contamination faults | Record contaminants, temperature, and cleaning regime |
| Requirements expressed as solutions | Concept lock-in | State functions and performance first |
| Untestable statements | Disputes at acceptance | Attach a verification method to every requirement |
| No traceability | Requirement creep and lost rationale | Maintain a source-to-test matrix |
| Neglecting changeover and maintenance | Downtime, operator frustration | Include changeover time and serviceability requirements |
| Unquantified safety factors | Hidden risk or overdesign | State factors and reasons explicitly |
| Static task view for dynamic processes | Missed transients (collisions, impacts) | Analyze start, stop, contact, and fault transitions |

---

### Conclusion

Deriving functional requirements from task analysis translates process intent into a quantified, traceable, verifiable specification for the end-effector. The method moves from task decomposition through characterization of parts, environment, and system constraints, to per-action functional needs backed by engineering models for grip force, stroke, cycle time, accuracy, and compliance. Constraints, hazards, and standards add protective requirements, conflicts are resolved with documented priorities, and each requirement is written in a testable form with a verification method. The resulting baseline decouples *what the tool must accomplish* from *how it is built*, keeping concept selection objective and providing an audit trail from task to test.

### Related Topics

- Hierarchical Task Analysis for robotic processes
- Part and material characterization for grasp planning
- Grip force, friction, and safety factor selection
- Motion profile and acceleration analysis for load cases
- Accuracy budgets and tolerance stack-up
- Risk assessment (ISO 12100) and hazard-derived requirements
- Requirements traceability matrices and IADT verification
- Weighted decision matrices and concept selection
- Payload and center-of-gravity constraint allocation
- Compliance and insertion requirements
- Failure Mode and Effects Analysis (FMEA) for tooling
- Changeover, maintainability, and lifecycle requirements