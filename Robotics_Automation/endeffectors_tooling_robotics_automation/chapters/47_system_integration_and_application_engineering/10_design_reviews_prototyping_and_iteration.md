## Design Reviews, Prototyping, and Iteration


### Scope and Definitions

A **design review** is a structured, documented evaluation of an end-effector design at a defined point in development. It is performed by a group that includes people not directly responsible for the design, and it checks the design against requirements, constraints, and risks before committing further resources. A **prototype** is a physical, virtual, or hybrid representation of a design built to answer specific questions: does it fit, does it grip, does it survive the process, can it be maintained. **Iteration** is the repeated cycle of design, build, test, and revision through which the design converges on the requirements.

The **end-effector** is the device mounted at the robot's mechanical interface (flange, commonly standardized by ISO 9409-1) that interacts with the workpiece or environment. The **Tool Center Point (TCP)** is the coordinate frame at the working point of the tool, defined relative to the flange.

These three practices form one control loop. Prototyping generates evidence, design reviews interpret that evidence against the requirements and decide what happens next, and iteration applies the decisions.

**Key Points**

- Design reviews are **decision gates**, not presentations. Each review needs entry criteria, a checklist, named reviewers, recorded findings, and tracked actions.
- Prototypes should be built to **answer a specific question** at the lowest fidelity and cost that can answer it. Building a high-fidelity prototype to answer a low-fidelity question wastes time.
- End-effector risk concentrates in a few places: grip stability on real parts, mass and moment on the wrist, interface compatibility, clearance and collision, and fail-safe behavior. Reviews and prototypes should target these.
- Iteration is planned, not accidental. Schedules and budgets should include an expected number of cycles, calibrated from past projects.
- Testing with **real parts, in the real or a representative cell**, is the main way to retire performance risk. Catalog values and simulations do not replace it.
- Numeric values in worked examples are illustrative. Real values depend on the robot, the part, the vendor, and the organization, and must be replaced with actual data.

### The Design-Prototype-Review Loop

```mermaid
flowchart TD
    A["Requirements baseline and risk list"] --> B["Concept design"]
    B --> C["Concept design review"]
    C --> D{"Approved?"}
    D -- "No" --> B
    D -- "Yes" --> E["Rapid prototype: finger, nest, or mockup"]
    E --> F["Test with real parts: grip, fit, clearance"]
    F --> G["Detailed design: CAD, FEA, schematics, BOM"]
    G --> H["Detailed design review"]
    H --> I{"Release for build?"}
    I -- "No" --> G
    I -- "Yes" --> J["Build engineering prototype"]
    J --> K["Bench and cell tests: force, cycle, TCP, fail-safe"]
    K --> L["Pre-release review against acceptance criteria"]
    L --> M{"Meets criteria?"}
    M -- "No" --> N["Root cause analysis and design change"]
    N --> G
    M -- "Yes" --> O["Release, handover, and lessons learned"]
```

### Design Review Types and Timing

| Review | Typical timing | Main questions | Typical evidence |
| --- | --- | --- | --- |
| Requirements review | Before concept work | Are part, process, robot, cell, environment, and safety requirements complete, measurable, and agreed? | Requirements specification, knock-out criteria, assumptions list |
| Concept design review | After concept generation | Which concept is selected and why? Is it feasible within cost, schedule, and robot payload? Is the make-or-buy decision sound? | Weighted decision matrix, first-pass force and mass checks, sketches, preliminary estimate |
| Detailed design review | Before releasing drawings and orders | Does the design meet the specification? Are calculations, tolerances, interfaces, and safety checks complete? | CAD, FEA results, schematics, BOM, load diagram check, simulation results |
| Safety review | Parallel to detailed design and before commissioning | Are hazards identified and controlled, and does the tool fail safe on loss of air or power? | Risk assessment, fail-safe test plan, interlock logic |
| Manufacturing and procurement review | Before ordering | Can it be made and bought within schedule? Are long-lead items identified? | Vendor quotes, lead-time list, drawing check, make-to-print requirements |
| Test readiness review | Before bench or cell testing | Is the test setup, instrumentation, and procedure ready? Are pass or fail criteria defined? | Test plan, calibrated instruments, test parts |
| Pre-release or acceptance review | After validation | Do test results meet the acceptance criteria? Are documentation, spares, and training ready? | Test reports, calibration records, handover package |
| Post-project (lessons-learned) review | After handover | What worked, what did not, and how should estimates and standards change? | Actual versus estimated hours and cost, iteration count, defect log |

Reviews can be **formal** (a scheduled gate with a defined panel and sign-off) or **informal** (peer walkthroughs, desk checks, and pair design sessions). Both are useful. Informal reviews catch errors cheaply and often, while formal reviews control commitments.

### Review Roles and Process

#### Roles

- **Design owner (presenter):** explains the design and the evidence, and records actions.
- **Review chair (moderator):** keeps the review on topic and time, and ensures all checklist areas are covered.
- **Independent reviewers:** engineers who did not design the tool, covering mechanics, controls, robot programming, manufacturing, and maintenance.
- **Safety representative:** checks hazards, fail-safe behavior, and conformity.
- **Customer or process owner:** confirms that requirements and acceptance criteria are met.
- **Recorder:** captures findings, decisions, and action items.

#### Process

1. **Preparation:** distribute materials in advance (specification, CAD, calculations, test data) with the checklist.
2. **Individual review:** reviewers inspect the materials and note findings before the meeting.
3. **Review meeting:** walk through the design against the checklist, discuss findings, and classify them.
4. **Decision:** approve, approve with conditions, or reject and re-review.
5. **Action tracking:** each finding has an owner, a due date, and a closure check.
6. **Closure:** confirm that actions are completed and that the baseline documents are updated.

#### Finding classification

| Class | Meaning | Required response |
| --- | --- | --- |
| Critical | Violates a mandatory requirement or creates a safety hazard | Must be resolved before the gate is passed |
| Major | Significant risk to performance, cost, or schedule | Resolve before release, or accept with documented rationale and approval |
| Minor | Improvement or small deviation | Resolve in the normal course of work |
| Observation | Suggestion or note | Consider and record |

**Review effectiveness practices**

- Review **against the requirements**, not against the designer's preferences.
- Review **artifacts**, not people.
- Use **checklists** built from past failures so that known mistakes are checked every time.
- Limit meeting length and size so that the discussion stays focused. Pre-review comments shorten the meeting.
- Record decisions and their rationale so that later changes can be assessed against the original intent.
- Track **escape rates**: defects found in later phases that earlier reviews should have caught. Use them to improve the checklists.

### End-Effector Design Review Checklist

The following checklist can be adapted to the detailed design review. Each item should be answered with evidence, not assertion.

**Requirements and scope**

- Is each requirement traceable to a design feature and a test?
- Are part variants and tolerance extremes covered?
- Are acceptance criteria measurable?

**Load and mass**

- Are total mass, center of gravity, and moment of inertia computed for the worst-case loading and checked against the robot manufacturer's load diagram for the specific model and mounting orientation?
- Are cable dress packs and utilities included in the mass budget?

**Grip and hold**

- Is the grip or vacuum holding force calculated with a stated safety factor, and read from vendor curves at the actual finger length and offset?
- Has friction been verified by test, not only assumed?
- Does the tool retain the workpiece on loss of air or power?

**Kinematics and clearance**

- Are swept volumes and keep-out zones checked, including worst-case tolerances and extended or worn components?
- Is the TCP defined for each function, and is the calibration method specified?
- Are approach vectors collision-free in simulation?

**Structure and manufacturing**

- Has stiffness been checked (deflection, natural frequency) and is it adequate for the positioning tolerance and the motion profile?
- Are datum schemes, dowel locations, and tolerances defined for repeatable module location?
- Are materials, finishes, and fasteners specified, and are parts manufacturable?

**Utilities and controls**

- Are pneumatic circuits sized for response time, with filtration and fail-safe valves?
- Are electrical supply, signal types (PNP or NPN), connectors, and changer pass-through contacts sufficient with spares?
- Are communication interfaces (digital I/O, IO-Link, fieldbus) and device description files confirmed?
- Are interlocks defined for each function?

**Safety and compliance**

- Are hazards (part drop, pinch points, sharp edges, stored energy) identified and mitigated?
- Are applicable standards identified for the installation region? Examples commonly consulted include ISO 10218-1 and ISO 10218-2, ISO 13849-1, ISO 4414, ISO 14539, and ISO 11593. [Unverified: confirm current editions and applicable clauses for the specific installation.]

**Maintainability and lifecycle**

- Can wear parts (pads, cups, seals, filters) be replaced quickly and safely?
- Are spares, documentation, and a maintenance plan defined?
- Are sensors and fasteners accessible?

**Test and verification**

- Is a test plan available for each acceptance criterion?
- Are instruments and test parts available and calibrated?

### Review Techniques

#### Design Failure Mode and Effects Analysis (DFMEA)

DFMEA lists the ways a design can fail, their effects, and their causes, and ranks them by risk. A common ranking is the **Risk Priority Number**:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence likelihood, and $D$ is detection difficulty, each scored on a defined scale (often 1 to 10). Actions are prioritized for high RPN and for any item with high severity regardless of RPN. [Inference: RPN has known weaknesses, since different combinations of $S$, $O$, and $D$ can produce the same value. Many organizations also use severity-first prioritization or action-priority tables.]

**Example: DFMEA Extract for a Vacuum and Gripper Tool**

| Item | Failure mode | Effect | S | Cause | O | Current controls | D | RPN | Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Vacuum circuit | Loss of vacuum during transport | Part drop | 9 | Cup wear, leak, air supply loss | 4 | Vacuum switch monitoring | 3 | 108 | Add check valve and reservoir; drop test under supply loss |
| Gripper fingers | Insufficient force at finger tip | Part slip, mispositioned part | 7 | Long fingers reduce force | 5 | Vendor force curve | 4 | 140 | Shorten fingers; test with real parts under peak acceleration |
| Tool changer | Lock not confirmed | Tool detaches or misaligns | 10 | Debris, worn locking element | 2 | Lock monitoring sensor | 2 | 40 | Add inspection routine and purge; sensor interlock on motion |
| Cable dress pack | Cable fatigue | Intermittent signal loss | 6 | Tight bend radius | 5 | None | 6 | 180 | Redesign routing with slack; test through full motion range |

In this illustrative table the cable dress pack scores highest by RPN, while the tool changer has the highest severity. A severity-first policy would require that the changer risk have a defined control, which it already has through the lock sensor.

#### Other review techniques

- **Design walkthrough:** the designer guides reviewers through the design, which suits early concept stages.
- **Fault tree analysis (FTA):** works backward from a top-level failure such as "part dropped" to its causes, useful for safety-critical functions.
- **Tolerance stack-up analysis:** checks that dimensional chains meet fit and positioning requirements.
- **Interface control review:** walks through each interface (mechanical, pneumatic, electrical, communication, software) and its documentation.
- **Peer simulation review:** reviewers inspect the simulation model, assumptions, and results rather than only the output.

### Prototyping Strategy

#### Purposes of prototypes

| Purpose | Question to answer | Example |
| --- | --- | --- |
| Proof of concept | Does the principle work? | Test a suction cup on a sample part for seal and hold |
| Form and fit | Does it fit the part, the fixture, and the envelope? | Print fingers and check clearance in the machine |
| Functional | Does it grip, move, and sense correctly? | Assemble a gripper with actual valves and sensors and run it on the bench |
| Performance | Does it meet force, speed, accuracy, and cycle-time requirements? | Measure grip force and repeatability on a test rig |
| Environmental and life | Does it survive the process conditions? | Expose pads and seals to coolant, heat, or chips |
| Process | Does it work with the robot, the controller, and the real cell? | Run the tool on the robot with real parts and the intended program |
| Production pilot | Can it be built and maintained repeatably? | Build a pilot unit with production parts and procedures |

#### Fidelity levels

| Fidelity | Typical form | Strength | Limitation |
| --- | --- | --- | --- |
| Virtual (CAD, simulation) | CAD assembly, kinematic and collision simulation, FEA | Fast and cheap iteration; checks interference and loads | Cannot capture real friction, part variation, and process effects |
| Low-fidelity physical | Cardboard, foam, or 3D-printed mockup | Very fast and cheap; tests form, fit, and reach | Weak, may not represent material behavior |
| Medium-fidelity functional | 3D-printed or machined fingers on a catalog gripper, modular test rig | Tests function with real parts | Different material, stiffness, and mass from the final design |
| High-fidelity engineering prototype | Final-intent parts and components | Representative performance and life data | Costly and slow to change |
| Pre-production unit | Built to production drawings and procedures | Validates manufacturability and maintainability | Highest cost; late changes are expensive |

**Principle:** use the lowest fidelity that answers the current question, and increase fidelity as risks are retired.

#### Prototyping methods

- **Additive manufacturing (3D printing):** fast iteration for fingers, nests, covers, and brackets. Common processes include fused deposition modeling (FDM), selective laser sintering (SLS), and stereolithography (SLA). Material properties are typically lower in stiffness and heat resistance than metals, and printed parts show anisotropy, so test results may not carry over directly to a machined metal part.
- **CNC machining of aluminum or plastic:** representative stiffness and tolerances at moderate cost and lead time.
- **Modular test rigs:** an extruded-aluminum or perforated plate frame with adjustable gripper mounts lets the team test positions, finger shapes, and sensors without building a full tool.
- **Soft jaws and adjustable fingers:** machine or print finger inserts for a catalog gripper and revise them rapidly.
- **Digital twin and offline simulation:** validate reach, collision, and cycle time before physical build (RoboDK, Process Simulate, and Visual Components are examples of simulation packages).
- **Wizard-of-Oz or manual tests:** hold a part against a finger by hand or on a bench rig to evaluate contact before building actuators.
- **Rapid sheet-metal or laser-cut parts:** quick structural plates and brackets.

#### Test-driven prototype planning

Before building a prototype, write the **test plan**:

1. State the **question** (hypothesis) the prototype answers.
2. Define the **measurement** and the instrument.
3. Define the **pass or fail criterion** with a margin.
4. Define the **sample size** and the test conditions (parts, speeds, orientations, environment).
5. Define what the **result will change** in the design.

A prototype with no stated question tends to produce interesting observations but no decisions.

**(svg_diagram) Prototype fidelity versus cost and learning**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Prototype Fidelity versus Cost and Learning (svg_diagram)</title>
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Prototype Fidelity versus Cost and Learning (svg_diagram)</text>
<line x1="60" y1="300" x2="740" y2="300" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<line x1="60" y1="300" x2="60" y2="60" stroke="#333333" stroke-width="2" marker-end="url(#arrP)" />
<text x="400" y="334" text-anchor="middle" fill="#111111">Prototype fidelity (low to high)</text>
<text x="22" y="180" text-anchor="middle" fill="#111111" transform="rotate(-90 22 180)">Relative magnitude</text>
<rect x="90" y="250" width="100" height="50" fill="#e8f0fe" stroke="#333333" />
<text x="140" y="240" text-anchor="middle" fill="#111111">CAD / paper</text>
<rect x="215" y="215" width="100" height="85" fill="#e8f0fe" stroke="#333333" />
<text x="265" y="205" text-anchor="middle" fill="#111111">3D-printed</text>
<rect x="340" y="170" width="100" height="130" fill="#fff4e5" stroke="#333333" />
<text x="390" y="160" text-anchor="middle" fill="#111111">Functional rig</text>
<rect x="465" y="120" width="100" height="180" fill="#fff4e5" stroke="#333333" />
<text x="515" y="110" text-anchor="middle" fill="#111111">Engineering unit</text>
<rect x="590" y="80" width="100" height="220" fill="#e6f4ea" stroke="#333333" />
<text x="640" y="70" text-anchor="middle" fill="#111111">Pilot unit</text>
<text x="140" y="320" text-anchor="middle" font-size="11" fill="#333333">cheap, fast</text>
<text x="640" y="320" text-anchor="middle" font-size="11" fill="#333333">costly, slow</text>
<text x="400" y="52" text-anchor="middle" font-size="12" fill="#333333" font-style="italic">Bar height: relative cost and change effort. Learning per unit cost is highest at the low and middle fidelity levels.</text>
</svg>

### Testing and Measurement During Prototyping

| Test | What it measures | Typical method | Acceptance logic |
| --- | --- | --- | --- |
| Grip force | Force at the finger contact under actual finger length | Force gauge or load cell between fingers; compare with calculated requirement | Measured force at least the required force with safety factor |
| Holding under acceleration | Part retention during motion | Run the robot at peak speed and acceleration with the part; also with induced pressure loss | No slip; part retained on loss of supply |
| Vacuum performance | Achieved vacuum, evacuation time, leak rate | Vacuum sensor with data logging; timing from valve command to threshold | Level and time meet requirement on real parts, including worst-case surfaces |
| TCP repeatability | Position repeatability of each function's TCP | Multi-point touch test or measurement with a probe, laser, or vision system | Within tolerance after repeated cycles and after module removal and reinstallation |
| Positioning accuracy of part | Part pose in the gripper and at placement | Measurement of part position over many cycles | Within the process tolerance |
| Stiffness and deflection | Tool deflection under load | Dial indicator or displacement sensor under known load | Deflection below a fraction of the tolerance |
| Vibration and natural frequency | Tool dynamics | Tap test with accelerometer or logged motion | Lowest natural frequency well above excitation frequencies [Inference: a margin of several times is a common rule of thumb; the right ratio depends on the motion profile and process] |
| Cycle time | Time per operation | Timed cycles on the robot | Meets target with margin |
| Cycle life and wear | Failures and wear over cycles | Extended run with logging | No failure within target; wear within limits |
| Environmental | Behavior under heat, coolant, chips, dust | Exposure test | No degradation beyond limits |
| Fail-safe behavior | Response to loss of air, power, or communication | Induced faults | Part retained and tool in a safe state |
| Electrical and communication | Voltage at load, signal integrity, device recognition | Meter, oscilloscope, configuration tool | Within tolerance; no nuisance trips |

Record instruments, calibration status, test conditions, and raw data. Without this record, results cannot be compared across iterations.

#### Sample size and statistical confidence

A pass or fail test run $n$ times with zero failures supports a reliability claim only to a limited extent. For a binomial test with zero failures in $n$ trials, the one-sided lower confidence bound on reliability $R$ at confidence level $C$ satisfies:

$$R_{L} = (1 - C)^{1/n}$$

**Example:** with zero failures in 300 consecutive pick cycles and $C = 0.95$:

$$R_L = (0.05)^{1/300} = e^{\ln(0.05)/300} = e^{-0.009986} \approx 0.990$$

So 300 consecutive successes supports a claim of about 99.0% success per cycle at 95% confidence. To support a claim of 99.9% at 95% confidence, roughly $n \approx \ln(0.05)/\ln(0.999) \approx 2{,}994$ error-free cycles are needed. This shows why short demonstrations are weak evidence of high reliability, and why acceptance criteria should state the number of cycles and the confidence level.

#### Measurement uncertainty

Instruments contribute uncertainty. For independent contributions $u_i$, the combined standard uncertainty is:

$$u_c = \sqrt{\sum_i u_i^2}$$

Choose instruments whose uncertainty is a small fraction of the tolerance being verified (a ratio of 4 to 1 or better is a common guideline [Inference: the required ratio depends on the criticality of the measurement]).

### Iteration Planning and Convergence

#### Expected iterations

Treat iteration count as an estimable quantity. For a first-pass effort $C_1$ and a fraction $\rho$ of that effort repeated in each redesign, the expected cost with $n_{iter}$ iterations is:

$$C = C_1 \,(1 + \rho \, n_{iter})$$

Calibrate $\rho$ and $n_{iter}$ from past tooling projects of similar complexity. Gripper fingers for new part geometries often need more iterations than a standard bracket.

**Example:** a finger design with a first-pass effort of 40 h, $\rho = 0.35$, and an expected 2 iterations:

$$C = 40\,(1 + 0.35 \times 2) = 40 \times 1.7 = 68 \text{ h}$$

At a loaded rate of USD 85/h, this is USD 5,780 versus USD 3,400 for the first pass alone. Budgets that assume zero iterations underestimate by about 70% in this illustrative case.

#### Iteration cycle time

The time per iteration is the sum of design change, procurement or print, assembly, and test:

$$t_{iter} = t_{design} + t_{make} + t_{assemble} + t_{test} + t_{review}$$

Reducing $t_{make}$ (with 3D printing or in-house machining), and $t_{test}$ (with a prepared rig and test script), allows more iterations in the same schedule. The number of iterations achievable in a time window $T$ is approximately $T/t_{iter}$.

#### Convergence criteria

Define when to stop iterating:

- All **mandatory requirements** pass their tests with margin.
- The **residual risk** list contains no critical items, and the major items have documented mitigations.
- The **marginal improvement** from another iteration is smaller than its cost, schedule effect, or risk.
- Remaining issues are in the **maintenance or tuning** category and do not require a design change.

Avoid both under-iteration (releasing a design with unverified risk) and over-iteration (polishing beyond the requirement).

#### Managing design change

- Use a **change log** that records what changed, why, who approved, and what test evidence supports it.
- Use **revision control** for CAD, drawings, firmware, and controller configuration. Mark prototype parts with the revision they represent so that test results link to the right design.
- Keep a **design history** of tried and rejected solutions so that earlier ideas are not retried without new information.
- Assess each change for its effect on **mass, center of gravity, TCP, interfaces, utilities, and safety**. Re-run the load diagram check and update the TCP and payload settings in the controller after each mass or geometry change.

### Worked Example: Iterating a Finger Design for an Irregular Casting

*Context (illustrative):* a robot must pick a cast aluminum housing (mass 1.1 kg, draft angles, a parting-line flash that varies) from a tray and load it into a machining fixture. The tool uses a catalog parallel gripper and custom fingers. The target is a pick success rate of at least 99.9% at 95% confidence, and a placement repeatability within 0.20 mm at the fixture.

**Iteration 0: virtual**

CAD fingers were designed with V-shaped pads on two flat surfaces. Collision simulation with the tray and fixture showed clearance of 3.5 mm at the closest point. The grip force estimate, with $\mu = 0.30$, two contacts, $a = 5$ m/s², and $S = 2$:

$$F_g = \frac{1.1 \times (9.81 + 5) \times 2}{0.30 \times 2} = \frac{32.58}{0.6} \approx 54.3 \text{ N}$$

The catalog gripper's force at the planned finger length of 90 mm (read from the vendor curve) was 62 N per jaw. The design review accepted the concept but flagged the variable flash and the assumed friction coefficient as top risks.

**Iteration 1: 3D-printed fingers (low to medium fidelity)**

Printed PA12 fingers were fitted to the catalog gripper and tested on 20 real castings.

- Measured friction (pull test with a force gauge) was lower than assumed: $\mu \approx 0.18$ against the printed pads.
- Required force becomes $F_g = \frac{1.1 \times 14.81 \times 2}{0.18 \times 2} \approx 90.5$ N per jaw, which exceeds the 62 N available at 90 mm finger length.
- The parting-line flash caused 3 of 20 parts to seat unevenly, producing placement offsets up to 0.45 mm.

**Review finding:** the friction assumption was not conservative, and the geometry does not self-center on flash. Class: major.

**Iteration 2: revised fingers**

Changes: shorter fingers (60 mm) to raise available force, a relief groove for the flash, a polyurethane pad insert to raise friction, and a chamfered lead-in.

- Vendor curve at 60 mm: 84 N per jaw.
- Measured friction with the polyurethane pad: $\mu \approx 0.45$. Required force:

$$F_g = \frac{1.1 \times 14.81 \times 2}{0.45 \times 2} \approx 36.2 \text{ N}$$

The available 84 N exceeds this by a factor of about 2.3. Placement repeatability measured over 50 cycles: 0.12 mm (within the 0.20 mm target). The flash relief removed uneven seating on all test parts.

**Iteration 3: engineering prototype and extended test**

Machined aluminum fingers with bonded pads were built. The test ran 600 consecutive cycles with real castings across three tray positions, plus a drop test with the air supply cut during transport (the spring-assisted gripper retained the part in all 10 trials).

Zero failures in 600 cycles gives:

$$R_L = (0.05)^{1/600} = e^{-0.004993} \approx 0.995$$

This supports about 99.5% at 95% confidence, which does not yet demonstrate the 99.9% target. Meeting that target would need about 3,000 error-free cycles. The team decided to accept the design for release with conditions, run the longer test during commissioning, and record the pad wear rate to set the replacement interval.

**Output**

| Iteration | Fidelity | Key finding | Decision |
| --- | --- | --- | --- |
| 0 | Virtual | Clearance adequate; assumptions flagged | Proceed to prototype |
| 1 | 3D-printed | Friction lower than assumed; insufficient force; flash causes offset | Redesign |
| 2 | Revised printed or machined | Force margin 2.3 times; repeatability 0.12 mm | Proceed to engineering prototype |
| 3 | Engineering prototype | 600 cycles without failure; 99.5% at 95% confidence; fail-safe holds | Release with conditions; extended test in commissioning |

The example shows how an early low-cost physical test exposed an incorrect assumption that the calculation alone had hidden, and how the confidence calculation tempered a premature claim of meeting the reliability target. All values are illustrative.

### Example: Review Action Tracker and Test Record (YAML)

```yaml
review:
  id: DR-EOAT-0142-02
  type: detailed_design_review
  date: "YYYY-MM-DD"
  chair: "Engineering lead"
  attendees: ["Mechanical designer", "Controls engineer", "Robot programmer", "Safety representative", "Process owner"]
  baseline_revision: "B"
  decision: "approved_with_conditions"
  findings:
    - id: F-01
      class: major
      item: "Grip force verified only by calculation, friction not measured"
      owner: "Mechanical designer"
      due: "YYYY-MM-DD"
      closure_evidence: "Pull-test record for polyurethane pad on cast surface"
      status: open
    - id: F-02
      class: critical
      item: "No defined behavior for loss of air supply during transport"
      owner: "Controls engineer"
      due: "YYYY-MM-DD"
      closure_evidence: "Fail-safe test report, 10 trials with supply cut"
      status: open
    - id: F-03
      class: minor
      item: "Connector labeling inconsistent with schematic"
      owner: "Technician"
      due: "YYYY-MM-DD"
      status: closed
test_record:
  id: TR-0142-07
  prototype_revision: "B-proto2"
  question: "Does the revised finger retain a 1.1 kg casting at 5 m/s2 with margin?"
  instrument: "Force gauge, calibration due YYYY-MM-DD"
  conditions:
    parts: 20
    speed: "100 percent"
    environment: "dry, 22 C"
  criterion: "No slip in 50 cycles; measured force at least 1.5 times required"
  result: "pass"
  raw_data_ref: "data/TR-0142-07.csv"
  follow_up: "Run 3000-cycle test during commissioning"
```

### Example: Python Sketch for Reliability Sample Size

This illustrative script computes the number of error-free trials needed to support a reliability claim at a given confidence level, and the confidence bound achieved by a completed test. It uses the standard zero-failure binomial relation. It is a decision-support sketch, not a validated reliability tool.

```python
import math


def trials_needed(reliability: float, confidence: float) -> int:
    """Error-free trials needed to demonstrate `reliability` at `confidence`."""
    return math.ceil(math.log(1.0 - confidence) / math.log(reliability))


def lower_bound(n_trials: int, confidence: float) -> float:
    """Lower confidence bound on reliability after n error-free trials."""
    return (1.0 - confidence) ** (1.0 / n_trials)


if __name__ == "__main__":
    for target in (0.99, 0.995, 0.999):
        print(f"R >= {target:.3f} at 95% needs {trials_needed(target, 0.95)} error-free cycles")

    for n in (100, 300, 600, 3000):
        print(f"{n:>5} error-free cycles -> R_L = {lower_bound(n, 0.95):.4f}")
```

The script's results follow the relations given earlier. When failures occur in a test, a different calculation (for example, an exact binomial confidence bound) is required, and the zero-failure formula no longer applies.

### Review and Prototype Artifacts

| Artifact | Purpose | Owner |
| --- | --- | --- |
| Requirements specification | Baseline against which reviews judge the design | Project lead |
| Review checklist | Standardized, history-informed questions | Review chair |
| Review minutes and action log | Record of decisions and findings | Recorder |
| Test plan and test record | Link prototypes to questions and evidence | Test engineer |
| DFMEA and risk register | Prioritized failure modes and mitigations | Design owner |
| Change log and revision history | Traceability of design changes | Project lead |
| Prototype log | Which prototype revision tested what, with results | Design owner |
| Calibration and TCP records | Evidence that tool frames and payload data are correct | Robot programmer |
| Lessons-learned register | Feedback into checklists, estimates, and standards | Project lead |

### Common Pitfalls

| Pitfall | Consequence | Countermeasure |
| --- | --- | --- |
| Reviews become status presentations | Defects pass through unchallenged | Use checklists, independent reviewers, and recorded decisions against requirements |
| Reviewers receive materials at the meeting | Shallow review | Distribute materials in advance and collect pre-review comments |
| Prototype built without a question | Effort without decisions | Write the question, measurement, and criterion before building |
| High-fidelity prototype too early | Costly changes and sunk-cost bias | Start low-fidelity and raise fidelity as risk falls |
| Testing on sample parts that do not represent production variation | False confidence | Test with real parts, including worst-case tolerances and surfaces |
| Treating a printed prototype result as a metal-part result | Wrong stiffness, friction, or thermal conclusions | State the material difference and re-test on representative material |
| Short demonstrations claimed as reliability proof | Failures appear in production | Define cycle count and confidence level in acceptance criteria |
| Unrecorded design changes | Test results linked to the wrong revision | Revision control and prototype labeling |
| Ignoring mass growth through iterations | Wrist overload | Re-check the load diagram at each iteration |
| Not updating TCP and payload after changes | Positioning errors and faulty motion planning | Recalibrate after every geometry or mass change |
| Findings with no owner or closure check | Open issues reach commissioning | Track findings to closure with evidence |
| Endless iteration | Schedule and budget overrun | Define convergence criteria and gate decisions |
| Skipping fail-safe testing | Part drop on loss of air or power | Test induced faults and document results |

### Review and Prototyping Checklist

1. Requirements baseline and acceptance criteria are written, measurable, and agreed before concept work.
2. Each design review has entry criteria, a checklist, independent reviewers, and a recorded decision.
3. Findings are classified, assigned to owners with due dates, and closed with evidence.
4. Every prototype has a stated question, measurement method, and pass or fail criterion.
5. Prototype fidelity matches the risk being retired.
6. Real parts, including variation extremes, are used for functional tests.
7. Grip force, vacuum performance, and friction are measured, not only calculated.
8. Mass, center of gravity, and moment are re-checked against the robot's load diagram after each change.
9. TCP, payload, and tool-frame data are recalibrated after geometry or mass changes.
10. Fail-safe behavior on loss of air, power, and communication is tested and documented.
11. Reliability claims state the number of cycles and the confidence level.
12. Revisions of CAD, drawings, firmware, and prototype hardware are controlled and linked to test results.
13. Convergence criteria are defined, and the iteration count is tracked against the estimate.
14. Lessons learned are fed back into checklists, estimating data, and design standards.

**Conclusion**

Design reviews, prototyping, and iteration form a single evidence-driven loop for end-effector development. Reviews supply independent scrutiny and decision discipline, prototypes supply evidence at a fidelity matched to the risk being retired, and planned iteration converts that evidence into a converged design. The practices that matter most are writing the question and pass criterion before building, testing with real parts and measured friction rather than assumed values, quantifying reliability claims with cycle counts and confidence levels, controlling revisions so that every test result links to a known design state, and recording lessons so that checklists and estimates improve from project to project.

**Related Topics**

- Project management and cost estimation for tooling projects
- Make versus buy decisions for end-effectors
- Vendor selection and catalog component integration
- Design Failure Mode and Effects Analysis (DFMEA) and fault tree analysis
- Additive manufacturing for rapid end-effector prototyping
- Gripper force sizing, friction measurement, and finger design
- TCP definition, calibration, and payload configuration
- Reliability testing and statistical confidence in acceptance criteria
- Offline simulation and digital twin validation of tools and cells
- Configuration management and change control for engineered systems