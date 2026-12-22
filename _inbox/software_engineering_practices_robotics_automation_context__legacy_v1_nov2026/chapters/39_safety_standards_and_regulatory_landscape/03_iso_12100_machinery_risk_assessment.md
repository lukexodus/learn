## ISO 12100 Machinery Risk Assessment


### Overview

ISO 12100:2010, *Safety of machinery: General principles for design, Risk assessment and risk reduction*, is the foundational international standard for machinery safety. It defines a systematic, iterative process to identify hazards, estimate and evaluate risk, and reduce risk through a prioritised set of protective measures. It replaced ISO 12100-1, ISO 12100-2 and ISO 14121-1. In Europe it is adopted as EN ISO 12100 and is a harmonised standard under the Machinery Directive 2006/42/EC.

ISO 12100 is a **Type A (basic safety) standard**. It applies to every machine and is referenced by the more specific standards beneath it.

| Type | Scope | Examples |
| --- | --- | --- |
| A | Basic concepts, terminology, design principles for all machinery | ISO 12100 |
| B1 | Particular safety aspects | ISO 13849-1, IEC 62061, ISO 13855 (approach speeds and positioning of protective equipment) |
| B2 | Safeguards and protective devices | ISO 14119 (interlocks), ISO 13850 (emergency stop), ISO 14120 (guards) |
| C | Machine-specific requirements | ISO 10218-1/-2 (industrial robots), ISO 3691-4 (driverless trucks) |

In robotics and automation, ISO 12100 is the process wrapper around every robot cell, cobot application, and automated production line. Type C standards such as ISO 10218 require the integrator to perform a risk assessment according to this methodology and then derive safety function requirements from it. The standard does not mandate a specific scoring scheme. It mandates the *process* and the *logic* of the process.

### Key Terminology

- **Harm:** physical injury or damage to health.
- **Hazard:** potential source of harm.
- **Hazardous situation:** circumstance in which a person is exposed to at least one hazard.
- **Hazardous event:** an event that can cause harm.
- **Risk:** the combination of the severity of a harm and the probability of its occurrence.
- **Residual risk:** risk remaining after protective measures have been taken.
- **Intended use:** use of the machine in accordance with the information provided in the instructions for use.
- **Reasonably foreseeable misuse:** use not intended by the designer but which can result from readily predictable human behaviour (for example, bypassing an interlock because it slows production).
- **Protective measure:** a measure intended to achieve risk reduction.
- **Safeguard:** a guard or protective device used as a protective measure.

### The Risk Assessment and Risk Reduction Process

The process is iterative. The designer assesses, reduces risk, and then re-assesses, because every protective measure can introduce new hazards or fail to reduce risk enough.

```mermaid
flowchart TD
    A["Determine limits of the machinery"] --> B["Identify hazards"]
    B --> C["Estimate risk for each hazardous situation"]
    C --> D["Evaluate risk"]
    D --> E{"Risk reduction required?"}
    E -- "No" --> F["Document and finish"]
    E -- "Yes" --> G["Step 1: Inherently safe design"]
    G --> H["Step 2: Safeguarding and complementary protective measures"]
    H --> I["Step 3: Information for use"]
    I --> J["Re-evaluate residual risk and check for new hazards"]
    J --> K{"Risk adequately reduced?"}
    K -- "Yes" --> F
    K -- "No" --> B
```

In practice the designer checks adequacy after each of the three steps rather than only at the end, and only moves to the next step when the preceding one has not achieved adequate risk reduction.

### Step A: Determine the Limits of the Machinery

Hazard identification is only meaningful against a defined scope. ISO 12100 requires the following limits to be specified:

| Limit | What to define | Robotics example |
| --- | --- | --- |
| Use limits | Intended use, reasonably foreseeable misuse, user types and their experience, operating modes, foreseeable tasks (set-up, teaching, production, cleaning, fault recovery, maintenance) | Pick-and-place cell used by trained operators, with changeover performed by technicians |
| Space limits | Range of movement, space for people interacting, interfaces to other equipment | Robot reach envelope, restricted space, pallet exchange area, conveyor interfaces |
| Time limits | Life limits of the machine or components, recommended service intervals | Gripper wear life, brake test interval, lubrication schedule |
| Other limits | Environmental conditions, cleanliness, material properties, energy supply | Weld spatter, coolant mist, ambient temperature, EMC environment |

**Reasonably foreseeable misuse** deserves explicit treatment. Examples include reaching over a guard to clear a jam, defeating a door switch with a magnet, entering the cell while the robot is "paused" rather than isolated, and operators trying to work faster than intended.

### Step B: Identify Hazards

The assessor systematically lists the hazards, hazardous situations, and hazardous events for **every life-cycle phase** (transport, assembly, installation, commissioning, use, de-commissioning) and every task. A common structure is a matrix of tasks against hazard categories. Annex B of the standard gives a catalogue of hazard types, including:

- Mechanical hazards (crushing, shearing, cutting, entanglement, drawing-in, impact, ejection of parts or fluids, stored energy, falling objects)
- Electrical hazards (contact with live parts, residual charge, arcing)
- Thermal hazards (hot surfaces, flames, radiation from heat sources)
- Noise and vibration
- Radiation (laser, ionising, electromagnetic)
- Hazards from materials and substances (dust, fumes, hazardous chemicals)
- Ergonomic hazards (posture, repetitive strain, inadequate lighting, human error)
- Slip, trip, and fall hazards
- Hazards associated with the environment (temperature, humidity, lightning)
- Combinations of hazards

**Robotics-specific hazard sources** to consider alongside Annex B:

- Unexpected start-up or motion (software fault, command from a networked master, release of a brake)
- Gravity-driven motion of axes when power or brake is lost
- End-effector hazards (sharp tools, dropped workpiece, loss of vacuum or gripper pressure, welding torch, laser head)
- Singularities and unpredicted high-speed joint motion
- Mobile manipulators and AMRs (moving base plus moving arm)
- Collaborative contact (transient and quasi-static contact forces and pressures)
- Failure of safety-related control functions
- Interaction between machines, including network-induced behaviour [Inference: increasingly relevant as cells are integrated with MES and fleet managers]

**Hazard identification matrix (illustrative):**

| Task | Mechanical | Electrical | Thermal | Ergonomic | Notes |
| --- | --- | --- | --- | --- | --- |
| Production run | X |  |  | X | Robot motion, repetitive loading |
| Teaching with pendant | X |  |  |  | Operator inside envelope, enabling device needed |
| Tool change | X |  | X | X | Hot tool, stored energy |
| Jam clearance | X | X |  | X | Frequent, high exposure |
| Maintenance | X | X | X |  | Lockout and stored energy |

### Step C: Risk Estimation

For each hazardous situation, risk is estimated from the severity of harm and the probability of its occurrence:

$$R = f(S, P), \qquad P = g(E, O, A)$$

where:

- $S$ is the **severity of harm**
- $E$ is the **exposure** of persons to the hazard
- $O$ is the **occurrence** of a hazardous event
- $A$ is the **possibility of avoiding or limiting** the harm

#### Severity of Harm

Consider the severity of injuries or health damage (slight, serious, death), and the extent of harm (one person or several people).

#### Probability of Occurrence of Harm

The standard breaks probability into three elements.

| Element | Factors to consider |
| --- | --- |
| Exposure of persons | Need to access the hazard zone (normal operation, correction of malfunction, maintenance), nature of access (manual feed, jam removal), time spent in the hazard zone, number of persons, frequency of access |
| Occurrence of a hazardous event | Reliability and other statistical data, accident history, health-damage history, risk comparison with similar machines |
| Possibility to avoid or limit harm | Who is exposed (skilled or unskilled), how fast the hazardous situation develops, awareness of risk, ability to avoid, practical experience |

#### Aspects Common to Estimation

- Persons exposed (operators, maintenance staff, visitors, bystanders)
- Type, frequency, and duration of exposure
- Human factors (stress, fatigue, ergonomics, competence)
- Reliability of safety functions
- Possibility to defeat or bypass protective measures
- Ability to maintain protective measures in their intended state
- Information for use

**Estimation methods** (described in ISO/TR 14121-2, a companion technical report) include risk matrices, risk graphs, numerical scoring, and hybrid approaches. The standard does not prescribe one. The chosen method must be documented, consistent, and traceable.

**Risk graph example.** ISO 13849-1 Annex A uses a risk graph to determine the **required Performance Level ($PL_r$)** of a safety function. Performance Level is the discrete level (a to e) that expresses the ability of a safety-related control function to perform under foreseeable conditions. The parameters are S1/S2 (slight or serious injury), F1/F2 (infrequent or frequent exposure), and P1/P2 (avoidance possible under specific conditions or scarcely possible).

| S | F | P | $PL_r$ |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

### Step D: Risk Evaluation

Risk evaluation decides whether risk reduction is required, based on the estimate. The standard poses this as a judgement against the question "is the risk tolerable or adequately reduced?" The process continues until **adequate risk reduction** is achieved, which requires that:

- All operating conditions and all intervention procedures have been taken into account.
- Hazards have been eliminated or risks reduced to the lowest practicable level.
- Newly introduced hazards have been considered and dealt with.
- Users are sufficiently informed and warned about residual risks.
- Protective measures are compatible with one another.
- Consequences for the working conditions of the operator have been considered.
- Protective measures do not adversely affect the machine's ability to perform its function.

An organisation may define acceptance criteria (for example, risk class "Low" is acceptable, "Medium" needs justification, "High" is never acceptable without further reduction). The criteria must be defined *before* scoring, not adjusted afterwards to make a result pass.

### Step E: Risk Reduction (The Three-Step Method)

Protective measures must follow a strict priority order. Lower steps cannot substitute for higher steps where a higher step is practicable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">

<title>Three-step risk reduction method (svg_diagram)</title>

<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Three-Step Method of Risk Reduction (svg_diagram)</text>

<rect x="40" y="50" width="520" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="300" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Step 1: Inherently safe design</text>

<text x="300" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Eliminate the hazard or reduce its source (geometry, force, energy, speed)</text>

<rect x="70" y="135" width="460" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="300" y="163" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Step 2: Safeguarding and complementary measures</text>

<text x="300" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Guards, interlocks, light curtains, e-stop, isolation, rescue means</text>

<rect x="100" y="220" width="400" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />

<text x="300" y="248" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Step 3: Information for use</text>

<text x="300" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Signs, signals, manuals, training, PPE guidance</text>

<line x1="610" y1="60" x2="610" y2="285" stroke="currentColor" stroke-width="2" marker-end="url(#arr2)" />

<text x="650" y="110" text-anchor="start" font-family="sans-serif" font-size="12" fill="currentColor">Highest</text>

<text x="650" y="126" text-anchor="start" font-family="sans-serif" font-size="12" fill="currentColor">priority</text>

<text x="650" y="260" text-anchor="start" font-family="sans-serif" font-size="12" fill="currentColor">Lowest</text>

<text x="650" y="276" text-anchor="start" font-family="sans-serif" font-size="12" fill="currentColor">priority</text>

<text x="300" y="318" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Residual risk remaining after all three steps must be documented</text>

</svg>

#### Step 1: Inherently Safe Design Measures

These measures eliminate hazards or reduce risk by choosing suitable design features. They are the most effective because they do not depend on human behaviour or on the reliability of a control system.

- Eliminate pinch points and shear points through geometry (gap larger than body part, or smaller than the finger).
- Limit force, mass, speed, kinetic energy, and pressure at the source (for example, low-power actuators, lightweight arm, rounded end-effector).
- Use fixed rather than movable arrangements where practicable.
- Use inherently safe energy sources (reduced voltage, low-pressure pneumatics).
- Apply ergonomic principles (reach distances, loading heights, visibility).
- Design control systems for correct behaviour on fault, avoiding hazardous states on loss of power or signal.
- Eliminate the need for access to the hazard zone (automatic feeding, remote jam clearing, reliable part presentation).

#### Step 2: Safeguarding and Complementary Protective Measures

When hazards cannot be eliminated by design, safeguards are applied.

| Category | Examples |
| --- | --- |
| Guards | Fixed guards, movable interlocked guards, adjustable guards |
| Protective devices | Light curtains and laser scanners, pressure-sensitive mats, two-hand controls, enabling devices, hold-to-run controls, safety-rated speed and position monitoring |
| Complementary measures | Emergency stop, means of escape and rescue of trapped persons, isolation and energy dissipation (lockout, tagout), ease of handling of heavy components, trapped-key systems |

Where a safeguard relies on a control system, the control function becomes a **safety function** whose integrity is specified with the Performance Level (ISO 13849-1) or the Safety Integrity Level (IEC 62061), as determined from the risk estimate.

#### Step 3: Information for Use

Information for use is the least effective measure, because it depends on user compliance. It does not replace Steps 1 and 2. It communicates the **residual risk** and includes:

- Signals and warning devices (beacons, sounders, status lamps)
- Markings and warning signs, floor markings for hazard zones
- Accompanying documents (instruction handbook, safety manual, maintenance schedule)
- Requirements for training, supervision, and personal protective equipment

**Example (robot cell, same hazard through three steps):**

| Hazard | Step 1 | Step 2 | Step 3 |
| --- | --- | --- | --- |
| Crushing of operator by robot arm in pallet area | Use a lower-payload, lower-speed robot with force limits, redesign the layout so the operator does not need to enter the envelope | Interlocked gate with safety-rated monitored stop, light curtain at pallet exchange, restricted workspace via safety-rated soft axis limiting | Floor markings, warning signs, training on the pallet exchange procedure |

### Worked Example: Palletising Cell

**System:** A six-axis robot palletises boxes from a conveyor onto pallets. Operators replace full pallets through a pallet-exchange opening protected by a light curtain. A maintenance door provides access to the robot cell.

**Limits:**

- Use: continuous production, operators are trained, foreseeable misuse includes leaning through the light curtain and clearing jams with the robot powered.
- Space: robot reach 2.2 m, operator access via one pallet opening and one maintenance door.
- Time: gripper cups inspected every 3 months, brake test per year.
- Other: dusty warehouse environment, ambient 5 °C to 40 °C.

**Risk register (illustrative scoring, see method below):**

| ID | Hazard | Task | Initial risk | Protective measures | Residual risk |
| --- | --- | --- | --- | --- | --- |
| H1 | Crushing between arm and fixture | Pallet exchange | High | Interlocked door, light curtain with muting limited to pallet presence, safe speed monitoring | Low |
| H2 | Pinch at conveyor in-running nip | Jam clearance | Medium | Fixed guard over nip, jam access via reach-limited opening | Low |
| H3 | Electric shock in control cabinet | Maintenance | Medium | Cabinet interlocked isolator, lockout points, IP2X finger-safe components | Medium (severity cannot be reduced, justify and inform) |
| H4 | Pneumatic exhaust noise | Production | Medium | Silencers on exhaust ports, low-noise valves | Low |

### Example: Risk Register Calculator

ISO 12100 does not prescribe numbers. This script demonstrates one transparent, auditable scoring scheme. The scale values, thresholds, and weighting are **illustrative organisation-specific choices**, not values defined by the standard. Real projects must define and justify their own method (for example, per ISO/TR 14121-2).

```python
from dataclasses import dataclass
from typing import Optional


@dataclass(frozen=True)
class Rating:
    severity: int    # 1 slight .. 4 death or permanent disability
    exposure: int    # 1 rare .. 3 frequent
    occurrence: int  # 1 unlikely .. 3 likely
    avoidance: int   # 1 easy to avoid .. 3 hard to avoid

    def probability_level(self) -> int:
        total = self.exposure + self.occurrence + self.avoidance
        if total <= 4:
            return 1
        if total <= 6:
            return 2
        if total == 7:
            return 3
        return 4

    def risk(self) -> int:
        return self.severity * self.probability_level()


def classify(risk: int) -> str:
    if risk <= 3:
        return "Low"
    if risk <= 8:
        return "Medium"
    return "High"


@dataclass
class Hazard:
    hid: str
    name: str
    initial: Rating
    residual: Optional[Rating] = None


HAZARDS = [
    Hazard("H1", "Crushing at pallet-change fixture",
           Rating(3, 3, 2, 2), Rating(3, 1, 1, 2)),
    Hazard("H2", "Pinch at conveyor in-running nip",
           Rating(2, 2, 2, 1), Rating(2, 1, 1, 1)),
    Hazard("H3", "Electric shock in control cabinet",
           Rating(4, 1, 1, 2), Rating(4, 1, 1, 1)),
    Hazard("H4", "Pneumatic exhaust noise",
           Rating(1, 3, 3, 2), Rating(1, 3, 2, 1)),
]


def main() -> None:
    print(f"{'ID':<4}{'Hazard':<40}{'Init':>4} {'Class':<8}{'Res':>3} {'Class'}")
    for h in HAZARDS:
        r0 = h.initial.risk()
        r1 = h.residual.risk() if h.residual else r0
        flag = "  <- review: further reduction or documented justification" \
            if classify(r1) != "Low" else ""
        print(f"{h.hid:<4}{h.name:<40}{r0:>4} {classify(r0):<8}{r1:>3} {classify(r1)}{flag}")


if __name__ == "__main__":
    main()
```

**Output (spacing approximate):**

```text
ID  Hazard                                  Init Class   Res Class
H1  Crushing at pallet-change fixture          9 High      3 Low
H2  Pinch at conveyor in-running nip           4 Medium    2 Low
H3  Electric shock in control cabinet          4 Medium    4 Medium  <- review: further reduction or documented justification
H4  Pneumatic exhaust noise                    4 Medium    2 Low
```

H3 illustrates a key aspect of the process. Severity (4) cannot be reduced by guarding, so the residual risk stays at Medium. The assessor must either find a further measure (for example, lower-voltage control design, finger-safe live parts) or document why the residual risk is acceptable and how it is communicated through information for use.

### Documentation Requirements

Clause 7 requires documentation of the risk assessment and risk reduction process. It should demonstrate the procedure followed and the results achieved:

- Machine description (specifications, limits, intended use, foreseeable misuse)
- Hazards, hazardous situations, and hazardous events identified
- Information on which the assessment was based (data, standards, accident records)
- Protective measures implemented to eliminate hazards or reduce risk
- Residual risks associated with the machinery
- Risk assessment method used and results of risk estimation and evaluation
- Objectives to be achieved by protective measures

**Structured record example:**

```yaml
risk_assessment:
  machine: Palletising robot cell RC-12
  standard_basis: [ISO 12100, ISO 10218-2, ISO 13849-1]
  revision: 1.3
  team: [design_engineer, safety_engineer, operations_rep, maintenance_tech]
  hazard_entry:
    id: H1
    life_cycle_phase: use
    task: pallet exchange
    hazard: crushing by robot arm
    persons_exposed: [operator]
    initial:
      severity: 3
      exposure: 3
      occurrence: 2
      avoidance: 2
      class: high
    measures:
      step1: [reduced payload robot selected, reach limited by layout]
      step2:
        - interlocked_gate: {ref: SF-003, pl_required: d}
        - light_curtain: {ref: SF-004, pl_required: d}
      step3: [floor marking, signage, training module TM-07]
    residual:
      class: low
      justification: access requires deliberate bypass, safeguards PL d
    verification: [FIT-021, RTM-004, stopping_distance_test_SD-002]
    validation_status: pending_commissioning
```

### Organisation and Timing

- **When:** begin during concept and early design, when changes are cheap. Repeat at design review, before release, after modification, and when new information appears (incident, near miss, change of use). A late-stage assessment tends to produce add-on guarding instead of design changes.
- **Who:** a competent, multidisciplinary team (design, controls, operations, maintenance, safety). Include people who actually perform tasks such as jam clearing, because their knowledge exposes foreseeable misuse.
- **Verification vs validation:** verification confirms each measure was implemented as specified (for example, response time test, stopping distance measurement). Validation confirms the measures actually achieve the intended risk reduction in the real installation, including foreseeable misuse scenarios.
- **Modifications:** any change to hardware, software, layout, tooling, speed, payload, or operating mode may invalidate the assessment and triggers re-assessment.

### Regulatory Context

- **EU Machinery Directive 2006/42/EC:** Annex I requires the manufacturer to perform a risk assessment and to design and construct the machine accordingly. Compliance with harmonised standards such as EN ISO 12100 gives a presumption of conformity with the corresponding essential requirements.
- **EU Machinery Regulation (EU) 2023/1230:** replaces the Directive, with application scheduled from 20 January 2027. It keeps the risk assessment obligation and adds provisions for software, AI-related self-evolving behaviour, and cybersecurity aspects relevant to safety. Check the current official text and harmonised standards list for transitional details.
- **United States:** there is no single federal machinery risk assessment statute equivalent to the EU Directive, but ANSI B11.0 (risk assessment and risk reduction for machines) and ANSI/RIA R15.06 (adoption of ISO 10218 for industrial robots) apply the same approach, and OSHA expects hazard identification under general duty obligations.
- **Industrial robots:** ISO 10218-1 and ISO 10218-2 require a risk assessment based on ISO 12100 for the robot system. The 2025 editions reportedly incorporate the collaborative operation requirements formerly in ISO/TS 15066 [Unverified: confirm against the current publication and any national adoption status].

### Relationship to Functional Safety Standards

ISO 12100 identifies *what* needs protecting and *how much risk reduction* is needed. Functional safety standards then specify *how well the control system must perform* those protective functions.

```mermaid
flowchart LR
    A["ISO 12100 risk assessment"] --> B["Identify hazards and risk reduction needed"]
    B --> C["Define safety functions"]
    C --> D["Determine required PLr or SIL"]
    D --> E["Design and verify per ISO 13849-1 or IEC 62061"]
    E --> F["Validate against risk assessment"]
    F --> A
```

The required integrity of each safety function (for example, $PL_r$ = d) is *derived from* the risk estimate. The risk assessment is not complete until the final implementation is validated against it.

### Common Pitfalls

- Treating the risk assessment as a one-time paperwork exercise at the end of the project.
- Ignoring non-production tasks (set-up, teaching, cleaning, fault recovery, maintenance), where a large share of machinery accidents occur.
- Skipping reasonably foreseeable misuse, and assuming operators will always follow procedures.
- Using Step 3 (warnings and training) as a substitute for Steps 1 and 2.
- Scoring risk after deciding on the protective measure, so the numbers merely justify the existing design.
- Letting the safeguard introduce new hazards (for example, a guard that blocks visibility and encourages bypassing, or an enclosure that creates a trapping space).
- Failing to document residual risk, or failing to pass residual risk information to the user.
- Not repeating the assessment after modification, software update, or change of intended use.
- Equating "complies with a Type C standard" with "risk assessment complete", when the application may fall outside the standard's assumptions.
- Using inconsistent or undocumented scoring scales so that results cannot be reproduced.

**Key Points**

- ISO 12100 is the Type A foundation for machinery safety. It defines the iterative process, not a specific numerical method.
- The process is: determine limits, identify hazards, estimate risk, evaluate risk, reduce risk, and repeat until risk is adequately reduced.
- Risk is a combination of severity of harm and probability of occurrence. Probability combines exposure, occurrence of a hazardous event, and the possibility of avoidance.
- Risk reduction follows a strict priority: inherently safe design, then safeguarding and complementary measures, then information for use.
- Reasonably foreseeable misuse and all life-cycle phases and tasks must be included.
- The risk assessment drives safety function requirements (PL or SIL) and must be validated against the final system.
- Documentation of method, assumptions, measures, and residual risk is required.

**Conclusion**

ISO 12100 gives robotics and automation engineers a rigorous, repeatable way to move from "what could go wrong?" to "what protective measures are justified, and are they enough?" Its value lies in the discipline of the process: defined limits, comprehensive hazard identification across tasks and life-cycle phases, transparent estimation, a strict hierarchy of measures, and documented residual risk. The output is not just a report. It is the specification that drives guarding decisions, safety function requirements, verification and validation plans, and user information.

**Related Topics**

- ISO/TR 14121-2: practical guidance and methods for risk assessment (matrices, risk graphs, scoring)
- ISO 13849-1 and IEC 62061: deriving PL and SIL requirements for safety-related control functions
- ISO 10218-1/-2 and collaborative robot safety (power and force limiting, speed and separation monitoring, hand guiding, safety-rated monitored stop)
- ISO 13855 and ISO 13857: positioning of protective equipment, safety distances, and reach-over/reach-through distances
- ISO 14119, ISO 14120, and ISO 13850: interlocking devices, guards, and emergency stop
- IEC 61508 and sector functional safety standards
- Lockout/tagout and energy isolation procedures (ISO 14118 for prevention of unexpected start-up)
- Safety of mobile manipulators and AMRs (ISO 3691-4, ISO 13482)
- Verification and validation of safety functions (stopping distance, response time, fault injection)
- EU Machinery Regulation 2023/1230 and the interaction of safety with cybersecurity (IEC 62443)