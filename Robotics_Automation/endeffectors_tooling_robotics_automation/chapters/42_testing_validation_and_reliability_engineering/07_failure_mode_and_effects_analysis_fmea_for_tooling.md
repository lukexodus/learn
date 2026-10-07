## Failure Mode and Effects Analysis (FMEA) for Tooling


### Purpose and Scope

Failure Mode and Effects Analysis (FMEA) is a structured, team-based method for identifying how a design or process can fail, what the consequences of each failure would be, and which actions best reduce risk. For end-effectors and tooling in robotics and automation, FMEA is applied to grippers, vacuum cups, tool changers, compliance and collision devices, sensors, process tools (welding torches, dispensing nozzles, screwdriving spindles, deburring tools), cable and hose dress packs, and the pneumatic, electrical, and control interfaces that connect them to the robot.

FMEA serves several purposes in a validation and reliability program:

- **Early risk discovery:** expose weak points while design changes are still inexpensive.
- **Test planning:** identify which failure modes need verification by repeatability, endurance, environmental, or vibration testing, and which detection controls are credible.
- **Prioritization:** direct limited engineering effort toward the highest-risk items.
- **Knowledge capture:** record design rationale, lessons learned, and links to field data.
- **Compliance support:** provide documented evidence for quality systems and safety risk assessments.

FMEA is a qualitative-to-semi-quantitative technique. It does not by itself calculate reliability, and rating scales, thresholds, and results depend on the team, the organization's rating tables, and the data available. Values and examples in this topic are illustrative.

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Failure mode** | The manner in which an item fails to perform its intended function (for example "jaw does not close fully") |
| **Failure effect** | The consequence of the failure at the local level, next higher level, and end level (system or user) |
| **Failure cause** | The underlying reason for the failure mode (design, material, manufacturing, assembly, usage, environment) |
| **Failure mechanism** | The physical, chemical, or other process producing the failure (fatigue, wear, corrosion, creep) |
| **Function** | The intended task of an item, stated as a verb plus noun with a measurable requirement |
| **Severity (S)** | Rating of the seriousness of the effect |
| **Occurrence (O)** | Rating of the likelihood that a cause will occur and produce the failure mode |
| **Detection (D)** | Rating of the ability of current controls to detect the cause or failure mode before the effect reaches the customer or hazard |
| **Prevention control** | Measure that reduces the likelihood of the cause occurring |
| **Detection control** | Measure that discovers the cause or failure mode (test, inspection, sensor, monitoring) |
| **RPN** | Risk Priority Number, the product $S\times O\times D$ |
| **Action Priority (AP)** | High, Medium, or Low priority category assigned from the S, O, D combination (AIAG-VDA method) |
| **Criticality** | Combination of severity and probability, used in FMECA |
| **FMECA** | FMEA extended with a quantitative criticality analysis |
| **DFMEA** | Design FMEA, analyzing a product design |
| **PFMEA** | Process FMEA, analyzing a manufacturing or assembly process |
| **Special characteristic** | Product or process characteristic carrying elevated safety, regulatory, or fit and function significance |

### Standards and Guidance Landscape

| Standard | Topic | Relevance |
| --- | --- | --- |
| **IEC 60812** | Failure modes and effects analysis (FMEA and FMECA) | General international FMEA and FMECA procedure, including criticality analysis and RPN discussion |
| **AIAG & VDA FMEA Handbook** (first edition 2019) | Harmonized DFMEA and PFMEA method with seven-step approach and Action Priority | Widely used in automotive, applicable to automated tooling and assembly processes |
| **SAE J1739** | Potential FMEA | Earlier US automotive guidance (superseded in practice by the AIAG-VDA approach in many organizations) [Unverified: current status varies by customer] |
| **MIL-STD-1629A** | Procedures for performing an FMECA | Military method, withdrawn from active status but still referenced as legacy guidance [Unverified: current status] |
| **ISO 12100** | Safety of machinery: risk assessment and risk reduction | Hazard-based risk assessment for machinery, complements FMEA for safety-related effects |
| **ISO 10218-1 / -2** | Industrial robot safety | Safety requirements for robots and robot systems, including tooling hazards (check the edition in force) |
| **ISO/TS 15066** | Collaborative robots | Contact force and pressure considerations for collaborative end-effectors |
| **ISO 13849-1** | Safety-related parts of control systems | Performance level, $B_{10D}$, diagnostic coverage for safety functions such as part-hold or tool-lock monitoring |
| **IEC 61508 / IEC 62061** | Functional safety | Safe failure fraction, diagnostic coverage, and failure classification for safety functions |
| **ISO 14971** | Application of risk management to medical devices | Relevant for tooling in medical device manufacturing or handling contexts [Unverified: applicability depends on product] |
| **IEC 61025** | Fault tree analysis | Companion top-down method |
| **IEC 61078** | Reliability block diagrams | Companion system-level reliability modeling |
| **IEC 61649 / IEC 61710** | Weibull analysis and power law model | Supplying occurrence data from life tests |
| **ISO 9001 / IATF 16949** | Quality management systems | Require risk-based thinking and FMEA in some sectors |
| **ISO 14539 / ISO 11593** | Gripper and tool changer vocabulary and characteristics | Reference for function and characteristic definitions |
| **ISO 9283** | Manipulating industrial robot performance criteria | Source of pose and path performance functions for tooling analysis |

Always confirm the edition and the rating tables required by the customer or the organization, because severity, occurrence, and detection scales and priority rules differ between methods and between companies.

### FMEA Types in the Tooling Lifecycle

| Type | Scope | Typical timing | Typical tooling examples |
| --- | --- | --- | --- |
| **Concept FMEA** | Early architecture and technology choices | Concept phase | Gripper principle selection (parallel jaw, vacuum, magnetic, soft) |
| **System FMEA** | Interaction between end-effector, robot, controller, and utilities | Architecture phase | End-effector plus robot plus pneumatic supply plus safety circuit |
| **Design FMEA (DFMEA)** | Product design: components, interfaces, materials | Detailed design | Jaw geometry, seal selection, tool changer locking mechanism |
| **Process FMEA (PFMEA)** | Manufacturing, assembly, setup, or the automated process the tool performs | Process design and commissioning | Tool assembly, calibration, part gripping and placement process, tool change sequence |
| **Maintenance FMEA** | Failure modes arising from service, wear-part replacement, and inspection | Support planning | Seal replacement errors, incorrect lubrication, wrong consumable fitted |
| **Software or control FMEA** | Control logic, parameters, sensor interpretation | Software design | Grip-force parameter errors, sensor thresholds, tool recognition logic |
| **Hazard-oriented analysis (safety FMEA)** | Failure modes leading to injury or machine damage | Design and validation | Part drop above a person, tool unlocked during motion |

A DFMEA addresses what the tool is, and a PFMEA addresses how the tool is built or what process it performs. Tooling often needs both: a DFMEA for the gripper design and a PFMEA for the grip-and-place process in which the gripper is used.

### The Seven-Step AIAG-VDA Approach

The harmonized method organizes the work into three stages and seven steps.

| Stage | Step | Content |
| --- | --- | --- |
| System analysis (planning and preparation) | 1. Planning and preparation | Define scope, boundaries, team, schedule, tools, rating tables, and inclusions or exclusions (InTent, Timing, Team, Tasks, Tools: the "5T") |
|  | 2. Structure analysis | Break the item into system elements and interfaces, producing a structure tree or block diagram |
|  | 3. Function analysis | Assign functions and requirements to structure elements, and link them in function networks |
| Failure analysis and risk mitigation | 4. Failure analysis | Define failure modes, effects, and causes as a failure chain (failure net) |
|  | 5. Risk analysis | Identify current prevention and detection controls and rate S, O, D, then determine Action Priority |
|  | 6. Optimization | Define, assign, and track actions, then re-rate after implementation |
| Reporting | 7. Results documentation | Summarize and communicate results, conclusions, and commitments |

(svg_diagram) shows the seven-step flow.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Seven-Step FMEA Method (svg_diagram)</title>
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Seven-Step FMEA Method (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<rect x="20" y="60" width="150" height="50" rx="6" fill="#eef3fa" stroke="#444444" /><text x="95" y="82">1. Planning and</text><text x="95" y="98">preparation</text>
<rect x="195" y="60" width="150" height="50" rx="6" fill="#eef3fa" stroke="#444444" /><text x="270" y="82">2. Structure</text><text x="270" y="98">analysis</text>
<rect x="370" y="60" width="150" height="50" rx="6" fill="#eef3fa" stroke="#444444" /><text x="445" y="82">3. Function</text><text x="445" y="98">analysis</text>
<rect x="545" y="60" width="150" height="50" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="620" y="82">4. Failure</text><text x="620" y="98">analysis</text>
<rect x="545" y="160" width="150" height="50" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="620" y="182">5. Risk</text><text x="620" y="198">analysis</text>
<rect x="370" y="160" width="150" height="50" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="445" y="182">6. Optimization</text><text x="445" y="198">(actions)</text>
<rect x="195" y="160" width="150" height="50" rx="6" fill="#eafaf1" stroke="#444444" /><text x="270" y="182">7. Results</text><text x="270" y="198">documentation</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none" marker-end="url(#f1)">
<line x1="170" y1="85" x2="193" y2="85" /><line x1="345" y1="85" x2="368" y2="85" /><line x1="520" y1="85" x2="543" y2="85" />
<line x1="620" y1="110" x2="620" y2="158" />
<line x1="545" y1="185" x2="522" y2="185" /><line x1="370" y1="185" x2="347" y2="185" />
</g>
<path d="M 445 160 L 445 135 L 130 135 L 130 112" fill="none" stroke="#999999" stroke-width="2" stroke-dasharray="5 4" marker-end="url(#f1)" />
<text x="290" y="130" font-family="sans-serif" font-size="11" fill="#555555">Iterate: update after actions, design changes, or field data</text>
<text x="360" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">FMEA is a living document, revisited whenever the design, process, or operating conditions change.</text>
</svg>

### Step 1: Planning and Preparation

Define the analysis before starting the worksheet.

- **Intent (purpose):** what decision the FMEA supports (design release, process validation, test planning, safety case).
- **Boundary and scope:** which elements are in scope (for example gripper, tool changer, dress pack) and which are outside (robot arm, cell controller), with the interfaces explicitly listed.
- **Baseline and lessons learned:** carry over analyses from similar tools, field returns, warranty data, and test failures.
- **Team:** a cross-functional group, typically including design, manufacturing, quality, test and validation, maintenance or service, controls and software, safety, and application engineering. Customers or integrators contribute realistic duty cycle and environment information.
- **Timing and tasks:** milestones aligned with design gates so actions can still be implemented.
- **Tools and rating tables:** the severity, occurrence, and detection scales, the Action Priority rules, and the worksheet format are agreed up front and used consistently.
- **Operating profile:** payload, cycle rate, duty cycle, environment (temperature, dust, chemicals), and expected life, since occurrence ratings depend on them. These parameters are the same ones used in repeatability, endurance, environmental, and vibration tests.

### Step 2: Structure Analysis

Decompose the item into a hierarchy. A structure tree for a pneumatic parallel gripper with a quick-change interface might look as follows.

```plaintext
End-Effector System
├── Mechanical interface (ISO 9409-1 flange adapter)
├── Tool changer (master and tool plate)
│   ├── Locking mechanism (piston, balls, cam)
│   ├── Position and lock sensing
│   └── Utility pass-through (air, signal, power)
├── Gripper module
│   ├── Housing and guides
│   ├── Drive (piston, seals, valve interface)
│   ├── Jaws and fingers (interchangeable)
│   ├── Grip force and position sensing
│   └── Fasteners and locating features
├── Cabling and tubing (dress pack, strain relief)
└── Interface to environment
    ├── Part (workpiece)
    ├── Robot controller and I/O
    └── Utility supply (compressed air, power)
```

Interfaces deserve explicit attention, because many tooling failures occur at interfaces: mechanical (bolts, dowels, tool plate), fluid (air connections, seals), electrical (connectors, shielding), software (signals, parameters), and with the environment (part variation, contamination, heat). A block diagram or boundary diagram showing inputs, outputs, energy flows, and interfaces supports this step. P-diagrams (parameter diagrams) add noise factors (temperature, dust, supply variation, part tolerance, operator handling), control factors, and error states.

### Step 3: Function Analysis

State each function as a verb plus noun plus measurable requirement, then link functions upward and downward through the structure.

| Level | Example function |
| --- | --- |
| System | Hold part securely and place it within ±0.1 mm at the target |
| Gripper module | Generate a clamping force of 80 N to 120 N and center the part within ±0.05 mm |
| Jaw | Transmit grip force without deformation over the rated life |
| Drive seals | Retain air pressure and prevent leakage above a limit |
| Tool changer | Lock the tool plate with a holding force exceeding the rated payload times a safety factor, and release on command |
| Sensor | Signal "part present" and "jaws closed" reliably, with a response time below a limit |
| Dress pack | Supply air and signals through the full range of motion without fatigue failure |

Good function statements include the requirement values and conditions, because a failure mode is simply the loss, degradation, intermittent behavior, or unintended execution of a function. The numerical values above are illustrative.

### Step 4: Failure Analysis

For each function, systematically derive failure modes, then the effects and causes, forming a failure chain.

#### Generic Failure Mode Categories

For each function ask whether it can be:

| Category | Example for a gripper function "Clamp part" |
| --- | --- |
| No function (loss) | Jaws do not close |
| Partial or degraded function | Grip force too low, stroke incomplete |
| Excessive function | Grip force too high, part crushed |
| Intermittent function | Grip force fluctuates, sensor flickers |
| Delayed function | Closing time too long |
| Unintended function | Jaws open without command (loss of air) |
| Drift over time | Grip force decays with wear |
| Wrong direction or sequence | Tool unlocked while robot is moving |

#### Effects Hierarchy

State effects at three levels:

| Level | Meaning | Example (part drop) |
| --- | --- | --- |
| Local | At the failing element | Jaws open |
| Next higher level | At the assembly or station | Part falls, cycle stops |
| End effect | At the system, user, or safety level | Damaged part, scrap, possible injury or collision |

Severity is rated on the worst credible end effect.

#### Causes

Causes are phrased as specific, actionable conditions linked to a mechanism, not vague statements like "poor quality". Typical cause families for tooling:

| Family | Examples |
| --- | --- |
| Design | Inadequate fillet radius, insufficient preload, undersized seal, resonance in the operating range |
| Material | Wrong elastomer for fluid, unsuitable heat treatment, polymer prone to stress cracking |
| Manufacturing and assembly | Wrong torque, missing locking compound, burr, seal damaged during installation, contaminated grease |
| Operation | Overload, wrong payload entered, part out of tolerance, collision, incorrect parameters |
| Maintenance | Missed lubrication, wrong spare, seal installed upside-down |
| Environment | Dust, coolant, spatter, temperature extremes, humidity, vibration |
| Supply and utilities | Pressure drop, wet air, voltage sag |
| Software and control | Wrong threshold, timing error, missing interlock |
| Wear and ageing | Seal wear, jaw wear, spring fatigue, guide play, fretting at tool changer |

Mechanisms from fatigue, wear, environmental, and vibration studies (fatigue cracking at fillets, seal hardening at low temperature, fastener loosening under transverse vibration, condensation faults, vacuum cup abrasion, tool changer fretting) populate the cause list, and results from the corresponding tests feed back into the analysis.

#### Failure Chain Example

```plaintext
Function: Retain part during transfer (grip force ≥ 80 N)
Failure mode: Grip force below requirement
Effect (local): Jaw clamping pressure reduced
Effect (higher level): Part slips or drops during acceleration
Effect (end): Dropped part, line stoppage, possible hazard below path
Cause: Piston seal worn, leakage across the piston
Mechanism: Abrasive wear accelerated by particle contamination
```

### Step 5: Risk Analysis

#### Controls

For each cause, list:

- **Current prevention controls:** design standards, material selection, derating, lubrication specification, poka-yoke, sealing and wiper design, and validated maintenance intervals.
- **Current detection controls:** tests and monitoring that would reveal the cause or failure mode, such as endurance and environmental test results, in-process grip-force checks, pressure decay monitoring, jaw-position sensing, tool-lock sensing, vision inspection, and periodic reference-artifact verification.

Prevention controls influence the Occurrence rating, and detection controls influence the Detection rating. Mixing them up is a frequent error.

#### Severity, Occurrence, Detection Scales

Ratings use a 1 to 10 scale, where 10 is worst for S and O, and 10 means poor detection for D. The following tables are illustrative, and the organization's approved tables govern.

| S | Illustrative severity criterion |
| --- | --- |
| 10 | Hazard to people without warning, or regulatory non-compliance |
| 9 | Hazard to people with warning, or major regulatory concern |
| 7 to 8 | Loss of primary function, line down for an extended period, major damage |
| 4 to 6 | Degraded function, rework or scrap, short stoppage |
| 2 to 3 | Minor nuisance, no effect on function or output |
| 1 | No discernible effect |

| O | Illustrative occurrence criterion (based on cause likelihood over the design life) |
| --- | --- |
| 9 to 10 | Very high, failure almost certain or no prevention control |
| 7 to 8 | High, repeated failures in similar designs |
| 4 to 6 | Moderate, occasional failures in similar designs |
| 2 to 3 | Low, isolated failures, controls proven effective |
| 1 | Extremely low, failure eliminated through preventive control |

| D | Illustrative detection criterion |
| --- | --- |
| 9 to 10 | No detection control, or detection not reliable |
| 7 to 8 | Detection by manual or indirect means, low confidence |
| 4 to 6 | Detection by validated test or inspection with moderate capability |
| 2 to 3 | Automated detection with high capability and proven reliability |
| 1 | Cause cannot occur, or detection is certain before the effect |

Occurrence ratings are best linked to data when it exists. A cause's cumulative failure probability over a stated life can be taken from life testing (for example the Weibull $F(t)$ evaluated at the design life), and then mapped to the occurrence table. The conversion must follow the organization's table, since probability bands differ.

#### Risk Priority Number

The classical approach multiplies the three ratings:

$$RPN=S\times O\times D$$

with range 1 to 1000. The RPN has well-known weaknesses, so it should be used with care:

- Different combinations give the same product but very different risk (for example $S=9,O=2,D=2$ gives 36, while $S=3,O=4,D=3$ also gives 36, though the first is far more critical).
- The scales are ordinal, so multiplication has no rigorous meaning.
- Small rating changes cause large RPN swings, and ranking is sensitive to subjective scoring.
- Detection is often over-weighted compared with prevention.

Practices that reduce these issues include always reviewing high-severity items regardless of RPN, examining the individual S, O, and D values, and treating RPN thresholds (for example action required above 100) as organization-specific conventions rather than universal limits [Unverified: threshold values vary by company and customer].

#### Action Priority (AP)

The AIAG-VDA handbook replaces RPN thresholds with a rule table that maps $(S,O,D)$ to a priority of High (H), Medium (M), or Low (L), weighting severity first, then occurrence, then detection.

| Priority | Meaning |
| --- | --- |
| **H (High)** | Action must be identified and implemented, or the team must justify why the current controls are adequate |
| **M (Medium)** | Action should be identified, or justification given |
| **L (Low)** | Action may be identified, with no mandatory justification |

The principle is that very high severity items with non-trivial occurrence or detection weakness are High, even when RPN would be low. The exact lookup table is defined in the handbook, and the correct table for the edition in use should be applied rather than reconstructed from memory [Unverified for any specific rating combination].

#### Criticality Analysis (FMECA)

IEC 60812 describes a quantitative criticality extension. For a failure mode, the mode criticality number is:

$$C_m=\beta\,\alpha\,\lambda_p\,t$$

where $\beta$ is the conditional probability that the effect occurs given the failure mode, $\alpha$ is the failure mode ratio (fraction of the item's failures attributable to this mode), $\lambda_p$ is the item failure rate, and $t$ is the operating time or cycles. The item criticality number is the sum over modes:

$$C_r=\sum_{m}C_m$$

For cycle-based wear-out items the failure rate is not constant, so the failure probability over the life should be taken from a Weibull model rather than the constant-rate form [Unverified for any specific component]. FMECA requires credible failure rate and mode distribution data, and handbook data should be used cautiously for mechanical tooling.

(svg_diagram) shows how severity, occurrence, and detection combine into a prioritization.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="100%" role="img" aria-labelledby="t2">
<title id="t2">Severity vs Occurrence Risk Matrix (svg_diagram)</title>
<rect width="640" height="330" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Severity vs Occurrence Risk Matrix (svg_diagram)</text>
<g stroke="#444444" stroke-width="1">
<rect x="110" y="50" width="120" height="70" fill="#f9e79f" /><rect x="230" y="50" width="120" height="70" fill="#f5b7b1" /><rect x="350" y="50" width="120" height="70" fill="#f1948a" />
<rect x="110" y="120" width="120" height="70" fill="#d5f5e3" /><rect x="230" y="120" width="120" height="70" fill="#f9e79f" /><rect x="350" y="120" width="120" height="70" fill="#f5b7b1" />
<rect x="110" y="190" width="120" height="70" fill="#d5f5e3" /><rect x="230" y="190" width="120" height="70" fill="#d5f5e3" /><rect x="350" y="190" width="120" height="70" fill="#f9e79f" />
</g>
<g font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">
<text x="170" y="90">M</text><text x="290" y="90">H</text><text x="410" y="90">H</text>
<text x="170" y="160">L</text><text x="290" y="160">M</text><text x="410" y="160">H</text>
<text x="170" y="230">L</text><text x="290" y="230">L</text><text x="410" y="230">M</text>
<text x="170" y="278">Low O</text><text x="290" y="278">Medium O</text><text x="410" y="278">High O</text>
<text x="90" y="90" text-anchor="end">High S</text><text x="90" y="160" text-anchor="end">Medium S</text><text x="90" y="230" text-anchor="end">Low S</text>
<text x="290" y="305">Occurrence</text>
</g>
<text x="500" y="160" font-family="sans-serif" font-size="11" fill="#555555">Schematic only.</text>
<text x="500" y="176" font-family="sans-serif" font-size="11" fill="#555555">Detection modifies</text>
<text x="500" y="192" font-family="sans-serif" font-size="11" fill="#555555">priority within a cell.</text>
</svg>

### Step 6: Optimization

For each High (and where justified Medium) priority item, define actions that reduce risk, in a preferred order:

1. **Eliminate or reduce severity by design change.** Design the failure out or limit the consequence (for example a spring-loaded or self-locking mechanism so the part is retained on loss of air, a mechanical backup for the tool changer lock). Severity can only be changed by design, not by controls.
2. **Reduce occurrence through prevention.** Improve materials, geometry, sealing, derating, lubrication, protective covers, preload control, and manufacturing process capability.
3. **Improve detection.** Add sensing and monitoring (grip-force sensing, vacuum-level monitoring, pressure decay, tool-lock proximity sensing, current monitoring, vision check, condition monitoring), or strengthen validation testing.
4. **Procedural and maintenance controls.** Inspection intervals, replacement schedules, and operator instructions, which are generally weaker than design controls.

Each action is assigned an owner and a target date, and after implementation the ratings are re-evaluated (S, O, D after action) with evidence such as test results, which is verified rather than assumed. An action is closed only when its effectiveness has been confirmed.

#### Typical Tooling Actions Linked to Validation Testing

| Failure concern | Typical verification |
| --- | --- |
| Positioning scatter, grip centering | Repeatability and accuracy testing (ISO 9283, tool changer repositioning) |
| Wear-out of seals, guides, jaws | Life-cycle and endurance testing with Weibull analysis |
| Seal hardening, corrosion, ESC, condensation | Environmental testing (temperature, humidity, dust, chemicals) |
| Resonant fatigue, loosening, collision damage | Vibration and shock testing, modal testing |
| Safety function reliability | $B_{10D}$ data, diagnostic coverage, ISO 13849-1 evaluation |

Test results close the loop. A failure observed in testing that was not in the FMEA indicates a gap in the analysis, and a failure mode with no failures after sufficient testing supports a lower occurrence rating, provided the test represented the real stress.

### Worked Example: Pneumatic Parallel Gripper DFMEA (Excerpt)

**Example**

Item: pneumatic parallel gripper used to transfer metal brackets (illustrative values only).

| Function | Failure mode | Effect (end) | S | Cause | Prevention control | O | Detection control | D | AP (illustrative) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Hold part during transfer (≥ 80 N) | Grip force too low | Part dropped over operator walkway, possible injury | 9 | Piston seal wear and leakage | Seal material selected per fluid and temperature, scraper ring, air filtration spec | 4 | Pressure-decay and grip-force monitoring each cycle | 3 | H (severity 9, so review mandatory) |
| Hold part during transfer | Jaws open on loss of air pressure | Part dropped, damage, line stop | 8 | Supply pressure drop | Pressure switch and reserve volume | 4 | Pressure monitoring with stop | 3 | M to H |
| Hold part during transfer | Grip force too low | Part dropped | 9 | Wrong grip pressure parameter set | Parameter lock and recipe verification | 3 | Grip-force verification at start of shift | 5 | H |
| Center part within ±0.05 mm | Part off-center | Misplacement, assembly rework | 5 | Jaw guide wear and play | Hardened guides, lubrication plan | 5 | Periodic play measurement | 6 | M |
| Transmit grip force without damage | Jaw fatigue crack | Jaw breaks, part dropped | 8 | Stress concentration at fillet, resonance in process | FE analysis, fillet radius, shot peening | 3 | Endurance test, vibration test, modal test | 4 | M |
| Lock tool plate with ≥ 3× payload force | Tool unlocks during motion | Tool falls, collision | 10 | Lock piston air loss with no mechanical backup | Mechanical locking with spring or self-locking | 2 | Lock-position sensing with robot interlock | 2 | H (severity 10) |

Observations from this excerpt:

- Rows with severity 9 or 10 must be reviewed even when occurrence and detection ratings are favorable, which is the reason why the AP method is preferred over RPN thresholds.
- The same "grip force too low" mode has different causes with different controls, so causes are rated individually.
- The tool-lock row shows the preferred action: a design change (mechanical backup) lowers occurrence and the consequence, instead of relying only on detection.
- Several detection controls reference test programs already identified as necessary in the validation plan.

#### Python Script for Ranking and Weibull-Based Occurrence

The following script ranks rows by RPN and by a simple severity-first rule, and shows how a Weibull life model can feed an occurrence estimate. The severity-first rule below is a simplified teaching rule and not the official AIAG-VDA Action Priority table.

```python
import math

def rpn(s, o, d):
    return s * o * d

def severity_first_priority(s, o, d):
    """Simplified teaching rule, NOT the official AIAG-VDA AP table."""
    if s >= 9:
        return "H"
    if s >= 7 and (o >= 4 or d >= 5):
        return "H"
    if s >= 7:
        return "M"
    if rpn(s, o, d) >= 100:
        return "M"
    return "L"

def weibull_cdf(t, beta, eta):
    """Cumulative failure probability at life t."""
    return 1.0 - math.exp(-((t / eta) ** beta))

def zero_failure_units(confidence, reliability):
    return math.ceil(math.log(1.0 - confidence) / math.log(reliability))

rows = [
    ("Grip force low: seal wear",          9, 4, 3),
    ("Jaws open on air loss",              8, 4, 3),
    ("Grip force low: wrong parameter",    9, 3, 5),
    ("Part off-center: guide wear",        5, 5, 6),
    ("Jaw fatigue crack",                  8, 3, 4),
    ("Tool unlocks during motion",        10, 2, 2),
]

print(f"{'Mode':36s} S  O  D  RPN  Priority")
for name, s, o, d in sorted(rows, key=lambda r: (-r[1], -rpn(*r[1:]))):
    print(f"{name:36s} {s:<2d} {o:<2d} {d:<2d} {rpn(s, o, d):<4d} {severity_first_priority(s, o, d)}")

# Cumulative failure probability at a 3-million-cycle design life
# for an assumed Weibull seal model (beta=2.6, eta=5.4 million cycles)
p = weibull_cdf(3.0, 2.6, 5.4)
print(f"\nSeal wear F(3 Mcycles) = {p:.3f}")
print(f"Zero-failure units for R=0.90, C=0.90: {zero_failure_units(0.90, 0.90)}")
```

**Output**

```text
Mode                                 S  O  D  RPN  Priority
Tool unlocks during motion           10 2  2  40   H
Grip force low: wrong parameter      9  3  5  135  H
Grip force low: seal wear            9  4  3  108  H
Jaws open on air loss                8  4  3  96   H
Jaw fatigue crack                    8  3  4  96   M
Part off-center: guide wear          5  5  6  150  M

Seal wear F(3 Mcycles) = 0.205
Zero-failure units for R=0.90, C=0.90: 22
```

The printed digits can differ slightly in rounding, so confirm by running the script. The Weibull parameters are assumed for illustration, and the mapping from $F(t)$ to an occurrence rating must follow the organization's occurrence table.

### Common Tooling Failure Modes Library

| Component | Typical failure modes | Typical causes | Typical detection and verification |
| --- | --- | --- | --- |
| Parallel and angular grippers | Low grip force, incomplete stroke, jaw play, jaw cracking | Seal wear, contamination, guide wear, fatigue, wrong pressure | Force and stroke monitoring, endurance and vibration tests |
| Vacuum grippers | Vacuum loss, part drop, cup tearing, clogged filters | Cup wear, porous parts, dirty filters, leaks, supply fault | Vacuum-level sensing with threshold, cup inspection, dust tests |
| Magnetic grippers | Part release at power loss, residual magnetism | Power failure, contamination, part geometry | Power-failure behavior test, residual force check |
| Soft and adaptive grippers | Membrane rupture, creep, loss of stiffness | Fatigue, chemical attack, temperature | Cycle and chemical tests |
| Tool changers | Failure to lock, failure to unlock, repositioning scatter, air leakage, signal loss | Wear, fretting, contamination, piston seal wear, bent pins | Lock sensing, repositioning repeatability tests, cycle life tests |
| Compliance and collision devices | Failure to trip, false trip, failure to reset | Spring fatigue, wrong setting, contamination | Trip-force verification, collision tests |
| Force and torque sensors | Offset drift, overload damage, noise | Creep, overload, EMI, temperature | Zero checks, overload protection, calibration |
| Proximity and position sensors | False signal, missed signal | Misalignment, contamination, vibration | Redundant sensing, test-part checks |
| Welding tools and torches | Wire feed errors, contact tip wear, cable damage, spatter fouling | Consumable wear, heat, flex fatigue | Consumable counters, current monitoring |
| Dispensing and gluing tools | Clogging, dripping, flow variation, stringing | Material curing, wear, pressure variation | Flow and pressure monitoring, purge routines |
| Screwdriving and nutrunning tools | Torque error, cross-threading, bit wear | Wear, misalignment, parameter error | Torque-angle monitoring, bit life counter |
| Deburring and machining tools | Tool wear, chatter, compliance failure | Wear, process variation | Force monitoring, tool life management |
| Dress packs (cables and hoses) | Conductor break, kinks, leaks, abrasion, snagging | Flex fatigue, wrong bend radius, wrong routing | Flex-life test, inspection, signal diagnostics |
| Quick-connect fittings and valves | Leaks, stuck valves, wrong routing | Seal wear, contamination, assembly error | Pressure-decay test, assembly poka-yoke |
| Fasteners and joints | Loosening, fatigue, preload loss | Vibration, wrong torque, thermal cycling | Torque audit, locking features, vibration test |
| Control and software | Wrong parameters, timing errors, lost interlock | Human error, version mismatch | Recipe lock, version control, simulation and test |

### Safety-Related Failure Modes

For failure modes with potential harm to people, FMEA is combined with hazard-based risk assessment (ISO 12100) and functional safety methods. Typical safety-relevant tooling functions include part retention on loss of power or air, tool-changer lock monitoring, collision protection, force and pressure limiting in collaborative applications (ISO/TS 15066), and safe state on fault.

- Failure modes with effects on safety receive top severity and are tracked to resolution regardless of RPN or AP.
- A single-channel safety function whose failure causes a hazard may need a redundant architecture or diagnostics, evaluated with performance level and $B_{10D}$ concepts from ISO 13849-1.
- For wearing safety components, the mean time to dangerous failure is estimated from:

$$MTTF_D=\frac{B_{10D}}{0.1\,n_{op}}$$

where $n_{op}$ is the mean number of annual operations, with the exact use governed by the standard edition in force.

- FMEA identifies single-point failures effectively but is weak at capturing multiple simultaneous failures and common-cause failures, so complementary methods are applied for those cases, such as fault tree analysis (IEC 61025) and common-cause analysis (for example beta-factor assessment).

### Combining FMEA with Other Methods

| Method | Relationship to FMEA |
| --- | --- |
| **Fault Tree Analysis (FTA)** | Top-down, starts from a hazardous event and finds combinations of causes. Complements FMEA's bottom-up view and handles multiple failures |
| **Reliability Block Diagrams (RBD)** | Models system reliability with series and parallel structures, using failure data from tests |
| **HAZOP / hazard analysis** | Deviation-based safety analysis of processes, generating scenarios to feed severity ratings |
| **Event Tree Analysis** | Evaluates consequence branches after an initiating failure |
| **P-diagram and boundary diagram** | Provide inputs for function and noise-factor identification |
| **Design Verification Plan and Report (DVP&R)** | Links each failure mode and cause to specific verification tests |
| **Control Plan** | Carries PFMEA controls into production monitoring |
| **8D / root cause analysis** | Field and test failures are analyzed and the FMEA updated |
| **Reliability growth and Weibull analysis** | Provides occurrence data and validates assumptions |
| **Condition monitoring** | Implements detection controls and supplies field data |

For a series system of $k$ independent elements, the reliability at time $t$ is:

$$R_{sys}(t)=\prod_{i=1}^{k}R_i(t)$$

so a gripper with several single-point failure modes has a system reliability lower than its weakest mode. FMEA findings supply the list of elements, and test data supply each $R_i(t)$.

(svg_diagram) shows the relation between FMEA and other validation activities.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 290" width="100%" role="img" aria-labelledby="t3">
<title id="t3">FMEA and Validation Feedback Loop (svg_diagram)</title>
<rect width="700" height="290" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">FMEA and Validation Feedback Loop (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<rect x="270" y="50" width="160" height="50" rx="6" fill="#eef3fa" stroke="#444444" /><text x="350" y="72">FMEA (DFMEA / PFMEA)</text><text x="350" y="88">risks and priorities</text>
<rect x="500" y="130" width="170" height="50" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="585" y="152">Validation test plan</text><text x="585" y="168">(DVP&amp;R)</text>
<rect x="270" y="210" width="160" height="50" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="350" y="232">Tests: accuracy, life,</text><text x="350" y="248">environment, vibration</text>
<rect x="30" y="130" width="170" height="50" rx="6" fill="#eafaf1" stroke="#444444" /><text x="115" y="152">Design changes and</text><text x="115" y="168">control plan</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none" marker-end="url(#v1)">
<line x1="430" y1="75" x2="585" y2="128" /><line x1="585" y1="180" x2="432" y2="232" /><line x1="270" y1="235" x2="115" y2="182" /><line x1="115" y1="130" x2="270" y2="78" />
</g>
<text x="350" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Test results and field data update occurrence and detection ratings, closing the loop.</text>
</svg>

### Facilitation and Team Practice

- **Prepare worksheets in advance** from structure and function analyses, so sessions focus on failure analysis and rating.
- **Rate causes, not modes:** each cause gets its own O and D, while S belongs to the effect.
- **Use evidence:** reference test results, field returns, and design calculations when assigning O and D, and flag unsupported ratings.
- **Avoid rating inflation and deflation:** calibrate scales through example anchors, and have a facilitator challenge unjustified low ratings.
- **Keep effects realistic but include the worst credible case** for severity.
- **Timebox and manage scope:** divide large tools into modules, with interface analysis covered explicitly.
- **Document assumptions,** operating profile, and rating rationale.
- **Review triggers:** update after design change, new application or environment, field failures, test failures, near misses, new customer requirements, or lessons learned from another program.
- **Version control and traceability:** each revision records changes, reviewers, and linked documents.

### Quality Criteria for a Good FMEA

| Criterion | Indicator |
| --- | --- |
| Scope clarity | Boundaries, interfaces, and operating profile stated |
| Function completeness | Every function has a measurable requirement |
| Failure analysis depth | Failure modes derived from each function using systematic categories, causes tied to mechanisms |
| Effect realism | Effects stated at local, higher, and end levels |
| Control accuracy | Prevention and detection controls correctly separated and actually existing, not planned |
| Rating consistency | Ratings follow tables and evidence, with rationale |
| Action effectiveness | Actions target the cause, have owners and dates, and are verified |
| Traceability | Links to drawings, requirements, test reports, and control plan |
| Currency | Updated as the design, process, or field knowledge changes |

### Common Pitfalls

- Treating FMEA as a paperwork exercise completed after the design is frozen, so actions cannot be implemented.
- Using vague functions without requirements, which makes failure modes ambiguous.
- Confusing failure modes, effects, and causes in the same column.
- Listing generic causes such as "operator error" or "wear" without mechanism or conditions.
- Counting planned tests or checks as current controls before they exist.
- Mixing up prevention and detection controls, or crediting detection for something that only prevents.
- Ranking purely by RPN and ignoring high-severity items with low RPN.
- Setting a single RPN threshold and treating RPN reduction as the goal instead of risk reduction.
- Lowering the occurrence rating after a corrective action without verification evidence.
- Ignoring interfaces, utilities (air quality, voltage), software and maintenance failure modes.
- Analyzing the gripper in isolation without the robot, part variation, and environment.
- Reusing an old FMEA without checking differences in application, environment, and duty cycle.
- Relying on FMEA alone for safety, while multiple failures and common-cause failures need other methods.
- Failing to feed test and field results back into the FMEA ratings.

**Conclusion**

FMEA for tooling provides a disciplined way to translate design knowledge and operating conditions into a prioritized list of failure risks and verified mitigations. A strong analysis defines scope and operating profile, decomposes the end-effector into structure and function, derives failure chains systematically, separates prevention from detection controls, and rates risk with a consistent method such as AIAG-VDA Action Priority, with severity given precedence over product-based RPN ranking. Its value is realized when actions are implemented and verified, and when the results link directly to the validation program: repeatability and accuracy tests, endurance and Weibull life analysis, environmental exposure, and vibration and shock testing. Complemented by fault tree analysis and functional safety methods for multiple-failure and safety-critical scenarios, and kept current through test and field feedback, FMEA becomes a living reliability and risk-management record for the tool throughout its lifecycle.

**Related Topics**

- Fault Tree Analysis (FTA) and common-cause failure assessment (IEC 61025)
- Design Verification Plan and Report (DVP&R) and control plan development
- Functional safety for tooling ($B_{10D}$, performance level, ISO 13849-1, IEC 62061)
- Reliability block diagrams and system reliability modeling (IEC 61078)
- Weibull analysis and life data inputs for occurrence ratings
- Hazard identification and risk assessment for robot cells (ISO 12100, ISO 10218)
- Root cause analysis and 8D problem solving
- Condition monitoring and predictive maintenance as detection controls
- Process FMEA for automated pick-and-place and assembly processes
- Collaborative end-effector risk assessment (ISO/TS 15066)
- Poka-yoke and error-proofing design for tooling
- Failure data collection and field reliability tracking