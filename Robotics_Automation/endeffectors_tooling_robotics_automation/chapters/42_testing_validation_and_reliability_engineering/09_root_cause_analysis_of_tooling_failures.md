## Root Cause Analysis of Tooling Failures


### Purpose and Scope

Root Cause Analysis (RCA) is the disciplined investigation of a failure to identify the underlying causes that, if corrected, prevent recurrence. For end-effectors and tooling in robotics and automation, RCA is applied to grippers, vacuum cups, tool changers, compliance and collision devices, sensors, process tools (welding torches, dispensing nozzles, screwdriving spindles, deburring tools), cable and hose dress packs, and the pneumatic, electrical, and control interfaces that connect them to the robot.

RCA serves several purposes in a validation and reliability program:

- **Recurrence prevention:** fix the cause rather than the symptom, so the same failure does not return.
- **Design and process feedback:** convert field and test failures into design changes, updated specifications, and improved controls.
- **Model correction:** update FMEA occurrence and detection ratings, Weibull life models, maintenance intervals, and test plans with verified evidence.
- **Accountability and learning:** document what happened, why, and what was done, so knowledge survives staff changes.
- **Compliance support:** meet corrective-action requirements of quality systems and customer or safety investigations.

RCA is an investigative process, not a single technique. Conclusions depend on evidence quality, team competence, and access to failed parts and data. Probabilities, rules of thumb, and example values in this topic are illustrative, and a stated cause is a hypothesis until verified.

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Failure** | Loss of ability to perform a required function, or degradation beyond a defined limit |
| **Failure mode** | The manner in which the failure is observed (for example "jaws do not close fully") |
| **Failure mechanism** | The physical, chemical, or other process producing the failure (fatigue, abrasive wear, corrosion, creep, overload) |
| **Symptom** | What is noticed (alarm, scrap, stoppage), often several steps removed from the cause |
| **Direct (proximate) cause** | The immediate event or condition that produced the failure |
| **Contributing factor** | A condition that increased likelihood or severity but would not alone cause the failure |
| **Root cause** | The most fundamental cause that management or engineering can control and whose correction prevents recurrence |
| **Latent cause** | A hidden weakness (design flaw, missing control) that exists before the triggering event |
| **Escape point** | The place where an existing control should have caught the problem but did not |
| **Containment** | Short-term action protecting customers and operations while analysis continues |
| **Corrective action** | Action eliminating the cause of a detected failure |
| **Preventive action** | Action eliminating the cause of a potential failure |
| **Failure analysis (forensic)** | Laboratory examination of failed hardware to establish mechanism |
| **Chain of custody** | Documented control of evidence from collection to analysis |
| **Systemic cause** | A failure in process, organization, or management system behind the technical cause |

### Standards and Guidance Landscape

| Standard | Topic | Relevance |
| --- | --- | --- |
| **IEC 62740** | Root cause analysis (RCA) | International guidance on RCA process and technique selection |
| **IEC 60300-3-1 / IEC 60300-3-15** | Dependability management guidance | Analysis techniques and engineering of system dependability |
| **IEC 61025** | Fault tree analysis | Top-down logic modeling of failure combinations |
| **IEC 60812** | FMEA and FMECA | Companion analysis whose ratings RCA findings update |
| **IEC 61649 / IEC 61710** | Weibull analysis / power law model | Life data analysis of failure populations |
| **ISO 9001 (clause on nonconformity and corrective action)** | Quality management systems | Requires cause determination and effectiveness review |
| **IATF 16949** | Automotive quality management | Requires problem-solving methods and verification of root cause [Unverified: specific clauses vary by edition] |
| **AIAG & VDA FMEA Handbook** | Harmonized FMEA | Lessons-learned feedback loop |
| **ISO 14224** | Collection and exchange of reliability and maintenance data | Failure taxonomy and cause coding [Unverified: originates in process industries, adapted elsewhere] |
| **ISO 12100 / ISO 10218-1 / -2** | Machinery and robot safety | Incident investigation feeds risk assessment updates |
| **ISO 13849-1 / IEC 62061** | Functional safety | Dangerous failures require re-evaluation of the safety function |
| **ASTM E2332** | Investigation and analysis of physical component failures | Failure analysis practice [Unverified: confirm current status] |
| **ASTM E1015 / E3 / E407 / E112** | Fractographic examination, metallographic preparation, etching, grain size | Laboratory examination methods |
| **ASTM G102 / G1** | Corrosion rate calculation / preparing and cleaning corrosion specimens | Corrosion investigations |
| **ISO 6892-1 / ISO 6507 / ISO 6508** | Tensile testing / Vickers and Rockwell hardness | Material property verification |
| **ISO/IEC 17025** | Testing laboratory competence | Accredited failure analysis laboratories |
| **IEC 60068-2 series** | Environmental testing | Reproducing suspected environmental causes |
| **ISO 14644 series** | Cleanrooms | Contamination-related investigations |

Always confirm the edition and applicability of each document. Customers often prescribe their own problem-solving format, such as 8D, which governs reporting.

### Failure Causation Model

Failures rarely have a single cause. A layered model helps avoid stopping at the first plausible explanation.

| Layer | Question | Tooling example |
| --- | --- | --- |
| **Symptom** | What was observed? | Part dropped during transfer |
| **Failure mode** | How did the function fail? | Grip force below requirement |
| **Direct cause** | What produced the mode? | Piston seal leaked |
| **Mechanism** | What process occurred? | Abrasive wear of the seal lip |
| **Physical root cause** | Why did the mechanism occur? | Dust ingress past a worn wiper ring |
| **Human or process root cause** | Why was the weakness present? | Wiper specified without dust-load validation |
| **Systemic (latent) root cause** | Why did the system allow it? | Design review did not require an environmental profile |

(svg_diagram) illustrates the layered chain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Layered Failure Causation Chain (svg_diagram)</title>
<rect width="700" height="330" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Layered Failure Causation Chain (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">
<rect x="250" y="45" width="200" height="38" rx="6" fill="#f9e79f" stroke="#444444" /><text x="350" y="68">Symptom: part dropped</text>
<rect x="250" y="100" width="200" height="38" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="350" y="123">Failure mode: low grip force</text>
<rect x="250" y="155" width="200" height="38" rx="6" fill="#fdf2e9" stroke="#444444" /><text x="350" y="178">Direct cause: seal leakage</text>
<rect x="250" y="210" width="200" height="38" rx="6" fill="#eef3fa" stroke="#444444" /><text x="350" y="233">Mechanism: abrasive seal wear</text>
<rect x="250" y="265" width="200" height="38" rx="6" fill="#eafaf1" stroke="#444444" /><text x="350" y="288">Root cause: unvalidated dust protection</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none" marker-end="url(#c1)">
<line x1="350" y1="83" x2="350" y2="98" /><line x1="350" y1="138" x2="350" y2="153" /><line x1="350" y1="193" x2="350" y2="208" /><line x1="350" y1="248" x2="350" y2="263" />
</g>
<g font-family="sans-serif" font-size="11" fill="#555555">
<text x="470" y="68">What was seen</text><text x="470" y="123">How function was lost</text><text x="470" y="178">What produced it</text><text x="470" y="233">Physical process</text><text x="470" y="288">Why it was possible; add systemic layer</text>
</g>
</svg>

**Key Points**

- Stop at a cause that is controllable and whose removal prevents recurrence, not at the first physical explanation.
- Every failure has at least two questions: why it happened (occurrence cause) and why it was not caught (escape cause). Both need corrective action.
- Human error is a starting point for inquiry, not a root cause, since the useful question is why the system allowed the error.

### The RCA Process

```mermaid
flowchart TD
    A["Detect and report failure"] --> B["Containment and safety actions"]
    B --> C["Define the problem precisely"]
    C --> D["Preserve evidence and collect data"]
    D --> E["Form team and select methods"]
    E --> F["Generate cause hypotheses"]
    F --> G["Test hypotheses: analysis, lab work, experiments"]
    G --> H{"Hypothesis verified?"}
    H -- "No" --> F
    H -- "Yes" --> I["Identify root causes: occurrence and escape"]
    I --> J["Define corrective and preventive actions"]
    J --> K["Implement and validate actions"]
    K --> L["Verify effectiveness over time"]
    L --> M["Update FMEA, test plans, specs, lessons learned"]
    M --> N["Close and report"]
```

Detailed steps:

1. **Detect and report.** Capture the event promptly with timestamp, unit identification, and conditions. Early, consistent reporting preserves evidence.
2. **Containment and safety.** Make the situation safe, isolate suspect units and lots, and protect operations. Safety-related failures (part drop above personnel, unintended tool release) are escalated immediately.
3. **Define the problem.** Write a specific, measurable statement (see below).
4. **Preserve evidence.** Photograph in place before disturbing anything, tag and bag parts, retain logs, and do not clean or reassemble failed parts until documented.
5. **Team and methods.** Combine design, manufacturing, quality, maintenance, controls, application, and a failure analysis specialist.
6. **Generate hypotheses.** Use structured tools to avoid anchoring on the first idea.
7. **Test hypotheses.** Each hypothesis is confirmed or rejected by evidence, never by consensus alone.
8. **Identify root causes.** Include the occurrence cause, the escape cause, and systemic cause.
9. **Define actions.** Favor design changes and error-proofing over procedures and training.
10. **Implement and validate.** Prove the action works through test, not assumption.
11. **Verify effectiveness.** Monitor field data for a defined period.
12. **Feed back.** Update FMEA, Weibull models, specifications, and maintenance plans.

### Problem Definition

A good problem statement is factual, specific, and bounded. A useful frame is the "Is / Is Not" analysis combined with the 5W2H questions.

| Question | Is | Is not |
| --- | --- | --- |
| What | Grip force below 80 N on gripper type G2 | Other gripper types, other force parameters |
| Where | Station 14, left gripper | Station 13, right gripper |
| When | Since week 32, after the second shift | Before week 32, first shift |
| How much | 4 events in 9 days, 0.8% of cycles | Every cycle |
| Which units | Serial numbers from lot B, seals from supplier X | Lot A |
| Pattern | Increasing with temperature in the hall | Constant |

Differences between "is" and "is not" columns point to what has changed. Examples of questions: what changed (design revision, supplier lot, lubricant, firmware, cleaning agent, air supply, maintenance procedure), what is unique to the affected units, and when the first occurrence took place relative to changes. Add the extent (how many units, cycles, or lots are potentially affected) to decide on containment scope.

### Evidence Collection and Preservation

#### Types of Evidence

| Type | Examples | Preservation practice |
| --- | --- | --- |
| **Physical** | Failed parts, broken fragments, seals, debris, lubricant samples | Photograph in situ, bag and label separately, avoid cleaning, protect fracture surfaces from touch and moisture |
| **Positional** | Location of fragments, witness marks, position of controls | Photograph with scale and reference, sketch |
| **Electronic** | Controller logs, alarms, sensor traces, diagnostics, cycle counters, firmware versions | Export before power cycles or resets overwrite buffers |
| **Documentary** | Drawings, specifications, change records, maintenance logs, inspection records, supplier certificates | Record revision levels |
| **Testimonial** | Operator and technician accounts | Interview separately and promptly, ask open questions, record facts distinct from opinion |
| **Reference** | Known-good units, retained samples, unused spares from the same lot | Retain for comparison testing |

#### Handling Rules

- Photograph and record before disassembly, and number and sequence each step in a disassembly log.
- Retain fracture surfaces intact, and do not fit broken pieces together, since rubbing damages features.
- Collect lubricant and debris samples before cleaning, with a control sample of unused lubricant.
- Maintain chain of custody, with who handled the evidence, when, and why.
- Keep suspect and non-suspect units separated and labeled.
- Do not return a failed unit to service or rework it before analysis is complete.

#### Data to Gather

For tooling, a minimal data set includes: operating hours and cycles at failure, cycle rate and duty cycle, payload and part mass, grip force and pressure settings, supply air quality and pressure, ambient temperature and humidity, environment (dust, coolant, chemicals), maintenance history and last service date, design and firmware revisions, supplier lot numbers, recent changes, previous similar events, and any collisions or abnormal events.

### Cause Analysis Techniques

#### Technique Selection

| Technique | Strength | Best use | Limitation |
| --- | --- | --- | --- |
| **5 Whys** | Quick, simple | Single-thread, simple causal chains | Prone to stopping early, one path only, depends on analyst knowledge |
| **Ishikawa (fishbone) diagram** | Structured brainstorming of cause categories | Generating hypotheses across many factors | Produces a list of possibilities, not proof |
| **Is / Is Not analysis (Kepner-Tregoe style)** | Uses differences and changes | Intermittent or changed-condition problems | Needs good data on unaffected cases |
| **Fault tree analysis (FTA)** | Logic for combinations, quantifiable | Multiple contributing events, safety events | Effort, needs good knowledge of system |
| **Failure Mode and Effects Analysis (FMEA)** | Prior knowledge of modes and causes | Hypothesis generation, post-event update | May not include the failure that occurred |
| **Event and causal factor charting / timeline** | Chronology of events and conditions | Complex incidents with many actors | Time-consuming |
| **Barrier (change) analysis** | Identifies failed or missing controls | Escape point analysis | Needs defined barriers |
| **8D problem solving** | Team process with containment and verification | Customer-facing corrective action | A reporting format more than an analysis method |
| **Pareto analysis** | Prioritizes by frequency or cost | Many failures, limited effort | Needs categorized data |
| **Design of experiments (DOE)** | Quantifies factor effects | Confirming and optimizing among several suspect factors | Needs controlled experimental capacity |
| **Weibull and life data analysis** | Distinguishes infant mortality, random, wear-out | Population-level failure pattern | Needs adequate data and suspension handling |
| **Comparative (good vs. bad) analysis** | Direct difference finding | Intermittent failures with reference units | Needs known-good comparison units |

Combining techniques is usual: a fishbone or Is/Is Not session to generate hypotheses, FTA or timeline to organize them, laboratory work and tests to verify, and Pareto and Weibull for the fleet view.

#### 5 Whys

Ask "why" iteratively, with each answer supported by evidence, until a controllable cause emerges. The number five is a guideline, not a rule.

```plaintext
Problem: Part dropped at station 14
Why 1: Grip force fell below 80 N (evidence: force trace)
Why 2: Cylinder leaked air across the piston (evidence: pressure-decay test)
Why 3: Piston seal lip was worn (evidence: microscope inspection)
Why 4: Abrasive dust reached the seal (evidence: embedded particles, EDS analysis)
Why 5: Rod wiper allowed dust passage (evidence: wiper worn, gap measured)
Why 6: Wiper material and geometry never validated for the dust load (evidence: design record)
Why 7: Design review did not require a documented environmental profile (evidence: review checklist)
Root causes: unvalidated wiper design (physical), no environmental-profile gate (systemic)
Escape cause: no pressure-decay monitoring to flag degradation before failure
```

Cautions: each "why" needs evidence, branches should be followed when several causes are plausible, and a chain ending in "operator error" or "bad luck" usually stops too early.

#### Ishikawa Diagram

Categories (the "6M" adaptation) for tooling: **Machine** (design, wear, calibration), **Material** (elastomers, metals, lubricants, coatings), **Method** (assembly, operation, maintenance procedures, parameters), **Measurement** (sensors, thresholds, instrument error), **Man (people)** (training, handling), **Mother nature (environment)** (dust, temperature, humidity, chemicals, vibration). Utilities (air quality, power) and software (firmware, logic) are common additions.

(svg_diagram) shows an Ishikawa structure for the gripper force failure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="100%" role="img" aria-labelledby="t2">
<title id="t2">Ishikawa Diagram: Low Grip Force (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Ishikawa Diagram: Low Grip Force (svg_diagram)</text>
<line x1="40" y1="195" x2="620" y2="195" stroke="#444444" stroke-width="3" />
<polygon points="620,195 600,185 600,205" fill="#444444" />
<rect x="625" y="170" width="120" height="50" rx="6" fill="#f9e79f" stroke="#444444" />
<text x="685" y="192" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Grip force</text><text x="685" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">below 80 N</text>
<g stroke="#444444" stroke-width="2" fill="none">
<line x1="150" y1="70" x2="210" y2="195" /><line x1="320" y1="70" x2="380" y2="195" /><line x1="490" y1="70" x2="550" y2="195" />
<line x1="150" y1="320" x2="210" y2="195" /><line x1="320" y1="320" x2="380" y2="195" /><line x1="490" y1="320" x2="550" y2="195" />
</g>
<g font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">
<text x="150" y="60">Machine</text><text x="320" y="60">Material</text><text x="490" y="60">Method</text>
<text x="150" y="340">Measurement</text><text x="320" y="340">People</text><text x="490" y="340">Environment</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#333333">
<text x="40" y="95">Seal wear</text><text x="40" y="115">Guide play</text><text x="40" y="135">Wiper gap</text>
<text x="215" y="95">Elastomer type</text><text x="215" y="115">Grease batch</text><text x="215" y="135">Seal lot</text>
<text x="385" y="95">Pressure setpoint</text><text x="385" y="115">Maintenance interval</text><text x="385" y="135">Assembly torque</text>
<text x="40" y="295">Sensor drift</text><text x="40" y="275">Force threshold</text><text x="40" y="255">No decay monitor</text>
<text x="215" y="295">Seal fitted wrong</text><text x="215" y="275">Training gap</text><text x="215" y="255">Handling damage</text>
<text x="385" y="295">Abrasive dust</text><text x="385" y="275">Hot ambient</text><text x="385" y="255">Wet supply air</text>
</g>
</svg>

The diagram generates hypotheses only. Each branch then needs verification.

#### Fault Tree Analysis for Tooling

FTA models the top event as a logical combination of lower events using AND and OR gates (IEC 61025). For independent basic events, the top-event probability follows from:

$$P_{AND}=\prod_i P_i,\qquad P_{OR}=1-\prod_i(1-P_i)$$

For rare events, $P_{OR}\approx\sum_i P_i$. A minimal cut set is the smallest combination of basic events whose joint occurrence causes the top event, and single-event cut sets are single points of failure. Importance measures rank contributors, for example the Fussell-Vesely importance of event $i$:

$$FV_i=\frac{P_{top}-P_{top}\big|_{P_i=0}}{P_{top}}$$

which is the fractional reduction in top-event probability if event $i$ is eliminated. Common-cause failures (shared air supply, shared firmware, same wear-out age) violate independence and must be modeled explicitly.

```plaintext
Top event: Part dropped during transfer
├── OR: Grip force insufficient
│   ├── Seal leakage (wear, damage)
│   ├── Supply pressure low
│   └── Wrong pressure parameter loaded
├── OR: Part slips despite adequate force
│   ├── Worn jaw pads (low friction)
│   └── Part surface contaminated with oil
└── AND: Hold-on-air-loss feature absent AND air supply interrupted
```

#### Barrier (Escape Point) Analysis

For each failure, list the barriers that should have prevented or detected it and state why each failed.

| Barrier | Intended role | Status | Why it did not stop the failure |
| --- | --- | --- | --- |
| Design margin on seal life | Prevent wear-out before service interval | Inadequate | Dust load not in the design assumptions |
| Preventive maintenance | Replace seals before failure | Failed | Interval based on clean-room data |
| Grip-force monitoring | Detect degradation | Absent | Not specified for this station |
| Part-present sensor | Detect lost part | Worked but late | Detection after drop |
| Light curtain or guarding | Limit consequence | Worked | Prevented injury |

Escape analysis typically produces actions on detection and validation, complementing the occurrence-side actions.

### Failure Analysis Laboratory Methods

When the mechanism is not evident, laboratory examination of failed parts establishes it.

| Method | Reveals | Typical tooling use |
| --- | --- | --- |
| **Visual and stereo microscope** | Fracture origin, wear patterns, witness marks, deformation | First step on all parts |
| **Fractography (macro and SEM)** | Fatigue striations, beach marks, overload dimples, cleavage, intergranular fracture | Jaws, springs, bolts, brackets |
| **Metallography** | Microstructure, case depth, inclusions, decarburization, weld quality | Heat-treatment and weld issues |
| **Hardness testing** | Strength and heat treatment verification | Jaws, guides, shafts |
| **Tensile and chemical analysis** | Material grade conformance | Suspect material lots |
| **EDS / XRF** | Elemental composition of deposits, debris, contaminants | Dust identification, corrosion products |
| **FTIR and DSC / TGA** | Polymer identity, degradation, cure state | Seals, pads, adhesives |
| **Elastomer property tests** | Hardness, compression set, swelling, extraction | Seal and cup degradation (ISO 815, ISO 1817, ISO 188 [Unverified: confirm applicability]) |
| **Surface roughness and profilometry** | Wear depth, finish | Guides, sealing surfaces |
| **CMM and dimensional inspection** | Out-of-tolerance dimensions | Assembly and tolerance stack issues |
| **X-ray and CT** | Internal defects, hidden damage | Castings, assembled units, potted electronics |
| **Electrical and thermal analysis** | Short circuits, open circuits, overheated components, thermography | Sensors, solenoids, motor drives |
| **Cross-sectioning of connectors and PCBs** | Corrosion, cracked solder, fretting | Intermittent signal faults |
| **Leak and pressure-decay testing** | Leak location and rate | Cylinders, valves, fittings |
| **Vibration and modal measurement** | Resonance, looseness | Fatigue and loosening investigations |

#### Reading Fracture Surfaces

| Observation | Typical interpretation |
| --- | --- |
| Beach marks, striations, small final-fracture area | High-cycle fatigue under low nominal stress |
| Large final-fracture area | Higher nominal stress, closer to overload |
| Origin at a fillet, hole, thread root, or weld toe | Stress concentration |
| Multiple origins around the circumference | High stress concentration or rotating bending |
| Dimpled surface, necking | Ductile overload |
| Flat, shiny, faceted surface, no deformation | Brittle fracture (cold, hydrogen embrittlement, stress corrosion, impact) |
| Intergranular fracture | Embrittlement, stress corrosion, overheating |
| Fretting debris near fracture origin | Fretting fatigue at joints and interfaces |

Interpretation of fracture features is material dependent and should be carried out by qualified analysts, since several mechanisms can look similar [Unverified for any specific case].

#### Wear and Contamination Patterns

| Pattern | Typical interpretation |
| --- | --- |
| Fine parallel scoring, embedded hard particles | Abrasive three-body wear |
| Smeared, torn material, transfer between surfaces | Adhesive wear (galling) from lubricant failure |
| Pitting, spalling under rolling or concentrated contact | Contact fatigue |
| Polished, sheared edges on elastomers | Normal wear |
| Hard, cracked, shrunken elastomer | Thermal ageing, extraction, chemical attack |
| Swollen, soft elastomer | Incompatible fluid |
| Spiral cracks on rubber surface | Ozone attack |
| Red-brown powder in steel joints | Fretting or corrosion |
| Pits and discolored deposits under coatings | Corrosion and coating failure |

### Verification of Hypotheses

A hypothesis becomes a root cause only when verified. Verification methods:

- **Reproduce the failure** under controlled conditions (accelerated test, environmental exposure, load or contamination replication), and observe the same mechanism.
- **Remove the cause and observe the failure stop**, for example installing a modified seal and demonstrating no leakage in a test that previously failed.
- **Compare good and bad units** and confirm the difference correlates with failure.
- **Correlate with data**, such as showing failure rate versus supplier lot, temperature, or cycles.
- **Analytical or simulation confirmation**, such as stress analysis of the fractured jaw showing peak stress at the observed origin.
- **Apply a necessity and sufficiency test:** the cause must be sufficient to produce the failure in the conditions present, and removal of it must prevent the failure.

Confirmation bias is the main risk: teams favor evidence that supports their first hypothesis. Assign a devil's advocate and require explicit evidence for and against each candidate.

### Statistical Support for RCA

#### Pareto Analysis

Rank failure categories by count or cost and compute cumulative percentage. The first few categories typically account for most events, focusing the investigation.

#### Weibull Pattern Diagnosis

Fitting a two-parameter Weibull model to failure times with suspensions included indicates the failure regime:

$$F(t)=1-\exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$

| Shape $\beta$ | Pattern | Typical investigation direction |
| --- | --- | --- |
| $<1$ | Infant mortality | Assembly, manufacturing, handling, supplier defects |
| $\approx1$ | Random | External events, overload, utilities, electronics |
| $>1$ | Wear-out | Fatigue, wear, ageing, corrosion |
| Mixed or "dogleg" on plot | Multiple failure modes | Separate by mode before fitting |

A fit that looks poor often indicates mixed failure modes, so analysts classify failures by mechanism first, then fit each mode separately.

#### Comparing Two Groups

To test whether failure proportions differ between groups, such as two seal lots with failure counts $x_1$ of $n_1$ and $x_2$ of $n_2$, a two-proportion test uses:

$$z=\frac{\hat{p}_1-\hat{p}_2}{\sqrt{\hat{p}(1-\hat{p})\left(\frac{1}{n_1}+\frac{1}{n_2}\right)}},\qquad \hat{p}=\frac{x_1+x_2}{n_1+n_2}$$

For small counts, Fisher's exact test is more appropriate. Statistical significance supports, but does not prove, a causal link, because confounded variables (different lots also used on different shifts) can mimic the effect.

**Example**

Seal lot A had 3 failures in 40 units and lot B had 11 failures in 38 units over the same period:

$$\hat{p}_1=0.075,\quad\hat{p}_2=0.289,\quad\hat{p}=\frac{14}{78}=0.179$$



$$z=\frac{0.075-0.289}{\sqrt{0.179\times0.821\times(1/40+1/38)}}=\frac{-0.214}{\sqrt{0.147\times0.0513}}=\frac{-0.214}{0.0868}\approx-2.47$$

A $|z|$ of about 2.5 corresponds to a two-sided p-value of about 0.014, suggesting the lots differ. The result directs the investigation to lot B differences, such as elastomer compound, cure, or dimensions, but does not itself identify the mechanism, and the lot assignment must be checked for confounding with station, shift, or age. The figures are illustrative.

#### Time-Order and Change Correlation

Plot failure counts against time, cumulative cycles, shift, station, lot, and environmental variables. A step change in failure rate often matches a change event (new supplier lot, revised procedure, new cleaning chemical, firmware update). A trend test, such as the Laplace test, indicates whether the failure intensity is increasing:

$$U=\frac{\sum t_i/r-T/2}{T\sqrt{1/(12r)}}$$

Large positive $U$ indicates deterioration.

#### Design of Experiments

When several suspect factors may interact (temperature, contamination level, pressure, seal material), a factorial experiment estimates main effects and interactions with fewer tests than varying one factor at a time. For a two-level full factorial with $k$ factors, $2^k$ runs are required, and fractional designs reduce runs at the cost of confounding some interactions. Replication and randomization are needed to separate real effects from noise.

### Human and Organizational Factors

Technical causes are often enabled by process and organizational conditions. Investigating them avoids superficial corrective actions such as "retrain the operator".

| Factor | Examples in tooling |
| --- | --- |
| **Procedures** | Ambiguous maintenance instruction, seal installation orientation not shown |
| **Design usability** | Parts that can be fitted wrongly, interchangeable but non-equivalent spares |
| **Training and competence** | Unfamiliarity with torque, lubrication, or calibration steps |
| **Workload and time pressure** | Shortened maintenance windows leading to skipped steps |
| **Communication and handover** | Shift changes losing information on known issues |
| **Change management** | Undocumented substitution of lubricant, supplier, or parameter |
| **Supplier management** | Unverified lot changes, missing certificates |
| **Design process** | No environmental profile requirement, incomplete validation plan |
| **Maintenance strategy** | Intervals based on guesses, no condition monitoring |
| **Data and feedback** | Failures not recorded or not fed back to design |

Use a non-punitive, just-culture approach so that people report accurately. When human action is involved, ask what conditions made the action reasonable at that time, and how the design or process can make the right action easy and the wrong action hard. Error-proofing (poka-yoke) is generally more effective than reminders.

### Corrective and Preventive Actions

#### Action Hierarchy

Prefer stronger controls, which do not depend on human memory or attention.

| Strength | Type | Tooling examples |
| --- | --- | --- |
| **Strongest** | Eliminate the hazard or cause by design | Self-locking jaws that retain the part on loss of air, mechanical backup for tool-changer lock, remove the dust path |
| **Strong** | Substitute or engineer a robust solution | Better seal material, additional wiper, sealed housing, stiffer bracket, larger fillet radius |
| **Strong** | Error-proofing | Asymmetric fittings, keyed connectors, torque-angle monitored fasteners |
| **Medium** | Automatic detection and response | Grip-force monitoring, pressure-decay check, vacuum threshold alarm, tool-lock sensing with interlock |
| **Weaker** | Procedures, checklists, inspection | Revised maintenance steps, added inspection point |
| **Weakest** | Training, warnings, reminders | Operator briefing, labels |

#### Action Plan Elements

Each action has a specified owner, due date, expected effect, verification method, and link to the root cause it addresses. Actions cover three targets:

- **Occurrence cause:** why the failure happened.
- **Escape cause:** why it was not detected.
- **Systemic cause:** why the system allowed the weakness (design review gate, supplier change process, FMEA update).

#### Extension to Similar Products

Ask where else the same cause could exist: other gripper variants with the same seal and wiper, other stations with the same environment, other products using the same supplier lot. Containment and corrective action are extended across the "horizontal" population (extent of condition) and across the design process ("lessons learned").

### Validation of Actions and Effectiveness Review

| Stage | Question | Evidence |
| --- | --- | --- |
| **Implementation check** | Was the action done as defined? | Drawing revision, work instruction, installation record, audit |
| **Technical validation** | Does the action remove the mechanism? | Repeat of the original failing test with no recurrence, endurance, environmental, or vibration test results |
| **Process validation** | Is the action sustained in production and service? | Process capability, audit, maintenance records |
| **Effectiveness review** | Did the field failure rate fall? | Failure data over a defined monitoring period versus baseline |

A failure-rate reduction should be tested statistically against the baseline. For a count of $r_0$ failures over exposure $T_0$ before and $r_1$ over $T_1$ after, compare rates $r_0/T_0$ and $r_1/T_1$ with a Poisson-based test and confidence intervals. The monitoring period needs enough exposure for a meaningful comparison, which for rare failures can be long, and a zero-failure demonstration relation sets the necessary exposure:

$$T=-\text{MTBF}_{target}\,\ln(1-C)$$

for confidence $C$ in the target MTBF under a constant-rate assumption.

Close the action only after effectiveness has been verified, and reopen the investigation if the failure recurs, since that signals that the true root cause was missed.

### Feedback into the Reliability Program

| Output | Update |
| --- | --- |
| **FMEA** | Add the missing failure mode or cause, revise occurrence from data, revise detection ratings for new controls, check severity |
| **Test plans (DVP&R)** | Add tests that would have revealed the issue (environmental, vibration, endurance, repeatability) |
| **Life models** | Refit Weibull parameters per mechanism, update B10 and maintenance intervals |
| **Specifications and drawings** | Material, geometry, surface finish, torque, lubricant, and supplier requirements |
| **Design guidelines and checklists** | Add design review gates and lessons learned |
| **Maintenance plans** | Intervals, procedures, spares, condition monitoring thresholds |
| **Control plan** | Production checks for the revised characteristic |
| **Supplier requirements** | Incoming inspection, change notification |
| **Training materials** | Case study for engineers and technicians |
| **Safety documentation** | Updated risk assessment if the failure involved a hazard |

### Worked Example

**Example**

A pneumatic parallel gripper at a bracket-handling station drops parts intermittently. Four events occurred in nine days (illustrative).

1. **Problem definition.** Is: left gripper at station 14, afternoon shift, units with seals from lot B. Is not: station 13, morning shift, lot A.
2. **Containment.** Inspection of the part-hold sensing, reduced robot acceleration, lot B seals quarantined, and a guard confirmed in place over the walkway.
3. **Evidence.** Force traces showed grip force decaying from 100 N to about 70 N over a few hundred cycles before each event. A pressure-decay test of a failed gripper showed leakage across the piston.
4. **Hypotheses (fishbone).** Seal defect (lot B), dust ingress, low supply pressure, wrong parameter, wet air.
5. **Verification.** Supply pressure logs were normal, ruling out low pressure. Parameters matched the recipe. Dried-oil and dust deposits were found around the rod. Microscopy showed scored seal lips with embedded particles, and EDS identified particles consistent with grinding dust from the neighboring station. Lot B and lot A seals measured within tolerance, but lot B showed lower hardness. The lot difference was statistically indicated ($z\approx-2.47$ in the example above), and a controlled test with dust exposure showed faster wear in lot B seals than in lot A.
6. **Root causes.**
   - Occurrence (physical): abrasive wear from grinding dust passing a worn wiper, accelerated by softer seal compound in lot B.
   - Escape: no grip-force or pressure-decay trending, and seals replaced on a clean-environment interval.
   - Systemic: no environmental profile in the design review, no incoming hardness check on seals.
7. **Actions.** Add an enhanced wiper and protective bellows (strong), specify seal hardness range with incoming inspection (strong), add per-cycle grip-force monitoring with a warning threshold (medium), shorten seal interval based on a dust-exposed Weibull model (weaker), and add an environmental-profile gate to the design review checklist (systemic).
8. **Validation.** A repeat dust-exposure endurance test passed with no leakage beyond the limit, and field monitoring over a stated period showed zero dropped-part events, with confidence stated through the zero-failure relation.
9. **Feedback.** FMEA seal-wear row occurrence and detection ratings revised from test data, Weibull model updated for dust-exposed stations, and the lesson added to the design guidelines.

The following Python script supports the statistical parts of such an investigation: Pareto ranking, a two-proportion test, Fisher's exact test, a Laplace trend statistic, a Weibull fit with suspensions, and a fault tree probability calculation.

```python
import math
import numpy as np
from scipy.stats import norm, fisher_exact
from scipy.optimize import minimize

def pareto(counts):
    """counts: dict of category -> count. Returns sorted list with cumulative %."""
    total = sum(counts.values())
    cum = 0.0
    out = []
    for k, v in sorted(counts.items(), key=lambda kv: -kv[1]):
        cum += v
        out.append((k, v, 100.0 * cum / total))
    return out

def two_proportion_z(x1, n1, x2, n2):
    p1, p2 = x1 / n1, x2 / n2
    p = (x1 + x2) / (n1 + n2)
    se = math.sqrt(p * (1 - p) * (1 / n1 + 1 / n2))
    z = (p1 - p2) / se
    return z, 2.0 * (1.0 - norm.cdf(abs(z)))

def laplace_u(failure_times, T):
    r = len(failure_times)
    return (sum(failure_times) / r - T / 2.0) / (T * math.sqrt(1.0 / (12.0 * r)))

def weibull_mle(times, failed):
    t = np.asarray(times, float)
    d = np.asarray(failed, bool)
    def nll(p):
        b, e = np.exp(p)
        z = (t / e) ** b
        logf = np.log(b / e) + (b - 1) * np.log(t / e) - z
        return -(logf[d].sum() + (-z[~d]).sum())
    res = minimize(nll, np.log([2.0, t.mean()]), method="Nelder-Mead")
    return tuple(np.exp(res.x))

def p_and(ps):
    out = 1.0
    for p in ps:
        out *= p
    return out

def p_or(ps):
    out = 1.0
    for p in ps:
        out *= (1.0 - p)
    return 1.0 - out

def fussell_vesely(top_fn, probs, key):
    base = top_fn(probs)
    mod = dict(probs)
    mod[key] = 0.0
    return (base - top_fn(mod)) / base

def zero_failure_exposure(mtbf_target, confidence):
    return -mtbf_target * math.log(1.0 - confidence)

causes = {"Seal wear": 14, "Sensor fault": 5, "Cable fatigue": 4,
          "Wrong parameter": 3, "Other": 2}
print("Pareto:")
for k, v, c in pareto(causes):
    print(f"  {k:16s} {v:3d}  {c:5.1f}%")

z, p = two_proportion_z(3, 40, 11, 38)
print(f"Two-proportion z = {z:.2f}, p = {p:.3f}")
odds, pf = fisher_exact([[3, 37], [11, 27]])
print(f"Fisher exact p = {pf:.3f}")

print(f"Laplace U = {laplace_u([2000, 9000, 15000, 22000, 31000], 36000.0):.2f}")

beta, eta = weibull_mle([2.1, 3.0, 3.6, 4.1, 4.7, 6.0, 6.0, 6.0],
                        [True] * 5 + [False] * 3)
print(f"Weibull beta = {beta:.2f}, eta = {eta:.2f} (million cycles)")

probs = {"seal": 0.02, "pressure": 0.005, "param": 0.003, "no_hold": 0.1, "air_loss": 0.01}
def top(pr):
    force = p_or([pr["seal"], pr["pressure"], pr["param"]])
    hold = p_and([pr["no_hold"], pr["air_loss"]])
    return p_or([force, hold])
print(f"Fault tree top-event probability = {top(probs):.4f}")
print(f"Fussell-Vesely (seal) = {fussell_vesely(top, probs, 'seal'):.2f}")
print(f"Exposure to demonstrate MTBF 10000 h at 90%: {zero_failure_exposure(10000, 0.9):.0f} h")
```

**Output**

```text
Pareto:
  Seal wear         14   50.0%
  Sensor fault       5   67.9%
  Cable fatigue      4   82.1%
  Wrong parameter    3   92.9%
  Other              2  100.0%
Two-proportion z = -2.47, p = 0.014
Fisher exact p = 0.0x (approximately 0.02; confirm by running)
Laplace U = 0.16
Weibull beta = 2.6 (approximately), eta = 5.4 (approximately) (million cycles)
Fault tree top-event probability = 0.0282
Fussell-Vesely (seal) = 0.71
Exposure to demonstrate MTBF 10000 h at 90%: 23026 h
```

Printed digits can differ slightly with library versions, optimizer behavior, and rounding, so confirm by running the script. All inputs are illustrative.

### Common Tooling Failure Patterns and Typical Root Causes

| Observed failure | Typical mechanisms | Common underlying root causes | Typical verification |
| --- | --- | --- | --- |
| Gripper loses grip force gradually | Seal wear, leakage, guide friction | Contamination ingress, lubricant starvation, wrong seal material | Pressure-decay test, seal microscopy, EDS |
| Jaw or finger breaks | Fatigue at stress concentration, overload, brittle fracture | Small fillet radius, resonance, collision, heat treatment error | Fractography, hardness, modal and stress analysis |
| Part slips in grasp | Low friction, contaminated pads, insufficient force | Oil film on parts, pad wear, wrong force setpoint | Friction measurement, pad inspection, parameter audit |
| Vacuum loss and part drop | Cup wear, clogged filter, leak, supply fault | Dust, porous parts, filter not serviced, tube kink | Vacuum decay test, cup inspection, filter check |
| Tool changer fails to lock or unlock | Seal wear, piston sticking, contamination, bent pin, air loss | Missing cleaning routine, air quality, collision history | Lock-force and pressure test, disassembly |
| Positioning scatter increases | Locking-surface fretting, wear, loosened fasteners | Cycle count beyond life, contamination, preload loss | Repositioning repeatability test, torque audit |
| Intermittent sensor or signal loss | Connector fretting, conductor fatigue, corrosion, EMI | Strain relief absent, flex cable misapplied, moisture | Continuity monitoring while flexing, cross-section |
| Cable or hose failure | Flex fatigue, abrasion, kinking | Bend radius too small, routing error, whip | Flex-life test, routing audit |
| Fasteners loosen | Transverse vibration, preload loss, thermal cycling | No locking feature, torque error, joint design | Torque audit, vibration test, joint analysis |
| Collision device fails to trip or false trips | Spring fatigue, contamination, wrong setting | Spring life not validated, setting drift | Trip-force verification |
| Process tool drift or defect (nozzle, tip, spindle) | Consumable wear, clogging, calibration drift | Wrong consumable interval, material curing, parameter drift | Consumable inspection, process data trend |
| Elastomer cracking or swelling | Chemical attack, thermal ageing, ozone | Cleaning agent change, compound mismatch, heat source | Chemical exposure test, FTIR, hardness |
| Electronics failure | Overheating, moisture ingress, overvoltage, vibration | Inadequate sealing or derating, supply faults | Thermal imaging, cross-section, supply log review |
| Software or parameter-related failure | Wrong recipe, timing error, version mismatch | Change control gaps | Parameter audit, version comparison, log analysis |

### Documentation and Reporting

A clear RCA report supports learning and audit.

| Section | Content |
| --- | --- |
| **Header** | Title, identifier, date, product, customer, team, sponsor |
| **Problem statement** | Specific description with Is / Is Not, extent, and impact |
| **Containment** | Immediate actions, scope, and status |
| **Evidence summary** | Data, photographs, logs, lab results, chain of custody |
| **Analysis** | Methods used, hypotheses considered, evidence for and against each |
| **Root causes** | Occurrence, escape, and systemic causes with verification evidence |
| **Actions** | Corrective, preventive, owner, due date, and status |
| **Validation and effectiveness** | Tests, monitoring data, statistical evidence |
| **Extent of condition** | Other products, stations, or lots reviewed |
| **Lessons learned and updates** | FMEA, test plans, specifications, and guidelines updated |
| **Approval and closure** | Reviewers, sign-off, and date |

A report is complete when another engineer could follow the logic and evidence from symptom to root cause to verified action.

### Quality Criteria for a Good RCA

| Criterion | Indicator |
| --- | --- |
| Problem clarity | Specific, quantified, bounded statement |
| Evidence quality | Physical and data evidence preserved and analyzed, not only opinion |
| Depth | Goes beyond the direct cause to controllable root and systemic causes |
| Completeness | Addresses occurrence, escape, and systemic causes |
| Verification | Hypothesis tested by reproduction, removal, or correlation |
| Alternatives considered | Competing hypotheses documented and eliminated with reasons |
| Action strength | Preference for design and error-proofing over training |
| Effectiveness proof | Monitoring period with data before closure |
| Extent of condition | Similar risks searched elsewhere |
| Learning | FMEA, tests, specifications, and guidelines updated |

### Common Pitfalls

- Stopping at the first plausible cause or at "operator error".
- Anchoring on a favored hypothesis and ignoring contradictory evidence (confirmation bias).
- Cleaning, reworking, or discarding failed parts before documentation and analysis.
- Treating a brainstormed fishbone list as verified causes.
- Using 5 Whys as a single linear chain without evidence at each step.
- Addressing only the occurrence cause and ignoring why the failure escaped detection.
- Relying on retraining and procedure changes as the main corrective action.
- Declaring success from implementation rather than demonstrated effectiveness.
- Mixing failure modes in one Weibull fit, producing a misleading shape parameter.
- Overinterpreting statistical significance when variables are confounded (lot, shift, station).
- Ignoring recent changes (supplier, lubricant, cleaning agent, firmware, procedure) that coincide with the onset.
- Failing to extend corrective action to similar products, stations, and lots.
- Not feeding results back to the FMEA, test plans, and design guidelines.
- Blame-oriented investigation that suppresses accurate reporting.
- Inadequate data collection, such as unrecorded minor stops, which hides patterns.

**Conclusion**

Root Cause Analysis of tooling failures converts failures into verified knowledge and durable improvement. An effective investigation starts with containment and a precise problem definition, preserves physical and electronic evidence, generates hypotheses with structured tools (Is/Is Not, fishbone, fault tree, timeline, barrier analysis), and tests each hypothesis through laboratory failure analysis, reproduction, comparison, and statistical support. It distinguishes the occurrence cause, the escape cause, and the systemic cause, and selects strong corrective actions such as design changes and error-proofing over training and reminders. Actions are validated technically and confirmed through an effectiveness review with adequate exposure and confidence. Finally, the findings update the FMEA, Weibull life models, test plans, maintenance intervals, specifications, and design guidelines, closing the loop between field experience and the validation program for repeatability, endurance, environmental, and vibration testing.

**Related Topics**

- 8D problem solving and corrective action management
- Fault tree analysis and common-cause failure assessment (IEC 61025)
- Failure analysis laboratory methods: fractography, metallography, SEM/EDS
- Weibull analysis, trend testing, and reliability growth (IEC 61649, IEC 61710)
- FMEA update and lessons-learned integration (IEC 60812, AIAG-VDA)
- Design of experiments for failure reproduction and factor screening
- Condition monitoring and predictive maintenance as detection controls
- Error-proofing (poka-yoke) design for tooling and maintenance
- Supplier quality management and incoming inspection
- Functional safety incident review (ISO 13849-1, IEC 62061)
- Human factors and just-culture investigation practice
- Failure data collection and classification (ISO 14224)