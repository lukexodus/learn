## Prototyping and Iterative Human-in-the-Loop Evaluation


### Overview and Purpose

Prototyping and iterative human-in-the-loop evaluation is the process of building progressively refined representations of an automated system and testing them with real human operators across repeated cycles, so that design flaws are surfaced and corrected before costly full-scale implementation. Within a capstone project in human-centered automation design, this phase operationalizes the requirements and function allocation decisions established earlier by putting them in front of actual users, since paper specifications alone cannot reveal how operators will actually perceive, understand, and act on a system's behavior.

**Key Points**

- Prototyping fidelity should escalate deliberately across iterations rather than jumping straight to a high-fidelity build, allowing cheap early correction of fundamental problems before expensive detailed design.
- "Human-in-the-loop" evaluation specifically means testing with representative human operators performing realistic tasks, not merely inspecting the prototype's technical function.
- Each iteration should have a clearly defined evaluation objective; testing without a specific question wastes participant time and produces unfocused findings.
- This phase directly reuses methods established earlier in the curriculum — usability testing, heuristic evaluation, workload and SA instruments, and physiological measurement — applied specifically to the evolving prototype.

---

### Prototyping Fidelity Spectrum

| Fidelity Level | Description | Typical Tools |
| --- | --- | --- |
| Low-fidelity | Paper sketches, storyboards, or simple wireframes with no real interactivity | Paper, whiteboard sketches, static slides |
| Medium-fidelity | Clickable/interactive mockups with limited functional depth | Interactive prototyping tools, partially scripted simulations |
| High-fidelity | Fully or near-fully functional prototype resembling the final system's look, feel, and behavior | Functional software builds, hardware-in-the-loop rigs, high-fidelity simulators |
| Wizard-of-Oz | A human operator secretly simulates automation behavior the system cannot yet actually perform, to test human reactions to capabilities not yet built | Hidden operator console controlling prototype outputs |

#### Fidelity Escalation Across Iterations

```mermaid
flowchart LR
    A[Low-fidelity
    paper/storyboard] --> B[Medium-fidelity
    interactive mockup]
    B --> C[Wizard-of-Oz
    simulated automation]
    C --> D[High-fidelity
    functional prototype]
    D --> E[Field/operational
    pilot]
```

Wizard-of-Oz prototyping is particularly valuable in automation design because it allows evaluation of operator reactions to automation behaviors (including automation errors or edge cases) that have not yet been engineered, letting the design team learn what the automation *should* do before committing engineering resources to building it.

---

### The Iterative Evaluation Cycle

```mermaid
flowchart TD
    A[Define evaluation objective
    for this iteration] --> B[Build/refine prototype
    at appropriate fidelity]
    B --> C[Select evaluation method:
    heuristic evaluation, usability test,
    workload/SA instruments]
    C --> D[Recruit representative
    participants]
    D --> E[Conduct evaluation session]
    E --> F[Analyze findings and
    prioritize by severity]
    F --> G{Fundamental problems
    or only refinements?}
    G -->|Fundamental problem| H[Revise design;
    consider lower-fidelity re-test]
    G -->|Refinements only| I[Increase fidelity;
    proceed to next iteration]
    H --> B
    I --> B
```

Each cycle should conclude with a documented decision: proceed to higher fidelity, iterate at the current fidelity, or, when evaluation reveals a fundamental flaw, step back to a lower-fidelity representation to re-test the underlying concept before re-investing in detailed build.

---

### Selecting Evaluation Objectives Per Iteration

| Prototype Stage | Typical Evaluation Objective | Applicable Methods |
| --- | --- | --- |
| Low-fidelity | Is the fundamental task flow and function allocation concept understandable and workable? | Cognitive walkthrough, heuristic evaluation, stakeholder review |
| Medium-fidelity | Can representative users navigate the interface and complete core tasks without major confusion? | Formative usability testing, think-aloud protocol |
| Wizard-of-Oz | Do users trust, understand, and appropriately respond to the automation's proposed behavior, including its failure cases? | Usability testing with induced automation errors, SART/SAGAT probes |
| High-fidelity | Does the near-final system meet performance, workload, and safety benchmarks under realistic operating conditions? | Summative usability testing, NASA-TLX, physiological measures, SAGAT |
| Field/operational pilot | Does the system perform acceptably in the full sociotechnical context over sustained use? | Field observation, participatory evaluation, longitudinal workload/SA tracking |

**Example**

A capstone team developing an automated quality-inspection station for a manufacturing line first tests a paper storyboard with line supervisors to validate the proposed handoff sequence between automated defect detection and human final review. Finding the sequence conceptually sound, they build a Wizard-of-Oz prototype in which a hidden engineer manually triggers simulated defect alerts, including deliberately unreliable ones, to observe whether line operators develop appropriate skepticism toward low-confidence alerts before the actual defect-detection algorithm is built — surfacing a need for a visible confidence indicator that is then incorporated into the medium-fidelity interactive mockup.

---

### Sample Size and Participant Considerations Across Iterations

Consistent with formative usability testing practice, early low- and medium-fidelity iterations typically use small samples (roughly 5–8 participants per round) sufficient to surface a substantial share of major usability problems, with additional small rounds run iteratively rather than a single large round, since problems are corrected and re-tested rather than merely counted. As fidelity increases toward summative evaluation of a near-final design, larger and more statistically representative samples become appropriate, particularly if benchmarking against defined performance criteria or conducting comparative evaluation against a prior system or design alternative.

---

### Data Collection Methods Within Iterative Evaluation

Prototyping evaluation draws directly on the methods established earlier in the human factors research toolkit, applied at whatever intensity is proportionate to the prototype's fidelity and the evaluation objective:

- **Behavioral/performance data**: task completion, error rate, time on task — increasingly meaningful as fidelity rises toward realistic task timing.
- **Subjective ratings**: SUS, NASA-TLX, SART — applicable from medium fidelity onward once the prototype supports a task sufficiently realistic to rate meaningfully.
- **Physiological measures**: typically reserved for higher-fidelity prototypes or field pilots, where task realism and duration are sufficient to produce interpretable physiological signal.
- **Qualitative feedback**: think-aloud commentary, post-session interviews, and heuristic evaluator judgments — valuable across all fidelity levels, including the earliest paper prototypes.

---

### Human-in-the-Loop Simulation for Automation-Specific Risks

Because automation introduces risks not present in purely manual systems — mode confusion, complacency, over-trust, and out-of-the-loop skill decay — human-in-the-loop evaluation of automation prototypes should deliberately include scenarios beyond nominal operation:

| Scenario Type | Purpose |
| --- | --- |
| Nominal operation | Baseline usability and workload under expected conditions |
| Automation failure/degradation | Assess operator detection, diagnosis, and manual recovery capability |
| Automation false alarm/miss | Assess trust calibration and appropriate reliance behavior |
| Mode transition | Assess operator awareness of automation mode changes and expected behavior shifts |
| High-workload/time-pressure | Assess whether interface and allocation choices hold up under stress, not only relaxed conditions |
| Extended/longitudinal exposure | Assess vigilance decrement, complacency, and skill maintenance over sustained use, where feasible within project constraints |

**Output**

Each evaluation cycle should produce a structured findings report analogous to a usability test report: methodology and fidelity level, scenarios tested, participant characteristics, prioritized issue list with severity ratings, and specific design revision recommendations, explicitly linked back to the function allocation and requirements documentation so that any proposed change is traceable to its origin.

---

### Stopping Criteria for Iteration

Iteration should continue until predefined acceptance criteria (drawn from the requirements specification, such as target completion rates, workload thresholds, or SA benchmark scores) are met, or until project resource constraints require proceeding with documented residual risk. A capstone project should explicitly state which criteria were met, which were not, and what residual risk or planned mitigation applies to any unmet criteria at project conclusion, rather than treating "ran out of time" as an unstated implicit stopping rule.

---

### Common Pitfalls

- **Skipping low-fidelity stages** and building a high-fidelity prototype before validating the fundamental task-flow and allocation concept, resulting in expensive rework when fundamental problems surface late.
- **Testing without a defined objective**, producing unfocused sessions that generate anecdotal impressions rather than actionable, prioritized findings.
- **Only testing nominal-condition scenarios**, missing the automation-specific failure and edge-case behaviors most relevant to safety and trust calibration.
- **Treating participant feedback as design specification directly**, rather than as evidence to be interpreted alongside performance data and the underlying task analysis and requirements.
- **Failing to close the loop with stakeholders**, presenting revised designs without confirming that changes actually address the concerns raised in the prior iteration.

---

**Related Topics**

- Systems Analysis and Stakeholder Requirements Gathering
- Function Allocation Decision-Making in System Design
- Usability Testing and Heuristic Evaluation
- Workload and Situation Awareness Assessment Instruments
- Trust Calibration and Complacency in Human-Automation Interaction
- Human Factors Verification and Validation Planning