## Machinery Directive and Risk Assessment Fundamentals


### Scope and Purpose

End-effectors (grippers, vacuum tools, magnetic tools, tool changers, process tools, and their fingers, sensors, valves, and cabling) are the part of a robotic cell that touches the workpiece. They are also a frequent source of injury and of safety-relevant failures: a dropped load, an unexpected release, a crushed hand, or a tool unit that falls off the flange. EU machinery law and the risk assessment methods built on it are the main framework used worldwide to decide what "safe enough" means for such equipment and to document the decision.

This reference covers:

- The EU product-safety framework behind the Machinery Directive 2006/42/EC and its structure
- The transition to Regulation (EU) 2023/1230 and the 2026 amendment affecting AI-enabled machinery
- How end-effectors are classified (machinery, partly completed machinery, interchangeable equipment, components)
- Essential Health and Safety Requirements (EHSRs) that most affect tooling
- The standards hierarchy (type A, B, C) and the robot-safety standards that apply to end-effectors
- Risk assessment fundamentals per ISO 12100: limits, hazard identification, estimation, evaluation, and the three-step reduction method
- Hazard catalogs, scoring methods, and functional-safety inputs (PLr, MTTFd, B10d) for end-effector controls
- Grip-force and energy-loss design basis, collaborative-operation considerations, and verification tests
- Technical file, declarations, marking, instructions, modifications, and common mistakes

**Key Points**

- Risk assessment is a legal precondition of CE marking in the EU, and it is the design method that decides which protective measures an end-effector needs. It is not paperwork added at the end.
- The Directive and ISO 12100 prescribe an order of preference: inherently safe design first, then safeguarding, then information for use. Warnings and training never substitute for design measures that are feasible.
- The safety-critical question for most grippers is energy-loss behavior: what the tool does to its load when air, vacuum, or power is lost or an emergency stop occurs.
- The Directive is being replaced by a Regulation on 20 January 2027. Most core concepts (risk assessment, EHSRs, technical documentation, CE marking) continue, but the legal text, some definitions, and some obligations change.
- Legal status, standard editions, and harmonisation listings change over time. Verify them against EUR-Lex and the Official Journal before relying on any statement here. Clause numbers cited from memory should also be checked against the official text.
- Requirements outside the EU differ by jurisdiction. ISO 12100 and ISO 10218 are widely referenced internationally, but national law decides what is mandatory.

---

### EU Framework Fundamentals

#### Product Side and Use Side

| Aspect | Product-Side Law (placing on the market) | Use-Side Law (employer duties) |
| --- | --- | --- |
| Example instrument | Machinery Directive 2006/42/EC, then Machinery Regulation (EU) 2023/1230 | Directive 2009/104/EC (use of work equipment), Directive 89/391/EEC (framework on safety and health at work) |
| Addressee | Manufacturer, integrator, importer, distributor | Employer |
| Core duty | Design, assess, document, declare conformity, CE mark | Assess workplace risk, maintain equipment, train workers, keep equipment safe in use |
| Risk assessment | Manufacturer's assessment during design (foreseeable use over the whole life) | Employer's assessment of the actual workplace, including the effect of tool changes and modifications |

An end-effector supplier works on the product side. The cell owner works on the use side. A system integrator who combines robot, end-effector, safeguards, and controls into a working cell normally acts as the manufacturer of the complete machinery.

#### New Legislative Framework Logic

1. The law states essential requirements (EHSRs), not technical details.
2. Harmonised standards, once cited in the Official Journal of the EU, give a presumption of conformity with the EHSRs they cover.
3. The manufacturer chooses and runs the conformity assessment procedure, compiles technical documentation, issues a declaration, and affixes the CE marking where applicable.
4. Market surveillance authorities can check compliance and require corrective action.

---

### Machinery Directive 2006/42/EC Structure

| Element | Content | Relevance to End-Effectors |
| --- | --- | --- |
| Article 2 (definitions) | Machinery, interchangeable equipment, safety component, partly completed machinery, manufacturer, placing on the market | Determines which category a gripper or tool unit belongs to |
| Article 5 | Obligations before placing on the market: meet the EHSRs, compile the technical file, apply the procedure, issue the declaration, affix CE marking | Core manufacturer duties |
| Article 7 | Presumption of conformity through harmonised standards | Why standard selection matters |
| Article 12 | Conformity assessment procedures | Route depends on whether Annex IV applies |
| Annex I | Essential Health and Safety Requirements | Design checklist |
| Annex II | Contents of the EC declaration of conformity (A) and the declaration of incorporation (B) | Declarations for complete machinery and for partly completed machinery |
| Annex III | CE marking | Marking rules |
| Annex IV | Categories of machinery and safety components subject to stricter procedures | Presence-sensing devices and safety logic used in a cell may be listed here |
| Annex VI | Assembly instructions for partly completed machinery | Required for components such as actuated end-effectors supplied for incorporation |
| Annex VII | Technical file (Part A for machinery, Part B for partly completed machinery) | Evidence package |
| Annexes VIII to X | Internal checking of manufacture, EC type-examination, full quality assurance | Conformity assessment routes |

The Directive's general principles in Annex I place the risk assessment at the start: the manufacturer must carry out a risk assessment to determine the applicable requirements, and design and build the machinery taking the results into account. The process is iterative.

#### Principles of Safety Integration (Annex I, 1.1.2)

1. Machinery must be designed so that it is fit for its function and can be operated, adjusted, and maintained without exposing persons to risk, including during foreseeable misuse.
2. The measures must aim to eliminate risk throughout the foreseeable lifetime, including transport, assembly, dismantling, and disabling.
3. When choosing measures, apply the order: eliminate or reduce risk by design, apply protective measures for risks that cannot be eliminated, inform users of residual risk, and indicate any training or personal protective equipment needed.
4. The manufacturer must consider the operator's reasonably foreseeable behavior, including misuse.

---

### Regulatory Status and Transition

**Verified status (October 2026)**

- Regulation (EU) 2023/1230 applies from 20 January 2027, and the Machinery Directive 2006/42/EC is repealed with effect from the same date. [certifico](https://certifico.com/newsletter/archive/view/listid-5-cem4-it/mailid-90960-regulation-on-machinery-regulation-eu-2023-1230-consolidated-text-2023)
- Products placed on the market in conformity with the Directive before that date may continue to be made available, and certificates issued under the Directive stay valid until they expire. [mccaa](https://mccaa.org.mt/technical-regulation/machinery/)
- The Digital Omnibus on AI, Regulation (EU) 2026/1744, was published in the Official Journal on 24 July 2026 and entered into force on 27 July 2026. It amends the AI Act, the civil aviation regulation, and the Machinery Regulation. [ertico](https://ertico.com/digital-omnibus-on-ai-enters-into-force)
- It moves the Machinery Regulation from Section A to Section B of Annex I to the AI Act, which is a sectoral approach, and until machinery-specific AI standards exist, manufacturers can rely on harmonised standards adopted under the AI Act for the presumption of conformity under Article 20 of the Machinery Regulation. [euaiact](https://www.euaiact.com/digital-omnibus-ai/sectoral-amendments)
- The main technical requirements for high-risk AI systems that perform safety functions in machinery are incorporated directly into the Machinery Regulation instead of being applied through the AI Act. [eurogip](https://eurogip.fr/en/machinery-regulation-2023-1230-what-the-digital-omnibus-on-ai-changes/)

The exact wording of the amended provisions should be read in the consolidated text of the Regulation. This reference does not reproduce it.

#### Directive Versus Regulation: Points That Matter for Tooling

| Topic | Directive 2006/42/EC | Regulation (EU) 2023/1230 |
| --- | --- | --- |
| Legal form | Directive, transposed into national law | Regulation, directly applicable |
| Application | Until 19 January 2027 | From 20 January 2027 |
| Declaration terminology | EC declaration of conformity, EC type-examination | EU declaration of conformity, EU type-examination |
| Digital elements, cybersecurity | Not addressed explicitly | Requirements on protection against corruption of safety-related functions (see the Regulation's Annex III) |
| AI and self-evolving behavior | Not addressed | Dedicated requirements, with the 2026 amendment aligning them with the AI Act |
| Substantial modification | Handled through guidance documents | Defined in the legal text |
| Instructions | Paper by default | Digital instructions are allowed, with paper available on request. |
| High-risk categories | Annex IV | A revised annex of high-risk categories. Machinery with AI safety components classed as high-risk is reported to require third-party conformity assessment. [presencis](https://cdn.presencis.com/regulations/machinery-regulation/timeline/)[presencis](https://cdn.presencis.com/regulations/machinery-regulation/timeline/) |

**Notes on certainty**

- Substantial or significant modification used to be interpreted through the Blue Guide and national authorities and is now anchored in EU law, with a new conformity assessment expected after a significant change. Which specific changes count as substantial depends on the case and the Regulation's definition. [Unverified] for any particular end-effector change until assessed against the text. [sick](https://www.sick.com/nl/nl/more-safety-for-humans-and-machines/w/blog-robotic-norm-iso10218)
- The Regulation's item-by-item category lists and the conformity assessment route for each category should be taken from the official Annexes. [Unverified] from this reference alone.

---

### Classifying End-Effectors

Classification drives which documents, declarations, and markings apply. The answer depends on the product and its marketing, and the manufacturer carries the burden of justifying it. The Commission's Guide to application of the Directive (and its successor guidance for the Regulation) provides the interpretation framework.

| Category | Definition in Practice | End-Effector Examples (case-dependent) |
| --- | --- | --- |
| Machinery | An assembly with a drive system and moving parts, joined together for a specific application | A complete robot cell with robot, gripper, safeguards, and controls |
| Partly completed machinery | Almost machinery, cannot perform a specific application on its own, intended only for incorporation into other machinery | An industrial robot manipulator. [Inference] An actuated gripper or tool changer supplied without the application may fall here |
| Interchangeable equipment | Equipment assembled by the operator to change the function of machinery or give it a new function, not being a tool | [Inference] A functional attachment fitted to existing machinery by the user. Whether a given end-effector qualifies depends on the product |
| Safety component | A component placed on the market to fulfil a safety function, whose failure endangers persons | A safety-rated lock monitoring unit, safety logic unit, or presence-sensing device |
| Component or simple tool | Passive parts with no drive and no independent safety function | Passive fingers, pads, mounting plates |
| Lifting accessory (where applicable) | Component or equipment not attached to the machine, placed between the machine and the load | [Inference] Vacuum lifters or magnetic lifters used for lifting loads may fall under lifting-related requirements |

[Inference] Many commercial grippers are supplied as partly completed machinery or as components, and the integrator, who combines them into a working robot application, becomes the manufacturer of the complete machinery.

#### Conformity Route Flow

```mermaid
flowchart TD
    A["Identify the product placed on the market"] --> B{"Can it perform a specific application on its own?"}
    B -->|"Yes"| C["Machinery: for example a complete robot cell"]
    B -->|"No, intended solely for incorporation"| D["Partly completed machinery: for example a manipulator or actuated end-effector"]
    C --> E{"Listed in Annex IV?"}
    E -->|"No"| F["Internal checking of manufacture, Annex VIII"]
    E -->|"Yes"| G["Annex VIII, IX or X if harmonised standards fully applied; otherwise IX or X"]
    F --> H["Technical file, instructions, EC declaration of conformity, CE marking"]
    G --> H
    D --> I["Relevant technical documentation, assembly instructions per Annex VI, declaration of incorporation per Annex II B"]
    I --> J["No CE marking for the partly completed machinery itself"]
    J --> K["Integrator includes it in the final machinery assessment"]
```

The routes above reflect the Directive. Under the Regulation the route is chosen with the Regulation's own annexes, so recheck them for products placed on the market from 20 January 2027.

---

### Essential Health and Safety Requirements Relevant to End-Effectors

Annex I of the Directive organizes EHSRs by topic. The following selection is the part that tooling designers meet most often. Clause numbers are given for orientation and should be checked against the official text.

| EHSR Topic | Typical Clause | End-Effector Application |
| --- | --- | --- |
| Control system safety and reliability | 1.2.1 | Gripper valves, drives, and sensors that affect safety must resist foreseeable faults and errors |
| Starting and stopping | 1.2.3, 1.2.4 | Gripper behavior at normal stop, emergency stop, and restart. Release must not occur unexpectedly |
| Failure of the power supply | 1.2.6 | Loss, restoration, or fluctuation of air, vacuum, or electric power must not create danger such as dropping the load |
| Risk of break-up during operation | 1.3.2 | Fatigue and overload of fingers, brackets, and tool changer parts |
| Falling or ejected objects | 1.3.3 | Dropped or thrown workpieces and ejected suction cups, fragments, or pads |
| Surfaces, edges, and angles | 1.3.4 | Sharp finger tips, burrs, exposed edges |
| Moving parts and protection | 1.3.7, 1.3.8 | Crushing, shearing, and trapping between jaws, fingers, and fixtures |
| Guards and protective devices | 1.4 | Guarding at manual loading zones and tool change stands |
| Errors of fitting | 1.5.4 | Tool units, hoses, and connectors that can be fitted wrongly must be made impossible to fit wrongly by design, or marked |
| Energy supply other than electricity | 1.5.3 | Pneumatic and hydraulic circuits: pressure limits, stored energy, hose whip |
| Extreme temperatures | 1.5.5 | Hot or cold tools (welding, heat-seal, cryogenic handling) |
| Noise | 1.5.8 | Vacuum ejector exhaust and blow-off noise |
| Hazardous emissions | 1.5.13 | Particles, lubricant mist, process fumes at the tool |
| Maintenance | 1.6.1 | Access, safe cleaning and lubrication, tool changes |
| Isolation of energy sources | 1.6.3 | Lockout of air, vacuum, and electrical power; venting of stored energy |
| Information and warnings | 1.7.1 to 1.7.4 | Markings, warnings, and instructions |

**Notes**

- EHSR 1.5.1 applies the safety objectives of the Low Voltage Directive to the electrical hazards of machinery, while conformity assessment for those hazards stays under the machinery legislation.
- Other EU legislation may apply in parallel, depending on the product. Examples are EMC (Directive 2014/30/EU), radio equipment where wireless links are used (Directive 2014/53/EU), pressure equipment for larger reservoirs (Directive 2014/68/EU), and chemical and substance restrictions. [Inference] A typical small pneumatic gripper circuit sits below the pressure-equipment thresholds, but confirm for each design.

---

### Standards Framework

#### Standard Types

| Type | Role | Examples |
| --- | --- | --- |
| A (basic) | Basic concepts and design principles for all machinery | ISO 12100 (risk assessment and risk reduction) |
| B1 (generic safety aspects) | One safety aspect across many machines | ISO 13849-1 and -2 (control system safety), IEC 62061, ISO 13857 (safety distances), ISO 13855 (positioning of safeguards), ISO 14118 (prevention of unexpected start-up), IEC 60204-1 (electrical equipment) |
| B2 (safeguards) | One type of safeguard | ISO 13850 (emergency stop), ISO 14119 (interlocking devices), ISO 14120 (guards) |
| C (machine-specific) | Requirements for a specific machine type | ISO 10218-1 and ISO 10218-2 (industrial robots and robot applications) |

Other standards frequently used for tooling include ISO 4414 (pneumatic fluid power safety requirements) and ISO 9409-1 (mechanical interface plates for manipulating industrial robots). Where a type C standard exists, its requirements take precedence over type A and B content for the machine it covers.

#### Robot Standards and End-Effectors

- ISO 10218-1:2025 and ISO 10218-2:2025 were both published in February 2025, and most of the requirements of ISO/TS 15066:2016 for collaborative operation were absorbed into Part 2. [theresarobotforthat](https://theresarobotforthat.com/?p=1011)
- The revised ISO 10218 also incorporates guidance on end-effectors and manual load/unload from the earlier technical reports ISO/TR 20218-1 and ISO/TR 20218-2. [automate](https://www.automate.org/robotics/news/updated-iso-10218-major-advancements-in-industrial-robot-safety-standards-now-available/aph)
- ISO 10218 sits on top of ISO 12100 and uses ISO 13849-1 for safety-related control systems.
- A presumption of conformity under the Directive requires the European version to be cited in the Official Journal. In March 2025, a certification body reported that CEN was preparing the European versions expected to be harmonised under the Directive and, in future, the Regulation. Current citation status is [Unverified] here, so check the Official Journal. [tuvsud](https://www.tuvsud.com/ja-jp/press-and-media/2025/march/tuv-sud-announcement-iso-10218-1-2025-and-iso-10218-2-2025-released)

**Key Points**

- Use the edition of each standard that is cited in the Official Journal for the legal regime you are working under, and note when the state of the art has moved on.
- Where a standard is not harmonised, apply it as state of the art and justify the choice in the technical file.

---

### Risk Assessment Fundamentals

#### Definitions

Risk is the combination of the severity of a possible harm and the probability of its occurrence:

$$R = f(S, P)$$

and the probability of harm is a function of three factors:

$$P = f(E, O, A)$$

where $S$ is the severity of harm, $E$ is the exposure of persons to the hazard (frequency and duration), $O$ is the probability of occurrence of a hazardous event, and $A$ is the technical and human possibility to avoid or limit the harm. A hazard is a potential source of harm. A hazardous situation is a circumstance where a person is exposed to at least one hazard. A hazardous event is an event that can cause harm.

#### Process

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Risk Assessment and Risk Reduction Process (svg_diagram)</title>
<rect x="0" y="0" width="760" height="480" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Risk Assessment and Risk Reduction Process (svg_diagram)</text>
<rect x="40" y="50" width="200" height="44" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="140" y="77" text-anchor="middle" fill="#222222">1. Determine limits of machinery</text>
<rect x="40" y="120" width="200" height="44" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="140" y="140" text-anchor="middle" fill="#222222">2. Identify hazards and</text>
<text x="140" y="156" text-anchor="middle" fill="#222222">hazardous situations</text>
<rect x="40" y="190" width="200" height="44" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="140" y="210" text-anchor="middle" fill="#222222">3. Estimate risk</text>
<text x="140" y="226" text-anchor="middle" fill="#222222">(severity, probability)</text>
<rect x="40" y="260" width="200" height="44" rx="6" fill="#e8f0fe" stroke="#3b5998" stroke-width="2" />
<text x="140" y="287" text-anchor="middle" fill="#222222">4. Evaluate risk</text>
<polygon points="140,325 230,360 140,395 50,360" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="140" y="357" text-anchor="middle" fill="#222222" font-size="11">Risk adequately</text>
<text x="140" y="372" text-anchor="middle" fill="#222222" font-size="11">reduced?</text>
<rect x="40" y="420" width="200" height="44" rx="6" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="140" y="440" text-anchor="middle" fill="#222222">Document, verify, validate</text>
<text x="140" y="456" text-anchor="middle" fill="#222222">and release</text>
<rect x="330" y="300" width="250" height="120" rx="6" fill="#fde8e8" stroke="#a33333" stroke-width="2" />
<text x="455" y="322" text-anchor="middle" font-weight="bold" fill="#222222">Risk reduction: three-step method</text>
<text x="345" y="346" fill="#222222">1. Inherently safe design measures</text>
<text x="345" y="366" fill="#222222">2. Safeguarding and complementary</text>
<text x="345" y="382" fill="#222222"> protective measures</text>
<text x="345" y="402" fill="#222222">3. Information for use</text>
<rect x="330" y="50" width="390" height="84" rx="6" fill="#f3f3f3" stroke="#888888" stroke-width="1" />
<text x="345" y="72" font-weight="bold" fill="#222222">Considered at every step</text>
<text x="345" y="92" fill="#222222">Intended use and reasonably foreseeable misuse</text>
<text x="345" y="110" fill="#222222">All lifecycle phases: transport, installation, setup, operation,</text>
<text x="345" y="126" fill="#222222">tool change, cleaning, maintenance, decommissioning</text>
<line x1="140" y1="94" x2="140" y2="118" stroke="#444444" stroke-width="2" marker-end="url(#rarrow)" />
<line x1="140" y1="164" x2="140" y2="188" stroke="#444444" stroke-width="2" marker-end="url(#rarrow)" />
<line x1="140" y1="234" x2="140" y2="258" stroke="#444444" stroke-width="2" marker-end="url(#rarrow)" />
<line x1="140" y1="304" x2="140" y2="323" stroke="#444444" stroke-width="2" marker-end="url(#rarrow)" />
<line x1="140" y1="395" x2="140" y2="418" stroke="#444444" stroke-width="2" marker-end="url(#rarrow)" />
<text x="152" y="410" fill="#222222" font-size="11">Yes</text>
<line x1="230" y1="360" x2="328" y2="360" stroke="#444444" stroke-width="2" marker-end="url(#rarrow)" />
<text x="270" y="352" fill="#222222" font-size="11">No</text>
<path d="M455,300 L455,142 L242,142" fill="none" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#rarrow)" />
<text x="470" y="230" fill="#444444" font-size="11">Re-check for new hazards</text>
<text x="470" y="246" fill="#444444" font-size="11">created by the measure</text>
</svg>

#### Step 1: Determine the Limits of the Machinery

| Limit | Questions for an End-Effector |
| --- | --- |
| Use limits | Intended workpieces (mass, size, shape, material, surface), cycle rate, payload, intended users and tasks (operators, maintenance, integrators), environment, and foreseeable misuse such as handling an out-of-range part or overriding a sensor |
| Space limits | Reach envelope, finger stroke, swept volume of the tool, operator access points, tool change stand location, clearances to fixtures |
| Time limits | Expected life of seals, cups, springs, and locking elements, maintenance intervals, and storage life of consumables |
| Other limits | Air quality and pressure range, power quality, temperature, wash-down conditions, and interfaces with the robot, the tool changer, and the cell safety system |

#### Step 2: Hazard Identification

Hazards are identified for each lifecycle phase and each task, including manual interventions such as clearing a jam, changing fingers, loading by hand, and cleaning. ISO 12100 groups hazards by type, and the table below shows how those groups appear in end-effectors.

| Hazard Group | End-Effector Examples |
| --- | --- |
| Mechanical: crushing, shearing, trapping | Jaw closing on a hand or finger, scissor action between fingers and fixture, tool unit coming down on a hand at the tool stand |
| Mechanical: impact, drawing-in, entanglement | Moving tool hitting a person, hoses or cables catching on moving parts |
| Mechanical: falling or ejected objects | Workpiece released on loss of grip, tool unit released from the changer, suction cup torn off, finger fracture |
| Mechanical: stored energy | Pressurized circuits, compressed springs, vacuum reservoirs, hose whip on fitting failure |
| Mechanical: sharp edges and parts | Finger tips, burrs, sharp workpieces held by the tool |
| Mechanical: instability and mass | Heavy tool units that are handled manually or that can tip in the stand |
| Electrical | Contact with live parts at tool changer modules, damaged cables, insulation failure |
| Thermal | Hot welding tips, heated tools, cold surfaces from expanding gas |
| Noise | Ejector exhaust, blow-off pulses, high-speed valves |
| Vibration | Resonance of long fingers and heavy tools |
| Radiation | Process-specific (laser, UV curing, welding arc) at process tools |
| Materials and substances | Lubricants, coolant mist, dusts from handled parts, vapors, particles drawn into vacuum |
| Ergonomic | Manual tool changes, awkward postures, handling heavy tools |
| Environmental | Contamination and condensation affecting sensors and valves |
| Control-system related | Wrong tool mounted for the program, unintended release command, loss of lock-state signal, corrupted safety parameters |
| Combinations | A drop caused by simultaneous vacuum loss and a high-acceleration move |

Hazard identification methods include checklists from standards, task analysis, what-if analysis, FMEA, and review of incident and maintenance records. A structured team session that includes design, maintenance, and operators usually finds more than a desk exercise.

#### Step 3: Risk Estimation

Estimate severity from the likely worst credible harm (reversible or irreversible injury, number of persons affected). Estimate probability from exposure, hazardous event likelihood, and avoidance possibilities. Use consistent, written scales so the results can be repeated and reviewed.

#### Step 4: Risk Evaluation

Decide, for each hazard, whether risk reduction is needed. ISO 12100 speaks of adequate risk reduction, and the Directive requires measures to the state of the art. No single numerical limit applies to all machinery, so each organization documents its criteria and justifies them. Matrices can under-rate rare, catastrophic events, so apply engineering judgment on top of the score.

#### Three-Step Risk Reduction Method

| Step | Description | End-Effector Examples |
| --- | --- | --- |
| 1. Inherently safe design | Remove the hazard or reduce risk through design choices | Self-locking or spring-assisted holding so grip is kept on energy loss, limited grip force and speed, rounded finger geometry, positive mechanical lock in the tool changer, coded connectors so tools cannot be fitted wrongly, hose restraints, low-pressure circuits |
| 2. Safeguarding and complementary measures | Guards, protective devices, and measures such as emergency stop and energy isolation | Interlocked guard at manual loading, light curtain at tool stand, safety-rated monitoring of tool lock state, release inhibit logic, lockout and venting provisions |
| 3. Information for use | Instructions, markings, warnings, training requirements | Warnings at pinch points, mass marking, tool-change procedure, grip-force limits, inspection intervals, residual-risk list |

Information for use does not replace steps 1 and 2 where those are feasible. After each measure, re-assess, because the measure can introduce new hazards (for example, a guard that creates a trapping zone).

#### Residual Risk

The risk that remains after all measures must be documented, communicated through the instructions, and accepted by the responsible party with justification. Do not treat "no residual risk" as a normal outcome.

#### Risk Assessment Documentation

At minimum, record:

1. Scope, machine limits, and assumptions (workpieces, cycle, environment)
2. Hazards and hazardous situations by lifecycle phase
3. Risk estimation with the method and scales used
4. Measures chosen (with the step of the three-step method each belongs to)
5. Residual risk and how it is communicated
6. Standards applied and the clauses addressed
7. Verification and validation results
8. Participants, dates, revision, and review triggers

---

### Risk Estimation Methods and Example Code

#### Common Methods

| Method | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Risk matrix | Severity and probability on defined scales, combined into levels | Simple, easy to review | Coarse, can hide low-probability catastrophic events |
| Risk graph | Branching on severity, frequency of exposure, and avoidance, to a required level (used in ISO 13849-1 Annex A to find the required Performance Level) | Directly links to control-system requirement | Requires a defined safety function |
| Numerical scoring | Multiplied or added factor scores | Fine ranking | False precision, scale calibration needed |
| Hybrid | A matrix for screening and a risk graph for safety functions | Practical | Needs a documented procedure |

The following code is vendor-neutral and uses illustrative scales and thresholds. Define and justify your own in the organization's risk assessment procedure.

#### Python: Risk Register and Risk Graph

```python
from dataclasses import dataclass


def risk_level(index: int) -> str:
    """Illustrative thresholds for a 4x4 severity x probability matrix."""
    if index <= 3:
        return "LOW"
    if index <= 6:
        return "MEDIUM"
    if index <= 9:
        return "HIGH"
    return "VERY HIGH"


@dataclass
class Hazard:
    ref: str
    description: str
    severity: int                 # 1 negligible .. 4 catastrophic
    probability: int              # 1 unlikely .. 4 frequent
    measure: str = ""
    residual_severity: int | None = None
    residual_probability: int | None = None

    @property
    def initial_index(self) -> int:
        return self.severity * self.probability

    @property
    def residual_index(self) -> int | None:
        if self.residual_severity is None or self.residual_probability is None:
            return None
        return self.residual_severity * self.residual_probability


# ISO 13849-1 Annex A style risk graph: severity, frequency/duration, possibility of avoidance
_RISK_GRAPH = {
    ("S1", "F1", "P1"): "a", ("S1", "F1", "P2"): "b",
    ("S1", "F2", "P1"): "b", ("S1", "F2", "P2"): "c",
    ("S2", "F1", "P1"): "c", ("S2", "F1", "P2"): "d",
    ("S2", "F2", "P1"): "d", ("S2", "F2", "P2"): "e",
}


def required_pl(s: str, f: str, p: str) -> str:
    """Required Performance Level (PLr) for a safety function."""
    return _RISK_GRAPH[(s, f, p)]


if __name__ == "__main__":
    register = [
        Hazard("H1", "Workpiece released on loss of air supply", 3, 3,
               "Self-locking holding and check valve", 3, 1),
        Hazard("H2", "Jaws crush hand during manual loading", 3, 3,
               "Force-limited fingers and interlocked loading zone", 2, 2),
        Hazard("H3", "Tool unit released from tool changer (12 kg)", 4, 2,
               "Positive mechanical lock and lock-state monitoring", 4, 1),
    ]
    for h in register:
        i, r = h.initial_index, h.residual_index
        line = f"{h.ref}: initial {i} ({risk_level(i)}), residual {r} ({risk_level(r)})"
        if risk_level(r) != "LOW":
            line += " -> document justification and information for use"
        print(line)

    print("PLr S2/F1/P2:", required_pl("S2", "F1", "P2"))
    print("PLr S1/F2/P1:", required_pl("S1", "F2", "P1"))
```

**Output**

```text
H1: initial 9 (HIGH), residual 3 (LOW)
H2: initial 9 (HIGH), residual 4 (MEDIUM) -> document justification and information for use
H3: initial 8 (HIGH), residual 4 (MEDIUM) -> document justification and information for use
PLr S2/F1/P2: d
PLr S1/F2/P1: b
```

A risk graph is applied to a specific safety function implemented by the control system, so the PLr lines above are demonstrations of the lookup and not a determination for H1 to H3. Where a hazard is controlled by passive mechanical design (for example, a spring-loaded lock), no control-system Performance Level applies to it, but the mechanical measure still needs verification.

---

### Functional Safety Inputs for Gripper Controls

Safety-related control functions of an end-effector (for example, "inhibit release unless the robot is at the tool stand", "monitor tool lock state", "stop on loss of vacuum when a load is held") are designed to ISO 13849-1 (Performance Level, PL) or IEC 62061 (Safety Integrity Level, SIL). The required level comes from the risk assessment. The achieved level depends on architecture category, diagnostic coverage, component reliability, common cause failure measures, and systematic fault avoidance. The PFHd value alone does not determine PL.

#### PL Bands

| PL | Average probability of a dangerous failure per hour, $PFH_d$ |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3\times10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3\times10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

#### Reliability Relations

For components that wear by cycles (pneumatic valves, relays, contactors), the mean time to dangerous failure is derived from the manufacturer's $B_{10d}$ value (the number of cycles at which 10% of components fail dangerously):

$$MTTF_d = \frac{B_{10d}}{0.1 \cdot n_{op}}, \qquad n_{op} = \frac{d_{op} \cdot h_{op} \cdot 3600}{t_{cycle}}$$

where $n_{op}$ is the mean number of operations per year, $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day, and $t_{cycle}$ is the mean time between the start of successive cycles in seconds. For several elements in series within a channel:

$$\frac{1}{MTTF_d} = \sum_{i=1}^{n} \frac{1}{MTTF_{d,i}}$$

The standard limits the $MTTF_d$ credited to a channel (commonly 100 years in the 2015 edition), and rules differ between editions. [Unverified] for the 2023 edition, so check the current text when using these values.

#### Python: PL Band Lookup and MTTFd from B10d

```python
_PL_BANDS = [
    ("e", 1e-8, 1e-7),
    ("d", 1e-7, 1e-6),
    ("c", 1e-6, 3e-6),
    ("b", 3e-6, 1e-5),
    ("a", 1e-5, 1e-4),
]


def pl_from_pfhd(pfhd: float) -> str | None:
    """Return the PL band for a PFHd value. This is the quantitative part only;
    architecture category, diagnostic coverage, CCF and systematic measures must also be met."""
    for pl, lo, hi in _PL_BANDS:
        if lo <= pfhd < hi:
            return pl
    return None


def mttfd_from_b10d(b10d: float, d_op: float, h_op: float, t_cycle_s: float):
    n_op = d_op * h_op * 3600.0 / t_cycle_s
    mttfd_years = b10d / (0.1 * n_op)
    return n_op, mttfd_years


print("PL band for PFHd = 4.2e-7:", pl_from_pfhd(4.2e-7))
n_op, mttfd = mttfd_from_b10d(20_000_000, 220, 16, 20)
print(f"n_op = {n_op:,.0f} cycles/year, MTTFd = {mttfd:,.1f} years")
```

**Output**

```text
PL band for PFHd = 4.2e-7: d
n_op = 633,600 cycles/year, MTTFd = 315.7 years
```

The $B_{10d}$ of 20,000,000 cycles is illustrative. Use manufacturer data, and check whether the figure refers to dangerous failures or all failures. The 315.7-year result would be capped when used in a PL calculation.

---

### Energy-Loss Behavior and Grip Force Design Basis

#### Behavior on Loss of Energy

| Gripper Type | Typical Behavior on Energy Loss | Design Measures and Cautions |
| --- | --- | --- |
| Single-acting pneumatic with spring return | Springs drive jaws to a defined position (open or closed depending on design) | Confirm the failure position suits the hazard. A spring-open gripper releases the load on air loss |
| Double-acting pneumatic | Jaws can move or hold depending on valve state and leakage | Use a valve arrangement that retains pressure (for example, a pilot-operated check valve or a lock-position valve), and verify the hold time with leakage |
| Self-locking pneumatic or mechanical lock | A mechanical lock or wedge retains the position | Verify holding force with air removed, check wear, and check for unlock on residual pressure |
| Vacuum with ejector | Vacuum falls when supply air is lost, and holding time depends on volume and leaks | Add a vacuum reservoir with a check valve, monitor vacuum level, and define the allowed motion while vacuum is below threshold |
| Electric with self-locking drive | Holding depends on the mechanism's back-driving resistance or a brake | Verify holding force without power, and check brake wear and release behavior |
| Electric without self-locking | Holds only while energized | Assess the effect of power loss on the load |
| Electromagnetic | Holding force drops with current | Consider permanent-magnet or electro-permanent designs, and verify the residual field on release |
| Electro-permanent or permanent magnetic | Holds without power, release needs a controlled action | Verify the release and ensure it cannot occur unintentionally |
| Tool changer lock | Locking elements may be pneumatically released and mechanically or pneumatically retained | The lock must stay engaged on air loss, release must be inhibited unless the tool is supported in the stand |

The behavior differs by design and manufacturer. Read the datasheet and verify it by test.

#### Required Grip Force

A friction grip needs enough force to hold the part against gravity and the highest acceleration or deceleration it will see. For a part of mass $m$ held by $n$ contact surfaces with friction coefficient $\mu$ and safety factor $S_f$:

$$F_G = \frac{m(g + a_{max})}{\mu \cdot n} \cdot S_f$$

where $F_G$ is the force required per contact surface, $g = 9.81\ \text{m/s}^2$, and $a_{max}$ is the highest acceleration in the direction of load. Form-fit gripping depends less on friction.

**Example**

A part of mass $m = 5\ \text{kg}$, $\mu = 0.3$, $n = 2$, and $S_f = 2$. Normal program acceleration is assumed to be $5\ \text{m/s}^2$, and the assumed peak during an emergency stop or collision stop is $20\ \text{m/s}^2$ (illustrative, take real values from the measured behavior of the cell).

$$F_G(\text{program}) = \frac{5 \times (9.81 + 5)}{0.3 \times 2} \times 2 \approx 247\ \text{N}$$



$$F_G(\text{emergency stop}) = \frac{5 \times (9.81 + 20)}{0.3 \times 2} \times 2 \approx 497\ \text{N}$$

The emergency stop case needs roughly twice the force. A gripper sized only for the normal program can lose the part when the cell stops. Where a very high grip force would create other hazards (crushing, damage to the workpiece), consider form-fit fingers or a lower-acceleration stop strategy.

#### Vacuum Holding Force

$$F_{hold} = \frac{n_{cups} \cdot \Delta p \cdot A_{eff}}{S_f}$$

where $n_{cups}$ is the number of cups, $\Delta p$ is the achieved differential pressure, $A_{eff}$ is the effective sealing area, and $S_f$ is the safety factor. The safety factor for vertical lifting and dynamic motion is usually higher than for horizontal sliding, so use the cup manufacturer's guidance.

---

### Collaborative Applications and End-Effectors

In collaborative operation, the hazard from contact depends on the whole application: the robot, the end-effector, and the workpiece. A gentle robot with a sharp or heavy tool can still injure.

- Most requirements of ISO/TS 15066:2016 on collaborative robot applications are incorporated into ISO 10218-2:2025. That part contains limit values for contact between robot and human. [theresarobotforthat](https://theresarobotforthat.com/?p=1011)[ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)
- Treat the end-effector's geometry (edges, corners, finger closing gaps) and the workpiece (sharp edges, mass) as part of the hazard analysis for each contact scenario, including transient contact and clamping.
- Reduce clamping and trapping risk by design: limited stroke, force-limited jaws, finger geometry that avoids gaps in the range where a body part could enter, and finger covers.
- A change of end-effector, fingers, or workpiece can invalidate the earlier collaborative assessment, so route such changes through change control and re-assess.
- Measured contact force and pressure checks use calibrated measurement devices on the real application. The measuring method and the limit values come from the current text of the standard.

---

### Worked Example: Assessment Extract for a Pneumatic Gripper Cell

Application: a parallel pneumatic gripper carrying 8 kg castings from a manual load station into a machine, with an automatic tool changer swapping a 12 kg tool unit. The scales are the illustrative 4×4 matrix above.

| Ref | Hazard and Situation | Phase | Initial S × P | Measures (step) | Residual S × P | Verification |
| --- | --- | --- | --- | --- | --- | --- |
| H1 | Workpiece released on loss of air supply during transfer, falls near operator | Operation | 3 × 3 = 9 (HIGH) | Step 1: gripper with mechanical self-locking and a pilot-operated check valve. Step 3: instructions state the holding behavior and the inspection interval | 3 × 1 = 3 (LOW) | Air-removal test with the full workpiece mass, measured holding force, and a leak-down test |
| H2 | Jaws close on operator's hand while loading by hand | Manual loading | 3 × 3 = 9 (HIGH) | Step 1: force-limited fingers and reduced closing pressure. Step 2: interlocked loading zone inhibiting the gripper cycle while the zone is occupied. Step 3: pinch-point warnings | 2 × 2 = 4 (MEDIUM) | Closing force measurement, function test of the interlock, and validation of the safety function against its required PL |
| H3 | 12 kg tool unit released from the changer during robot motion | Tool change and operation | 4 × 2 = 8 (HIGH) | Step 1: positive mechanical lock retained without air. Step 2: safety-rated lock-state monitoring and release inhibit unless the tool is in the stand. Step 3: maintenance instructions for lock inspection | 4 × 1 = 4 (MEDIUM) | Air-removal test, drop-protection checks, lock-state signal test, and a wear inspection plan |

Residual risk in H2 and H3 remains MEDIUM under this scale, so the justification and the information for use must be documented. Because both involve severe harm potential, a reviewer might require further measures, such as additional guarding at the tool stand. This is a judgment call that the documented criteria should settle.

---

### Technical File, Declarations, and Marking

#### Technical File Content (Directive, Annex VII)

| Item | Content |
| --- | --- |
| General description | Machine identification, intended use, variants |
| Drawings and diagrams | Overall drawing, control circuit diagrams, pneumatic and electrical schematics, detail drawings as needed to check conformity |
| Calculations and test results | Grip force, strength, stability, thermal, and functional safety calculations |
| Risk assessment | List of applicable EHSRs, measures taken, standards used, residual risks |
| Standards and specifications | Those applied, and the EHSRs they cover |
| Test reports | Measured force, timing, energy-loss, and validation results |
| Instructions | A copy of the instructions for use |
| Declarations | For incorporated machinery, the declarations of incorporation and the assembly instructions |
| Declaration of conformity | A copy |
| Records for series production | Internal measures taken to maintain conformity |

Under the Directive, the technical file is kept at the disposal of the authorities for at least 10 years after the last unit is produced. Retention and content rules under the Regulation should be checked in its annexes. [Unverified] in this reference.

#### Declaration Templates (Directive Annex II Content, Illustrative)

```text
EC DECLARATION OF CONFORMITY (machinery)

1. Manufacturer: [name, address]; authorised representative if any
2. Person authorised to compile the technical file: [name, address in the EU]
3. Machinery: [generic denomination, function, model, type, serial number, commercial name]
4. Statement: The machinery fulfils all relevant provisions of Directive 2006/42/EC
   [and of other applicable directives: list]
5. Harmonised standards applied: [references]
6. Notified body and certificate (where applicable): [name, number]
7. Place, date, identity and signature of the empowered person
```

```text
DECLARATION OF INCORPORATION (partly completed machinery)

1. Manufacturer: [name, address]; authorised representative if any
2. Person authorised to compile the relevant technical documentation: [name, address]
3. Partly completed machinery: [designation, function, model, type, serial number]
4. EHSRs applied and fulfilled: [list]
5. Statement: Relevant technical documentation is compiled per Annex VII Part B, and will be
   transmitted in response to a reasoned request from national authorities
6. Statement: The partly completed machinery must not be put into service until the final machinery
   is declared in conformity
7. Place, date, identity and signature of the empowered person
```

Wording and content under the Regulation differ in terminology (EU declaration of conformity), so use the Regulation's own annex text for products placed on the market from 20 January 2027.

#### CE Marking

CE marking is placed on complete machinery after the declaration of conformity. Partly completed machinery is not CE marked for the Directive. Marking rules also cover legibility, durability, and the presence of other required machine marks.

---

### Instructions and Marking

| Item | Content for End-Effectors |
| --- | --- |
| Machine marking | Manufacturer name and address, designation, series or type, serial number, year of construction, and where applicable CE marking. Mass is marked on heavy parts that are handled with lifting equipment |
| Intended use | Workpiece range, payload, force and speed limits, environment, interfaces |
| Installation and setup | Mounting, tool changer interface, pneumatic and electrical connections, fail-state behavior |
| Operation | Normal and abnormal behavior, effect of emergency stop and energy loss, restart |
| Maintenance | Inspection and replacement intervals, safe cleaning and lubrication, spare parts, lockout and venting |
| Tool change procedure | Safe sequence, supports, stand use, lock verification |
| Residual risks | List and where they are controlled |
| Training and PPE | Required competence and protective equipment |
| Noise and emissions | Measured values or statements where relevant |
| Safety function data | Performance Level or SIL of safety functions, validation and proof-test needs |

Instructions must be in the language(s) required by the destination country. Digital delivery is allowed under the Regulation, as noted above.

---

### Verification and Validation

Verification confirms that the design meets its specification. Validation confirms that the result achieves the intended risk reduction in use.

| Test | Purpose | Notes |
| --- | --- | --- |
| Energy-loss test (air, vacuum, power) | Confirm the load is retained and the tool stays locked | Test with the maximum workpiece mass and in worst-case orientation |
| Emergency stop drop test | Confirm the grip survives emergency-stop deceleration | Use measured stopping behavior of the cell |
| Grip force measurement | Verify force against design and against limits for collaborative contact | Use a calibrated force gauge or load cell |
| Closing speed and force at the pinch point | Verify force limiting | Measure at representative positions |
| Leak-down and hold time | Verify pressure or vacuum retention | Compare to the time needed for the safe state |
| Tool changer lock verification | Confirm lock engagement, lock-state signals, and release inhibit | Include fault cases such as a missing signal |
| Safety function validation | Confirm the function does what the specification states, including fault behavior | Follow ISO 13849-2 or IEC 62061 validation guidance |
| Interlock and guard checks | Confirm inhibiting action and defeat resistance | Test misuse scenarios |
| Endurance and wear test | Confirm life of seals, springs, and locking elements | Establish inspection intervals from the results |
| Environmental checks | Confirm behavior in contamination and temperature range | As defined by the use limits |

Record each test with its setup, measured values, pass criteria, date, and the tool revision.

---

### Modifications and Lifecycle Changes

- Changing the end-effector, fingers, workpiece, payload, speed, or safeguards can change the hazard picture. Run the change through a documented review that triggers risk assessment updates.
- A change that creates new hazards or raises risk may require a new conformity assessment. Under the Regulation, the question of substantial modification and the resulting manufacturer role are defined in the legal text, so assess each case against it.
- Replacing a part with an identical, equivalent one is maintenance, but an "equivalent" part with different timing, force, or fail-state behavior is a design change.
- Keep the risk assessment as a living document linked to configuration and change records, and review it after incidents, near misses, and significant maintenance findings.

---

### Beyond the EU

- National and regional regimes outside the EU differ. Some adopt ISO 10218 as a national standard, and some reference ISO 12100 for risk assessment. Confirm which law applies where the equipment will be used.
- Equipment exported to the EU must meet EU requirements even if the manufacturer is based elsewhere, and importer and authorised representative duties apply.
- Employers in any jurisdiction usually have a duty to assess workplace risk, so a manufacturer's risk assessment supports, but does not replace, the user's own.

---

### Common Mistakes

| Mistake | Consequence | Countermeasure |
| --- | --- | --- |
| Treating risk assessment as end-of-project paperwork | Late redesign, weak documentation | Start at concept stage and iterate |
| Assessing only normal operation | Maintenance and tool-change injuries missed | Cover all lifecycle phases and tasks |
| Using warnings in place of design measures | Non-compliant, less effective | Follow the three-step order |
| Ignoring energy-loss behavior | Dropped loads, unexpected release | Make failure state a design requirement and test it |
| Sizing grip force for normal motion only | Part lost at emergency stop | Use worst-case accelerations |
| Misclassifying the end-effector | Wrong declaration or missing documents | Document the classification rationale |
| Assuming a collaborative robot makes the application safe | Tool or workpiece hazards missed | Assess the full application |
| Using non-cited or outdated standards without justification | Presumption of conformity lost | Check citation status and record the rationale |
| Quoting PL from PFHd alone | Invalid safety function claim | Meet architecture, diagnostics, CCF, and systematic requirements |
| Not re-assessing after tool or workpiece changes | Hazards introduced in the field | Tie change control to the risk assessment |
| Scoring matrices without calibration | Inconsistent decisions | Define scales, thresholds, and review rules |
| Incomplete technical file | Unable to prove conformity | Use a checklist against the Annex VII content |

---

**Conclusion**

The Machinery Directive, and from 20 January 2027 the Machinery Regulation, requires manufacturers to design end-effectors and cells from a documented risk assessment, meet the essential requirements, and prove it in a technical file. ISO 12100 provides the working method: define limits, identify hazards across the lifecycle, estimate and evaluate risk, and reduce it in the order of inherently safe design, safeguarding, and information for use. For tooling, the most consequential design questions concern energy-loss behavior, grip force under worst-case deceleration, tool changer retention, force-limited contact with people, and the safety-related control functions that support these. Classification of the product, current standard editions, and the Regulation's amended provisions should be verified against official sources for each project, and the assessment must be kept alive through change control.

---

**Next Steps**

- Build a hazard checklist for each end-effector family covering all lifecycle phases, including tool change and cleaning.
- Document the classification rationale (machinery, partly completed machinery, interchangeable equipment, or component) for each product you place on the market.
- Add energy-loss, emergency-stop drop, and tool-lock tests to the standard validation procedure, with recorded acceptance criteria.
- Define the risk scales, thresholds, and review rules in a written procedure, and apply them consistently.
- Check the Official Journal and the consolidated Regulation text for current harmonised standards and the amended AI-related provisions before finalizing any technical file.

**Related Topics**

- Functional Safety for End-Effector Controls (ISO 13849-1 and IEC 62061)
- Collaborative Robot Gripper Safety and Contact Force Limiting
- Safeguarding, Interlocks, and Tool Change Stand Design
- Pneumatic and Vacuum System Safety Requirements for Tooling
- Electrical Safety and Wiring Requirements for End-Effectors (IEC 60204-1)
- Technical File Preparation and CE Marking for Robotic Cells
- Management of Change and Safety Revalidation for Robotic Cells
- Cybersecurity Requirements for Safety-Related Tooling Functions
- Safety Standards for Industrial Robots (ISO 10218 Series)