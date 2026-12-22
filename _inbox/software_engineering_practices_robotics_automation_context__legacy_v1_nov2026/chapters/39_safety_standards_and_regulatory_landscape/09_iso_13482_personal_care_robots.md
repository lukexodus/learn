## ISO 13482 Personal Care Robots

ISO 13482 is the international product-safety standard for robots that operate close to ordinary people in daily life, such as home assistants, wearable assist devices and passenger-carrying vehicles. It is a Type-C (product-specific) safety standard. It adapts the generic machinery risk-assessment approach to robots that share space with untrained users, including children, older adults and people with disabilities. The formal title of the 2014 edition is *Robots and robotic devices — Safety requirements for personal care robots*, and it is maintained by ISO/TC 299 (Robotics).

### Purpose and Design Philosophy

Industrial robot standards assume trained operators, fenced cells and controlled environments. Personal care robots break all three assumptions:

- **Users are untrained and varied.** They include children, frail adults, people with cognitive or physical impairments, and bystanders.
- **Environments are unstructured.** Homes and care facilities contain stairs, thresholds, pets, clutter and fragile objects.
- **Physical contact is intended, not accidental.** Wearable and assist robots must touch and move the user's body.

ISO 13482 responds with three principles:

1. Identify hazards by robot type, user group and task.
2. Reduce risk in a fixed priority order: inherently safe design first, then protective measures, then information for use.
3. Prove the result through verification and validation.

**Key Points**

- ISO 13482 is a Type-C standard, so it takes precedence over general machinery standards for robots in its scope, where the two differ.
- It does not prescribe one technical solution. It requires a documented risk assessment and specific safety-function performance levels.
- It treats safe physical contact between robot and human as a design goal.

### Document Status and Lifecycle

| Item | Detail |
| --- | --- |
| Current published edition | ISO 13482:2014 (Edition 1, February 2014) |
| Responsible committee | ISO/TC 299 (Robotics), ICS 25.040.30 |
| Review history | Last reviewed and confirmed in 2020, so the 2014 edition remained current at that point. |
| Next edition | Edition 2, titled "Robotics — Safety requirements for service robots" [iso](https://www.iso.org/es/contents/data/standard/05/38/53820.html) |

- Edition 2 was listed at Final Draft (FDIS) stage, in formal approval, and is intended to replace the 2014 edition. Its scope widens from personal care robots to service robots in both personal and professional/commercial applications, and it adds functional-safety information. [iso](https://www.iso.org/standard/83498.html)[iso](https://committee.iso.org/standard/83498.html)
- A May 2026 IEEE Spectrum interview reported that the revision addresses hazard identification, risk assessment and use scenarios. The interviewee criticized it for not setting limits, test methods or enforcement mechanisms for human-robot collaboration. [roboticscenter](https://www.roboticscenter.ai/news/digest/2026-05-19-home-robot-safety-is-all-about-relationships/)
- Standards status changes over time. Confirm on the ISO catalogue whether Edition 2 has been published before relying on either edition for a new project. This document describes the 2014 edition as the baseline and flags revision-related points separately.

### Scope

#### Covered Robot Types

The 2014 edition addresses three types: mobile servant robots, physical assistant robots and person carrier robots. It applies to earthbound robots used for personal care tasks that improve users' quality of life, whatever their age or capability. [iso](https://www.iso.org/standard/53820.html?browse=tc)

| Type | Role (paraphrased) | Typical examples |
| --- | --- | --- |
| Mobile servant robot | Travels autonomously or semi-autonomously to serve people, for example by fetching or handing over objects or exchanging information | Home assistant robots, hospital/care-home delivery robots, telepresence robots |
| Physical assistant robot | Physically supports or augments a user's capabilities, in wearable or non-wearable form | Non-medical exoskeletons, walking-assist devices, lifting-assist wearables |
| Person carrier robot | Transports a person to a destination | Autonomous personal mobility platforms, self-balancing or wheeled passenger carriers |

#### Explicit Exclusions

The 2014 edition does not apply to robots that travel faster than 20 km/h, robot toys, waterborne or flying robots, industrial robots (covered by ISO 10218), robots that are medical devices, or military and public-force robots. It also does not apply to robots manufactured before its publication date. [iso](https://www.iso.org/standard/53820.html?browse=tc)

Robots that fall outside the standard usually follow another framework:

| Robot category | Typical governing framework |
| --- | --- |
| Industrial manipulators | ISO 10218-1/-2, ISO/TS 15066 for collaborative operation |
| Medical/rehabilitation robots | Medical device regulation, IEC 80601-2-78 for rehabilitation robots |
| Household appliance robots (vacuum, lawn mower) | IEC 60335 series (the applicable part varies by appliance) |
| Industrial driverless vehicles | ISO 3691-4 |

[Inference] Boundary cases, such as a wearable device that is partly therapeutic, may need a documented classification rationale. Regulators and notified bodies can disagree about whether a product is a "medical device" or a "personal care robot."

#### Hazard Scope

The scope is limited primarily to hazards to humans. Where appropriate, it also covers domestic animals and property (safety-related objects) when the robot is correctly installed and maintained. Several protective measures apply to all three types, so some requirements overlap.

### Normative Context

Machinery safety standards follow a three-tier hierarchy:

- **Type A (basic):** generic design principles. ISO 12100 defines the iterative risk assessment and the three-step risk-reduction method (inherently safe design, safeguarding, information for use).
- **Type B (group):** requirements for a safety aspect or safeguard type. For example, ISO 13849-1 defines Performance Levels (PL a to e) for safety-related control parts.
- **Type C (product):** requirements for one machine family, such as ISO 13482 or ISO 10218.

```mermaid
flowchart TD
    A["Type A: ISO 12100<br/>Risk assessment and reduction principles"] --> B1["Type B1: ISO 13849-1 / IEC 62061<br/>Functional safety of control systems"]
    A --> B2["Type B2: IEC 60204-1, ISO 13850, ISO 13855<br/>Electrical safety, e-stop, safeguard positioning"]
    B1 --> C["Type C: ISO 13482<br/>Personal care robots"]
    B2 --> C
    C --> D1["ISO 23482-1<br/>Safety-related test methods"]
    C --> D2["ISO/TR 23482-2<br/>Application guidelines"]
    C --> E["Product-level compliance<br/>Risk file, V&V reports, user information"]
```

Related documents that supplement ISO 13482:

- **ISO 8373:** robotics vocabulary, including the definition of a service robot.
- **ISO 23482-1:** a companion document describing test methods for selected safety requirements.
- **ISO/TR 23482-2:** a technical report with application guidance.
- **ISO 13857, IEC 60204-1:** safety distances and electrical equipment of machines.

### Structure of the Standard

The 2014 edition has the following high-level structure (page and clause numbers vary by edition and copy):

| Part | Content |
| --- | --- |
| Clauses 1–3 | Scope, normative references, terms and definitions |
| Clause 4 | Risk assessment |
| Clause 5 | Safety requirements and protective measures, grouped by hazard (for example, hazards from lack of human awareness of the robot) |
| Clause 6 | Verification and validation |
| Clause 7 | Information for use |
| Annexes | A (list of significant hazards), B (examples of operational spaces), C (example of a safeguarded space), D (examples of functional tasks) and E (examples of markings) [din](https://www.din.de/de/mitwirken/normenausschuesse/nam/veroeffentlichungen/wdc-beuth:din21:201686627/toc-2100451/download) |

[Unverified] Exact sub-clause numbering within Clause 5 should be confirmed against the licensed text.

### Risk Assessment Methodology

#### Process

ISO 13482 follows the ISO 12100 iterative approach. Each step produces a documented artifact:

```mermaid
flowchart TD
    S1["1. Define intended use and reasonably foreseeable misuse"] --> S2["2. Define user groups, operational spaces, and tasks"]
    S2 --> S3["3. Identify hazards - Annex A catalogue + project-specific"]
    S3 --> S4["4. Estimate risk - severity x probability"]
    S4 --> S5{"5. Risk acceptable?"}
    S5 -- "No" --> S6["6. Reduce risk: design, then protective measures, then information"]
    S6 --> S3
    S5 -- "Yes" --> S7["7. Verify and validate measures"]
    S7 --> S8["8. Document residual risk and information for use"]
```

#### Inputs to Define

1. **Robot type and tasks.** Annex D gives example functional tasks, such as carrying objects, assisting a person to stand, and moving through a home.
2. **Operational space.** Annex B gives examples of the spaces where the robot works. Define the *restricted space* (where the robot can reach or move) and any *safeguarded space* (monitored by protective devices).
3. **User groups.** Include trained and untrained users, children, older adults, people with sensory or cognitive impairments, bystanders and pets.
4. **Foreseeable misuse.** Examples are climbing on the robot, blocking sensors, disabling safety features, and overloading a carrier.

#### Risk Estimation

A common semi-quantitative scheme expresses risk as:

$$R = S \times P$$

where $S$ is the severity of harm and $P$ is the probability of harm. Probability combines exposure, probability of the hazardous event and possibility of avoidance. ISO 13482 does not mandate a particular scoring matrix. The manufacturer defines and justifies one.

**Example**

A hazard register entry for a mobile servant robot:

```yaml
- id: HZ-007
  hazard: "Tip-over of robot while carrying a load across a door threshold"
  annex_a_group: "Mechanical - instability"
  tasks: ["fetch_and_carry"]
  users: ["elderly_adult", "child", "caregiver"]
  situation: "Robot crosses a 20 mm threshold at full speed with 3 kg payload on upper tray"
  severity: 3          # 1 minor ... 4 fatal/irreversible (project-defined scale)
  probability: 3       # 1 remote ... 5 frequent (project-defined scale)
  risk_initial: 9
  measures:
    - type: inherent_design
      detail: "Lower center of gravity: payload tray limited to 0.45 m height"
    - type: protective
      detail: "Speed limited to 0.3 m/s when threshold detected; tilt sensor triggers protective stop"
    - type: information
      detail: "Manual states max payload and tray height; label on tray"
  severity_after: 3
  probability_after: 1
  risk_residual: 3
  verification: ["VT-014 tilt-stop test", "VT-021 threshold crossing test"]
  status: "closed"
```

### Hazard Catalogue

Annex A lists significant hazards for personal care robots. The table below groups them by theme, with typical mitigations. It is a working summary, not a substitute for the annex.

| Hazard group | Examples | Typical mitigations |
| --- | --- | --- |
| Mechanical: crushing, shearing, entrapment | Pinch points in joints, wheels, wearable linkages | Gap limits, covers, compliant joints, force limiting |
| Mechanical: impact | Robot collides with a person | Speed limits, soft or padded surfaces, collision detection, protective stop |
| Mechanical: instability | Tip-over on slopes, thresholds or during acceleration | Low CoG, wide wheelbase, tilt monitoring, speed limits |
| Hazardous motion | Unexpected start, runaway motion | Safe start-up, safe stop, redundant monitoring |
| Electrical | Contact with live parts, insulation failure | Enclosures, protective extra-low voltage, IEC 60204-1 principles |
| Battery and charging | Overheating, fire, charge-time faults | Certified cells and chargers, thermal cutoffs, safe docking |
| Thermal | Hot surfaces, heated parts in contact with skin | Surface temperature limits, thermal sensors |
| Noise and vibration | Loud motors, wearable vibration | Emission limits, damping |
| Radiation | Lasers in sensors, wireless emission | Laser class limits (IEC 60825-1), RF compliance |
| Ergonomics | Poor fit of wearable devices, awkward interfaces | Adjustable fit, clear controls |
| Environment | Stairs, drops, water, dust, pets | Cliff sensors, ingress protection, obstacle detection |
| Incorrect autonomous decisions | Misperception, wrong plan, wrong user-intent estimation | Independent safety layer, conservative defaults, sensor fusion checks |
| Lack of human awareness | People do not notice the robot's state or intent | Lights, sounds, markings, predictable motion |
| Contact with the human body (physical assistants) | Overextension of joints, excessive force on limbs | Joint range limits, torque limits, speed limits, user override |

The standard itself notes that no exhaustive, internationally recognized data for pain or injury limits from collisions existed at the time of publication. Manufacturers must therefore justify their own force, pressure and speed limits, usually from published biomechanical studies and their own measurements. For collaborative industrial robots, ISO/TS 15066 gives body-region contact limits, but their direct transfer to home settings and vulnerable users is not established [Inference]. [iso](https://www.iso.org/ru/standard/53820.html)

### Safety Requirements and Protective Measures

#### Step 1: Inherently Safe Design

Eliminate or reduce hazards through the robot's design, before adding sensors or software:

- **Geometry:** rounded edges, no exposed pinch points, safe gap sizes between moving parts.
- **Energy limits:** low-power actuators, compliant or backdrivable joints, mass limits for moving parts.
- **Stability:** wide base, low center of gravity.
- **Materials:** soft covers, flame-retardant plastics, non-toxic surfaces.

#### Step 2: Protective Measures and Safety-Related Control

Safety-related control functions need a defined reliability. ISO 13849-1 expresses it as a Performance Level (PL):

| PL | Average probability of dangerous failure per hour |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

ISO 13482 assigns a required PL to each safety-related control function. PL d with a Category 3 architecture (single-fault tolerance with fault detection where practicable) is the typical requirement for the core functions, while a few lower-risk functions need less.

| Safety function | Illustrative required PL |
| --- | --- |
| Emergency stop | d |
| Protective stop | d |
| Limits to workspace or forbidden-zone avoidance | d |
| Safety-related speed control | d |
| Safety-related force control | d |
| Hazardous collision avoidance | d |
| Stability control | d |
| Battery charge protection | b |
| Singularity protection (for manipulators) | b |

[Unverified] The exact PL values per function should be checked against the table in the licensed standard. The standard allows deviations only where the risk assessment supports them.

#### Emergency Stop and Protective Stop

- **Emergency stop** is a manually triggered function that takes priority over all other functions. IEC 60204-1 defines stop categories 0 (immediate power removal), 1 (controlled stop, then power removal) and 2 (controlled stop with power maintained).
- **Protective stop** is a safeguarding stop triggered automatically or by a protective device, for example when a person enters a safeguarded space. It can be resumed after the cause is cleared.
- Wearable physical assistants need a design where stopping does not leave the user in a dangerous posture. A sudden power cut can drop the user's limb or cause a fall, so a controlled, supported stop is often safer [Inference].

#### Speed, Force and Safe Stopping

For mobile robots, the maximum safe speed depends on how quickly the robot can stop. A simple model for stopping distance is:

$$d_{stop} = v \cdot t_r + \frac{v^2}{2a} + d_{margin}$$

where $v$ is the initial speed, $t_r$ is the total response time (sensing, processing and actuator reaction), $a$ is the achievable braking deceleration and $d_{margin}$ is a safety margin. For a given clearance $c$ to an obstacle, the maximum permitted speed is the positive root of:

$$\frac{1}{2a}v^2 + t_r v - (c - d_{margin}) = 0$$

This is an engineering model, not a formula mandated by the standard. Real deceleration varies with floor friction, payload and battery state, so verify it by measurement.

#### Stability

A robot tips sideways on a slope when the slope angle reaches:

$$\theta_{tip} = \arctan\left(\frac{d}{h}\right)$$

where $d$ is the horizontal distance from the center of gravity to the tipping edge (half the track width for symmetric wheels) and $h$ is the CoG height. During turns, the tipping condition depends on lateral acceleration $v^2/r$:

$$\frac{v^2}{r\,g} < \frac{d}{h}$$

**Example**

A robot with a 0.5 m track ($d = 0.25$ m) and CoG height $h = 0.6$ m:

- Static tipping angle: $\arctan(0.25/0.6) \approx 22.6°$.
- Turning at radius $r = 1.0$ m: $v < \sqrt{(d/h)\,g\,r} \approx \sqrt{0.4167 \times 9.81 \times 1.0} \approx 2.0$ m/s.

These values are theoretical limits. Add a safety factor, and account for payload shifts, uneven floors and acceleration or braking forces.

#### Obstacle, Cliff and Person Detection

- Use redundant, diverse sensing (for example LiDAR plus bumpers or time-of-flight sensors) for safety-related detection.
- Cliff and stair detection protects against falls. Stairs are a leading home-environment hazard.
- Detection of people, as opposed to generic obstacles, supports reduced speed near humans [Inference: typical practice, not a universal requirement].

#### Autonomy-Related Hazards

The standard includes hazards from incorrect autonomous decisions and actions. Practical patterns:

- **Independent safety layer.** Keep a small, verifiable safety controller separate from perception and planning software. The planner can request motion, and the safety layer can veto it.
- **Conservative fallback behavior.** On sensor loss or low confidence, reduce speed or stop.
- **Bounded actuation.** Hardware or firmware limits on speed, torque and range, independent of high-level software.
- **Learning-based components.** [Inference] The 2014 text predates modern machine-learning perception. Treat ML outputs as untrusted inputs to a deterministic safety layer, and confirm how Edition 2 treats this.

#### Human Awareness of the Robot

Annex E gives examples of markings. Beyond labels, the robot should communicate its state and intent:

- Light and sound indicators for moving, charging and fault states.
- Predictable, legible motion paths.
- Clear markings for hot surfaces, pinch zones and maximum payload.

#### Type-Specific Considerations

| Type | Additional focus areas |
| --- | --- |
| Mobile servant | Stability under payload, speed near people, stairs and thresholds, docking and charging safety, handling of objects handed to users |
| Physical assistant | Joint range of motion limits, torque and speed limits at the user interface, fit and adjustment, safe behavior on power loss, user-initiated release |
| Person carrier | Occupant restraint, braking, slope handling, speed limits, safe entry and exit, obstacle detection in the path |

### Safeguarded Space Concept (Mobile Robots)

Mobile robots can implement graduated protective zones. The speed limit decreases as a person or obstacle gets closer, and motion stops inside a minimum distance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 470" width="640" height="470" role="img">
<title>Speed-Dependent Protective Zones (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Speed-Dependent Protective Zones (svg_diagram)</text>
<circle cx="320" cy="240" r="170" fill="#f2c94c" fill-opacity="0.18" stroke="#c9a227" stroke-width="2" />
<circle cx="320" cy="240" r="115" fill="#f2994a" fill-opacity="0.22" stroke="#d9772b" stroke-width="2" />
<circle cx="320" cy="240" r="60" fill="#eb5757" fill-opacity="0.30" stroke="#c0392b" stroke-width="2" />
<text x="320" y="86" text-anchor="middle" font-size="13" fill="currentColor">Zone 3: warning, full speed allowed, signals active</text>
<text x="320" y="141" text-anchor="middle" font-size="13" fill="currentColor">Zone 2: reduced speed</text>
<text x="320" y="196" text-anchor="middle" font-size="13" fill="currentColor">Zone 1: protective stop</text>
<rect x="298" y="228" width="44" height="26" rx="5" fill="#4f6bed" stroke="#2b3f9e" stroke-width="2" />
<line x1="344" y1="241" x2="400" y2="241" stroke="currentColor" stroke-width="2" marker-end="url(#arrow)" />
<text x="404" y="245" font-size="12" fill="currentColor">heading</text>
<text x="320" y="436" text-anchor="middle" font-size="12" fill="currentColor">Zone radii derive from d_stop = v*t_r + v^2/(2a) + d_margin at each speed limit</text>
<text x="320" y="454" text-anchor="middle" font-size="12" fill="currentColor">Illustrative only: radii and speeds are set by the project risk assessment</text>
</svg>

### Safety Control Architecture

A typical separation between application software and the safety function:

```mermaid
flowchart LR
    subgraph APP["Application layer - not safety-rated"]
        P["Perception"] --> PL["Planner"]
        PL --> CMD["Velocity command"]
    end
    subgraph SAFE["Safety layer - target PL d, Category 3"]
        SENS["Safety sensors - 2 channels"] --> SC["Dual-channel safety controller"]
        ES["Emergency stop"] --> SC
        CMD --> SC
        SC --> LIM["Speed and force limiting"]
        SC --> STO["Safe torque off / brake"]
    end
    LIM --> DRV["Motor drives"]
    STO --> DRV
    DRV --> M["Motors and brakes"]
    SC --> IND["State indicators: lights and sound"]
```

Design notes:

- Only the safety layer needs to meet the required PL. Keeping it small makes validation tractable.
- The application layer can only request a command. The safety layer clamps it to the currently permitted speed.
- Use two independent channels with cross-monitoring for Category 3 behavior. Common-cause failures need explicit analysis.

### Illustrative Implementation: Speed Limiter Logic

The Python sketch below shows the *logic* of a distance-based speed limiter. A real implementation of a PL d function must run on certified safety hardware or a safety-rated controller with a verified development process. Behavior on real systems depends on sensor latency, floor conditions and platform dynamics.

```python
import math
from dataclasses import dataclass
from enum import Enum


class SafetyState(Enum):
    NORMAL = "NORMAL"
    REDUCED = "REDUCED"
    PROTECTIVE_STOP = "PROTECTIVE_STOP"


@dataclass(frozen=True)
class StopModel:
    v_max: float       # m/s, absolute speed ceiling
    a_brake: float     # m/s^2, guaranteed braking deceleration (positive)
    t_response: float  # s, sensing + processing + actuation latency
    margin: float      # m, additional safety margin

    def stopping_distance(self, v: float) -> float:
        return v * self.t_response + (v * v) / (2.0 * self.a_brake) + self.margin

    def max_safe_speed(self, clearance: float) -> float:
        """Largest speed whose stopping distance fits within the clearance."""
        usable = clearance - self.margin
        if usable <= 0.0:
            return 0.0
        a = 1.0 / (2.0 * self.a_brake)
        b = self.t_response
        v = (-b + math.sqrt(b * b + 4.0 * a * usable)) / (2.0 * a)
        return min(v, self.v_max)


def evaluate(model: StopModel, min_clearance: float) -> tuple[SafetyState, float]:
    """Map the nearest obstacle distance to a safety state and speed limit."""
    limit = model.max_safe_speed(min_clearance)
    if limit <= 0.0:
        return SafetyState.PROTECTIVE_STOP, 0.0
    if limit < model.v_max:
        return SafetyState.REDUCED, limit
    return SafetyState.NORMAL, limit


if __name__ == "__main__":
    model = StopModel(v_max=1.0, a_brake=0.8, t_response=0.25, margin=0.15)
    for clearance in (2.0, 1.0, 0.5, 0.2, 0.1):
        state, limit = evaluate(model, clearance)
        print(f"clearance={clearance:4.1f} m -> {state.value:<16} v_limit={limit:.3f} m/s")
```

**Output**

```text
clearance= 2.0 m -> NORMAL           v_limit=1.000 m/s
clearance= 1.0 m -> REDUCED          v_limit=0.983 m/s
clearance= 0.5 m -> REDUCED          v_limit=0.575 m/s
clearance= 0.2 m -> REDUCED          v_limit=0.146 m/s
clearance= 0.1 m -> PROTECTIVE_STOP  v_limit=0.000 m/s
```

**Key Points**

- The speed limit is derived from the stopping model rather than hard-coded zone thresholds, which keeps it consistent with the physical braking capability.
- `a_brake` must be a conservative, measured value. Over-estimating it produces an unsafe speed limit.
- `t_response` must include worst-case sensor and communication latency.
- Margin and deceleration assumptions must be validated for each floor type, payload and battery condition.

### Verification and Validation

Verification checks that each requirement is met. Validation checks that the measures actually reduce the identified risk in realistic use. Typical methods:

| Method | Applied to |
| --- | --- |
| Inspection and design review | Geometry, guarding, markings, documentation |
| Measurement | Speed, force, pressure, surface temperature, noise, stopping distance |
| Functional testing | Emergency stop, protective stop, obstacle detection, cliff detection, restart behavior |
| Stability testing | Slopes, thresholds, payload positions, turning |
| Fault injection and analysis | Sensor loss, channel failure, power loss; PL calculation inputs (MTTFd, diagnostic coverage) |
| User testing | Intended user groups in representative environments |

A traceability matrix links hazards, measures and tests:

| Hazard ID | Requirement / measure | Verification | Result |
| --- | --- | --- | --- |
| HZ-001 | Emergency stop reachable and effective within the stated stop time | Functional test with stop-time measurement | Pass/Fail with recorded data |
| HZ-007 | Tilt sensor triggers protective stop before tip-over | Ramp and threshold tests at max payload | Pass/Fail with recorded data |
| HZ-012 | Cliff sensor prevents stair fall | Stair-edge approach tests at max speed | Pass/Fail with recorded data |
| HZ-019 | Contact force limited to the justified threshold | Force-gauge measurement at defined body-region locations | Pass/Fail with recorded data |

ISO 23482-1 provides test-method descriptions for selected requirements, which supports repeatable results and comparison between laboratories.

### Information for Use

The manufacturer must give users the information needed to operate the robot safely and understand residual risks:

- Intended use, user groups and prohibited uses.
- Operating environment limits (slopes, floor types, temperature, wet areas).
- Setup, charging, maintenance and cleaning procedures.
- Warnings for residual risks, with markings on the robot where appropriate.
- Guidance on emergency stop, fault conditions and safe shutdown.
- Training information for caregivers or institutional users where relevant.

Information for use is the last and weakest tier of risk reduction. It should never replace design or protective measures where those are practical.

### Conformity Assessment and Regulatory Context

ISO 13482 is a voluntary standard. It becomes relevant to legal compliance only through the regulatory framework of each market:

| Market | Relevant framework (verify current status) |
| --- | --- |
| European Union | Machinery Directive 2006/42/EC, replaced by Machinery Regulation (EU) 2023/1230 with application from January 2027; also Low Voltage, EMC and Radio Equipment legislation, the General Product Safety Regulation for consumer products, and the AI Act for AI-enabled products |
| United States | No single federal robot-specific safety law. Consumer product rules, and voluntary standards such as UL 3300 for service and consumer robots |
| Japan, Korea | National robot-safety programs and certification schemes, often aligned with ISO 13482 |

[Unverified] Regulatory dates, harmonized-standard listings and the interaction between the AI Act and robot standards change over time. Check current official sources before making compliance decisions.

Manufacturers often seek third-party certification against ISO 13482 from accredited testing bodies. This is useful evidence for customers and regulators, but it is not automatically a legal conformity declaration.

### Compliance Workflow for Developers

```mermaid
flowchart TD
    A["Define product scope and classify robot type"] --> B["Check scope: ISO 13482 vs medical vs appliance vs industrial"]
    B --> C["Build hazard register from Annex A + project hazards"]
    C --> D["Derive safety requirements and safety functions"]
    D --> E["Allocate PL and architecture, design safety layer"]
    E --> F["Implement and integrate"]
    F --> G["Verify: measurements and functional tests"]
    G --> H["Validate with intended user groups"]
    H --> I["Compile technical file and information for use"]
    I --> J["Optional third-party assessment"]
    J --> K["Post-market monitoring and risk file updates"]
    K --> C
```

**Practical Checklist**

1. Document robot classification and the rationale for being inside or outside the scope.
2. Identify all user groups, including the most vulnerable foreseeable ones.
3. Build a hazard register using the Annex A catalogue as a minimum.
4. State the risk-scoring method and acceptance criteria before scoring.
5. Keep safety functions small, separate from application software and traceable to hazards.
6. Calculate the PL for each safety function with documented MTTFd, diagnostic coverage and common-cause assumptions.
7. Measure stopping distance, speed, force and stability on the real product.
8. Re-run the risk assessment whenever hardware, software or intended use changes.

### Common Pitfalls

- **Treating ISO 13482 as an industrial robot standard.** Fences and trained operators are not available, so safety must come from design and sensing.
- **Relying on software-only safety.** Perception or planning software that is not safety-rated cannot be the only protection against a serious hazard.
- **Optimistic braking assumptions.** Datasheet deceleration rarely matches worst-case floor, payload and battery conditions.
- **Ignoring foreseeable misuse.** Children climbing on robots and pets in the path are predictable.
- **Skipping wearable-specific stop analysis.** For a wearable device, the safest stop state may be a supported posture, not zero torque.
- **Treating certification as a one-time event.** Firmware updates and new features can invalidate earlier verification.

**Conclusion**

ISO 13482 provides the framework for demonstrating that robots working in people's homes and care settings are safe by design. Its core value is the combination of a hazard-driven risk assessment, required reliability of safety-related control functions, and evidence from verification and validation. The 2014 edition is the established baseline, and the service-robot revision widens its scope. Teams should plan safety architecture around the underlying principles, which are robust, independent safety functions, conservative physical limits and documented evidence, so that they carry over to the revised edition.

**Related Topics**

- ISO 12100 risk assessment and the three-step risk-reduction method
- ISO 13849-1 Performance Level calculation (MTTFd, diagnostic coverage, categories)
- IEC 61508 and IEC 62061 functional safety
- ISO 10218 and ISO/TS 15066 for industrial and collaborative robots
- ISO 23482-1 test methods and ISO/TR 23482-2 application guidance
- ISO 18646 performance criteria for mobile robots
- IEC 60335 series for household appliance robots
- Machinery Regulation (EU) 2023/1230 and the EU AI Act for robotics
- Biomechanical injury and pain thresholds for human-robot contact
- Safety assurance for machine-learning-based perception in robots