## Risk Assessment for AMR Deployment


**Risk assessment** for Autonomous Mobile Robot (AMR) deployment is the structured, documented process of identifying hazards associated with an AMR and its operating environment, estimating and evaluating the resulting risks, and deciding which risk-reduction measures are required and whether the residual risk is acceptable. It is the *root activity* of the safety lifecycle: every safety function, required Performance Level ($PL_r$) or Safety Integrity Level (SIL), protective field, speed limit, and operating procedure should be traceable to a hazard identified and evaluated here. Risk assessment is not a one-time paperwork exercise; it is an iterative activity performed at design, site integration, commissioning, and after every relevant change.

### 1. Foundations and Terminology

**Key Points**

- **Harm:** Physical injury or damage to the health of people, or damage to property or the environment.
- **Hazard:** A potential source of harm (for example, a moving vehicle mass, a lifted load, a crushing gap between vehicle and rack).
- **Hazardous situation:** A circumstance in which a person is exposed to at least one hazard.
- **Hazardous event:** An event that can cause harm (for example, a person enters the vehicle path while the AMR travels at speed).
- **Risk:** The combination of the **severity** of harm and the **probability of occurrence** of that harm. Probability comprises exposure of persons to the hazard, occurrence of a hazardous event, and the technical and human possibilities to avoid or limit the harm.
- **Residual risk:** Risk remaining after protective measures have been implemented.
- **Tolerable (acceptable) risk:** The level of risk accepted in a given context based on current societal values (ISO/IEC Guide 51 concept).
- **Reasonably foreseeable misuse:** Use not intended by the designer but resulting from readily predictable human behavior (for example, riding on the vehicle, climbing onto a cart, bypassing a protective device).
- **Intended use and limits:** The specification of what the AMR is meant to do, where, with whom, and under which conditions; all later analysis depends on a precise definition.

### 2. Governing Standards and Frameworks

Applicable documents depend on machine type, jurisdiction, and industry. Verify current editions and legal applicability.

| Standard / Document | Relevance to AMR Risk Assessment |
| --- | --- |
| **ISO 12100** | Core methodology: risk assessment and risk reduction for machinery (limits of machine, hazard identification, risk estimation, risk evaluation, three-step method) |
| **ISO/TR 14121-2** | Practical guidance and examples of risk assessment methods for machinery |
| **ISO 3691-4** | Driverless industrial trucks: requirements including hazard lists, personnel detection, stopping, verification, information for use |
| **ANSI/RIA R15.08 (parts 1–3)** | US industrial mobile robots: risk assessment requirements for manufacturers, integrators, and users |
| **ANSI/ITSDF B56.5** | US driverless automatic guided industrial vehicles |
| **ISO 13849-1 / -2** | Determination of $PL_r$ using the risk graph; validation |
| **IEC 62061** | SIL determination for machinery control systems |
| **IEC 61508 / IEC 61511 concepts** | Risk-based allocation of integrity levels (LOPA, risk graphs, calibrated matrices) |
| **ISO 10218 / ISO/TS 15066** | Industrial robots and collaborative operation (mobile manipulators) |
| **ISO 13482** | Personal care robots (service robots in proximity to people) |
| **ISO 21448 (SOTIF)** | Hazards from performance limitations of the intended functionality (perception, ML) |
| **IEC 62443** | Industrial cybersecurity risk assessment (security-related safety hazards) |
| **ISO 45001** | Occupational health and safety management (workplace hazard management context) |
| **ISO 31000 / IEC 31010** | General risk management principles and assessment techniques |
| **EU Machinery Directive 2006/42/EC, Regulation (EU) 2023/1230** | Legal requirement to perform a risk assessment and apply essential health and safety requirements (transition ending January 2027) [Inference: verify current status and dates] |
| **EU Workplace directives / national OSH regulations** | Employer duty to assess workplace risk, including integration of machinery |

**Key Points**

- **Two levels of assessment coexist:** the **manufacturer's** assessment of the AMR as a product (foreseeable uses and environments), and the **integrator/user's** site-specific assessment of the installed system (layout, people, processes, other machines). Neither replaces the other; the site assessment must consider the manufacturer's information for use and residual risks.
- Legal responsibility differs by region and role (manufacturer, integrator, employer); confirm obligations for the jurisdiction of deployment.

### 3. The Risk Assessment and Reduction Process

```mermaid
flowchart TD
    A[1. Determine Limits of the System<br/>use, space, time, people, environment] --> B[2. Identify Hazards<br/>and Hazardous Situations]
    B --> C[3. Estimate Risk<br/>severity + probability]
    C --> D[4. Evaluate Risk<br/>is risk reduction required?]
    D -->|No| G[Document and Monitor]
    D -->|Yes| E[5. Risk Reduction<br/>three-step method]
    E --> F[6. Re-estimate Residual Risk]
    F --> H{Adequately<br/>reduced?}
    H -->|No| E
    H -->|Yes| G
    G --> I[Verification and Validation]
    I --> J[Monitor in Operation<br/>and Re-assess on Change]
    J --> B
```

The process follows ISO 12100: assess, reduce, reassess, iterate until the risk is adequately reduced, and document.

### 4. Step 1: Determine the Limits of the System

Define precisely, before hazard identification:

**Use limits**

- Intended tasks: transport, tugging, lifting, pallet handling, mobile manipulation, inspection.
- Payload types, masses, dimensions, center of gravity, overhang, stability characteristics.
- Maximum speeds (forward, reverse, turning, docking), accelerations, grades, floor conditions.
- Operating modes: automatic, manual, maintenance, teach/mapping, remote control, charging, error recovery.
- User groups: trained operators, maintenance staff, visitors, untrained workers, children, people with reduced mobility or sensory limitations.
- Reasonably foreseeable misuse.

**Space limits**

- Layout: aisle widths, intersections, doorways, elevators, ramps, docks, mixed traffic zones, pedestrian crossings, blind corners.
- Interaction with other equipment: forklifts, conveyors, automatic doors, robots arms, lifts, racking, other AMR brands.
- Environmental conditions: lighting, reflective surfaces, glass, dust, humidity, temperature, floor contamination, wireless coverage, EMC sources.

**Time limits**

- Expected lifetime, wear, maintenance intervals, software update cadence.
- Shift patterns, peak traffic times, night operation with reduced staffing.

**Other limits**

- Regulatory context, site rules, insurance conditions, workforce agreements.
- Security context: network exposure, remote access, physical access to the vehicle.

The output is a **system specification / concept of operations** that later becomes part of the technical file.

### 5. Step 2: Hazard Identification

Systematic identification uses structured techniques to avoid depending on individual memory. Consider each **life cycle phase** (transport, installation, commissioning, normal operation, cleaning, maintenance, fault recovery, decommissioning) and each **operating mode**.

#### 5.1 Hazard Categories for AMRs

| Category | Example Hazards and Hazardous Situations |
| --- | --- |
| **Collision with persons** | Impact by vehicle body; collision at blind corners; reversing; approach from behind; vehicle attempting to pass through a narrow gap occupied by a person |
| **Crushing and trapping** | Person trapped between vehicle and rack, wall, dock, another vehicle; foot run-over; hand trapped in lift or docking mechanism |
| **Load-related** | Falling or shifting load, overhanging load striking people, load exceeding rated capacity, unstable load during braking or turning |
| **Tip-over and stability** | Excess speed on turn, sudden braking with high center of gravity, ramp/slope operation, uneven floors, forks raised while traveling |
| **Unexpected/unintended motion** | Motion after fault, restart after stop, motion during maintenance, roll-away on slope after brake failure, unintended startup on wake-up |
| **Failure to detect** | Objects above/below scan plane, dark or transparent obstacles, negative obstacles (stairs, drop-offs, dock edges), reflective surfaces, dust or contamination, sensor blind spots |
| **Localization and navigation errors** | Loss of localization causing wrong-path travel; map corruption; dynamic environment mismatch; ghost obstacles; failure to recognize restricted zones |
| **Perception limitations (SOTIF)** | ML misclassification of people, occlusion, lighting extremes, unusual postures (person crouching, lying down), unusual clothing, wheelchair users, children |
| **Interaction with other equipment** | Interference with forklifts; intersection conflicts with other AMRs; doors/gates closing on vehicle or persons; elevator interactions |
| **Pedestrian interaction and human factors** | Unpredictable human behavior, distraction, curiosity, pranks, riding on vehicle, standing on forks, crossing paths intentionally, misreading indicators |
| **Electrical** | Battery fault, thermal runaway, short circuit, arc flash, electric shock during maintenance, charging faults |
| **Battery and chemical** | Fire and explosion (Li-ion), toxic gas release, acid leakage, charger hazards |
| **Mechanical (maintenance)** | Rotating parts, stored energy in springs or lifts, hot surfaces, sharp edges |
| **Ergonomic** | Manual load handling, awkward postures for maintenance, alarm fatigue |
| **Noise and emissions** | Acoustic warning signals masked or excessive; laser emission (usually Class 1) |
| **Control system and software** | Software bugs, incorrect configuration, unvalidated update, watchdog failures, time synchronization faults |
| **Communication failures** | Wi-Fi loss, latency, fleet manager failure, safe wireless link loss, message corruption |
| **Cybersecurity-induced** | Unauthorized remote command, tampering with safety configuration, malicious map or speed limit change, denial of service |
| **Fire and emergency** | Vehicle blocking evacuation routes, failing to stop during fire alarm, battery fire in a warehouse |
| **Environmental** | Wet/oily floors reducing braking, temperature extremes, outdoor weather (if applicable), electromagnetic interference |
| **Mobile manipulator-specific** | Arm collision with persons, gripper pinch, dropped object, dynamic coupling between base and arm |

#### 5.2 Identification Techniques

| Technique | Description | Best For |
| --- | --- | --- |
| **Checklists** (from ISO 12100 Annex B, ISO 3691-4 hazard list, R15.08) | Structured lists of known hazards | Completeness baseline |
| **What-if analysis** | Brainstorm deviations with a cross-functional team | Early design, site walk-through |
| **HAZOP (Hazard and Operability study)** | Guide words (no, more, less, reverse, other than, late, early) applied to functions/flows | Process-like flows, communications, fleet interactions |
| **FMEA / FMECA** | Failure modes of components, effects, criticality | Component-level failures and diagnostics |
| **FTA (Fault Tree Analysis)** | Top-down analysis from hazardous event to root causes | Quantifying combinations of failures |
| **ETA (Event Tree Analysis)** | Forward analysis of consequences after an initiating event | Evaluating protective layers |
| **STPA (System-Theoretic Process Analysis)** | Control-structure-based analysis of unsafe control actions | Software-intensive, human–machine interactions, emergent behavior |
| **Task-based analysis** | Analyze each human task near the vehicle (loading, maintenance, cleaning, recovery) | Human-robot interaction |
| **Site walkthrough / observation** | Walk the actual route with operators; observe real behavior | Site-specific hazards, workarounds |
| **Incident and near-miss data review** | Learn from history, similar deployments, fleet logs | Empirical calibration |
| **SOTIF triggering-condition analysis** | Identify scenarios where intended functionality is insufficient | Perception and ML limitations |
| **Threat modeling (STRIDE, attack trees)** | Identify security threats with safety consequences | Networked AMR |

**Key Points**

- Use a **multidisciplinary team**: safety engineer, robotics/software engineer, mechanical and electrical engineers, site operations, maintenance, EHS (environment, health and safety) staff, and representatives of people who work around the AMRs.
- **Do not assume** that the manufacturer's assessment covers the site. Site-specific features (blind corners, mixed traffic, glass walls, ramps, doors, fork lifts) frequently dominate risk.
- Include **failure of protective measures** and **foreseeable misuse** as hazard sources.

### 6. Step 3: Risk Estimation

Risk estimation assigns values to severity and probability for each identified hazardous situation, considering the AMR *before* additional protective measures (initial risk) and after (residual risk).

#### 6.1 Risk Elements

- **Severity of harm (S):** Consider the worst credible outcome and the extent (one person or several).
- **Probability of occurrence of harm**, composed of:
  - **Exposure (F):** Frequency and duration of persons' presence in the hazard zone.
  - **Probability of the hazardous event (O):** Likelihood the event occurs given exposure (technical reliability, behavior).
  - **Possibility of avoidance or limitation of harm (A):** Speed of onset, awareness, ability to escape, vehicle speed, clarity of warnings.

#### 6.2 Estimation Methods

**Qualitative matrix (risk matrix):** Severity and likelihood rated on ordinal scales and combined via a lookup table. Simple but coarse; scales and cell assignments must be defined and calibrated, and different teams may rate differently.

| Likelihood ↓ / Severity → | Minor (S1) | Serious (S2) | Severe (S3) | Fatal (S4) |
| --- | --- | --- | --- | --- |
| **Frequent (L5)** | Medium | High | Very High | Very High |
| **Probable (L4)** | Low | Medium | High | Very High |
| **Occasional (L3)** | Low | Medium | High | High |
| **Remote (L2)** | Low | Low | Medium | High |
| **Improbable (L1)** | Low | Low | Low | Medium |

**Risk graph (ISO 13849-1 Annex A) for $PL_r$:** Parameters S (severity: S1 slight reversible, S2 serious irreversible including death), F (exposure: F1 seldom/short, F2 frequent/long), P (possibility of avoiding or limiting harm: P1 possible under specific conditions, P2 scarcely possible). The path through the graph yields a required PL from a to e.

| Severity | Exposure | Avoidance | Required PL ($PL_r$) |
| --- | --- | --- | --- |
| S1 | F1 | P1 | a |
| S1 | F1 | P2 | b |
| S1 | F2 | P1 | b |
| S1 | F2 | P2 | c |
| S2 | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

**Numerical scoring / risk priority:** Assign numeric scores (for example, the Hazard Rating Number method or a risk score $R = S \times F \times O \times A$). Numbers can create false precision; ensure the ordinal-to-numeric mapping is justified.

**Quantitative approaches:** Fault-tree probabilities, Monte Carlo simulation of traffic and encounters, empirical near-miss statistics. Useful where data exist; limited by data availability and model validity [Inference].

**Layer of Protection Analysis (LOPA):** A semi-quantitative method borrowed from process safety that multiplies an initiating event frequency by the probabilities of failure on demand (PFD) of independent protection layers to compare with a tolerable frequency.

$$f_{\text{consequence}} = f_{\text{initiating}} \times \prod_{i} PFD_i$$

#### 6.3 Human and Environmental Factors in Estimation

- Traffic density, aisle width, and pedestrian volumes influence exposure and avoidance.
- Time pressure, training, and safety culture influence behavior.
- Lighting, noise, and visibility affect avoidance.
- Vehicle speed drives both severity (kinetic energy) and avoidance ability.

**Example: Kinetic energy and severity relationship**

Kinetic energy of an AMR with payload:

$$E_k = \tfrac{1}{2}\, m\, v^2$$

For $m = 500\ \text{kg}$ (vehicle + load) at $v = 1.0\ \text{m/s}$, $E_k = 250\ \text{J}$; at $v = 1.5\ \text{m/s}$, $E_k = 562.5\ \text{J}$; at $v = 2.0\ \text{m/s}$, $E_k = 1000\ \text{J}$.

**Output**

Doubling speed quadruples kinetic energy. Reducing maximum speed in zones with pedestrians is among the most effective severity and stopping-distance reductions. Note that severity of injury depends on contact area, body region, pinching against a fixed structure, and force/pressure, not on energy alone; thresholds from ISO/TS 15066 (collaborative robots) or biomechanical literature can inform contact-limit design but their applicability to large mobile platforms should be verified for the specific case [Inference].

### 7. Step 4: Risk Evaluation

Compare the estimated risk with acceptance criteria to decide whether risk reduction is needed.

- **Criteria must be defined before evaluation** (organization policy, regulatory expectations, standards). Common frameworks:
  - **ALARP (As Low As Reasonably Practicable):** Three regions: unacceptable (must reduce), tolerable if ALARP demonstrated (reduce until further reduction is grossly disproportionate to the benefit), broadly acceptable.
  - **ISO 12100 approach:** Risk is adequately reduced when all operating conditions and intervention procedures have been considered, hazards eliminated or risks reduced to the lowest practicable level, protective measures are compatible with each other and do not create new hazards, users are adequately informed, and the measures do not adversely affect the operator's working conditions or the usability of the machine.
- **Cost or productivity is not a valid reason** to accept intolerable risk; cost may inform only *how* risk is reduced among equally effective options.
- Risks associated with **new technology or uncertainty** (ML perception, novel environments) call for conservative margins and monitoring.

### 8. Step 5: Risk Reduction (The Three-Step Method)

ISO 12100 defines a strict order of priority:

1. **Inherently safe design measures:** Eliminate the hazard or reduce the risk by design.
2. **Safeguarding and complementary protective measures:** Guards, protective devices, safety functions, E-stop.
3. **Information for use:** Warnings, signage, training, procedures, PPE. These are the least reliable measures and cannot compensate for inadequate steps 1–2.

#### 8.1 Inherently Safe Design (Step 1)

| Hazard | Design Measure |
| --- | --- |
| Collision severity | Limit maximum speed and mass; rounded, energy-absorbing bumpers; low vehicle profile; limited payload |
| Crushing at rack or dock | Increase clearances so gaps exceed body-part safety distances (for example, ISO 13854 minimum gaps: 500 mm for body, 120 mm for foot, 25 mm for finger, depending on the body part) or reduce gaps below the level allowing entry |
| Tip-over | Low center of gravity, wide track, stability-limited acceleration, load-height-dependent speed limits |
| Roll-away | Fail-safe spring-applied brakes |
| Battery hazards | Cell-level protection, thermal management, robust enclosure, battery management system with safety functions |
| Sharp edges and pinch points | Design out, cover, or round |
| Layout | Segregated AMR lanes, physical separation from pedestrian paths, one-way loops, wide intersections, elimination of blind corners with mirrors or redesigned walls |

#### 8.2 Safeguarding and Protective Measures (Step 2)

| Measure | Purpose |
| --- | --- |
| Safety-rated laser scanners with speed-dependent protective fields | Personnel detection and stop |
| Bumpers / tactile edges | Contact detection as last resort |
| Emergency stop devices (on-vehicle, wireless, fleet) | Manual intervention |
| Safely limited speed, safe direction, safe brake control | Bound speed and motion |
| Additional sensing (3D safety cameras, upward/downward scanners, cliff sensors) | Cover overhangs, negative obstacles |
| Interlocked gates and physical barriers | Segregate hazardous areas |
| Zone-based speed limits and geofencing | Restrict speed and access |
| Intersection control and traffic management | Prevent conflicts |
| Audible/visual warnings (beacons, floor projection, turn indicators, sound) | Communicate intent and presence |
| Automatic door and elevator interlocks | Prevent trapping and collisions |
| Personnel presence systems (wearable tags, UWB/RFID) as complementary detection | Additional awareness; not a substitute for certified protection unless certified as such |

Each safety function requires a specified integrity level and a validated architecture (see Functional Safety Architectures).

#### 8.3 Information for Use (Step 3)

- Signage: floor markings, warning signs, pictograms.
- Training: pedestrians, operators, maintenance staff, visitors.
- Procedures: safe recovery from stops, lockout/tagout, battery handling, incident reporting.
- Instruction manuals and residual-risk documentation from the manufacturer.
- PPE where needed (for example, high-visibility clothing, safety footwear), but not as the primary measure.

#### 8.4 Avoid Introducing New Hazards

Each protective measure must be reassessed: for example, a very large protective field may cause nuisance stops that encourage bypassing; a physical fence may create an entrapment zone; a louder alarm may mask speech and cause other risk.

### 9. Determining Required Integrity from the Assessment

The risk assessment outputs quantitative requirements for the safety functions:

- **$PL_r$ per ISO 13849-1** from the S/F/P risk graph.
- **SIL per IEC 62061** from severity and probability class (frequency, probability of hazardous event, avoidance) using the SIL assignment matrix.
- **Required speed/stop performance:** From the maximum credible approach speeds and detection requirements, derive stopping distance and protective field dimensions.

**Example**

Hazard: A pedestrian may step into the path of an AMR traveling at up to 1.5 m/s in a shared aisle.

- Severity: potential serious irreversible injury (crushing, fall causing head injury) → **S2**.
- Exposure: pedestrians frequently cross this aisle throughout the shift → **F2**.
- Avoidance: vehicle is quiet, approach speed makes evasion difficult in a narrow aisle → **P2**.

From the risk graph: S2, F2, P2 → **$PL_r = e$**.

Practical note: Many AMR standards and industry practice accept PL d (Category 3) for the personnel-detection function when combined with speed limitation and other measures that reduce exposure or severity. A PL e requirement often triggers design changes (segregating pedestrians, lowering speed, adding barriers) to reduce the risk parameters and therefore $PL_r$, rather than attempting to achieve PL e in the control system alone [Inference: common engineering approach, but the final decision must be justified in the risk assessment].

**Output**

Two paths are documented: (a) design the protective function to PL e / Category 4, or (b) reduce exposure (F1) by segregating pedestrians with fixed barriers and crosswalks with interlocked gates, and reduce avoidance difficulty (P1) by lowering speed to 0.8 m/s and adding warning beacons, which lowers $PL_r$ to c or d. The chosen path, rationale, and re-estimation are recorded.

### 10. Site-Specific Assessment Workflow

```mermaid
flowchart LR
    A[Collect Manufacturer Documentation<br/>manual, residual risks, safety functions] --> B[Site Survey<br/>layout, traffic, people, other equipment]
    B --> C[Define Zones<br/>AMR-only / shared / pedestrian / restricted]
    C --> D[Hazard Identification Workshop<br/>per zone and per task]
    D --> E[Risk Estimation and Evaluation]
    E --> F[Select Measures<br/>layout, speed limits, safeguards, procedures]
    F --> G[Configure and Commission<br/>fields, zones, maps, speeds]
    G --> H[Validation Tests<br/>functional, stopping distance, scenarios]
    H --> I{Acceptable<br/>Residual Risk?}
    I -->|No| F
    I -->|Yes| J[Handover, Training, Sign-off]
    J --> K[Operation: Monitoring, Audits, Incident Review]
    K --> L[Change Trigger?]
    L -->|Yes| B
    L -->|No| K
```

**Key Points**

- **Zone classification** simplifies management. Typical zone types:
  - *Segregated AMR zone:* No pedestrians during operation; highest speed permitted; access interlocked.
  - *Shared zone:* Pedestrians and AMRs coexist; speed limits, certified detection, additional warnings.
  - *Pedestrian-priority zone:* AMR yields; very low speed; possibly stops.
  - *Restricted/no-go zone:* Geofenced exclusion (stairs, loading edges, hazardous processes).
  - *Interface zones:* Doors, elevators, docks, crossings with forklifts.
- **Route review:** For each route segment, check aisle width, sight lines, floor conditions, slope, lighting, reflective/transparent surfaces, stop positions, and emergency evacuation routes.
- **Emergency scenarios:** Fire alarm response, power failure, evacuation, blocked exits, stranded vehicle recovery.

### 11. Documenting and Tracking: The Risk Register

A **risk register** (hazard log) is the central artifact, maintained under version control and linked to design, tests, and change management.

| Field | Content |
| --- | --- |
| ID | Unique hazard identifier |
| Life-cycle phase / mode | Operation, maintenance, charging, recovery, and so on |
| Zone / location | Where applicable |
| Hazard | Source of harm |
| Hazardous situation and event | Who is exposed, how, and what triggers harm |
| Cause(s) | Technical, human, environmental, organizational |
| Initial risk | S, F, O, A (or matrix rating) |
| Risk reduction measures | Design, safeguarding, information, with references |
| Safety function link | Safety function ID and required $PL_r$/SIL |
| Residual risk | Re-estimated S, F, O, A |
| Acceptance status and rationale | Accepted, ALARP justification, action required |
| Verification and validation reference | Test case IDs, evidence |
| Owner and due date | Accountability |
| Status and history | Open, mitigated, closed, revised |

**Example**

A code-level representation of a risk register entry, useful for tooling that traces hazards to requirements and tests. This is illustrative and does not replace formal documentation practices.

```python
from dataclasses import dataclass, field
from enum import IntEnum
from typing import List

class Severity(IntEnum):
    S1_MINOR = 1
    S2_SERIOUS = 2

class Exposure(IntEnum):
    F1_SELDOM = 1
    F2_FREQUENT = 2

class Avoidance(IntEnum):
    P1_POSSIBLE = 1
    P2_SCARCELY = 2

# ISO 13849-1 style risk graph: (S, F, P) -> required PL
PL_R_TABLE = {
    (1, 1, 1): "a", (1, 1, 2): "b",
    (1, 2, 1): "b", (1, 2, 2): "c",
    (2, 1, 1): "c", (2, 1, 2): "d",
    (2, 2, 1): "d", (2, 2, 2): "e",
}

@dataclass
class RiskEntry:
    hazard_id: str
    description: str
    zone: str
    severity: Severity
    exposure: Exposure
    avoidance: Avoidance
    measures: List[str] = field(default_factory=list)
    verification_refs: List[str] = field(default_factory=list)

    @property
    def required_pl(self) -> str:
        return PL_R_TABLE[(int(self.severity), int(self.exposure), int(self.avoidance))]

entry = RiskEntry(
    hazard_id="H-014",
    description="Pedestrian enters AMR path in shared aisle at up to 1.5 m/s",
    zone="Shared aisle A3",
    severity=Severity.S2_SERIOUS,
    exposure=Exposure.F2_FREQUENT,
    avoidance=Avoidance.P2_SCARCELY,
    measures=["Speed limit 0.8 m/s in A3", "Safety scanner field sets", "Crossing gate interlock"],
)

print(entry.required_pl)  # -> "e" for the initial (pre-mitigation) estimate
# After measures, the entry would be re-estimated (for example, F1/P1 -> "c")
```

**Output**

For the initial estimate (S2, F2, P2), the printed required PL is `e`. After applying measures that reduce exposure and improve avoidance, a re-estimation with revised parameters yields a lower $PL_r$; both the initial and residual assessments and their justifications must be retained in the register.

### 12. Quantitative Considerations

#### 12.1 Stopping Distance and Encounter Geometry

The protective clearance available versus required stopping distance is central to evaluating the collision hazard:

$$S_{\text{stop}} = v\,T_{\text{resp}} + \frac{v^2}{2\,a_{\text{brake}}}$$

If sight lines at a blind corner give a maximum detection distance $d_{\text{det}}$, the safe speed satisfies $S_{\text{stop}}(v) + \text{margin} \leq d_{\text{det}}$. Solving for $v$ with $a = a_{\text{brake}}$ and $t = T_{\text{resp}}$:

$$v_{\max} = -a\,t + \sqrt{(a\,t)^2 + 2\,a\,(d_{\text{det}} - \text{margin})}$$

**Example**

Blind corner with $d_{\text{det}} = 2.0\ \text{m}$ (scanner view around the corner), margin $0.3\ \text{m}$, $a = 0.8\ \text{m/s}^2$, $T_{\text{resp}} = 0.25\ \text{s}$:

$$a\,t = 0.8 \times 0.25 = 0.2$$



$$v_{\max} = -0.2 + \sqrt{0.04 + 2 \times 0.8 \times 1.7} = -0.2 + \sqrt{0.04 + 2.72} = -0.2 + 1.661 \approx 1.46\ \text{m/s}$$

**Output**

The corner speed limit is approximately **1.4 m/s** (rounded down for margin). A person emerging from the blind side at walking speed reduces available distance further, so encounter-time analysis (pedestrian approach speed of about 1.6 m/s in some standards for approach calculations) should be included when justifying speeds. Verify with measured stopping data.

#### 12.2 Exposure Estimation

Expected number of encounters per shift can be estimated from traffic data:

$$N_{\text{enc}} = \rho_{\text{ped}} \cdot w \cdot v_{\text{rel}} \cdot T_{\text{shift}}$$

where $\rho_{\text{ped}}$ is pedestrian density per unit length, $w$ an effective interaction width, $v_{\text{rel}}$ relative speed, and $T_{\text{shift}}$ the operating duration. This is a coarse model; site observation and logged proximity events are preferable [Inference].

#### 12.3 Tolerable Frequency and Protection Layers

For high-severity events, demonstrate that the resulting event frequency is below a tolerable value $f_{\text{tol}}$ (for example, an organizational target for fatality frequency):

$$f_{\text{event}} = f_{\text{init}} \times PFD_{\text{scanner}} \times PFD_{\text{procedure}} \times \dots \leq f_{\text{tol}}$$

Independence of layers must be demonstrated (a shared cause, such as a common power supply or a common software fault, invalidates multiplication).

### 13. Special Topics

#### 13.1 Mixed Traffic with Forklifts and Other Vehicles

- Assess intersection right-of-way, visibility (forklift load blocking sensors), speed differentials, and signaling.
- Consider vehicle-to-vehicle communication or traffic-management integration; do not rely on communication alone for collision avoidance with non-connected vehicles.

#### 13.2 Doors, Elevators, and Infrastructure Interfaces

- Verify interlocks preventing the door closing on a vehicle or person, safe behavior on communication loss, and elevator floor-position confirmation.
- Consider entrapment of persons or vehicles inside elevators, and behavior in fire mode.

#### 13.3 Mobile Manipulators

- Combine vehicle and arm hazards: base motion while the arm is extended, dynamic stability, gripper force, tool hazards, payload drop.
- Assess collaborative operation under ISO 10218 / ISO/TS 15066 concepts (power and force limiting, speed and separation monitoring) alongside vehicle standards.

#### 13.4 Outdoor and Semi-Structured Environments

- Weather, terrain, sunlight effects on sensors, public interaction (children, animals, cyclists), regulatory regimes different from industrial machinery (local traffic and robot delivery rules vary by jurisdiction) [Unverified: regulatory status changes rapidly].

#### 13.5 Perception and ML Risks (SOTIF)

- Identify **triggering conditions** (for example, person carrying a large reflective object, person lying on floor, backlit scene, heavy dust) that degrade perception.
- Estimate the likelihood of unknown-unsafe scenarios using scenario coverage metrics, simulation, and field testing; define monitoring and thresholds for acceptable performance.
- Ensure a certified, conventional safety layer does not depend on ML output for personnel protection.

#### 13.6 Cybersecurity-Informed Safety Risk

- Perform threat and risk assessment (IEC 62443-3-2) in parallel; include safety-relevant assets such as the safety controller configuration, speed-limit parameters, map and zone data, and safe wireless links.
- Analyze scenarios in which a compromise leads to hazardous motion; define security controls (segmentation, authentication, signed updates) as risk reduction measures.

#### 13.7 Human Factors and Organizational Aspects

- Assess training, workload, alarm fatigue, and safety culture.
- Consider **workarounds**: workers may block scanners, cover sensors, or prop doors if the system creates nuisance stops; analyze the reasons and address them (layout, tuning, communication), rather than only prohibiting.
- Include people with disabilities, hearing or vision impairments, and non-native language speakers in signage and warning design.

### 14. Verification, Validation, and Commissioning Tests

Risk assessment conclusions must be **proven** in the installed system.

| Activity | Purpose |
| --- | --- |
| Documentation review | Confirm that each identified risk has an implemented, traceable measure |
| Functional tests of safety functions | Verify scanners, E-stop, bumpers, speed limits, field sets, restart behavior in every zone and mode |
| Stopping distance and response time measurements | Confirm values assumed in field and speed calculations (worst-case load, slope, floor condition) |
| Scenario-based testing | Test with standard test bodies and scripted human crossings, blind-corner emergence, occlusion, reversing, narrow passage, intersection conflicts |
| Fault-injection testing | Sensor blocking, communication loss, power dips, localization failure, door/elevator failure |
| Environmental checks | Reflective surfaces, lighting extremes, contamination, floor friction, wireless dead spots |
| Emergency drills | Fire alarm response, evacuation, manual recovery |
| Acceptance review | Independent or stakeholder review, sign-off on residual risk |

Record results, deviations, and corrective actions; unresolved deviations require re-assessment.

### 15. Monitoring, Review, and Management of Change

- **Operational monitoring:** Log safety stops, near misses, nuisance trips, bypass attempts, speed-limit violations, and localization losses; review regularly for trend detection.
- **Incident investigation:** Root-cause analysis with feedback into the risk register; consider human, technical, and organizational causes.
- **Periodic review:** Re-evaluate on a defined interval (for example, annually) and after significant events.
- **Management of change (MoC) triggers:** Layout modification, new equipment or vehicle types, higher speeds, changed payloads, new shift patterns or staffing, software/firmware updates, map changes, safety parameter changes, new personnel groups (visitors, contractors), fleet size increase, integration with new infrastructure, and cybersecurity events.
- **Fleet scaling effects:** Traffic density increases exposure and interaction complexity; reassess when fleet size or throughput targets change.
- **Configuration control:** Baseline safety-relevant configuration (fields, speeds, zones) with checksums; unauthorized changes must be detectable.

### 16. Documentation and the Technical File

A complete package typically includes:

1. System description and limits (concept of operations, layouts, routes, zones).
2. Risk assessment report and risk register (initial and residual).
3. Safety requirements specification (safety functions, $PL_r$/SIL, response times).
4. Architecture and calculation evidence (PL/SIL, stopping distances, protective fields).
5. Verification and validation reports.
6. Manufacturer's information: manuals, residual-risk statements, declarations of conformity where applicable.
7. Procedures: operation, maintenance, lockout/tagout, emergency, recovery, incident reporting.
8. Training records and competence requirements.
9. Change-management records and periodic review logs.
10. Cybersecurity risk assessment and related controls (where applicable).

For products placed on the EU market, technical documentation, conformity assessment, and CE marking rules apply to the manufacturer; integrators of a complete installation may have obligations as a manufacturer of the assembled machinery [Inference: depends on how the system is placed on the market and local law; consult legal or notified-body guidance].

### 17. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assessment performed once at commissioning | Drift from actual conditions; unmanaged changes | Formal MoC and periodic review |
| Relying on the manufacturer's assessment alone | Site-specific hazards missed | Site-specific assessment referencing manufacturer's data |
| Only one discipline participates | Blind spots (operations, maintenance, human behavior) | Multidisciplinary team including end users |
| Ignoring maintenance, recovery, and manual modes | Many injuries occur outside normal automatic operation | Analyze all modes and life-cycle phases |
| Over-reliance on information for use (signs, training) | Weak, unreliable risk reduction | Prioritize design and safeguarding |
| Uncalibrated risk matrices | Inconsistent ratings and false confidence | Define scales with examples; cross-check across assessors |
| Treating $PL_r$ as "always PL d" | Under- or over-engineering | Derive from the actual S/F/P assessment |
| Accepting nuisance trips and workarounds | Bypassing of safeguards | Analyze root cause; tune layout and settings |
| Ignoring perception limitations of ML | Unbounded failure modes | SOTIF analysis; retain certified conventional protection |
| Assuming independence of protection layers | Overstated risk reduction | Check for common causes and shared dependencies |
| Not validating assumptions (stopping distance, speeds, pedestrian behavior) | Analytical results diverge from reality | Measure and test in the installed system |
| Neglecting cybersecurity and remote access | Safety defeated by tampering | Integrate security risk assessment and controls |
| Poor documentation and traceability | Cannot demonstrate due diligence or reproduce reasoning | Maintain register linked to tests and change records |

### 18. Risk Assessment Checklist

1. Define intended use, foreseeable misuse, users, space, time, and environmental limits.
2. Assemble a multidisciplinary team and gather manufacturer documentation, layouts, and incident data.
3. Enumerate life-cycle phases, operating modes, zones, and tasks.
4. Identify hazards with structured methods (checklists, what-if, HAZOP/STPA, FMEA/FTA, task analysis, SOTIF).
5. Estimate initial risk with defined scales (S, F, O/P, A) and record assumptions.
6. Evaluate against explicit acceptance criteria (ALARP, ISO 12100 adequacy).
7. Apply the three-step method (design, safeguarding, information) and reassess for new hazards.
8. Derive required integrity ($PL_r$/SIL), stopping performance, speed limits, and field sizes.
9. Implement measures, configure system, and control configuration.
10. Verify and validate through functional, scenario, fault-injection, and environmental tests.
11. Document residual risk, obtain sign-off, train personnel, and hand over procedures.
12. Monitor operation, review incidents, and trigger re-assessment on change.

**Conclusion**

Risk assessment is the foundation on which AMR safety is built: it turns an informal sense of "this seems safe" into a documented, repeatable, and reviewable argument that identified hazards have been reduced to an acceptable level by measures applied in the correct priority order. Its value depends on a precisely defined scope, a multidisciplinary team, structured hazard identification that covers all modes and life-cycle phases, explicit and calibrated criteria, honest re-estimation after each protective measure, and physical validation of assumptions such as stopping distance, detection capability, and pedestrian behavior. Because AMR environments, fleets, software, and human behavior evolve, the assessment must remain a living record governed by monitoring and management of change. Methods, acceptance criteria, and legal obligations vary by standard edition, industry, and jurisdiction; consult the current standards, applicable regulations, and qualified safety professionals for any specific deployment.

**Next Steps**

- Conduct a HAZOP or STPA workshop for a representative AMR route including an intersection, a door, and a pedestrian crossing
- Build a calibrated risk matrix and risk graph with worked examples for the organization
- Derive $PL_r$ values for a set of AMR safety functions and map them to protective measures
- Prepare a site survey template covering aisle widths, sight lines, floor conditions, wireless coverage, and mixed-traffic interfaces
- Perform a stopping-distance and blind-corner speed analysis using measured deceleration data
- Develop a SOTIF triggering-condition catalogue for the deployment's perception stack
- Draft a management-of-change procedure with defined triggers, impact analysis, and re-validation requirements
- Create a risk register template linked to requirements, tests, and configuration baselines

**Related Topics**

- Functional safety architectures
- Safety-rated scanners and standards
- Emergency stop systems
- Speed and separation monitoring and safely limited speed
- Human-aware navigation and social force models
- Hazard analysis techniques (HAZOP, FMEA, FTA, STPA)
- SOTIF (ISO 21448) and machine learning assurance
- Cybersecurity risk assessment for industrial robots (IEC 62443)
- Fleet traffic management and intersection control
- Safety cases and technical documentation for conformity assessment